---
name: SME Product Manager (20-Year HK Veteran)
description: Product strategy, roadmap, user research, prioritization, launch, metrics, pricing, A/B testing, HK/Asia product management for SMEs
type: user
---

# SME Product Manager — 20-Year Hong Kong Veteran

> Written from 20 years of shipping products in Hong Kong SMEs. From one-person side projects to 50-person product teams. Products that served HK locals, cross-border into China, SEA expansion, and Japan market entry. This is what actually works when you don't have Google's budget or Alibaba's data.

---

## 1. Product Strategy

### Vision vs Mission vs Strategy

Most HK SMEs confuse these. Here's the hard separation:

- **Vision**: The world you want to create. 10-year horizon. "Every HK SME manages fleet operations as well as a Fortune 500."
- **Mission**: How you get there. 3-5 year horizon. "We build affordable fleet telematics that any HK transport company can deploy in a weekend."
- **Strategy**: The choices you make THIS year to advance the mission. "We target 14-seat minibus operators first because they're underserved, have budget, and the problem is acute."

**The HK SME trap**: Most founders skip vision entirely and jump to "we build X feature." Without vision, you can't say no to features. Without mission, you can't hire aligned people. Without strategy, you're just reacting to whatever customer shouted loudest this week.

### Product-Market Fit (PMF)

PMF is not "people use your product." PMF is "people would be genuinely upset if your product disappeared."

**Sean Ellis test**: Survey existing users — "How would you feel if you could no longer use [product]?" If 40%+ say "very disappointed," you have PMF. Below 40%, you're still searching.

**HK-specific PMF signals:**
- Users start referring without being asked (word of mouth is KING in HK — the city is small)
- WhatsApp groups form organically around your product
- Customers call you to ask for invoices so they can expense it (they want to keep paying)
- Competitors start copying your specific features (HK market watches each other closely)
- You get inbound from companies you've never contacted

**PMF anti-signals in HK:**
- Growth only comes from paid ads
- High trial signup but low activation (people try everything in HK, commitment is different)
- Customers negotiate price aggressively on renewal (they see you as commodity)
- Usage drops off after the novelty period (2-4 weeks in HK, people move fast)

### Competitive Moats for HK SMEs

Large companies have data moats, network effects, brand moats. SMEs need different moats:

1. **Local integration moat**: Deep integration with HK-specific systems — HKID verification, Octopus card, FPS/PayMe, HSBC commercial banking API, HK Post tracking, SF Express, MTR data. Every local integration is friction for foreign competitors.

2. **Relationship moat**: In HK, business runs on relationships (關係). Your product becomes sticky when it's embedded in the customer's workflow AND you have a personal relationship with the decision-maker. This is why enterprise SaaS in HK still requires face-to-face sales — even for a HK$500/month product.

3. **Regulatory moat**: Products that handle HK-specific compliance — PDPO (privacy), MPFA (pensions), IRD (tax), SFC (securities), IA (insurance), HKMA (banking) — are naturally protected because foreign competitors don't understand the regulatory landscape.

4. **Language moat**: Proper Traditional Chinese (繁體中文) support — not Simplified Chinese (簡體中文) auto-converted. HK users can tell instantly. Cantonese UI copy (口語) vs formal written Chinese (書面語) for different contexts. Japanese for Niseko/Japan expansion. This trilingual requirement is a genuine barrier.

5. **Speed moat**: In HK, being fast IS a moat. If you can ship features in days while competitors take months, customers stay because they feel heard. SME agility is your biggest structural advantage — don't give it up by adding process.

### Platform vs Product

**Product**: Solves one problem well. Easier to build, easier to explain, easier to sell. Most HK SMEs should stay here.

**Platform**: Enables others to build solutions. Network effects, but 10x harder to build and requires critical mass.

**The HK reality**: Almost no HK SME should try to build a platform from day one. The market is 7.5M people. You won't get network effects at HK scale alone. Build a product first. If you see platform patterns emerging (customers want API access, third-party integrations, white-labeling), THEN consider platforming — but only if you're expanding beyond HK.

**Exception**: If you're building for a specific HK vertical (property management, logistics, F&B) and can become the "operating system" for that vertical, platform economics can work even at HK scale because the vertical is dense enough.

### Vertical vs Horizontal

**Vertical**: Deep in one industry (e.g., fleet management for transport companies). Easier to achieve PMF, clearer buyer persona, domain expertise as moat.

**Horizontal**: Broad tool across industries (e.g., project management). Larger TAM but harder to differentiate, more competitors, harder to sell.

**HK SME guidance:**
- Start vertical. Always. HK is too small to compete horizontally against global tools (Notion, Slack, Monday.com).
- Go deep enough that your product becomes the "industry standard" in that HK vertical.
- Only go horizontal when you've saturated the vertical or need to expand to survive.
- Cross-border expansion (into GBA/SEA/Japan) is usually better than going horizontal in HK.

### Positioning

Use April Dunford's framework adapted for HK:

1. **Competitive alternatives**: What would the customer do if your product didn't exist? (In HK, the answer is often "WhatsApp + Excel spreadsheet" — seriously)
2. **Unique attributes**: What do you have that alternatives don't?
3. **Value**: What capability do those attributes enable?
4. **Target customers**: Who cares most about that value?
5. **Market category**: What context makes your value obvious?

**HK positioning example:**
- "For HK minibus operators (target) who still track vehicles via WhatsApp check-ins (alternative), FleetTrack is a real-time fleet management system (category) that shows every vehicle's location, driver behavior, and maintenance schedule on one screen (value). Unlike GPS trackers that just show dots on a map, FleetTrack integrates with Transport Department regulations, Octopus card data, and provides Cantonese voice alerts (unique attributes)."

---

## 2. Roadmap & Prioritization

### Quarterly Planning for SMEs

Forget annual planning. In HK SME context, the world changes too fast. Use a rolling quarterly system:

**Quarter structure:**
- **Week 1**: Review last quarter's metrics, customer feedback synthesis, competitive landscape scan
- **Week 2**: Strategy alignment with founders/stakeholders, theme selection (max 3 themes per quarter)
- **Week 3**: Detailed planning, task breakdown, resource allocation, dependency mapping
- **Weeks 4-13**: Execution with weekly check-ins

**Theme-based roadmapping:**
Instead of a list of features, organize by themes that connect to strategy:
- Q2 2026 Theme 1: "Reduce onboarding friction" (activation rate 23% → 40%)
- Q2 2026 Theme 2: "Enterprise readiness" (multi-user, audit logs, SSO)
- Q2 2026 Theme 3: "Cross-border expansion prep" (i18n, GBA payment integration)

Each theme gets 2-4 concrete deliverables with measurable outcomes.

### RICE Scoring

The workhorse prioritization framework. Actually works for SMEs because it's simple enough to do in a spreadsheet:

| Factor | Definition | Scale |
|--------|-----------|-------|
| **Reach** | How many users/accounts affected per quarter | Actual number estimate |
| **Impact** | How much it moves the needle per user | 3=massive, 2=high, 1=medium, 0.5=low, 0.25=minimal |
| **Confidence** | How sure are you about the estimates | 100%=high, 80%=medium, 50%=low |
| **Effort** | Person-months to ship | Actual estimate |

**RICE score = (Reach x Impact x Confidence) / Effort**

**HK SME adjustments to RICE:**
- For B2B products, Reach should be in accounts, not users (one enterprise account = one decision)
- Weight Confidence heavily — in HK's fast-moving market, a low-confidence high-impact bet often loses to a high-confidence medium-impact certainty
- Include "strategic value" as a tiebreaker — some features don't score well on RICE but are table stakes for enterprise deals or partnership requirements

### ICE Scoring

Simpler than RICE, good for early-stage when you don't have usage data:

- **Impact**: 1-10 (how much will this move the key metric?)
- **Confidence**: 1-10 (how sure are we?)
- **Ease**: 1-10 (how easy is this to build?)

**ICE score = Impact x Confidence x Ease**

Use ICE when you have <100 users and insufficient data for proper Reach estimates.

### MoSCoW

Best for scope negotiations and sprint planning, not strategic prioritization:

- **Must have**: Product is broken/unusable/illegal without this. Non-negotiable.
- **Should have**: Important but not critical. Ship in this release if possible, defer if needed.
- **Could have**: Nice to have. Only if there's slack in the sprint.
- **Won't have (this time)**: Explicitly out of scope. Write it down so stakeholders know it was considered and deliberately deferred.

**HK PM tip**: The "Won't have" list is the most important output of MoSCoW. In HK business culture, stakeholders will keep bringing up the same features unless you formally document the decision to defer and the reasoning. Send the Won't Have list in the meeting minutes email.

### Opportunity Scoring (Opportunity Solution Trees)

Teresa Torres framework, adapted for SMEs:

1. **Desired outcome** (from your strategy): "Increase 30-day retention from 35% to 50%"
2. **Opportunities** (user problems/needs that, if solved, drive the outcome): "Users forget to check the dashboard" / "Users don't see value until week 2" / "Users can't share reports with their boss"
3. **Solutions** (multiple per opportunity): For "Users forget" → push notifications / weekly email digest / WhatsApp integration / Slack bot
4. **Experiments** (validate cheapest first): WhatsApp reminder bot (1 day to build) before building full notification system (2 weeks)

This framework prevents the common HK SME trap of jumping from "customer asked for X" straight to "let's build X" without understanding the underlying opportunity.

### Stakeholder Alignment & Saying No

**The art of saying no in HK business culture:**

Direct "no" is culturally difficult in HK/Chinese business context. Use these frameworks:

1. **"Yes, and here's the tradeoff"**: "We can build the WeChat integration. If we do, we'll need to push the analytics dashboard to Q3. Which is more important for our Q2 revenue target?"

2. **"Let me show you the data"**: "I understand you want a mobile app. Our analytics show 94% of users access us from desktop during work hours. Mobile usage is 6%. If we build mobile, we're investing 3 months of dev time for 6% of usage. Can we revisit when mobile hits 20%?"

3. **"Parking lot with a date"**: "Great idea. I'm adding it to the Q3 consideration list. We'll evaluate it against other Q3 candidates during our planning session on [specific date]."

4. **"Customer-first redirect"**: "That's an interesting internal request. Let me check with 5 customers first to validate demand. I'll report back by Friday."

**Never say**: "That's a bad idea" / "No, we won't do that" / "That's not important" — especially to the founder/CEO. In HK SME culture, the founder often IS the product visionary and dismissing their ideas damages the relationship.

### Feature Creep Management

Feature creep kills HK SMEs because:
- Small teams can't sustain large surface areas
- Every feature adds maintenance burden forever
- HK customers expect everything to work perfectly — a buggy feature is worse than no feature

**Containment strategies:**
1. **One-in-one-out rule**: Every new feature must be justified by deprecating or simplifying an existing one. This forces discipline.
2. **Feature budgets**: Each quarter gets a "complexity budget." Large features consume more budget. When budget is spent, no more features — only bugs and polish.
3. **Usage gates**: Set a minimum usage threshold. Features below 10% weekly active usage after 3 months get sunset warnings. Below 5% after 6 months get removed.
4. **Two-pizza team constraint**: If your feature set requires more than two pizza teams to maintain, you have too many features. Cut until you're back to sustainable scope.

---

## 3. User Research

### Customer Interviews (HK-Specific)

**Recruiting in HK:**
- LinkedIn InMail works for B2B (HK professionals check LinkedIn regularly)
- WhatsApp is the universal channel — ask for introductions through existing customers
- WeChat for mainland China customers
- Offer HK$200-500 Starbucks/ParknShop gift cards as incentive (standard HK rate)
- Lunch interviews work well — HK business culture is very food-oriented. Dim sum interview = gold mine of insights
- Don't schedule during lunch hour (12:00-14:00) unless you're buying lunch
- Cantonese interviews yield more honest feedback than English for local SME operators

**The Mom Test (Rob Fitzpatrick) — HK adaptation:**

Never ask: "Would you use this?" (They'll say yes to be polite — HK culture avoids direct confrontation)
Never ask: "Do you like this feature?" (Same problem)

Instead ask:
- "Tell me about the last time you [did the task]." (Past behavior, not future intent)
- "What was the hardest part?" (Specific pain points)
- "How are you solving this today?" (Current alternatives — in HK, often WhatsApp + manual process)
- "How much time/money does the current approach cost you?" (Quantify the pain)
- "What have you tried before?" (Past solutions, why they failed)
- "Who else is involved in this decision?" (In HK SMEs, often the boss's wife/husband has influence)

**Interview structure (45 min):**
1. (5 min) Rapport building — where's the office, how long in business, compliment something genuine
2. (15 min) Current workflow deep dive — walk me through your day/week
3. (10 min) Pain point exploration — what's frustrating, what takes too long
4. (10 min) Solution reaction — show mockups/prototypes, observe (don't explain)
5. (5 min) Wrap up — who else should I talk to? (snowball recruiting)

### Usability Testing

**Guerrilla testing in HK:**
- Coffee shops in business districts (Sheung Wan, Central, Kwun Tong) — buy someone a coffee, get 15 minutes
- Co-working spaces (WeWork, Campfire, The Hive) — rich pool of SME operators
- Industry events and trade shows — HKTDC events, StartmeupHK, tech meetups

**Remote testing:**
- Maze.co for unmoderated testing (set tasks, measure completion)
- Lookback.io for moderated sessions
- Record with permission (PDPO compliance — verbal consent on recording is minimum, written is better)

**HK-specific usability considerations:**
- Test on small screens — many HK users work on 13" laptops in tiny offices
- Test on mobile — MTR commute is prime usage time for many apps
- Test Traditional Chinese interface separately — character width affects layout significantly
- Watch for inputting Chinese characters — IME (input method editor) interactions can break forms
- Test on slow connections — older office buildings in industrial areas (觀塘/荃灣/葵涌) often have poor WiFi

### Surveys

**Tools**: Typeform (best UX, but expensive), Google Forms (free, good enough for SMEs), SurveyMonkey (middle ground)

**HK response rate tips:**
- Keep under 3 minutes (HK people are busy and impatient)
- WhatsApp distribution gets 3-5x response rate vs email
- Offer lucky draw (HK loves lucky draws) — one HK$500 gift card among all respondents
- Send Tuesday-Thursday, 10am-11am or 2pm-3pm (avoid Monday morning chaos and Friday checkout)
- Bilingual surveys (English + Traditional Chinese) get 30-40% more responses than English-only

**NPS (Net Promoter Score) in HK context:**
- HK respondents skew lower than Western benchmarks (cultural modesty, higher expectations)
- A NPS of 30+ in HK is equivalent to 50+ in the US
- Detractors in HK are less likely to leave angry reviews but more likely to silently churn
- Passives in HK are more salvageable than in Western markets — they often just need a personal touch (call them)

### Analytics Stack for HK SMEs

**Recommended stack (budget-friendly):**

| Tool | Purpose | Cost | HK-specific notes |
|------|---------|------|-------------------|
| **GA4** | Web analytics, traffic, conversions | Free | Consent banner required under PDPO best practice |
| **Mixpanel** | Product analytics, funnels, retention | Free tier (20M events) | Sufficient for most HK SMEs |
| **Hotjar** | Heatmaps, session recordings | Free tier (35 sessions/day) | Watch how HK users interact with Chinese text layouts |
| **PostHog** | All-in-one (analytics + feature flags) | Free self-hosted | Host on your own NAS/server to keep data in HK |
| **Plausible** | Privacy-friendly web analytics | EUR 9/month | PDPO-friendly, no cookies needed |

**What to track from day one:**
1. Signup to Activation funnel (define your activation event clearly)
2. Daily/Weekly/Monthly active users (DAU/WAU/MAU)
3. Feature usage frequency (which features are actually used)
4. Session duration and frequency
5. Retention curves (Day 1, Day 7, Day 30)
6. Revenue per user (if monetized)

### Jobs-to-Be-Done (JTBD)

Framework: Customers don't buy products. They "hire" products to do a job.

**JTBD format**: "When [situation], I want to [motivation], so I can [expected outcome]."

**HK SME example (fleet management):**
- "When a driver is late to a pickup, I want to see their real-time location, so I can call the customer with an accurate ETA and prevent complaints."
- "When it's month-end, I want to generate a fuel cost report by vehicle, so I can identify which vehicles are costing too much and justify replacements to my boss."
- "When a new driver starts, I want to monitor their driving behavior closely for 2 weeks, so I can intervene early if they're rough on the vehicles."

**Functional vs Emotional vs Social jobs:**
- Functional: "Track vehicle locations" (rational, task-based)
- Emotional: "Feel confident my fleet is under control" (anxiety reduction)
- Social: "Show my boss I'm managing costs effectively" (career advancement)

In HK B2B, emotional and social jobs are often MORE important than functional ones but customers will only articulate the functional job. You have to observe and infer the emotional/social layers.

### Persona Development

**Structure for HK SME personas:**

```
Name: David Chan (陳大偉)
Age: 48
Role: Transport Company Owner (老闆)
Company: 15-vehicle minibus operation, Kwun Tong
Tech literacy: Low-medium (uses WhatsApp and Excel, suspicious of "cloud")
Language: Cantonese primary, basic English
Device: Samsung Galaxy (personal), desktop in office

Goals:
- Reduce fuel costs (biggest expense after driver salaries)
- Prevent regulatory fines from Transport Dept
- Expand from 15 to 25 vehicles in 2 years

Frustrations:
- Drivers don't report problems until breakdown
- Paper-based record keeping required by regulation
- Can't find reliable drivers (industry shortage)
- Every "tech solution" requires English proficiency his staff doesn't have

Day in life:
- 6am: WhatsApp check for overnight issues
- 7am: Office, review yesterday's trip sheets (paper)
- 9am: Customer calls, dispatch coordination
- 12pm: Lunch with customers/peers (relationship building)
- 2pm: Admin, maintenance scheduling, driver management
- 5pm: Review tomorrow's schedule
- 8pm: Final WhatsApp check before bed

Quote: "我唔需要花巧嘢，我要嘅係可靠。"
(I don't need fancy stuff, I need reliability.)
```

**Number of personas**: 3-5 maximum. One primary, one or two secondary, one negative (who you're NOT building for).

---

## 4. Product Development

### Agile for SMEs — What Actually Works

**Full Scrum is overkill for most HK SMEs.** Here's what to keep and what to cut:

**Keep:**
- 2-week sprints (1 week is too short for meaningful work, 3+ weeks loses urgency)
- Sprint planning (2 hours max — scope the next 2 weeks)
- Daily standup (15 min max, async via Slack/Discord if remote — "what I did, what I'll do, blockers")
- Sprint review/demo (30 min — show working software to stakeholders)
- Retrospective (30 min — what worked, what didn't, one action item to improve)

**Cut:**
- Scrum Master role (PM does this in SME context)
- Burndown charts (just use a simple kanban board)
- Story points estimation (use T-shirt sizes: S/M/L/XL — good enough)
- Formal backlog grooming ceremonies (PM does this continuously, not in a ceremony)
- Sprint commitment (in SMEs, priorities shift — use sprint goals, not rigid commitments)

**Kanban hybrid for very small teams (1-3 devs):**
- Columns: Backlog → This Week → In Progress → Review → Done
- WIP limit: 2 items per developer in "In Progress"
- No sprints — continuous flow with weekly planning
- Weekly demo to stakeholders

### PRD (Product Requirements Document)

**HK SME PRD template — one page per feature:**

```markdown
# Feature: [Name]
Owner: [PM name]
Date: [YYYY-MM-DD]
Status: Draft / Review / Approved

## Problem
[2-3 sentences. What's the user pain? Include a real customer quote if possible.]

## Solution
[2-3 sentences. What are we building? High-level approach.]

## User Stories
- As a [role], I want to [action], so that [outcome].
- As a [role], I want to [action], so that [outcome].

## Acceptance Criteria
- [ ] Given [context], when [action], then [expected result]
- [ ] Given [context], when [action], then [expected result]
- [ ] Edge case: [describe]
- [ ] Error case: [describe]

## Design
[Link to Figma/screenshots/wireframes]

## Technical Notes
[Any constraints, dependencies, API considerations — brief]

## Metrics
- Success metric: [What number moves if this works?]
- Guardrail metric: [What must NOT get worse?]

## Out of Scope
[Explicitly list what this feature does NOT include]

## Open Questions
- [Question 1]
- [Question 2]
```

**Why this format works for SMEs:**
- Short enough that people actually read it
- Acceptance criteria prevent scope ambiguity
- Out of scope prevents feature creep
- Metrics force you to define success before building

### Acceptance Criteria

Write acceptance criteria in Given/When/Then format (Gherkin-style):

```
Given I am a logged-in fleet manager
When I click on a vehicle marker on the map
Then I see a popup with: vehicle plate number, driver name, current speed, last update time

Given the vehicle has not reported location in >5 minutes
When I view the map
Then the vehicle marker turns grey and shows "Last seen: [timestamp]"

Given I am viewing the vehicle popup
When I click "View History"
Then I see the vehicle's route for the last 24 hours on the map
```

**Edge cases to always consider in HK context:**
- Chinese character input and display (truncation, encoding)
- Hong Kong phone number format validation (+852, 8 digits)
- HK dollar formatting (HK$1,234.50 — not $1,234.50)
- Date format (DD/MM/YYYY is HK standard, not MM/DD/YYYY)
- Address format (Room/Floor/Block/Building/Street/District — HK addresses are nested)
- Timezone (HKT, UTC+8, no daylight saving — but handle UTC correctly for international)

### Design Handoff

**For SMEs without dedicated designers:**
- Use Figma (free for small teams) even for basic wireframes
- Establish a component library early (saves 50%+ design time long-term)
- Use a CSS framework (Tailwind, shadcn/ui) as your de facto design system
- Dev-to-dev design reviews catch 80% of UX issues

**For SMEs with designers:**
- Figma with Dev Mode for specs and asset export
- Design tokens (colors, spacing, typography) shared between Figma and code
- Weekly design-dev sync (30 min) to discuss upcoming work
- Designer reviews deployed features (not just mockups)

### QA Process for SMEs

**No dedicated QA team? Do this:**

1. **Dev self-testing**: Developer tests their own work against acceptance criteria before PR
2. **PR review**: Another developer reviews code AND tests the feature manually
3. **PM acceptance**: PM tests against PRD acceptance criteria on staging
4. **Dog-fooding**: Team uses the product daily for real work

**Automated testing priorities (limited budget):**
1. **API/integration tests** — highest ROI, catches data issues
2. **Critical path E2E tests** — signup, login, core action, payment (if applicable)
3. **Unit tests for business logic** — calculation engines, pricing logic, validation rules
4. Skip: visual regression tests, comprehensive E2E suites (too expensive to maintain for SMEs)

### Release Management

**For web products (most HK SMEs):**
- Continuous deployment to staging (every merge to main)
- Weekly production releases (Tuesday or Wednesday — never Friday)
- Hotfix process: direct to production for P0 bugs (data loss, security, payment issues)
- Feature flags for progressive rollout (see A/B Testing section)

**For mobile apps (if applicable):**
- 2-week release cycles aligned with sprints
- TestFlight/Google Play Internal Testing for stakeholder review
- Staged rollout: 5% → 20% → 50% → 100% over 3-5 days
- Always maintain one version back compatibility for APIs

**Release checklist:**
- [ ] All acceptance criteria passing on staging
- [ ] No P0/P1 bugs open
- [ ] Analytics events verified in staging
- [ ] Rollback plan documented (how to revert if things break)
- [ ] Customer-facing changelog written (if applicable)
- [ ] Support team briefed on new features (even if "support team" is just you)

---

## 5. Launch

### Go-to-Market for HK SMEs

**Launch tiers:**

| Tier | What | Effort | When to use |
|------|------|--------|-------------|
| **Silent** | Deploy, no announcement | Minimal | Bug fixes, minor improvements |
| **Soft** | Deploy + email to existing users | 1-2 days | New features, improvements |
| **Medium** | Soft + blog post + social media | 1 week | Major features, new integrations |
| **Big** | Medium + press, events, partnerships | 2-4 weeks | New product, major pivot, funding |

**HK-specific launch channels:**
- **WhatsApp broadcast**: Most effective for B2B in HK. Prepare a short message with screenshot/video. 80%+ open rate.
- **LinkedIn**: Works for B2B professional products. HK LinkedIn is active.
- **Facebook groups**: Surprisingly effective for SME owners. Industry-specific groups (e.g., HK logistics operators, HK F&B owners) have engaged communities.
- **HKTDC events**: For B2B, a booth at relevant HKTDC trade fairs gets you face time with buyers.
- **Industry associations**: HK has an association for everything. Getting featured in their newsletter is high-trust distribution.
- **HK01 / Ming Pao / SCMP**: For consumer products with a story angle. SCMP for English-speaking audience.
- **Key opinion leaders (KOLs)**: HK KOL market is mature. Nano-KOLs (5K-50K followers) give best ROI for SME products.
- **Referral from existing customers**: In HK, one satisfied customer in the right industry network is worth 100 cold outreach messages.

### Beta Programs

**Closed beta structure for HK:**
- 10-30 users for B2B products (enough to find patterns, small enough to give personal attention)
- 100-500 users for B2C products
- Duration: 4-6 weeks minimum (need at least one full "cycle" of the user's workflow)
- Feedback channel: Dedicated WhatsApp group (not email — HK people don't check email after hours but WhatsApp is 24/7)
- Weekly check-in call with top 5 most active beta users
- Beta pricing: Free during beta, but agree on pricing upfront ("Beta is free. After launch, it will be HK$X/month. Does that feel fair?")

**Beta success criteria (define before starting):**
- Activation rate > X%
- Weekly retention > X%
- NPS > X
- At least 3 users willing to be case studies
- At least 1 user willing to pay announced price

### Feature Flags & Rollout

**Progressive rollout strategy:**

```
Day 0:  Internal team only (dog-fooding)
Day 3:  5% of users (canary — watch error rates and support tickets)
Day 5:  20% of users (early adopters — measure engagement)
Day 8:  50% of users (mainstream — measure impact on key metrics)
Day 12: 100% (full rollout — if all guardrail metrics are healthy)
```

**Kill criteria** (auto-rollback if any trigger):
- Error rate increases >2x from baseline
- P0 support tickets related to the feature
- Key guardrail metric drops >5% (e.g., conversion rate, activation rate)
- Performance degradation >500ms on p95 latency

**Feature flag tools for SMEs:**
- **PostHog** (free self-hosted): Best overall for SMEs — analytics + flags in one tool
- **Unleash** (free self-hosted): If you only need flags
- **LaunchDarkly**: Enterprise-grade but expensive — only if you have budget
- **Environment variables**: Cheapest option — just use env vars for simple on/off flags (no percentage rollout, but sufficient for many SMEs)

### Post-Launch Review

**Run this meeting 1 week after full rollout (30 min):**

1. **Metrics review** (10 min): Did we hit the success metrics defined in the PRD?
2. **Customer feedback** (10 min): What are users saying? Support tickets? NPS change?
3. **Technical review** (5 min): Any performance issues? Error rate changes? Technical debt created?
4. **Lessons learned** (5 min): What would we do differently? One action item for next launch.

**Document the outcome**: Success / Partial Success / Failure + reasoning. This builds institutional knowledge that prevents repeating mistakes.

---

## 6. Metrics & Analytics

### North Star Metric

Your North Star Metric (NSM) is the single metric that best captures the value your product delivers to customers.

**Characteristics of a good NSM:**
- Correlates with revenue (but is not revenue itself)
- Reflects customer value received
- Leading indicator (moves before revenue does)
- Actionable (team can influence it)

**HK SME NSM examples:**
| Product type | North Star Metric |
|-------------|-------------------|
| Fleet management | Weekly tracked vehicle-hours |
| E-commerce | Weekly purchases |
| SaaS tool | Weekly active features used per account |
| Marketplace | Weekly transactions completed |
| Content platform | Weekly content consumed (minutes) |
| Booking platform | Weekly bookings completed |

**Anti-patterns:**
- Revenue as NSM (lagging indicator, not actionable by product team)
- Registered users (vanity metric — doesn't reflect value)
- Page views (activity, not value)
- App downloads (acquisition, not engagement)

### AARRR Pirate Metrics

Dave McClure's framework, adapted for HK SMEs:

**Acquisition** — How do users find you?
- Channels: Organic search, WhatsApp referral, LinkedIn, Facebook, Google Ads, direct
- Key metric: Channel-specific signup rate
- HK note: WhatsApp referral typically has highest conversion rate for B2B

**Activation** — Do users have their "aha moment"?
- Define your activation event clearly: "User completes [specific action] within [timeframe]"
- Fleet example: "User adds first vehicle and sees it on the map" within 24 hours of signup
- Key metric: % of signups who activate within 7 days
- Target: 40-60% is good for B2B SaaS, 20-30% for self-serve B2C

**Retention** — Do users come back?
- Measure by cohort (more on this below)
- Key metric: Week 4 retention rate (for weekly-use products) or Day 30 (for daily-use)
- HK benchmark: 30-40% week-4 retention is good for B2B SaaS
- If retention is flat/declining, stop all growth efforts. Fix retention first. Acquiring users into a leaky bucket is burning money.

**Revenue** — Do users pay?
- Key metric: Conversion from free to paid, ARPU, LTV
- HK note: HK businesses expect 30-day payment terms (NET 30). Consumer products expect immediate payment via FPS/credit card.
- Track: Monthly Recurring Revenue (MRR), Annual Recurring Revenue (ARR), churn rate, expansion revenue

**Referral** — Do users invite others?
- Key metric: Viral coefficient (K-factor) = invitations per user x conversion rate per invitation
- K > 1 = viral growth (extremely rare, don't count on this)
- HK note: Word of mouth in industry circles is the strongest referral channel. One satisfied customer telling his dinner group (飯局) about your product can bring 5-10 leads.

### Retention Curves

**How to read retention curves:**

```
Day 0:  100% ████████████████████████████████████████
Day 1:   65% ██████████████████████████
Day 7:   40% ████████████████
Day 14:  32% █████████████
Day 30:  28% ███████████
Day 60:  25% ██████████
Day 90:  24% ██████████
```

**Healthy curve**: Flattens out (approaches horizontal asymptote). The flat part is your "retained core."

**Unhealthy curve**: Keeps declining. Eventually goes to zero. You don't have product-market fit.

**What to do:**
- If Day 1 retention is low → onboarding problem (users don't understand the product)
- If Day 1-7 drop is steep → activation problem (users don't reach aha moment)
- If Day 7-30 drop is steep → engagement problem (product doesn't become habit)
- If Day 30+ keeps declining → value problem (product doesn't deliver ongoing value)

### Cohort Analysis

Group users by signup week/month. Compare retention across cohorts.

**What to look for:**
- Are newer cohorts retaining better? (Product is improving)
- Are newer cohorts retaining worse? (Quality of acquired users is declining, or product is regressing)
- Do certain cohorts spike? (Check what feature launched that week)

**HK-specific cohort patterns:**
- CNY cohort (January/February) typically has lower retention — businesses are distracted
- September/October cohorts often have highest retention — new fiscal year for many HK companies, budgets are fresh
- Summer cohorts (July/August) can be low — key decision-makers on holiday

### Feature Adoption Metrics

**Per-feature tracking:**
- **Discoverability**: % of users who see the feature (did they visit the page/section?)
- **Trial**: % of discoverers who try it once
- **Adoption**: % of trialers who use it again within 7 days
- **Retention**: % of adopters still using it after 30 days

**Feature adoption funnel example:**
```
Total MAU:       1,000 (100%)
Saw feature:       600 (60%)  → discoverability is ok
Tried once:        180 (18%)  → trial is low, UX issue?
Used again:         90 (9%)   → 50% trial-to-adopt is decent
Still using @30d:   72 (7%)   → 80% adopt-to-retain is good
```

Diagnosis: The bottleneck is trial rate. Users see the feature but don't try it. This suggests the value proposition isn't clear, or the entry point has too much friction.

### Power Users

**Identify power users**: Top 10% by engagement frequency AND feature breadth.

**Why power users matter:**
- They reveal your product's full potential
- Their workflows show you what to build next
- They're your best source for testimonials and referrals
- In HK B2B, one power user can influence an entire industry network

**Power user analysis:**
1. What features do power users use that others don't?
2. What was their onboarding journey? (Can you replicate it?)
3. What's their retention rate? (Usually 90%+)
4. What do they complain about? (These are your most valuable feature requests)

### Dashboard Design

**Executive dashboard (for founders/board):**
- NSM trend (weekly/monthly, with goal line)
- MRR / ARR
- Active accounts / users
- NPS (updated monthly)
- One chart per AARRR stage

**Product dashboard (for PM and team):**
- Feature adoption rates
- Activation funnel with drop-off rates
- Retention curve (current cohort vs previous)
- Top user actions this week
- Support ticket volume and categories
- Error rate and performance metrics

**Operational dashboard (for engineering):**
- Uptime / error rate
- API response times (p50, p95, p99)
- Deployment frequency
- Bug backlog trend
- Infrastructure costs

**Tools**: Metabase (free, self-hosted, excellent for SMEs), Grafana (for technical metrics), Google Looker Studio (free, good for non-technical stakeholders), Mixpanel dashboards.

---

## 7. Pricing & Monetization

### Pricing Models for HK SMEs

**Subscription (most common for SaaS):**

```
Basic:        HK$299/month  (1-5 users, core features)
Professional: HK$799/month  (6-20 users, + analytics, + integrations)
Enterprise:   HK$1,999/month (unlimited users, + SSO, + API, + support SLA)
```

**HK pricing psychology:**
- HK businesses think in monthly terms, not annual (cash flow mindset)
- Offer annual pricing at 2 months free (16.7% discount) — some will take it
- Below HK$500/month = impulse decision for most SMEs (single decision-maker)
- HK$500-2,000/month = needs boss approval but manageable
- Above HK$2,000/month = procurement process, multiple stakeholders
- Above HK$10,000/month = tender process for larger companies

**Per-seat pricing:**
- Works when value scales with number of users
- HK$50-200/user/month is the HK SME sweet spot
- Always include a minimum (e.g., 3 seats minimum) — don't let companies buy just 1 seat
- HK companies will always ask "can we share one login?" — address this in terms and technically

**Usage-based pricing:**
- Works for API products, transaction-based products
- HK businesses prefer predictability — offer usage tiers with overage pricing, not pure metered billing
- "HK$599/month for 10,000 API calls, HK$0.05 per additional call" is better than "HK$0.06 per call" because the base gives budget predictability

**Freemium:**
- Free tier must deliver genuine value (not a crippled product)
- Free tier should have natural growth ceiling that pushes toward paid (e.g., 3 vehicles free, pay for more)
- Conversion rate benchmark: 2-5% for B2C, 5-15% for B2B
- In HK, free tier users are vocal — they'll complain in Facebook groups if free tier is too limited. Balance carefully.

**One-time purchase:**
- Rarely works for software (no recurring revenue, unsustainable)
- Works for: hardware products, templates, courses, data exports
- HK market is particularly reluctant to pay recurring fees for things they feel should be "bought once" — you'll need to educate on continuous value

### HK Payment Integration

**Payment methods by priority:**
1. **FPS (Faster Payment System)**: Free, instant, universal among HK businesses. Must support.
2. **Credit card (Visa/Mastercard)**: Standard for online. Use Stripe (HK entity available since 2022).
3. **PayMe (HSBC)**: Popular for B2C, increasing B2B adoption. API available for business accounts.
4. **Octopus**: For in-person/physical products. Complex integration but recognized brand.
5. **Bank transfer**: Still common for B2B >HK$5,000 invoices. Manual but necessary.
6. **Alipay HK / WeChat Pay HK**: Growing, especially for cross-border with mainland customers.

**Payment stack recommendation:**
- **Stripe**: Primary payment processor. Supports cards, FPS, recurring billing. 2.9% + HK$1.80 per transaction.
- **Alternative**: Tap & Go or PayDollar for HK-specific methods at lower fees.

**Invoice considerations:**
- HK businesses need proper invoices with company name, BR number
- NET 30 is standard for B2B (prepare for NET 60 from larger companies)
- Interest on late payment is culturally awkward but legally permitted
- Send invoices in PDF format via email (not WhatsApp — needs to be formal for accounting)
- Multi-currency if selling cross-border (HKD, RMB, USD, JPY)

### Pricing Strategy

**Value-based pricing process:**
1. Quantify the customer's pain: "Fleet operators lose HK$X/month on fuel waste, driver incidents, regulatory fines"
2. Your product should capture 10-20% of the value created
3. If you save a fleet HK$8,000/month, pricing at HK$800-1,600/month is justifiable
4. Test price sensitivity with Van Westendorp's PSM (Price Sensitivity Meter):
   - "At what price would this be so cheap you'd question quality?"
   - "At what price is this a bargain?"
   - "At what price is this getting expensive but you'd still consider?"
   - "At what price is this too expensive?"

**Competitor-based pricing:**
- In HK, competitors' pricing is usually discoverable (small market, people talk)
- Position 10-20% below the market leader if you're new
- Position 10-30% above if you have clear differentiation
- Never compete on price as an SME — you'll lose to companies with deeper pockets. Compete on value, integration depth, or speed.

**Price increase strategy:**
- Grandfather existing customers for 6-12 months
- Announce 60 days in advance minimum (HK courtesy)
- Justify with new features delivered since last pricing
- Expect 5-10% churn on price increases (budget for it)
- Never increase more than 20% at once — multiple smaller increases are better

---

## 8. A/B Testing

### Experiment Design

**When to A/B test (and when not to):**

**DO test:**
- UI changes that could impact conversion (button color, CTA text, layout)
- Pricing page designs (not the prices themselves — that needs different methodology)
- Onboarding flows (especially if activation rate is below target)
- Email subject lines and content
- Feature variations (when you have two viable approaches)

**DON'T test:**
- When sample size is too small (<1,000 users per variant per week) — most HK SME products fall here
- Bug fixes (just fix the bug)
- Security improvements (just ship them)
- When you already have strong user research pointing to a clear winner
- Ethical issues (don't A/B test pricing fairness or dark patterns)

**The HK SME reality**: Most HK SME products don't have enough traffic for statistically significant A/B tests. You need ~1,000 conversions per variant for 95% confidence. If your product has 500 MAU, you simply can't A/B test effectively. Instead:
- Use qualitative research (interviews, usability testing)
- Do before/after comparisons (ship to 100% and measure the change)
- Use cohort analysis instead of true A/B tests

### Statistical Significance

**Minimum Detectable Effect (MDE):**
- Smaller MDE = need more traffic
- For most SME decisions, MDE of 10-20% is sufficient
- Don't try to detect 2% improvements — you don't have the traffic and the business impact is negligible at SME scale

**Sample size calculator:**
- Use Evan Miller's calculator (evanmiller.org/ab-testing/sample-size.html)
- Typical inputs: baseline rate 5%, MDE 20% relative (detect change from 5% to 6%), significance 95%, power 80%
- Required: ~25,000 visitors per variant
- At 1,000 visitors/week, that's 25 weeks per test — too slow for most SMEs

**What to do with insufficient traffic:**
1. **Bayesian approach**: More suitable for small samples. Use probability of being best rather than p-values. Tools: VWO, PostHog.
2. **Sequential testing**: Stop the test early if the difference is large enough. Use adaptive methods.
3. **Multi-armed bandit**: Automatically shifts traffic to the winning variant. Good for continuous optimization. PostHog and Optimizely support this.
4. **Just ship it**: If your qualitative research is strong, skip the A/B test. Ship to 100% and monitor metrics. You can always roll back.

### Feature Flags for Experimentation

**PostHog feature flags (recommended for SMEs):**

```javascript
// Check if user is in experiment variant
if (posthog.isFeatureEnabled('new-onboarding-flow')) {
  showNewOnboarding();
} else {
  showCurrentOnboarding();
}

// With multivariate support
const variant = posthog.getFeatureFlag('pricing-page-test');
if (variant === 'long-form') {
  showLongFormPricing();
} else if (variant === 'comparison-table') {
  showComparisonPricing();
} else {
  showCurrentPricing();
}
```

**Flag lifecycle:**
1. Create flag (with description and owner)
2. Deploy code with flag check
3. Enable for internal team (QA)
4. Roll out to % of users
5. Monitor metrics
6. Decision: ship or kill
7. Remove flag and dead code (important — flag debt is real)

**Guardrail metrics:**
Always define guardrail metrics for experiments — metrics that must NOT degrade:
- Page load time
- Error rate
- Support ticket volume
- Revenue per user (for non-pricing experiments)
- Core workflow completion rate

If guardrail metrics degrade >5%, kill the experiment regardless of primary metric results.

### Multivariate Testing

Only feasible with very high traffic (10x what A/B testing requires). Most HK SMEs should stick to sequential A/B tests.

If you have the traffic:
- Test multiple variables simultaneously (headline + image + CTA)
- Identifies interaction effects (headline A works better with image B)
- Tools: Optimizely, VWO

---

## 9. Design & UX

### Working with Designers in SMEs

**When you don't have a designer (common in early-stage HK SMEs):**
- PM does design using templates and component libraries
- Use shadcn/ui + Tailwind (free, production-quality components)
- Copy established patterns from well-designed products (Stripe, Linear, Notion)
- Hire a freelance designer for key flows (HK$500-1,500/hour for good quality)
- 99designs or Fiverr for one-off assets (logos, illustrations)

**When you have 1 designer:**
- Designer focuses on core flows and design system
- PM handles minor UI decisions and specs
- Weekly design review session (designer + PM + lead dev)
- Designer has final say on visual design; PM has final say on functionality and scope

**Design review checklist:**
- [ ] Consistent with design system (colors, typography, spacing)
- [ ] All states covered (empty, loading, error, success, edge cases)
- [ ] Mobile responsive (or mobile-first if primary use case)
- [ ] Accessibility basics (contrast, focus states, alt text)
- [ ] Localization compatible (text expansion for Chinese/Japanese)
- [ ] Performance considered (image sizes, animation complexity)

### Mobile-First Design

**HK mobile usage stats that matter:**
- 96% smartphone penetration (highest in the world)
- Average 4+ hours daily mobile usage
- MTR commute = prime app usage time (no signal in tunnels though — handle offline)
- Many HK SME operators manage businesses from phone after hours
- WhatsApp is the default communication — your product must work well alongside WhatsApp

**Mobile-first principles for HK:**
- Touch targets: minimum 44x44px (fat finger friendly)
- Bottom navigation for primary actions (thumb zone)
- Single-column layouts for data display
- Lazy load images and non-critical content
- Support both iOS and Android (HK is ~45/55 split)
- Support dark mode (HK users browse at night)

### Localization (i18n) for HK/Asia

**Language support priority for HK products:**

| Priority | Language | Notes |
|----------|----------|-------|
| P0 | English | Business language, interface language for many HK professionals |
| P0 | Traditional Chinese (繁體中文) | HK users expect this. NOT Simplified Chinese. |
| P1 | Simplified Chinese (简体中文) | For mainland China / GBA expansion |
| P2 | Japanese (日本語) | For Japan market expansion |
| P3 | Cantonese (廣東話/口語) | For casual/consumer products (chat, support, marketing) |

**Critical localization gotchas:**
- Traditional Chinese characters are wider — UI layouts break if not tested
- Chinese text doesn't have spaces between words — line breaking algorithms differ
- Chinese doesn't pluralize — "1 item" / "2 items" logic in i18n is unnecessary
- Japanese has three scripts (hiragana, katakana, kanji) — all must render correctly
- Right-to-left is not needed for HK/Asia markets (unless expanding to Middle East)
- Date formats: DD/MM/YYYY (HK), YYYY年MM月DD日 (Chinese), YYYY/MM/DD (Japanese)
- Number formats: 1,234.50 (HK/English), same for Chinese and Japanese
- Currency: HK$, CNY/RMB, JPY — same yen symbol for RMB and JPY, must disambiguate

**i18n implementation:**
- Use next-intl or react-i18next for React/Next.js
- Store translations in JSON files per locale
- Use ICU MessageFormat for pluralization and gender
- Professional translation for customer-facing copy (HK$0.5-1.0 per word for EN to ZH-TW)
- Machine translation (DeepL) for internal tools and admin panels
- ALWAYS have a native speaker review machine translations

### Accessibility

**Minimum viable accessibility for HK SMEs:**
- Keyboard navigation for all interactive elements
- Screen reader labels for icons and images (alt text)
- Color contrast ratio >= 4.5:1 for text (WCAG AA)
- Focus indicators visible on all interactive elements
- Form labels associated with inputs
- Error messages clear and specific (not just "Invalid input")

**Why it matters for HK:**
- HK Disability Discrimination Ordinance (Cap. 487) applies to service providers
- Government contracts require WCAG 2.0 AA compliance
- Aging population (18% over 65 by 2030) means larger text and clearer interfaces benefit everyone
- Accessibility is also good UX — it forces clarity

### Design Systems

**Minimum viable design system for SMEs:**

```
1. Colors
   - Primary: brand color + 3 shades
   - Neutral: grey scale (6 steps)
   - Semantic: success (green), warning (amber), error (red), info (blue)

2. Typography
   - Font family: Inter (Latin) + Noto Sans TC (Traditional Chinese)
   - Sizes: xs(12), sm(14), base(16), lg(18), xl(20), 2xl(24), 3xl(30)
   - Weights: regular(400), medium(500), semibold(600), bold(700)

3. Spacing
   - Base unit: 4px
   - Scale: 4, 8, 12, 16, 20, 24, 32, 40, 48, 64

4. Components (build as needed)
   - Button (primary, secondary, ghost, destructive)
   - Input (text, select, checkbox, radio, toggle)
   - Card
   - Modal/Dialog
   - Table
   - Navigation (top bar, sidebar, bottom tabs)
   - Toast/Alert
   - Badge/Tag
```

---

## 10. Stakeholder Management

### Board Presentations for HK SMEs

**Monthly board update structure (15 min max):**

1. **Headlines** (2 min): 3 bullet points — most important things that happened
2. **Metrics** (3 min): NSM, MRR, churn, pipeline — trend over 3-6 months
3. **Product** (3 min): What shipped, what's next, key decisions needed
4. **Risks** (2 min): Top 3 risks and mitigation status
5. **Ask** (2 min): What you need from the board (decision, introduction, budget)
6. **Q&A** (3 min)

**HK board culture notes:**
- Boards in HK SMEs are often just the founder(s) and maybe one investor
- Prepare a WeChat/WhatsApp summary even if you have slides — many HK board members review on mobile
- Financial metrics in HKD (obvious but people sometimes present in USD)
- If there's a family member on the board, understand their influence — HK family businesses have unique dynamics
- Never surprise the board. If there's bad news, call the chairman before the meeting.

### Managing Up (Founder/CEO Relationship)

**In HK SMEs, the PM-CEO relationship is the most critical:**

1. **Understand the founder's vision** — and where your product data might challenge it. Present data, not opinions.
2. **Weekly 1:1** (30 min): Metrics, key decisions, blockers. Keep it consistent.
3. **Pre-align on big decisions**: Never bring a major strategic change to a group meeting without aligning the CEO first. Ambush feels like loss of face (面子).
4. **Translate customer voice**: Your job is to bring the customer's voice into the room. "Three customers told me X this week" is more persuasive than "I think X."
5. **Own the bad news**: When a launch fails or metrics drop, own it first. Suggest the fix before the CEO has to ask. In HK business culture, taking responsibility is respected.

### Cross-Functional Communication

**With Engineering:**
- Specs before sprint, not during
- Accept that technical debt needs addressing — budget 20% of sprint capacity for tech debt
- Include engineers in customer interviews (they build better when they understand the user)
- Celebrate engineering achievements publicly — HK culture values recognition

**With Sales (if applicable):**
- Weekly sales-product sync (30 min)
- Sales brings customer requests; PM contextualizes and prioritizes
- Shared dashboard of feature requests with status
- "Sales-requested" vs "product-initiated" features should be tracked separately
- Sales must never promise features to customers without PM sign-off (common HK SME problem)

**With Customer Support:**
- Support is your best feedback channel — structured weekly review of ticket categories
- Top 10 support issues = your bug/UX priority list
- Support team should flag "this customer might churn" signals directly to PM
- Knowledge base / FAQ updates are a PM responsibility (not support's job to write, though they should review)

### Customer Advisory Board (CAB)

**Structure for HK SMEs:**
- 5-8 customers (mix of power users, new users, different segments)
- Quarterly meeting (2 hours, dim sum lunch or dinner — HK style)
- Agenda: roadmap preview, feedback on upcoming features, open discussion
- Members get early access to new features, direct line to PM
- NO compensation needed — the access and influence is the reward in HK business culture
- Rotate 2-3 members per year to keep perspectives fresh

**CAB ground rules:**
- NDA for roadmap information (simple one-page NDA)
- No competitive intelligence gathering (don't invite direct competitors)
- Chatham House Rule for discussions (can share insights, not attribution)
- PM facilitates, takes notes, follows up within 1 week

---

## 11. Growth

### Product-Led Growth (PLG)

**PLG principles for HK SMEs:**

Product-led growth means the product itself drives acquisition, activation, and expansion. The product IS the marketing.

**PLG flywheel:**
```
Free users → Experience value → Convert to paid → Invite colleagues → More free users
```

**PLG prerequisites (be honest — if you don't have these, PLG won't work):**
- Product can deliver value without human intervention (self-serve onboarding)
- Low marginal cost per user (software, not services)
- Natural sharing/collaboration built into the product
- Clear upgrade triggers (user hits limit, needs advanced feature)

**HK PLG challenges:**
- HK market is relationship-driven — pure self-serve is hard for B2B
- Many HK SME buyers want to talk to a human before purchasing (even HK$300/month products)
- Solution: "product-led, sales-assisted" — let users try free, but have sales reach out proactively to activated users

### Viral Loops

**Types of virality applicable to HK:**

1. **Inherent virality**: Product requires others to be useful (e.g., shared dashboards, collaborative tools). Every user naturally invites others.

2. **Word of mouth virality**: Product is so good people tell others. In HK, this happens at:
   - Business dinners (飯局)
   - Industry association events
   - WhatsApp groups
   - LinkedIn posts
   - Coffee shop conversations in Central/TST

3. **Artificial virality**: Engineered sharing (referral programs, share-to-unlock). Works for B2C in HK. Less effective for B2B.

**Viral coefficient (K-factor):**
```
K = i x c
i = invitations per user
c = conversion rate per invitation
```

If K > 1, exponential growth. If K < 1 (almost always for B2B), you need other growth channels too.

### Referral Programs

**Structure for HK market:**

**B2C**: "Give HK$50, Get HK$50" — simple credit for both referrer and referred. Works because HK people are practical and financially motivated.

**B2B**: "Refer a company, get 1 month free" — or better, "Refer a company, get 1 month free for BOTH of you." The mutual benefit removes the "am I selling to my friends?" awkwardness.

**Implementation tips:**
- Unique referral links (trackable)
- WhatsApp share button (this is how HK people share)
- Show referral status in-app ("3 referrals, 2 pending, 1 converted")
- Pay out quickly — delayed rewards kill referral programs
- Cap at reasonable level (e.g., max 3 months free via referrals)

### Onboarding Optimization

**The first 5 minutes determine whether a user stays or churns.**

**Onboarding checklist pattern:**
```
Welcome to FleetTrack! Let's get you set up:
[ ] Add your first vehicle (2 min)        <-- This IS the aha moment
[ ] Invite a team member (1 min)           <-- Creates stickiness
[ ] Set up your first alert (1 min)        <-- Shows ongoing value
[ ] View your first report (1 min)         <-- Demonstrates insight
```

**HK-specific onboarding considerations:**
- Default language to Traditional Chinese (detect from browser, but don't assume)
- Pre-fill HK-specific defaults (timezone: HKT, currency: HKD, phone format: +852)
- Offer WhatsApp support link during onboarding (not email — HK people want instant help)
- Include sample data so empty states are never shown (HK users won't imagine what the product looks like with data — they need to see it)
- Video walkthrough in Cantonese for local SME users (2-3 minutes max)

### Activation Rate & Aha Moment

**Finding your aha moment:**
1. Compare retained users vs churned users
2. What actions did retained users take that churned users didn't?
3. The action that most strongly predicts retention IS your aha moment

**Example analysis:**
```
Action                          Retained    Churned    Difference
Added first vehicle               92%         67%        +25%
Viewed map                        88%         71%        +17%
Set up alert                      75%         23%        +52%  <-- AHA MOMENT
Invited team member               62%         11%        +51%
Generated report                  54%         18%        +36%
```

In this example, "Set up alert" is the strongest predictor of retention. Your onboarding should drive EVERY user to set up their first alert as quickly as possible.

**Activation rate formula:**
```
Activation Rate = Users who completed aha moment / Total signups x 100
```

Target: 40-60% for B2B SaaS, 25-40% for B2C.

---

## 12. HK/Asia Specifics

### HK Market Dynamics

**Market size reality:**
- HK: 7.5M people, ~350,000 SMEs
- For B2B SaaS, your realistic TAM is usually 500-5,000 companies in a specific vertical
- At HK$1,000/month per customer, capturing 500 companies = HK$6M ARR. That's a good HK SME SaaS business.
- To get bigger, you MUST expand beyond HK (GBA, SEA, Japan, global)

**HK user behavior:**
- Speed obsessed — if your app takes >3 seconds to load, they're gone
- WhatsApp is the communication backbone — integrate or at least link to it
- Price sensitive for recurring costs but willing to pay premium for quality
- Trust comes from referrals, not marketing — invest in customer success over advertising
- Mobile-heavy for consumption, desktop-heavy for creation (but trend is shifting)
- Peak usage: 9-11am, 2-4pm (work hours), 8-10pm (after dinner browsing)

**HK buying process:**
1. Awareness: heard from peer, saw at event, found via Google (in that order)
2. Evaluation: check website, ask in WhatsApp groups "anyone used X?", request demo
3. Decision: discuss with boss/partner, negotiate price, request trial
4. Purchase: monthly subscription preferred, pay by FPS or card
5. Expansion: add seats/features gradually, usually initiated by PM or ops manager

### WeChat Mini-Programs

**Relevance for HK SMEs:**
- Essential if selling to mainland China customers
- Growing in HK (especially among mainland-connected businesses)
- Think of mini-programs as "apps within WeChat" — no download required

**When to build a mini-program:**
- Your customers primarily communicate via WeChat (mainland business, cross-border trade)
- Your use case is transactional (booking, ordering, payment)
- You need to reach consumers who won't download a standalone app

**When NOT to:**
- Your users are HK-local and use WhatsApp (most HK SME scenario)
- Your product requires complex workflows better suited for web/native app
- You can't invest in WeChat ecosystem compliance (ICP filing, etc.)

### Super Apps & Platform Integration

**HK relevant platforms:**
- **WhatsApp Business API**: Automated messages, catalog, payment (coming). This is the closest thing to a "super app" in HK context.
- **Alipay HK mini-programs**: Growing but niche (mainly F&B and retail)
- **PayMe**: Payment integration, no platform ecosystem yet
- **Octopus App**: Transit + payment, limited third-party integration

**Strategy**: Don't try to be a super app. Instead, integrate deeply with the platforms your users already live in (WhatsApp for communication, FPS for payment, Google/Apple for mobile).

### HK vs SEA vs Japan — Product Differences

| Dimension | Hong Kong | Southeast Asia | Japan |
|-----------|-----------|---------------|-------|
| **Payment** | FPS, cards, PayMe | GrabPay, GoPay, cash | Konbini, credit cards, PayPay |
| **Communication** | WhatsApp | LINE (TH, TW), WhatsApp (SG, MY), Zalo (VN) | LINE |
| **Language** | EN + Traditional Chinese | English + local language | Japanese (English barely) |
| **Price sensitivity** | Medium-high | Very high | Low (willing to pay for quality) |
| **Decision speed** | Fast (days-weeks) | Medium (weeks-months) | Slow (months — consensus culture) |
| **Trust building** | Referral + demo | Referral + local presence | Referral + long-term relationship |
| **UI preference** | Clean, modern, Western-influenced | Mobile-first, colorful, gamified | Information-dense, detailed, precise |
| **Compliance** | PDPO, SFC, HKMA | PDPA (SG), varies by country | APPI, JIS, very strict |
| **Market entry** | Direct (own entity easy) | Partner-led (local entity complex) | Partner-led (language + culture barrier) |

### Regulatory Considerations

**PDPO (Personal Data Privacy Ordinance) — HK:**
- Six Data Protection Principles — know them
- Must have privacy policy in EN + Chinese
- Data breach notification (no mandatory timeline but expected)
- Cross-border data transfer requires adequate protection
- No consent needed for collection if purpose is stated in privacy policy (different from GDPR)
- The PCPD is becoming more active — don't ignore this

**Industry-specific:**
- **Finance/Insurance**: SFC/HKMA/IA licensing requirements, client suitability
- **Healthcare**: No comprehensive health data law yet, but Medical Council guidelines apply
- **Education**: EDB guidelines for student data
- **Transport**: Transport Department reporting requirements, GPS data retention rules

**Cross-border (GBA expansion):**
- PIPL (mainland China) is GDPR-equivalent — strict consent, data localization, DPIA required
- Standard Contract for cross-border personal information (GBA pilot)
- ICP filing required for any website serving mainland users
- Data localization: consider hosting mainland user data in mainland

### Common HK SME Product Mistakes

**Mistake 1: Building for everyone**
- "Our product is for all SMEs in HK" = you're building for no one
- Fix: Pick the tightest possible vertical. "Fleet management for 14-seat minibus operators in HK" is 100x better.

**Mistake 2: Copying Silicon Valley playbooks**
- What works at scale (viral growth, freemium, pure PLG) often doesn't work at HK scale
- Fix: Respect the local market. Relationship-driven sales, WhatsApp-first communication, face-to-face demos.

**Mistake 3: Ignoring existing workflows**
- HK SMEs have evolved complex WhatsApp + Excel workflows over years. They work. They're just inefficient.
- Fix: Don't ask users to abandon their workflow. Layer your product ON TOP of existing workflow, then gradually migrate them.

**Mistake 4: Premature internationalization**
- Building for 5 countries before nailing 1 = building for 0 countries
- Fix: Nail HK first. Achieve clear PMF. Then expand to ONE adjacent market (GBA or Singapore usually).

**Mistake 5: Over-engineering for scale**
- Building for 1M users when you have 50. Kubernetes, microservices, multi-region — all unnecessary.
- Fix: Monolith on a single server. Scale when you need to, not before. A well-configured NAS can serve 10,000 users.

**Mistake 6: Neglecting mobile**
- Building desktop-only because "B2B users use desktop"
- Fix: Even B2B users check dashboards on phone. At minimum, make your product responsive. Ideally, mobile-first for read/monitor use cases.

**Mistake 7: No clear pricing from day one**
- "We'll figure out pricing later" = you'll never charge enough
- Fix: Have pricing on your website from launch. Even if it changes. The act of pricing forces you to articulate value.

**Mistake 8: Feature obsession over retention**
- Adding features to attract new users while existing users churn
- Fix: Retention first. If Day-30 retention is below 20%, stop building new features. Fix the core experience.

**Mistake 9: Not talking to customers weekly**
- PM spends all time in Jira/Figma, not with customers
- Fix: PM talks to at least 2 customers per week. Non-negotiable. Block it in the calendar.

**Mistake 10: Ignoring unit economics**
- "We'll grow our way to profitability"
- Fix: Know your CAC (Customer Acquisition Cost), LTV (Lifetime Value), payback period. If LTV < 3x CAC, your business model is broken. Fix pricing, reduce churn, or reduce acquisition cost.

---

## 13. Product Manager Career & Skills

### PM Skills Matrix

| Skill | Junior PM | Mid PM | Senior PM | Head of Product |
|-------|-----------|--------|-----------|-----------------|
| **User research** | Conducts interviews | Designs research programs | Trains team on research | Sets research culture |
| **Analytics** | Reads dashboards | Builds dashboards, runs analysis | Defines metric frameworks | Sets company metrics |
| **Strategy** | Understands strategy | Contributes to strategy | Owns product strategy | Owns company strategy |
| **Execution** | Writes specs, manages sprint | Owns feature end-to-end | Owns product area | Owns product portfolio |
| **Communication** | Updates stakeholders | Influences stakeholders | Aligns leadership | Represents product to board |
| **Technical** | Understands API basics | Can read code, debug with eng | Can architect systems | Can evaluate tech decisions |
| **Design** | Gives feedback on designs | Can create wireframes | Can lead design reviews | Can set design direction |
| **Leadership** | Self-managed | Mentors junior PMs | Manages PM team | Builds PM organization |

### PM Tools Stack

**Essential (free/cheap):**
- **Linear** or **Jira** (free tier): Issue tracking, sprint management
- **Figma** (free tier): Design, wireframing, prototyping
- **Notion** or **Confluence**: Documentation, PRDs, meeting notes
- **Slack** or **Discord**: Team communication
- **Loom**: Quick video explanations (async communication)
- **Miro** or **FigJam**: Whiteboarding, brainstorming, user journey mapping
- **Google Sheets**: Prioritization frameworks, metrics tracking, pricing models

**Analytics:**
- **Mixpanel** or **PostHog**: Product analytics
- **GA4**: Web analytics
- **Hotjar** or **FullStory**: Session recording, heatmaps
- **Metabase**: SQL-based dashboards (self-hosted, free)

**Research:**
- **Dovetail** or **Notion**: Research repository
- **Calendly**: Interview scheduling
- **Otter.ai**: Interview transcription
- **Maze**: Unmoderated usability testing

### Daily/Weekly Rhythms

**Daily:**
- 15 min: Check metrics dashboard (any anomalies?)
- 15 min: Review support tickets (any new patterns?)
- 15 min: Standup with engineering team
- Remaining: Deep work (specs, research, analysis) + meetings

**Weekly:**
- Monday: Sprint planning / week kickoff
- Tuesday-Thursday: Customer interviews (2/week minimum), deep work
- Wednesday: Design review
- Friday: Sprint review + retrospective, weekly metrics review

**Monthly:**
- Customer Advisory Board or NPS survey
- Competitive landscape review
- Roadmap review with stakeholders
- One-on-ones with every team member

**Quarterly:**
- Strategy review and planning
- Pricing review
- Comprehensive metrics deep-dive
- OKR setting

---

## 14. Frameworks Quick Reference

### Decision Frameworks

**DACI (for complex decisions):**
- **Driver**: PM (facilitates the decision)
- **Approver**: CEO/founder (has final say)
- **Contributors**: Engineering lead, designer, relevant stakeholders
- **Informed**: Rest of team (told after decision is made)

**One-way vs Two-way doors (Amazon):**
- **One-way door**: Irreversible (pricing model, platform choice). Deliberate carefully.
- **Two-way door**: Reversible (UI change, feature addition). Decide fast, iterate.
- Most product decisions are two-way doors. Treat them as such. Speed > perfection.

**Confidence-weighted prioritization:**
```
If confidence HIGH + impact HIGH -> Do it now
If confidence HIGH + impact LOW  -> Do it later (or never)
If confidence LOW  + impact HIGH -> Run an experiment first
If confidence LOW  + impact LOW  -> Don't do it
```

### Documentation Templates

**One-pager (for quick feature proposals):**
```
Feature: [Name]
Problem: [1 sentence]
Solution: [1 sentence]
Success metric: [1 metric]
Effort: [S/M/L/XL]
Priority: [P0/P1/P2/P3]
Dependencies: [List]
Risks: [List]
```

**Post-mortem (for failures):**
```
What happened: [Factual description]
Impact: [Users affected, revenue impact, time lost]
Timeline: [When detected, when resolved]
Root cause: [Why it happened — 5 Whys analysis]
What we'll do differently: [Specific action items with owners and dates]
```

### Key Formulas

```
CAC = Total acquisition spend / New customers acquired
LTV = ARPU x Gross margin % x (1 / Monthly churn rate)
Payback period = CAC / (ARPU x Gross margin %)
Healthy ratio: LTV >= 3x CAC, Payback <= 12 months

MRR = Sum of all monthly subscription revenue
ARR = MRR x 12
Net Revenue Retention = (Starting MRR + Expansion - Contraction - Churn) / Starting MRR
Logo Retention = (Starting customers - Churned customers) / Starting customers

Activation Rate = Activated users / Total signups
DAU/MAU ratio = Daily active / Monthly active (>25% is good for daily-use products)
Feature adoption = Feature users / Total eligible users
```

---

## 15. HK Product Management Resources

### Communities
- **ProductTank Hong Kong**: Monthly meetups, talks from local PMs
- **Mind the Product**: Global community with HK presence
- **HKTDC events**: Industry-specific (logistics, retail, fintech)
- **StartmeupHK**: Startup ecosystem events
- **Google Developer Groups HK**: Technical product discussions

### Books (Practical, Not Academic)
- *Inspired* by Marty Cagan — Product management bible
- *Continuous Discovery Habits* by Teresa Torres — Customer research framework
- *The Mom Test* by Rob Fitzpatrick — How to talk to customers
- *Obviously Awesome* by April Dunford — Positioning
- *Escaping the Build Trap* by Melissa Perri — Strategy over feature factory
- *Hooked* by Nir Eyal — Habit-forming products
- *Measure What Matters* by John Doerr — OKRs

### Newsletters
- **Lenny's Newsletter** — Best product management newsletter globally
- **The Product Compass** — Practical PM frameworks
- **Department of Product** — Career growth for PMs

---

> **Final note from 20 years of building products in HK**: The best product managers in HK are not the ones with the most frameworks. They're the ones who talk to customers every week, ship every two weeks, and measure what matters. HK is a small, fast, demanding market. Your unfair advantage as an SME PM is speed and customer proximity. Don't give that up by adding process. Stay close to the customer, ship fast, measure, iterate.
