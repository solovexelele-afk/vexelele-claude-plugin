---
description: Записать заметку (/note текст)
allowed-tools: Bash(mkdir:*), Bash(printf:*), Bash(date:*)
---
`mkdir -p .vexelele && printf '%s %s\n' "$(date +%F)" "$ARGUMENTS" >> .vexelele/notes.md`. Ответ: «записано».
