@echo off
echo ============================================
echo  Instalando PM2 (servidor permanente)
echo  O backend vai iniciar automaticamente
echo  com o Windows, mesmo apos reiniciar!
echo ============================================
echo.

:: Instalar PM2 globalmente
npm install -g pm2
npm install -g pm2-windows-startup

:: Registrar pm2 no startup do Windows
pm2-startup install

:: Iniciar o backend com PM2
cd /d "%~dp0"
pm2 start server.js --name "vipe-backend"

:: Salvar configuracao
pm2 save

echo.
echo ============================================
echo  [OK] Backend instalado como servico!
echo  Comandos uteis:
echo    pm2 status          - ver status
echo    pm2 logs vipe-backend - ver logs
echo    pm2 restart vipe-backend - reiniciar
echo    pm2 stop vipe-backend    - parar
echo ============================================
pause
