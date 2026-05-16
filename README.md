# ДЗ 8. Мониторинг (Турласов Ерлан)

## Запуск

```bash
docker compose up -d
```

- Prometheus: http://localhost:9090  
- Grafana: http://localhost:3000 (admin / admin)  
- ML-сервис metrics: http://localhost:8000/metrics  

Нагрузка на сервис (PowerShell):

```powershell
.\generate_load.ps1
.\generate_load.ps1 -Slow   # для проверки алерта по latency
```

## DQOps (шаг 4)

```bash
docker compose -f dqops/docker-compose.postgres.yml up -d
pip install "dqops==1.11.6"
python -m dqops
```

Подключение Postgres: host `127.0.0.1`, port `5432`, database/user/password `dqops`, sslmode `disable`.  
Таблица: `public.hw8_transactions`. SQL для инцидента — в ноутбуке.

## Артефакты

| Шаг | Файлы |
|-----|--------|
| 1 | `metrics_tree_hw8.png` |
| 2 | `dashboard.png`, `alerting.png`, `docker-compose.yml`, `prometheus/`, `grafana/` |
| 3 | `evidently_drift_report.html` |
| 4 | `incidents.png`, `sources/test/`, `dqops/` |
| 5 | `vpp_kappa_architecture_hw8.png`, ноутбук |

Основной блокнот: `HW8_Monitoring_Турласов Ерлан.ipynb`
