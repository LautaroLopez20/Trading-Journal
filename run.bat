@echo off
setlocal
cd /d "%~dp0"

set JAR_PATH=target\TradingJournal-1.0-SNAPSHOT.jar

echo [1/3] Levantando base de datos MySQL...
docker compose up -d --wait
if errorlevel 1 (
    echo [ERROR] No se pudo iniciar Docker. Verifica que Docker Desktop este abierto.
    pause
    exit /b 1
)

if not exist "%JAR_PATH%" (
    echo [2/3] Compilando aplicacion por primera vez...
    call mvn clean package -DskipTests
    if errorlevel 1 (
        echo [ERROR] Fallo la compilacion con Maven.
        pause
        exit /b 1
    )
) else (
    echo [2/3] Ejecutable encontrado, omitiendo compilacion...
)

echo [3/3] Iniciando Trading Journal...
java -jar "%JAR_PATH%"
if errorlevel 1 (
    echo [ERROR] La aplicacion se cerro con un error.
    pause
    exit /b 1
)