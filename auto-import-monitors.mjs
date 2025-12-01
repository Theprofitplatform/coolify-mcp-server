#!/usr/bin/env node

/**
 * Automated Uptime Kuma Monitor Import Script
 *
 * This script creates all 56 monitors automatically via the Uptime Kuma API
 *
 * Prerequisites:
 * 1. Uptime Kuma must be running and accessible
 * 2. You must have created an admin account
 * 3. You need your username and password OR an API key
 *
 * Usage:
 *   With username/password:
 *     node auto-import-monitors.mjs --username=admin --password=your_password
 *
 *   With API key (if available):
 *     node auto-import-monitors.mjs --apikey=your_api_key
 *
 * Time to complete: ~2 minutes for all 56 monitors
 */

import { io } from 'socket.io-client';
import { readFileSync } from 'fs';

// Configuration
const UPTIME_KUMA_URL = process.env.UPTIME_KUMA_URL || 'https://uptime.theprofitplatform.com.au';
const CONFIG_FILE = './uptime-kuma-monitors-complete-v2.json';

// Parse command line arguments
const args = process.argv.slice(2).reduce((acc, arg) => {
  const [key, value] = arg.split('=');
  acc[key.replace('--', '')] = value;
  return acc;
}, {});

// Colors for output
const colors = {
  reset: '\x1b[0m',
  bright: '\x1b[1m',
  red: '\x1b[31m',
  green: '\x1b[32m',
  yellow: '\x1b[33m',
  blue: '\x1b[34m',
  cyan: '\x1b[36m'
};

function log(message, color = 'reset') {
  console.log(`${colors[color]}${message}${colors.reset}`);
}

function logSuccess(message) {
  log(`✅ ${message}`, 'green');
}

function logError(message) {
  log(`❌ ${message}`, 'red');
}

function logInfo(message) {
  log(`ℹ️  ${message}`, 'blue');
}

function logWarning(message) {
  log(`⚠️  ${message}`, 'yellow');
}

// Load monitors configuration
let monitors;
try {
  const configData = readFileSync(CONFIG_FILE, 'utf8');
  monitors = JSON.parse(configData);
  logSuccess(`Loaded ${monitors.length} monitors from configuration`);
} catch (error) {
  logError(`Failed to load configuration file: ${error.message}`);
  process.exit(1);
}

// Validate arguments
if (!args.username && !args.apikey) {
  log('\n╔══════════════════════════════════════════════════════════════════════╗', 'cyan');
  log('║     UPTIME KUMA AUTOMATED MONITOR IMPORT                             ║', 'cyan');
  log('╚══════════════════════════════════════════════════════════════════════╝\n', 'cyan');

  logError('Missing authentication credentials!\n');

  log('Usage:', 'bright');
  log('  With username/password:');
  log('    node auto-import-monitors.mjs --username=admin --password=your_password\n');
  log('  With API key:');
  log('    node auto-import-monitors.mjs --apikey=your_api_key\n');

  log('First time setup:', 'bright');
  log('  1. Open: https://uptime.theprofitplatform.com.au');
  log('  2. Create admin account (username + password)');
  log('  3. Then run this script with your credentials\n');

  logInfo(`This script will import ${monitors.length} monitors automatically`);
  logInfo('Estimated time: 2-3 minutes\n');

  process.exit(1);
}

// Connect to Uptime Kuma
log('\n╔══════════════════════════════════════════════════════════════════════╗', 'cyan');
log('║     UPTIME KUMA AUTOMATED MONITOR IMPORT                             ║', 'cyan');
log('╚══════════════════════════════════════════════════════════════════════╝\n', 'cyan');

logInfo(`Connecting to: ${UPTIME_KUMA_URL}`);
logInfo(`Monitors to import: ${monitors.length}\n`);

const socket = io(UPTIME_KUMA_URL, {
  transports: ['websocket', 'polling'],
  timeout: 10000
});

let isAuthenticated = false;
let monitorStats = {
  created: 0,
  failed: 0,
  skipped: 0
};

// Handle connection
socket.on('connect', () => {
  logSuccess('Connected to Uptime Kuma');

  // Authenticate
  if (args.username && args.password) {
    logInfo('Authenticating with username/password...');
    socket.emit('login', {
      username: args.username,
      password: args.password,
      token: ''
    }, (response) => {
      handleAuthResponse(response);
    });
  } else if (args.apikey) {
    logInfo('Authenticating with API key...');
    socket.emit('loginByToken', args.apikey, (response) => {
      handleAuthResponse(response);
    });
  }
});

socket.on('connect_error', (error) => {
  logError(`Connection failed: ${error.message}`);
  process.exit(1);
});

socket.on('disconnect', () => {
  if (isAuthenticated) {
    logInfo('Disconnected from Uptime Kuma');
  }
});

// Handle authentication response
function handleAuthResponse(response) {
  if (response.ok) {
    isAuthenticated = true;
    logSuccess('Authentication successful!\n');

    log('═══════════════════════════════════════════════════════════════════════\n', 'cyan');
    log('Starting monitor import...\n', 'bright');

    importMonitors();
  } else {
    logError(`Authentication failed: ${response.msg || 'Unknown error'}`);
    logError('Please check your credentials and try again\n');
    socket.close();
    process.exit(1);
  }
}

// Import all monitors
async function importMonitors() {
  let processed = 0;
  const total = monitors.length;

  // Process monitors in batches to avoid overwhelming the server
  const BATCH_SIZE = 5;

  for (let i = 0; i < monitors.length; i += BATCH_SIZE) {
    const batch = monitors.slice(i, i + BATCH_SIZE);

    await Promise.all(batch.map(monitor => createMonitor(monitor)));

    processed += batch.length;
    const percentage = Math.round((processed / total) * 100);
    logInfo(`Progress: ${processed}/${total} (${percentage}%)`);
  }

  // Final summary
  log('\n═══════════════════════════════════════════════════════════════════════\n', 'cyan');
  log('IMPORT COMPLETE!\n', 'bright');

  logSuccess(`Successfully created: ${monitorStats.created} monitors`);
  if (monitorStats.skipped > 0) {
    logWarning(`Skipped (already exist): ${monitorStats.skipped} monitors`);
  }
  if (monitorStats.failed > 0) {
    logError(`Failed: ${monitorStats.failed} monitors`);
  }

  log('\n═══════════════════════════════════════════════════════════════════════\n', 'cyan');
  logInfo('Next steps:');
  log('  1. Open: https://uptime.theprofitplatform.com.au');
  log('  2. Verify all monitors are green');
  log('  3. Configure notifications (Settings → Notifications)');
  log('  4. Create status page (optional)\n');

  socket.close();
  process.exit(0);
}

// Create a single monitor
function createMonitor(config) {
  return new Promise((resolve) => {
    // Prepare monitor data in Uptime Kuma format
    const monitorData = {
      type: config.type,
      name: config.name,
      description: config.description || '',
      interval: config.interval,
      retryInterval: config.retryInterval || config.interval,
      resendInterval: config.resendInterval || 0,
      maxretries: config.maxRetries || 2,
      upsideDown: false,
      notificationIDList: {},
      expiryNotification: false,
      ignoreTls: false,
      maxredirects: 10,
      accepted_statuscodes: config.accepted_statuscodes || ['200-299'],
      dns_resolve_type: 'A',
      dns_resolve_server: '1.1.1.1',
      proxyId: null,
      method: 'GET',
      body: null,
      headers: null,
      authMethod: null
    };

    // Add type-specific fields
    if (config.type === 'http' || config.type === 'https') {
      monitorData.url = config.url;
      monitorData.maxretries = config.maxRetries || 3;
    } else if (config.type === 'port') {
      monitorData.hostname = config.hostname;
      monitorData.port = config.port;
    } else if (config.type === 'docker') {
      monitorData.docker_container = config.docker_container;
      monitorData.docker_host = config.docker_host || null;
    }

    // Create the monitor
    socket.emit('add', monitorData, (response) => {
      if (response.ok) {
        logSuccess(`Created: ${config.name}`);
        monitorStats.created++;
      } else if (response.msg && response.msg.includes('already exists')) {
        logWarning(`Skipped: ${config.name} (already exists)`);
        monitorStats.skipped++;
      } else {
        logError(`Failed: ${config.name} - ${response.msg || 'Unknown error'}`);
        monitorStats.failed++;
      }
      resolve();
    });
  });
}

// Handle process termination
process.on('SIGINT', () => {
  log('\n\nImport interrupted by user', 'yellow');
  socket.close();
  process.exit(0);
});
