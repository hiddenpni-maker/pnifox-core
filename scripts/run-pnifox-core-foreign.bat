@echo off
title PNIFOX Core (System VPN + Clean Foreign IP)
cd /d "%~dp0"
echo Starting pnifox-core (Native MASQUE + Embedded Foreign-IP + Auto Windows System Proxy)...
echo SOCKS5: 127.0.0.1:10820  ^|  HTTP System Proxy: 127.0.0.1:10821
echo Press Ctrl+C to stop and cleanly restore Windows proxy settings.
echo.
pnifox-core.exe --mode proxy --native-masque=true --foreign-ip=true --global-clean-exit=true --system-proxy=true --masque-transport auto --autopilot=true --bypass-iran=true --bind 127.0.0.1:10820
echo.
echo pnifox-core exited with code %ERRORLEVEL%.
pause
