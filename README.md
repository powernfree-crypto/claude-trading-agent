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
