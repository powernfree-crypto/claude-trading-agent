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
