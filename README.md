# MarketSentry by VanWest — Official Remote MCP Server

[![MarketSentry by VanWest MCP connector](https://glama.ai/mcp/connectors/com.vanwestpartners/marketsentry/badges/score.svg)](https://glama.ai/mcp/connectors/com.vanwestpartners/marketsentry)
[![Add to Claude](https://img.shields.io/badge/Add_to-Claude-D97757?logo=claude&logoColor=white)](https://claude.ai/customize/connectors?modal=add-custom-connector&connectorName=MarketSentry%20by%20VanWest&connectorUrl=https%3A%2F%2Fmarketsentry.vanwestpartners.com%2Fapi%2Fv1%2Fmcp)
[![MCP Registry](https://img.shields.io/badge/MCP_Registry-com.vanwestpartners%2Fmarketsentry-0ea5e9)](https://registry.modelcontextprotocol.io/v0/servers?search=com.vanwestpartners/marketsentry)

> Live U.S. self-storage market intelligence, trade-area comps, fake-anchor pricing audits, construction supply pipelines, and operator PMS/website tech-stack intel over Streamable HTTP MCP.

- **Remote MCP Endpoint:** `https://marketsentry.vanwestpartners.com/api/v1/mcp` *(Streamable HTTP, MCP `2025-03-26`, CORS enabled)*
- **Official MCP Registry:** `com.vanwestpartners/marketsentry` (`https://registry.modelcontextprotocol.io`)
- **Glama Connector Listing (Rated `A`):** [glama.ai/mcp/connectors/com.vanwestpartners/marketsentry](https://glama.ai/mcp/connectors/com.vanwestpartners/marketsentry) — browse tools, inspect schema quality, or test live in [MCP Inspector](https://glama.ai/mcp/inspector)
- **Discovery Manifest:** `https://marketsentry.vanwestpartners.com/.well-known/mcp/server-card.json`
- **Web Platform & Interactive Explorer:** [marketsentry.vanwestpartners.com](https://marketsentry.vanwestpartners.com/)
- **Developer Docs & Cardless Sandbox Keys:** [marketsentry.vanwestpartners.com/developers](https://marketsentry.vanwestpartners.com/developers)
- **Methodology & Glass-Box Definitions:** [marketsentry.vanwestpartners.com/methodology](https://marketsentry.vanwestpartners.com/methodology)

---

## Dataset Coverage (Daily Updated)

MarketSentry is built and operated by [VanWest Partners](https://www.vanwestpartners.com/) (Denver, CO), a self-storage private equity and operations firm:

- **40,700+** de-duplicated physical U.S. self-storage facilities tracked across all **935 CBSAs** and **50 states + D.C.**
- **781.9M+** daily unit-level price observations dating back to **January 2016** (10.9 years of history)
- **96.5M+** verified unit price-change events and **589,000+** active unit offerings
- **11,300+** active operator brands mapped across PMS/FMS platforms (SiteLink, storEDGE, Yardi, Cubby, Tenant Inc., ESS, Syrasoft, etc.), website vendors, GTM/analytics stacks, and physical ownership/3PM handoffs
- **Public-sector enrichment:** SEC EDGAR REIT filings (`PSA`, `EXR`, `CUBE`, `NSA`), Census ACS, BLS QCEW, FHFA HPI, building-footprint NRSF saturation, and municipal/environmental development permits

**Scope transparency:** MarketSentry tracks **advertised online street and web rates**, move-in promotions, operator tech stacks, and public filings/permits — *not* private tenant rent rolls or proprietary in-place occupancy ledgers.

---

## Quickstart (Zero-Auth Public Tier — 24 Read-Only Tools)

No account, credit card, or local build is required for the 24 public read-only tools.

### Claude.ai / Claude Desktop (Remote Connector)
1. Open **Settings → Connectors → Add custom connector**
2. Name: `MarketSentry by VanWest`
3. Remote MCP Server URL: `https://marketsentry.vanwestpartners.com/api/v1/mcp`

### Claude Code
```bash
claude mcp add --transport http marketsentry https://marketsentry.vanwestpartners.com/api/v1/mcp
```

### Cursor (`~/.cursor/mcp.json`)
```json
{
  "mcpServers": {
    "marketsentry": {
      "url": "https://marketsentry.vanwestpartners.com/api/v1/mcp"
    }
  }
}
```

### VS Code Copilot (`.vscode/mcp.json`)
```json
{
  "servers": {
    "marketsentry": {
      "type": "http",
      "url": "https://marketsentry.vanwestpartners.com/api/v1/mcp"
    }
  }
}
```

### OpenAI Codex CLI
```bash
codex mcp add marketsentry --url https://marketsentry.vanwestpartners.com/api/v1/mcp
```

### Direct JSON-RPC Test (`curl`)
```bash
curl -sS -X POST https://marketsentry.vanwestpartners.com/api/v1/mcp \
  -H "Content-Type: application/json" \
  -H "Accept: application/json, text/event-stream" \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/call","params":{"name":"get_market_overview","arguments":{}}}'
```

### Optional Cardless Sandbox API Key (+3 Underwriting & Forecasting Tools)
Unlock `forecast_market_rates`, `underwrite_trade_area`, and `get_fms_discovery_leads` (plus higher rate limits) with a free cardless Sandbox key (`ms_sbx_...`) at [marketsentry.vanwestpartners.com/developers](https://marketsentry.vanwestpartners.com/developers) and pass:
```http
X-API-Key: ms_sbx_your_key_here
```

---

## Available Tools

### Public Read-Only Tools (24 — Zero Auth Required)

| Tool | Purpose |
| --- | --- |
| `get_market_overview` | National self-storage KPIs, medians, top CBSAs, brand benchmarks, and live coverage counts |
| `list_cbsas` | Search and rank all 935 U.S. CBSAs by state, keyword, facility count, or median 10x10 rate |
| `get_cbsa_intelligence` | Full CBSA dossier: medians, unit-size spreads, promo incidence, and sample facilities |
| `list_states` | Statewide facility counts, 10x10 CC/Non-CC averages, PSF, and YoY momentum (50 states + D.C.) |
| `search_facilities` | Search facilities by keyword, state, CBSA, brand, or lat/lng radius with unit mix |
| `get_facility_proof` | Glass-box facility proof drawer: raw unit observations, tri-state attributes, and fake-anchor audit |
| `analyze_comp_set` | Auditable trade-area comp workbench with physical entity dedup, self-fencing, and adaptive 3/5/10-mi expansion |
| `calculate_all_in_rate` | Deterministic 3-, 6-, and 12-month All-In Effective Rate calculator (web/street spread, admin/insurance fees, promo amortization) |
| `audit_fake_anchors` | Detect facilities running persistent synthetic strikethrough street rates inflated above clearing web prices |
| `get_scarcity_occupancy_index` | Unit sell-out scarcity scores calibrated against SEC EDGAR REIT same-store occupancy |
| `get_recent_price_changes` | Stream recent daily unit price increases and cuts by CBSA, state, brand, or direction |
| `get_brand_velocity` | Compare 30-day repricing frequency and average rate delta across REITs and regional brands |
| `get_promo_taxonomy` | National or market breakdown across 12 standardized self-storage move-in promotional categories |
| `get_supply_pipeline` | Verified U.S. development pipeline projects from federal stormwater, state plan review, and municipal permits |
| `get_nrsf_saturation` | Existing + pipeline Net Rentable Square Feet (NRSF) per capita vs. the 7.5 SF national equilibrium |
| `get_reit_benchmarks` | Latest same-store occupancy, realized rent PSF, and NOI growth from SEC EDGAR 10-K/10-Q filings (`PSA`, `EXR`, `CUBE`, `NSA`) |
| `get_demand_drivers` | CBSA/county demand momentum (Census population/migration, residential permits, BLS QCEW jobs, FHFA HPI) |
| `get_operator_tech_stack` | Inspect operators by PMS, custom vs. vendor website, CMS, analytics, ad pixels, session replay, and call tracking |
| `get_technology_market_share` | National or state market share across self-storage PMS platforms, website vendors, CMS, and tracking stacks |
| `get_technology_deltas` | Historical and live operator stack changes: PMS migrations, website replatforms, and tracking tag additions |
| `get_ownership_transfers` | Physical-location operator handoffs: corporate acquisitions, portfolio sales, single-asset transfers, and 3PM changes |
| `get_facility_operator_intel` | Single-facility operator PMS, website vendor, GTM-configured tracking tags, stack changes, and transfer history |
| `get_portfolio_exceptions` | Triage an operator portfolio into fine, watch, and surprise stores against local direct competitors |
| `get_budget_market_assumptions` | Empirical 12-month Jan–Dec street-rate seasonality multipliers and local benchmark underwriting pack |

### Authenticated Read-Only Tools (3 — Free Sandbox or Pro API Key)

| Tool | Purpose |
| --- | --- |
| `forecast_market_rates` | 12-month statistical metro rate projection from 10-year seasonal patterns and trends with 80% intervals |
| `underwrite_trade_area` | Composite underwriting brief combining Comp Workbench medians, Census demographics, NRSF saturation, permits, and forecasts |
| `get_fms_discovery_leads` | Direct public FMS catalog and storefront domain discovery radar for newly opened or uncovered facilities |

---

## Example Prompts

- *"Pull current 10x10 climate-controlled and drive-up self-storage medians, promo incidence, and tracked facility counts in Denver, CO."*
- *"Run a 5-mile trade-area comp set around lat 39.7392, lng -104.9903 for 10x10 climate-controlled units and flag any fake-anchor strikethrough pricing."*
- *"Calculate the true 3-, 6-, and 12-month all-in effective monthly rent for a $129/mo web rate with first month free, $29 admin fee, and $15/mo mandatory tenant insurance."*
- *"Which self-storage PMS platforms have the largest market share in Texas, and which operators switched PMS recently?"*
- *"Compare existing and pipeline NRSF per capita in Dallas, TX (CBSA 19100) against the 7.5 SF national equilibrium."*

---

## Legal, Security & Support

- **Privacy Policy:** [marketsentry.vanwestpartners.com/legal/privacy](https://marketsentry.vanwestpartners.com/legal/privacy)
- **Terms of Service:** [marketsentry.vanwestpartners.com/legal/terms](https://marketsentry.vanwestpartners.com/legal/terms)
- **Data License:** [marketsentry.vanwestpartners.com/legal/data-license](https://marketsentry.vanwestpartners.com/legal/data-license)
- **Security:** [marketsentry.vanwestpartners.com/legal/security](https://marketsentry.vanwestpartners.com/legal/security)
- **Support & OEM / Enterprise Inquiries:** `hello@marketsentry.vanwestpartners.com`

This repository contains documentation, client configuration templates, and usage examples licensed under [MIT](./LICENSE). Live API and MCP data access is governed by the [MarketSentry Data License](https://marketsentry.vanwestpartners.com/legal/data-license).
