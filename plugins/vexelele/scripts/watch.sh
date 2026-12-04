#!/usr/bin/env bash
# Считает размер текущего контекста (с последнего сжатия). Дойдёт до лимита:
# просит Claude записать заметку и напомнить пользователю про /compact. Один раз на каждый шаг лимита.
LIMIT="${VEXELELE_LIMIT:-200000}"          # токенов, меняется переменной окружения
IN=$(cat)
TP=$(printf '%s' "$IN" | sed -n 's/.*"transcript_path"[ ]*:[ ]*"\([^"]*\)".*/\1/p' | sed 's/\\\\/\//g')
SID=$(printf '%s' "$IN" | sed -n 's/.*"session_id"[ ]*:[ ]*"\([^"]*\)".*/\1/p')
[ -f "$TP" ] || exit 0
L=$(grep -n 'compact_boundary\|isCompactSummary' "$TP" 2>/dev/null | tail -1 | cut -d: -f1)
if [ -n "$L" ]; then BYTES=$(tail -n +"$L" "$TP" | wc -c); else BYTES=$(wc -c < "$TP"); fi
EST=$(( BYTES / 4 ))                        # грубо: 4 байта ≈ 1 токен
LEVEL=$(( EST / LIMIT ))
[ "$LEVEL" -ge 1 ] || exit 0
M="${TMPDIR:-/tmp}/vexelele-${SID:-x}"
KEY="${L:-0}:${LEVEL}"
[ "$(cat "$M" 2>/dev/null)" = "$KEY" ] && exit 0
printf '%s' "$KEY" > "$M"
echo "VEXELELE: контекст сессии около $(( EST / 1000 ))k токенов. Сейчас: допиши в .vexelele/notes.md короткую заметку (что сделано, где файлы, что дальше), затем одной строкой скажи пользователю выполнить /compact, чтобы не жечь лимит."
exit 0
