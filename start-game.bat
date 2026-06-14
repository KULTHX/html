@echo off
cd /d "%~dp0"
set PORT=8000
where py >nul 2>nul
if %ERRORLEVEL%==0 (
  echo شغل اللعبة من هذا الرابط:
  echo http://localhost:%PORT%/game3d.html
  echo.
  echo لايقاف السيرفر اضغط Ctrl+C
  py -m http.server %PORT%
  exit /b
)
where python >nul 2>nul
if %ERRORLEVEL%==0 (
  echo شغل اللعبة من هذا الرابط:
  echo http://localhost:%PORT%/game3d.html
  echo.
  echo لايقاف السيرفر اضغط Ctrl+C
  python -m http.server %PORT%
  exit /b
)
echo لم أجد Python. افتح game3d.html مباشرة في المتصفح، أو ثبت Python لتشغيل هذا السكربت.
pause
