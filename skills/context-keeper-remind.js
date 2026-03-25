#!/usr/bin/env node
/**
 * context-keeper/remind.js
 * PostToolUse hook: counts Write/Edit operations per session.
 * After THRESHOLD edits, injects a reminder into Claude's context.
 * Threshold: 3 (aggressive mode)
 */

const fs = require('fs');
const os = require('os');
const path = require('path');

const COUNTER_FILE = path.join(os.homedir(), '.claude', 'projects', 'shared-kb', '.ck-counter');
const THRESHOLD = 3;

let count = 0;
const today = new Date().toDateString();

// Read current count
try {
  const data = JSON.parse(fs.readFileSync(COUNTER_FILE, 'utf8'));
  if (data.date === today) {
    count = data.count || 0;
  }
} catch (_) {
  // File doesn't exist yet — first run
}

count++;

// Persist updated count
try {
  fs.mkdirSync(path.dirname(COUNTER_FILE), { recursive: true });
  fs.writeFileSync(COUNTER_FILE, JSON.stringify({ count, date: today }), 'utf8');
} catch (_) {}

// Inject reminder once threshold is crossed, then every 3 edits after
if (count >= THRESHOLD && (count - THRESHOLD) % 3 === 0) {
  process.stdout.write(
    `\n📸 CONTEXT-KEEPER [${count} archivos modificados]: ` +
    `Guarda un snapshot ahora para no perder el contexto. ` +
    `Ejecuta: /context-keeper save\n\n`
  );
}
