@echo off
title PNIFOX Core (SOCKS5 127.0.0.1:10820)
cd /d "%~dp0"
echo Starting pnifox-core (Native MASQUE Auto + DPI Auto-Pilot)...
echo Local SOCKS5 Proxy (TCP + UDP): 127.0.0.1:10820
echo.
pnifox-core.exe --mode proxy --native-masque=true --masque-transport auto --autopilot=true --bypass-iran=true --bind 127.0.0.1:10820
echo.
echo pnifox-core exited with code %ERRORLEVEL%.
pause
