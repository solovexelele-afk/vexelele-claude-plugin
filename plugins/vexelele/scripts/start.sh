#!/usr/bin/env bash
# Старт и после сжатия: правила + последние заметки проекта (дёшево, максимум 60 строк).
cat "${CLAUDE_PLUGIN_ROOT}/rules.md"
N=".vexelele/notes.md"
if [ -s "$N" ]; then
  echo
  echo "ЗАМЕТКИ ПРОЕКТА (.vexelele/notes.md, последние 60 строк; полностью: /reed):"
  tail -n 60 "$N"
fi
exit 0
