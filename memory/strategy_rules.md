# Trading Strategy Rules
**Version**: 1.0  
**Last Updated**: 2026-05-24  
**Status**: Active

## Core Philosophy
"Buy low, sell high" using disciplined risk management and multi-source confirmation.

## Entry Rules (ALL must be true)
1. ✅ **Trader Alignment**: At least 3 out of 5 followed traders show similar bias
2. ✅ **Technical Confirmation**: TradingView indicator signals entry
3. ✅ **Institutional Flow**: Market movers data supports direction (preferred but not required)
4. ✅ **Risk Check**: Position size approved by Risk Manager Agent
5. ✅ **Time Filter**: Only trade during active market hours (9:30 AM - 3:30 PM EST)

## Position Sizing
- **Max risk per trade**: 1.5% of account balance
- **Position size formula**: `(Account Balance × 0.015) / (Entry - Stop Loss)`
- **Max concurrent positions**: 4

## Stop-Loss Rules (MANDATORY)
- Every trade MUST have a stop-loss before execution
- Stop placement: Below recent swing low (longs) or above swing high (shorts)
- Trailing stop: Activated after +1.5% profit, trails at 0.75%

## Exit Rules
- **Take Profit**: 3% minimum (targeting 3-5% monthly = ~1.5% per winning trade)
- **Time-based**: Close all positions by 3:45 PM EST (no overnight holds during paper trading)
- **Loss Limit**: If trade hits -1.5%, exit immediately (no averaging down)

## Circuit Breakers
- **Daily**: If 2 consecutive losses, pause trading for rest of day
- **Weekly**: If drawdown exceeds -5%, pause all trading and trigger strategy review

## Prohibited Actions
- ❌ No trading during major news events (Fed announcements, NFP)
- ❌ No revenge trading after losses
- ❌ No position sizing above calculated limits
- ❌ No trades without stop-loss
- ❌ No crypto entries after 2:00 PM EST (low liquidity)

## Learning Mechanism
Every Friday, Supervisor Agent reviews:
- Win rate this week vs. last 4 weeks
- Which trader's signals had highest accuracy
- Whether to adjust entry criteria

---
**Notes**: This document is updated automatically by Weekly Review Agent based on performance data.
