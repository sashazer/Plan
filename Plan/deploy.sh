#!/bin/bash
set -e
cd ~/Plan
echo "🔨 Сборка index.html..."
python3 build.py
cp -f ~/Plan/index.html ~/index.html 2>/dev/null || true
cd ~
git add index.html
if git diff --cached --quiet; then
  echo "ℹ️ Изменений в index.html нет, отправлять нечего."
else
  git commit -m "build: $(date '+%Y-%m-%d %H:%M')"
  git push
  echo "🚀 Деплой успешно завершён!"
fi
