#!/usr/bin/env bash
# Live smoke examples for the MarketSentry by VanWest Remote MCP Server.
# Requires no API key for all 24 public read-only tools.
set -eu

ENDPOINT="https://marketsentry.vanwestpartners.com/api/v1/mcp"

echo "=== 1. List public tools ==="
curl -sS -X POST "$ENDPOINT" \
  -H "Content-Type: application/json" \
  -H "Accept: application/json, text/event-stream" \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/list","params":{}}' | python3 -c '
import sys, json
raw = sys.stdin.read()
for line in raw.splitlines():
    if line.startswith("data: "):
        raw = line[6:]
        break
d = json.loads(raw)
tools = d["result"]["tools"]
print(f"Found {len(tools)} public tools:", ", ".join(t["name"] for t in tools[:6]), "...")
'

echo "=== 2. National Market Overview ==="
curl -sS -X POST "$ENDPOINT" \
  -H "Content-Type: application/json" \
  -H "Accept: application/json, text/event-stream" \
  -d '{"jsonrpc":"2.0","id":2,"method":"tools/call","params":{"name":"get_market_overview","arguments":{}}}' | python3 -c '
import sys, json
raw = sys.stdin.read()
for line in raw.splitlines():
    if line.startswith("data: "):
        raw = line[6:]
        break
d = json.loads(raw)
payload = json.loads(d["result"]["content"][0]["text"])
cov = payload["data"]["public_stats"]["coverage"]
print("Coverage:", cov["physical_facilities_label"], "facilities |", cov["historical_unit_observations_label"], "observations |", cov["us_cbsas"], "CBSAs")
'

echo "=== 3. Denver CBSA (19740) Intelligence ==="
curl -sS -X POST "$ENDPOINT" \
  -H "Content-Type: application/json" \
  -H "Accept: application/json, text/event-stream" \
  -d '{"jsonrpc":"2.0","id":3,"method":"tools/call","params":{"name":"get_cbsa_intelligence","arguments":{"cbsa_code":"19740"}}}' | python3 -c '
import sys, json
raw = sys.stdin.read()
for line in raw.splitlines():
    if line.startswith("data: "):
        raw = line[6:]
        break
d = json.loads(raw)
payload = json.loads(d["result"]["content"][0]["text"])
print("Denver CBSA:", payload.get("canonical_url"), "| keys:", list(payload.get("data", {}).keys())[:6])
'
