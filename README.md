# Analyticsstack: ClickHouse + dbt + Superset

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

## О проекте

Анализ данных NYC Taxi на базе современных open-source инструментов. 

**Стек технологий:**
- **ClickHouse** — колоночная СУБД для аналитики
- **dbt** — трансформация данных (ELT)
- **Apache Superset** — визуализация и дашборды
- **Docker** — контейнеризация всех сервисов

## Возможности

- Анализ 3+ млн поездок такси NYC за январь 2023
- Многослойная архитектура данных (staging → intermediate → marts)
- Интерактивные дашборды с KPI метриками
- Быстрые запросы благодаря предагрегированным витринам

## Архитектура

```
Сырые данные (Parquet)
         ↓
ClickHouse (хранение)
         ↓
dbt (трансформации)
         ↓
Витрины данных (marts)
         ↓
Superset (визуализация)
```

## Быстрый старт

### Требования

- Docker & Docker Compose
- Python 3.11+
- 8GB RAM минимум
- 10GB свободного места

### Установка

1. Клонируйте репозиторий:
```bash
git clone https://github.com/your-username/analytics-stack.git
cd analytics-stack
```

2. Запустите ClickHouse:
```bash
cd clickhouse
docker-compose up -d
```

3. Загрузите данные:
```bash
cd ../datasets
curl -O https://d37ci6vzurychx.cloudfront.net/trip-data/yellow_tripdata_2023-01.parquet
docker cp yellow_tripdata_2023-01.parquet clickhouse-server:/var/lib/clickhouse/user_files/
```

4. Запустите dbt трансформации:
```bash
cd ../dbt
python -m venv venv
source venv/bin/activate  # Windows: venv\Scripts\activate
pip install dbt-clickhouse
dbt run
```

5. Запустите Superset:
```bash
cd ../superset
docker-compose -f docker-compose-non-dev.yml up -d
```

6. Откройте Superset: http://localhost:8088
   - Username: `admin`
   - Password: `admin`

## Структура проекта
```
analytics-stack/
├── clickhouse/           # ClickHouse configuration
│   ├── docker-compose.yml
│   └── init-scripts/
├── dbt/                  # dbt transformations
│   └── taxi_analytics/
│       ├── models/
│       │   ├── staging/
│       │   ├── intermediate/
│       │   └── marts/
│       └── dbt_project.yml
├── superset/             # Superset configuration
│   └── docker-compose-non-dev.yml
├── datasets/             # Raw data files
└── README.md
```

## dbt модели

### Staging
- `stg_taxi_trips` — очищенные сырые данные

### Intermediate
- `int_hourly_stats` — статистика по часам
- `int_daily_stats` — статистика по дням
- `int_popular_routes` — популярные маршруты

### Marts
- `mart_taxi_overview` — основная витрина для дашбордов
- `mart_kpi_summary` — KPI метрики

## Дашборды

- **NYC Taxi Dashboard** — основной дашборд с анализом поездок
  - KPI метрики (поездки, выручка, средний чек)
  - Распределение по часам и дням
  - Топ маршруты
  - Способы оплаты

## Технические детали

- **ClickHouse**: MergeTree engine для оптимальной производительности
- **dbt**: Materializations (view, table) для разных слоев
- **Superset**: Подключение через clickhouse-sqlalchemy 0.2.4

## Roadmap

- [ ] Добавить CI/CD (GitHub Actions)
- [ ] Тесты dbt (data quality tests)
- [ ] Документация dbt (`dbt docs`)
- [ ] Мониторинг (Grafana + Prometheus)
- [ ] Инкрементальные модели dbt
- [ ] Больше датасетов (Green Taxi, FHV)


## Лицензия

[MIT](https://choosealicense.com/licenses/mit/)

## Автор

**Your Name**
- GitHub: [@shester1kov](https://github.com/shester1kov)


## Благодарности

- [NYC TLC](https://www.nyc.gov/site/tlc/about/tlc-trip-record-data.page) за открытые данные
- Apache Superset, dbt, ClickHouse communities