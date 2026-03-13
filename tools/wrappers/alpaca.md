# Alpaca API Wrapper

Trading API for equities and crypto. Supports paper trading.

## Endpoints

- **Base URL (Paper):** `https://paper-api.alpaca.markets`
- **Base URL (Live):** `https://api.alpaca.markets`
- **Market Data:** `https://data.alpaca.markets`

## Authentication

```
APCA-API-KEY-ID: {key}
APCA-API-SECRET-KEY: {secret}
```

Stored in VAULT. Never hardcode.

## Paper vs Live

- **Always default to paper trading** unless explicitly switched to live
- Paper and live use different API keys
- Paper account resets available via dashboard
- All development and testing MUST use paper

## Crypto vs Equity Differences

### Order Types

| Feature | Equities | Crypto |
|---------|----------|--------|
| Market orders | ✅ | ✅ |
| Limit orders | ✅ | ✅ |
| Stop orders | ✅ | ❌ (use stop_limit) |
| Stop-limit | ✅ | ✅ |
| Trailing stop | ✅ | ❌ |

### Crypto-Specific

- Crypto symbols use format: `BTC/USD`, `ETH/USD`
- Crypto trades 24/7 (no market hours)
- Fractional quantities supported
- **Stop orders not supported for crypto** — use stop_limit instead

### Equity Tick Rules

- Equities must respect minimum tick sizes
- Prices > $1.00: tick size = $0.01
- Prices < $1.00: tick size = $0.0001
- Limit/stop prices that don't align with tick size will be rejected

## Rate Limits

- 200 requests per minute across all endpoints
- Order submissions: same pool
- Market data: separate pool, also 200/min

## Error Handling

| Code | Meaning | Action |
|------|---------|--------|
| 200 | Success | Process response |
| 403 | Forbidden | Check API keys |
| 404 | Not found | Check symbol/order ID |
| 422 | Unprocessable | Check parameters (tick rules, qty) |
| 429 | Rate limited | Wait and retry |
| 500 | Server error | Retry with backoff |

## Common Series IDs for Bars

- Equities: `AAPL`, `SPY`, `QQQ`, `TSLA`
- Crypto: `BTC/USD`, `ETH/USD`, `SOL/USD`
