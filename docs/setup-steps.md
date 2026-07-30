# Setup Steps

## 1. Launch EC2 Instance

- Launch an Ubuntu EC2 instance in AWS.
- Allow the following inbound ports in the security group:
  - 22 (SSH)
  - 3000 (Grafana)
  - 9090 (Prometheus)
  - 9100 (Node Exporter)

Connect to the server:

```bash
ssh -i key.pem ubuntu@<EC2-PUBLIC-IP>
```

---

## 2. Install Prometheus

```bash
wget https://github.com/prometheus/prometheus/releases/download/v2.53.0/prometheus-2.53.0.linux-amd64.tar.gz
tar -xvf prometheus-2.53.0.linux-amd64.tar.gz
cd prometheus-2.53.0.linux-amd64
./prometheus --config.file=prometheus.yml
```

Verify:

- Open `http://<EC2-PUBLIC-IP>:9090`

---

## 3. Install Grafana

```bash
sudo apt update
sudo apt install -y software-properties-common wget
wget -q -O - https://packages.grafana.com/gpg.key | sudo apt-key add -
echo "deb https://packages.grafana.com/oss/deb stable main" | sudo tee /etc/apt/sources.list.d/grafana.list
sudo apt update
sudo apt install grafana -y
sudo systemctl start grafana-server
sudo systemctl enable grafana-server
```

Verify:

- Open `http://<EC2-PUBLIC-IP>:3000`
- Default login: `admin / admin`

---

## 4. Install Node Exporter

```bash
wget https://github.com/prometheus/node_exporter/releases/download/v1.8.1/node_exporter-1.8.1.linux-amd64.tar.gz
tar -xvf node_exporter-1.8.1.linux-amd64.tar.gz
cd node_exporter-1.8.1.linux-amd64
./node_exporter
```

Verify:

- Open `http://<EC2-PUBLIC-IP>:9100`

---

## 5. Configure Prometheus

Edit `prometheus.yml`:

```yaml
global:
  scrape_interval: 15s

scrape_configs:
  - job_name: "node_exporter"
    static_configs:
      - targets: ["localhost:9100"]
```

Restart Prometheus.
---

## 6. Configure Grafana Datasource

1. Login to Grafana.
2. Go to **Connections → Data Sources**.
3. Select **Prometheus**.
4. URL: `http://localhost:9090`
5. Click **Save & Test**.

---

## 7. Import Dashboards

Import the following dashboard IDs:

- **3662** – Node Exporter Dashboard
- **1860** – Node Exporter Full Dashboard

Observe CPU, memory, disk, and network metrics.

---

## 8. Run CPU Stress Test

run stress.sh script


```bash
chmod +x stress.sh
```

Run stress test:

```bash
./stress.sh
```

---

## 9. Monitor Live Metrics

Open Grafana dashboard **1860** and observe:

- CPU Busy
- Load Average
- Memory Usage
- Disk Usage

The CPU graph should increase during the stress test and return to normal after completion.

---

## Outcome

Successfully configured real-time monitoring of an AWS EC2 Ubuntu server using **Prometheus, Grafana, and Node Exporter**, and validated monitoring through a live CPU stress test.