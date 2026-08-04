@echo off
echo 🚀 Iniciando Preparacao para Build do SintoniaTV Pro v17
echo -------------------------------------------------------

:: 1. Verificar se o Node.js esta instalado
where node >nul 2>nul
if %errorlevel% neq 0 (
    echo ❌ Erro: Node.js nao encontrado. Por favor, instale o Node.js em https://nodejs.org/
    pause
    exit /b
)

:: 2. Instalar pnpm se nao tiver
where pnpm >nul 2>nul
if %errorlevel% neq 0 (
    echo 📦 Instalando pnpm...
    npm install -g pnpm
)

:: 3. Instalar EAS CLI se nao tiver
where eas >nul 2>nul
if %errorlevel% neq 0 (
    echo 📦 Instalando EAS CLI...
    npm install -g eas-cli
)

:: 4. Instalar dependencias
echo 📦 Instalando dependencias do projeto...
call pnpm install

:: 5. Fazer Login no Expo
echo 🔑 Por favor, faca login na sua conta Expo (e gratis):
call eas login

:: 6. Iniciar Build do APK
echo 🔨 Iniciando build do APK na nuvem (nao precisa de Android SDK local)...
call eas build --platform android --profile production_apk --local=false

echo -------------------------------------------------------
echo ✅ Quando terminar, o link para download do APK aparecera acima!
pause
