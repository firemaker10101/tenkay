#!/bin/bash
# Starts Tenkay on a Mac or Linux computer. The first run sets things up.
cd "$(dirname "$0")" || exit 1
if ! python3 -c 'import sys; sys.exit(sys.version_info < (3, 9))' 2>/dev/null; then
  echo "Tenkay needs Python 3.9 or newer. Get it from https://www.python.org/downloads/ and run this again."; exit 1
fi
if [ ! -f .venv/ready ]; then
  echo "Setting up. This happens once."
  python3 -m venv .venv && .venv/bin/pip install -q -r requirements.txt || { echo "Setup failed. Check your internet connection and run this again."; exit 1; }
  .venv/bin/pip install -q yfinance || echo "The backup price source could not be installed. The app will still run."
  touch .venv/ready
fi
if ! grep -q '^SEC_CONTACT_EMAIL=..*@' .env 2>/dev/null; then
  echo "The SEC requires a contact email with each request. It is saved in .env and sent only to sec.gov."
  read -r -p "Your email: " email
  [ -f .env ] || cp .env.example .env
  grep -v '^SEC_CONTACT_EMAIL=' .env > .env.new; echo "SEC_CONTACT_EMAIL=$email" >> .env.new; mv .env.new .env
fi
echo "Opening http://127.0.0.1:8321. Keep this window open. Press Control-C to stop."
( sleep 2; open http://127.0.0.1:8321 2>/dev/null || xdg-open http://127.0.0.1:8321 2>/dev/null ) &
exec .venv/bin/python -m backend.app
