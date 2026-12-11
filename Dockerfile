# Ubuntu 22.04 LTS, Python 3.10
FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1

RUN apt-get update && apt-get install -y --no-install-recommends \
        python3 python3-pip python3-setuptools python3-wheel \
        ca-certificates curl \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY requirements.txt /app/requirements.txt
RUN pip3 install --no-cache-dir -r /app/requirements.txt

COPY . /app

# Токен рекомендуется передавать через переменную окружения TELEGRAM_BOT_TOKEN
# (см. docker-compose.yml / .env.example). config.json не обязателен в образе.

CMD ["python3", "bot.py"]