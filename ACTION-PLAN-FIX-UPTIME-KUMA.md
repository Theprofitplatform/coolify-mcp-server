# Uptime Kuma - Complete Fix & Deployment Action Plan

## 🎯 Executive Summary

**Current Status**: ✅ All critical issues identified and configuration ready
**Goal**: Deploy 56 monitors with 100% infrastructure coverage
**Total Time**: 1.5 - 2.5 hours
**Complexity**: Medium (mostly manual UI work)

---

## 📋 Pre-Deployment Checklist

### ✅ Prerequisites (Verify Before Starting)

```bash
# 1. Verify Uptime Kuma is accessible
curl -sL -w "%{http_code}" https://uptime.theprofitplatform.com.au

# 2. Check container is healthy
docker ps --filter "name=uptime-kuma" --format "{{.Status}}"

# 3. Verify config file exists
ls -lh /home/avi/projects/coolify/coolify-mcp/uptime-kuma-monitors-complete-v2.json

# 4. Backup current configuration (if any monitors exist)
# Via UI: Settings → Backup → Export
```

**Expected Results**:
- ✅ HTTPS returns 200
- ✅ Container status: "Up X minutes (healthy)"
- ✅ V2 config file exists (19KB)

---

## 🚀 Phase 1: Critical Fixes (IMMEDIATE - Already Done)

### ✅ 1.1 Nginx Configuration Fix
**Status**: ✅ COMPLETED
**What was fixed**:
- Updated proxy IP from 10.0.12.2 → 10.0.5.2
- Reloaded Nginx service
- Verified external HTTPS access

**Verification**:
```bash
grep "proxy_pass" /etc/nginx/sites-available/uptime.theprofitplatform.com.au
# Should show: proxy_pass http://10.0.5.2:3001;

curl -sL -w "%{http_code}" https://uptime.theprofitplatform.com.au
# Should return: 200
```

---

## 📥 Phase 2: Monitor Import (30-60 minutes)

### Option A: Manual Import (Recommended for First Time)
**Time**: 45-60 minutes | **Difficulty**: Easy but tedious

#### Step 2.1: Access Dashboard
1. Open browser: https://uptime.theprofitplatform.com.au
2. Create admin account (if first time):
   - Username: `admin` (or your preference)
   - Password: Use strong password (20+ chars)
   - Email: Your email for notifications
3. Save credentials in password manager

**Success Criteria**: ✅ Can log into dashboard

---

#### Step 2.2: Import Critical Monitors First (15 minutes)
Import these 5 monitors first to get immediate visibility:

**Priority 1 - Critical Services (5 monitors)**

1. **Main Website**
   - Type: HTTP(s)
   - Name: Main Website
   - URL: https://theprofitplatform.com.au
   - Heartbeat Interval: 60 seconds
   - Retries: 3
   - Accepted Status Codes: 200-299
   - Tags: critical, web

2. **Coolify Dashboard**
   - Type: HTTP(s)
   - Name: Coolify Dashboard
   - URL: https://coolify.theprofitplatform.com.au
   - Heartbeat Interval: 60 seconds
   - Retries: 3
   - Accepted Status Codes: 200-299, 302
   - Tags: critical, infrastructure

3. **Uptime Kuma Self-Monitor**
   - Type: HTTP(s)
   - Name: Uptime Kuma
   - URL: https://uptime.theprofitplatform.com.au
   - Heartbeat Interval: 60 seconds
   - Retries: 3
   - Accepted Status Codes: 200-299
   - Tags: critical, monitoring

4. **Supabase Platform**
   - Type: HTTP(s)
   - Name: Supabase Platform
   - URL: https://supabase.theprofitplatform.com.au
   - Heartbeat Interval: 60 seconds
   - Retries: 3
   - Accepted Status Codes: 200-299
   - Tags: critical, database

5. **Coolify Main Container**
   - Type: Docker Container
   - Name: Coolify Main Container
   - Docker Container Name: coolify
   - Heartbeat Interval: 60 seconds
   - Retries: 3
   - Tags: critical, infrastructure

**Test**: All 5 should show green (UP) within 2 minutes

---

#### Step 2.3: Import Web Applications (15 minutes)
Import all 18 web application monitors using settings from V2 config.

**Quick Reference**:
- Type: HTTP(s)
- Interval: 60-120 seconds
- Retries: 2-3
- Tags: web-apps

**Services**:
1. SEO Dashboard
2. Portal
3. Flow App
4. Projects Portal
5. Repair Service
6. Battery Plus ⭐ NEW
7. LG Appliances ⭐ NEW
8. New Platform ⭐ NEW
9. Photo Gallery ⭐ NEW
10. ProtoSEO ⭐ NEW
11. Chat Service (accepts 404)
12. Links Manager (accepts 522)
13. Blog (accepts 502)
14. Dashboard (accepts 502)
15. Files Manager (accepts 502)
16. Browserless (accepts errors)
17. n8n Automation (accepts 502)
18. Ollama AI (accepts 401)

---

#### Step 2.4: Import Infrastructure Containers (15 minutes)
Import all 27 Docker container monitors.

**Quick Reference**:
- Type: Docker Container
- Interval: 60-120 seconds
- Retries: 2-3
- Tags: infrastructure, database, ci-cd

**Critical Infrastructure (Priority)**:
1. coolify ⭐ CRITICAL (already done in 2.2)
2. coolify-db
3. coolify-redis
4. coolify-realtime
5. coolify-sentinel

**Supabase Services (16 containers)**:
6. supabase-db-w84occs4w0wks4cc4kc8o484
7. supabase-auth-w84occs4w0wks4cc4kc8o484
8. supabase-storage-w84occs4w0wks4cc4kc8o484
9. supabase-kong-w84occs4w0wks4cc4kc8o484
10. supabase-studio-w84occs4w0wks4cc4kc8o484
11. realtime-dev-w84occs4w0wks4cc4kc8o484
12. imgproxy-w84occs4w0wks4cc4kc8o484 ⭐ NEW
13. supabase-analytics-w84occs4w0wks4cc4kc8o484 ⭐ NEW
14. supabase-db-proxy ⭐ NEW
15. supabase-edge-functions-w84occs4w0wks4cc4kc8o484 ⭐ NEW
16. supabase-meta-w84occs4w0wks4cc4kc8o484 ⭐ NEW
17. supabase-minio-w84occs4w0wks4cc4kc8o484 ⭐ NEW
18. supabase-rest-w84occs4w0wks4cc4kc8o484 ⭐ NEW
19. supabase-supavisor-w84occs4w0wks4cc4kc8o484 ⭐ NEW
20. supabase-vector-w84occs4w0wks4cc4kc8o484 ⭐ NEW

**GitHub Runners (3 containers)**:
21. runner-primary-vs4o4ogkcgwgwo8kgksg4koo
22. runner-automation-vs4o4ogkcgwgwo8kgksg4koo
23. runner-testing-vs4o4ogkcgwgwo8kgksg4koo

**Application Containers (3)**:
24. seo-automation
25. repaie-new
26. uptime-kuma-lgocksosco0o8o44s4g8wc0g
27. ock0kw08oow4og84ks0404oc-230343119050 ⭐ NEW

---

#### Step 2.5: Import Port & API Monitors (5 minutes)
Import remaining 7 monitors.

**Internal APIs (4)**:
1. SEO Automation API - http://localhost:9000/api/v2/health
2. Coolify Internal - http://localhost:8000

**Port Monitors (3)**:
3. Supabase DB Proxy Port - localhost:54322
4. SEO API Port - localhost:9000
5. Coolify API Port - localhost:8000

---

### Option B: Automated Import via API (15-30 minutes)
**Time**: 15-30 minutes | **Difficulty**: Requires API setup

**Note**: Uptime Kuma API requires authentication token. We'll create a script if you prefer this method.

**Steps**:
1. Generate API key in Uptime Kuma
2. Run automated import script
3. Verify all monitors created

---

## 🔔 Phase 3: Notification Setup (15-30 minutes)

### Step 3.1: Fix Existing Email Notifications (5 minutes)
**CRITICAL FIX**: Current email notifications are failing

1. Go to: Settings → Notifications
2. Find: "SEO Expert Email Alerts"
3. Click Edit
4. Check current SMTP settings:
   - Note the Port number (587 or 465)
5. Fix SSL setting:
   - **If Port 587**: UNCHECK "Secure" or select "STARTTLS"
   - **If Port 465**: CHECK "Secure" or select "SSL/TLS"
6. Click "Test" to verify
7. Save

**Success Criteria**: ✅ Test email received successfully

---

### Step 3.2: Add Discord Webhook (5 minutes)
**Recommended for real-time alerts**

#### Create Discord Webhook:
1. Open Discord server
2. Server Settings → Integrations → Webhooks
3. Create New Webhook
4. Name: "Uptime Kuma Alerts"
5. Select channel: #monitoring or #alerts
6. Copy Webhook URL

#### Configure in Uptime Kuma:
1. Settings → Notifications
2. Click "Setup Notification"
3. Select: Discord
4. Friendly Name: Discord Alerts
5. Paste Webhook URL
6. Click Test
7. Save

**Success Criteria**: ✅ Test message appears in Discord channel

---

### Step 3.3: Add Slack Webhook (Optional - 5 minutes)
**Alternative to Discord**

#### Create Slack Webhook:
1. Go to: https://api.slack.com/apps
2. Create New App
3. Choose "From scratch"
4. Name: Uptime Kuma
5. Select workspace
6. Features → Incoming Webhooks → Activate
7. Add New Webhook to Workspace
8. Select channel: #monitoring
9. Copy Webhook URL

#### Configure in Uptime Kuma:
1. Settings → Notifications
2. Setup Notification → Slack
3. Friendly Name: Slack Alerts
4. Paste Webhook URL
5. Test and Save

---

### Step 3.4: Configure Notification Groups (10 minutes)
**Set up smart notification routing**

Create 3 notification groups:

#### Group 1: Critical Alerts
- **Apply to**: critical tag (5 monitors)
- **Notifications**: Email + Discord/Slack
- **Down Notification**: Yes
- **Up Notification**: Yes
- **Repeat**: Every 30 minutes if still down

#### Group 2: Infrastructure Alerts
- **Apply to**: infrastructure, database tags (20 monitors)
- **Notifications**: Discord/Slack only
- **Down Notification**: Yes
- **Up Notification**: Yes
- **Repeat**: Every 60 minutes if still down

#### Group 3: Non-Critical Alerts
- **Apply to**: web-apps, automation tags (31 monitors)
- **Notifications**: Discord/Slack only
- **Down Notification**: Yes (after 3 failures)
- **Up Notification**: No
- **Repeat**: Once per day

---

## 🏷️ Phase 4: Organization & Testing (15-30 minutes)

### Step 4.1: Add Tags to All Monitors (10 minutes)
Apply consistent tags for easy filtering:

**Tag Structure**:
- `critical` (5) - Essential services
- `web-apps` (18) - Customer-facing services
- `infrastructure` (12) - Platform services
- `database` (8) - Data storage
- `ci-cd` (3) - GitHub runners
- `automation` (3) - Workflow tools
- `monitoring` (2) - Monitoring tools
- `ai-services` (1) - AI services

**How to Add Tags**:
1. Click on monitor
2. Edit → Tags
3. Add appropriate tags
4. Save

---

### Step 4.2: Test Critical Monitors (10 minutes)
Verify each critical service is reporting correctly:

```bash
# Test each critical service manually
curl -sL -w "%{http_code}\n" -o /dev/null https://theprofitplatform.com.au
curl -sL -w "%{http_code}\n" -o /dev/null https://coolify.theprofitplatform.com.au
curl -sL -w "%{http_code}\n" -o /dev/null https://uptime.theprofitplatform.com.au
curl -sL -w "%{http_code}\n" -o /dev/null https://supabase.theprofitplatform.com.au

# Check Coolify container
docker ps --filter "name=coolify" --format "{{.Status}}"
```

**Success Criteria**:
- ✅ All return expected status codes
- ✅ All monitors show green in dashboard
- ✅ Response times < 500ms

---

### Step 4.3: Create Status Page (10 minutes - Optional)
**Share system status with team/clients**

#### Create Public Status Page:
1. Go to: Status Pages
2. Click "New Status Page"
3. Settings:
   - Name: "The Profit Platform Status"
   - Slug: status
   - Description: "Real-time status of all services"
4. Add Monitor Groups:
   - Critical Services (5 monitors)
   - Web Applications (9 working services only)
5. Theme: Professional
6. Public Access: Yes
7. Save

**URL**: https://uptime.theprofitplatform.com.au/status/status

#### Create Internal Status Page:
1. New Status Page
2. Name: "Internal Infrastructure Status"
3. Slug: internal
4. Add ALL monitor groups
5. Password Protection: Yes
6. Password: [secure password]
7. Save

---

## 🔧 Phase 5: Advanced Configuration (Optional - 30 minutes)

### Step 5.1: Configure Maintenance Windows
**Prevent false alerts during planned maintenance**

1. Click on monitor
2. Maintenance → Schedule Maintenance
3. Set date/time range
4. Notification Strategy: "Do not send notifications"
5. Save

---

### Step 5.2: Set Up Mobile App Access (5 minutes)
**Monitor on the go**

#### iOS/Android:
1. Download "Uptime Kuma" app from App Store/Play Store
2. Open app
3. Add Server:
   - URL: https://uptime.theprofitplatform.com.au
   - Username: [your admin username]
   - Password: [your password]
4. Sync

---

### Step 5.3: Configure Automated Backups (10 minutes)
**Protect your monitoring configuration**

#### Create Backup Script:
```bash
cat > /home/avi/scripts/backup-uptime-kuma.sh << 'EOF'
#!/bin/bash
BACKUP_DIR="/home/avi/projects/coolify/coolify-mcp/backups"
DATE=$(date +%Y%m%d-%H%M%S)
mkdir -p "$BACKUP_DIR"

# Export via API (requires API key)
# curl -X GET "https://uptime.theprofitplatform.com.au/api/backup" \
#   -H "Authorization: Bearer YOUR_API_KEY" \
#   -o "$BACKUP_DIR/uptime-kuma-backup-$DATE.json"

# Manual backup reminder
echo "Manual backup needed for $DATE"
echo "Go to: https://uptime.theprofitplatform.com.au/settings/backup"
echo "Click: Export Backup"
echo "Save to: $BACKUP_DIR/uptime-kuma-backup-$DATE.json"
EOF

chmod +x /home/avi/scripts/backup-uptime-kuma.sh
```

#### Schedule with Cron:
```bash
# Daily backup at 2 AM
crontab -e
# Add line:
0 2 * * * /home/avi/scripts/backup-uptime-kuma.sh
```

---

## ✅ Phase 6: Post-Deployment Validation (15 minutes)

### Step 6.1: Verify Monitor Coverage
Run validation script:

```bash
cat > /tmp/validate-monitoring.sh << 'EOF'
#!/bin/bash
echo "=== VALIDATION REPORT ==="
echo ""

# Check all containers are running
echo "1. Container Status:"
TOTAL=$(docker ps --format "{{.Names}}" | wc -l)
echo "   Total containers running: $TOTAL"
echo "   Expected: 27"
[ "$TOTAL" -eq 27 ] && echo "   ✅ PASS" || echo "   ❌ FAIL"

# Check Uptime Kuma is accessible
echo ""
echo "2. Uptime Kuma Access:"
CODE=$(curl -sL -w "%{http_code}" -o /dev/null https://uptime.theprofitplatform.com.au)
echo "   HTTP Status: $CODE"
[ "$CODE" = "200" ] && echo "   ✅ PASS" || echo "   ❌ FAIL"

# Check critical services
echo ""
echo "3. Critical Services:"
for url in "https://theprofitplatform.com.au" "https://coolify.theprofitplatform.com.au" "https://supabase.theprofitplatform.com.au"; do
  CODE=$(curl -sL -w "%{http_code}" -o /dev/null --max-time 5 "$url")
  printf "   %-50s : %s\n" "$url" "$CODE"
done

# Check monitored ports
echo ""
echo "4. Monitored Ports:"
for port in 54322 9000 8000; do
  nc -zv localhost $port 2>&1 | grep -q succeeded && \
    echo "   ✅ Port $port: OPEN" || \
    echo "   ❌ Port $port: CLOSED"
done

echo ""
echo "=== END VALIDATION ==="
EOF

chmod +x /tmp/validate-monitoring.sh
/tmp/validate-monitoring.sh
```

**Expected Results**:
- ✅ All containers running (27/27)
- ✅ Uptime Kuma accessible (200)
- ✅ Critical services up
- ✅ Monitored ports open

---

### Step 6.2: Test Notification Delivery
**Verify alerts are working**

1. Select a non-critical monitor
2. Edit → Pause monitor for 5 minutes
3. Wait 2-3 minutes
4. Check: Email and Discord/Slack for "DOWN" alert
5. Resume monitor
6. Check: "UP" recovery alert received

**Success Criteria**:
- ✅ DOWN alert received within 3 minutes
- ✅ UP alert received after resume
- ✅ Alerts formatted correctly

---

### Step 6.3: Documentation Update
**Keep records current**

1. Export current backup:
   - Settings → Backup → Export
   - Save to: `/home/avi/projects/coolify/coolify-mcp/backups/uptime-kuma-production-$(date +%Y%m%d).json`

2. Update documentation:
   - Record admin credentials (in password manager)
   - Document notification channels
   - Save API keys securely

3. Create quick reference card:
   - Dashboard URL
   - Admin contact
   - Notification channels
   - Backup location

---

## 🔄 Rollback Procedure (If Needed)

### If Something Goes Wrong

#### Issue: Monitors showing all red
**Solution**:
1. Check network: `ping theprofitplatform.com.au`
2. Verify DNS: `nslookup theprofitplatform.com.au`
3. Check container: `docker logs uptime-kuma-lgocksosco0o8o44s4g8wc0g`
4. Restart container: `docker restart uptime-kuma-lgocksosco0o8o44s4g8wc0g`

#### Issue: Notifications flooding
**Solution**:
1. Settings → Notifications
2. Temporarily disable all notification groups
3. Review and adjust notification settings
4. Re-enable one group at a time

#### Issue: Need to restore previous configuration
**Solution**:
1. Settings → Backup → Import
2. Select backup file
3. Confirm restore
4. Restart container if needed

---

## 📊 Success Criteria Checklist

### Deployment Complete When:

- [ ] All 56 monitors imported and active
- [ ] All monitors showing correct status (green/red)
- [ ] Critical services (5) all green
- [ ] Container monitors (27) all green
- [ ] Web service monitors (26) showing expected status
- [ ] Port monitors (3) all green
- [ ] Email notifications working (test passed)
- [ ] Discord/Slack notifications working (test passed)
- [ ] All monitors tagged correctly
- [ ] Notification groups configured
- [ ] Critical alerts route to email + Discord/Slack
- [ ] Non-critical alerts route to Discord/Slack only
- [ ] Status page created (optional)
- [ ] Mobile app configured (optional)
- [ ] First backup exported and saved
- [ ] Documentation updated
- [ ] Team notified of new monitoring system

---

## 📞 Support & Troubleshooting

### Common Issues

#### Monitor stuck in "pending"
- Increase timeout
- Check URL/container name is correct
- Verify network connectivity

#### Container monitor shows wrong status
- Verify container name exactly matches: `docker ps --format "{{.Names}}"`
- Container may have been recreated with new name

#### High false positive rate
- Increase retry count
- Adjust heartbeat interval
- Add more accepted status codes

### Quick Commands

```bash
# Check Uptime Kuma logs
docker logs uptime-kuma-lgocksosco0o8o44s4g8wc0g --tail 100

# Restart Uptime Kuma
docker restart uptime-kuma-lgocksosco0o8o44s4g8wc0g

# Check Nginx config
sudo nginx -t
sudo systemctl reload nginx

# Test service accessibility
curl -sL -w "%{http_code}\n" -o /dev/null [URL]

# Check container status
docker ps --filter "name=[container]" --format "{{.Status}}"
```

---

## 📅 Timeline Summary

| Phase | Task | Time | Priority |
|-------|------|------|----------|
| 1 | Critical Fixes | ✅ Done | CRITICAL |
| 2.1 | Access Dashboard | 5 min | HIGH |
| 2.2 | Import Critical Monitors (5) | 15 min | HIGH |
| 2.3 | Import Web Apps (18) | 15 min | HIGH |
| 2.4 | Import Containers (27) | 15 min | HIGH |
| 2.5 | Import Ports/APIs (7) | 5 min | MEDIUM |
| 3.1 | Fix Email Notifications | 5 min | HIGH |
| 3.2 | Add Discord Webhook | 5 min | HIGH |
| 3.3 | Add Slack Webhook | 5 min | LOW |
| 3.4 | Configure Notification Groups | 10 min | MEDIUM |
| 4.1 | Add Tags | 10 min | MEDIUM |
| 4.2 | Test Critical Monitors | 10 min | HIGH |
| 4.3 | Create Status Page | 10 min | LOW |
| 5 | Advanced Configuration | 30 min | LOW |
| 6 | Post-Deployment Validation | 15 min | HIGH |

**Minimum Time** (Critical path only): 1 hour 15 minutes
**Recommended Time** (With testing): 1 hour 45 minutes
**Complete Time** (All optional): 2 hours 30 minutes

---

## 🎯 Next Steps

**Start with**:
1. Access https://uptime.theprofitplatform.com.au
2. Create admin account
3. Import 5 critical monitors first
4. Verify they're working
5. Then continue with remaining monitors

**Reference Files**:
- Configuration: `uptime-kuma-monitors-complete-v2.json`
- Quick Start: `QUICK-START-V2.md`
- Full Analysis: `UPTIME-KUMA-REVIEW-REPORT.md`

---

**Plan Created**: 2025-11-24
**Estimated Completion**: 1.5 - 2.5 hours
**Complexity**: Medium
**Risk Level**: Low (can rollback anytime)
**Success Rate**: High (configuration validated)

🚀 **Ready to deploy? Start with Phase 2.1!**
