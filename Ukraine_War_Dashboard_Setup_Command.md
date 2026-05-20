# UKRAINE WAR INTELLIGENCE DASHBOARD — INITIAL SETUP COMMAND

**Paste this entire document as the first message in a new Cowork project. It will instruct Claude to build 4 intelligence dashboards tracking the Russia-Ukraine war, then provide a daily update workflow.**

---

## INITIAL BUILD COMMAND

Build a complete set of 4 intelligence dashboards tracking the Russia-Ukraine War. Each dashboard is a single self-contained HTML file with dark theme (#0d1117 background), tabbed navigation, Chart.js charts (CDN: `https://cdnjs.cloudflare.com/ajax/libs/Chart.js/4.4.1/chart.umd.min.js`), and responsive design. The visual style should match the Iran War dashboards (GitHub dark theme palette: #0d1117, #161b22, #30363d, #c9d1d9, #f0f6fc, accent colors #f85149, #d29922, #3fb950, #58a6ff, #a371f7).

**Day 1 = February 24, 2022** (date of Russia's full-scale invasion). Calculate the current day number from that. Verify by running:
```bash
python3 -c "from datetime import date; print('Day', (date.today() - date(2022,2,24)).days + 1)"
```

---

### DASHBOARD 1: GAME THEORY DASHBOARD (`ukraine_game_theory.html`)

A multi-player strategic analysis of the Russia-Ukraine conflict. This is the flagship dashboard.

**Layout:** 7 tabbed panels — Overview, Intel Feed, Players, Payoff Matrix, Escalation Ladder, Situation Map, Equilibria.

**OVERVIEW TAB:**
- Scrolling ticker bar (14 spans, duplicated for seamless loop) with today's top headlines
- Header: "Operation [codename] — Game Theory Dashboard | DAY [N]" + meta line with date and top events + 3 status badges
- 8 metric tiles showing key indicators (e.g., frontline km, Russian losses/day, aid pipeline $B, energy leverage, grain corridor status, NATO expansion, sanctions pressure, nuclear risk level)
- Conflict Snapshot card: 2 paragraphs of strategic analysis + Game-Theoretic Classification box

**INTEL FEED TAB:**
- 7 intelligence alert cards (critical/warning/info/positive) with timestamps and sourced analysis

**PLAYERS TAB (10 actors):**
Each player card has 4 power bars (Military, Economic, Diplomatic, Domestic) + current update text + strategy tags.

1. 🇺🇦 **Ukraine** — Military capability, Western aid dependency, territorial control, domestic morale
2. 🇷🇺 **Russia** — Military strength (degraded), economic resilience (sanctions), nuclear posture, domestic stability
3. 🇺🇸 **United States** — Aid commitment, election cycle impact, NATO leadership, domestic politics
4. 🇪🇺 **European Union / NATO** — Unity, energy transition, defense spending, enlargement
5. 🇨🇳 **China** — Russia alignment, economic leverage, Taiwan calculus, diplomatic positioning
6. 🇹🇷 **Turkey** — Grain deal broker, NATO member, drone supplier, Bosphorus gatekeeper
7. 🇧🇾 **Belarus** — Russian staging ground, Lukashenko calculus, border pressure
8. 🇵🇱🇷🇴🇧🇬 **Eastern Flank NATO** — Frontline states, refugee burden, military buildup
9. 🌍 **Global South** — Food security, non-alignment, UN voting patterns
10. 🏴 **Wagner / Russian Irregulars** — PMC dynamics, Africa operations, internal Russian politics

**PAYOFF MATRIX TAB:**
Interactive dropdown with 5 strategic dyads, each with a payoff table (Nash equilibria marked blue, Pareto optimal marked green) + analysis box:

1. **Russia vs Ukraine — Territorial Settlement** (rows: Russia Maximize/Freeze/Withdraw; cols: Ukraine Accept/Fight On/Escalate)
2. **Russia vs NATO — Escalation Calculus** (rows: Russia Conventional/Hybrid/Nuclear Signal; cols: NATO Contain/Arm Ukraine/Direct Intervention)
3. **Ukraine vs EU — Integration Timeline** (rows: Ukraine Fast Track/Gradual/Neutral; cols: EU Full Accession/Partnership/Status Quo)
4. **Russia vs China — Alliance Depth** (rows: Russia Full Alliance/Strategic Partner/Independent; cols: China Back Russia/Hedge/Distance)
5. **NATO vs Global South — Sanctions Coalition** (rows: NATO Expand Sanctions/Maintain/Ease; cols: GS Comply/Circumvent/Counter-bloc)

**ESCALATION LADDER TAB (Schelling model, 9 rungs):**
1. Diplomatic Crisis (PASSED)
2. Cyber/Hybrid Warfare (PASSED)
3. Limited Military Operations (PASSED)
4. Full-Scale Conventional War (CURRENT — mark with pulsing indicator)
5. Infrastructure/Energy War
6. WMD Threat Signaling
7. Tactical Nuclear Use
8. Strategic Nuclear Exchange
9. Civilizational Catastrophe

Each rung: clickable accordion with status text. Current rung highlighted with red glow + detailed analysis. Rungs 4-6 contain dynamic content updated daily.

**SITUATION MAP TAB:**
SVG map (viewBox 0 0 1000 700) showing:
- Ukraine territory with frontline markers (Kherson, Zaporizhzhia, Donetsk, Luhansk, Kharkiv axes)
- Russian-occupied territory shaded
- NATO countries highlighted
- Belarus staging areas
- Black Sea / grain corridor
- Crimea bridge status
- Nuclear plant locations (Zaporizhzhia NPP)
- Casualty box, info boxes with key metrics
- Active Fronts analysis card (8 fronts: Kharkiv, Donetsk, Zaporizhzhia, Kherson, Crimea, Black Sea, Cyber/Space, Diplomatic)

**EQUILIBRIA TAB:**
4 possible stable outcomes with probability tiles, trend chart (custom canvas, N data points for Day N), and analysis cards:

1. **Negotiated Settlement** (blue #58a6ff) — Territorial compromise + security guarantees
2. **Frozen Conflict** (yellow #d29922) — Korean-model stalemate, no formal peace
3. **Ukrainian Victory** (green #3fb950) — Full territorial restoration including Crimea
4. **Russian Escalation / Wider War** (red #f85149) — Nuclear use, NATO direct involvement, civilizational risk

Methodology note at bottom with historical inflection points.

**CHART:** Custom canvas-based trend chart (NOT Chart.js). N labels, N data points for Day N. Interactive hover tooltips. Toggle series visibility via legend clicks.

---

### DASHBOARD 2: ECONOMIC IMPACT DASHBOARD (`ukraine_economic_impact.html`)

Tracks global economic consequences of the war and sanctions.

**Layout:** 7 tabs — Overview, Energy, Markets, Trade, Macro, Regional, Risk Index.

**Chart pattern:** N+1 data points (Base + D1 through DN). Chart.js 4.4.1 via CDN. Day loop: `const days = ['Base']; for(let i=1;i<=N;i++) days.push('D'+i);`

**Key metrics to track across tabs:**

- **Energy:** Natural gas (TTF/Henry Hub), oil (Brent/WTI), coal, LNG spot, European gas storage %, pipeline flows (Nord Stream status, TurkStream, Yamal)
- **Markets:** European indices (DAX, FTSE, MOEX), Russian ruble (USDRUB), Ukrainian hryvnia, VIX, European defense stocks (Rheinmetall, BAE, Leonardo), sanctions-exposed banks
- **Trade:** Grain prices (wheat, corn, sunflower oil), fertilizer index, Black Sea shipping rates, Baltic Dry Index, sanctions evasion indicators, parallel import volumes
- **Macro:** European inflation, consumer confidence, industrial production, defense spending % GDP, Russian GDP contraction estimates, Ukrainian GDP impact
- **Regional tiles (7):** 🇺🇦 Ukraine, 🇷🇺 Russia, 🇪🇺 EU/Eurozone, 🇺🇸 United States, 🇨🇳 China, 🌍 Emerging Markets, 🌾 Food-Importing Nations
- **Risk Index (4 sub-indices):** Energy Security (0-100), Sanctions Effectiveness (0-100), Food Crisis (0-100), Nuclear Risk (0-100)

---

### DASHBOARD 3: INFORMATION WARFARE DASHBOARD (`ukraine_info_warfare.html`)

Tracks narrative warfare, propaganda, and media credibility.

**Layout:** 7 tabs — Overview, Russia Narrative, Ukraine Narrative, Global Media, Propaganda Tracker, Credibility Index, Methodology.

**Key metrics:**
- **Credibility Scores (0-100):** Russian State Media, Ukrainian Official, Western Media, Social Media/OSINT
- **Counter-Narrative Score (0-100):** How effectively Ukraine counters Russian propaganda
- **Narrative Dominance:** Which side's framing is winning globally
- **Key Narrative Battles:** Denazification myth, NATO expansion blame, grain weaponization, nuclear threats, war crimes evidence, sanctions impact framing
- **Propaganda Operations:** Daily count of detected state-sponsored operations
- **Disinformation Incidents:** Tracked instances with verification status
- **War Support:** Russian domestic support %, Ukrainian morale %, Western public support %

**Charts:** Weekly granularity. Chart.js. Labels: W1, W2, ... WN.

---

### DASHBOARD 4: HUMANITARIAN IMPACT DASHBOARD (`ukraine_humanitarian.html`)

Tracks human cost of the conflict. **Updated WEEKLY** (every 7 days starting from Day 1).

**Layout:** 7 tabs — Overview, Casualties, Displacement, Infrastructure, Humanitarian Aid, Environmental, Reconstruction.

**Key metrics:**
- **Casualties:** Ukrainian military KIA/WIA, Russian military losses (equipment + personnel via Ukrainian General Staff / OSINT), civilian deaths (UN OHCHR verified), total estimated
- **Displacement:** IDPs within Ukraine, refugees by country (Poland, Germany, Czech Republic, etc.), returns
- **Infrastructure:** Schools/hospitals/energy infrastructure destroyed, % of housing stock damaged, Zaporizhzhia NPP status
- **Humanitarian Aid:** Total pledged vs delivered, UNHCR/WFP operations, winter preparedness, demining progress
- **Environmental:** Kakhovka Dam aftermath, contaminated agricultural land, ecocide indicators
- **Reconstruction:** World Bank damage estimates, donor conference pledges, reconstruction timeline

**Charts:** Weekly granularity. Chart.js.

---

### DASHBOARD 5: LANDING PAGE (`index.html`)

Single-page hub linking all 4 dashboards. Dark theme. Shows:
- Title: "Russia-Ukraine War — Intelligence Dashboards"
- Day badge: DAY [N] · [date]
- Status row: 5 pills with today's top developments
- 4 dashboard cards with icons, descriptions, tag pills, and "Enter dashboard →" links
- Footer with GitHub link

---

## AFTER INITIAL BUILD

Once all 5 files are created and working:

1. Initialize a GitHub repo and push all files
2. Set up the folder structure:
   ```
   game-theory/index.html
   economic-impact/index.html
   info-warfare/index.html
   humanitarian/index.html
   index.html (landing page)
   ```
3. Enable GitHub Pages on the main branch

---

## DAILY UPDATE PROCESS

After the initial build, use this trigger command for daily updates:

**User says:** `update and push`

**Claude does:**

### STEP 0: CONFIRM DATE
```bash
python3 -c "from datetime import date; print('Day', (date.today() - date(2022,2,24)).days + 1, '=', date.today())"
```

### STEP 1: INTELLIGENCE GATHERING
Run 5-6 web searches:
1. "Ukraine war [today's date] frontline military developments"
2. "Russia Ukraine [today's date] diplomatic negotiations peace"
3. "European energy gas prices sanctions Russia [today's date]"
4. "Ukraine war casualties refugees humanitarian [today's date]"
5. "Ukraine Russia propaganda narrative media [today's date]"
6. "wheat grain prices NATO defense spending [today's date]"

### STEP 2: UPDATE ALL DASHBOARDS
Use Python `content.replace(old, new, 1)` scripts for each dashboard. Track OK/MISS for every replacement. NEVER rewrite files from scratch.

**Update order:**
1. Game Theory (daily) — all sections mandatory
2. Economic Impact (daily) — extend chart arrays to N+1 points, update day loop
3. Information Warfare (daily text, weekly charts) — new chart data only on first day of each week
4. Humanitarian (WEEKLY ONLY) — update on Day 1 of each new week (Week N = Days (N-1)*7+1 through N*7)

### STEP 3: PUSH TO GITHUB
```bash
cp ukraine_game_theory.html p-gulf/game-theory/index.html
cp ukraine_economic_impact.html p-gulf/economic-impact/index.html
cp ukraine_info_warfare.html p-gulf/info-warfare/index.html
cp ukraine_humanitarian.html p-gulf/humanitarian/index.html  # only on weekly update days
# Update landing page day number + status pills
git add -A && git commit -m "Day [N] update — [summary]" && git push
```

---

## CRITICAL TECHNICAL RULES

### Content.replace() Method (MANDATORY)
- NEVER rewrite HTML files from scratch — always use `content.replace(old, new, 1)`
- Track OK/MISS for every replacement: `if old in content: OK += 1; else: MISS += 1`
- If >10% MISS: STOP and diagnose (wrong source file version)
- Print summary: "X OK / Y MISS"

### Chart Data Patterns
- **Game Theory:** N data points for Day N. Custom canvas chart. Labels: `['D1','D2',...,'D[N] (Now)']`
- **Economic/Humanitarian/IW:** N+1 data points (Base + D1-DN). Chart.js. `const days = ['Base']; for(let i=1;i<=N;i++) days.push('D'+i);`
- **IW/Humanitarian charts:** Weekly granularity. Labels: `['W1','W2',...,'W[N]']`

### Multi-Day Catch-Up
If updating after skipped days (e.g., weekend):
- Chart arrays need MULTIPLE new data points (one per skipped day)
- Labels need multiple new entries
- Use intermediate values for skipped days
- Narrative should cover ALL skipped days' events

### Stale Content Prevention
After every update, grep for old day numbers:
```bash
grep -c "Day [OLD_N]" dashboard.html  # should be 0 (except methodology historical notes)
```

### No Section Left Behind
The #1 failure mode: updating numbers/charts but leaving text paragraphs stuck on old days. EVERY text section must be rewritten every update. If a section has no new information, still update its Day/date references and any embedded numbers.

---

## PROJECT INSTRUCTIONS (paste into Cowork project settings)

```
Using the dashboards (uploaded) and daily command (uploaded), create and update the dashboards for today.
```

This ensures the "update and push" trigger works correctly in future sessions.
