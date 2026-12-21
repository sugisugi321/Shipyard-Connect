FROM python:3.14-slim

WORKDIR /app

RUN apt-get update && \
    apt-get install -y --no-install-recommends openssl && \
    rm -rf /var/lib/apt/lists/*

COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

COPY main.py .
COPY entrypoint.sh .

RUN chmod 755 entrypoint.sh

RUN useradd --create-home --uid 10001 appuser

USER appuser

EXPOSE 8080

CMD ["./entrypoint.sh"]