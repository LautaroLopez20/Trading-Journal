# Trading Journal

Aplicación de escritorio en Java para registrar operaciones de trading, gestionar el historial y analizar métricas clave de rendimiento (Win Rate, Profit Factor y balance por periodo) con persistencia en MySQL.

![Vista previa del Dashboard](docs/dashboard.jpg)
![Vista previa de carga de Operacion](docs/newOperation.jpg)
![Vista previa del Historial](docs/history.jpg)

## Características

- **Gestión de operaciones:** Registro, edición y eliminación de trades con activo, dirección, precios de entrada/salida, Stop Loss, Take Profit, % de riesgo y notas.
- **Cálculo automático:** Obtención inmediata del resultado neto por operación.
- **Dashboard de métricas:**
  - Win Rate, Profit Factor y balance total (ganancias vs. pérdidas).
  - Rendimiento semanal y mensual.
  - Resumen de operaciones totales, ganadas, perdidas, mejor y peor trade.

## Stack y Arquitectura

Construido bajo una arquitectura en **tres capas** (`GUI` → `Logic` → `Persistence`) para desacoplar la interfaz gráfica del acceso a datos:

- **Lenguaje & UI:** Java 8, Java Swing (FlatLaf).
- **Persistencia:** JPA 2.2 (EclipseLink) + MySQL 8.0.
- **Infraestructura y Build:** Apache Maven, Docker & Docker Compose.

## Cómo ejecutarlo

### Requisitos previos

- **Java 8** o superior.
- **Docker** y **Docker Compose** (con Docker Desktop en ejecución).
- **Apache Maven 3.x** *(necesario solo en la primera ejecución para compilar)*.

### Arranque en un paso

El proyecto incluye scripts que levantan la base de datos MySQL, compilan la aplicación si es necesario y abren la interfaz gráfica automáticamente:

- **Windows:** Haz doble clic en `run.bat` o ejecuta en terminal:
  ```bat
  run.bat
  ```
- **Linux / macOS:**
  ```bash
  ./run.sh
  ```

*(Para detener el contenedor de la base de datos al terminar, ejecuta `docker compose down`).*

## Estructura del proyecto

```text
├── run.bat / run.sh   # Scripts de inicio automático (Docker + App)
├── docker-compose.yml # Configuración del contenedor MySQL 8.0
└── src/main/java/com/mycompany/tradingjournal/
    ├── GUI/           # Ventanas, paneles (Dashboard, Historial, Formularios) y tema visual
    ├── Logic/         # Entidades de dominio (Operation, Account) y cálculo de métricas
    └── Persistence/   # Repositorios y configuración JPA
```

## Licencia

Distribuido bajo la licencia **MIT**.
