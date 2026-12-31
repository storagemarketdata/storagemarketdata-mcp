# StorageMarketData — Official Remote MCP Server (`v1.1.0`)

[![Add to Claude](https://img.shields.io/badge/Add_to-Claude-D97757?logo=claude&logoColor=white)](https://claude.ai/customize/connectors?modal=add-custom-connector&connectorName=StorageMarketData&connectorUrl=https%3A%2F%2Fstoragemarketdata.com%2Fapi%2Fv1%2Fmcp)
[![MCP Registry](https://img.shields.io/badge/MCP_Registry-com.storagemarketdata%2Fstoragemarketdata-0ea5e9)](https://registry.modelcontextprotocol.io/v0.1/servers?search=com.storagemarketdata/storagemarketdata)
[![Glama Connector](https://img.shields.io/badge/Glama-MCP_Connector-6366f1)](https://glama.ai/mcp/connectors/com.storagemarketdata/storagemarketdata)
[![StorageMarketData MCP connector](https://glama.ai/mcp/connectors/com.storagemarketdata/storagemarketdata/badges/score.svg)](https://glama.ai/mcp/connectors/com.storagemarketdata/storagemarketdata)
[![Indexed on TensorBlock MCP Index](https://mcp-index.tensorblock.co/v1/servers/github-storagemarketdata-storagemarketdata-mcp-406bfaee/badge.svg)](https://www.tensorblock.co/mcp/servers/github-storagemarketdata-storagemarketdata-mcp-406bfaee)


> Daily U.S. self-storage pricing, move-in promotions, trade-area comps, fake-anchor strikethrough audits, development pro formas, facility valuations, construction supply pipelines, and operator PMS/website tech-stack intelligence over Streamable HTTP MCP (**45 live zero-auth MCP tools** + **3 API-key underwriting, forecasting & discovery tools**).

- **Remote MCP Endpoint:** `https://storagemarketdata.com/api/v1/mcp` *(Streamable HTTP, MCP `2025-03-26`, CORS enabled)*
- **Official MCP Server ID:** `com.storagemarketdata/storagemarketdata` (`v1.1.0`)
- **Glama Connector:** [glama.ai/mcp/connectors/com.storagemarketdata/storagemarketdata](https://glama.ai/mcp/connectors/com.storagemarketdata/storagemarketdata)
- **Discovery Manifests:** [`/.well-known/mcp/server-card.json`](https://storagemarketdata.com/.well-known/mcp/server-card.json) · [`/llms.txt`](https://storagemarketdata.com/llms.txt) · [`/auth.md`](https://storagemarketdata.com/auth.md)
- **Web Platform & Interactive Explorer:** [storagemarketdata.com](https://storagemarketdata.com/)
- **Developer Docs & Cardless Sandbox Keys:** [storagemarketdata.com/developers](https://storagemarketdata.com/developers)
- **Chrome Extension & Pre-Wired Excel / Google Sheets Comps:** [storagemarketdata.com/extensions](https://storagemarketdata.com/extensions)
- **Monthly Effective-Rate & Promo-Spread Index:** [storagemarketdata.com/index/monthly](https://storagemarketdata.com/index/monthly)
- **Methodology & Glass-Box Definitions:** [storagemarketdata.com/methodology](https://storagemarketdata.com/methodology)
- **Published Pricing & `$49` Single-Market 30-Day IC Pass:** [storagemarketdata.com/pricing](https://storagemarketdata.com/pricing)

---

## Dataset Coverage (Daily Updated)

StorageMarketData is operated by **Redwood Capital, LLC d/b/a StorageMarketData**:

- **40,800+** (**40,842** live) de-duplicated physical U.S. self-storage facilities with posted prices in the last 30 days (across **129,600+** active operator and marketplace listing pages) spanning all **935 CBSAs** and **50 states + D.C.**
- **803.4M+** daily unit-level price observations dating back to **January 2016** (11.0 years of longitudinal history)
- **98.7M+** verified unit price-change events and **657,400+** active unit offerings
- **9,500+** (**9,526** live; **9,300+** core vetted projects) U.S. self-storage development and construction supply pipeline projects with **14,000+** linked municipal permit, planning/zoning docket, state review, federal stormwater, and CRE financing records
- **23,400+** matched building footprints for existing-plus-pipeline Net Rentable Square Feet (NRSF) per-capita saturation analysis
- **11,300+** active operator brands mapped across PMS/FMS platforms (SiteLink, storEDGE, Yardi, Cubby, Tenant Inc., ESS, Syrasoft, QuikStor, Storage Commander, SSM, and more), website vendors, GTM/analytics stacks, and physical ownership/3PM transfers
- **Public-sector enrichment:** SEC EDGAR REIT filings (`PSA`, `EXR`, `CUBE`, `NSA`), Census ACS / Population / Building Permits / Business Formation, BLS QCEW employment and wages, FHFA HPI, IRS county-to-county household and AGI migration, HUD Fair Market Rents, FEMA disaster/insurance risk, and state contractor licensing + OSHA enforcement records

**Scope transparency:** StorageMarketData tracks **advertised online street and web rates**, move-in promotions, operator tech stacks, development permits, and public filings — *not* private tenant rent rolls or proprietary in-place occupancy ledgers.

---

## Quickstart (Zero-Auth Public Tier — 45 Live Tools)

No account, credit card, or local server install is required for the **45 live zero-auth MCP tools** (42 public read-only market intelligence tools + 3 agent discovery and feedback utilities).

### Claude.ai / Claude Desktop (Remote Connector — 1-Click)
1. Open **Settings → Connectors → Add custom connector** (or click the [1-click Add to Claude link](https://claude.ai/customize/connectors?modal=add-custom-connector&connectorName=StorageMarketData&connectorUrl=https%3A%2F%2Fstoragemarketdata.com%2Fapi%2Fv1%2Fmcp))
2. Name: `StorageMarketData`
3. Remote MCP Server URL: `https://storagemarketdata.com/api/v1/mcp`

### Claude Code
```bash
claude mcp add --transport http storagemarketdata https://storagemarketdata.com/api/v1/mcp
```

### ChatGPT (Remote MCP Connector)
1. Open [chatgpt.com/#settings/Connectors](https://chatgpt.com/#settings/Connectors) and enable **Developer Mode**
2. Click **Create** and paste `https://storagemarketdata.com/api/v1/mcp`
3. Save and start querying U.S. self-storage rates, comps, valuations, and supply pipelines directly

### Cursor (`~/.cursor/mcp.json`)
```json
{
  "mcpServers": {
    "storagemarketdata": {
      "url": "https://storagemarketdata.com/api/v1/mcp"
    }
  }
}
```

### Windsurf (`~/.codeium/windsurf/mcp_config.json`)
```json
{
  "mcpServers": {
    "storagemarketdata": {
      "serverUrl": "https://storagemarketdata.com/api/v1/mcp"
    }
  }
}
```

### VS Code Copilot (`.vscode/mcp.json`)
```json
{
  "servers": {
    "storagemarketdata": {
      "type": "http",
      "url": "https://storagemarketdata.com/api/v1/mcp"
    }
  }
}
```

### OpenAI Codex CLI
```bash
codex mcp add storagemarketdata --url https://storagemarketdata.com/api/v1/mcp
```

### OpenClaw (`openclaw.json`)
```json
{
  "mcp": {
    "servers": {
      "storagemarketdata": {
        "transport": "streamable-http",
        "url": "https://storagemarketdata.com/api/v1/mcp"
      }
    }
  }
}
```

### Gemini CLI / Antigravity (`agy`) / Hermes Agent
```bash
gemini mcp add -t http -s user storagemarketdata https://storagemarketdata.com/api/v1/mcp
agy mcp add storagemarketdata https://storagemarketdata.com/api/v1/mcp
hermes mcp add storagemarketdata https://storagemarketdata.com/api/v1/mcp
```

### Direct JSON-RPC Test (`curl`)
```bash
curl -sS -X POST https://storagemarketdata.com/api/v1/mcp \
  -H "Content-Type: application/json" \
  -H "Accept: application/json, text/event-stream" \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/call","params":{"name":"get_market_overview","arguments":{}}}'
```

---

## Optional API Keys, `$49` IC Pass & Published Plans

All **45 live public tools** work with zero authentication. Passing an `X-API-Key` header unlocks **3 additional API-key tools** (`forecast_market_rates`, `underwrite_trade_area`, `get_fms_discovery_leads` — **48 tools total** for keyed callers), lifts anonymous 25-row clamps up to 100 rows per page, and enables property-level ownership transfer detail.

```http
X-API-Key: ms_sbx_your_key_here
```

| Tier | Price | Included Access & Quota |
| --- | --- | --- |
| **Zero-Auth Public MCP** | **$0** | 45 live MCP tools immediately, no signup or card required (25-row list clamp) |
| **Sandbox API Key** | **$0/mo** *(cardless)* | Instant SHA-256 key via [storagemarketdata.com/developers](https://storagemarketdata.com/developers) or `POST /api/v1/keys/sandbox`; 500 API/MCP calls/mo (10 RPM), unlocks all 48 public + keyed MCP tools |
| **Single-Market 30-Day IC Pass** | **$49 one-time** | 30-day full facility-level comps, effective rates, Fake-Anchor audits, supply pipeline & Excel/CSV dossiers for 1 US CBSA + 5,000 API/MCP calls — **100% (`$49`) credited** toward any paid plan within 30 days |
| **Independent Operator** | **$79/mo annual** (`$99/mo` monthly) | 1 seat, up to 5 stores across 3 US CBSAs, unlimited trade-area dossiers, 5,000 API/MCP calls/mo |
| **Growth & Acquisitions Pro** | **$349/mo annual** (`$449/mo` monthly) | 3 seats, up to 30 stores, all 935 US CBSAs + 50 states & D.C., 11-year history, aggregator intelligence, supply pipeline, 50,000 API/MCP calls/mo |
| **Portfolio & Institutional DaaS** | **$1,595/mo annual** (`$1,950/mo` monthly) | 10 seats, unlimited stores, all 935 US CBSAs, 500,000 API/MCP calls/mo, daily Apache Parquet drops, SSE stream & signed HMAC webhooks |
| **Enterprise OEM & PMS Platform** | **From $7,500/mo** | Unlimited seats (SAML SSO), wholesale `$6–$15/store/mo`, 5,000,000 calls/mo, commercial redistribution SLA |

Full plan details and optional Revenue Management (RMS) add-ons (`$99` / `$69` / `$49` per facility/mo; Embedded OEM RMS API from `$25`/facility/mo): [storagemarketdata.com/pricing](https://storagemarketdata.com/pricing).

---

## Available Tools (45 Live Zero-Auth Tools + 3 API-Key Tools)

### 1. National, State & Metro Market Benchmarks (8 Zero-Auth Tools)

| Tool | Purpose |
| --- | --- |
| `get_market_overview` | National self-storage pricing KPIs, dataset freshness counts, showcase metros, and brand benchmarks in one call |
| `market_pulse_widget` | Compact low-latency market pulse card: 10x10 CC & drive-up medians, 30-day trend, promo share, supply pipeline count, and top repricing move |
| `list_cbsas` | Search and rank all 935 U.S. OMB Core-Based Statistical Areas by state or keyword to retrieve 5-digit `cbsa_code` IDs and headline 10x10 medians |
| `get_cbsa_intelligence` | Complete single-metro dossier by CBSA code, slug, or city name: unit-size medians, monthly rate trends, demographics, NRSF saturation, pipeline, and sample facilities |
| `list_states` | Statewide benchmarks across all 50 U.S. states and D.C.: facility counts, 10x10 CC/drive-up averages, PSF, and YoY online rate momentum |
| `screen_storage_markets` | Multi-factor screener ranking all 935 U.S. CBSAs across rates, promo share, NRSF/capita, pipeline, multifamily lease-up, HUD FMR, IRS migration, BLS jobs, FEMA risk, and a 0–100 Opportunity Score |
| `compare_markets` | Head-to-head comparison of any two U.S. metros across all seven live underwriting layers with metric-by-metric winners and a 0–100 Feasibility Scorecard |
| `get_unit_size_benchmarks` | Live pricing benchmarks across all 8 canonical unit sizes (`5x5` through `10x30`) split by climate-controlled vs. drive-up across national, state, or CBSA scopes |

### 2. Facility Search, Trade-Area Comps & Effective Rate Pricing (8 Zero-Auth Tools)

| Tool | Purpose |
| --- | --- |
| `search_facilities` | Search 40,800+ physical U.S. facilities by name, address, state, CBSA, brand, or lat/lng radius to find `facility_id` values and unit summaries |
| `get_facility_proof` | Glass-Box facility proof drawer: raw daily unit observations, tri-state physical attributes, facility-level fake-anchor verdict, and observation dates |
| `analyze_comp_set` | Auditable trade-area Comp Workbench around lat/lng with physical entity dedup, self-exclusion, adaptive 3/5/10-mile expansion, structural weights, and fake-anchor filtering |
| `calculate_all_in_rate` | Deterministic 3-, 6-, and 12-month All-In Effective monthly rent calculator (web rate, street rate, admin fee, monthly protection plan, promo amortization, and fake-anchor check) |
| `audit_fake_anchors` | Screen CBSAs, states, or brands for facilities running persistent synthetic strikethrough street rates inflated above clearing web prices |
| `audit_aggregator_pricing_spreads` | Audit third-party marketplace pricing spreads across SpareFoot, StorageCafe, SelfStorage.com, and Storage.com vs. direct operator websites |
| `analyze_climate_control_premium` | Live climate-controlled vs. drive-up dollar/percentage spreads, annualized `$/SF/yr` lift, CC inventory share, and 5x5–10x20 unit-mix revenue optimizer |
| `audit_storage_portfolio_pricing` | Multi-store portfolio pricing health audit for 1 to 10 properties against local 3–10 mile trade-area medians, promo share, scarcity, saturation, and conservative annualized upside |

### 3. Pricing Velocity, Promotions, Seasonality & Occupancy Signals (7 Zero-Auth Tools)

| Tool | Purpose |
| --- | --- |
| `get_recent_price_changes` | Stream recent daily advertised unit price increases and cuts by CBSA, state, brand, unit size, or direction |
| `get_brand_velocity` | Compare 30-day repricing frequency, average rate delta, and cut-vs-increase share across REITs and regional operator brands |
| `get_promo_taxonomy` | National, metro, or brand breakdown across 12 standardized self-storage move-in promotional categories |
| `analyze_storage_promotions` | 12-category move-in promo taxonomy plus 90-day daily repricing pulse, operator promo playbooks by intensity tier, and state prevalence benchmarks |
| `analyze_storage_rate_seasonality` | 11-year (2016–2026) inflation-detrended 12-month seasonality index, peak/trough months, optimal 3-month ECRI lift window, and cross-market swing rankings |
| `get_scarcity_occupancy_index` | Market-level unit sell-out scarcity and implied occupancy scores calibrated against SEC EDGAR public REIT same-store occupancy filings |
| `get_reit_benchmarks` | Quarterly same-store occupancy, realized rent PSF, and NOI growth extracted from SEC EDGAR 10-K/10-Q filings (`PSA`, `EXR`, `CUBE`, `NSA`) |

### 4. Underwriting, Valuation, Development Pro Forma & Supply Pipeline (8 Zero-Auth Tools)

| Tool | Purpose |
| --- | --- |
| `underwrite_site_feasibility` | Single-call 7-layer acquisition site feasibility check combining local rates, NRSF saturation, active/pre-permit pipeline, multifamily lease-up, HUD FMR, FEMA/EPA risk, and a 0–100 score |
| `estimate_storage_facility_value` | Facility valuation & market-calibrated cap rate calculator with stabilized NOI, replacement-cost spread, ECRI value-add bridge, and indicative DSCR debt sizing |
| `model_development_pro_forma` | Live-rate-hydrated ground-up development pro forma returning Total Development Cost, Stabilized NOI, Yield-on-Cost %, Development Spread, Equity Multiple, DSCR, and 3x3 sensitivity matrix |
| `get_supply_pipeline` | Query 9,500+ verified U.S. construction and development projects sourced from municipal permits, planning dockets, state reviews, stormwater filings, and CRE financing |
| `get_nrsf_saturation` | Existing + pipeline Net Rentable Square Feet (NRSF) per capita by CBSA or state benchmarked against the 7.5 SF national equilibrium |
| `get_demand_drivers` | Public economic and demographic demand drivers (Census migration/permits, BLS QCEW jobs, FHFA HPI, IRS migration) with transparent Demand Momentum z-score |
| `analyze_metro_demand_drivers` | 6-pillar federal demand momentum explorer with Top-8 inbound IRS county-to-county household & AGI migration feeders joined to live 10x10 CC rates and SF/capita |
| `vet_storage_contractor` | Vet self-storage developers and general contractors active in permit pipelines against state contractor licensing registries and U.S. DOL OSHA enforcement records |

### 5. Operator Intelligence, PMS Tech Stacks, M&A & Portfolio Triage (11 Zero-Auth Tools)

| Tool | Purpose |
| --- | --- |
| `compare_storage_operators` | Head-to-head comparison of any two tracked U.S. operator chains across footprint, shared overlap metros, online vs. walk-in pricing, promo share, scarcity, velocity, and aggregator strategy |
| `get_operator_tech_stack` | Inspect operators by PMS/FMS platform, website vendor, CMS, GTM tags, analytics, ad pixels, session replay, and call tracking |
| `get_technology_market_share` | National or statewide market share across self-storage PMS platforms, website vendors, CMS, analytics, and tracking stacks with 365-day net migration velocity |
| `get_pms_benchmark_index` | Anonymized PMS/FMS vendor market share segmented by portfolio size cohort (`single_site`, `regional`, `mid_market`, `institutional`) with promo agility and net switch velocity |
| `get_technology_deltas` | Dated historical and live operator software changes: PMS migrations, website vendor replatforms, tracking tag shifts, and brand retirements |
| `get_ownership_transfers` | Physical-location operator handoffs classified into corporate acquisitions, portfolio sales, single-asset transfers, 3PM switches, and internal rebrands *(property-level `transfer_id` detail requires `X-API-Key`)* |
| `get_ownership_transfer_feed` | Aggregate M&A, 3PM takeover leaderboards, brand-to-brand transition matrices, and U.S. SBA 7(a)/504 self-storage CRE financing volume by state |
| `find_off_market_storage_clusters` | Rank U.S. metros and states by off-market fragmentation: unlisted/non-online-priced facility density, no-website share, estimated unlisted NRSF, and REIT penetration |
| `get_facility_operator_intel` | Single-facility operator PMS, website vendor, GTM tracking tags, dated stack changes, and ownership/3PM transfer lineage by `facility_id` |
| `get_portfolio_exceptions` | Triage an operator portfolio into fine, watch, and surprise stores against local 10x10 competitor pricing, nearby supply pipeline, ownership transfers, and rate cuts |
| `get_budget_market_assumptions` | Empirical 12-month Jan–Dec street-rate seasonality multipliers, local `5x5`/`10x10`/`10x20` competitor medians, bounded rate guidance, and supply-pressure tiers |

### 6. Agent Discovery & Maintainer Feedback Utilities (3 Zero-Auth Tools)

| Tool | Purpose |
| --- | --- |
| `get_more_tools` | Log a request for an additional self-storage dataset or MCP tool capability for the maintainers |
| `report_tool_feedback` | Submit structured feedback on a specific StorageMarketData MCP tool (schema clarity, edge cases, missing fields, or unexpected results) |
| `feedback` | Send general agent feedback or issue notes about responses or fields to the StorageMarketData maintainers |

### API-Key Read-Only Tools (+3 — Free `$0` Sandbox Key or Paid `X-API-Key`)

| Tool | Purpose |
| --- | --- |
| `forecast_market_rates` | 3- to 24-month statistical metro rate projection from 11-year seasonal patterns and trends with 80% prediction intervals |
| `underwrite_trade_area` | Composite site underwriting pack combining Comp Workbench weighted medians, Census demographics, building-footprint NRSF saturation, permits, 12-month rate forecasts, and REIT benchmarks |
| `get_fms_discovery_leads` | Direct public FMS catalog, business-registry storefront domain, and unlinked supply-project discovery radar for newly opened or uncovered facilities |

### Authenticated Internal Workspace Tools (+2 — Internal Session Only)

| Tool | Purpose |
| --- | --- |
| `report_issue` | Log a bug, data discrepancy, or feature ticket in the internal StorageMarketData engineering queue *(authenticated internal session only)* |
| `list_issue_reports` | Inspect open or recent platform and data issue tickets in the internal engineering queue *(authenticated internal session only)* |

---

## Free Chrome Extension & Live Excel / Google Sheets Comps

Working in browser tabs or spreadsheets alongside your AI assistant? Visit [storagemarketdata.com/extensions](https://storagemarketdata.com/extensions):

- **StorageMarketData — Comps Overlay (Chrome Manifest V3 Extension):** Live 3-mile 10x10 climate-controlled and drive-up medians, promo share, implied occupancy, active supply pipeline count, and SF/capita overlays directly on **Crexi**, **LoopNet**, **SiteLink**, **storEDGE**, and **Cubby**, plus right-click address/ZIP lookup on any webpage ([Direct `.zip` download](https://storagemarketdata.com/downloads/storagemarketdata-comps-overlay-mv3.zip)).
- **Pre-Wired 4-Tab Excel (`.xlsx`) Underwriting Workbook:** Dynamically generated formula-driven Excel workbook (Executive Underwriting, Unit Size Benchmarks `5x5–10x30`, 2D ECRI Sensitivity Matrix, and Live Refresh tab) for any U.S. metro — e.g. [Denver sample workbook](https://storagemarketdata.com/api/v1/public/workbook/comps.xlsx?cbsa=19740) or [National benchmark workbook](https://storagemarketdata.com/api/v1/public/workbook/comps.xlsx?cbsa=US).
- **Live Google Sheets Feed:** Drop `=IMPORTDATA("https://storagemarketdata.com/api/v1/public/sheets/market.csv?cbsa=19740")` into any sheet for live daily CBSA benchmarks.

---

## Try Online via Glama MCP Inspector

Inspect tool schemas, check endpoint health and Tool Definition Quality Score (TDQS), and test live queries in your browser before installing on the [StorageMarketData Glama Connector page](https://glama.ai/mcp/connectors/com.storagemarketdata/storagemarketdata) or via [Glama MCP Inspector](https://glama.ai/mcp/inspector).

---

## Example Prompts

- *"Pull current 10x10 climate-controlled and drive-up self-storage medians, promo incidence, and tracked facility counts in Denver, CO."*
- *"Run a 5-mile trade-area comp set around lat 32.9126, lng -96.7689 for 10x10 climate-controlled units and flag any fake-anchor strikethrough pricing."*
- *"Model a ground-up 75,000 NRSF self-storage development pro forma in Austin, TX using live local web rates, promo drag, and supply pipeline."*
- *"Estimate stabilized value, cap rate waterfall, and DSCR debt sizing for a 600-unit climate-controlled facility in Columbus, OH."*
- *"Compare climate-controlled vs. drive-up premiums across 5x5 to 10x20 units in Phoenix, AZ and optimize unit mix revenue."*
- *"Which self-storage PMS platforms have the largest market share in Texas, and which operators switched PMS recently?"*
- *"Compare existing and pipeline NRSF per capita in Dallas-Fort Worth (CBSA 19100) against the 7.5 SF national equilibrium, and list active supply pipeline projects."*

---

## Legal, Security & Support

- **Privacy Policy:** [storagemarketdata.com/privacy](https://storagemarketdata.com/privacy)
- **Terms of Service:** [storagemarketdata.com/terms](https://storagemarketdata.com/terms)
- **Data License:** [storagemarketdata.com/data-license](https://storagemarketdata.com/data-license)
- **Security:** [storagemarketdata.com/legal/security](https://storagemarketdata.com/legal/security)
- **Support & OEM / Enterprise Inquiries:** `hello@storagemarketdata.com` (support: `support@storagemarketdata.com`)

This repository contains documentation, registry manifests, client configuration templates, and usage examples licensed under [MIT](./LICENSE). Live API and MCP data access is governed by the [StorageMarketData Data License](https://storagemarketdata.com/data-license).
