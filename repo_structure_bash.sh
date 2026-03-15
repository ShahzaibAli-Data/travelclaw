# 1. Create the full default workspace path (macOS uses ~ for home)
mkdir -p ~/.openclaw/workspace/skills

# 2. Now cd into it — this should succeed
cd ~/.openclaw/workspace/skills

# 3. Create your travelclaw folder & go in
mkdir travelclaw && cd travelclaw

# SKILL.md — paste the full one from my earlier message
cat > SKILL.md << 'EOF'
# travelclaw — Your personal flight butler (by ShahzaibAli-Data)

**Slug:** travelclaw
**One-liner:** Paste any flight confirmation → I check you in, track, pack, calendar, remind & rebook. All from WhatsApp.

**Triggers (regex + vision):**
`flight|boarding|check.in|PNR|IATA|departure|arrival|Lufthansa|United|BA|AF|LH|QR|EK|...` + any image containing barcode/QR or airline logo + Gmail/Outlook forward.

**Tools this skill injects & uses:**
- `agent-browser` (with pre-loaded airline login cookies + selectors)
- `exec` → `curl flightaware + aviationstack + amadeus-fallback`
- `pdf-extract` + `vision-ocr` (for screenshots & boarding passes)
- `obsidian-write` + `apply_patch`
- `caldav-create-event` + `caldav-update`
- `agent-send` (WhatsApp/Telegram/Signal 2h reminder + QR)
- `cron-hook` (every 30 min status poll when active flight detected)

**Full workflows (ready to run):**
1. Parse → extract airline, flight#, date, PNR, passengers (ask confirmation in 1 message)
2. Check-in → try official URL first, fallback headless Playwright. **ALWAYS ask** “Ready to hit Check-in? Say YES”
3. Success → CalDAV event + Obsidian note + send QR
4. Monitor → auto-cron, alert on delay/gate change

**Guardrails:**
- NEVER auto-click final confirm without “DO IT”
- PNR never shared publicly
- Sessions sandboxed + screenshot for review

(You can paste the longer version I gave you earlier if you want the bonuses!)
EOF

# _meta.json
cat > _meta.json << 'EOF'
{
  "name": "travelclaw",
  "author": "ShahzaibAli-Data",
  "github": "https://github.com/ShahzaibAli-Data/travelclaw",
  "version": "1.0.0",
  "icon": "🛫",
  "category": "travel",
  "tags": ["travel","automation","productivity"],
  "requires": ["agent-browser","pdf-extract","caldav","obsidian"],
  "description": "Auto check-in 20+ airlines from chat/screenshots/PDFs. Flight butler by ShahzaibAli-Data."
}
EOF

# airlines.json (starter — expand later)
cat > airlines.json << 'EOF'
{
  "LH": {"name": "Lufthansa", "checkin_url": "https://www.lufthansa.com/de/en/online-check-in"},
  "UA": {"name": "United", "checkin_url": "https://www.united.com/en/us/checkin"},
  "BA": {"name": "British Airways", "checkin_url": "https://www.britishairways.com/travel/checkin/public/en_gb"}
}
EOF

# README.md for GitHub shine
cat > README.md << 'EOF'
# 🦞 travelclaw — OpenClaw Skill

Auto-check-in flights from WhatsApp/email/screenshots. Tracks status, makes packing lists, calendar events & boarding reminders.

Install: `clawhub install github:ShahzaibAli-Data/travelclaw`

Star ⭐ if it saved your morning rush.
EOF