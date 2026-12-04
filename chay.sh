#!/usr/bin/env bash
# Chạy FreeLLMAPI trên macOS / Linux bằng một lệnh.
#
#   ./chay.sh          chế độ phát triển: giao diện http://localhost:5173
#   ./chay.sh prod     bản build hoàn chỉnh: http://localhost:3001
#
# Lần đầu, script tự cài thư viện và tạo file .env có khóa mã hóa
# (qua scripts/dev-bootstrap.sh). Các lần sau chỉ khởi động.

set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")"

mode="${1:-dev}"
if [[ "$mode" != "dev" && "$mode" != "prod" ]]; then
  echo "Cách dùng: ./chay.sh [dev|prod]" >&2
  exit 1
fi

if ! command -v node >/dev/null 2>&1 || ! command -v npm >/dev/null 2>&1; then
  echo "Chưa có Node.js. Cài bản 22 LTS từ https://nodejs.org rồi chạy lại." >&2
  exit 1
fi

./scripts/dev-bootstrap.sh

open_browser() {
  local url="$1"
  (
    sleep 8
    if command -v open >/dev/null 2>&1; then
      open "$url"
    elif command -v xdg-open >/dev/null 2>&1; then
      xdg-open "$url"
    fi
  ) >/dev/null 2>&1 &
}

if [[ "$mode" == "prod" ]]; then
  echo "Đang build..."
  npm run build
  echo
  echo "FreeLLMAPI đang chạy tại http://localhost:3001  (bấm Ctrl+C để dừng)"
  open_browser "http://localhost:3001"
  exec node server/dist/index.js
fi

echo
echo "Giao diện: http://localhost:5173   API: http://localhost:3001/v1"
echo "Bấm Ctrl+C để dừng."
open_browser "http://localhost:5173"
exec npm run dev
