# Polymarket Wrapper

Prediction market data via Gamma API. No authentication needed.

## Endpoint

`GET https://gamma-api.polymarket.com/markets`

## Authentication

**None required.** Public read-only API.

## Query Parameters

| Parameter | Type | Description |
|-----------|------|-------------|
| `limit` | number | Max results (default 10) |
| `offset` | number | Pagination offset |
| `active` | boolean | Only active markets |
| `closed` | boolean | Only closed markets |
| `order` | string | Sort field |
| `ascending` | boolean | Sort direction |

## Response Structure

```json
{
  "id": "market-id",
  "question": "Will X happen by Y?",
  "outcomes": ["Yes", "No"],
  "outcomePrices": ["0.65", "0.35"],
  "volume": "1250000",
  "liquidity": "500000",
  "endDate": "2026-04-01T00:00:00Z",
  "active": true,
  "category": "Politics"
}
```

## Trading-Relevant Filtering

For ATHENA OS, focus on markets relevant to trading decisions:

- **Crypto markets** — BTC price predictions, ETF approvals
- **Economic** — Fed rate decisions, inflation forecasts
- **Geopolitical** — Events that move markets
- **Technology** — AI developments, regulatory actions

### Useful Queries

```
# Active markets, high volume
/markets?active=true&order=volume&ascending=false&limit=20

# Search by keyword
/markets?active=true&limit=10  (then filter client-side by question text)
```

## Use Cases

1. **Sentiment gauge** — Market prices = crowd probability estimates
2. **Event hedging** — Know what events are priced and at what probability
3. **Contrarian signals** — Extreme prices (>90% or <10%) worth noting
4. **Macro context** — What does the crowd expect for Fed, elections, etc.

## Rate Limits

No documented limits, but be reasonable (~60 requests/minute max).
