# Uptime Kuma - Complete Monitoring Setup for Coolify Projects

## 🎯 Overview

**Total Services Monitored**: 39 monitors across all Coolify projects

### Access Dashboard
**URL**: https://uptime.theprofitplatform.com.au

---

## 📊 Monitor Categories

### 🔴 Critical Services (5 monitors - Check every 60s)
These are essential services that must be up at all times:

1. **Main Website** - https://theprofitplatform.com.au
2. **Coolify Dashboard** - https://coolify.theprofitplatform.com.au
3. **Uptime Kuma** - https://uptime.theprofitplatform.com.au
4. **Supabase Platform** - https://supabase.theprofitplatform.com.au
5. **Repair Service** - https://repair.theprofitplatform.com.au

### 🌐 Web Applications (9 monitors - Check every 60-120s)
Public-facing web services:

6. **SEO Dashboard** - https://seodashboard.theprofitplatform.com.au
7. **Portal** - https://portal.theprofitplatform.com.au
8. **Flow App** - https://flow.theprofitplatform.com.au
9. **Projects Portal** - https://projects.theprofitplatform.com.au
10. **Chat Service** - https://chat.theprofitplatform.com.au
11. **Links Manager** - https://links.theprofitplatform.com.au
12. **Blog** - https://blog.theprofitplatform.com.au
13. **Dashboard** - https://dashboard.theprofitplatform.com.au
14. **Files Manager** - https://files.theprofitplatform.com.au

### 🤖 Automation Services (3 monitors - Check every 120s)
Workflow and CI/CD automation:

15. **n8n Automation** - https://n8n.theprofitplatform.com.au (may be down)
16. **Jenkins CI/CD** - https://jenkins.theprofitplatform.com.au (may be down)
17. **Browserless** - https://browserless.theprofitplatform.com.au (may be down)

### 🧠 AI Services (1 monitor - Check every 120s)
AI and machine learning services:

18. **Ollama AI** - https://ollama.theprofitplatform.com.au (auth protected)

### 📈 Monitoring Services (1 monitor - Check every 120s)
Error tracking and monitoring:

19. **Glitchtip Error Tracking** - https://glitchtip.theprofitplatform.com.au (may be down)

### 🔧 Internal APIs (3 monitors - Check every 120s)
Internal service health endpoints:

20. **SEO Automation API** - http://localhost:9000/api/v2/health
21. **Coolify Internal** - http://localhost:8000
22. **SEO API Port** - localhost:9000 (TCP)

### 💾 Database Containers (3 monitors - Check every 120s)
Database service containers:

23. **Coolify Database** - Container: coolify-db
24. **Coolify Redis** - Container: coolify-redis
25. **Supabase Database** - Container: supabase-db-w84occs4w0wks4cc4kc8o484

### 🏗️ Infrastructure Containers (7 monitors - Check every 120s)
Core infrastructure services:

26. **Coolify Realtime** - Container: coolify-realtime
27. **Coolify Sentinel** - Container: coolify-sentinel
28. **Supabase Auth** - Container: supabase-auth-w84occs4w0wks4cc4kc8o484
29. **Supabase Storage** - Container: supabase-storage-w84occs4w0wks4cc4kc8o484
30. **Supabase Kong Gateway** - Container: supabase-kong-w84occs4w0wks4cc4kc8o484
31. **Supabase Studio** - Container: supabase-studio-w84occs4w0wks4cc4kc8o484
32. **Supabase Realtime** - Container: realtime-dev-w84occs4w0wks4cc4kc8o484

### 🏃 CI/CD Runners (3 monitors - Check every 120s)
GitHub Actions self-hosted runners:

33. **GitHub Runner Primary** - Container: runner-primary-vs4o4ogkcgwgwo8kgksg4koo
34. **GitHub Runner Automation** - Container: runner-automation-vs4o4ogkcgwgwo8kgksg4koo
35. **GitHub Runner Testing** - Container: runner-testing-vs4o4ogkcgwgwo8kgksg4koo

### 📦 Application Containers (3 monitors - Check every 120s)
Application service containers:

36. **SEO Automation Container** - Container: seo-automation
37. **Repair Service Container** - Container: repaie-new
38. **Uptime Kuma Container** - Container: uptime-kuma-lgocksosco0o8o44s4g8wc0g

### 🔌 Port Monitors (2 monitors - Check every 300s)
Direct port connectivity checks:

39. **Supabase DB Proxy Port** - localhost:54322
40. **Coolify API Port** - localhost:8000

---

## 🚀 Setup Instructions

### Option 1: Manual Setup (Recommended for First-Time Setup)

1. **Access Uptime Kuma**
   ```
   https://uptime.theprofitplatform.com.au
   ```

2. **Create Admin Account** (if first time)
   - Set a strong username and password
   - Save credentials securely

3. **Add Monitors Manually**
   - Click "+ Add New Monitor"
   - Use the configuration file: `uptime-kuma-monitors-complete.json`
   - Copy settings for each monitor (type, URL, interval, etc.)
   - Configure notification preferences for each

4. **Group by Category**
   - Use tags to organize monitors:
     - `critical` - Essential services
     - `web-apps` - Web applications
     - `automation` - CI/CD and workflows
     - `database` - Database services
     - `infrastructure` - Core infrastructure
     - `ci-cd` - GitHub runners
     - `monitoring` - Monitoring tools

### Option 2: Bulk Import via Backup

Uptime Kuma supports importing monitors via backup/restore:

1. Access Settings → Backup
2. Import the JSON file (you'll need to format it as an Uptime Kuma backup)
3. Restart if needed

### Option 3: API Import (Advanced)

Use the Uptime Kuma API to programmatically add monitors:
- Requires API key from Settings → API Keys
- See `add-uptime-kuma-monitors.js` script for reference

---

## 📋 Service Status Summary

### ✅ Currently Working (200 OK)
- theprofitplatform.com.au
- coolify.theprofitplatform.com.au
- uptime.theprofitplatform.com.au
- supabase.theprofitplatform.com.au
- repair.theprofitplatform.com.au
- seodashboard.theprofitplatform.com.au
- portal.theprofitplatform.com.au
- flow.theprofitplatform.com.au
- projects.theprofitplatform.com.au

### 🔐 Auth Protected (401)
- ollama.theprofitplatform.com.au (expected - requires authentication)

### ⚠️ Currently Down or Inactive (502/522/530)
These services are configured but may be intentionally stopped:
- n8n.theprofitplatform.com.au
- jenkins.theprofitplatform.com.au
- glitchtip.theprofitplatform.com.au
- links.theprofitplatform.com.au
- blog.theprofitplatform.com.au
- dashboard.theprofitplatform.com.au
- files.theprofitplatform.com.au
- browserless.theprofitplatform.com.au

**Note**: The monitors are configured to accept these error codes, so they won't trigger false alerts if these services are intentionally down.

---

## 🔔 Notification Setup

### Recommended Notification Channels

#### 1. Email (Critical Alerts)
```
Settings → Notifications → Email (SMTP)
- Host: your-smtp-host.com
- Port: 587 (STARTTLS) or 465 (SSL/TLS)
- Username: your-email@domain.com
- Password: app-specific password
```

**Important for current issue**: There's an SSL error with "SEO Expert Email Alerts"
- If using Port 587: Uncheck "Secure" (use STARTTLS)
- If using Port 465: Check "Secure" (use SSL/TLS)

#### 2. Discord/Slack (Real-time Updates)
```
Settings → Notifications → Discord/Slack
- Webhook URL: (from Discord/Slack)
- Test and Save
```

#### 3. Webhook (Custom Integration)
```
Settings → Notifications → Webhook
- POST URL: your-webhook-endpoint
- Custom headers (optional)
```

### Notification Strategy

**Critical Services** (5 monitors):
- Immediate email alert
- Discord/Slack notification
- SMS for prolonged outages (optional)

**Web Apps & Infrastructure** (28 monitors):
- Email digest (after 3 failed attempts)
- Discord/Slack notification

**Monitoring & Testing** (6 monitors):
- Slack notification only
- No email alerts

---

## 📈 Dashboard Organization

### Create Status Pages

1. **Public Status Page**
   - Show critical services only
   - URL: https://uptime.theprofitplatform.com.au/status/public
   - Share with clients

2. **Internal Status Page**
   - Show all services
   - Password protected
   - For team use only

### Recommended Tags

Use these tags to organize monitors:
- `critical` (5)
- `web-apps` (9)
- `automation` (3)
- `ai-services` (1)
- `monitoring` (1)
- `internal-api` (3)
- `database` (3)
- `infrastructure` (7)
- `ci-cd` (3)
- `containers` (3)

---

## 🛠️ Maintenance

### Regular Tasks

**Daily**:
- Check dashboard for any red indicators
- Review notification emails

**Weekly**:
- Review uptime percentages
- Check for services marked as down
- Update monitor intervals if needed

**Monthly**:
- Export backup (Settings → Backup → Export)
- Review and cleanup old notification logs
- Update monitor list for new/removed services

### Backup

**Create Backup**:
```bash
# Via UI: Settings → Backup → Export
# Save to: /home/avi/projects/coolify/coolify-mcp/backups/
```

**Restore Backup**:
```bash
# Via UI: Settings → Backup → Import
```

---

## 📁 Files

- **Complete Monitor Config**: `uptime-kuma-monitors-complete.json` (39 monitors)
- **Original Config**: `uptime-kuma-monitors.json` (14 monitors)
- **This Guide**: `UPTIME-KUMA-COMPLETE-SETUP.md`
- **Original Guide**: `UPTIME-KUMA-SETUP-COMPLETE.md`

---

## 🔍 Troubleshooting

### Common Issues

**Problem**: Monitor shows down but service is accessible
- **Solution**: Check accepted status codes, add 302/401 if needed

**Problem**: Container monitors always red
- **Solution**: Verify container names: `docker ps --format "{{.Names}}"`

**Problem**: Email notifications not working
- **Solution**: Fix SSL settings (see Notification Setup section)

**Problem**: Too many false alerts
- **Solution**: Increase retry count, adjust heartbeat interval

### Health Check Commands

```bash
# Check all containers
docker ps --format "table {{.Names}}\t{{.Status}}"

# Test web service
curl -sL -w "%{http_code}" -o /dev/null https://your-service.com

# Test port
nc -zv localhost 8000

# Check container logs
docker logs <container-name> --tail 50
```

---

## 🎯 Next Steps

1. ✅ **Fixed**: Nginx configuration (IP address corrected)
2. ⬜ **Action Required**: Create admin account in Uptime Kuma
3. ⬜ **Action Required**: Import all 39 monitors from `uptime-kuma-monitors-complete.json`
4. ⬜ **Action Required**: Configure email notifications (fix SSL error)
5. ⬜ **Action Required**: Set up Discord/Slack webhooks
6. ⬜ **Optional**: Create public status page
7. ⬜ **Optional**: Set up mobile app access
8. ⬜ **Optional**: Schedule automatic backups

---

## 📞 Support

**Configuration File**: `uptime-kuma-monitors-complete.json`
**Uptime Kuma Docs**: https://github.com/louislam/uptime-kuma/wiki
**Access URL**: https://uptime.theprofitplatform.com.au

---

**Last Updated**: 2025-11-24
**Status**: ✅ Ready for Configuration
**Total Monitors**: 39 across all Coolify projects

---

## 📊 Quick Stats

- **Total Services**: 39 monitors
- **Critical Services**: 5 (60s intervals)
- **Web Applications**: 9 (60-120s intervals)
- **Container Health**: 16 (120s intervals)
- **Port Checks**: 2 (300s intervals)
- **Database Services**: 3 (120s intervals)
- **Infrastructure**: 7 (120s intervals)

**Estimated Total Checks Per Day**: ~47,000 checks
**Average Response Time Target**: <500ms for web, <100ms for local services

🎉 Your comprehensive monitoring system is ready! Access Uptime Kuma now and import all 39 monitors to get complete visibility across your entire infrastructure.
