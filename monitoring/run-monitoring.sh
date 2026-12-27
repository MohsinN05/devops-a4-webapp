#!/bin/bash
# Docker commands used to run the monitoring stack on the master machine
set -e
cd /opt/monitoring

docker network create monitoring 2>/dev/null || true
docker volume create prometheus-data
docker volume create grafana-data

# Blackbox exporter (default config includes http_2xx and tcp_connect)
docker run -d --name blackbox --restart unless-stopped --network monitoring \
  -p 9115:9115 \
  prom/blackbox-exporter:latest

# Alertmanager
docker run -d --name alertmanager --restart unless-stopped --network monitoring \
  -p 9093:9093 \
  -v /opt/monitoring/alertmanager.yml:/etc/alertmanager/alertmanager.yml:ro \
  -v /opt/monitoring/smtp_password:/etc/alertmanager/smtp_password:ro \
  prom/alertmanager:latest \
  --config.file=/etc/alertmanager/alertmanager.yml

# Prometheus (persistent volume prometheus-data)
docker run -d --name prometheus --restart unless-stopped --network monitoring \
  -p 9090:9090 \
  -v /opt/monitoring/prometheus.yml:/etc/prometheus/prometheus.yml:ro \
  -v /opt/monitoring/alerts.yml:/etc/prometheus/alerts.yml:ro \
  -v prometheus-data:/prometheus \
  prom/prometheus:latest \
  --config.file=/etc/prometheus/prometheus.yml \
  --storage.tsdb.path=/prometheus \
  --web.enable-lifecycle

# Grafana (persistent volume grafana-data)
docker run -d --name grafana --restart unless-stopped --network monitoring \
  -p 3000:3000 \
  -v grafana-data:/var/lib/grafana \
  grafana/grafana:latest
