# 🖥️ Server Monitoring System

A lightweight server monitoring system built using Bash scripting and cron jobs to track system performance metrics such as CPU usage, memory usage, and disk space in real-time.

---

## 🚀 Features

- 📊 CPU Usage Monitoring  
- 🧠 Memory Usage Tracking  
- 💾 Disk Usage Monitoring  
- 📝 Automatic Logging  
- ⏱️ Scheduled Execution using Cron  
- ⚠️ Alert System for High CPU Usage  

---

## 🛠️ Tech Stack

- Bash Scripting  
- Linux (Ubuntu Server)  
- Cron Jobs  
- SSH (Remote Server via Tailscale VPN)  

---


---

## ⚙️ How It Works

The script collects system metrics using standard Linux commands:

- `top` → CPU usage  
- `free` → Memory usage  
- `df` → Disk usage  

Each run logs the output with timestamps and stores it in a log file. Alerts are generated when system thresholds are exceeded.

---

## ▶️ How to Run

### 1. Clone the repository

```bash
git clone https://github.com/gur-lx/server-monitoring.git
cd server-monitoring

===== 2026-05-03 10:00:00 =====
CPU Usage: 12.5%
Memory Usage: 1.2GB/4GB
Disk Usage: 10GB/50GB (20%)
-----------------------------

if the system exceeds the 80% ant its was logged it will add the alert file logs auto matically
⚠️ [2026-05-03 10:05:00] High CPU Usage: 85%

🔮 Future Improvements
📩 Email Alerts
📱 Telegram Notifications
📊 Web Dashboard (Grafana / Node.js)
🐳 Docker Integration👨‍💻 Author

Gurpiyar Singh
Aspiring DevOps Engineer
