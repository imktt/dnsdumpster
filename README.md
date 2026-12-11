# dnsdumpster — Telegram-бот поиска поддоменов

Приватная копия (форк) [nmmapper/dnsdumpster](https://github.com/nmmapper/dnsdumpster)
с добавленным Telegram-ботом на `python-telegram-bot`.

Бот спрашивает домен, запускает перечисление поддоменов из `dnsdumpster.py`
(DNSdumpster, Netcraft, crt.sh, VirusTotal), резолвит A-записи, ASN и сервер,
и возвращает результат красивым форматированным списком (чанками, при большом
объёме — файлом `.txt`).

## Быстрый запуск (Docker / Ubuntu)

1. Получи токен: в Telegram напиши `@BotFather` → `/newbot`.
2. Узнай свой telegram id (для приватного доступа): напиши `@userinfobot`.
3. Скопируй `.env.example` в `.env` и впиши токен и id.

```bash
cp .env.example .env        # отредактируй TELEGRAM_BOT_TOKEN
docker compose build
docker compose up -d
```

Либо вручную:

```bash
docker build -t dnsdumpster-bot .
docker run -d --name dnsdumpster-bot \
  -e TELEGRAM_BOT_TOKEN=123456:AA... \
  -e TELEGRAM_ALLOWED_IDS=123456789 \
  --restart unless-stopped \
  dnsdumpster-bot
```

Токен можно положить и в `config.json` (скопируй `config.json.example`), но
в Docker проще через переменную окружения — приоритет: `TELEGRAM_BOT_TOKEN`
→ `BOT_TOKEN` → `config.json`.

## Запуск без Docker (локально)

```bash
pip3 install -r requirements.txt
cp config.json.example config.json   # впиши токен
python3 bot.py
```

## Использование

- `/start` — приветствие и подсказка.
- Пришли домен (например `example.com`) — получишь список поддоменов.
- `/cancel` — отмена текущего ожидания.

Лимит: поиск по одному домену ограничен ~10 минутами; при очень большом
результате отчёт пришлётся файлом `subdomains_<домен>.txt`.

## Структура

- `bot.py` — Telegram-бот (принимает домен, вызывает `dnsdumpster.main()`, форматирует ответ).
- `dnsdumpster.py`, `searchparser.py`, `searchutils.py`, `geolocator/` — исходники движка из форка.
- `requirements.txt` — зависимости + `python-telegram-bot`.
- `Dockerfile`, `docker-compose.yml`, `.env.example`, `config.json.example` — запуск в Docker.

## Примечание о «форке»

GitHub не делает обычный linked-fork приватным на бесплатном тарифе, поэтому
это самостоятельный приватный репозиторий с копией исходников (функциональный
форк), а не связанная с оригиналом вилка. История коммитов исходника не
подтягивается — при желании добавить её можно отдельно.

## Лицензия

Исходный движок — [MPL-2.0](LICENSE) (сохранена). Добавленный `bot.py` и
Docker-файлы можно считать под той же лицензией.