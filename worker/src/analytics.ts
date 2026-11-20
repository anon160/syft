import { Env } from './types';

export interface TrackPayload {
  project_id?: string;
  e: string;           // event name, e.g. 'pageview', 'search', 'copy_config'
  url?: string;        // path
  ref?: string;        // referrer
  d?: any;             // metadata object
}

// Common bots/crawlers regex
const BOT_REGEX = /bot|spider|crawl|slurp|facebookexternalhit|whatsapp|telegram|discordbot|google-inspectiontool|headlesschrome/i;

function parseBrowser(ua: string): string {
  if (!ua) return 'Unknown';
  if (ua.includes('Edg/')) return 'Edge';
  if (ua.includes('Chrome/')) return 'Chrome';
  if (ua.includes('Safari/') && !ua.includes('Chrome/')) return 'Safari';
  if (ua.includes('Firefox/')) return 'Firefox';
  return 'Other';
}

function parseDevice(ua: string): string {
  if (!ua) return 'desktop';
  if (/mobi|android|touch|mini/i.test(ua)) return 'mobile';
  if (/ipad|tablet/i.test(ua)) return 'tablet';
  return 'desktop';
}

/**
 * Derives a privacy-preserving, daily-rotated visitor ID without cookies.
 * Rotating salt prevents cross-day tracking while allowing daily unique counts.
 */
async function deriveVisitorId(ip: string, ua: string, secretSalt: string): Promise<string> {
  const today = new Date().toISOString().slice(0, 10);
  const raw = `${ip}::${ua}::${today}::${secretSalt}`;
  const digest = await crypto.subtle.digest('SHA-256', new TextEncoder().encode(raw));
  const hex = Array.from(new Uint8Array(digest))
    .map(b => b.toString(16).padStart(2, '0'))
    .join('');
  return hex.slice(0, 16);
}

/**
 * Handles incoming tracking event beacons.
 */
export async function handleTrackEvent(request: Request, env: Env): Promise<Response> {
  try {
    const ip = request.headers.get('cf-connecting-ip') || '127.0.0.1';
    const ua = request.headers.get('user-agent') || '';
    const cf = (request as any).cf || {};
    const country = cf.country || request.headers.get('cf-ipcountry') || 'XX';
    const salt = env.SYNC_SECRET || 'syft-analytics-salt-default';

    const isBot = BOT_REGEX.test(ua) ? 1 : 0;
    const visitorId = await deriveVisitorId(ip, ua, salt);
    const browser = parseBrowser(ua);
    const device = parseDevice(ua);

    let payload: TrackPayload;
    if (request.method === 'POST') {
      const text = await request.text();
      try {
        payload = JSON.parse(text);
      } catch {
        payload = { e: 'pageview', url: '/' };
      }
    } else {
      const urlObj = new URL(request.url);
      payload = {
        project_id: urlObj.searchParams.get('p') || 'syft',
        e: urlObj.searchParams.get('e') || 'pageview',
        url: urlObj.searchParams.get('url') || '/',
        ref: urlObj.searchParams.get('ref') || '',
        d: urlObj.searchParams.get('d') ? JSON.parse(urlObj.searchParams.get('d')!) : undefined
      };
    }

    const projectId = payload.project_id || 'syft';
    const eventName = payload.e || 'pageview';
    const path = (payload.url || '/').slice(0, 500);
    const referrer = (payload.ref || '').slice(0, 500);
    const dataStr = payload.d ? JSON.stringify(payload.d).slice(0, 2000) : null;

    // Asynchronously insert into D1
    await env.DB.prepare(`
      INSERT INTO analytics_events (
        project_id, visitor_id, event_name, path, referrer, data, country, browser, device, is_bot
      ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
    `).bind(
      projectId, visitorId, eventName, path, referrer, dataStr, country, browser, device, isBot
    ).run();

    return new Response(null, {
      status: 204,
      headers: {
        'Access-Control-Allow-Origin': '*',
        'Access-Control-Allow-Methods': 'GET, POST, OPTIONS',
        'Cache-Control': 'no-store'
      }
    });
  } catch (err: any) {
    return new Response(JSON.stringify({ error: err.message }), {
      status: 500,
      headers: { 'Content-Type': 'application/json' }
    });
  }
}

/**
 * Returns summary metrics for analytics dashboards and AI agents.
 */
export async function getAnalyticsSummary(env: Env, projectId = 'syft') {
  // 1. Overall volume
  const volumeRes = await env.DB.prepare(`
    SELECT 
      COUNT(*) as total_events,
      COUNT(DISTINCT visitor_id) as total_unique_visitors,
      SUM(CASE WHEN event_name = 'pageview' THEN 1 ELSE 0 END) as total_pageviews,
      SUM(CASE WHEN created_at >= datetime('now', '-24 hours') THEN 1 ELSE 0 END) as events_last_24h,
      COUNT(DISTINCT CASE WHEN created_at >= datetime('now', '-24 hours') THEN visitor_id ELSE NULL END) as visitors_last_24h
    FROM analytics_events
    WHERE project_id = ? AND is_bot = 0
  `).bind(projectId).first();

  // 2. Top events
  const topEventsRes = await env.DB.prepare(`
    SELECT event_name, COUNT(*) as count
    FROM analytics_events
    WHERE project_id = ? AND is_bot = 0
    GROUP BY event_name
    ORDER BY count DESC
    LIMIT 10
  `).bind(projectId).all();

  // 3. Top referrers
  const topReferrersRes = await env.DB.prepare(`
    SELECT referrer, COUNT(*) as count
    FROM analytics_events
    WHERE project_id = ? AND is_bot = 0 AND referrer IS NOT NULL AND referrer != ''
    GROUP BY referrer
    ORDER BY count DESC
    LIMIT 8
  `).bind(projectId).all();

  // 4. Top countries
  const topCountriesRes = await env.DB.prepare(`
    SELECT country, COUNT(*) as count
    FROM analytics_events
    WHERE project_id = ? AND is_bot = 0 AND country IS NOT NULL AND country != 'XX'
    GROUP BY country
    ORDER BY count DESC
    LIMIT 8
  `).bind(projectId).all();

  return {
    project_id: projectId,
    summary: volumeRes,
    top_events: topEventsRes.results || [],
    top_referrers: topReferrersRes.results || [],
    top_countries: topCountriesRes.results || []
  };
}

/**
 * Returns search intelligence, specifically highlighting queries with 0 results.
 */
export async function getSearchDemandAnalytics(env: Env, projectId = 'syft') {
  // Top searches
  const topSearches = await env.DB.prepare(`
    SELECT 
      json_extract(data, '$.query') as query,
      COUNT(*) as count,
      MAX(json_extract(data, '$.results_count')) as last_results_count
    FROM analytics_events
    WHERE project_id = ? AND event_name = 'search' AND data IS NOT NULL
    GROUP BY query
    ORDER BY count DESC
    LIMIT 20
  `).bind(projectId).all();

  // Zero-result searches (unmet demand for crawler)
  const unmetSearches = await env.DB.prepare(`
    SELECT 
      json_extract(data, '$.query') as query,
      COUNT(*) as count,
      MAX(created_at) as last_searched
    FROM analytics_events
    WHERE project_id = ? 
      AND event_name = 'search' 
      AND json_extract(data, '$.results_count') = 0
      AND json_extract(data, '$.query') IS NOT NULL
      AND json_extract(data, '$.query') != ''
    GROUP BY query
    ORDER BY count DESC
    LIMIT 15
  `).bind(projectId).all();

  return {
    top_searches: topSearches.results || [],
    unmet_demand: unmetSearches.results || []
  };
}

/**
 * Returns the ultra-lightweight client tracker script (~600 bytes).
 */
export function getUniversalTrackerScript(apiOrigin: string): Response {
  const script = `(function(){
var p=document.currentScript?document.currentScript.getAttribute('data-project')||'syft':'syft';
var ep='${apiOrigin}/api/t';
function t(e,d){
  try{
    var b=JSON.stringify({project_id:p,e:e||'pageview',url:location.pathname,ref:document.referrer||'',d:d});
    if(navigator.sendBeacon){navigator.sendBeacon(ep,b);}
    else{fetch(ep,{method:'POST',body:b,headers:{'Content-Type':'application/json'},keepalive:true});}
  }catch(err){}
}
window.syftTrack=t;
t('pageview');
})();`;

  return new Response(script, {
    headers: {
      'Content-Type': 'application/javascript; charset=utf-8',
      'Cache-Control': 'public, max-age=86400, s-maxage=86400',
      'Access-Control-Allow-Origin': '*'
    }
  });
}
