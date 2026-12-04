# Member 1 — Host Firewall & Infrastructure Lead

## 🎯 Your Mission
Own **Door 1 (Host Firewall)** + Docker environment + container orchestration

---

## ✅ Session 1: Docker Setup (1-2 hrs)

### All Machines — Install Docker
- [ ] Windows: Docker Desktop + WSL 2 + restart
- [ ] Mac: Docker Desktop (Apple Silicon/Intel) or `brew install --cask docker`
- [ ] Linux: Docker Engine + Compose plugin + `sudo usermod -aG docker $USER`

### Verify
```bash
docker compose version
# Must print version on ALL machines
```

### Copy Shared Files
```bash
cp -r "/Users/sachin/Desktop/team pj/shared/"* /Users/sachin/Desktop/firewall-project/
cd /Users/sachin/Desktop/firewall-project
```

### Start Lab
```bash
docker compose up -d
docker compose ps
# All 3: gateway, waf, app → "running"
open http://localhost:8080
# Juice Shop loads
```

### Save Evidence → `member1/screenshots/`
- [ ] `docker-compose-version.png`
- [ ] `docker-compose-ps.png`
- [ ] `juice-shop-homepage.png`

---

## ✅ Session 2: Host Firewall Config (1 hr)

### Windows
```powershell
# 1. Windows Security → Firewall & Network Protection → ON (all profiles)
# 2. Advanced Settings → Inbound Rules → Disable unused, keep only needed
# 3. Allow TCP 8080 only if other devices need access
# 4. Enable Logging:
#    Advanced Security → Properties → Logging → "Log dropped packets"
#    Log: C:\Windows\System32\LogFiles\Firewall\pfirewall.log
```

### Mac
```bash
# GUI: System Settings → Network → Firewall → ON → Options → Stealth Mode ON
# Or Terminal:
sudo /usr/libexec/ApplicationFirewall/socketfilterfw --setglobalstate on
sudo /usr/libexec/ApplicationFirewall/socketfilterfw --setstealthmode on
sudo /usr/libexec/ApplicationFirewall/socketfilterfw --setloggingmode on
# View logs: Console app → search "firewall"
```

### Linux
```bash
sudo ufw default deny incoming
sudo ufw allow 8080/tcp
sudo ufw logging on
sudo ufw enable
# View: sudo tail -f /var/log/ufw.log (look for BLOCK)
```

### Document Limitation (for Report)
> Docker Desktop on Windows/Mac runs in VM — host firewall sees less. On Linux, Docker can bypass UFW for published ports. Door 1 is weakest; WAF + private network do real work.

### Save Evidence → `member1/screenshots/`
- [ ] Firewall ON screenshot (all profiles)
- [ ] Logging enabled screenshot
- [ ] Sample log entries (pfirewall.log / ufw.log / Console)

---

## ✅ Session 3: Port Scan Test (Test 7)

### Local Scan
```bash
nmap -p 1-10000 localhost
# Should show ONLY port 8080 open
```

### Second Device Scan (Critical for Door 1 Evidence)
- [ ] Connect second device to same network
- [ ] Find your machine's IP: `ifconfig` / `ipconfig` / `ip a`
- [ ] From second device: `nmap -p 1-10000 <YOUR_IP>`
- [ ] Check host firewall log for BLOCK entries

### Save Evidence → `member1/screenshots/`
- [ ] `nmap-localhost.png`
- [ ] `nmap-second-device.png`
- [ ] `firewall-log-blocks.png`

---

## ✅ Session 4: Report Contribution

### Write Section 3 (Setup) — Docker Compose
- Explain `docker-compose.yml` key lines:
  - `ports: ["8080:80"]` — only gateway exposed
  - `networks: inner: internal: true` — app isolated
  - `depends_on: [waf]` — gateway → WAF → app chain
  - `MODSEC_RULE_ENGINE: "On"` — WAF blocks, not just logs

### Write Section 5 (Limitations) — Door 1
- Document the Docker VM bypass limitation
- Explain why host firewall alone is insufficient

### Compile Your Screenshots
- Organize in `member1/screenshots/` with descriptive names
- Share with Member 4 for report assembly

---

## 📁 Your Workspace
```
/Users/sachin/Desktop/team pj/member1/
├── HOST_FIREWALL_CHECKLIST.md    (this file)
├── host-firewall-setup.md        (your notes)
├── docker-logs/                  (container logs if needed)
└── screenshots/                  (ALL YOUR EVIDENCE)
    ├── docker-compose-version.png
    ├── docker-compose-ps.png
    ├── juice-shop-homepage.png
    ├── firewall-on.png
    ├── firewall-logging.png
    ├── firewall-log-entries.png
    ├── nmap-localhost.png
    ├── nmap-second-device.png
    └── firewall-log-blocks.png
```

---

## 🔑 Key Commands Reference

```bash
# Start lab
cd /Users/sachin/Desktop/firewall-project && docker compose up -d

# Check status
docker compose ps

# View logs
docker compose logs gateway waf app

# Restart single service
docker compose restart gateway

# Stop everything
docker compose down

# View host firewall logs
# Windows: type C:\Windows\System32\LogFiles\Firewall\pfirewall.log
# Mac: Console app
# Linux: sudo tail -f /var/log/ufw.log
```

---

## 🚨 Your Blockers? Escalate To:
- Docker won't start → Member 1 troubleshoots
- Container not running → Check `docker compose logs <service>`
- Port 8080 in use → Change to 8081 in docker-compose.yml (tell team!)
- Firewall logs empty → Verify logging enabled, generate test traffic

---

## ✅ Definition of Done (Your Part)
- [ ] Docker running on all team machines
- [ ] Lab starts successfully (`docker compose up -d`)
- [ ] Host firewall ON + logging enabled on your machine
- [ ] Test 7 passes (nmap shows only 8080)
- [ ] Second-device scan shows firewall blocking
- [ ] Firewall log shows BLOCK entries
- [ ] Screenshots saved and shared
- [ ] Report sections written and delivered to Member 4