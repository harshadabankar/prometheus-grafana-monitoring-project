# Prometheus Grafana Monitoring Project

## Project Overview

This project demonstrates **real-time monitoring of an AWS EC2 Ubuntu server** using **Prometheus, Grafana, and Node Exporter**. System metrics such as CPU, memory, disk, and network usage were monitored live through Grafana dashboards. A CPU stress test was performed to observe metric changes in real time.

---

## Technologies Used

- AWS EC2 (Ubuntu)
- Prometheus
- Grafana
- Node Exporter
- Linux
- Stress testing

---

## Architecture

![Architecture](docs/architecture.jpeg)

**Monitoring Flow:**

Node Exporter → Prometheus → Grafana Dashboard

---

## Project Structure

```text
prometheus-grafana-monitoring-project/
│── README.md
├── screenshots/
├── scripts/
├── configs/
├── docs/
└── dashboard/
```

---

## Tasks Performed

### 1. EC2 Setup
- Launched an Ubuntu EC2 instance.
- Opened ports **22, 3000, 9090, and 9100** in the security group.

### 2. Prometheus Installation
- Installed Prometheus.
- Started Prometheus on **port 9090**.

### 3. Grafana Installation
- Installed Grafana.
- Started and enabled Grafana service on **port 3000**.

### 4. Node Exporter Installation
- Installed Node Exporter.
- Started Node Exporter on **port 9100**.

### 5. Prometheus Configuration
Updated `prometheus.yml`:

```yaml
global:
  scrape_interval: 15s

scrape_configs:
  - job_name: "node_exporter"
    static_configs:
      - targets: ["localhost:9100"]
```

Restarted Prometheus and verified that the target status was **UP**.

### 6. Grafana Configuration
- Added Prometheus as a data source.
- Verified successful connection.

### 7. Dashboard Import
Imported Grafana dashboards:
- **3662** – Node Exporter Dashboard
- **1860** – Node Exporter Full Dashboard

### 8. Live Monitoring
- Monitored CPU, memory, disk, and network metrics.
- Observed CPU Busy percentage in real time.

### 9. Stress Testing
Executed a CPU stress test using: stress.sh
```

The Grafana dashboard showed a visible increase in CPU utilisation during the test.

---

## Screenshots

### EC2 Instance
![EC2](screenshots/ec2-instance.png)

### Node Exporter Status
![Node Exporter](screenshots/node-exporter-status.png)

### Prometheus Targets
![Targets](screenshots/prometheus-targets.png)

### Prometheus UI
![Prometheus UI](screenshots/prometheus-ui.png)

### Grafana Login
![Grafana Login](screenshots/grafana-login.png)

### Grafana Datasource
![Grafana Datasource](screenshots/grafana-datasource.png)

### Dashboard 3662
![Dashboard 3662](screenshots/node-dashboard.png)

### Stress Test Dashboard
![Stress Test](screenshots/stress-test-dashboard.png)

---

## Scripts

| Script | Purpose |
|---|---|
| `scripts/install_node_exporter.sh` | Install and start Node Exporter |
| `scripts/cpu_stress.sh` | Generate CPU load for monitoring |

---

## Configuration Files

| File | Purpose |
|---|---|
| `configs/prometheus.yml` | Prometheus scrape configuration |

---

## Verification URLs

| Service | URL |
|---|---|
| Prometheus | `http://<EC2-IP>:9090` |
| Grafana | `http://<EC2-IP>:3000` |
| Node Exporter | `http://<EC2-IP>:9100` |

---

## Learning Outcomes

Through this project, I learned how to:

- Install and configure Prometheus.
- Install and configure Grafana.
- Install Node Exporter and expose system metrics.
- Configure Prometheus scrape targets.
- Connect Grafana with Prometheus.
- Import and use Grafana dashboards.
- Perform real-time infrastructure monitoring.
- Monitor CPU utilisation during stress testing.
- Understand the monitoring data flow in a cloud environment.

---

## Author

**Harshada Bankar**   
Aspiring Cloud & DevOps Engineer

- GitHub:https://github.com/harshadabankar 
- LinkedIn: in/ harshada-bankar-97881b394
