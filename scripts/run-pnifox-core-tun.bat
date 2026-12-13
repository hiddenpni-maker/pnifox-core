@echo off
setlocal
net session >nul 2>&1
if %errorlevel% neq 0 (
  echo [!] TUN Mode requires Administrator privileges.
  echo [*] Right-click run-pnifox-core-tun.bat and select "Run as administrator".
  pause
  exit /b 1
)
echo [+] Starting pnifox-core v1.0.0 Full-System TUN Mode (MASQUE + Foreign-IP DE + Iran Bypass)...
echo [*] Press Ctrl+C to disconnect and restore Windows routes cleanly.
"%~dp0pnifox-core.exe" --mode proxy --native-masque=true --tun --foreign-ip --country DE --autopilot=true --bypass-iran=true
pause
