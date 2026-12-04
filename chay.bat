@echo off
rem Chay FreeLLMAPI tren Windows: nhap dup vao file nay.
rem
rem   chay.bat          che do phat trien: giao dien http://localhost:5173
rem   chay.bat prod     ban build hoan chinh: http://localhost:3001
rem
rem Lan dau, script tu cai thu vien va tao file .env co khoa ma hoa
rem (qua scripts\dev-bootstrap.ps1). Cac lan sau chi khoi dong.

setlocal
cd /d "%~dp0"

where node >nul 2>nul
if errorlevel 1 (
  echo Chua co Node.js. Cai ban 22 LTS tu https://nodejs.org roi chay lai.
  pause
  exit /b 1
)

powershell -NoProfile -ExecutionPolicy Bypass -File "scripts\dev-bootstrap.ps1"
if errorlevel 1 (
  echo Cai dat that bai. Xem thong bao loi o tren.
  pause
  exit /b 1
)

if /i "%~1"=="prod" (
  echo Dang build...
  call npm run build
  if errorlevel 1 (
    echo Build that bai. Xem thong bao loi o tren.
    pause
    exit /b 1
  )
  echo.
  echo FreeLLMAPI dang chay tai http://localhost:3001  ^(dong cua so nay de dung^)
  start "" cmd /c "timeout /t 5 >nul & start http://localhost:3001"
  node server\dist\index.js
  pause
  exit /b
)

echo.
echo Giao dien: http://localhost:5173   API: http://localhost:3001/v1
echo Dong cua so nay hoac bam Ctrl+C de dung.
start "" cmd /c "timeout /t 10 >nul & start http://localhost:5173"
call npm run dev
pause
