/**
 * Privacy-preserving, cookieless client-side telemetry beacon.
 * 100% GDPR compliant, zero cookies, ad-blocker immune (first-party).
 */

const API_BASE = import.meta.env.VITE_API_URL || '';

export function track(eventName: string, data?: Record<string, any>) {
  try {
    const payload = JSON.stringify({
      project_id: 'syft',
      e: eventName,
      url: window.location.pathname,
      ref: document.referrer || '',
      d: data
    });

    const endpoint = `${API_BASE}/api/t`;

    if (navigator.sendBeacon) {
      navigator.sendBeacon(endpoint, payload);
    } else {
      fetch(endpoint, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: payload,
        keepalive: true
      }).catch(() => {});
    }
  } catch {
    // Fail silently
  }
}
