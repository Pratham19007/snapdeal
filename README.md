# Snapdeal Marketplace Analytics — SQL Portfolio Project

**Role target:** Product Management (data-informed decisions)  
**Domain:** Indian e-commerce marketplace (multi-seller, categories, promos, funnel)

An end-to-end **full-stack analytics project** that models a Snapdeal-style marketplace and answers **product management** questions: conversion, GMV, category mix, seller health, promo ROI, cart abandonment, and cohort retention — with a **React dashboard** and **FastAPI backend** on top of SQLite.

---

## What this demonstrates (for your resume)

| Skill | How it shows up in this repo |
|-------|------------------------------|
| **Product metrics** | Funnel, GMV, AOV, conversion, retention, promo lift |
| **SQL depth** | CTEs, window functions, cohort analysis, funnel joins |
| **Business context** | Sellers, SKUs, coupons, delivery SLA, device split |
| **Storytelling** | Each query file has a PM question + insight template |
| **Full stack** | FastAPI REST API + React/Recharts PM dashboard |

**Resume bullet (copy/adapt):**
> Built a full-stack e-commerce PM analytics platform (SQLite, 12+ SQL reports, FastAPI, React) modeling a Snapdeal-style marketplace — funnel, GMV, cohort retention, seller SLA, and promo ROI — with an interactive dashboard for data-driven product decisions.

---

## Quick start (Windows)

### 1. Database + SQL reports

```powershell
cd c:\sqlproject
.\scripts\setup.ps1
.\scripts\run_analytics.ps1
```

### 2. Full-stack dashboard (backend + frontend)

**Option A — one command (opens two terminals):**

```powershell
.\scripts\start-all.ps1
```

**Option B — manual:**

```powershell
# Terminal 1 — API on http://127.0.0.1:8000
.\scripts\start-backend.ps1

# Terminal 2 — UI on http://localhost:5173
.\scripts\start-frontend.ps1
```

Open **http://localhost:5173** for the PM analytics dashboard. API docs: **http://127.0.0.1:8000/docs**

**Open DB in a GUI (optional):** [DB Browser for SQLite](https://sqlitebrowser.org/) → open `data/snapdeal_marketplace.db`.

---

## Project structure

```
sqlproject/
├── backend/                  # FastAPI + SQLite
│   ├── app/main.py
│   └── requirements.txt
├── frontend/                 # React + Vite + Recharts
│   └── src/App.tsx
├── analytics/                # SQL reports (shared by CLI + API)
├── schema/
├── data/seed/
├── scripts/
│   ├── setup.ps1
│   ├── start-all.ps1
│   ├── start-backend.ps1
│   └── start-frontend.ps1
└── output/
```

### API endpoints

| Method | Path | Description |
|--------|------|-------------|
| GET | `/api/health` | Health check |
| GET | `/api/overview` | KPI summary |
| GET | `/api/analytics/{slug}` | Report data (e.g. `funnel`, `categories`) |

---

## Database overview

**Star-ish schema** around `orders` and `order_items`:

- **Users** — signup, city tier, acquisition channel  
- **Sellers** — rating, fulfillment SLA  
- **Products / categories** — list price, inventory  
- **Sessions & events** — view → add_to_cart → purchase funnel  
- **Orders, payments, shipments** — GMV, status, delivery days  
- **Coupons** — discount type, redemption  

See [docs/data_dictionary.md](docs/data_dictionary.md) for full column definitions.

---

## Analytics catalog (PM questions)

| # | File | PM question |
|---|------|-------------|
| 01 | `01_daily_gmv_aov.sql` | How is GMV and AOV trending daily? |
| 02 | `02_conversion_funnel.sql` | Where do we drop off in view → cart → checkout → paid? |
| 03 | `03_category_performance.sql` | Which categories drive revenue vs. margin proxy? |
| 04 | `04_seller_scorecard.sql` | Which sellers hurt experience (late ship, low rating)? |
| 05 | `05_cart_abandonment.sql` | What share of carts never convert, by category? |
| 06 | `06_cohort_retention.sql` | Do Jan vs Feb cohorts come back to buy again? |
| 07 | `07_device_channel_mix.sql` | Mobile vs web and paid vs organic mix |
| 08 | `08_search_to_purchase.sql` | Search sessions that end in purchase |
| 09 | `09_inventory_stockout.sql` | Revenue left on table from out-of-stock SKUs |
| 10 | `10_delivery_sla_impact.sql` | Does late delivery correlate with lower repeat rate? |
| 11 | `11_city_tier_penetration.sql` | Tier-2/3 growth vs metro |
| 12 | `12_promo_roi.sql` | Coupon spend vs incremental orders |

---

## Interview talking points

1. **Funnel:** "I'd prioritize checkout payment failures if paid/step checkout is the biggest relative drop."  
2. **Cohorts:** "Retention curve flattening at week 4 suggests habit — PM focus on week-1 activation."  
3. **Promos:** "ROI query separates discounted GMV from baseline; watch margin, not just top-line."  
4. **Sellers:** "Marketplace health = buyer experience; I'd pair seller scorecard with category GMV."

---

## Requirements

- Windows PowerShell  
- Python 3 (`py` launcher) — ships with SQLite built-in  
- No paid DB server required  

---

## License

MIT — use freely on resume and GitHub.
