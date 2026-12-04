---
description: Вспомнить проект по заметкам и продолжить
allowed-tools: Bash(cat:*), Bash(git log:*)
---
!`cat .vexelele/notes.md 2>/dev/null || echo "(заметок нет)"`
!`git log --oneline -3 2>/dev/null || true`

Вспомни: что делали, на чём стоп, решения. 3–5 строк и следующий шаг.
