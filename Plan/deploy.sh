#!/bin/bash
set -e
cd ~/Plan
python3 build.py
python3 backup.py
git add index.html .gitignore
git commit -m "build: $(date '+%Y-%m-%d %H:%M')" || true
git push
echo "🚀 Деплой успешно завершён!"
