# DevOps Assignment 4 – Web Application on K3s

PHP/Apache login application backed by MySQL, deployed on a two-node K3s cluster,
monitored with Prometheus, Alertmanager, Blackbox exporter and Grafana, and delivered
through a Jenkins pipeline triggered by a GitHub webhook.

- `app/` – application code (bundled into the web server image)
- `Dockerfile` – web server image (`mohsinn05/devops-a4-web`)
- `db/` – database server image (`mohsinn05/devops-lab5-db`)
- `RESPONSE_DELAY` – seconds the home page waits before responding (keep at `0`)
- `k8s/` – Deployments, Services (NodePort), PVC, HPA and load generator
- `monitoring/` – prometheus.yml, alerts.yml, alertmanager.yml, docker run commands, dashboard
- `Jenkinsfile` – build → push → `kubectl set image` pipeline
