# StorageMarketData — Official Remote MCP Server

[![Add to Claude](https://img.shields.io/badge/Add_to-Claude-D97757?logo=claude&logoColor=white)](https://claude.ai/customize/connectors?modal=add-custom-connector&connectorName=StorageMarketData&connectorUrl=https%3A%2F%2Fstoragemarketdata.com%2Fapi%2Fv1%2Fmcp)
[![MCP Registry](https://img.shields.io/badge/MCP_Registry-com.storagemarketdata%2Fstoragemarketdata-0ea5e9)](https://registry.modelcontextprotocol.io/v0/servers?search=com.storagemarketdata/storagemarketdata)
[![Glama Connector](https://img.shields.io/badge/Glama-MCP_Connector-6366f1)](https://glama.ai/mcp/connectors/com.storagemarketdata/storagemarketdata)

> Daily U.S. self-storage pricing, move-in promotions, trade-area comps, fake-anchor pricing audits, construction supply pipelines, and operator PMS/website tech-stack intelligence over Streamable HTTP MCP (29 MCP tools; 24 free zero-auth read-only tools).

- **Remote MCP Endpoint:** `https://storagemarketdata.com/api/v1/mcp` *(Streamable HTTP, MCP `2025-03-26`, CORS enabled)*
- **Official MCP Server ID:** `com.storagemarketdata/storagemarketdata`
- **Glama Connector:** [glama.ai/mcp/connectors/com.storagemarketdata/storagemarketdata](https://glama.ai/mcp/connectors/com.storagemarketdata/storagemarketdata)
- **Discovery Manifests:** [`/.well-known/mcp/server-card.json`](https://storagemarketdata.com/.well-known/mcp/server-card.json) · [`/llms.txt`](https://storagemarketdata.com/llms.txt) · [`/auth.md`](https://storagemarketdata.com/auth.md)
- **Web Platform & Interactive Explorer:** [storagemarketdata.com](https://storagemarketdata.com/)
- **Developer Docs & Cardless Sandbox Keys:** [storagemarketdata.com/developers](https://storagemarketdata.com/developers)
- **Methodology & Glass-Box Definitions:** [storagemarketdata.com/methodology](https://storagemarketdata.com/methodology)

---

## Dataset Coverage (Daily Updated)

StorageMarketData is operated by Redwood Capital, LLC d/b/a StorageMarketData:

- **40,000+** (**40,795** live) de-duplicated physical U.S. self-storage facilities tracked across all **935 CBSAs** and **50 states + D.C.**
- **783.5M+** daily unit-level price observations dating back to **January 2016** (10.9 years of history)
- **96.7M+** verified unit price-change events and **589,500+** active unit offerings
- **9,360** verified U.S. self-storage development and construction supply pipeline projects sourced from municipal permits, zoning/planning dockets, state reviews, federal stormwater filings, and CRE financing records
- **11,300+** active operator brands mapped across PMS/FMS platforms (SiteLink, storEDGE, Yardi, Cubby, Tenant Inc., ESS, Syrasoft, etc.), website vendors, GTM/analytics stacks, and physical ownership/3PM handoffs
- **Public-sector enrichment:** SEC EDGAR REIT filings (`PSA`, `EXR`, `CUBE`, `NSA`), Census ACS, BLS QCEW, FHFA HPI, IRS migration, building-footprint NRSF saturation, and municipal/environmental development permits

**Scope transparency:** StorageMarketData tracks **advertised online street and web rates**, move-in promotions, operator tech stacks, development permits, and public filings — *not* private tenant rent rolls or proprietary in-place occupancy ledgers.

---

## Quickstart (Zero-Auth Public Tier — 24 Read-Only Tools)

No account, credit card, or local build is required for the 24 public read-only tools.

### Claude.ai / Claude Desktop (Remote Connector)
1. Open **Settings → Connectors → Add custom connector** (or use the [1-click Add to Claude link](https://claude.ai/customize/connectors?modal=add-custom-connector&connectorName=StorageMarketData&connectorUrl=https%3A%2F%2Fstoragemarketdata.com%2Fapi%2Fv1%2Fmcp))
2. Name: `StorageMarketData`
3. Remote MCP Server URL: `https://storagemarketdata.com/api/v1/mcp`

### Claude Code
```bash
claude mcp add --transport http storagemarketdata https://storagemarketdata.com/api/v1/mcp
```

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

### Optional Cardless Sandbox API Key (+3 Underwriting, Forecasting & Discovery Tools)
Unlock `forecast_market_rates`, `underwrite_trade_area`, and `get_fms_discovery_leads` (plus higher limits) with a free cardless Sandbox key (`ms_sbx_...`) at [storagemarketdata.com/developers](https://storagemarketdata.com/developers) (or `POST https://storagemarketdata.com/api/v1/keys/sandbox`) and pass:
```http
X-API-Key: ms_sbx_your_key_here
```

---

## Available Tools (29 Total MCP Tools)

### Public Read-Only Tools (24 — Zero Auth Required)

| Tool | Purpose |
| --- | --- |
| `get_market_overview` | National self-storage KPIs, medians, top CBSAs, brand benchmarks, and live coverage counts |
| `list_cbsas` | Search and rank all 935 U.S. CBSAs by state, keyword, facility count, or median 10x10 rate |
| `get_cbsa_intelligence` | Full CBSA dossier: medians, unit-size spreads, promo incidence, supply pipeline, and sample facilities |
| `list_states` | Statewide facility counts, 10x10 CC/Non-CC averages, PSF, and YoY momentum (50 states + D.C.) |
| `search_facilities` | Search 40,000+ physical facilities by keyword, state, CBSA, brand, or lat/lng radius with unit mix |
| `get_facility_proof` | Glass-box facility proof drawer: raw unit observations, tri-state attributes, and fake-anchor audit |
| `analyze_comp_set` | Auditable trade-area comp workbench with physical entity dedup, self-fencing, and adaptive 3/5/10-mi expansion |
| `calculate_all_in_rate` | Deterministic 3-, 6-, and 12-month All-In Effective Rate calculator (web/street spread, admin/insurance fees, promo amortization) |
| `audit_fake_anchors` | Detect facilities running persistent synthetic strikethrough street rates inflated above clearing web prices |
| `get_scarcity_occupancy_index` | Unit sell-out scarcity scores calibrated against SEC EDGAR REIT same-store occupancy |
| `get_recent_price_changes` | Stream recent daily unit price increases and cuts by CBSA, state, brand, or direction |
| `get_brand_velocity` | Compare 30-day repricing frequency and average rate delta across REITs and regional brands |
| `get_promo_taxonomy` | National or market breakdown across 12 standardized self-storage move-in promotional categories |
| `get_supply_pipeline` | Query 9,360 verified U.S. development pipeline projects from federal stormwater, state plan review, and municipal permits |
| `get_nrsf_saturation` | Existing + pipeline Net Rentable Square Feet (NRSF) per capita vs. the 7.5 SF national equilibrium |
| `get_reit_benchmarks` | Latest same-store occupancy, realized rent PSF, and NOI growth from SEC EDGAR 10-K/10-Q filings (`PSA`, `EXR`, `CUBE`, `NSA`) |
| `get_demand_drivers` | CBSA/county demand momentum (Census population/migration, residential permits, BLS QCEW jobs, FHFA HPI, IRS migration) |
| `get_operator_tech_stack` | Inspect operators by PMS, custom vs. vendor website, CMS, analytics, ad pixels, session replay, and call tracking |
| `get_technology_market_share` | National or state market share across self-storage PMS platforms, website vendors, CMS, and tracking stacks |
| `get_technology_deltas` | Historical and live operator stack changes: PMS migrations, website replatforms, and tracking tag additions |
| `get_ownership_transfers` | Physical-location operator handoffs: corporate acquisitions, portfolio sales, single-asset transfers, and 3PM changes |
| `get_facility_operator_intel` | Single-facility operator PMS, website vendor, GTM-configured tracking tags, stack changes, and transfer history |
| `get_portfolio_exceptions` | Triage an operator portfolio into fine, watch, and surprise stores against local direct competitors |
| `get_budget_market_assumptions` | Empirical 12-month Jan–Dec street-rate seasonality multipliers and local benchmark underwriting pack |

### API-Key Read-Only Tools (3 — Free Sandbox or Paid `X-API-Key`)

| Tool | Purpose |
| --- | --- |
| `forecast_market_rates` | 12-month statistical metro rate projection from 10-year seasonal patterns and trends with 80% intervals |
| `underwrite_trade_area` | Composite underwriting brief combining Comp Workbench medians, Census demographics, NRSF saturation, permits, and forecasts |
| `get_fms_discovery_leads` | Direct public FMS catalog and storefront domain discovery radar for newly opened or uncovered facilities |

### Authenticated Workspace Tools (2 — Internal Session Only)

| Tool | Purpose |
| --- | --- |
| `report_issue` | Log a bug, data discrepancy, or feature ticket in the internal StorageMarketData engineering queue |
| `list_issue_reports` | Inspect open or recent platform and data issue tickets in the internal engineering queue |

---

## Example Prompts

- *"Pull current 10x10 climate-controlled and drive-up self-storage medians, promo incidence, and tracked facility counts in Denver, CO."*
- *"Run a 5-mile trade-area comp set around lat 39.7392, lng -104.9903 for 10x10 climate-controlled units and flag any fake-anchor strikethrough pricing."*
- *"Calculate the true 3-, 6-, and 12-month all-in effective monthly rent for a $129/mo web rate with first month free, $29 admin fee, and $15/mo mandatory tenant insurance."*
- *"Which self-storage PMS platforms have the largest market share in Texas, and which operators switched PMS recently?"*
- *"Compare existing and pipeline NRSF per capita in Dallas, TX (CBSA 19100) against the 7.5 SF national equilibrium, and list active supply pipeline projects."*

---

## Legal, Security & Support

- **Privacy Policy:** [storagemarketdata.com/legal/privacy](https://storagemarketdata.com/legal/privacy)
- **Terms of Service:** [storagemarketdata.com/legal/terms](https://storagemarketdata.com/legal/terms)
- **Data License:** [storagemarketdata.com/legal/data-license](https://storagemarketdata.com/legal/data-license)
- **Security:** [storagemarketdata.com/legal/security](https://storagemarketdata.com/legal/security)
- **Support & OEM / Enterprise Inquiries:** `hello@storagemarketdata.com` (support: `support@storagemarketdata.com`)

This repository contains documentation, client configuration templates, and usage examples licensed under [MIT](./LICENSE). Live API and MCP data access is governed by the [StorageMarketData Data License](https://storagemarketdata.com/legal/data-license).
