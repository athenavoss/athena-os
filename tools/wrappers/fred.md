# FRED API Wrapper

Federal Reserve Economic Data. Free API for economic indicators.

## Base URL

`https://api.stlouisfed.org/fred`

## Authentication

```
api_key={FRED_API_KEY}
```

Stored in VAULT.

## Key Series IDs

| Series ID | Name | Frequency | Use Case |
|-----------|------|-----------|----------|
| `GDP` | Gross Domestic Product | Quarterly | Economic growth |
| `UNRATE` | Unemployment Rate | Monthly | Labor market |
| `CPIAUCSL` | Consumer Price Index | Monthly | Inflation |
| `DFF` | Federal Funds Rate | Daily | Fed policy |
| `T10Y2Y` | 10Y-2Y Treasury Spread | Daily | Recession indicator |
| `T10YIE` | 10Y Breakeven Inflation | Daily | Inflation expectations |
| `VIXCLS` | VIX (CBOE Volatility) | Daily | Market fear |
| `DGS10` | 10-Year Treasury Rate | Daily | Risk-free rate |
| `DGS2` | 2-Year Treasury Rate | Daily | Short-term rates |
| `BAMLH0A0HYM2` | High Yield Spread | Daily | Credit risk |
| `M2SL` | M2 Money Supply | Monthly | Liquidity |
| `WALCL` | Fed Balance Sheet | Weekly | QE/QT tracking |
| `ICSA` | Initial Jobless Claims | Weekly | Labor market |
| `RSAFS` | Retail Sales | Monthly | Consumer spending |
| `HOUST` | Housing Starts | Monthly | Housing market |

## Rate Limits

- **120 requests per minute**
- Batch requests where possible
- Cache responses — economic data updates infrequently

## Common Queries

```
# Latest observation
/fred/series/observations?series_id=DFF&sort_order=desc&limit=1

# Date range
/fred/series/observations?series_id=GDP&observation_start=2024-01-01&observation_end=2026-03-13

# Series metadata
/fred/series?series_id=UNRATE
```

## Tips

- Most series have a `realtime_start`/`realtime_end` for vintage data
- Use `units=chg` for change, `units=pch` for percent change
- `frequency=a` to aggregate to annual, `m` for monthly, etc.
