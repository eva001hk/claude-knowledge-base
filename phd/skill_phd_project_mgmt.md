---
name: Top 10 University PhD-Level Project Management
description: Top 10 uni PhD — Agile/Scrum, PMBOK, EVM, risk, construction PM, software PM, stakeholder management
type: feedback
---

# Top 10 University PhD-Level Project Management Knowledge Base

**Curriculum internalized from:** MIT Sloan, Stanford, Harvard Business School, Georgia Tech, University of Michigan, UCL, TU Delft, Oxford, Columbia, NUS

## 1. Methodologies

### 1.1 Waterfall (Sequential/Predictive)
- Phases: Requirements -> Design -> Implementation -> Verification -> Maintenance
- Gate reviews between phases; no going back without formal change control
- Best for: fixed-scope, well-understood projects (construction, regulatory)
- Weakness: late feedback, high cost of change, "big bang" delivery

### 1.2 Agile

#### Agile Manifesto (2001, 17 signatories)
Four values:
1. **Individuals and interactions** over processes and tools
2. **Working software** over comprehensive documentation
3. **Customer collaboration** over contract negotiation
4. **Responding to change** over following a plan

#### 12 Principles
1. Highest priority: satisfy customer through early and continuous delivery of valuable software
2. Welcome changing requirements, even late in development
3. Deliver working software frequently (weeks, prefer shorter)
4. Business people and developers work together daily
5. Build projects around motivated individuals; give them environment and support, trust them
6. Face-to-face conversation is most efficient method of conveying information
7. Working software is the primary measure of progress
8. Sustainable pace; sponsors, developers, users maintain constant pace indefinitely
9. Continuous attention to technical excellence and good design enhances agility
10. Simplicity — the art of maximizing the amount of work not done — is essential
11. Best architectures, requirements, designs emerge from self-organizing teams
12. Regular reflection and adjustment (inspect and adapt)

### 1.3 Scrum (Schwaber & Sutherland, Scrum Guide 2020)

#### Roles (Scrum Team, typically <=10)
- **Product Owner**: single person, maximizes value, manages Product Backlog, accountable for ordering and clarity
- **Scrum Master**: servant-leader, removes impediments, coaches Scrum, shields team from distraction
- **Developers**: cross-functional, self-managing, accountable for creating a usable Increment each Sprint

#### Events (all time-boxed)
| Event | Time-box (1-month Sprint) | Purpose |
|---|---|---|
| Sprint | 1-4 weeks (fixed) | Container for all events; produce Done Increment |
| Sprint Planning | 8 hours max | What can be Done? How? Sprint Goal |
| Daily Scrum | 15 min | Inspect progress toward Sprint Goal, adapt plan |
| Sprint Review | 4 hours max | Inspect Increment, adapt Product Backlog |
| Sprint Retrospective | 3 hours max | Inspect process, identify improvements |

#### Artifacts + Commitments
| Artifact | Commitment |
|---|---|
| Product Backlog | Product Goal |
| Sprint Backlog | Sprint Goal |
| Increment | Definition of Done |

#### Definition of Done (DoD)
- Formal description of the state of the Increment when it meets quality measures
- Shared understanding across the Scrum Team
- If not met, item cannot be released or presented at Sprint Review
- Cumulative: each Sprint's DoD applies to all previous Increments
- Example DoD: code reviewed, unit tests pass (>80% coverage), integration tests pass, documentation updated, deployed to staging, PO accepted

### 1.4 Kanban (Anderson, 2010)
Core practices:
1. **Visualize the workflow** (board: To Do, In Progress, Done, or custom columns)
2. **Limit Work in Progress (WIP)** — Little's Law: Lead Time = WIP / Throughput
3. **Manage flow** — optimize for smooth, predictable delivery
4. **Make policies explicit** — entry/exit criteria per column
5. **Implement feedback loops** — cadences (standup, replenishment, delivery planning, ops review, risk review, strategy review, service delivery review)
6. **Improve collaboratively, evolve experimentally** (kaizen)

#### Flow Metrics
- **Lead Time**: time from request to delivery (customer perspective)
- **Cycle Time**: time from work started to done (team perspective)
- **Throughput**: items completed per unit time
- **WIP**: items currently in progress
- **Cumulative Flow Diagram (CFD)**: stacked area chart of items in each state over time
  - Horizontal distance between bands = approximate lead time
  - Vertical distance at a point in time = WIP
  - Flat/widening bands = bottleneck
  - Ideal: parallel, evenly spaced bands

### 1.5 Extreme Programming (XP) — Beck, 1999
Values: Communication, Simplicity, Feedback, Courage, Respect
Practices:
- Pair programming, TDD (test-driven development), continuous integration
- Small releases, collective code ownership, coding standards
- Simple design, refactoring, 40-hour work week (sustainable pace)
- Planning game, on-site customer, metaphor

### 1.6 SAFe (Scaled Agile Framework) — Leffingwell
- 4 configurations: Essential, Large Solution, Portfolio, Full
- Levels: Team, Program (ART — Agile Release Train), Large Solution, Portfolio
- PI Planning: 2-day face-to-face event, every 8-12 weeks, all teams in an ART
- Key roles: Release Train Engineer (RTE), Product Manager, System Architect
- Lean-Agile principles: take an economic view, apply systems thinking, assume variability, build incrementally, base milestones on objective evaluation, visualize/limit WIP, apply cadence/synchronize, unlock intrinsic motivation, decentralize decision-making

### 1.7 LeSS (Large-Scale Scrum) — Larman & Vodde
- LeSS: 2-8 teams, single Product Owner, single Product Backlog, single Sprint
- LeSS Huge: >8 teams, Area Product Owners, Requirement Areas
- Minimalist scaling: keep Scrum, remove organizational complexity
- All teams in same Sprint, common Sprint Review, overall Retrospective

### 1.8 Lean (Poppendieck)
7 Principles of Lean Software Development:
1. Eliminate waste (muda): partially done work, extra features, relearning, handoffs, task switching, delays, defects
2. Amplify learning
3. Decide as late as possible (last responsible moment)
4. Deliver as fast as possible
5. Empower the team
6. Build integrity in
7. Optimize the whole (not local optimization)

Value Stream Mapping: visualize flow from concept to cash, identify waste

### 1.9 PRINCE2 (Projects IN Controlled Environments)
- UK government standard, process-based
- 7 Principles: continued business justification, learn from experience, defined roles/responsibilities, manage by stages, manage by exception, focus on products, tailor to environment
- 7 Themes: business case, organization, quality, plans, risk, change, progress
- 7 Processes: starting up, directing, initiating, controlling a stage, managing product delivery, managing stage boundary, closing
- Tailoring is mandatory (not optional)
- Roles: Project Board (Executive, Senior User, Senior Supplier), Project Manager, Team Manager, Project Assurance, Change Authority

### 1.10 PMI / PMBOK (7th Edition, 2021)

#### PMBOK 6th Edition: 10 Knowledge Areas
1. **Integration**: project charter, project management plan, direct/manage work, monitor/control, perform integrated change control, close project
2. **Scope**: plan scope, collect requirements, define scope, create WBS, validate scope, control scope
3. **Schedule**: plan schedule, define activities, sequence activities, estimate durations, develop schedule, control schedule
4. **Cost**: plan cost, estimate costs, determine budget, control costs
5. **Quality**: plan quality, manage quality, control quality
6. **Resource**: plan resources, estimate activity resources, acquire resources, develop team, manage team, control resources
7. **Communications**: plan communications, manage communications, monitor communications
8. **Risk**: plan risk, identify risks, qualitative analysis, quantitative analysis, plan responses, implement responses, monitor risks
9. **Procurement**: plan procurement, conduct procurements, control procurements
10. **Stakeholder**: identify stakeholders, plan engagement, manage engagement, monitor engagement

#### 5 Process Groups
1. **Initiating**: authorize project/phase, identify stakeholders
2. **Planning**: define scope, objectives, course of action
3. **Executing**: complete the work defined in the plan
4. **Monitoring & Controlling**: track, review, regulate progress
5. **Closing**: formally complete project/phase

#### PMBOK 7th Edition Shift
- Moved from process-based to principle-based
- 12 Principles (stewardship, team, stakeholders, value, systems thinking, leadership, tailoring, quality, complexity, risk, adaptability, change)
- 8 Performance Domains: Stakeholders, Team, Development Approach & Life Cycle, Planning, Project Work, Delivery, Measurement, Uncertainty
- Models, Methods, and Artifacts (tools section)

---

## 2. Planning Techniques

### 2.1 Work Breakdown Structure (WBS)
- Hierarchical decomposition of total scope of work
- 100% rule: WBS must capture 100% of project scope (no more, no less)
- Levels: Project -> Deliverables -> Work Packages (lowest level, estimable/assignable)
- WBS Dictionary: detailed description of each element (scope, assumptions, constraints, milestones, cost, resources)
- Decomposition rule of thumb: 8/80 rule (work packages between 8 and 80 hours)
- Types: deliverable-oriented (preferred by PMI) vs. phase-oriented

### 2.2 Network Diagrams
- **AON (Activity on Node)**: activities on nodes, arrows show dependencies — standard PDM (Precedence Diagramming Method)
  - Dependency types: FS (Finish-to-Start, most common), SS (Start-to-Start), FF (Finish-to-Finish), SF (Start-to-Finish, rare)
  - Leads (negative lag, overlap) and Lags (positive lag, delay)
- **AOA (Activity on Arrow)**: activities on arrows, nodes are events — older ADM (Arrow Diagramming Method)
  - Only FS relationships, may need dummy activities (dashed arrows)
- Mandatory vs. discretionary vs. external vs. internal dependencies

### 2.3 Critical Path Method (CPM)
- Forward pass: calculate Early Start (ES), Early Finish (EF) — EF = ES + Duration
- Backward pass: calculate Late Finish (LF), Late Start (LS) — LS = LF - Duration
- **Float (Slack)** = LS - ES = LF - EF
- **Critical Path**: longest path through network, zero total float
- Activities on critical path: any delay -> project delay
- **Free Float**: delay without affecting successor's ES
- **Project Float**: delay without affecting project finish
- Near-critical paths: monitor paths with small float (<5 days)
- Multiple critical paths = higher risk

### 2.4 PERT (Program Evaluation and Review Technique)
- Three-point estimate: O (optimistic), M (most likely), P (pessimistic)
- **PERT weighted average**: tE = (O + 4M + P) / 6
- **Standard deviation**: sigma = (P - O) / 6
- **Variance**: sigma^2 = ((P - O) / 6)^2
- Project duration variance = sum of variances on critical path (assumes independence)
- Z-score for probability: Z = (Target - tE) / sigma_project
- Beta distribution assumption (unimodal, continuous)

### 2.5 Gantt Charts
- Bar chart: activities on Y-axis, time on X-axis
- Shows: start/end dates, duration, dependencies (arrows), milestones (diamonds)
- Progress tracking: shade bars to show % complete
- Baseline vs. actual comparison
- Limitations: doesn't clearly show dependencies in complex networks, can become unwieldy

### 2.6 Resource Leveling vs. Smoothing
- **Resource Leveling**: resolve over-allocation by delaying activities; may extend project duration; uses float first, then extends schedule
- **Resource Smoothing**: optimize resource usage within existing float; does NOT extend project duration; may not fully resolve over-allocation
- Resource histogram: bar chart showing resource demand over time

### 2.7 Schedule Compression
- **Fast-tracking**: perform sequential activities in parallel; increases risk (rework); only works on activities with FS dependencies that can overlap
- **Crashing**: add resources to critical path activities; increases cost; diminishing returns; crash cost per unit time = (Crash Cost - Normal Cost) / (Normal Duration - Crash Duration); crash lowest cost-slope activities first

### 2.8 Rolling Wave Planning
- Progressive elaboration: plan near-term work in detail, future work at higher level
- Planning packages: placeholder for future work below control account level
- Revisit and detail as information becomes available
- Compatible with Agile: Sprint-level detail for next Sprint, Epic-level for future

---

## 3. Estimation Techniques

### 3.1 Analogous Estimation
- Top-down, expert judgment based on similar past projects
- Quick, inexpensive; least accurate (+/-35-50%)
- Best when: limited information, early phases, similar historical data available

### 3.2 Parametric Estimation
- Statistical relationship: cost/duration = f(parameters)
- Examples: cost per sq ft (construction), cost per function point (software), lines of code per developer-month
- More accurate if model is well-calibrated (+/-15-25%)
- Regression analysis for complex multi-variable models

### 3.3 Bottom-up Estimation
- Estimate individual work packages, roll up to project total
- Most accurate (+/-5-15%), most time-consuming
- Requires detailed WBS
- Works well with WBS dictionary

### 3.4 Three-Point Estimation
- Triangular: tE = (O + M + P) / 3
- PERT (Beta): tE = (O + 4M + P) / 6
- Range gives confidence interval
- Reduces bias from single-point estimates

### 3.5 Planning Poker (Agile)
- Consensus-based: team members simultaneously reveal estimate cards
- Modified Fibonacci sequence: 0, 1, 2, 3, 5, 8, 13, 20, 40, 100, ?, coffee
- High/low estimators explain reasoning; re-estimate until convergence
- Wideband Delphi variant; reduces anchoring bias

### 3.6 T-shirt Sizing
- Relative sizing: XS, S, M, L, XL
- Quick backlog triage; not precise enough for Sprint planning
- Map to story point ranges for refinement

### 3.7 Story Points & Velocity
- **Story points**: relative measure of effort/complexity/risk (not time)
- Reference story as baseline; estimate others relative to it
- **Velocity**: story points completed per Sprint (measured, not estimated)
- Velocity stabilizes after 3-5 Sprints; use for capacity planning
- Anti-pattern: comparing velocity across teams; using velocity as performance metric

### 3.8 Monte Carlo Simulation (Schedule Risk)
- Probabilistic: run 1000-10000+ iterations with random sampling from distributions
- Input: each activity has probability distribution (triangular, beta, normal)
- Output: probability distribution of project completion date/cost
- S-curve: cumulative probability of finishing by date X
- P50 (50% confidence), P80 (80% confidence), P90 commonly used
- Tools: @RISK, Crystal Ball, Primavera Risk Analysis, Python (scipy/numpy)

---

## 4. Risk Management

### 4.1 Risk Register
Fields: ID, description, category, probability, impact, severity (P x I), owner, response strategy, trigger, status, residual risk, secondary risk
- Living document; update at every risk review
- Categories (RBS — Risk Breakdown Structure): technical, external, organizational, PM

### 4.2 Probability-Impact Matrix
- Probability scale: Very Low (0.1), Low (0.3), Medium (0.5), High (0.7), Very High (0.9)
- Impact scale: Very Low (0.05), Low (0.1), Medium (0.2), High (0.4), Very High (0.8)
- Risk Score = P x I
- Thresholds: Red (>0.36), Yellow (0.12-0.36), Green (<0.12) — organization-specific
- Separate matrices for threats and opportunities

### 4.3 Qualitative vs. Quantitative Risk Analysis
- **Qualitative**: subjective assessment of P and I, prioritize risks, risk register update; fast, always done
- **Quantitative**: numerical analysis of overall project risk; uses Monte Carlo, decision trees, sensitivity analysis (tornado diagram), EMV; expensive, done on large/complex projects
- Quantitative requires qualitative first (uses prioritized risk list)

### 4.4 Monte Carlo Simulation (Cost/Schedule Risk)
- Model correlations between risks
- Sensitivity analysis: which risks contribute most to variance (tornado diagram)
- Criticality index: % of iterations an activity is on critical path

### 4.5 Decision Trees
- Sequential decisions under uncertainty
- Nodes: decision (square), chance (circle), outcome (triangle)
- Calculate EMV at each chance node; choose highest EMV path at decision nodes
- Fold back from right to left

### 4.6 Expected Monetary Value (EMV)
- EMV = Probability x Impact (for each risk)
- Positive for opportunities, negative for threats
- Sum of EMVs = contingency reserve
- Decision criterion: choose option with highest total EMV

### 4.7 Risk Response Strategies

**For Threats:**
| Strategy | Description | Example |
|---|---|---|
| Avoid | Eliminate threat by changing plan | Remove risky feature from scope |
| Mitigate | Reduce probability or impact | Add prototype phase, hire expert |
| Transfer | Shift impact to third party | Insurance, fixed-price contract, performance bond |
| Accept (Active) | Contingency plan + reserve | Budget buffer for known risk |
| Accept (Passive) | Acknowledge, no action | Document and move on |
| Escalate | Outside project authority | Escalate to portfolio/program level |

**For Opportunities:**
- Exploit (ensure it happens), Enhance (increase P or I), Share (third party captures), Accept

### 4.8 Contingency Reserve vs. Management Reserve
- **Contingency Reserve**: budget/time for identified risks (known unknowns); within cost baseline; PM controls
- **Management Reserve**: budget/time for unidentified risks (unknown unknowns); outside cost baseline, within budget; sponsor/management controls; typically 5-10% of project budget
- Total budget = cost baseline (including contingency) + management reserve

---

## 5. Earned Value Management (EVM)

### 5.1 Core Metrics
| Metric | Formula | Meaning |
|---|---|---|
| **PV** (Planned Value) | Budgeted cost of work scheduled | What you planned to spend by now |
| **EV** (Earned Value) | Budgeted cost of work performed | Value of work actually completed |
| **AC** (Actual Cost) | Actual cost of work performed | What you actually spent |
| **BAC** (Budget at Completion) | Total project budget | Original total budget |

### 5.2 Variance Analysis
| Metric | Formula | Interpretation |
|---|---|---|
| **SV** (Schedule Variance) | EV - PV | >0 ahead, <0 behind |
| **CV** (Cost Variance) | EV - AC | >0 under budget, <0 over budget |
| **SPI** (Schedule Performance Index) | EV / PV | >1 ahead, <1 behind |
| **CPI** (Cost Performance Index) | EV / AC | >1 under budget, <1 over budget |

### 5.3 Forecasting
| Metric | Formula | When to use |
|---|---|---|
| **EAC** (atypical variance) | AC + (BAC - EV) | Variance is one-time, won't recur |
| **EAC** (typical variance) | BAC / CPI | Variance is systemic, will continue |
| **EAC** (SPI & CPI) | AC + (BAC - EV) / (CPI x SPI) | Both schedule and cost trends continue |
| **ETC** (Estimate to Complete) | EAC - AC | How much more to spend |
| **VAC** (Variance at Completion) | BAC - EAC | Expected over/under at end |
| **TCPI** (To-Complete PI, BAC) | (BAC - EV) / (BAC - AC) | Required efficiency to meet BAC |
| **TCPI** (To-Complete PI, EAC) | (BAC - EV) / (EAC - AC) | Required efficiency to meet EAC |

### 5.4 Interpretation Rules
- TCPI > 1: must perform more efficiently than planned to meet target
- TCPI > 1.1: generally considered unachievable; request new EAC
- CPI rarely improves after 20% completion (Christensen's rule)
- SV and SPI converge to zero/one at project end (limited usefulness late in project)

### 5.5 S-Curve Analysis
- Plot PV, EV, AC over time
- PV curve = planned S-curve (baseline)
- Gap between EV and PV = schedule variance (visual)
- Gap between EV and AC = cost variance (visual)
- Healthy project: EV tracks close to PV, AC tracks close to EV

---

## 6. Stakeholder Management

### 6.1 Power/Interest Grid (Mendelow, 1991)
| | Low Interest | High Interest |
|---|---|---|
| **High Power** | Keep Satisfied | Manage Closely (key players) |
| **Low Power** | Monitor (minimum effort) | Keep Informed |

### 6.2 Salience Model (Mitchell, Agle & Wood, 1997)
Three attributes: Power, Legitimacy, Urgency
- Dormant (power only), Discretionary (legitimacy only), Demanding (urgency only)
- Dominant (power + legitimacy), Dangerous (power + urgency), Dependent (legitimacy + urgency)
- Definitive (all three) — highest priority
- Non-stakeholder: none of the three

### 6.3 Engagement Assessment Matrix
Levels: Unaware, Resistant, Neutral, Supportive, Leading
- C = Current position, D = Desired position
- Plan actions to move stakeholders from C to D
- Focus effort on gaps (e.g., move key stakeholder from Resistant to Supportive)

### 6.4 Communication Plan
| Element | Detail |
|---|---|
| Stakeholder/Group | Who receives communication |
| Information need | What they need to know |
| Method/Channel | Email, meeting, report, dashboard |
| Frequency | Daily, weekly, monthly, event-driven |
| Responsible | Who sends/creates |
| Escalation path | When to escalate |

Communication models: sender-receiver, interactive, push, pull

### 6.5 RACI Matrix
| | Responsible | Accountable | Consulted | Informed |
|---|---|---|---|---|
| Activity 1 | Dev Team | PM | Architect | Sponsor |
| Activity 2 | ... | ... | ... | ... |

Rules:
- Exactly ONE Accountable per activity (decision-maker, "the buck stops here")
- At least one Responsible per activity (does the work)
- Consulted: two-way communication before decision
- Informed: one-way communication after decision
- Variations: RASCI (adds Supportive), CAIRO (adds Omitted)

---

## 7. Quality Management

### 7.1 Plan-Do-Check-Act (PDCA / Deming Cycle)
1. **Plan**: identify improvement opportunity, plan change
2. **Do**: implement change on small scale (pilot)
3. **Check**: measure results, compare to expectations
4. **Act**: if successful, standardize; if not, learn and re-plan
- Continuous improvement cycle (kaizen)

### 7.2 Total Quality Management (TQM)
- Organization-wide commitment to quality
- Principles: customer focus, total employee involvement, process-centered, integrated system, strategic/systematic approach, continual improvement, fact-based decision making, communications
- Juran: quality trilogy (planning, control, improvement)
- Crosby: zero defects, quality is free, cost of poor quality (COPQ)

### 7.3 Statistical Process Control (SPC) & Control Charts
- **Control Chart**: UCL (Upper Control Limit), LCL (Lower Control Limit), CL (Center Line/Mean)
  - UCL/LCL = Mean +/- 3 sigma (99.73% of data within limits)
  - Rule of 7: 7 consecutive points on one side of mean = out of control
  - Process in control: random variation within limits (common cause)
  - Process out of control: special cause variation, investigate
- Types: X-bar/R charts (variables), p-chart (proportion defective), c-chart (count of defects)
- Specification limits (customer requirements) vs. control limits (process capability)
- Cp, Cpk (process capability indices): Cpk >= 1.33 is capable; Cpk >= 2.0 is Six Sigma

### 7.4 Pareto Analysis (80/20 Rule)
- Bar chart: defect categories ordered by frequency (descending) + cumulative percentage line
- Focus improvement on vital few (top 20% of causes = 80% of problems)
- Named after Vilfredo Pareto; applied to quality by Juran

### 7.5 Ishikawa (Fishbone / Cause-and-Effect) Diagram
- Categories (6M): Man, Machine, Method, Material, Measurement, Mother Nature (Environment)
- For services: 4P (Policies, Procedures, People, Plant)
- Brainstorm causes for each category; drill down to root cause
- Use with 5 Whys technique for root cause analysis

### 7.6 Root Cause Analysis (RCA)
- 5 Whys: keep asking "why" until root cause found (typically 5 iterations)
- Fault tree analysis (FTA): top-down deductive, AND/OR logic gates
- Failure Mode and Effects Analysis (FMEA): RPN = Severity x Occurrence x Detection
- Corrective action: address root cause, not symptoms

### 7.7 Quality Function Deployment (QFD) — House of Quality
- Matrix translating customer requirements (WHATs) to technical specifications (HOWs)
- Rooms: customer requirements (left), technical measures (top), relationship matrix (center), correlation matrix (roof/triangle), competitive assessment (right), targets (bottom)
- Prioritizes design characteristics based on customer importance

---

## 8. Procurement Management

### 8.1 Make-or-Buy Analysis
- Factors: cost (including TCO), capacity, capability, control, risk, strategic importance, intellectual property
- Break-even analysis: fixed cost + (variable cost x quantity) for make vs. buy
- Core competency test: if it's your core business, make it

### 8.2 Solicitation Documents
| Document | Purpose |
|---|---|
| **RFI** (Request for Information) | Gather info about vendor capabilities; no commitment |
| **RFP** (Request for Proposal) | Detailed proposal requested; evaluated on quality + price |
| **RFQ** (Request for Quotation) | Price quote for well-defined scope; lowest price wins |
| **IFB** (Invitation for Bid) | Formal bid process; sealed bids; price-based selection |

### 8.3 Contract Types (Risk Spectrum)

**Most risk to buyer <-----> Most risk to seller**

| Type | Abbreviation | Risk to Buyer | Risk to Seller | When to use |
|---|---|---|---|---|
| Cost Plus Percentage of Cost | CPPC | Highest | Lowest | Rarely (perverse incentive) |
| Cost Plus Fixed Fee | CPFF | High | Low | R&D, uncertain scope |
| Cost Plus Incentive Fee | CPIF | Medium-High | Medium-Low | Incentivize cost control |
| Cost Plus Award Fee | CPAF | Medium-High | Medium-Low | Subjective performance criteria |
| Time & Materials | T&M | Medium | Medium | Staff augmentation, unclear scope |
| Fixed Price Incentive Fee | FPIF | Medium-Low | Medium-High | Large contracts, share savings |
| Firm Fixed Price | FFP | Lowest | Highest | Well-defined scope, competitive market |

### 8.4 Statement of Work (SOW)
- Describes: deliverables, acceptance criteria, period of performance, place of performance, applicable standards, special requirements
- Types: performance-based (outcomes), detailed (prescriptive), design (specifications)
- Must be clear, complete, concise, and measurable

### 8.5 Procurement Management Plan
- Procurement strategy, contract types, risk allocation
- Selection criteria and weighting
- Procurement timeline and milestones
- Roles and responsibilities (procurement officer, PM, legal)
- Contract administration procedures

---

## 9. Change Management

### 9.1 Integrated Change Control
- All change requests go through formal process
- Impact analysis: scope, schedule, cost, quality, risk, resources
- Only approved changes are implemented
- Configuration management system tracks all versions

### 9.2 Change Request Process
1. Identify change (anyone can request)
2. Document change request (description, rationale, impact)
3. Evaluate impact (triple constraint analysis)
4. Submit to CCB for decision
5. Approve, reject, or defer
6. Implement approved changes
7. Update project documents (baselines, logs)
8. Verify and close

### 9.3 Change Control Board (CCB)
- Cross-functional body: PM, sponsor, key stakeholders, SMEs
- Authority levels defined in project charter/plan
- Tracks all changes in change log
- Emergency changes: may have expedited process with post-hoc review

### 9.4 Configuration Management
- Identification: name and version all deliverables and documents
- Status accounting: track current status/version of each item
- Verification and audit: ensure deliverables match documentation
- Tools: Git (software), document management systems, BIM (construction)

### 9.5 Scope Creep vs. Gold Plating
- **Scope Creep**: unauthorized/uncontrolled changes to scope (added requirements without formal approval); caused by poor requirements, weak change control
- **Gold Plating**: adding extra features/functionality not requested by customer; team or PM initiative; wastes resources, may introduce risk, not necessarily valued by customer
- Both are to be avoided; all changes go through change control

---

## 10. Team Management

### 10.1 Tuckman's Stages (1965, +1977)
1. **Forming**: team assembles, polite, orientation, dependent on leader, unclear roles
2. **Storming**: conflict emerges, competing ideas, power struggles, some may resist
3. **Norming**: resolution, establish norms, trust builds, cohesion develops, roles clarified
4. **Performing**: high performance, autonomous, focused on goals, flexible, effective
5. **Adjourning** (1977): dissolution, celebrate success, transition, possible grief

PM role shifts: Directing -> Coaching -> Facilitating -> Delegating -> Supporting

### 10.2 Servant Leadership (Greenleaf, 1970)
- Leader serves the team; focus on growth and well-being of people
- Characteristics: listening, empathy, healing, awareness, persuasion, conceptualization, foresight, stewardship, commitment to growth, building community
- Central to Scrum Master role
- Contrast with command-and-control (traditional PM)

### 10.3 Conflict Resolution — Thomas-Kilmann Model
| Mode | Assertiveness | Cooperativeness | When to use |
|---|---|---|---|
| **Competing** (Forcing) | High | Low | Emergency, unpopular decisions |
| **Collaborating** (Problem-solving) | High | High | Important issues, win-win possible |
| **Compromising** | Medium | Medium | Moderate importance, time pressure |
| **Avoiding** (Withdrawing) | Low | Low | Trivial issue, cooling-off needed |
| **Accommodating** (Smoothing) | Low | High | Relationship > issue, build goodwill |

Best default: Collaborating (win-win) when time permits

### 10.4 Motivation Theories
- **Maslow**: hierarchy of needs (physiological -> safety -> social -> esteem -> self-actualization)
- **Herzberg**: two-factor (hygiene factors prevent dissatisfaction; motivators create satisfaction — achievement, recognition, work itself, responsibility, growth)
- **McGregor**: Theory X (people are lazy, need control) vs. Theory Y (people are self-motivated, seek responsibility)
- **McClelland**: needs for achievement, affiliation, power
- **Vroom**: expectancy theory (motivation = expectancy x instrumentality x valence)
- **Hackman & Oldham**: job characteristics model (skill variety, task identity, task significance, autonomy, feedback)
- **Deci & Ryan**: self-determination theory (autonomy, competence, relatedness) — intrinsic motivation

### 10.5 Virtual Team Management
- Challenges: time zones, cultural differences, communication barriers, trust building, isolation
- Best practices: over-communicate, establish working agreements, regular video calls, async-first documentation, overlapping hours for sync, build social connections, clear escalation paths
- Tools: Slack/Teams, video conferencing, shared documents, project management tools, virtual whiteboards

---

## 11. Construction Project Management (Griffin House Relevant)

### 11.1 CEDIA 7-Phase Smart Home Design (CEDIA = Custom Electronic Design and Installation Association)
1. **Needs Analysis**: client interview, lifestyle questionnaire, budget range, site survey
2. **Preliminary Design**: concept drawings, technology selection, preliminary budget
3. **Detailed Design**: engineered drawings, specifications, cable schedules, rack layouts, final pricing
4. **Pre-Construction**: procurement, lead time management, contractor coordination, cable pathway planning
5. **Rough-In**: cable installation, conduit, back-boxes, structural modifications (before walls close)
6. **Trim-Out**: device installation, termination, rack building, equipment mounting
7. **Commissioning**: programming, testing, calibration, client training, documentation handover, punch list

### 11.2 Bill of Quantities (BOQ)
- Itemized list of materials, parts, labor for construction project
- Standard Method of Measurement (SMM7, NRM for UK)
- Sections: preliminaries, measured works, provisional sums, prime cost sums, contingencies
- Used for: tendering, cost control, progress payments, variation valuation
- Provisional sums: undefined work; adjusted when scope is clear
- Prime cost sums: specialist work; adjusted to actual cost + contractor's profit

### 11.3 Variation Orders (Change Orders)
- Formal instruction to change scope, specification, or timing
- Must be valued before or promptly after execution
- Valuation methods: BOQ rates, fair rates, daywork rates
- Contractor entitled to extension of time + additional payment if variation affects critical path
- Disputes: follow contract dispute resolution mechanism

### 11.4 Progress Certificates & Payment
- Interim/progress certificates: issued monthly by contract administrator
- Based on: measured work completed, materials on site, variations, fluctuations
- **Retention**: typically 5% withheld (reduced to 2.5% at practical completion, released after defects liability period)
- Payment notice -> pay less notice -> payment due date (per contract terms)
- Final account: agreed after defects liability period

### 11.5 Practical Completion & Defects Liability
- **Practical Completion**: building is fit for occupation/use; minor defects may exist (snagging list); triggers: retention reduction, end of LD liability, start of defects period
- **Defects Liability Period (DLP)**: typically 6-12 months post-completion; contractor must rectify defects notified during this period at own cost
- **Final Certificate**: issued after DLP, final account agreed, all defects rectified
- **Making Good**: contractor's obligation to fix defects during DLP

### 11.6 Liquidated Damages (LDs)
- Pre-agreed damages for late completion (e.g., $X per day/week)
- Must be genuine pre-estimate of loss (not a penalty — penalty clauses are unenforceable in common law)
- Capped at a reasonable amount
- Contractor's only financial liability for delay (unless otherwise stated)
- Extension of time mechanism protects contractor from LD for employer-caused delays

### 11.7 Standard Contracts
- **JCT (Joint Contracts Tribunal)**: widely used in UK/HK; variants: Minor Works, Intermediate, Standard, Design & Build
- **NEC (New Engineering Contract)**: collaborative, project management-focused; NEC4 current; 6 core clauses + options A-F (pricing); early warning mechanism, compensation events
- **FIDIC**: international construction (Red Book = employer-designed, Yellow = contractor-designed, Silver = EPC/turnkey)
- HK-specific: Government of HKSAR General Conditions of Contract (GCC), HKIA Standard Form

### 11.8 Construction Schedule Management
- **Programme (UK/HK term)**: master programme, detailed programme, look-ahead (3-week rolling)
- **Last Planner System (LPS)**: pull planning, make-ready planning, weekly work planning, learning (PPC — Percent Plan Complete)
- **Delay analysis methods**: as-planned vs. as-built, impacted as-planned, collapsed as-built, time impact analysis (TIA), windows analysis
- **Float ownership**: contractor's float vs. project float (contract-dependent)

---

## 12. Software Project Management

### 12.1 CI/CD Pipeline Management
- **Continuous Integration**: merge code frequently (at least daily), automated build + test on every commit
- **Continuous Delivery**: every commit is potentially releasable; manual gate to production
- **Continuous Deployment**: every passing commit goes to production automatically
- Pipeline stages: lint -> unit test -> build -> integration test -> security scan -> staging deploy -> smoke test -> production deploy
- Branch strategies: GitFlow, GitHub Flow, trunk-based development
- Feature flags: decouple deployment from release
- Rollback strategy: blue-green, canary, rolling deployment
- Metrics: deployment frequency, lead time for changes, change failure rate, MTTR (DORA metrics)

### 12.2 Sprint Planning & Backlog Grooming
- **Backlog refinement (grooming)**: ongoing activity, ~10% of Sprint capacity
  - Break epics into user stories, acceptance criteria, estimate, prioritize
  - INVEST criteria: Independent, Negotiable, Valuable, Estimable, Small, Testable
  - User story format: "As a [persona], I want [feature] so that [benefit]"
- **Sprint Planning**: select from refined backlog; define Sprint Goal; create Sprint Backlog (user stories + tasks)
  - Capacity planning: team velocity, individual availability, holidays
  - Don't over-commit; leave buffer for unplanned work (~20%)

### 12.3 Technical Debt Management
- **Types**: deliberate/prudent ("ship now, refactor later"), deliberate/reckless ("no time for design"), inadvertent/prudent ("now we know how we should have done it"), inadvertent/reckless ("what's layering?") — Fowler's quadrant
- **Tracking**: tag tech debt items in backlog, estimate cost to fix, estimate cost of not fixing (interest)
- **Strategy**: allocate ~15-20% of Sprint capacity to tech debt; boy scout rule ("leave code better than you found it"); refactoring sprints (controversial)
- **Metrics**: code coverage trends, cyclomatic complexity, dependency freshness, build time, defect density

### 12.4 Incident Management (ITIL)
- **Severity levels**: S1 (critical/outage), S2 (major degradation), S3 (minor), S4 (cosmetic)
- **Process**: detect -> triage -> communicate -> mitigate -> resolve -> post-mortem
- **Incident Commander (IC)**: single point of coordination during incident
- **Communication**: status page, stakeholder updates at defined intervals
- **Escalation**: time-based (S1: 15min to VP, 30min to CTO), functional (subject matter experts)

### 12.5 SLA / SLO / SLI (Google SRE model)
- **SLI** (Service Level Indicator): quantitative measure of service (e.g., latency p99, error rate, availability)
- **SLO** (Service Level Objective): target value for SLI (e.g., 99.9% availability per month)
- **SLA** (Service Level Agreement): contract with consequences if SLO is breached (e.g., service credits)
- **Error budget**: 1 - SLO (e.g., 0.1% = ~43 min/month downtime allowed)
- Error budget policy: if budget is exhausted, freeze feature releases, focus on reliability

### 12.6 Blameless Post-Mortems
- Conducted after every significant incident (S1/S2)
- Structure: timeline, impact, root cause(s), contributing factors, what went well, action items
- **Blameless**: focus on systemic causes, not individual blame; humans make errors, systems should be resilient
- Action items: SMART (specific, measurable, assignable, relevant, time-bound); track to completion
- Share widely: organizational learning, prevent recurrence
- Template: Google SRE post-mortem template is industry standard

---

## 13. Professional Certifications

### 13.1 PMP (Project Management Professional) — PMI
- Prerequisites: 36 months PM experience (with degree) or 60 months (without), 35 hours PM education
- Exam: 180 questions, 230 minutes; predictive (waterfall), agile, hybrid
- PMBOK Guide is primary reference but exam is now ~50% agile/hybrid
- Maintains: 60 PDUs per 3-year cycle
- Gold standard for PM certification globally

### 13.2 PRINCE2 (Practitioner & Foundation)
- Foundation: no prerequisites, multiple-choice exam
- Practitioner: Foundation required, open-book scenario-based exam
- UK government standard; widely recognized in UK, Europe, Australia, HK
- Focuses on process, not tools or techniques

### 13.3 CSM (Certified ScrumMaster) — Scrum Alliance
- 2-day course with Certified Scrum Trainer (CST)
- Online exam: 50 questions, 60 minutes, 74% pass rate
- Renewal: every 2 years, 20 SEUs (Scrum Education Units)
- Demonstrates Scrum framework knowledge (not mastery)

### 13.4 PSM (Professional Scrum Master) — Scrum.org
- PSM I: no course required, online assessment, 80 questions in 60 minutes, 85% pass
- PSM II: advanced, scenario-based
- PSM III: expert level, essay + case study
- Lifetime certification (no renewal); considered more rigorous than CSM

### 13.5 PMI-ACP (Agile Certified Practitioner)
- Covers: Scrum, Kanban, Lean, XP, TDD, and other agile approaches
- Prerequisites: 2000 hours agile project experience + 1500 hours general PM + 21 hours agile training
- Exam: 120 questions, 180 minutes
- Broader than CSM/PSM — covers multiple agile methodologies

### 13.6 CAPM (Certified Associate in Project Management) — PMI
- Entry-level PMI certification
- Prerequisites: secondary education + 23 hours PM education
- Exam: 150 questions, 180 minutes
- Good stepping stone to PMP

---

## 14. Tools

### 14.1 Jira (Atlassian)
- Industry standard for agile teams; Scrum boards, Kanban boards
- Epics -> Stories -> Sub-tasks hierarchy
- JQL (Jira Query Language) for advanced filtering
- Integrations: Confluence, Bitbucket, Slack, GitHub
- Strengths: powerful workflow customization, reporting (velocity, burndown, CFD)
- Weaknesses: complex setup, steep learning curve, can become bloated

### 14.2 Asana
- Task management with projects, sections, custom fields
- Timeline view (Gantt-like), boards, lists, calendar
- Workload management, goals, portfolios
- Strengths: intuitive UI, good for cross-functional teams
- Best for: marketing, operations, general business PM

### 14.3 Monday.com
- Work OS: highly customizable boards with column types
- Automations, integrations, dashboards
- Strengths: visual, easy to customize, low barrier to entry
- Limitations: agile features less mature than Jira

### 14.4 Linear
- Modern issue tracker designed for software teams
- Cycles (Sprints), projects, roadmap, triage
- Keyboard-first UX, fast performance, opinionated workflow
- Git integration (GitHub, GitLab), Slack integration
- Growing fast; preferred by startups and engineering-focused teams

### 14.5 Microsoft Project
- Traditional scheduling: Gantt, network diagram, resource allocation
- Critical path calculation, resource leveling, baseline tracking
- EVM reports built-in
- Strengths: powerful for waterfall/predictive projects
- On-premise or Project Online (cloud)

### 14.6 Primavera P6 (Oracle)
- Enterprise project portfolio management
- Industry standard for construction, engineering, oil & gas
- Advanced scheduling: resource loading, multiple calendars, multiple baselines
- Risk analysis integration (Primavera Risk Analysis / Pertmaster)
- WBS, activity codes, global/project-level resources
- Earned value, cash flow, S-curves

### 14.7 Notion
- All-in-one workspace: docs, databases, wikis, project tracking
- Flexible: can build custom PM system with databases, relations, rollups
- Strengths: documentation + PM in one place, templates, collaboration
- Limitations: not purpose-built for PM, no native Gantt or resource management

---

## 15. Key Textbooks & References

### 15.1 PMBOK Guide, 7th Edition (PMI, 2021)
- Shift from process-based to principle-based
- 12 principles, 8 performance domains
- Companion: Process Groups Practice Guide (retains traditional process-based approach)
- Essential for PMP exam and foundational PM knowledge

### 15.2 Kerzner — Project Management: A Systems Approach (13th ed)
- Comprehensive academic text; 1000+ pages
- Covers: organizational structures, planning, scheduling, cost, risk, quality, leadership, modern developments
- Case studies and exercises
- Graduate-level reference for PM programs

### 15.3 Schwaber & Sutherland — The Scrum Guide (2020)
- Definitive Scrum reference (13 pages)
- Free at scrumguides.org
- Defines roles, events, artifacts, rules
- 2020 update: leaner, more inclusive language, emphasis on "commitments" per artifact

### 15.4 Goldratt — Critical Chain (1997)
- Theory of Constraints (TOC) applied to project management
- Student syndrome (procrastination), Parkinson's law (work expands to fill time), multi-tasking inefficiency
- Critical chain = critical path + resource constraints
- Buffer management: project buffer (end), feeding buffers (non-critical chain merges), resource buffers
- 50% estimates + buffers instead of 90% estimates with hidden safety

### 15.5 DeMarco & Lister — Peopleware (3rd ed, 2013)
- Software development is a human activity, not a technical one
- Topics: office environment, teams ("jelled teams"), management style, hiring, turnover, organizational learning
- Key insights: flow state needs 15 min uninterrupted; open offices destroy productivity; overtime is counterproductive long-term
- Required reading for anyone managing knowledge workers

### 15.6 Brooks — The Mythical Man-Month (1975, Anniversary ed 1995)
- "Adding manpower to a late software project makes it later" (Brooks's Law)
- Communication overhead: n(n-1)/2 channels for n people
- Second-system effect: tendency to over-engineer the follow-up
- Surgical team model (chief programmer team)
- "No Silver Bullet": no single technique yields 10x productivity
- Conceptual integrity is the most important consideration in system design
- Still relevant 50 years later; foundational text for software engineering management

### 15.7 Additional References
- **Reinertsen** — The Principles of Product Development Flow: quantifying cost of delay, batch size, WIP, queuing theory
- **Cohn** — Agile Estimating and Planning: user stories, estimation, velocity, release planning
- **Anderson** — Kanban: Successful Evolutionary Change: definitive Kanban text
- **Leffingwell** — SAFe Reference Guide: for scaled agile implementations
- **Highsmith** — Agile Project Management: creating innovative products
- **Womack & Jones** — Lean Thinking: value stream, waste elimination, flow, pull, perfection
- **Deming** — Out of the Crisis: SPC, 14 points, system of profound knowledge

---

## Quick Reference: Common Formulas

```
EVM:
  SV = EV - PV          CV = EV - AC
  SPI = EV / PV         CPI = EV / AC
  EAC = BAC / CPI       (typical)
  EAC = AC + BAC - EV   (atypical)
  EAC = AC + (BAC-EV)/(CPI*SPI)  (both factors)
  ETC = EAC - AC
  VAC = BAC - EAC
  TCPI = (BAC-EV)/(BAC-AC)  or  (BAC-EV)/(EAC-AC)

PERT:
  tE = (O + 4M + P) / 6
  sigma = (P - O) / 6
  variance = sigma^2

Communication channels = n(n-1)/2

Float = LS - ES = LF - EF

Crash cost slope = (Crash Cost - Normal Cost) / (Normal Duration - Crash Duration)

Little's Law: Lead Time = WIP / Throughput

Process Capability: Cpk = min((USL - mean) / 3sigma, (mean - LSL) / 3sigma)

EMV = Probability x Impact (sum for contingency reserve)
```

---

## Applying This Knowledge

### For Software Projects (FlightOps, Entsuki, SmartHome)
- Use Scrum with 2-week Sprints, Kanban for ops/maintenance
- Sprint velocity for planning, story points for estimation
- CI/CD pipeline as non-negotiable
- Tech debt budget: 15-20% per Sprint
- Blameless post-mortems for incidents
- DORA metrics for DevOps maturity

### For Construction (Griffin House)
- CEDIA 7-phase for smart home scope
- BOQ-based cost control with progress certificates
- Variation order process for scope changes
- LD clause for contractor accountability
- Programme management with look-ahead scheduling
- Retention mechanism for quality assurance

### For All Projects
- Risk register from day one; review weekly
- EVM for objective progress measurement (if budget > $100K)
- Stakeholder analysis and communication plan upfront
- Change control process established in project charter
- RACI for clear accountability
- Lessons learned captured continuously, not just at close
