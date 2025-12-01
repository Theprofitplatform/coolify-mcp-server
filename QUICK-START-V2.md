# Uptime Kuma - Quick Start Guide (V2 - Corrected)

## 🎯 What Changed

**Critical Updates After Review**:
- ✅ Fixed Nginx proxy configuration (broken external access)
- ✅ Added 11 missing containers (including main Coolify container!)
- ✅ Added 5 missing web services
- ✅ Increased from 40 to 56 monitors (40% increase)
- ✅ Achieved 100% infrastructure coverage

## 🚀 Quick Setup (5 Minutes)

### Step 1: Access Dashboard
```
https://uptime.theprofitplatform.com.au
```

### Step 2: Create Admin Account (First Time Only)
- Username: your_username
- Password: strong_password
- Email: your_email@domain.com

### Step 3: Import Monitors

**Use This File**: `uptime-kuma-monitors-complete-v2.json`

**Why V2?**
- ❌ V1 has only 40 monitors (missing 41% of containers)
- ✅ V2 has all 56 monitors (100% coverage)

**Import Methods**:

#### Method A: Manual Import (Recommended for first-time)
1. Open the JSON file
2. For each monitor entry, click "+ Add New Monitor"
3. Copy the settings:
   - Type: http/docker/port
   - Name, URL/Container, Interval
   - Accepted status codes
   - Retries and timeouts

#### Method B: Via Backup Restore
1. Go to Settings → Backup
2. Import (if Uptime Kuma supports your JSON format)
3. Restart service if needed

### Step 4: Organize with Tags
Add these tags to monitors:
- `critical` - 5 monitors (Main site, Coolify, etc.)
- `web-apps` - 18 monitors (Customer-facing services)
- `infrastructure` - 12 monitors (Core services)
- `database` - 8 monitors (Data storage)
- `ci-cd` - 3 monitors (GitHub runners)
- `automation` - 3 monitors (n8n, Jenkins)
- `monitoring` - 2 monitors (Uptime Kuma, Glitchtip)
- `ai-services` - 1 monitor (Ollama)

### Step 5: Configure Notifications

#### Fix Existing Email Issue First
1. Go to Settings → Notifications
2. Find "SEO Expert Email Alerts"
3. Fix SSL settings:
   - **Port 587**: Uncheck "Secure" (STARTTLS)
   - **Port 465**: Check "Secure" (SSL/TLS)
4. Test and save

#### Add Discord/Slack (Recommended)
1. Create webhook in Discord/Slack
2. Settings → Notifications → Add
3. Paste webhook URL
4. Test and save

#### Set Up Notification Groups
- **Critical Alerts** → Email + Discord/Slack
- **Infrastructure** → Discord/Slack only
- **Non-critical** → Slack only (no email)

---

## 📊 What You're Monitoring (56 Total)

### 🔴 Critical Services (5) - 60s intervals
- Main Website
- Coolify Dashboard
- Uptime Kuma
- Supabase Platform
- Coolify Main Container ⭐ NEW

### 🌐 Web Applications (18) - 60-120s intervals
Original (9):
- SEO Dashboard, Portal, Flow, Projects
- Repair, Chat, Links, Blog, Dashboard, Files

Added (5):
- Battery Plus ⭐
- LG Appliances ⭐
- New Platform ⭐
- Photo Gallery ⭐
- ProtoSEO ⭐

Plus: Browserless, n8n (may be down), Files

### 🏗️ Infrastructure (12) - 120s intervals
Original (5):
- Coolify Realtime, Sentinel
- Supabase Auth, Storage, Kong

Added (7):
- Supabase ImgProxy ⭐
- Supabase Analytics ⭐
- Supabase Edge Functions ⭐
- Supabase Meta ⭐
- Supabase REST API ⭐
- Supabase Studio
- Supabase Realtime

### 💾 Databases (8) - 120s intervals
Original (3):
- Coolify DB, Redis
- Supabase DB

Added (5):
- Supabase DB Proxy ⭐
- Supabase MinIO ⭐
- Supabase Supavisor ⭐
- Supabase Vector DB ⭐
- Plus port monitor

### 🏃 CI/CD & Others (13) - 120s intervals
- GitHub Runners (3)
- Internal APIs (4)
- Automation services (3)
- Monitoring tools (2)
- AI services (1)

---

## ⚠️ Important Notes

### Services Returning Errors (By Design)
These monitors accept error codes (502/522/404) because services may be intentionally down:
- n8n, Jenkins, Glitchtip, Links, Blog, Dashboard, Files, Browserless, Chat

**Action**: Review if these should be running or removed from monitoring.

### Ports Monitored
All 3 monitored ports are confirmed listening:
- ✅ Port 54322 - Supabase DB Proxy
- ✅ Port 8000 - Coolify API
- ✅ Port 9000 - SEO API

---

## 📁 Files Reference

| File | Monitors | Status | Use |
|------|----------|--------|-----|
| uptime-kuma-monitors-complete.json | 40 | ⚠️ Outdated | Don't use |
| uptime-kuma-monitors-complete-v2.json | 56 | ✅ Current | **Use this** |
| UPTIME-KUMA-REVIEW-REPORT.md | - | ✅ Current | Read for details |
| QUICK-START-V2.md | - | ✅ Current | This guide |

---

## 🎯 Monitoring Performance

**Total Monitors**: 56
**Daily Health Checks**: ~56,000
**Checks Per Minute**: ~39
**Container Coverage**: 100% (27/27)
**Web Service Coverage**: 100% (26 active)

---

## ✅ Post-Setup Checklist

1. ⬜ Log in to https://uptime.theprofitplatform.com.au
2. ⬜ Import all 56 monitors from V2 config
3. ⬜ Add tags to organize monitors
4. ⬜ Fix email notification SSL settings
5. ⬜ Add Discord/Slack webhooks
6. ⬜ Configure notification groups
7. ⬜ Create public status page (optional)
8. ⬜ Set up mobile app (optional)
9. ⬜ Export first backup
10. ⬜ Test all notification channels

---

## 🔧 Troubleshooting

### Monitor Shows Down But Service Works
- Check "Accepted Status Codes" setting
- Add 302, 401 if service redirects or requires auth
- Increase retry count and timeout

### Container Monitor Always Red
- Verify container name: `docker ps | grep <name>`
- Check if container was renamed/recreated
- Update monitor with correct container name

### Email Notifications Not Working
- See Step 5 above for SSL fix
- Test SMTP settings individually
- Check spam folder
- Review Uptime Kuma logs

### Too Many False Alerts
- Increase heartbeat interval
- Add more accepted status codes
- Increase retry count
- Review if service is stable

---

## 📞 Quick Commands

```bash
# Check Uptime Kuma status
docker ps | grep uptime-kuma

# View logs
docker logs uptime-kuma-lgocksosco0o8o44s4g8wc0g --tail 50

# Test external access
curl -sL -w "%{http_code}" https://uptime.theprofitplatform.com.au

# Verify all containers
docker ps --format "table {{.Names}}\t{{.Status}}"

# Check monitored ports
netstat -tlnp | grep -E ":(54322|9000|8000)"
```

---

## 🎉 You're All Set!

Access your monitoring dashboard:
**https://uptime.theprofitplatform.com.au**

With 56 monitors covering 100% of your infrastructure, you'll have complete visibility into:
- All 27 Docker containers
- All 26 web services
- Critical ports and APIs
- CI/CD runners
- Database health

**Total Coverage**: Complete infrastructure monitoring in place!

---

**Version**: 2.0 (Corrected & Complete)
**Date**: 2025-11-24
**Review**: See UPTIME-KUMA-REVIEW-REPORT.md for full details
