const API_BASE = import.meta.env.VITE_API_URL ?? "";

export type Overview = {
  total_users: number;
  total_orders: number;
  total_gmv_inr: number;
  total_sessions: number;
  total_sellers: number;
  active_skus: number;
};

export async function fetchOverview(): Promise<Overview> {
  const res = await fetch(`${API_BASE}/api/overview`);
  if (!res.ok) throw new Error(await res.text());
  const json = await res.json();
  return json.data;
}

export async function fetchAnalytics<T = Record<string, unknown>>(
  slug: string
): Promise<T[]> {
  const res = await fetch(`${API_BASE}/api/analytics/${slug}`);
  if (!res.ok) throw new Error(await res.text());
  const json = await res.json();
  return json.data;
}
