@echo off
cd /d "%~dp0"
node tests/test.cjs
if errorlevel 1 goto end
node tests/smoke.cjs
if errorlevel 1 goto end
node tests/verify.cjs
:end
pause
