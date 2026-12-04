---
description: Записать заметку в .vexelele/notes.md (например /note сделал оплату, дальше тесты)
allowed-tools: Bash(mkdir:*), Bash(printf:*), Bash(date:*)
---
Допиши в конец `.vexelele/notes.md` одну строку: дата, затем текст пользователя: $ARGUMENTS
Команда: `mkdir -p .vexelele && printf '%s %s\n' "$(date +%F)" "<текст>" >> .vexelele/notes.md`
Без заметки, если текст пустой. Ответь одним словом «записано».
