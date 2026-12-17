#!/usr/bin/env bash
# Live smoke examples for the MarketSentry by VanWest Remote MCP Server.
# Requires no API key for all 24 public read-only tools.
set -euo pipefail

ENDPOINT="https://marketsentry.vanwestpartners.com/api/v1/mcp"

echo "=== 1. List public tools ==="
curl -sS -X POST "$ENDPOINT" \
  -H "Content-Type: application/json" \
  -H "Accept: application/json, text/event-stream" \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/list","params":{}}' | head -c 500
echo -e "\n"

echo "=== 2. National Market Overview ==="
curl -sS -X POST "$ENDPOINT" \
  -H "Content-Type: application/json" \
  -H "Accept: application/json, text/event-stream" \
  -d '{"jsonrpc":"2.0","id":2,"method":"tools/call","params":{"name":"get_market_overview","arguments":{}}}' | head -c 500
echo -e "\n"

echo "=== 3. Denver CBSA (19740) Intelligence ==="
curl -sS -X POST "$ENDPOINT" \
  -H "Content-Type: application/json" \
  -H "Accept: application/json, text/event-stream" \
  -d '{"jsonrpc":"2.0","id":3,"method":"tools/call","params":{"name":"get_cbsa_intelligence","arguments":{"cbsa_code":"19740"}}}' | head -c 500
echo -e "\n"
