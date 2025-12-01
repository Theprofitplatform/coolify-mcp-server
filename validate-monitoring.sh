#!/bin/bash

##############################################################################
# Uptime Kuma Monitoring Validation Script
#
# Purpose: Validate that all infrastructure is monitored and accessible
# Usage: ./validate-monitoring.sh
# Location: /home/avi/projects/coolify/coolify-mcp/validate-monitoring.sh
##############################################################################

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Counters
PASS=0
FAIL=0
WARN=0

echo -e "${BLUE}╔══════════════════════════════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║         UPTIME KUMA MONITORING VALIDATION REPORT                     ║${NC}"
echo -e "${BLUE}╚══════════════════════════════════════════════════════════════════════╝${NC}"
echo ""
echo "Validation Date: $(date)"
echo "Hostname: $(hostname)"
echo ""

##############################################################################
# TEST 1: Container Status
##############################################################################
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${BLUE}TEST 1: Container Status${NC}"
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"

TOTAL_CONTAINERS=$(docker ps --format "{{.Names}}" | wc -l)
EXPECTED_CONTAINERS=27

echo "Total containers running: $TOTAL_CONTAINERS"
echo "Expected: $EXPECTED_CONTAINERS"

if [ "$TOTAL_CONTAINERS" -eq "$EXPECTED_CONTAINERS" ]; then
    echo -e "${GREEN}✅ PASS: All expected containers are running${NC}"
    ((PASS++))
else
    echo -e "${RED}❌ FAIL: Container count mismatch${NC}"
    ((FAIL++))
fi

# Check Uptime Kuma container specifically
if docker ps --filter "name=uptime-kuma" --format "{{.Status}}" | grep -q "healthy"; then
    echo -e "${GREEN}✅ PASS: Uptime Kuma container is healthy${NC}"
    ((PASS++))
else
    echo -e "${RED}❌ FAIL: Uptime Kuma container is not healthy${NC}"
    ((FAIL++))
fi

# Check Coolify container
if docker ps --filter "name=^coolify$" --format "{{.Status}}" | grep -q "healthy"; then
    echo -e "${GREEN}✅ PASS: Coolify container is healthy${NC}"
    ((PASS++))
else
    echo -e "${RED}❌ FAIL: Coolify container is not healthy${NC}"
    ((FAIL++))
fi

echo ""

##############################################################################
# TEST 2: Uptime Kuma Accessibility
##############################################################################
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${BLUE}TEST 2: Uptime Kuma Accessibility${NC}"
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"

# Test HTTPS access
HTTP_CODE=$(curl -sL -w "%{http_code}" -o /dev/null --max-time 10 https://uptime.theprofitplatform.com.au 2>/dev/null)
RESPONSE_TIME=$(curl -sL -w "%{time_total}" -o /dev/null --max-time 10 https://uptime.theprofitplatform.com.au 2>/dev/null)

echo "HTTP Status Code: $HTTP_CODE"
echo "Response Time: ${RESPONSE_TIME}s"

if [ "$HTTP_CODE" = "200" ]; then
    echo -e "${GREEN}✅ PASS: Uptime Kuma is accessible via HTTPS${NC}"
    ((PASS++))
else
    echo -e "${RED}❌ FAIL: Uptime Kuma returned HTTP $HTTP_CODE${NC}"
    ((FAIL++))
fi

# Check response time
if (( $(echo "$RESPONSE_TIME < 2.0" | bc -l) )); then
    echo -e "${GREEN}✅ PASS: Response time is acceptable (<2s)${NC}"
    ((PASS++))
else
    echo -e "${YELLOW}⚠️  WARN: Response time is slow (>2s)${NC}"
    ((WARN++))
fi

# Test local access
LOCAL_CODE=$(curl -s -o /dev/null -w "%{http_code}" http://localhost:3001 --max-time 5 2>/dev/null)
if [ "$LOCAL_CODE" = "302" ] || [ "$LOCAL_CODE" = "200" ]; then
    echo -e "${GREEN}✅ PASS: Local container access working${NC}"
    ((PASS++))
else
    echo -e "${RED}❌ FAIL: Local container not accessible${NC}"
    ((FAIL++))
fi

echo ""

##############################################################################
# TEST 3: Critical Services Availability
##############################################################################
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${BLUE}TEST 3: Critical Services Availability${NC}"
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"

declare -a CRITICAL_SERVICES=(
    "https://theprofitplatform.com.au"
    "https://coolify.theprofitplatform.com.au"
    "https://uptime.theprofitplatform.com.au"
    "https://supabase.theprofitplatform.com.au"
)

CRITICAL_PASS=0
CRITICAL_TOTAL=${#CRITICAL_SERVICES[@]}

for url in "${CRITICAL_SERVICES[@]}"; do
    CODE=$(curl -sL -w "%{http_code}" -o /dev/null --max-time 5 "$url" 2>/dev/null)
    if [ "$CODE" = "200" ] || [ "$CODE" = "302" ]; then
        echo -e "${GREEN}✅${NC} $url : $CODE"
        ((CRITICAL_PASS++))
    else
        echo -e "${RED}❌${NC} $url : $CODE"
    fi
done

if [ "$CRITICAL_PASS" -eq "$CRITICAL_TOTAL" ]; then
    echo -e "${GREEN}✅ PASS: All critical services accessible ($CRITICAL_PASS/$CRITICAL_TOTAL)${NC}"
    ((PASS++))
else
    echo -e "${RED}❌ FAIL: Some critical services down ($CRITICAL_PASS/$CRITICAL_TOTAL)${NC}"
    ((FAIL++))
fi

echo ""

##############################################################################
# TEST 4: Working Web Services
##############################################################################
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${BLUE}TEST 4: Working Web Services (Should be 200 OK)${NC}"
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"

declare -a WEB_SERVICES=(
    "https://seodashboard.theprofitplatform.com.au"
    "https://portal.theprofitplatform.com.au"
    "https://flow.theprofitplatform.com.au"
    "https://projects.theprofitplatform.com.au"
    "https://repair.theprofitplatform.com.au"
    "https://batteryplus.theprofitplatform.com.au"
    "https://lg.theprofitplatform.com.au"
    "https://new.theprofitplatform.com.au"
    "https://photo.theprofitplatform.com.au"
    "https://protoseo.theprofitplatform.com.au"
)

WEB_PASS=0
WEB_TOTAL=${#WEB_SERVICES[@]}

for url in "${WEB_SERVICES[@]}"; do
    CODE=$(curl -sL -w "%{http_code}" -o /dev/null --max-time 5 "$url" 2>/dev/null)
    if [ "$CODE" = "200" ]; then
        echo -e "${GREEN}✅${NC} $(printf '%-50s' "$url") : $CODE"
        ((WEB_PASS++))
    else
        echo -e "${YELLOW}⚠️ ${NC} $(printf '%-50s' "$url") : $CODE"
    fi
done

echo ""
echo "Working services: $WEB_PASS / $WEB_TOTAL"
if [ "$WEB_PASS" -ge 8 ]; then
    echo -e "${GREEN}✅ PASS: Majority of web services are accessible${NC}"
    ((PASS++))
else
    echo -e "${YELLOW}⚠️  WARN: Several web services may be down${NC}"
    ((WARN++))
fi

echo ""

##############################################################################
# TEST 5: Monitored Ports
##############################################################################
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${BLUE}TEST 5: Monitored Ports${NC}"
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"

declare -a PORTS=(54322 9000 8000)
PORT_PASS=0

for port in "${PORTS[@]}"; do
    if nc -zv localhost $port 2>&1 | grep -q succeeded; then
        echo -e "${GREEN}✅ Port $port: OPEN${NC}"
        ((PORT_PASS++))
    else
        echo -e "${RED}❌ Port $port: CLOSED${NC}"
    fi
done

if [ "$PORT_PASS" -eq ${#PORTS[@]} ]; then
    echo -e "${GREEN}✅ PASS: All monitored ports are open${NC}"
    ((PASS++))
else
    echo -e "${YELLOW}⚠️  WARN: Some monitored ports are closed${NC}"
    ((WARN++))
fi

echo ""

##############################################################################
# TEST 6: Nginx Configuration
##############################################################################
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${BLUE}TEST 6: Nginx Configuration${NC}"
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"

# Check Nginx is running
if systemctl is-active --quiet nginx; then
    echo -e "${GREEN}✅ PASS: Nginx service is running${NC}"
    ((PASS++))
else
    echo -e "${RED}❌ FAIL: Nginx service is not running${NC}"
    ((FAIL++))
fi

# Check Nginx syntax
if sudo nginx -t 2>&1 | grep -q "syntax is ok"; then
    echo -e "${GREEN}✅ PASS: Nginx configuration syntax is valid${NC}"
    ((PASS++))
else
    echo -e "${RED}❌ FAIL: Nginx configuration has syntax errors${NC}"
    ((FAIL++))
fi

# Check correct proxy IP
PROXY_IP=$(grep "proxy_pass" /etc/nginx/sites-available/uptime.theprofitplatform.com.au 2>/dev/null | grep -oP '10\.0\.\d+\.\d+')
CONTAINER_IP=$(docker inspect uptime-kuma-lgocksosco0o8o44s4g8wc0g --format '{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}' 2>/dev/null)

echo "Nginx proxy IP: $PROXY_IP"
echo "Container IP: $CONTAINER_IP"

if [ "$PROXY_IP" = "$CONTAINER_IP" ]; then
    echo -e "${GREEN}✅ PASS: Nginx proxy pointing to correct IP${NC}"
    ((PASS++))
else
    echo -e "${RED}❌ FAIL: Nginx proxy IP mismatch${NC}"
    ((FAIL++))
fi

echo ""

##############################################################################
# TEST 7: Configuration File Validation
##############################################################################
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${BLUE}TEST 7: Configuration File Validation${NC}"
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"

CONFIG_FILE="/home/avi/projects/coolify/coolify-mcp/uptime-kuma-monitors-complete-v2.json"

if [ -f "$CONFIG_FILE" ]; then
    echo -e "${GREEN}✅ PASS: V2 configuration file exists${NC}"
    ((PASS++))

    # Validate JSON
    if jq . "$CONFIG_FILE" > /dev/null 2>&1; then
        echo -e "${GREEN}✅ PASS: JSON syntax is valid${NC}"
        ((PASS++))

        MONITOR_COUNT=$(jq 'length' "$CONFIG_FILE")
        echo "Monitor count in config: $MONITOR_COUNT"

        if [ "$MONITOR_COUNT" -eq 56 ]; then
            echo -e "${GREEN}✅ PASS: All 56 monitors present in config${NC}"
            ((PASS++))
        else
            echo -e "${RED}❌ FAIL: Expected 56 monitors, found $MONITOR_COUNT${NC}"
            ((FAIL++))
        fi
    else
        echo -e "${RED}❌ FAIL: JSON syntax is invalid${NC}"
        ((FAIL++))
    fi
else
    echo -e "${RED}❌ FAIL: V2 configuration file not found${NC}"
    ((FAIL++))
fi

echo ""

##############################################################################
# TEST 8: Documentation Files
##############################################################################
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${BLUE}TEST 8: Documentation Files${NC}"
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"

DOC_DIR="/home/avi/projects/coolify/coolify-mcp"
declare -a DOC_FILES=(
    "ACTION-PLAN-FIX-UPTIME-KUMA.md"
    "QUICK-START-V2.md"
    "UPTIME-KUMA-REVIEW-REPORT.md"
    "README-UPTIME-KUMA.md"
    "DEPLOYMENT-CHECKLIST.md"
)

DOC_COUNT=0
for file in "${DOC_FILES[@]}"; do
    if [ -f "$DOC_DIR/$file" ]; then
        echo -e "${GREEN}✅${NC} $file"
        ((DOC_COUNT++))
    else
        echo -e "${RED}❌${NC} $file (missing)"
    fi
done

if [ "$DOC_COUNT" -eq ${#DOC_FILES[@]} ]; then
    echo -e "${GREEN}✅ PASS: All documentation files present${NC}"
    ((PASS++))
else
    echo -e "${YELLOW}⚠️  WARN: Some documentation files missing${NC}"
    ((WARN++))
fi

echo ""

##############################################################################
# SUMMARY
##############################################################################
echo -e "${BLUE}╔══════════════════════════════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║                         VALIDATION SUMMARY                           ║${NC}"
echo -e "${BLUE}╚══════════════════════════════════════════════════════════════════════╝${NC}"
echo ""

TOTAL_TESTS=$((PASS + FAIL + WARN))

echo "Total Tests Run: $TOTAL_TESTS"
echo -e "${GREEN}✅ Passed: $PASS${NC}"
echo -e "${RED}❌ Failed: $FAIL${NC}"
echo -e "${YELLOW}⚠️  Warnings: $WARN${NC}"
echo ""

# Calculate percentage
if [ "$TOTAL_TESTS" -gt 0 ]; then
    PASS_PERCENT=$((PASS * 100 / TOTAL_TESTS))
    echo "Pass Rate: $PASS_PERCENT%"
fi

echo ""

# Overall status
if [ "$FAIL" -eq 0 ]; then
    echo -e "${GREEN}╔══════════════════════════════════════════════════════════════════════╗${NC}"
    echo -e "${GREEN}║                    ✅ ALL VALIDATIONS PASSED                          ║${NC}"
    echo -e "${GREEN}║          System is ready for monitor deployment!                    ║${NC}"
    echo -e "${GREEN}╚══════════════════════════════════════════════════════════════════════╝${NC}"
    exit 0
elif [ "$FAIL" -le 2 ]; then
    echo -e "${YELLOW}╔══════════════════════════════════════════════════════════════════════╗${NC}"
    echo -e "${YELLOW}║                 ⚠️  MINOR ISSUES DETECTED                            ║${NC}"
    echo -e "${YELLOW}║     System is mostly ready but needs some attention                 ║${NC}"
    echo -e "${YELLOW}╚══════════════════════════════════════════════════════════════════════╝${NC}"
    exit 1
else
    echo -e "${RED}╔══════════════════════════════════════════════════════════════════════╗${NC}"
    echo -e "${RED}║                  ❌ CRITICAL ISSUES FOUND                             ║${NC}"
    echo -e "${RED}║         Please fix issues before deploying monitors                 ║${NC}"
    echo -e "${RED}╚══════════════════════════════════════════════════════════════════════╝${NC}"
    exit 2
fi
