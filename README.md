# Russia-Ukraine War — Intelligence Dashboards

Open-source intelligence dashboards tracking the Russia-Ukraine war.

**Live site:** https://kristalbol.github.io/ukraine/

## Dashboards

- **[Game Theory](game-theory/)** — Multi-player strategic analysis: 10 actors, 5 payoff matrices with Nash and Pareto-optimal cells, 9-rung Schelling escalation ladder, situation map, four-equilibrium probability tracker.
- **[Economic Impact](economic-impact/)** — Energy markets, sanctions effectiveness, FX, defence spending, commodities, four-component risk index.
- **[Information Warfare](info-warfare/)** — Narrative warfare, propaganda tracker, eight active narrative battles, credibility scoring, regional dominance mapping.
- **[Humanitarian Impact](humanitarian/)** — UN OHCHR casualty data, displacement (5.9M refugees, 3.7M IDPs), infrastructure damage, reconstruction architecture. Updated weekly.

Day 1 = 24 February 2022 (Russia's full-scale invasion). Current day count is calculated dynamically and shown on every dashboard.

## Structure

```
.
├── index.html              # Landing page
├── game-theory/index.html
├── economic-impact/index.html
├── info-warfare/index.html
├── humanitarian/index.html
└── Ukraine_War_Dashboard_Setup_Command.md   # Daily update workflow
```

## Sources

Composite indicators are modelled from public reporting: UN OHCHR, UNHCR, OCHA, World Bank/EU/UN RDNA4, ISW, Ukrainian General Staff, NATO defence expenditure tracker, NewsGuard, EUvsDisinfo, BBC Verify, Bellingcat, and others. Not affiliated with any government. Data quality varies by source and theatre.

## Methodology

Each dashboard documents its own methodology. In general: trends are reconstructed from public reporting; daily/weekly updates pin specific data points to verifiable sources where available, with interpolation between confirmed events. Equilibrium probabilities are Bayesian-updated from a Day-1 prior on inflection events (territorial shifts, negotiating rounds, ladder transitions).
