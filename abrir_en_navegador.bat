@echo off
title TechSolutions - Plataforma Empresarial
echo ========================================================
echo   Iniciando servidor local y abriendo TechSolutions...
echo ========================================================
powershell -NoProfile -Command "if (-not (Test-NetConnection -ComputerName 127.0.0.1 -Port 3000 -InformationLevel Quiet)) { Start-Process -FilePath 'node' -ArgumentList 'servidor_local.js' -WorkingDirectory '%~dp0' -WindowStyle Minimized; Start-Sleep -Seconds 2 }"
start http://localhost:3000
exit
