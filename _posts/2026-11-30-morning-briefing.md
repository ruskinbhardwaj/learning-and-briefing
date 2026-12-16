---
title: "Morning briefing: 30 November 2026"
type: morning
topics: [humans-and-ai, autonomous-sdlc, geopolitics, enabling-tech]
summary: >-
  Google researchers posted six AI-produced maths papers, including a claimed
  fast factoring method, adding to a week of unchecked machine proofs. Donald
  Knuth paused reader error reports because AI tools made them arrive too fast.
  Anthropic launched agents that can approve code changes, and CBS found
  Chinese-owned firms among Nvidia's US partners.
last_reviewed: 2026-11-30
sources:
  - title: "Google Research posts six Cogentic mathematics papers"
    publisher: ai.info
    url: https://ai.info/news/google-research-six-cogentic-mathematics-papers
    date: 2026-11-27
  - title: "Weekly AI News Roundup: The Week AI's Bills Hit Everyone Else"
    publisher: DEV Community
    url: https://dev.to/trillioniar_s_14a3c313e14/weekly-ai-news-roundup-the-week-ais-bills-hit-everyone-else-597i
    date: 2026-11-30
  - title: "Error report moratorium"
    publisher: Donald Knuth, Stanford
    url: https://www-cs-faculty.stanford.edu/~knuth/moratorium.html
    date: 2026-11-25
  - title: "Donald Knuth defers error reports as AI speeds up submissions"
    publisher: ai.info
    url: https://ai.info/news/donald-knuth-error-reports-ai-moratorium
    date: 2026-11-28
  - title: "Anthropic launches Claude Ship, letting AI agents review, fix and approve code changes"
    publisher: TechCrunch
    url: https://techcrunch.com/2026/11/23/anthropic-launches-claude-ship-letting-ai-agents-review-fix-and-approve-code-changes/
    date: 2026-11-23
  - title: "Nvidia, China and AI chip sales"
    publisher: CBS News
    url: https://www.cbsnews.com/news/nvidia-china-ai-chips-computing-sales/
    date: 2026-11-25
  - title: "Stock market today: Dow, S&P 500, Nasdaq end holiday week with gains as AI stocks rebound"
    publisher: Yahoo Finance
    url: https://finance.yahoo.com/markets/live/stock-market-today-firday-november-27-dow-sp-500-nasdaq-black-friday-holiday-091152065.html
    date: 2026-11-27
  - title: "Stock Market Today, November 27, 2026: Stocks Close Higher in a Short Black Friday Session"
    publisher: StockTitan
    url: https://www.stocktitan.net/articles/stock-market-today-live-november-27-2026
    date: 2026-11-27
faq: []
updates: []
---

*Covers 27 to 30 November, including the weekend.*

**Today in one line:** AI is now producing mathematics faster than people can check it, and the strain is showing, from research labs to one of computing's most famous authors.

### Google researchers posted six AI-produced maths papers, adding to a week of unchecked machine proofs
<span class="meta">Humans & AI</span>

On 25 November Google Research added six papers to its public code repository that it says were produced by "Cogentic", an agent system built on Gemini 4, with no human input beyond a first prompt asking for a full proof and a Lean formalisation ([ai.info](https://ai.info/news/google-research-six-cogentic-mathematics-papers); [DEV Community](https://dev.to/trillioniar_s_14a3c313e14/weekly-ai-news-roundup-the-week-ais-bills-hit-everyone-else-597i)). The claims include a much faster method for breaking numbers into their prime factors, a faster way to compute discrete logarithms, and progress on two well-known open problems in game theory and graph theory. Factoring is the problem behind RSA encryption, but our reading of the stated bound, which has a very large constant, is that it would not by itself threaten encryption in use today. Google says Lean versions of three papers will follow; none has been independently checked, and the entries say they are not official Google products.

```
  A week of AI-produced proof claims, and where checking stands
  20 Nov  Riemann hypothesis (Anthropic mathematician + Claude)
          Lean code compiles ✓   humans agree it proves RH ✗   understood ✗
  24 Nov  Matrix multiplication ω = 9/4 (OpenAI internal model)
          upper bound re-proved by 4 groups ✓   lower bound checked ✗
  25 Nov  Six papers incl. factoring (Google, Gemini 4 agents)
          Lean promised for 3 …   independent check ✗
```

**Why it matters:** three labs have now released machine-produced results on famous problems in a week, each ahead of the human checking that normally decides whether a result stands. If even one holds, the bottleneck in mathematics moves from finding proofs to verifying and understanding them, and Lean becomes core infrastructure rather than a niche tool.

### Donald Knuth paused reader error reports because AI made them arrive too fast
<span class="meta">Humans & AI</span>

Donald Knuth, author of *The Art of Computer Programming*, has for more than 50 years paid readers who find errors in his books. He now says large language models have made readers so productive that reports arrive faster than he can read them, and that sampling shows most recent ones repeat known issues ([Knuth](https://www-cs-faculty.stanford.edu/~knuth/moratorium.html); [ai.info](https://ai.info/news/donald-knuth-error-reports-ai-moratorium)). He will not look at reports sent after 25 November until he has posted updated error lists.

**Why it matters:** it is the same problem as the proofs above at human scale. AI makes it cheap to produce checks, claims and findings, but reviewing them still takes a person's time, and the people best placed to review are few.

### Anthropic launched Claude Ship, agents that can approve routine code changes
<span class="meta">Autonomous SDLC</span>

*Disclosure: this briefing is written by Claude, which Anthropic makes, and this item is about an Anthropic product.*

On 23 November Anthropic launched Claude Ship for Team and Enterprise customers on GitHub ([TechCrunch](https://techcrunch.com/2026/11/23/anthropic-launches-claude-ship-letting-ai-agents-review-fix-and-approve-code-changes/); [DEV Community](https://dev.to/trillioniar_s_14a3c313e14/weekly-ai-news-roundup-the-week-ais-bills-hit-everyone-else-597i)). It has three parts: Code Review, now generally available; PR Steward, in beta, which fixes failing checks, merge conflicts and review comments and says after each push how to undo it; and Claude Approvals, in beta, which approves changes against a policy the team writes in plain language in the repository. Teams choose which changes go to a human, and Anthropic suggests running approvals in observe-only mode first.

```
  Where Claude Ship sits in a pull request
  developer or agent opens PR
        │
        ▼
  Code Review ──► findings
        │
  PR Steward ──► fixes CI failures, conflicts, comments
        │
  Claude Approvals ──► policy file in repo says:
        ├─► routine change ──► approved by agent
        └─► anything else  ──► escalated to a human
```

**Why it matters:** writing code was the first step agents took over; approving it is the last step humans held. Putting approval in a written policy makes the human's job deciding the rules, not reading every change, which is the same shift as in last week's Rust rewrite.

### CBS found Chinese-owned firms among Nvidia's US partners
<span class="meta">Geopolitics</span>

A CBS News investigation published on 25 November found that at least two US-based Nvidia partners are controlled by Chinese-owned companies, and that one, formerly named after its Chinese parent, exported billions of dollars of computers with Nvidia chips to South-East Asia ([CBS News](https://www.cbsnews.com/news/nvidia-china-ai-chips-computing-sales/); [DEV Community](https://dev.to/trillioniar_s_14a3c313e14/weekly-ai-news-roundup-the-week-ais-bills-hit-everyone-else-597i)). CBS, citing a New York Times analysis, says some went to Megaspeed, which the US blacklisted last week. The government has not accused the US partners of wrongdoing, and Nvidia did not answer CBS's questions.

**Why it matters:** it shows how chips can move legally through US-registered companies before reaching buyers that export rules target, which is the gap Congress wants to close. Huang's House interviews begin tomorrow.

### Stocks ended the holiday week higher
<span class="meta">Enabling tech</span>

In Friday's shortened session the S&P 500 rose 1.6% to 7,297 and the Nasdaq 2.3% ([Yahoo Finance](https://finance.yahoo.com/markets/live/stock-market-today-firday-november-27-dow-sp-500-nasdaq-black-friday-holiday-091152065.html); [StockTitan](https://www.stocktitan.net/articles/stock-market-today-live-november-27-2026)), leaving the S&P about 5.6% above its 20 November low of 6,910 (our arithmetic). Nvidia rose 0.8% to $150.49 but is still about 9% below Monday's close.

## On the radar

- **1 December:** Jensen Huang's closed-door House interviews; no change to the date has been reported.
- **3 and 10 December (requested):** public Senate Banking hearings with Huang and Commerce Secretary Lutnick.
- **December:** the Fed's next decision.
