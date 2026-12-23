# Tenkay

Type a company, get a revenue forecast, an estimate of what the stock is worth, a scorecard and a written memo.

## Start it

You need Python 3.9 or newer. In Terminal, type `bash ` (with a space), drag `start.command` into the window, and press Return.
The first run takes a minute and asks for an email, because the SEC requires one on every request. Your browser then opens.

To try it offline with made-up companies: `.venv/bin/python -m tests.demo`, then open http://127.0.0.1:8322 and search for GOOD, LOSS or BANK.

## How it works

- **Data.** Accounts come from the SEC's free database. Prices and the 10-year Treasury yield come from Yahoo Finance, which is unofficial and sometimes refuses requests. Results are cached (12 hours for filings, 15 minutes for prices).
- **Forecast.** Three growth models are blended. Each is tested by standing in past years and predicting what came next, and the better ones count for more. The range comes from those past misses.
- **Valuation.** Ten years of free cash flow after stock pay, plus a value for the years beyond, discounted to today. The discount rate is the Treasury yield plus beta times 4.8%, adjusted for debt and kept between 6.5% and 15%.
- **Scorecard.** Each metric runs from 0 to 100 between two fixed yardsticks. They are judgement calls, not an industry standard. Change them in `SPEC` in `backend/metrics.py`.
- **Memo.** Written from the numbers. Add `ANTHROPIC_API_KEY` to `.env` and restart for an optional AI version, billed to you.

## Limits

- US-listed companies that report under US accounting rules. No funds, crypto or IFRS filers.
- Companies label figures differently, so some will be missing. The report says so when it knows. Check the linked filings.
- It knows nothing about news, products, management or competitors.
- Yardsticks are the same for every industry. A supermarket will always score low on margins.

## Change it

`backend/` is Python (Flask) and `frontend/src/` is React. After editing the frontend: `cd frontend && npm install && npm run build`.
Run the tests with `.venv/bin/pip install pytest && .venv/bin/python -m pytest tests`.

## Put it online

The `Dockerfile` works on most hosts. Set `SEC_CONTACT_EMAIL` there. There is no login, so anyone with the link could use it, and
could spend your AI credit if you set an API key. Add a password first. Yahoo's data is for personal use, so switch to a licensed price source
before opening it to others.
