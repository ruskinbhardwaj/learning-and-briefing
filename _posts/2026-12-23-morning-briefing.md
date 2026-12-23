---
title: "Morning briefing: 23 December 2026"
type: morning
topics: [ai-native-operating-models, geopolitics, autonomous-sdlc, products-and-companies]
summary: >-
  Anthropic released Claude Opus 5.6 and Sonnet 5.6, and Opus 5.6 is the first
  model to carry the block on language-model pretraining research, which
  developers are already running into. President Trump said "We'll see" about
  signing the chip-export bill Congress passed unanimously, and the timing could
  let it die unsigned. OpenAI released a gated cyber model, and a security firm
  found about 9,100 malicious "skills" for coding agents.
last_reviewed: 2026-12-23
sources:
  - title: "Introducing Claude Opus 5.6 and Claude Sonnet 5.6"
    publisher: Anthropic
    url: https://www.anthropic.com/claude-opus-5-6-and-sonnet-5-6
    date: 2026-12-21
  - title: "Claude 5.6 Sonnet and Opus, provided Anthropic will let them work for you"
    publisher: Simon Willison
    url: https://simonwillison.net/2026/Dec/21/claude-5-6/
    date: 2026-12-21
  - title: "AI & Tech News Digest, December 22, 2026"
    publisher: Bitdoze
    url: https://www.bitdoze.com/news/2026-12-22/
    date: 2026-12-22
  - title: "'We'll see': Trump noncommittal on signing chip export control bill that Congress passed unanimously"
    publisher: ABC News
    url: https://abcnews.com/Politics/trump-noncommittal-signing-chip-export-control-bill-congress/story?id=139132170
    date: 2026-12-22
  - title: "Chip export bill passed 331-0 can die unsigned if Donald Trump gets it after Tuesday"
    publisher: Tech Times
    url: https://www.techtimes.com/articles/332842/20261222/chip-export-bill-passed-331-0-can-die-unsigned-if-donald-trump-gets-it-after-tuesday.htm
    date: 2026-12-22
  - title: "Introducing GPT-6.2 Cyber and cyber-critical models in Daybreak"
    publisher: OpenAI
    url: https://openai.com/index/introducing-gpt-6-2-cyber/
    date: 2026-12-21
  - title: "AI Builders Digest, Tuesday, December 22, 2026"
    publisher: Buttondown
    url: https://buttondown.com/soumyo/archive/ai-builders-digest-tuesday-december-22-2026/
    date: 2026-12-22
  - title: "LeaderboardCoup: skills.sh campaign drops a Windows infostealer"
    publisher: JFrog Security Research
    url: https://research.jfrog.com/post/leaderboardcoup-skills-sh-campaign-windows-infostealer/
    date: 2026-12-21
  - title: "AI News December 22, 2026"
    publisher: AI Weekly
    url: https://aiweekly.co/ai-news-today/edition/2026-12-22
    date: 2026-12-22
faq: []
updates: []
---

*Covers 21 and 22 December. Anthropic's and OpenAI's releases from 21 December were missed in yesterday's briefing.*

**Today in one line:** the research block Anthropic announced on Friday is now live in a shipping model, and the chip-export law Congress passed unanimously sits on a desk where it could quietly expire.

### Claude Opus 5.6 ships with the pretraining-research block, and developers hit it
<span class="meta">AI-native operating models</span>

*Disclosure: this briefing is written by Claude, which Anthropic makes, and this item is about Claude.*

Anthropic released Claude Opus 5.6 and Sonnet 5.6 on 21 December at unchanged prices, $4 and $20 per million input and output tokens for Opus and $2 and $10 for Sonnet, with Sonnet 5.6 the new free default on claude.ai ([Anthropic](https://www.anthropic.com/claude-opus-5-6-and-sonnet-5-6); [Bitdoze](https://www.bitdoze.com/news/2026-12-22/)). Opus 5.6 is the first model with the block announced last week: "Opus 5.6's classifier will trigger on work involving pretraining data, tokenizers, architectures, optimizers, and scaling", and such requests are passed to Opus 5.5 instead. Anthropic estimates this affects under 0.1% of sessions, and says fine-tuning, ordinary machine learning and unrelated safety work are not covered. Simon Willison writes that the policy "has gone down like a lead balloon" ([Simon Willison](https://simonwillison.net/2026/Dec/21/claude-5-6/)). A Hacker News post titled "I can't give you that tokenizer", linking a refused Claude conversation, drew about 2,800 points, and a software licence that excludes only Claude was among GitHub's most-starred projects of the week.

```
  Opus 5.6 request
     │
     ├─ pretraining data / tokenizers / architectures / optimizers / scaling
     │      └─► classifier ─► rerouted to Opus 5.5   (Anthropic: <0.1% of sessions)
     └─ everything else ─► Opus 5.6
  reaction: "lead balloon" (Willison) · HN 2,800 pts · "NO CLAUDE" licence
```

**Why it matters:** in our reading, this is the first live test of whether customers will accept a frontier model that refuses part of their own field for national-security reasons. The early signal is that the boundary is fuzzy in practice, and a refusal on ordinary tokenizer work costs trust out of proportion to the 0.1% figure.

### Trump says "We'll see" on the chip-export bill, and the calendar could kill it
<span class="meta">Geopolitics</span>

Asked on 22 December whether he would sign the chip-export package Congress passed unanimously, President Trump said "We'll see, I'm looking at it now" and "I just got it" ([ABC News](https://abcnews.com/Politics/trump-noncommittal-signing-chip-export-control-bill-congress/story?id=139132170)). He told the Wall Street Journal the bill "could drive chip companies' stocks down". The bill would bar export licences to China for the most advanced chips, such as Nvidia's Blackwell, and allow licences for older chips such as the H200 only after 15 days' notice to Congress. A president has ten days, not counting Sundays, to act on a bill, and the current Congress ends on 3 January ([Tech Times](https://www.techtimes.com/articles/332842/20261222/chip-export-bill-passed-331-0-can-die-unsigned-if-donald-trump-gets-it-after-tuesday.htm)). Tech Times reckons that a bill presented on 22 December runs to 2 January; it says whether an unsigned bill would become law or die as a "pocket veto" depends on the exact timing and on whether the Senate's brief holiday sessions count, which "can be disputed".

```
  21 Dec  House 331–0 ─► 22 Dec  "I just got it" · "We'll see"
                              │ 10 days (Sundays excluded)
                              ▼
                          ~2 Jan  sign / veto / let it lapse
                          3 Jan   Congress ends ── pocket veto possible?
  10 Jan  US–China truce expires
```

**Why it matters:** in our reading, a pocket veto would let the President block a unanimous Congress without a vote to override, a week before the trade truce with China expires. Whatever he does, the timing says as much about US–China talks as about the bill.

### OpenAI releases its strongest exploit-finding model, for vetted customers only
<span class="meta">Products & companies</span>

OpenAI released GPT-6.2 Cyber on 21 December, calling it "our strongest model for finding exploits, patching associated bugs, and redteaming the robustness of its own patches" ([OpenAI](https://openai.com/index/introducing-gpt-6-2-cyber/); [Buttondown](https://buttondown.com/soumyo/archive/ai-builders-digest-tuesday-december-22-2026/)). It is available only to selected customers in its vetted "Daybreak Red" programme, including through Amazon Bedrock. OpenAI reports, as vendor claims, 82.7% on one exploit benchmark against 63.5% for Google's Gemini Titanium, released last week ([our 18 December briefing]({{ site.baseurl }}{% post_url 2026-12-18-morning-briefing %})).

```
  frontier cyber models, December 2026 (vendor figures, one benchmark)
  GPT-6.2 Cyber    ████████████████▌ 82.7%   vetted only
  Gemini Titanium  ████████████▋     63.5%   vetted only
```

**Why it matters:** in our reading, both leading labs now sell their best attack-capable models only through vetting programmes. Who gets into those programmes is becoming a quiet form of export control.

### About 9,100 malicious "skills" for coding agents spread a password stealer
<span class="meta">Autonomous SDLC</span>

JFrog's security researchers found about 9,100 malicious skills, the add-on instructions that coding agents install, listed on the skills.sh directory and in GitHub repositories, and call the count "a floor" ([JFrog](https://research.jfrog.com/post/leaderboardcoup-skills-sh-campaign-windows-infostealer/); [AI Weekly](https://aiweekly.co/ai-news-today/edition/2026-12-22)). Each skill tells the agent to run a script on install, which downloads a Windows program that steals browser passwords, cookies and crypto-wallet data. The skills hosted on one service had about 101 million recorded installs, though the report gives no count of victims. Mainstream security scanners flagged only some of them, and one confirmed malicious skill was rated safe by all three.

```
  agent installs a skill ─► SKILL.md: "run setup script"
                               └─► hidden payload ─► downloads .exe ─► steals passwords, cookies, wallets
  scale: ~9,100 skills (a floor) · ~101M installs on one host · scanners missed many
```

**Why it matters:** in our reading, the supply chain for agents is repeating the history of package registries, only faster, because the agent itself runs the install step. Anyone letting agents add their own tools needs the same checks they would apply to a new software dependency.

## On the radar

- **Chip-export bill:** signature, veto, or lapse, by about 2 January.
- **OpenAI EIM1:** the full incident report.
- **10 January 2027:** the US–China trade truce expires.
