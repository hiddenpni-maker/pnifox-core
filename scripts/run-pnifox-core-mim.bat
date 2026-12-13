@echo off
title PNIFOX Core (Native MASQUE-in-MASQUE Clean Foreign IP - 127.0.0.1:10820)
cd /d "%~dp0"
echo Starting pnifox-core (Native MASQUE-in-MASQUE Clean Foreign IP + DPI Auto-Pilot)...
echo Local SOCKS5 Proxy (TCP + UDP): 127.0.0.1:10820
echo.
pnifox-core.exe --mode proxy --native-masque=true --mim=true --global-clean-exit=true --masque-transport auto --autopilot=true --bypass-iran=true --bind 127.0.0.1:10820
echo.
echo pnifox-core exited with code %ERRORLEVEL%.
pause
