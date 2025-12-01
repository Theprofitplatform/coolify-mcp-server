#!/bin/bash
# Setup Notifications for Coolify MCP Monitoring
#
# This script configures Discord and email alerting for:
# - Health check failures
# - Backup verification failures
# - Uptime Kuma alerts
#
# Usage: ./scripts/setup-notifications.sh

set -euo pipefail

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m'

log_info() { echo -e "${BLUE}[INFO]${NC} $1"; }
log_success() { echo -e "${GREEN}[SUCCESS]${NC} $1"; }
log_warn() { echo -e "${YELLOW}[WARN]${NC} $1"; }
log_error() { echo -e "${RED}[ERROR]${NC} $1"; }

echo ""
echo "╔══════════════════════════════════════════════════════════════════════╗"
echo "║     NOTIFICATION SETUP - Coolify MCP Monitoring                      ║"
echo "╚══════════════════════════════════════════════════════════════════════╝"
echo ""

# Check if running as user with sudo access
if [[ $EUID -eq 0 ]]; then
    log_error "Please run as regular user (not root). Script will use sudo when needed."
    exit 1
fi

# Configuration file
NOTIFY_CONFIG="/etc/default/coolify-notifications"

echo "This will configure alerting for your monitoring stack."
echo ""

# Discord Webhook
read -p "Enter Discord Webhook URL (or press Enter to skip): " DISCORD_URL
if [[ -n "$DISCORD_URL" ]]; then
    # Validate URL format
    if [[ ! "$DISCORD_URL" =~ ^https://discord(app)?\.com/api/webhooks/ ]]; then
        log_error "Invalid Discord webhook URL format"
        log_info "Expected: https://discord.com/api/webhooks/..."
        exit 1
    fi
    log_success "Discord webhook configured"
else
    log_warn "Discord notifications skipped"
fi

echo ""

# Email Configuration
read -p "Enter Email for alerts (or press Enter to skip): " ALERT_EMAIL
if [[ -n "$ALERT_EMAIL" ]]; then
    read -p "Enter SMTP Server (e.g., smtp.gmail.com): " SMTP_SERVER
    read -p "Enter SMTP Port (e.g., 587): " SMTP_PORT
    read -p "Enter SMTP Username: " SMTP_USER
    read -s -p "Enter SMTP Password: " SMTP_PASS
    echo ""
    log_success "Email notifications configured"
else
    log_warn "Email notifications skipped"
fi

echo ""

# Create/update notification config
log_info "Creating notification configuration..."

sudo tee "$NOTIFY_CONFIG" > /dev/null << EOF
# Coolify MCP Notification Configuration
# Created: $(date)
# DO NOT commit this file to git!

# Discord Alerts
DISCORD_WEBHOOK_URL="${DISCORD_URL:-}"

# Email Alerts
ALERT_EMAIL="${ALERT_EMAIL:-}"
SMTP_SERVER="${SMTP_SERVER:-}"
SMTP_PORT="${SMTP_PORT:-587}"
SMTP_USER="${SMTP_USER:-}"
SMTP_PASS="${SMTP_PASS:-}"

# Alert Levels (critical, warning, info)
ALERT_LEVEL="warning"

# Services to monitor
MONITOR_COOLIFY=true
MONITOR_SUPABASE=true
MONITOR_REDIS=true
MONITOR_BROWSERLESS=true
EOF

sudo chmod 600 "$NOTIFY_CONFIG"
sudo chown root:root "$NOTIFY_CONFIG"

log_success "Configuration saved to $NOTIFY_CONFIG"

# Test Discord notification
if [[ -n "$DISCORD_URL" ]]; then
    echo ""
    read -p "Send test notification to Discord? (y/N): " TEST_DISCORD
    if [[ "$TEST_DISCORD" =~ ^[Yy]$ ]]; then
        log_info "Sending test notification..."

        curl -s -X POST "$DISCORD_URL" \
            -H "Content-Type: application/json" \
            -d '{
                "embeds": [{
                    "title": "🔔 Test Notification",
                    "description": "Coolify MCP monitoring is now configured!",
                    "color": 5763719,
                    "fields": [
                        {"name": "Server", "value": "'"$(hostname)"'", "inline": true},
                        {"name": "Status", "value": "✅ Connected", "inline": true}
                    ],
                    "footer": {"text": "Coolify MCP Monitoring"}
                }]
            }' && log_success "Test notification sent!" || log_error "Failed to send test notification"
    fi
fi

echo ""
log_success "Notification setup complete!"
echo ""
echo "Next steps:"
echo "  1. Update health-check.sh to use these credentials"
echo "  2. Configure Uptime Kuma notifications (see below)"
echo "  3. Test alerting with: ./scripts/test-alerts.sh"
echo ""
echo "Uptime Kuma Notification Setup:"
echo "  1. Open: https://uptime.theprofitplatform.com.au"
echo "  2. Go to: Settings → Notifications"
echo "  3. Add Discord: Webhook URL = $DISCORD_URL"
echo "  4. Apply to all monitors"
echo ""
