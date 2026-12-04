---
name: bot
description: Use when creating or fixing a Telegram or Discord bot (Python). Fast minimal-token workflow, clean structure, tokens kept in .env filled by the user.
---

# Боты: быстро и надёжно

## Процесс (экономно)
1. Неясно — один блок вопросов: платформа (Telegram/Discord), что бот делает (команды, кнопки), нужна ли база, где будет работать. Ясно — сразу код.
2. Стек по умолчанию: Python 3.11+, Telegram → `aiogram` 3.x, Discord → `discord.py` 2.x, хранение → SQLite (`aiosqlite`). Без лишних библиотек.
3. Пиши весь бот сразу рабочим, потом точечные правки. Не перечитывай свои файлы.

## Структура
```
bot/
  main.py        # запуск, логирование, polling
  handlers.py    # команды и кнопки
  db.py          # если нужна база
  .env           # BOT_TOKEN=  ← пользователь вписывает сам
  .env.example
  requirements.txt
  README.md      # 3 шага: pip install, вписать токен, python main.py
```
Токен читать через `python-dotenv` из `.env`. В код и в чат токен никогда не вставлять. `.env` добавить в `.gitignore`.

## Качество
- Все хендлеры async, ошибки ловить и логировать (`logging`), бот не падает от одной ошибки.
- Telegram: команды через `Router`, кнопки — `InlineKeyboardBuilder`, длинные операции не блокируют цикл. Discord: slash-команды через `app_commands`, intents только нужные.
- Тексты бота — живые и короткие, без эмодзи-спама.
- Проверка: `python -m py_compile` на все файлы. Запуск — только если токен уже вписан пользователем.
