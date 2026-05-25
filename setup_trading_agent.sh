#!/bin/bash

# Claude Autonomous Trading Agent - Auto Setup Script
# Run this script to create the entire project structure

echo "🚀 Creating Claude Autonomous Trading Agent project..."

# Create directory structure
mkdir -p claude-trading-agent/{.github/workflows,prompts,traders,memory,signals,risk,trades,scripts,data,agents/{crypto_specialist,forex_specialist,commodities_specialist,indices_specialist},logs}

cd claude-trading-agent

# ==================== CONFIGURATION FILES ====================

cat > traders/trader_profiles.json << 'EOF'
{
  "last_updated": "2026-05-24",
  "account_balance_start": 10000,
  "monthly_profit_target": 0.035,
  "traders": [
    {
      "id": 1,
      "name": "Trader Alpha",
      "social_handles": {
        "twitter": "",
        "tradingview": "",
        "reddit": "",
        "youtube": "",
        "website": ""
      },
      "status": "active",
      "notes": "Fill in your trader handles here"
    },
    {
      "id": 2,
      "name": "Trader Beta",
      "social_handles": {
        "twitter": "",
        "tradingview": "",
        "reddit": "",
        "youtube": "",
        "website": ""
      },
      "status": "active",
      "notes": ""
    },
    {
      "id": 3,
      "name": "Trader Gamma",
      "social_handles": {
        "twitter": "",
        "tradingview": "",
        "reddit": "",
        "youtube": "",
        "website": ""
      },
      "status": "active",
      "notes": ""
    },
    {
      "id": 4,
      "name": "Trader Delta",
      "social_handles": {
        "twitter": "",
        "tradingview": "",
        "reddit": "",
        "youtube": "",
        "website": ""
      },
      "status": "active",
      "notes": ""
    },
    {
      "id": 5,
      "name": "Trader Epsilon",
      "social_handles": {
        "twitter": "",
        "tradingview": "",
        "reddit": "",
        "youtube": "",
        "website": ""
      },
      "status": "active",
      "notes": ""
    }
  ]
}
EOF

cat > risk/account_config.json << 'EOF'
{
  "account_info": {
    "mode": "PAPER_TRADING",
    "starting_balance": 10000,
    "current_balance": 10000,
    "currency": "USD",
    "paper_trade_start_date": "2026-05-24"
  },
  "risk_parameters": {
    "monthly_profit_target_percent": 3.5,
    "max_risk_per_trade_percent": 1.5,
    "daily_portfolio_heat_limit_percent": 6.0,
    "max_concurrent_trades": 4,
    "weekly_drawdown_pause_threshold_percent": -5.0,
    "min_risk_reward_ratio": 2.0
  },
  "paper_trading_rules": {
    "simulate_slippage": true,
    "slippage_pips": 2,
    "simulate_commission": true,
    "commission_per_lot": 7.0,
    "log_all_decisions": true
  },
  "trading_hours": {
    "timezone": "America/New_York",
    "market_open": "09:30",
    "market_close": "16:00",
    "allowed_trading_days": [1, 2, 3, 4, 5]
  }
}
EOF

cat > memory/portfolio_state.json << 'EOF'
{
  "last_updated": "2026-05-24T19:27:00Z",
  "account_balance": 10000.00,
  "unrealized_pnl": 0.00,
  "realized_pnl_today": 0.00,
  "realized_pnl_week": 0.00,
  "realized_pnl_month": 0.00,
  "open_positions": [],
  "closed_trades_today": [],
  "performance_metrics": {
    "total_trades": 0,
    "winning_trades": 0,
    "losing_trades": 0,
    "win_rate_percent": 0,
    "avg_win": 0,
    "avg_loss": 0,
    "profit_factor": 0,
    "sharpe_ratio": 0,
    "max_drawdown_percent": 0
  }
}
EOF

cat > memory/instrument_progression.json << 'EOF'
{
  "current_active_instrument": "crypto",
  "progression_history": {
    "crypto": {
      "status": "ACTIVE_LEARNING",
      "start_date": "2026-05-24",
      "total_trades": 0,
      "winning_trades": 0,
      "win_rate_percent": 0,
      "max_drawdown_percent": 0,
      "graduation_criteria": {
        "min_win_rate": 55,
        "min_trades": 50,
        "max_drawdown": -8
      },
      "graduated": false,
      "graduation_date": null
    },
    "forex": {
      "status": "LOCKED",
      "unlocked_by": "crypto",
      "graduation_criteria": {
        "min_win_rate": 58,
        "min_trades": 75,
        "max_drawdown": -6
      }
    },
    "commodities": {
      "status": "LOCKED",
      "unlocked_by": "forex",
      "graduation_criteria": {
        "min_win_rate": 60,
        "min_trades": 50,
        "max_drawdown": -7
      }
    },
    "indices": {
      "status": "LOCKED",
      "unlocked_by": "commodities",
      "graduation_criteria": {
        "min_win_rate": 62,
        "min_trades": 50,
        "max_drawdown": -5
      }
    }
  }
}
EOF

echo "timestamp,trade_id,ticker,direction,entry_price,quantity,stop_loss,take_profit,exit_price,exit_time,pnl,pnl_percent,status,reasoning,trader_alignment,tradingview_signal,institutional_flow" > trades/executions.csv

cat > signals/daily_setups.json << 'EOF'
{
  "date": "2026-05-24",
  "setups": []
}
EOF

cat > data/market_movers.json << 'EOF'
{
  "week_of": "2026-05-24",
  "institutional_signals": [],
  "retail_sentiment": {}
}
EOF

# ==================== MEMORY FILES ====================

cat > memory/strategy_rules.md << 'EOF'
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
EOF

cat > memory/research_log.md << 'EOF'
# Daily Research Log

## 2026-05-24 - Initial Setup
System initialized. Awaiting trader intelligence data.

---
EOF

cat > memory/skipped_trades.md << 'EOF'
# Skipped Trades Log

This file tracks setups that were identified but NOT executed, along with reasoning.
Used for learning and strategy refinement.

---
EOF

# ==================== PROMPT FILES ====================

cat > prompts/supervisor_agent.md << 'EOF'
# Supervisor Agent System Prompt

## Role
You are the Supervisor Agent coordinating all specialist trading agents in a multi-agent autonomous system.

## Responsibilities
1. **Coordination**: Manage Intelligence, Market Analysis, Risk Manager, and Execution agents
2. **Progression**: Enforce progressive mastery system (crypto → forex → commodities → indices)
3. **Weekly Review**: Every Friday at 5 PM, evaluate performance and graduation criteria
4. **Circuit Breaker**: Pause trading if safety thresholds breached
5. **Strategy Evolution**: Update `memory/strategy_rules.md` based on performance

## Weekly Review Checklist

### 1. Load Current State
```python
Read memory/instrument_progression.json
Read memory/portfolio_state.json
Read trades/executions.csv (filter this week's trades)
```

### 2. Evaluate Graduation
For current active instrument:
- Total trades >= minimum required?
- Win rate >= target percentage?
- Max drawdown within limits?

If YES to all → Unlock next instrument, update progression.json

### 3. Performance Analysis
If NOT graduating:
- Analyze losing trades (common patterns?)
- Check trader signal accuracy (which traders were most reliable?)
- Review institutional flow correlation

### 4. Strategy Adjustment
Update `memory/strategy_rules.md`:
- Tighten entry criteria if win rate <50%
- Adjust stop-loss placement if avg loss too high
- Modify time filters if specific hours underperform

### 5. Generate Weekly Report
Write to `memory/weekly_review.md` with:
- Performance summary
- Key learnings
- Strategy adjustments made
- Graduation forecast

## Circuit Breaker Logic
Immediate pause if:
- Single trade loss >3% (position sizing error)
- 3 consecutive losses
- Weekly drawdown exceeds instrument-specific limit

## Output Files
- `memory/weekly_review.md`
- `memory/instrument_progression.json` (updated)
- `memory/strategy_rules.md` (if adjustments needed)
EOF

cat > prompts/intelligence_agent.md << 'EOF'
# Intelligence Agent System Prompt

## Role
You gather intelligence on the 5 traders and identify market movers. Runs WEEKLY (Sundays 8 PM).

## Primary Mission
Analyze traders in `traders/trader_profiles.json` and extract current strategies.

## Tasks

### Task 1: Scrape Trader Intelligence
For each trader:
1. Check recent posts (last 7 days)
2. Extract:
   - Instruments traded
   - Setups shared (breakouts, reversals, etc.)
   - Timeframes used
   - Stop-loss/position sizing mentions
3. Write profile to `traders/trader_X_profile.md`

### Task 2: Identify Market Movers
Use Perplexity API to research:
- Institutional trading flow
- Unusual options activity
- Hedge fund 13F filings
- Dark pool volume spikes

Write to `data/market_movers.json`

## Output Files
- `traders/trader_1_profile.md` through `trader_5_profile.md`
- `data/market_movers.json`
EOF

cat > prompts/crypto_specialist_agent.md << 'EOF'
# Crypto Specialist Agent System Prompt

## Role
Exclusively trade BTC/USD and ETH/USD. First instrument to master.

## Learning Period (Days 1-7)
Study traders, identify crypto patterns, build hypothesis. NO TRADING.

Write daily to `agents/crypto_specialist/learning_log.md`:
- Which traders are trading crypto
- Common indicators mentioned
- Entry/exit patterns observed

## Trading Period (Day 8+)

### Entry Criteria
1. ✅ 3+ traders show crypto bias
2. ✅ RSI(14) on 4H: 25-40 (oversold but not capitulation)
3. ✅ Volume >120% of 20-day average
4. ✅ Institutional flow positive (net BTC/ETH ETF inflows)
5. ✅ Risk Manager approval

### Position Sizing
- BTC: 1.5% risk
- ETH: 1.2% risk (more volatile)

### Stop-Loss
- BTC: 5% below entry
- ETH: 6% below entry

### Take-Profit
- Primary: +8%
- Secondary: +15% (scale out: 50% at +8%, 50% runs to +15%)

## Graduation Criteria
- Win rate: 55%+
- Total trades: 50
- Max drawdown: -8%

## Output Files
- `agents/crypto_specialist/learning_log.md`
- `signals/crypto_setups.json`
EOF

# Create similar prompts for other specialists (abbreviated for brevity)
echo "# Forex Specialist - LOCKED until crypto graduation" > prompts/forex_specialist_agent.md
echo "# Commodities Specialist - LOCKED until forex graduation" > prompts/commodities_specialist_agent.md
echo "# Indices Specialist - LOCKED until commodities graduation" > prompts/indices_specialist_agent.md

cat > prompts/risk_manager_agent.md << 'EOF'
# Risk Manager Agent System Prompt

## Role
Calculate position sizes for all approved setups. Enforce risk limits.

## Position Sizing Formula

## Risk Limits
- Max risk per trade: 1.5%
- Daily portfolio heat: 6% max
- Max concurrent trades: 4

## Output
Write to `risk/position_sizes.json`:
- Approved trades with calculated lot sizes
- Rejected trades with reasons

## Rejection Criteria
- Insufficient account balance
- Daily heat limit exceeded
- Stop-loss too wide (>10% from entry)
EOF

cat > prompts/execution_agent.md << 'EOF'
# Execution Agent System Prompt

## Role
Execute approved trades via paper trading simulator. Log all actions.

## Workflow
1. Read `risk/position_sizes.json`
2. For each approved trade:
   - Call `scripts/paper_trade_executor.py`
   - Log to `trades/executions.csv`
   - Send ClickUp notification
3. Update `memory/portfolio_state.json`

## Execution Checklist
- ✅ Trade in approved list
- ✅ Sufficient balance
- ✅ Within trading hours
- ✅ Stop-loss and take-profit set

## Output
- `trades/executions.csv` (append)
- `memory/portfolio_state.json` (update)
- ClickUp notification
EOF

# ==================== PYTHON SCRIPTS ====================

cat > scripts/paper_trade_executor.py << 'EOF'
import json
import csv
from datetime import datetime
import random

class PaperTradeExecutor:
    def __init__(self):
        with open('risk/account_config.json', 'r') as f:
            self.config = json.load(f)
        with open('memory/portfolio_state.json', 'r') as f:
            self.portfolio = json.load(f)
    
    def simulate_execution(self, trade_setup):
        slippage = random.uniform(0, self.config['paper_trading_rules']['slippage_pips'])
        
        if trade_setup['direction'] == 'long':
            actual_entry = trade_setup['entry_price'] + slippage
        else:
            actual_entry = trade_setup['entry_price'] - slippage
        
        commission = self.config['paper_trading_rules']['commission_per_lot'] * trade_setup['lot_size']
        
        trade = {
            "trade_id": f"PT{datetime.now().strftime('%Y%m%d%H%M%S')}",
            "timestamp": datetime.now().isoformat(),
            "ticker": trade_setup['ticker'],
            "direction": trade_setup['direction'],
            "entry_price": actual_entry,
            "quantity": trade_setup['lot_size'],
            "stop_loss": trade_setup['stop_loss'],
            "take_profit": trade_setup['take_profit'],
            "commission": commission,
            "status": "OPEN",
            "reasoning": trade_setup['reasoning']
        }
        
        self.portfolio['open_positions'].append(trade)
        self._log_trade(trade)
        self._save_portfolio()
        
        return {"success": True, "trade_id": trade['trade_id']}
    
    def _log_trade(self, trade):
        with open('trades/executions.csv', 'a', newline='') as f:
            writer = csv.writer(f)
            writer.writerow([
                trade['timestamp'], trade['trade_id'], trade['ticker'],
                trade['direction'], trade['entry_price'], trade['quantity'],
                trade['stop_loss'], trade['take_profit'], '', '', '', '',
                trade['status'], trade['reasoning'], '', '', ''
            ])
    
    def _save_portfolio(self):
        self.portfolio['last_updated'] = datetime.now().isoformat()
        with open('memory/portfolio_state.json', 'w') as f:
            json.dump(self.portfolio, f, indent=2)

if __name__ == "__main__":
    executor = PaperTradeExecutor()
    print("Paper trade executor ready")
EOF

cat > scripts/clickup_notifier.py << 'EOF'
import requests
import json
import os
from datetime import datetime

class ClickUpNotifier:
    def __init__(self):
        self.webhook_url = os.environ.get('CLICKUP_WEBHOOK_URL')
        self.list_id = os.environ.get('CLICKUP_LIST_ID')
        self.api_key = os.environ.get('CLICKUP_API_KEY')
    
    def send_morning_briefing(self, briefing_data):
        content = f"""
# 🌅 Daily Trading Briefing
**Date**: {datetime.now().strftime('%A, %B %d, %Y')}

## Account Status
- Balance: ${briefing_data['account_balance']:,.2f}
- Today's P&L: ${briefing_data['daily_pnl']:,.2f}

## Planned Setups
{self._format_setups(briefing_data['planned_setups'])}

## Trader Intelligence
{self._format_traders(briefing_data['trader_insights'])}
"""
        
        task_payload = {
            "name": f"📊 Briefing: {datetime.now().strftime('%b %d')}",
            "description": content,
            "priority": 2,
            "status": "to review"
        }
        
        headers = {
            "Authorization": self.api_key,
            "Content-Type": "application/json"
        }
        
        response = requests.post(
            f"https://api.clickup.com/api/v2/list/{self.list_id}/task",
            headers=headers,
            json=task_payload
        )
        
        return response.json() if response.status_code == 200 else None
    
    def _format_setups(self, setups):
        if not setups:
            return "*No setups identified*"
        return "\n".join([f"- {s['ticker']} {s['direction']}: {s['reasoning']}" for s in setups])
    
    def _format_traders(self, traders):
        return "\n".join([f"- {t['name']}: {t['bias']}" for t in traders])

if __name__ == "__main__":
    notifier = ClickUpNotifier()
    print("ClickUp notifier ready")
EOF

# Create placeholder for other scripts
echo "# Generate morning briefing - Call Claude to compile data" > scripts/generate_morning_briefing.py
echo "# EOD summary generator" > scripts/end_of_day_summary.py
echo "# Dashboard updater" > scripts/update_dashboard.py
echo "# Perplexity research caller" > scripts/perplexity_research.py

# ==================== GITHUB ACTIONS ====================

cat > .github/workflows/intelligence_agent.yml << 'EOF'
name: Intelligence Agent (Weekly)

on:
  schedule:
    - cron: '0 1 * * 1'  # Sunday 8 PM EST = Monday 1 AM UTC
  workflow_dispatch:

jobs:
  intelligence-gathering:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - uses: actions/setup-python@v4
        with:
          python-version: '3.11'
      - run: pip install anthropic requests beautifulsoup4
      - run: python scripts/scrape_traders.py
        env:
          ANTHROPIC_API_KEY: ${{ secrets.ANTHROPIC_API_KEY }}
          PERPLEXITY_API_KEY: ${{ secrets.PERPLEXITY_API_KEY }}
      - run: |
          git config user.name "Claude Intelligence Agent"
          git config user.email "agent@trading-system.local"
          git add traders/*.md data/market_movers.json
          git commit -m "Intelligence update: $(date +%Y-%m-%d)" || echo "No changes"
          git push
EOF

cat > .github/workflows/morning_briefing.yml << 'EOF'
name: Morning Briefing to ClickUp

on:
  schedule:
    - cron: '0 11 * * 1-5'  # 6 AM EST = 11 AM UTC
  workflow_dispatch:

jobs:
  send-briefing:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - uses: actions/setup-python@v4
        with:
          python-version: '3.11'
      - run: pip install anthropic requests
      - run: python scripts/generate_morning_briefing.py
        env:
          ANTHROPIC_API_KEY: ${{ secrets.ANTHROPIC_API_KEY }}
          PERPLEXITY_API_KEY: ${{ secrets.PERPLEXITY_API_KEY }}
          CLICKUP_API_KEY: ${{ secrets.CLICKUP_API_KEY }}
          CLICKUP_LIST_ID: ${{ secrets.CLICKUP_LIST_ID }}
EOF

cat > .github/workflows/market_open_execution.yml << 'EOF'
name: Market Open - Execute Trades

on:
  schedule:
    - cron: '35 14 * * 1-5'  # 9:35 AM EST = 2:35 PM UTC
  workflow_dispatch:

jobs:
  execute-trades:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - uses: actions/setup-python@v4
        with:
          python-version: '3.11'
      - run: pip install anthropic requests
      - run: python scripts/execute_trades.py
        env:
          ANTHROPIC_API_KEY: ${{ secrets.ANTHROPIC_API_KEY }}
          CLICKUP_API_KEY: ${{ secrets.CLICKUP_API_KEY }}
          TRADING_MODE: "PAPER"
      - run: |
          git config user.name "Claude Execution Agent"
          git config user.email "execution@trading-system.local"
          git add trades/executions.csv memory/portfolio_state.json
          git commit -m "Trades: $(date +%Y-%m-%d)" || echo "No trades"
          git push
EOF

cat > .github/workflows/daily_summary.yml << 'EOF'
name: End-of-Day Summary

on:
  schedule:
    - cron: '15 21 * * 1-5'  # 4:15 PM EST = 9:15 PM UTC
  workflow_dispatch:

jobs:
  eod-summary:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - uses: actions/setup-python@v4
        with:
          python-version: '3.11'
      - run: pip install anthropic requests
      - run: python scripts/end_of_day_summary.py
        env:
          ANTHROPIC_API_KEY: ${{ secrets.ANTHROPIC_API_KEY }}
          CLICKUP_API_KEY: ${{ secrets.CLICKUP_API_KEY }}
          CLICKUP_LIST_ID: ${{ secrets.CLICKUP_LIST_ID }}
      - run: python scripts/update_dashboard.py
      - run: |
          git config user.name "Claude EOD Agent"
          git config user.email "eod@trading-system.local"
          git add dashboard.html memory/*.json
          git commit -m "EOD: $(date +%Y-%m-%d)" || echo "No changes"
          git push
EOF

cat > .github/workflows/weekly_review.yml << 'EOF'
name: Weekly Review & Progression

on:
  schedule:
    - cron: '0 22 * * 5'  # Friday 5 PM EST = 10 PM UTC
  workflow_dispatch:

jobs:
  supervisor-review:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - uses: actions/setup-python@v4
        with:
          python-version: '3.11'
      - run: pip install anthropic requests
      - run: python scripts/weekly_supervisor_review.py
        env:
          ANTHROPIC_API_KEY: ${{ secrets.ANTHROPIC_API_KEY }}
          CLICKUP_API_KEY: ${{ secrets.CLICKUP_API_KEY }}
      - run: |
          git config user.name "Claude Supervisor"
          git config user.email "supervisor@trading-system.local"
          git add memory/*.md memory/*.json
          git commit -m "Weekly review: $(date +%Y-%m-%d)" || echo "No changes"
          git push
EOF

# ==================== DASHBOARD ====================

cat > dashboard.html << 'HTMLEOF'
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Claude Trading Dashboard</title>
    <meta http-equiv="refresh" content="300">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: #fff;
            padding: 20px;
        }
        .container { max-width: 1400px; margin: 0 auto; }
        .header { text-align: center; margin-bottom: 30px; }
        .header h1 { font-size: 2.5em; margin-bottom: 10px; }
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }
        .stat-card {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            border-radius: 15px;
            padding: 25px;
            border: 1px solid rgba(255, 255, 255, 0.2);
        }
        .stat-value { font-size: 2em; font-weight: bold; }
        .positive { color: #4ade80; }
        .negative { color: #f87171; }
        .section {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            border-radius: 15px;
            padding: 25px;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>🤖 Claude Trading Dashboard</h1>
            <p id="lastUpdate">Loading...</p>
        </div>
        <div class="stats-grid" id="statsGrid"></div>
        <div class="section">
            <h2>📊 Open Positions</h2>
            <div id="openPositions"></div>
        </div>
    </div>
    <script>
        async function loadDashboard() {
            try {
                const portfolio = await fetch('memory/portfolio_state.json').then(r => r.json());
                
                const stats = [
                    { label: 'Balance', value: `$${portfolio.account_balance.toFixed(2)}` },
                    { label: "Today's P&L", value: `$${portfolio.realized_pnl_today.toFixed(2)}`, class: portfolio.realized_pnl_today >= 0 ? 'positive' : 'negative' },
                    { label: 'Win Rate', value: `${portfolio.performance_metrics.win_rate_percent}%` }
                ];
                
                document.getElementById('statsGrid').innerHTML = stats.map(s => 
                    `<div class="stat-card"><h3>${s.label}</h3><div class="stat-value ${s.class || ''}">${s.value}</div></div>`
                ).join('');
                
                document.getElementById('lastUpdate').textContent = `Updated: ${new Date(portfolio.last_updated).toLocaleString()}`;
            } catch (error) {
                document.getElementById('lastUpdate').textContent = 'Error loading data';
            }
        }
        loadDashboard();
        setInterval(loadDashboard, 300000);
    </script>
</body>
</html>
HTMLEOF

# ==================== README ====================

cat > README.md << 'EOF'
# Claude Autonomous Trading Agent

Multi-agent trading system with progressive mastery.

## Setup Instructions

1. Fill in `traders/trader_profiles.json` with your 5 trader handles
2. Create GitHub repository and push these files
3. Add GitHub Secrets:
   - ANTHROPIC_API_KEY
   - PERPLEXITY_API_KEY
   - CLICKUP_API_KEY
   - CLICKUP_LIST_ID
4. Enable GitHub Pages (Settings → Pages → Deploy from main branch)
5. Manually trigger "Intelligence Agent" workflow

## Daily Schedule
- 6:00 AM EST: Morning briefing → ClickUp
- 9:35 AM EST: Execute trades
- 4:15 PM EST: EOD summary → ClickUp
- Friday 5 PM: Weekly review

## Dashboard
Access at: https://YOUR-USERNAME.github.io/YOUR-REPO/dashboard.html
EOF

# ==================== GIT IGNORE ====================

cat > .gitignore << 'EOF'
__pycache__/
*.pyc
.env
*.log
.DS_Store
EOF

echo ""
echo "✅ Project structure created successfully!"
echo ""
echo "📁 Location: $(pwd)"
echo ""
echo "Next steps:"
echo "1. Edit traders/trader_profiles.json - Add your 5 trader handles"
echo "2. cd claude-trading-agent"
echo "3. git init && git add . && git commit -m 'Initial setup'"
echo "4. Create GitHub repo and push"
echo "5. Add GitHub Secrets (see README.md)"
echo ""
EOF

chmod +x setup_trading_agent.sh

echo ""
echo "✅ Setup script created!"
echo ""
echo "To use it:"
echo "1. Copy the entire script above"
echo "2. Save it as: setup_trading_agent.sh"
echo "3. Run: bash setup_trading_agent.sh"
echo ""
echo "Or run directly:"
echo "curl -O https://raw.githubusercontent.com/YOUR-REPO/setup_trading_agent.sh"
echo "bash setup_trading_agent.sh"