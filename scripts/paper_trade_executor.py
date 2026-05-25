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
