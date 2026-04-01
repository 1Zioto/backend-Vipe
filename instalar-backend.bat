@echo off
echo ============================================
echo  Vipe Transportes - Instalacao do Backend
echo ============================================

:: Verificar se Node.js esta instalado
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERRO] Node.js nao encontrado!
    echo Baixe em: https://nodejs.org/en/download
    echo Instale a versao LTS e rode este script novamente.
    pause
    exit /b 1
)

echo [OK] Node.js encontrado: 
node --version

:: Entrar na pasta do backend
cd /d "%~dp0"

:: Instalar dependencias
echo.
echo [1/3] Instalando dependencias npm...
npm install

:: Criar arquivo .env se nao existir
if not exist .env (
    echo.
    echo [2/3] Criando arquivo .env...
    copy .env.example .env
    echo [OK] Arquivo .env criado. Verifique as configuracoes!
) else (
    echo [2/3] Arquivo .env ja existe, pulando...
)

echo.
echo [3/3] Instalacao concluida!
echo.
echo Para iniciar o servidor, rode: node server.js
echo Ou use o arquivo: iniciar-servidor.bat
echo.
pause
