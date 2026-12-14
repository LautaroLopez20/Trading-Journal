#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"

JAR_PATH="target/TradingJournal-1.0-SNAPSHOT.jar"

echo "[1/3] Levantando base de datos MySQL..."
docker compose up -d --wait

if [ ! -f "$JAR_PATH" ]; then
  echo "[2/3] Compilando aplicacion por primera vez..."
  mvn clean package -DskipTests
else
  echo "[2/3] Ejecutable encontrado, omitiendo compilacion..."
fi

echo "[3/3] Iniciando Trading Journal..."
java -jar "$JAR_PATH"