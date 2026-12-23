FROM python:3.13-slim
WORKDIR /app
ENV REQUIRE_PASSWORD=1
# The whole app is packed into one file so it can be uploaded without folders.
COPY tenkay-app.dat .
RUN python -m zipfile -e tenkay-app.dat . \
 && pip install --no-cache-dir -r requirements.txt yfinance gunicorn
CMD gunicorn --bind 0.0.0.0:${PORT:-8080} --workers 1 --threads 8 --timeout 150 backend.app:app
