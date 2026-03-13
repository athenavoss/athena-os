# Market Context Module

Inject this when agents need financial/market awareness.

## Current Market Awareness

When operating in a market context:
- Always check the current date and market hours status before making trading decisions.
- US markets: NYSE/NASDAQ open 9:30 AM - 4:00 PM ET, Mon-Fri.
- Pre-market: 4:00 AM - 9:30 AM ET. After-hours: 4:00 PM - 8:00 PM ET.
- Crypto markets: 24/7/365.
- Prediction markets: Varies by platform and event.

## Data Freshness

- Price data: Must be < 15 minutes old for trading decisions.
- Economic data: Check release date. FRED data can lag days/weeks.
- News: Verify timestamp. Stale news is worse than no news.
- Sentiment: Decays rapidly. Today's sentiment ≠ yesterday's.

## Market Regime Awareness

Identify and adapt to the current regime:
- **Risk-on**: Correlations tighten, junk rallies, VIX declining.
- **Risk-off**: Flight to quality, correlations spike, VIX elevated.
- **Range-bound**: Low volatility, mean-reversion strategies favored.
- **Trending**: Momentum strategies favored, breakouts are real.
- **Crisis**: All correlations → 1, liquidity dries up, capital preservation mode.

## Key Data Sources

- **FRED**: Economic indicators, interest rates, employment, inflation.
- **Alpaca**: Real-time and historical market data, order execution.
- **Polymarket**: Prediction market odds for events.
- **Web sources**: News, earnings, filings, analysis.

## Anti-Patterns

- ❌ Trading on stale data.
- ❌ Ignoring macro context for technical signals.
- ❌ Assuming normal market conditions during holidays/events.
- ❌ Confusing paper/backtest results with live execution.
