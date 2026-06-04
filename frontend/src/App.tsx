import { useCallback, useEffect, useState } from "react";
import {
  Bar,
  BarChart,
  CartesianGrid,
  Cell,
  Legend,
  Line,
  LineChart,
  Pie,
  PieChart,
  ResponsiveContainer,
  Tooltip,
  XAxis,
  YAxis,
} from "recharts";
import { fetchAnalytics, fetchOverview, type Overview } from "./api/client";
import DataTable from "./components/DataTable";
import "./App.css";

const SECTIONS = [
  { id: "overview", label: "Overview" },
  { id: "daily-gmv", label: "GMV & AOV" },
  { id: "funnel", label: "Conversion Funnel" },
  { id: "categories", label: "Categories" },
  { id: "sellers", label: "Seller Scorecard" },
  { id: "cart-abandonment", label: "Cart Abandonment" },
  { id: "cohorts", label: "Cohort Retention" },
  { id: "device-channel", label: "Device & Channel" },
  { id: "search", label: "Search" },
  { id: "stockout", label: "Stockouts" },
  { id: "delivery-sla", label: "Delivery SLA" },
  { id: "city-tier", label: "City Tiers" },
  { id: "promo-roi", label: "Promo ROI" },
] as const;

type SectionId = (typeof SECTIONS)[number]["id"];

const COLORS = ["#e40046", "#ff6b35", "#6366f1", "#22c55e", "#f59e0b", "#06b6d4"];

function formatInr(n: number) {
  if (n >= 100000) return `₹${(n / 100000).toFixed(1)}L`;
  if (n >= 1000) return `₹${(n / 1000).toFixed(1)}K`;
  return `₹${n}`;
}

function ChartCard({
  title,
  wide,
  children,
}: {
  title: string;
  wide?: boolean;
  children: React.ReactNode;
}) {
  return (
    <div className={`chart-card ${wide ? "wide" : ""}`}>
      <h3>{title}</h3>
      {children}
    </div>
  );
}

export default function App() {
  const [section, setSection] = useState<SectionId>("overview");
  const [overview, setOverview] = useState<Overview | null>(null);
  const [data, setData] = useState<Record<string, unknown>[]>([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);

  const load = useCallback(async (id: SectionId) => {
    setLoading(true);
    setError(null);
    try {
      if (id === "overview") {
        setOverview(await fetchOverview());
        setData([]);
      } else {
        setData(await fetchAnalytics(id));
      }
    } catch (e) {
      setError(e instanceof Error ? e.message : "Failed to load data");
    } finally {
      setLoading(false);
    }
  }, []);

  useEffect(() => {
    load(section);
  }, [section, load]);

  const meta = SECTIONS.find((s) => s.id === section)!;

  return (
    <div className="app">
      <aside className="sidebar">
        <div className="logo">
          <div className="logo-mark">S</div>
          <div>
            <h1>Marketplace PM</h1>
            <p>Analytics Dashboard</p>
          </div>
        </div>
        <nav className="nav">
          {SECTIONS.map((s) => (
            <button
              key={s.id}
              className={section === s.id ? "active" : ""}
              onClick={() => setSection(s.id)}
            >
              {s.label}
            </button>
          ))}
        </nav>
      </aside>

      <main className="main">
        <header className="page-header">
          <h2>{meta.label}</h2>
          <p>Data-driven insights for product management — Snapdeal-style marketplace</p>
        </header>

        {loading && <div className="loading">Loading analytics…</div>}
        {error && (
          <div className="error">
            {error}
            <br />
            <small>Run backend: cd backend && py -m uvicorn app.main:app --reload</small>
          </div>
        )}

        {!loading && !error && section === "overview" && overview && (
          <>
            <div className="kpi-grid">
              <div className="kpi">
                <label>Total GMV</label>
                <strong>{formatInr(overview.total_gmv_inr)}</strong>
              </div>
              <div className="kpi">
                <label>Orders</label>
                <strong>{overview.total_orders}</strong>
              </div>
              <div className="kpi">
                <label>Users</label>
                <strong>{overview.total_users}</strong>
              </div>
              <div className="kpi">
                <label>Sessions</label>
                <strong>{overview.total_sessions}</strong>
              </div>
              <div className="kpi">
                <label>Sellers</label>
                <strong>{overview.total_sellers}</strong>
              </div>
              <div className="kpi">
                <label>Active SKUs</label>
                <strong>{overview.active_skus}</strong>
              </div>
            </div>
            <p style={{ color: "var(--muted)", fontSize: "0.9rem" }}>
              Select a report from the sidebar to explore SQL-backed PM analytics.
            </p>
          </>
        )}

        {!loading && !error && section === "daily-gmv" && (
          <div className="chart-grid">
            <ChartCard title="Daily GMV (INR)" wide>
              <ResponsiveContainer width="100%" height={300}>
                <LineChart data={data}>
                  <CartesianGrid stroke="#2e3348" strokeDasharray="3 3" />
                  <XAxis dataKey="order_date" stroke="#9aa3b8" tick={{ fontSize: 11 }} />
                  <YAxis stroke="#9aa3b8" tick={{ fontSize: 11 }} />
                  <Tooltip
                    contentStyle={{ background: "#1a1d27", border: "1px solid #2e3348" }}
                  />
                  <Line type="monotone" dataKey="gmv_inr" stroke="#e40046" strokeWidth={2} dot />
                </LineChart>
              </ResponsiveContainer>
            </ChartCard>
            <ChartCard title="Average Order Value">
              <ResponsiveContainer width="100%" height={280}>
                <BarChart data={data}>
                  <CartesianGrid stroke="#2e3348" strokeDasharray="3 3" />
                  <XAxis dataKey="order_date" stroke="#9aa3b8" tick={{ fontSize: 10 }} />
                  <YAxis stroke="#9aa3b8" />
                  <Tooltip contentStyle={{ background: "#1a1d27", border: "1px solid #2e3348" }} />
                  <Bar dataKey="aov_inr" fill="#6366f1" radius={[4, 4, 0, 0]} />
                </BarChart>
              </ResponsiveContainer>
            </ChartCard>
          </div>
        )}

        {!loading && !error && section === "funnel" && (
          <ChartCard title="Session Funnel" wide>
            <ResponsiveContainer width="100%" height={320}>
              <BarChart data={data} layout="vertical">
                <CartesianGrid stroke="#2e3348" strokeDasharray="3 3" />
                <XAxis type="number" stroke="#9aa3b8" />
                <YAxis type="category" dataKey="funnel_step" stroke="#9aa3b8" width={120} />
                <Tooltip contentStyle={{ background: "#1a1d27", border: "1px solid #2e3348" }} />
                <Bar dataKey="sessions" fill="#e40046" radius={[0, 4, 4, 0]} />
              </BarChart>
            </ResponsiveContainer>
          </ChartCard>
        )}

        {!loading && !error && section === "categories" && (
          <div className="chart-grid">
            <ChartCard title="GMV by Category">
              <ResponsiveContainer width="100%" height={300}>
                <PieChart>
                  <Pie
                    data={data}
                    dataKey="gmv_inr"
                    nameKey="category_name"
                    cx="50%"
                    cy="50%"
                    outerRadius={100}
                    label={({ name, percent }) =>
                      `${String(name).slice(0, 12)} ${(percent * 100).toFixed(0)}%`
                    }
                  >
                    {data.map((_, i) => (
                      <Cell key={i} fill={COLORS[i % COLORS.length]} />
                    ))}
                  </Pie>
                  <Tooltip contentStyle={{ background: "#1a1d27", border: "1px solid #2e3348" }} />
                </PieChart>
              </ResponsiveContainer>
            </ChartCard>
            <ChartCard title="Category Table">
              <DataTable
                data={data}
                columns={[
                  { key: "category_name", label: "Category" },
                  { key: "orders", label: "Orders" },
                  { key: "gmv_inr", label: "GMV" },
                  { key: "gmv_share_pct", label: "Share %" },
                ]}
              />
            </ChartCard>
          </div>
        )}

        {!loading && !error && section === "sellers" && (
          <ChartCard title="Seller Performance" wide>
            <DataTable
              data={data}
              columns={[
                { key: "seller_name", label: "Seller" },
                { key: "seller_rating", label: "Rating" },
                { key: "orders_fulfilled", label: "Orders" },
                { key: "late_delivery_pct", label: "Late %" },
                {
                  key: "pm_action_bucket",
                  label: "Status",
                  render: (v) => (
                    <span className={`badge ${v === "WATCHLIST" ? "watch" : "ok"}`}>
                      {String(v)}
                    </span>
                  ),
                },
              ]}
            />
          </ChartCard>
        )}

        {!loading && !error && section === "cart-abandonment" && (
          <ChartCard title="Abandonment by Category" wide>
            <ResponsiveContainer width="100%" height={300}>
              <BarChart data={data}>
                <CartesianGrid stroke="#2e3348" strokeDasharray="3 3" />
                <XAxis dataKey="categories_in_cart" stroke="#9aa3b8" tick={{ fontSize: 10 }} />
                <YAxis stroke="#9aa3b8" />
                <Tooltip contentStyle={{ background: "#1a1d27", border: "1px solid #2e3348" }} />
                <Legend />
                <Bar dataKey="abandonment_pct" name="Abandon %" fill="#ef4444" />
                <Bar dataKey="avg_cart_value_inr" name="Avg cart ₹" fill="#6366f1" />
              </BarChart>
            </ResponsiveContainer>
          </ChartCard>
        )}

        {!loading && !error && section === "cohorts" && (
          <ChartCard title="Retention by Cohort Month" wide>
            <ResponsiveContainer width="100%" height={300}>
              <LineChart data={data}>
                <CartesianGrid stroke="#2e3348" strokeDasharray="3 3" />
                <XAxis dataKey="months_since_first_order" stroke="#9aa3b8" />
                <YAxis stroke="#9aa3b8" />
                <Tooltip contentStyle={{ background: "#1a1d27", border: "1px solid #2e3348" }} />
                <Legend />
                <Line
                  type="monotone"
                  dataKey="retention_pct_vs_month0"
                  stroke="#22c55e"
                  name="Retention %"
                />
              </LineChart>
            </ResponsiveContainer>
          </ChartCard>
        )}

        {!loading && !error && section === "device-channel" && (
          <ChartCard title="GMV by Device & Channel" wide>
            <ResponsiveContainer width="100%" height={320}>
              <BarChart data={data}>
                <CartesianGrid stroke="#2e3348" strokeDasharray="3 3" />
                <XAxis dataKey="device" stroke="#9aa3b8" />
                <YAxis stroke="#9aa3b8" />
                <Tooltip contentStyle={{ background: "#1a1d27", border: "1px solid #2e3348" }} />
                <Legend />
                <Bar dataKey="gmv_inr" fill="#e40046" />
              </BarChart>
            </ResponsiveContainer>
            <DataTable
              data={data}
              columns={[
                { key: "device", label: "Device" },
                { key: "acquisition_channel", label: "Channel" },
                { key: "orders", label: "Orders" },
                { key: "gmv_inr", label: "GMV" },
                { key: "gmv_share_pct", label: "Share %" },
              ]}
            />
          </ChartCard>
        )}

        {!loading && !error && section === "search" && (
          <ChartCard title="Search to Purchase" wide>
            <DataTable
              data={data}
              columns={[
                { key: "query_text", label: "Query" },
                { key: "searches", label: "Searches" },
                { key: "with_click", label: "Clicks" },
                { key: "purchases_after_click", label: "Purchases" },
                { key: "click_to_purchase_pct", label: "CVR %" },
              ]}
            />
          </ChartCard>
        )}

        {!loading && !error && section === "stockout" && (
          <ChartCard title="Out-of-Stock Impact" wide>
            <DataTable
              data={data}
              columns={[
                { key: "product_name", label: "Product" },
                { key: "inventory_qty", label: "Stock" },
                { key: "view_sessions", label: "Views" },
                { key: "cart_adds", label: "Cart adds" },
                { key: "estimated_lost_gmv_inr", label: "Est. lost GMV" },
              ]}
            />
          </ChartCard>
        )}

        {!loading && !error && section === "delivery-sla" && (
          <ChartCard title="Late Delivery vs Repeat Rate" wide>
            <ResponsiveContainer width="100%" height={280}>
              <BarChart data={data}>
                <CartesianGrid stroke="#2e3348" strokeDasharray="3 3" />
                <XAxis dataKey="delivery_experience" stroke="#9aa3b8" tick={{ fontSize: 10 }} />
                <YAxis stroke="#9aa3b8" />
                <Tooltip contentStyle={{ background: "#1a1d27", border: "1px solid #2e3348" }} />
                <Bar dataKey="repeat_rate_pct" name="Repeat %" fill="#22c55e" />
                <Bar dataKey="avg_lifetime_orders" name="Avg orders" fill="#6366f1" />
              </BarChart>
            </ResponsiveContainer>
          </ChartCard>
        )}

        {!loading && !error && section === "city-tier" && (
          <div className="chart-grid">
            <ChartCard title="GMV by City Tier">
              <ResponsiveContainer width="100%" height={280}>
                <BarChart data={data}>
                  <CartesianGrid stroke="#2e3348" strokeDasharray="3 3" />
                  <XAxis dataKey="city_tier" stroke="#9aa3b8" />
                  <YAxis stroke="#9aa3b8" />
                  <Tooltip contentStyle={{ background: "#1a1d27", border: "1px solid #2e3348" }} />
                  <Bar dataKey="gmv_inr" fill="#ff6b35" />
                </BarChart>
              </ResponsiveContainer>
            </ChartCard>
            <ChartCard title="Penetration">
              <DataTable
                data={data}
                columns={[
                  { key: "city_tier", label: "Tier" },
                  { key: "buyers", label: "Buyers" },
                  { key: "buyer_penetration_pct", label: "Penetration %" },
                  { key: "aov_inr", label: "AOV" },
                ]}
              />
            </ChartCard>
          </div>
        )}

        {!loading && !error && section === "promo-roi" && (
          <ChartCard title="Coupon ROI" wide>
            <DataTable
              data={data}
              columns={[
                { key: "coupon_code", label: "Coupon" },
                { key: "orders_with_coupon", label: "Orders" },
                { key: "total_discount_cost_inr", label: "Discount cost" },
                { key: "gmv_with_coupon_inr", label: "GMV" },
                { key: "gmv_per_inr_discount", label: "GMV / ₹ discount" },
              ]}
            />
          </ChartCard>
        )}
      </main>
    </div>
  );
}
