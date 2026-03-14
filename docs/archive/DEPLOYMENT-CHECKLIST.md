# Uptime Kuma - Quick Deployment Checklist

## ⚡ Fast Track Deployment (1-2 hours)

Print this page and check off items as you complete them.

---

## 📋 Pre-Flight Check

- [ ] Uptime Kuma accessible: https://uptime.theprofitplatform.com.au
- [ ] Container healthy: `docker ps | grep uptime-kuma`
- [ ] V2 config exists: `ls uptime-kuma-monitors-complete-v2.json`
- [ ] Backup location ready: `mkdir -p ~/projects/coolify/coolify-mcp/backups`

---

## 🚀 Phase 1: Initial Setup (5 minutes)

- [ ] Open dashboard: https://uptime.theprofitplatform.com.au
- [ ] Create admin account (if new)
  - [ ] Username: _______________
  - [ ] Password: _______________ (save in password manager)
  - [ ] Email: _______________
- [ ] Log in successfully

---

## 🎯 Phase 2: Import Critical Monitors (15 minutes)

### Priority Monitors (Import These First)
- [ ] 1. Main Website (https://theprofitplatform.com.au)
- [ ] 2. Coolify Dashboard (https://coolify.theprofitplatform.com.au)
- [ ] 3. Uptime Kuma (https://uptime.theprofitplatform.com.au)
- [ ] 4. Supabase (https://supabase.theprofitplatform.com.au)
- [ ] 5. Coolify Container (docker: coolify)

**Test**: All 5 should be GREEN within 2 minutes

---

## 📦 Phase 3: Import All Web Services (15 minutes)

### Working Services (Should be GREEN)
- [ ] 6. SEO Dashboard
- [ ] 7. Portal
- [ ] 8. Flow
- [ ] 9. Projects
- [ ] 10. Repair Service
- [ ] 11. Battery Plus ⭐ NEW
- [ ] 12. LG Appliances ⭐ NEW
- [ ] 13. New Platform ⭐ NEW
- [ ] 14. Photo Gallery ⭐ NEW
- [ ] 15. ProtoSEO ⭐ NEW

### Services That May Be Down (Accept errors)
- [ ] 16. n8n (502 OK)
- [ ] 17. Jenkins (502 OK)
- [ ] 18. Glitchtip (502 OK)
- [ ] 19. Links (522 OK)
- [ ] 20. Blog (502 OK)
- [ ] 21. Dashboard (502 OK)
- [ ] 22. Files (502 OK)
- [ ] 23. Browserless (000 OK)
- [ ] 24. Chat (404 OK)
- [ ] 25. Ollama (401 OK)

---

## 🐳 Phase 4: Import Container Monitors (15 minutes)

### Coolify Containers
- [ ] 26. coolify (already done above)
- [ ] 27. coolify-db
- [ ] 28. coolify-redis
- [ ] 29. coolify-realtime
- [ ] 30. coolify-sentinel

### Supabase Containers (16 total)
- [ ] 31. supabase-db
- [ ] 32. supabase-auth
- [ ] 33. supabase-storage
- [ ] 34. supabase-kong
- [ ] 35. supabase-studio
- [ ] 36. realtime-dev
- [ ] 37. imgproxy ⭐ NEW
- [ ] 38. analytics ⭐ NEW
- [ ] 39. db-proxy ⭐ NEW
- [ ] 40. edge-functions ⭐ NEW
- [ ] 41. meta ⭐ NEW
- [ ] 42. minio ⭐ NEW
- [ ] 43. rest-api ⭐ NEW
- [ ] 44. supavisor ⭐ NEW
- [ ] 45. vector-db ⭐ NEW

### GitHub Runners
- [ ] 46. runner-primary
- [ ] 47. runner-automation
- [ ] 48. runner-testing

### Application Containers
- [ ] 49. seo-automation
- [ ] 50. repaie-new
- [ ] 51. uptime-kuma
- [ ] 52. unknown container ⭐ NEW

---

## 🔌 Phase 5: Import APIs & Ports (5 minutes)

### Internal APIs
- [ ] 53. SEO API Health (http://localhost:9000/api/v2/health)
- [ ] 54. Coolify Internal (http://localhost:8000)

### Port Monitors
- [ ] 55. Supabase DB Proxy (localhost:54322)
- [ ] 56. SEO API Port (localhost:9000)
- [ ] 57. Coolify API Port (localhost:8000)

**Total Imported**: ___ / 56 monitors

---

## 🔔 Phase 6: Configure Notifications (15 minutes)

### Fix Email
- [ ] Go to Settings → Notifications
- [ ] Find "SEO Expert Email Alerts"
- [ ] Fix SSL setting:
  - [ ] Port 587: Uncheck "Secure"
  - [ ] Port 465: Check "Secure"
- [ ] Test email
- [ ] ✅ Test passed

### Add Discord (Recommended)
- [ ] Create Discord webhook
- [ ] Add to Uptime Kuma
- [ ] Test notification
- [ ] ✅ Test passed

### Add Slack (Optional)
- [ ] Create Slack webhook
- [ ] Add to Uptime Kuma
- [ ] Test notification
- [ ] ✅ Test passed

---

## 🏷️ Phase 7: Organize Monitors (10 minutes)

### Add Tags to Monitors
- [ ] critical (5 monitors)
- [ ] web-apps (18 monitors)
- [ ] infrastructure (12 monitors)
- [ ] database (8 monitors)
- [ ] ci-cd (3 monitors)
- [ ] automation (3 monitors)
- [ ] monitoring (2 monitors)
- [ ] ai-services (1 monitor)

### Create Notification Groups
- [ ] Critical Alerts → Email + Discord/Slack
- [ ] Infrastructure → Discord/Slack only
- [ ] Non-Critical → Discord/Slack only

---

## ✅ Phase 8: Validation & Testing (15 minutes)

### Verify Critical Services
- [ ] All 5 critical monitors GREEN
- [ ] Response times < 500ms
- [ ] No false alerts

### Test Notifications
- [ ] Pause non-critical monitor
- [ ] Wait for DOWN alert (2-3 min)
- [ ] ✅ Alert received
- [ ] Resume monitor
- [ ] Wait for UP alert
- [ ] ✅ Recovery alert received

### Run Validation Script
```bash
/tmp/validate-monitoring.sh
```
- [ ] All containers running (27/27)
- [ ] Uptime Kuma accessible (200)
- [ ] Critical services up
- [ ] Ports open

---

## 💾 Phase 9: Backup & Document (5 minutes)

### Create First Backup
- [ ] Settings → Backup → Export
- [ ] Save to: `~/projects/coolify/coolify-mcp/backups/`
- [ ] Filename: `uptime-kuma-production-YYYYMMDD.json`

### Document Configuration
- [ ] Admin credentials saved in password manager
- [ ] Notification channels documented
- [ ] Status page URL saved (if created)
- [ ] Team notified

---

## 🎯 Final Checklist

### All Systems Go
- [ ] 56 monitors active
- [ ] All critical services green
- [ ] Notifications working
- [ ] Tags applied
- [ ] Backup created
- [ ] Documentation updated

### Optional Enhancements
- [ ] Status page created
- [ ] Mobile app configured
- [ ] Maintenance windows scheduled
- [ ] Automated backups configured

---

## 📊 Success Metrics

**Monitor Status**:
- Critical: ___ / 5 GREEN
- Web Apps: ___ / 18 responding correctly
- Containers: ___ / 27 GREEN
- Ports: ___ / 3 GREEN
- **Total**: ___ / 56 active

**Notifications**:
- Email: ✅ / ❌
- Discord: ✅ / ❌
- Slack: ✅ / ❌

**Coverage**:
- Container Coverage: ____ %
- Web Service Coverage: ____ %
- Infrastructure Coverage: ____ %

---

## 🚨 If Issues Occur

### Quick Fixes
- Monitor stuck: Increase timeout, check URL/name
- All red: Check network, restart container
- Notifications spam: Disable groups temporarily
- Need rollback: Import previous backup

### Emergency Contacts
- Dashboard: https://uptime.theprofitplatform.com.au
- Container logs: `docker logs uptime-kuma-lgocksosco0o8o44s4g8wc0g`
- Action plan: `ACTION-PLAN-FIX-UPTIME-KUMA.md`

---

## ✅ Deployment Complete!

Date: _______________
Time Started: _______________
Time Completed: _______________
Total Duration: _______________

Deployed By: _______________
Verified By: _______________

**Status**: 🎉 PRODUCTION READY

---

**Next Steps**:
1. Monitor for 24 hours
2. Adjust alert thresholds as needed
3. Create team dashboard access
4. Schedule first backup
5. Review weekly reports

---

Print Date: $(date +%Y-%m-%d)
Version: 2.0 (Complete Configuration)
