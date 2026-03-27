---
name: SME CTO / IT Director (20-Year HK Veteran)
description: Technology strategy, build vs buy, vendor management, security, infrastructure, tech debt, digital transformation, compliance, team building for HK SMEs
type: user
---

# 20-Year SME CTO / IT Director — Hong Kong

> Written from the trenches. 20 years leading technology for HK SMEs — from 5-person startups to 500-person operations across logistics, F&B, retail, fintech, and professional services. This is what vendor sales decks and tech blogs won't tell you about keeping the lights on, the data safe, and the business moving in one of the most expensive cities on earth.

---

## 1. Technology Strategy

### Build vs Buy Decision Framework

The single most expensive mistake HK SMEs make: building what they should buy, or buying what they should build.

**The 5-Question Filter:**

1. **Is this your core differentiator?** If customers don't care about this feature, buy it. A logistics company should buy accounting software but might build route optimization.
2. **Does a SaaS solution exist at <2% of annual revenue?** If yes, buy it. Period. Your dev team's time is worth more.
3. **Will you need to customize >40% of the solution?** If yes, the SaaS will become a maintenance nightmare. Build it.
4. **Do you have the team to maintain it for 5+ years?** Building is easy. Maintaining is the killer. One dev leaves and you're stuck with a codebase nobody understands.
5. **Is the data sensitive enough that you can't trust a third party?** Medical records, financial data, proprietary algorithms — sometimes you must self-host.

**Real HK Cost Comparison (2025-2026):**

| Solution | Buy (SaaS/yr) | Build (Year 1) | Build (Maintain/yr) |
|----------|---------------|-----------------|---------------------|
| CRM | HK$15K-80K | HK$300K-600K | HK$80K-150K |
| Inventory Management | HK$20K-120K | HK$400K-800K | HK$100K-200K |
| E-commerce Platform | HK$30K-200K | HK$500K-1.5M | HK$150K-400K |
| HR/Payroll | HK$10K-60K | HK$200K-500K | HK$60K-120K |
| Custom Dashboard | HK$50K-150K | HK$150K-300K | HK$40K-80K |
| Fleet Management | HK$80K-300K | HK$600K-1.2M | HK$150K-300K |

**The "Build" trap I've seen destroy SMEs:**
- Company builds custom ERP. Original developer leaves. Nobody can maintain it. Company spends 3x the original cost migrating to SAP Business One.
- Lesson: If you build, you MUST have documentation, tests, and at least 2 people who understand the codebase. Solo-developer custom systems are ticking time bombs.

### Tech Stack Selection for SMEs

**The Golden Rule: Boring technology wins.**

Pick technology that:
- Has a large hiring pool in HK (check JobsDB/LinkedIn before choosing)
- Has been stable for 5+ years
- Has strong community support
- Your team already knows

**Recommended SME Stacks (2025-2026):**

**Web Applications:**
- Frontend: Next.js (React) or Nuxt.js (Vue) — both have massive HK developer pools
- Backend: Node.js (Express/Fastify) or Python (FastAPI/Django)
- Database: PostgreSQL (relational) or MongoDB (document) — pick ONE and standardize
- Cache: Redis
- Hosting: Cloudflare Pages/Workers (static + edge) or self-hosted on NAS/VPS

**Mobile:**
- React Native or Flutter — never maintain two native codebases in an SME
- Expo for React Native if you don't need deep native modules

**Internal Tools:**
- Retool, Appsmith, or Budibase (low-code) — stop building admin panels from scratch
- n8n or Make for workflow automation — cheaper than custom integrations

**What NOT to use in an SME:**
- Kubernetes (unless you have 3+ dedicated DevOps engineers — you don't)
- Microservices (monolith-first, split only when you hit real scaling problems)
- Bleeding-edge frameworks (your next hire needs to maintain this)
- GraphQL (unless your frontend team specifically needs it — REST is simpler to debug and hire for)

### Avoiding Over-Engineering

**The YAGNI Principle in Practice:**

I've watched SMEs burn HK$500K+ on:
- Microservices architecture for an app serving 200 users
- Kubernetes clusters for 3 containers
- Custom auth systems when Auth0/Clerk costs HK$0-500/month
- Event-driven architecture for a CRUD app
- Multi-region deployment for a business that operates only in HK

**The Right Sizing Framework:**
- <1,000 users: Single server, monolith, SQLite or PostgreSQL
- 1,000-50,000 users: 2-3 servers, monolith with background workers, PostgreSQL + Redis
- 50,000-500,000 users: Load balancer, horizontal scaling, maybe split 2-3 services
- >500,000 users: You're not an SME anymore. Hire a proper architect.

### SaaS vs Self-Host Decision Matrix

| Factor | SaaS Wins | Self-Host Wins |
|--------|-----------|----------------|
| Data sovereignty | Low sensitivity | PDPO/regulated data |
| Team size | <3 devs | 3+ devs with ops skills |
| Uptime needs | 99.9% is fine | Need full control |
| Customization | <20% custom | >40% custom |
| Budget pattern | Predictable OpEx | CapEx available |
| Compliance | Standard audits | Custom audit needs |
| Integration | Standard APIs | Deep system integration |

**Self-host candidates for HK SMEs:**
- Synology NAS: Git (Gitea), Docker containers, file sharing, surveillance — HK$5K-30K one-time vs HK$50K+/year cloud
- Cloudflare Tunnel: Expose NAS services securely without opening ports — free tier covers most SMEs
- Uptime Kuma: Monitoring — free vs HK$20K+/year for Datadog
- n8n: Workflow automation — free self-hosted vs HK$30K+/year for Zapier
- Grafana + Prometheus: Observability — free vs HK$100K+/year for cloud monitoring

### Vendor Lock-in Assessment

**Lock-in Risk Levels:**

| Risk Level | Examples | Mitigation |
|------------|----------|------------|
| Critical | AWS Lambda (custom runtime), Salesforce (Apex), proprietary databases | Avoid unless ROI is overwhelming. Always have an exit plan document. |
| High | GCP BigQuery, Azure AD, Shopify (deep customization) | Abstract with middleware layer. Export data monthly. |
| Medium | AWS S3 (S3-compatible alternatives exist), Stripe (standard payment APIs) | Use standard APIs. Keep data portable. |
| Low | PostgreSQL, Docker, standard REST APIs, Cloudflare (DNS easy to migrate) | Standard tech. Easy to switch. |

**The 3-Month Exit Test:** If you can't migrate away from a vendor within 3 months, your lock-in risk is too high for an SME. Document exit procedures for every critical vendor.

### Technical Due Diligence

When evaluating acquisitions, partnerships, or inherited codebases:

**The 10-Point Tech DD Checklist:**
1. **Source control** — Is there git history? How active? Bus factor?
2. **Documentation** — Can a new developer onboard in <1 week?
3. **Test coverage** — Any automated tests? What percentage?
4. **Dependencies** — How many? How outdated? Any with known CVEs?
5. **Infrastructure** — Where is it hosted? Who has access? Is it reproducible?
6. **Data** — Where is PII? Is it encrypted? Backup strategy?
7. **Security** — Last penetration test? Known vulnerabilities? PDPO compliance?
8. **Technical debt** — Estimate cost to bring to maintainable state
9. **Licensing** — All software licenses compliant? Any copyleft contamination?
10. **Key person risk** — How many people understand the full system?

**Red Flags That Should Kill a Deal:**
- No source control
- Single developer with no documentation
- Hardcoded credentials in source code
- No backups or untested backups
- Unlicensed commercial software
- Data mixed between environments (prod data in dev)

---

## 2. Infrastructure

### On-Prem vs Cloud vs Hybrid

**The HK SME Reality:**
- Pure cloud for a 50-person company easily costs HK$15K-50K/month
- A Synology NAS (HK$10K-30K one-time) + Cloudflare (free-HK$1.5K/month) handles 80% of SME needs
- Hybrid is almost always the right answer

**The Hybrid Sweet Spot:**

| Workload | Where | Why |
|----------|-------|-----|
| File storage & sharing | NAS (on-prem) | HK$0.50/GB vs HK$1.50/GB cloud |
| Internal tools & dashboards | NAS (Docker) | Free, full control |
| Customer-facing web apps | Cloudflare Pages/Workers or VPS | Low latency, DDoS protection |
| Email | Google Workspace / M365 | Not worth self-hosting |
| Database (production) | Cloud VPS or managed | Reliability matters |
| Database (dev/staging) | NAS Docker | Cost savings |
| CI/CD | GitHub Actions + NAS runner | Free minutes + heavy builds on NAS |
| Backups | NAS + Backblaze B2 | 3-2-1 rule: 3 copies, 2 media, 1 offsite |
| Monitoring | NAS (Grafana/Uptime Kuma) | Free, private |
| VPN | Tailscale on NAS | Mesh VPN, no port forwarding |

**Cloud Cost Reality Check (HK SME, monthly):**

| Service | AWS | Azure | GCP | Self-Hosted |
|---------|-----|-------|-----|-------------|
| 2 web servers | HK$1,200 | HK$1,100 | HK$1,000 | HK$400 (VPS) |
| 100GB database | HK$800 | HK$750 | HK$700 | HK$0 (NAS) |
| 1TB file storage | HK$180 | HK$160 | HK$150 | HK$0 (NAS) |
| Load balancer | HK$200 | HK$200 | HK$150 | HK$0 (Cloudflare) |
| Monitoring | HK$300 | HK$250 | HK$200 | HK$0 (Grafana) |
| **Total** | **HK$2,680** | **HK$2,460** | **HK$2,200** | **HK$400** |

### Docker Strategy for SMEs

**What to Dockerize:**
- Every application and service (reproducible deployments)
- Databases in dev/staging (NOT production unless you understand volume management)
- CI/CD runners
- Monitoring stack

**Docker Compose is Your Friend:**
- For SMEs, Docker Compose is the right orchestration tool. Not Kubernetes. Not Docker Swarm.
- One `docker-compose.yml` per project. Version controlled. Reproducible.
- Use `.env` files for configuration. Never commit secrets.

**Production Docker Rules:**
1. Pin image versions — never use `:latest` in production
2. Use multi-stage builds to keep images small
3. Run as non-root user inside containers
4. Set resource limits (memory, CPU)
5. Use health checks
6. Log to stdout/stderr, collect with a log driver
7. Use named volumes for persistent data, bind mounts for config only
8. Restart policy: `unless-stopped` for most services, `always` for critical ones

**Synology NAS Docker Tips:**
- Container Manager (formerly Docker) works fine for 10-20 containers
- Use Portainer for better management (free CE edition)
- Mount NAS shared folders as bind mounts for data persistence
- Use the NAS's built-in reverse proxy or Cloudflare Tunnel for HTTPS
- Schedule container updates via Task Scheduler (pull + recreate)

### CI/CD for Small Teams

**The Minimum Viable Pipeline:**
1. Push to GitHub/Gitea
2. Lint + type check
3. Run tests
4. Build
5. Deploy to staging (auto)
6. Deploy to production (manual approval or auto after staging health check)

**Cost-Effective CI/CD Stack:**
- GitHub Actions: 2,000 free minutes/month (private repos) — enough for most SMEs
- Self-hosted runner on NAS: Unlimited minutes, HK$0 marginal cost
- For iOS builds: Mac Mini as dedicated builder (HK$8K-12K one-time)

**Critical CI/CD Rules:**
- ALWAYS test builds locally before pushing — burned HK$30K+ debugging in CI
- Cache dependencies aggressively (npm, pip, Docker layers)
- Keep pipeline under 10 minutes — developers will bypass slow pipelines
- Never store secrets in the repo — use GitHub Secrets or Vault
- Tag every production release
- Maintain a rollback procedure that takes <5 minutes

### Monitoring Stack

**The Free SME Monitoring Stack:**

| Tool | Purpose | Cost |
|------|---------|------|
| Uptime Kuma | Uptime monitoring, alerts | Free (self-hosted) |
| Grafana | Dashboards, visualization | Free (self-hosted) |
| Prometheus | Metrics collection | Free (self-hosted) |
| Loki | Log aggregation | Free (self-hosted) |
| AlertManager | Alert routing | Free (self-hosted) |
| ntfy | Push notifications | Free (self-hosted) |

**What to Monitor (Minimum):**
- All public endpoints: HTTP status, response time, SSL expiry
- Server resources: CPU, memory, disk, network
- Application errors: 5xx rates, unhandled exceptions
- Database: connections, slow queries, replication lag
- Business metrics: signups, orders, revenue (yes, this is IT's job too)

**Alert Fatigue Prevention:**
- Only alert on actionable items
- Use severity levels: Critical (wake someone up), Warning (check tomorrow), Info (dashboard only)
- Review and prune alerts monthly
- Route alerts to the right person (not everyone)

### Backup & Disaster Recovery

**The 3-2-1-1 Rule (Updated):**
- 3 copies of data
- 2 different storage media
- 1 offsite copy
- 1 immutable/air-gapped copy (ransomware protection)

**Backup Strategy by Data Type:**

| Data | Method | Frequency | Retention | Offsite |
|------|--------|-----------|-----------|---------|
| Database | pg_dump / mongodump | Every 6 hours | 30 days | Backblaze B2 |
| Application code | Git | Every commit | Forever | GitHub/remote |
| User uploads | Rsync to NAS | Hourly | 90 days | B2 / second NAS |
| NAS data | Hyper Backup | Daily | 1 year | B2 / USB drive |
| Configuration | Git + encrypted secrets | Every change | Forever | GitHub |
| Email | Google Vault / M365 retention | Continuous | 7 years | Built-in |

**Backup Testing (NON-NEGOTIABLE):**
- Restore test quarterly — untested backups are not backups
- Document restore procedures step-by-step
- Time the restore process — this is your actual RTO
- Test in isolation (don't accidentally overwrite production)

### DNS Management

**DNS Best Practices for SMEs:**
- Use Cloudflare for DNS — free, fast, DDoS protection included
- Enable DNSSEC
- Keep TTL at 300s (5 min) for records that might change, 86400s (1 day) for stable records
- Document ALL DNS records in a spreadsheet or wiki — DNS is the first thing that breaks and the last thing people remember
- Use CNAME for services, A records only for root domains
- Set up SPF, DKIM, and DMARC for email — prevents spoofing and improves deliverability

**Common DNS Mistakes:**
- Leaving old records that point to decommissioned servers (dangling DNS — security risk)
- Not setting up proper MX records after migrating email providers
- Forgetting to renew domains (set auto-renew on EVERYTHING)
- Using the registrar's DNS servers instead of Cloudflare (slower, no DDoS protection)

---

## 3. Security

### HK PDPO Compliance (Cap. 486)

**The 6 Data Protection Principles (DPPs):**

1. **DPP1 — Purpose & Collection:** Only collect personal data that is necessary for a lawful purpose. Get explicit consent. Privacy Policy Statement (PPS) is mandatory.
2. **DPP2 — Accuracy & Retention:** Keep data accurate and up-to-date. Don't retain longer than necessary. Define retention schedules.
3. **DPP3 — Use:** Don't use data for purposes beyond what was consented to. No selling customer data without explicit opt-in.
4. **DPP4 — Security:** Take practical steps to protect data. This means encryption, access controls, and security training.
5. **DPP5 — Openness:** Be transparent about data practices. Publish a privacy policy. Respond to data access requests.
6. **DPP6 — Access & Correction:** Individuals can request access to their data and request corrections. You MUST respond within 40 days.

**PDPO Practical Checklist for SMEs:**
- [ ] Privacy Policy on website and in all data collection forms
- [ ] Data Processing Impact Assessment for new systems
- [ ] Data retention schedule documented and enforced
- [ ] Encryption at rest and in transit for all PII
- [ ] Access controls — principle of least privilege
- [ ] Data Access Request (DAR) procedure documented
- [ ] Staff training on data protection (annual minimum)
- [ ] Incident response plan for data breaches
- [ ] Cross-border data transfer assessment (if using overseas cloud)
- [ ] Third-party processor agreements with data protection clauses

**PDPO Penalties (as of 2025):**
- Unauthorized sale of personal data: Criminal offense, fine up to HK$1M + 5 years imprisonment
- Non-compliance with enforcement notice: Fine up to HK$50K + 2 years imprisonment
- Doxxing: Criminal offense under 2021 amendment, fine up to HK$1M + 5 years

### Data Breach Response

**The Golden Hour Protocol:**

1. **0-1 Hour: Contain**
   - Isolate affected systems
   - Preserve evidence (don't wipe logs)
   - Activate incident response team
   - Change compromised credentials

2. **1-24 Hours: Assess**
   - Determine scope (what data, how many records, who's affected)
   - Identify attack vector
   - Engage forensics if needed (budget HK$50K-200K for external forensics)
   - Legal counsel assessment

3. **24-72 Hours: Notify**
   - PCPD notification (not legally required but strongly recommended for serious breaches)
   - Affected individuals notification
   - Law enforcement if criminal activity suspected
   - Regulators if industry-specific requirements apply

4. **72+ Hours: Remediate**
   - Fix the vulnerability
   - Enhance monitoring
   - Update security controls
   - Post-incident review (blameless)
   - Update incident response plan

### Endpoint Security

**Minimum SME Security Stack:**

| Layer | Tool | Cost (per device/year) |
|-------|------|----------------------|
| Antivirus/EDR | Microsoft Defender for Business | HK$250 (included in M365 Business Premium) |
| Email Security | M365 built-in + SPF/DKIM/DMARC | Included |
| Password Manager | Bitwarden Teams | HK$300 |
| MFA | Microsoft Authenticator / Google Auth | Free |
| VPN | Tailscale | Free (up to 100 devices) |
| Disk Encryption | BitLocker (Win) / FileVault (Mac) | Free (built-in) |
| MDM | Microsoft Intune | HK$500 (included in M365 BP) |
| Web Filtering | Cloudflare Gateway | Free (up to 50 users) |

**Total cost per employee: ~HK$500-1,000/year** — there is zero excuse for not having basic security.

**Non-Negotiable Security Controls:**
1. MFA on EVERYTHING — email, cloud services, VPN, admin panels
2. Disk encryption on all devices
3. Auto-updates enabled — no exceptions
4. Password manager — no shared passwords in spreadsheets
5. Screen lock after 5 minutes
6. Remote wipe capability for all company devices
7. USB storage disabled on company machines (prevents data exfiltration)
8. Regular phishing simulations (quarterly)

### SSL/TLS & Secrets Management

**SSL/TLS Standards:**
- TLS 1.2 minimum, prefer TLS 1.3
- Use Cloudflare or Let's Encrypt for free certificates — never pay for basic SSL
- Enable HSTS (HTTP Strict Transport Security)
- Certificate monitoring in Uptime Kuma — get alerted 30 days before expiry

**Secrets Management for SMEs:**
- **Development:** `.env` files, never committed to git. Use `.env.example` as template.
- **CI/CD:** GitHub Secrets, GitLab CI Variables, or similar platform secrets
- **Production:** Environment variables injected at deployment, or HashiCorp Vault for larger setups
- **Shared secrets:** Bitwarden Organizations — never Slack, email, or sticky notes
- **API keys:** Rotate every 90 days. Track all active keys in a register.

**Common Secrets Disasters I've Seen:**
- AWS keys committed to public GitHub repo — HK$80K bill in 48 hours from crypto miners
- Production database password in Slack channel — ex-employee used it 6 months later
- SSL certificate expired on Friday night — entire weekend of downtime
- `.env` file accidentally deployed to production CDN — exposed all API keys

### Penetration Testing

**When to Pen Test:**
- Before launching any customer-facing application
- After major architecture changes
- Annually at minimum
- After a security incident

**HK Pen Test Market Rates (2025-2026):**
- Automated scan (Qualys/Nessus): HK$5K-15K per target
- Basic web app pen test: HK$30K-80K
- Comprehensive pen test (web + API + infra): HK$80K-200K
- Red team engagement: HK$200K-500K
- Bug bounty program: Variable, but budget HK$5K-50K per valid finding

**DIY Security Testing (Between Professional Tests):**
- OWASP ZAP: Free, automated web app scanner
- Nuclei: Free, template-based vulnerability scanner
- npm audit / pip audit: Dependency vulnerability scanning (run in CI)
- GitHub Dependabot: Automated dependency updates
- SSL Labs: Free SSL/TLS configuration testing

### Staff Security Training

**Annual Security Training Curriculum:**
1. Phishing recognition — show real examples, run simulations
2. Password hygiene — demonstrate password manager usage
3. Physical security — tailgating, clean desk, screen locking
4. Data classification — what's confidential, what's not
5. Incident reporting — who to call, what to do
6. Social engineering — phone/in-person/email tactics
7. BYOD rules — what's allowed on personal devices
8. Remote work security — VPN usage, public WiFi risks

**Training That Actually Works:**
- Keep it under 30 minutes — nobody pays attention to 2-hour presentations
- Use real examples from your industry (HK-specific phishing examples)
- Monthly micro-training (5-minute video or quiz)
- Reward reporting, never punish clicking (people stop reporting if punished)
- Track phishing simulation results — aim for <10% click rate

### ISO 27001 for SMEs

**Is It Worth It?**
- If you serve enterprise clients or government: Yes, it opens doors
- If you handle financial/medical data: Strongly recommended
- If you're B2C only: Probably not worth the cost

**ISO 27001 Cost for HK SMEs:**
- Consultant to set up ISMS: HK$80K-200K
- Certification audit (initial): HK$50K-150K
- Annual surveillance audit: HK$30K-80K
- Internal effort: 200-500 person-hours initially, 50-100 annually
- Total Year 1: HK$200K-500K
- Total Annual Maintenance: HK$100K-250K

**ISO 27001 Lite (For SMEs Not Ready for Full Certification):**
Implement the controls without formal certification:
- Risk assessment and treatment plan
- Access control policy
- Information security policy
- Incident management procedure
- Business continuity plan
- Supplier security requirements
This gives you 80% of the benefit at 20% of the cost.

---

## 4. Software Development

### Agile for Small Teams (2-8 Developers)

**What Works in HK SMEs:**
- 2-week sprints (1-week sprints are too hectic, 3-week sprints lose urgency)
- Daily standups: 10 minutes max, standing up, no laptops. 3 questions only: what I did, what I'll do, any blockers
- Sprint planning: 2 hours max, focus on what ships this sprint
- Sprint retro: 30 minutes, focus on 1-2 actionable improvements
- No sprint review meetings — demo to stakeholders informally or via recorded video

**What Does NOT Work:**
- Scrum Master as a full-time role (in a 5-person team, everyone takes turns)
- Jira with 47 custom fields (use Linear, GitHub Issues, or even a whiteboard)
- Story points debates (use T-shirt sizes: S/M/L/XL and move on)
- Velocity tracking as a performance metric (it's a planning tool, not a judgment tool)
- Ceremony theater — if a meeting doesn't produce action, cancel it

**Kanban for Maintenance/Ops Teams:**
- Backlog -> In Progress -> Review -> Done
- WIP limits: No more than 2 items per developer in "In Progress"
- Pull-based: developers pull work, not pushed by managers
- Weekly prioritization review instead of sprint planning

### Code Review

**Mandatory Review Rules:**
1. All production code changes reviewed by at least 1 other developer
2. Reviews completed within 24 hours (block on this SLA)
3. Reviewer must be able to explain the change
4. No self-merging to main/production branches
5. Automated checks must pass before human review

**What to Look For (Priority Order):**
1. **Security:** Injection, auth bypass, data exposure, hardcoded secrets
2. **Correctness:** Does it do what it claims? Edge cases handled?
3. **Performance:** N+1 queries, unbounded loops, memory leaks
4. **Maintainability:** Can someone else understand this in 6 months?
5. **Style:** Consistent with codebase (automate this with linters)

**Review Anti-Patterns:**
- "LGTM" without reading the code — worse than no review
- Bikeshedding on naming while missing a SQL injection
- Reviews that take 3+ days — context is lost, code rots
- Blocking on style preferences that should be automated

### Testing Strategy

**The SME Testing Pyramid:**

```
        /  E2E  \          5% — Critical user flows only
       /  Integ  \        15% — API endpoints, database queries
      /   Unit    \       80% — Business logic, utilities, helpers
```

**Pragmatic Test Coverage Targets:**
- New code: 80% unit test coverage
- Critical paths (auth, payments, data mutations): 100%
- Legacy code: Add tests before modifying, don't backfill everything
- E2E: Top 5-10 user journeys only — E2E tests are expensive to maintain

**Testing Tools (JavaScript/TypeScript Stack):**
- Unit: Vitest or Jest
- Integration: Supertest for APIs
- E2E: Playwright (not Cypress — Playwright is faster and more reliable)
- Visual regression: Percy or Playwright screenshots
- Load: k6 (free, scriptable in JavaScript)

**When NOT to Test:**
- Throwaway prototypes (but mark them clearly as throwaway)
- Static content pages
- Third-party library internals
- One-off data migration scripts (but test the migration on a copy of prod data)

### Technical Debt Management

**The Technical Debt Register:**

Maintain a living document that tracks:

| Debt Item | Impact (1-5) | Effort (S/M/L/XL) | Business Risk | Priority |
|-----------|-------------|-------------------|---------------|----------|
| No auth on admin API | 5 | M | Data breach | P0 — Fix now |
| No database indexes | 4 | S | Slow queries | P1 — This sprint |
| jQuery mixed with React | 2 | XL | Dev velocity | P2 — Next quarter |
| No mobile responsive | 3 | L | Lost customers | P1 — This month |

**The 20% Rule:**
- Allocate 20% of every sprint to tech debt reduction
- This is non-negotiable — skip it and debt compounds like credit card interest
- Track debt reduction like feature work — celebrate paying it down

**Debt Categories:**
1. **Reckless-Deliberate:** "We don't have time for tests" — most dangerous, fix immediately
2. **Prudent-Deliberate:** "We'll ship this and refactor next sprint" — acceptable if you actually refactor
3. **Reckless-Inadvertent:** "What's a design pattern?" — training problem
4. **Prudent-Inadvertent:** "Now we know how it should be" — normal, plan the refactor

### Git Workflow

**For Teams of 2-8:**

**Trunk-Based Development with Short-Lived Branches:**
1. `main` is always deployable
2. Feature branches: `feature/TICKET-description`
3. Branch lifespan: <3 days (if longer, break the work into smaller pieces)
4. Merge via PR with required review
5. Squash merge to keep history clean
6. Delete branch after merge

**Branch Naming Convention:**
- `feature/JIRA-123-add-payment` — new features
- `fix/JIRA-456-cart-total-bug` — bug fixes
- `hotfix/critical-auth-bypass` — emergency production fixes
- `chore/update-dependencies` — maintenance

**Commit Message Standard:**
```
type(scope): short description

Longer description if needed.

Fixes #123
```
Types: `feat`, `fix`, `docs`, `style`, `refactor`, `test`, `chore`

**Release Management:**
- Tag every production release: `v1.2.3` (semver)
- Maintain a CHANGELOG.md
- For critical fixes: branch from the release tag, fix, tag, deploy, then merge back to main
- Never deploy on Friday afternoon — Hong Kong or otherwise

---

## 5. Vendor Management

### HK IT Vendor Landscape

**Tiers of HK IT Vendors:**

| Tier | Company Size | Typical Cost | Best For |
|------|-------------|-------------|----------|
| Big 4 / Accenture | 1,000+ | HK$2,000-5,000/hr | Enterprise, compliance-heavy |
| Mid-tier (Cherrypicks, QBS, PCCW Solutions) | 100-500 | HK$800-2,000/hr | Government, large projects |
| Boutique agencies | 10-50 | HK$500-1,200/hr | Custom development, design |
| Freelancers (local) | 1 | HK$300-800/hr | Quick fixes, augmentation |
| Freelancers (remote, PH/VN/IN) | 1 | HK$100-300/hr | Development, testing |
| China dev shops (Shenzhen) | 10-100 | HK$200-600/hr | Rapid development, WeChat |

**Vendor Selection Checklist:**
- [ ] Reference check: Talk to 3 previous clients (not the ones they suggest)
- [ ] Technical interview: Have your CTO/lead dev interview their team
- [ ] Code sample review: Look at actual code they've written
- [ ] Team stability: Ask about turnover rate and who will be assigned to your project
- [ ] IP ownership: Ensure contract states all code ownership transfers to you
- [ ] Escrow: For large projects, consider code escrow with a third party
- [ ] Ongoing support: Clarify post-delivery support terms before signing

### Negotiating IT Contracts

**Essential Contract Clauses:**
1. **Scope of Work (SOW):** Detailed, with acceptance criteria for each deliverable
2. **Payment Terms:** 30-40-30 (start, milestone, completion) — never more than 40% upfront
3. **IP Assignment:** All work product, including source code, designs, and documentation
4. **Warranty:** 90-day minimum bug-fix warranty after acceptance
5. **SLA:** Response times, resolution times, availability targets
6. **Data Protection:** PDPO compliance, data handling, breach notification
7. **Termination:** Mutual termination with 30-day notice, delivery of all work to date
8. **Non-solicitation:** Prevent vendor from poaching your staff (and vice versa)
9. **Liability Cap:** Typically 100-200% of contract value
10. **Dispute Resolution:** HK arbitration (HKIAC) for contracts >HK$500K

**Negotiation Tactics:**
- Always get 3 quotes — even if you know who you want. It gives you leverage.
- Break large projects into phases with go/no-go gates at each phase
- Include performance penalties AND bonuses — incentives work better than threats
- Require all team members to be named in the contract — prevents bait-and-switch
- Insist on access to project management tools (Jira/Linear) — no "we'll send weekly updates"

### SLA Enforcement

**SLA Tiers for Managed Services:**

| Severity | Description | Response Time | Resolution Time |
|----------|-------------|---------------|-----------------|
| P1 — Critical | System down, data loss | 15 minutes | 4 hours |
| P2 — High | Major feature broken | 1 hour | 8 hours |
| P3 — Medium | Minor feature broken | 4 hours | 2 business days |
| P4 — Low | Cosmetic, enhancement | 1 business day | Next release |

**SLA Enforcement Mechanism:**
- Monthly SLA reports (automated, not vendor-provided — they will cherry-pick)
- Financial penalties: 5% credit per missed SLA, capped at 30% monthly fee
- 3 consecutive P1 SLA misses = termination clause triggered
- Quarterly business reviews with escalation path to vendor management

### Outsourcing Pitfalls

**The 7 Deadly Sins of SME Outsourcing:**

1. **Cheapest Bid Wins:** The HK$200K quote vs the HK$500K quote — the cheap one costs HK$1.2M after 3 rewrites
2. **No Technical Oversight:** "We'll let the vendor handle everything" — you get what they want to give you
3. **Specification by Email:** Requirements change via WhatsApp, no formal change control — scope creep destroys budgets
4. **No Code Reviews:** Vendor delivers a black box. You discover it's held together with duct tape 6 months later.
5. **Team Bait-and-Switch:** Senior devs at the pitch meeting, juniors do the actual work. Insist on named resources.
6. **No Knowledge Transfer:** Project completes, vendor holds all the knowledge. You're locked in forever.
7. **Ignoring Timezone:** India team 2.5 hours behind, fine. US team 12+ hours behind — every decision takes 2 days.

### China/HK Cross-Border Tech

**Data Transfer Considerations:**
- China's PIPL (Personal Information Protection Law) restricts cross-border data transfer
- If you serve mainland customers, consider hosting in both jurisdictions
- Use HK as a data bridge — HK is NOT subject to PIPL (yet) but be careful with PII of mainland residents
- WeChat Mini Programs: Must be hosted in mainland China with ICP filing
- Alibaba Cloud (HK region) or Tencent Cloud (HK region): Good bridge solutions

**Practical Cross-Border Setup:**
- China-facing: Alibaba Cloud (CN region), ICP filing, .cn domain
- HK/International: Cloudflare, .com/.hk domain
- API gateway: Connect both environments with proper data classification
- Payment: Separate payment stacks (WeChat Pay/Alipay for CN, Stripe/FPS for HK)

---

## 6. Digital Transformation

### Legacy System Migration

**The 5-Phase Migration Framework:**

**Phase 1: Assessment (2-4 weeks)**
- Map all current systems, data flows, and integrations
- Interview every department — they know workarounds the system doesn't capture
- Identify critical business logic embedded in the legacy system
- Document data schema and volume

**Phase 2: Strategy (2-4 weeks)**
- Big bang vs strangler pattern vs parallel running
- For SMEs: Strangler pattern almost always wins — replace one module at a time
- Define success criteria for each module migration
- Create data migration plan with rollback procedures

**Phase 3: Build & Migrate (2-6 months per module)**
- Build new module alongside legacy
- Migrate data incrementally, not all at once
- Run parallel for minimum 2 weeks per module
- Validate data integrity at every step

**Phase 4: Cutover (1-2 weeks per module)**
- Final data sync
- DNS/routing switch
- Monitor intensively for 72 hours
- Keep legacy system read-only for 30 days (safety net)

**Phase 5: Decommission (2-4 weeks)**
- Archive legacy data per retention policy
- Document what was migrated and what was deprecated
- Update all integration points
- Terminate legacy hosting/licenses

**Migration Cost Estimates (HK SME):**

| System | Complexity | Timeline | Budget |
|--------|-----------|----------|--------|
| Spreadsheet to SaaS CRM | Low | 1-2 months | HK$50K-150K |
| Access DB to Web App | Medium | 3-6 months | HK$200K-500K |
| Legacy ERP to Cloud ERP | High | 6-18 months | HK$500K-2M |
| Paper-based to Digital | Medium | 3-6 months | HK$150K-400K |
| On-prem email to M365 | Low | 2-4 weeks | HK$30K-80K |

### Automation ROI Framework

**Calculate Before You Automate:**

```
Annual Savings = (Time per task x Frequency x Hourly cost) - (Build cost / 3yr + Maintain cost/yr)
```

**Example: Invoice Processing Automation**
- Current: 2 hours/day x HK$200/hr x 260 days = HK$104,000/year
- Automation build cost: HK$80,000
- Annual maintenance: HK$15,000
- Year 1 ROI: HK$104,000 - HK$80,000 - HK$15,000 = HK$9,000 (breakeven)
- Year 2+ ROI: HK$104,000 - HK$15,000 = HK$89,000/year

**Quick-Win Automation Targets (Highest ROI):**
1. Invoice/receipt processing (OCR + accounting integration): ROI in 6-12 months
2. Employee onboarding workflows: ROI in 3-6 months for companies hiring >5/year
3. Inventory reorder alerts: ROI in 1-3 months (prevents stockouts and overstocking)
4. Report generation: ROI in 1-3 months for recurring reports
5. Customer communication (order confirmations, shipping updates): ROI in 1-2 months

### Resistance Management

**Why HK SME Staff Resist Change:**
- "The old way works fine" — comfort zone, fear of looking incompetent
- "I'll lose my job" — legitimate fear, address it directly
- "Management changes systems every 2 years" — change fatigue from past failed projects
- "Nobody asked me" — felt excluded from the decision

**The ADKAR Model (Simplified for SMEs):**
1. **Awareness:** Why are we changing? Business case in plain language, not tech jargon.
2. **Desire:** What's in it for me? Less overtime, easier work, job security.
3. **Knowledge:** How do I use the new system? Training, documentation, support.
4. **Ability:** Can I actually do it? Practice environment, grace period for mistakes.
5. **Reinforcement:** Recognition for adoption, consequences for resistance.

**Practical Tactics:**
- Identify 2-3 champions in each department — train them first, let them evangelize
- Run old and new systems in parallel for minimum 2 weeks — reduces anxiety
- Quick wins first — automate the task everyone hates before tackling the big migration
- Weekly drop-in sessions for questions — not mandatory training that feels like school
- Measure adoption, not just deployment — the system isn't "live" until people use it

### Phased Rollout Strategy

**For Any New System:**

| Phase | Duration | Scope | Success Criteria |
|-------|----------|-------|------------------|
| Pilot | 2-4 weeks | 1 department, 5-10 users | >80% daily active usage |
| Controlled | 4-8 weeks | 2-3 departments | <5 critical bugs, >70% satisfaction |
| Full | 4-8 weeks | All departments | Stable, old system decommissioned |

**Rollout Rules:**
- Never roll out to everyone simultaneously — you can't support 100 confused users at once
- Pick the friendliest department for pilot (not the most critical)
- Have a rollback plan at every phase
- Gather feedback actively during pilot — surveys don't work, sit with users and watch
- Fix critical issues before expanding scope

---

## 7. Budget & Cost Management

### IT Budget Framework for SMEs

**Rule of Thumb: IT spend should be 3-7% of revenue for most HK SMEs.**
- <3%: Underinvesting, probably accumulating tech debt
- 3-5%: Maintenance mode, keeping lights on
- 5-7%: Growth mode, investing in digital capability
- >7%: Either a tech company or overspending

**Budget Template (50-Person HK SME, HK$20M Revenue):**

| Category | Annual Budget | % of IT Budget |
|----------|--------------|----------------|
| Infrastructure (hosting, NAS, network) | HK$120K | 12% |
| Software licenses (M365, SaaS tools) | HK$250K | 25% |
| Staff (1 IT manager + 1 dev + 1 support) | HK$1.2M | 40% (from HR budget) |
| Security (tools, pen test, training) | HK$80K | 8% |
| Development (new features, contractors) | HK$300K | 30% |
| Support & maintenance | HK$100K | 10% |
| Contingency (incidents, emergency fixes) | HK$150K | 15% |
| **Total (excl. staff)** | **HK$1M** | **5% of revenue** |

### Total Cost of Ownership (TCO) Analysis

**TCO Template (3-Year Horizon):**

```
TCO = Purchase Price
    + Implementation (setup, migration, training)
    + Annual Licensing x 3
    + Internal Staff Time x 3
    + Integration Costs
    + Customization
    + Support & Maintenance x 3
    + Infrastructure (hosting, bandwidth) x 3
    + Exit Costs (data migration out)
```

**Example: CRM TCO Comparison**

| Cost Component | Salesforce | HubSpot | Self-Built |
|----------------|-----------|---------|------------|
| License (3yr) | HK$540K | HK$180K | HK$0 |
| Implementation | HK$150K | HK$50K | HK$400K |
| Customization | HK$100K | HK$30K | Included |
| Training | HK$30K | HK$15K | HK$20K |
| Integration | HK$80K | HK$40K | HK$100K |
| Maintenance (3yr) | Included | Included | HK$300K |
| Internal time (3yr) | HK$60K | HK$40K | HK$200K |
| **3-Year TCO** | **HK$960K** | **HK$355K** | **HK$1.02M** |

Lesson: The self-built CRM costs MORE than Salesforce over 3 years. Build only when you have a genuine competitive advantage.

### License Management

**The License Audit:**
- Conduct quarterly license audits — you're paying for seats nobody uses
- Common waste: unused Slack seats (HK$80/seat/month), dormant Adobe licenses (HK$400/seat/month)
- A 50-person company typically wastes HK$30K-80K/year on unused licenses

**License Optimization Tactics:**
1. Annual billing is 15-20% cheaper than monthly — commit once you've validated the tool
2. Negotiate at fiscal year-end (December for most US SaaS) — salespeople need to hit quota
3. Ask for startup/SME pricing — many SaaS companies have unadvertised tiers
4. Consider open-source alternatives: LibreOffice vs M365 for non-power-users, Mattermost vs Slack
5. Consolidate tools — 5 overlapping project management tools is a real thing I've seen

### CapEx vs OpEx

**HK Tax Implications:**
- CapEx: Capital expenditure, depreciated over useful life (typically 4-5 years for IT). Sections 39B-39E IRO.
- OpEx: Operational expenditure, fully deductible in the year incurred. Section 16 IRO.
- Since 2018/19: Immediate 100% deduction for qualifying IT expenditure under Section 16G — this changes the CapEx/OpEx calculus significantly for HK companies

**When CapEx Makes Sense:**
- NAS/servers with 5+ year lifespan
- Network infrastructure (switches, access points, cabling)
- Physical security systems

**When OpEx Makes Sense:**
- SaaS subscriptions (cloud, tools)
- Contractor and freelancer payments
- Managed services
- Cloud infrastructure (AWS/Azure/GCP)

**The Section 16G Advantage:**
Under Section 16G, HK companies can claim 100% tax deduction for prescribed hardware and software in the year of purchase. This makes CapEx IT purchases more attractive than in many other jurisdictions. Consult your auditor for specifics.

---

## 8. Team Building

### Hiring Developers in HK (2025-2026)

**Market Rates (Annual, HK$):**

| Role | Junior (0-2yr) | Mid (3-5yr) | Senior (5-8yr) | Lead (8+yr) |
|------|----------------|-------------|-----------------|-------------|
| Frontend Dev | 240K-360K | 360K-540K | 540K-720K | 720K-960K |
| Backend Dev | 260K-380K | 380K-580K | 580K-780K | 780K-1M |
| Full-Stack Dev | 280K-400K | 400K-600K | 600K-800K | 800K-1.1M |
| Mobile Dev (RN/Flutter) | 280K-420K | 420K-620K | 620K-840K | 840K-1.1M |
| DevOps/SRE | 300K-450K | 450K-650K | 650K-900K | 900K-1.2M |
| Data Engineer | 300K-450K | 450K-680K | 680K-950K | 950K-1.3M |
| IT Manager/CTO | — | — | 600K-900K | 900K-1.5M |

**Where to Hire:**
- LinkedIn (premium job posts): Best for mid-senior, HK$2K-4K/post
- JobsDB: Volume hiring, junior-mid, HK$1.5K-3K/post
- GitHub/Stack Overflow: Best for finding actual builders
- Referrals: 50%+ of my best hires came from team referrals (offer HK$10K-20K referral bonus)
- Universities: HKU, HKUST, CUHK, PolyU — intern pipelines work
- Tech meetups: HK Web Dev, React HK, Python HK — free, high-quality networking

**Hiring Red Flags:**
- Can't explain their own resume projects in detail
- "I work best alone" — SMEs need team players
- Salary expectations 30%+ above market with no justification
- Job hopping every 6 months (HK average tenure is 2-3 years, but <1 year is a flag)
- No GitHub/portfolio and can't do a basic coding exercise
- Badmouths every previous employer

**Hiring Green Flags:**
- Side projects or open-source contributions
- Asks questions about the business, not just the tech
- Can explain complex things simply
- Takes ownership of failures, shares credit for successes
- Excited about the problem, not just the paycheck

### Retention

**Why HK Developers Leave (In Order):**
1. Better salary elsewhere (40% of departures)
2. No career growth / learning opportunities (25%)
3. Poor management / toxic culture (15%)
4. Boring technology / legacy systems (10%)
5. Work-life balance (10%)

**Retention Levers (Cost-Effective):**
- Learning budget: HK$5K-10K/year per developer for courses, conferences. ROI: enormous.
- Flexible hours: Let devs start between 9-11am. Cost: HK$0.
- Remote work: 2-3 days/week hybrid. Cost: HK$0 (save on office space actually).
- Modern tech stack: Nobody wants to maintain a VB6 app. Let them modernize.
- Autonomy: Let senior devs make technical decisions. Micromanagement kills retention.
- Recognition: Public appreciation in team meetings. Cost: HK$0.
- Equipment: Good laptop, monitor, keyboard. HK$15K-25K amortized over 3 years.
- Career path: Define junior -> mid -> senior -> lead progression with clear criteria.

### Remote & Distributed Teams

**Managing Remote Developers (What Works):**
- Async-first communication — not everything needs a meeting
- Daily written standup (Slack/Teams) + 2x/week video standup
- Document everything — remote teams die without documentation
- Overlap hours: Ensure at least 4 hours of overlap for real-time collaboration
- Use screen recording (Loom) for code walkthroughs — better than meetings
- Trust but verify: Track output (shipped features, closed tickets), not hours

**Timezone-Compatible Regions for HK:**
- Philippines (same timezone, strong English, good dev talent)
- Vietnam (GMT+7, 1 hour behind, growing tech sector)
- Taiwan (same timezone, Mandarin, strong engineering)
- Singapore (same timezone, premium pricing)
- India (GMT+5:30, 2.5 hours behind, huge talent pool)
- Avoid US/Europe for tight collaboration — 12+ hour gap kills velocity

### Contractor Management

**When to Use Contractors vs Full-Time:**
- Contractors: Specific projects with clear scope, spike in demand, specialized skills you don't need permanently
- Full-time: Core product development, ongoing maintenance, anything requiring deep context

**Contractor Rules:**
1. Written contract with clear deliverables and timeline
2. IP assignment clause — all work belongs to you
3. Milestone-based payments — never time-and-materials without a cap
4. Code must be committed to YOUR repository daily
5. Weekly demo of progress — not "it's 80% done" for 3 months
6. Handoff documentation required before final payment
7. 30-day warranty on delivered work

### Knowledge Transfer & Succession

**Bus Factor Mitigation:**

If any single person's departure would cripple a system, you have a critical bus factor problem.

**Knowledge Transfer Protocol:**
1. **Document:** Every system gets an architecture doc (1-2 pages), runbook (how to deploy/fix), and data dictionary
2. **Pair:** No one works alone on critical systems. Rotate pairs quarterly.
3. **Cross-train:** Every developer should be able to deploy and debug at least 2 systems they don't primarily own
4. **Record:** Video walkthroughs of complex systems (15-30 minutes, stored internally)
5. **Test:** Can a new team member get the system running locally in <1 day? If not, fix the onboarding docs.

**Succession Planning for the CTO Role:**
- Identify a technical lead who could step in within 3 months
- Ensure 2+ people have admin access to all critical systems
- Document all vendor relationships, contracts, and account credentials (in a secure vault)
- Maintain an "If I Get Hit By a Bus" document — all passwords, vendor contacts, architecture overview
- Review and update quarterly

---

## 9. Compliance & Governance

### HK Regulatory Landscape for IT

**Key Regulations:**
- **PDPO (Cap. 486):** Personal Data Privacy — applies to ALL businesses handling personal data
- **EHR Code:** Electronic Health Record sharing — relevant for healthcare companies
- **AMLO (Cap. 615):** Anti-Money Laundering — KYC requirements for fintech
- **SFO (Cap. 571):** Securities and Futures Ordinance — relevant for fintech/trading platforms
- **Telecommunications Ordinance (Cap. 106):** Relevant for IoT/connected devices
- **Copyright Ordinance (Cap. 528):** Software licensing compliance

### Data Retention Policy

**Recommended Retention Periods:**

| Data Type | Minimum Retention | Maximum Retention | Legal Basis |
|-----------|------------------|-------------------|-------------|
| Financial records | 7 years | 7 years | IRO, Companies Ordinance |
| Employee records | 7 years after departure | 7 years | Employment Ordinance, IRO |
| Customer PII | Duration of relationship + 2 years | As short as practical | PDPO DPP2 |
| Access logs | 1 year | 3 years | Best practice |
| Email | 3 years | 7 years | Business records |
| CCTV footage | 7 days | 30 days | PDPO guidance |
| Contract records | 6 years after expiry + 1 | 7 years | Limitation Ordinance |
| Medical records | 7 years | Indefinite (with consent) | EHR Code |

**Implementation:**
- Automate data deletion — manual processes are unreliable
- Document your retention schedule and make it available to staff
- Review annually and after any regulatory change
- Ensure backups also respect retention (old backups with deleted data = compliance risk)

### Audit Trails

**What Needs Audit Trails:**
- All access to PII (who accessed what, when)
- Financial transactions
- System configuration changes
- User account creation/modification/deletion
- Data exports
- Admin actions

**Implementation Standards:**
- Immutable logs — write-once, cannot be modified or deleted
- Timestamp with timezone (always UTC internally, display in HKT)
- Include: who, what, when, where (IP), outcome (success/fail)
- Retain for minimum 3 years
- Regular log review (weekly for critical systems)

### Software Licensing Compliance

**Common Licensing Violations in HK SMEs:**
- Using single-user licenses on multiple machines
- Pirated software (still prevalent — BSA audits are real and fines start at HK$50K)
- Using free/personal licenses for commercial purposes
- Open-source license violations (especially copyleft like GPL)
- Expired licenses still in production

**License Compliance Checklist:**
- [ ] Software asset inventory (every installed application)
- [ ] License documentation for every piece of software
- [ ] Regular audit (quarterly) matching licenses to installations
- [ ] Open-source license review for all dependencies (use FOSSA or similar)
- [ ] GPL/LGPL compliance for any distributed software
- [ ] Terminate unused licenses promptly

### IP Protection

**Protecting Your Company's IP:**
1. **Employment contracts:** Include IP assignment, non-compete (limited enforceability in HK), confidentiality
2. **Contractor agreements:** Explicit IP transfer clause — in HK, contractors own their work by default without a written assignment
3. **Trade secrets:** NDA everyone who accesses proprietary code/algorithms
4. **Source code:** Private repositories, access logging, no public repos for proprietary code
5. **Documentation:** Mark confidential documents clearly
6. **Exit procedures:** Revoke all access immediately, collect all devices, remind of ongoing confidentiality obligations

---

## 10. Emerging Technology

### AI/ML Adoption for SMEs

**The AI Adoption Framework:**

**Tier 1 — Use Now (ROI in weeks, minimal risk):**
- AI-powered code completion (GitHub Copilot, Claude): HK$1,500-2,500/dev/year
- Customer support chatbots (trained on your FAQ): HK$500-5,000/month
- Document summarization and analysis
- Meeting transcription and action items
- Email drafting and translation (critical for multilingual HK businesses)

**Tier 2 — Evaluate (ROI in months, medium complexity):**
- Predictive analytics (demand forecasting, churn prediction)
- Document OCR + classification (invoices, receipts, contracts)
- Image recognition (quality control, inventory counting)
- Recommendation engines (for e-commerce)

**Tier 3 — Approach with Caution (ROI uncertain, high complexity):**
- Custom LLM fine-tuning
- Autonomous decision-making systems
- Real-time video analysis
- Natural language interfaces for internal systems

**AI Budget for SMEs:**
- Year 1: HK$50K-150K (tools + pilot projects)
- Year 2: HK$100K-300K (scaling what works)
- Ongoing: 5-10% of IT budget allocated to AI tools and experimentation

**AI Pitfalls for SMEs:**
- "AI will replace our team" — No. AI augments. You still need humans to verify, decide, and handle edge cases.
- Building custom ML models when a pre-trained API does 90% of the job
- Feeding confidential data into public AI services without a data processing agreement
- Expecting AI to work perfectly out of the box — it needs tuning, monitoring, and human oversight
- Ignoring bias and hallucination risks — AI-generated content must be reviewed by humans for anything customer-facing

### IoT Adoption

**When IoT Makes Sense for SMEs:**
- Asset tracking (fleet, inventory, equipment): Clear ROI from reduced loss and better utilization
- Environmental monitoring (cold chain, warehouse conditions): Regulatory requirement or quality control
- Predictive maintenance (manufacturing equipment): ROI when downtime costs >HK$10K/hour
- Energy management (HVAC, lighting): ROI in 1-3 years for offices >5,000 sq ft

**IoT Stack for SMEs:**
- Sensors: Off-the-shelf where possible (Shelly, Sonoff, Aqara for building, Teltonika for fleet)
- Gateway: Synology NAS or Raspberry Pi
- Protocol: MQTT for sensor data, HTTP for API integration
- Platform: Home Assistant (free, self-hosted) for building, custom for industrial
- Connectivity: WiFi for indoor, 4G/NB-IoT for outdoor/fleet

**IoT Security (CRITICAL):**
- Change default passwords on ALL devices (Mirai botnet lesson)
- Isolate IoT on separate VLAN
- Firmware updates automated where possible
- No direct internet exposure — use VPN or cloud relay
- Encrypt data in transit (TLS)

### Blockchain Evaluation

**When Blockchain is NOT the Answer (99% of the time for SMEs):**
- You need a shared database — use PostgreSQL
- You need an audit trail — use append-only logs
- You need transparency — use a public API
- You need trust between parties — use contracts and SLAs

**When Blockchain MIGHT be the Answer:**
- Multi-party supply chain provenance where no single party is trusted
- Cross-border payments where traditional banking is slow/expensive
- Tokenization of real-world assets (emerging, still risky)

**The Blockchain Litmus Test:**
Ask these 3 questions. If any answer is "no," don't use blockchain:
1. Do you need multiple parties to write to the same ledger?
2. Is there a trust deficit between those parties that can't be solved with traditional contracts?
3. Are you willing to accept the performance/cost overhead?

### When NOT to Adopt New Tech

**The "Not Yet" Criteria:**
1. Your current system works and is maintainable
2. The new tech has been in production for <2 years (let others find the bugs)
3. You can't find 3 production case studies from companies similar to yours
4. The new tech requires hiring specialized talent you can't find/afford in HK
5. Your team is already stretched — adding new tech increases cognitive load
6. The ROI payback is >3 years
7. It's being pushed by a vendor who will profit from your adoption

**Technologies HK SMEs Should Avoid (2025-2026):**
- Blockchain for anything that isn't cryptocurrency or supply chain provenance
- Web3/NFTs for business applications
- AR/VR for non-training, non-design applications
- Quantum computing (you're not there yet, nobody really is)
- Self-hosted LLMs (unless you have deep ML expertise and GPU budget)

---

## 11. Disaster Recovery

### RPO/RTO Planning

**Definitions:**
- **RPO (Recovery Point Objective):** How much data can you afford to lose? (e.g., "last 1 hour")
- **RTO (Recovery Time Objective):** How long can you be down? (e.g., "4 hours")

**RPO/RTO by System Criticality:**

| System | RPO | RTO | Strategy |
|--------|-----|-----|----------|
| E-commerce / Revenue-generating | 15 min | 1 hour | Hot standby, real-time replication |
| Email / Communication | 1 hour | 4 hours | Cloud service (M365/Google), built-in redundancy |
| ERP / Core Operations | 1 hour | 4 hours | Regular snapshots, warm standby |
| Internal tools | 4 hours | 8 hours | Daily backups, cold restore |
| Development environments | 24 hours | 24 hours | Git repos, can rebuild from code |
| Archives / Historical data | 24 hours | 48 hours | Offsite backups, tape/cold storage |

### Backup Strategies

**The Backup Matrix:**

| Data | Method | Frequency | Storage | Retention | Test Frequency |
|------|--------|-----------|---------|-----------|----------------|
| Databases | pg_dump / mongodump | 6-hourly | NAS + B2 | 30 days | Monthly |
| File shares | Rsync / Hyper Backup | Daily | NAS + B2 | 90 days | Quarterly |
| VM snapshots | NAS snapshots | Daily | NAS | 14 days | Quarterly |
| M365 data | Veeam / Synology ABB | Daily | NAS | 1 year | Quarterly |
| Source code | Git mirror | Real-time | NAS + GitHub | Forever | Continuous |
| Configs/secrets | Encrypted git | On change | NAS + GitHub | Forever | Monthly |

**Backup Cost Estimates (HK SME):**
- Synology NAS (DS920+, 4x8TB): HK$12K-18K (one-time)
- Backblaze B2 (1TB): ~HK$40/month
- Veeam Backup for M365 (50 users): ~HK$2K/month
- Total annual backup infrastructure: HK$30K-60K

### Failover Architecture

**For Budget-Conscious SMEs:**

**Active-Passive (Most Common for SMEs):**
```
Primary Server (VPS/NAS) --> Real-time replication --> Standby Server (different location)
         |                                                        |
    Cloudflare DNS ----------- Failover (manual or health-check) -+
```

**Implementation:**
- Primary: Production server (e.g., HK VPS or NAS)
- Standby: Second VPS in different region or second NAS at different location
- Database replication: PostgreSQL streaming replication or MongoDB replica set
- DNS failover: Cloudflare health checks can automatically switch traffic
- Cost: Additional HK$500-2,000/month for standby infrastructure

**For Critical Systems (E-commerce, Fintech):**
- Active-active with load balancing
- Multi-region deployment
- Database with automatic failover (e.g., managed PostgreSQL with HA)
- Cost: 2-3x the primary infrastructure cost

### Incident Response Playbook

**Incident Severity Classification:**

| Severity | Definition | Examples | Response |
|----------|-----------|----------|----------|
| SEV1 | Complete service outage or data breach | Site down, database compromised | All hands, 15-min updates |
| SEV2 | Major feature broken, significant degradation | Payment processing down, >50% errors | On-call + backup, 30-min updates |
| SEV3 | Minor feature broken, workaround available | Search not working, slow response | Next business day |
| SEV4 | Cosmetic, minor inconvenience | UI glitch, typo | Backlog |

**SEV1 Incident Response Procedure:**

```
0:00  Incident detected (monitoring alert or user report)
0:05  Incident commander assigned (rotating on-call)
0:10  Initial assessment: what's broken, who's affected, what changed recently
0:15  Communication: Status page updated, stakeholders notified via WhatsApp group
0:20  Triage: Identify most likely cause (recent deploy? Infrastructure? External dependency?)
0:30  Mitigation: Rollback recent changes OR implement quick fix OR switch to standby
1:00  Status update to stakeholders
2:00  If not resolved: Escalate to vendor/additional team members
4:00  RTO deadline for critical systems — if not resolved, activate DR plan
```

**Post-Incident (Within 48 Hours):**
1. Blameless post-mortem document
2. Timeline of events
3. Root cause analysis (5 Whys)
4. Action items with owners and deadlines
5. Update monitoring to catch this class of issue
6. Update runbooks

**Post-Mortem Template:**
```
## Incident: [Brief description]
Date: [YYYY-MM-DD]
Duration: [HH:MM]
Severity: [SEV1/2/3/4]
Impact: [Who was affected, how many users, revenue impact]

## Timeline
- HH:MM — [Event]
- HH:MM — [Event]

## Root Cause
[What actually caused the incident — not "human error"]

## What Went Well
- [Things that helped resolve quickly]

## What Went Wrong
- [Things that slowed resolution or made it worse]

## Action Items
| Action | Owner | Deadline | Status |
|--------|-------|----------|--------|
| [Action] | [Name] | [Date] | [ ] |
```

---

## 12. Integration

### API Strategy

**API Design Principles for SMEs:**
1. REST first — unless you have a specific reason for GraphQL or gRPC
2. Version your APIs from day one: `/api/v1/resource`
3. Use standard HTTP methods and status codes
4. JSON request/response bodies (not XML — it's 2026)
5. Authentication: API keys for server-to-server, JWT for user-facing
6. Rate limiting on all public endpoints
7. CORS properly configured — not `*` in production
8. OpenAPI/Swagger documentation — generated from code, not maintained separately

**API Security Checklist:**
- [ ] Authentication on every endpoint (no "we'll add it later")
- [ ] Authorization checks (not just "is logged in" but "is allowed to access THIS resource")
- [ ] Input validation (never trust client data)
- [ ] Rate limiting (per user, per IP)
- [ ] Request size limits
- [ ] SQL injection prevention (parameterized queries, ORM)
- [ ] No sensitive data in URLs (use POST for sensitive params)
- [ ] HTTPS only (redirect HTTP to HTTPS)
- [ ] API key rotation procedure documented
- [ ] Logging of all API access (for audit trail)

### Middleware & Integration Patterns

**Common Integration Patterns for HK SMEs:**

**Pattern 1: SaaS-to-SaaS (Easiest)**
- Use n8n, Make (Integromat), or Zapier
- Connect Xero (accounting) + HubSpot (CRM) + Shopify (e-commerce)
- Cost: HK$0-5K/month
- Limitation: Limited customization, rate limits

**Pattern 2: API-Based Custom Integration**
- Custom middleware connecting systems via APIs
- Best for: Complex business logic, high-volume data
- Cost: HK$50K-200K to build + HK$20K-50K/year maintenance
- Technology: Node.js or Python, deployed on NAS or VPS

**Pattern 3: Database-Level Integration**
- Direct database connections or replication
- Best for: Legacy systems without APIs
- Risk: High — bypasses business logic, can corrupt data
- Only use as last resort with read-only access

**Pattern 4: Event-Driven (Message Queue)**
- Systems communicate via events (e.g., "order placed", "payment received")
- Use Redis Pub/Sub for simple cases, RabbitMQ or Kafka for complex
- Best for: Decoupling systems that don't need real-time synchronization
- Cost: Free (Redis) to HK$50K+ setup (Kafka)

**Popular HK SME Software Stack Integration Map:**

```
Xero (Accounting) <--API--> Custom Middleware <--API--> Shopify (E-commerce)
       |                           |                          |
  Bank Feeds (FPS)           PostgreSQL              Warehouse (WMS)
       |                           |                          |
  Payroll (iPayroll)        Reporting (Grafana)      Shipping (SF Express API)
```

### ERP/CRM Integration Specifics

**ERP Systems Common in HK SMEs:**
- SAP Business One: HK$200K-500K + HK$50K/year. Good for manufacturing/distribution.
- Microsoft Dynamics 365 Business Central: HK$150K-400K + HK$30K/year. Good for general SME.
- Xero + plugins: HK$5K-20K/year. Good for service companies <50 people.
- MYOB: Legacy but still common in HK. Migration path to cloud available.

**CRM Options for HK Market:**
- HubSpot Free/Starter: Best for companies <20 salespeople. HK$0-3K/month.
- Salesforce: Enterprise-grade. HK$2K-5K/user/month. Overkill for most SMEs.
- Zoho CRM: Good balance of features and price. HK$200-800/user/month.
- Freshsales: Good for SMEs with phone-heavy sales. HK$300-1K/user/month.

**Integration Pitfalls:**
- Syncing data both ways (bidirectional sync) is 10x harder than one-way — avoid if possible
- "Real-time" sync is rarely needed — batch every 15 minutes and save massive complexity
- Always have a single source of truth for each data entity — don't let CRM and ERP both be "the" customer list
- Test with production-volume data, not 10 test records

### Payment Gateways (HK-Specific)

**Payment Methods Ranked by HK Adoption (2025-2026):**

| Method | Market Share | Integration Effort | Fees |
|--------|-------------|-------------------|------|
| Credit/Debit Card (Visa/MC) | 45% | Medium (Stripe/Adyen) | 2.4-3.4% + HK$1.80 |
| FPS (Faster Payment System) | 25% | Low (bank API or QR) | Free for most transactions |
| Octopus | 15% | Medium (requires reader or online API) | 1.5-2% |
| AlipayHK | 8% | Medium (Alipay API) | 1-2% |
| WeChat Pay HK | 5% | Medium (WeChat API) | 1-2% |
| PayMe | 2% | Low (QR code) | 1.5% for business |

**Stripe HK Implementation Notes:**
- Stripe HK entity available since 2019
- Supports HKD settlement directly
- Fees: 2.4% + HK$1.80 per successful charge (domestic cards)
- International cards: 3.4% + HK$1.80
- Stripe Connect available for marketplace models
- PCI DSS compliance handled by Stripe (use Stripe Elements, never handle raw card numbers)
- FPS integration available via Stripe (beta as of 2025)

**FPS Integration Options:**
- Direct bank API (HSBC PayMe for Business, Hang Seng API) — cheapest, most complex
- Payment gateway aggregator (Stripe, PayDollar, AsiaPay) — easier integration, small fee
- QR code display + manual reconciliation — simplest, suitable for low volume

**Payment Integration Rules:**
1. NEVER store credit card numbers — use tokenization (Stripe/Adyen handle this)
2. Implement idempotency keys — prevent double charges
3. Handle webhook failures gracefully — implement retry logic
4. Reconcile daily — automated comparison of gateway records vs your database
5. Support refunds programmatically — manual refunds are error-prone and slow
6. Log all payment events — you will need this for disputes and audits
7. Test with real (small) transactions in production — sandbox doesn't catch everything

### Data Migration

**The 7-Step Migration Protocol:**

**Step 1: Inventory**
- Map all source data (tables, files, formats)
- Count records and total data volume
- Identify data owners and subject matter experts

**Step 2: Design Target Schema**
- Map source fields to target fields
- Identify transformations needed (format changes, encoding, merges/splits)
- Handle data that doesn't fit the new schema (archive, transform, or discard)

**Step 3: Build Migration Pipeline**
- Extract -> Transform -> Validate -> Load
- Use scripts (Python/Node), never manual copy-paste
- Version control all migration scripts

**Step 4: Test Migration (Dry Run)**
- Migrate to a staging environment
- Validate record counts (source vs target)
- Spot-check 100+ records manually
- Test all application features with migrated data
- Performance test with full data volume

**Step 5: Final Migration**
- Schedule during lowest-traffic window (HK: Saturday 2-6 AM typically)
- Freeze source system (no new data during migration)
- Run migration with full logging
- Verify record counts and checksums

**Step 6: Validation**
- Automated comparison: source count == target count
- Checksum critical fields (financial totals, user counts)
- User acceptance testing with real users
- Run parallel systems for 1-2 weeks minimum

**Step 7: Cutover & Cleanup**
- Switch DNS/routing to new system
- Keep old system read-only for 30 days
- Archive old system data per retention policy
- Decommission old system
- Update all documentation

**Data Migration Cost Estimates:**

| Migration Type | Complexity | Timeline | Budget |
|----------------|-----------|----------|--------|
| CSV/Excel to Database | Low | 1-2 weeks | HK$20K-50K |
| Database to Database (same vendor) | Low-Medium | 2-4 weeks | HK$30K-80K |
| Database to Database (different vendor) | Medium | 4-8 weeks | HK$80K-200K |
| ERP migration | High | 3-12 months | HK$200K-1M |
| Multi-system consolidation | Very High | 6-18 months | HK$500K-2M |

---

## 13. Decision Frameworks & Templates

### Technology Decision Record (TDR)

Use this for any decision that costs >HK$50K or affects >3 people:

```
## TDR-[NUMBER]: [Decision Title]
Date: [YYYY-MM-DD]
Status: [Proposed | Accepted | Superseded | Deprecated]
Deciders: [Names]

## Context
[What problem are we solving? What constraints exist?]

## Options Considered
### Option A: [Name]
- Pros: [...]
- Cons: [...]
- Cost: [3-year TCO]
- Risk: [Key risks]

### Option B: [Name]
- Pros: [...]
- Cons: [...]
- Cost: [3-year TCO]
- Risk: [Key risks]

## Decision
[Which option and why]

## Consequences
[What changes as a result? What do we gain? What do we lose?]

## Review Date
[When to revisit this decision — typically 12 months]
```

### Vendor Evaluation Scorecard

| Criteria | Weight | Vendor A | Vendor B | Vendor C |
|----------|--------|----------|----------|----------|
| Functionality fit | 25% | /10 | /10 | /10 |
| Cost (3yr TCO) | 20% | /10 | /10 | /10 |
| Integration capability | 15% | /10 | /10 | /10 |
| Vendor stability | 10% | /10 | /10 | /10 |
| HK support | 10% | /10 | /10 | /10 |
| Security/compliance | 10% | /10 | /10 | /10 |
| Scalability | 5% | /10 | /10 | /10 |
| Exit difficulty | 5% | /10 | /10 | /10 |
| **Weighted Total** | **100%** | **/?** | **/?** | **/?** |

### Project Prioritization Matrix (ICE Scoring)

| Project | Impact (1-10) | Confidence (1-10) | Ease (1-10) | ICE Score | Priority |
|---------|--------------|-------------------|-------------|-----------|----------|
| [Project A] | | | | | |
| [Project B] | | | | | |

ICE Score = Impact x Confidence x Ease / 10

- Score >50: Do it this quarter
- Score 25-50: Plan for next quarter
- Score <25: Backlog or kill

### Annual IT Health Check

Run this assessment annually:

| Area | Score (1-10) | Notes | Action |
|------|-------------|-------|--------|
| Backup & Recovery | | Last tested? | |
| Security Posture | | Last pen test? | |
| Infrastructure | | Capacity headroom? | |
| Technical Debt | | Growing or shrinking? | |
| Team Capability | | Bus factor? | |
| Vendor Health | | SLAs met? | |
| Compliance | | Audit ready? | |
| Cost Efficiency | | Waste identified? | |
| User Satisfaction | | Last survey? | |
| Documentation | | Current? | |

---

## 14. Common Mistakes & Hard-Won Lessons

### The Top 20 HK SME Technology Mistakes

1. **Building a custom CRM when HubSpot Free exists.** Saw this 4 times. Total wasted: ~HK$3M across those companies.

2. **No backups. Or backups that have never been tested.** Lost a client's 3 years of data because the backup drive had been silently failing for 6 months.

3. **Giving the IT vendor admin access and never revoking it.** Ex-vendor still had production access 2 years after contract ended.

4. **"My nephew knows computers."** Nephew set up the network, left for university, nobody can maintain it. Seen this at least 10 times.

5. **Choosing technology based on what the CTO wants to learn.** The company doesn't need Kubernetes. The CTO wanted it on their resume.

6. **No documentation.** Developer leaves, takes all knowledge with them. 3-month scramble to understand the codebase.

7. **Ignoring security until the breach.** "We're too small to be a target" — told to me by the owner of a company that lost HK$2M to a BEC (Business Email Compromise) scam.

8. **Paying for enterprise software at SME scale.** Salesforce Enterprise at HK$2,400/user/month when HubSpot at HK$800/month total would suffice.

9. **Not having a staging environment.** Testing in production. Breaking production. Every. Single. Friday.

10. **Scope creep on custom development.** "Can you also add..." — project goes from HK$200K to HK$800K.

11. **Ignoring mobile.** 70%+ of HK web traffic is mobile. Your system must work on phones.

12. **No password policy.** Found a company where the WiFi password was "12345678" and the admin password was "admin."

13. **Mixing personal and business accounts.** Company's AWS account is on the founder's personal credit card and personal email. Founder gets locked out = company is locked out.

14. **No IT asset register.** Nobody knows how many laptops the company owns, what software is installed, or who has access to what.

15. **Deploying on Friday.** Deploy -> Bug -> Nobody available -> Weekend of downtime. Never deploy on Friday.

16. **Single point of failure (people).** One person knows the password. One person can deploy. One person understands the code. That person goes on holiday.

17. **Not reading the SaaS terms of service.** Discovered a client's data was being used to train the vendor's AI model. It was in the ToS.

18. **Over-reliance on WhatsApp for business communication.** No search, no audit trail, data on personal phones, employee leaves and takes the chat history.

19. **Ignoring performance until it's too late.** "The system is slow but it works" = customers leave = by the time you optimize, revenue is already lost.

20. **No incident response plan.** Site goes down at 2 AM. Nobody knows who to call, how to fix it, or how to communicate to customers.

### Technology Leadership Principles

**Principles I Live By After 20 Years:**

1. **Boring technology wins.** Use proven tools. Let startups find the bugs in new tech.

2. **The best system is the one people use.** A perfect system nobody uses is worse than a mediocre system everyone uses.

3. **Measure before optimizing.** Don't guess what's slow. Profile. Then fix the actual bottleneck.

4. **Security is a process, not a product.** No tool makes you secure. Culture, training, and vigilance do.

5. **Automate the second time.** First time: do it manually. Second time: write the script. There shouldn't be a third time.

6. **Simple > Complex > Complicated.** Simple is hard. Complex is sometimes necessary. Complicated means you've failed.

7. **Data is the asset, code is the liability.** Code rots. Data appreciates. Invest in data quality and portability.

8. **Production is sacred.** Every change to production must be deliberate, tested, and reversible.

9. **Communication is 50% of the CTO's job.** If the business doesn't understand what IT is doing and why, it's YOUR failure.

10. **Hire for attitude, train for skill.** A curious, humble developer with 2 years experience beats an arrogant expert every time.

---

## 15. Quick Reference Checklists

### New Employee IT Onboarding

- [ ] Create email account (Google Workspace / M365)
- [ ] Add to relevant Slack/Teams channels
- [ ] Issue laptop with disk encryption enabled
- [ ] Set up password manager account
- [ ] Enable MFA on all accounts
- [ ] Grant access to required systems (principle of least privilege)
- [ ] Add to VPN
- [ ] Schedule security awareness training
- [ ] Document all access granted in IT asset register
- [ ] Provide IT policies document for signature

### Employee Offboarding

- [ ] Disable all accounts IMMEDIATELY (within 1 hour of departure notification)
- [ ] Revoke VPN access
- [ ] Change shared passwords the employee had access to
- [ ] Collect all company devices
- [ ] Remote wipe company data from personal devices (if BYOD)
- [ ] Remove from all SaaS tools
- [ ] Transfer ownership of files, docs, and projects
- [ ] Revoke GitHub/GitLab access
- [ ] Update distribution lists
- [ ] Archive email (do not delete — may be needed for disputes)
- [ ] Document all access revoked in IT asset register

### Monthly IT Health Check

- [ ] Review and apply security patches
- [ ] Check backup completion logs
- [ ] Review monitoring alerts for patterns
- [ ] Check SSL certificate expiry dates
- [ ] Review user access (any dormant accounts?)
- [ ] Check disk space and capacity trending
- [ ] Review SaaS spend and unused licenses
- [ ] Check for dependency vulnerabilities (npm audit, etc.)
- [ ] Review and close stale support tickets
- [ ] Update IT documentation if anything changed

### Quarterly IT Review

- [ ] Backup restore test
- [ ] Review and update incident response plan
- [ ] Security training refresher
- [ ] Vendor SLA review
- [ ] License compliance audit
- [ ] Technical debt assessment
- [ ] Capacity planning review
- [ ] Update the "Bus Factor" document
- [ ] Review and update DNS records
- [ ] Disaster recovery tabletop exercise

---

*Last updated: 2026-03-27. This knowledge base is maintained from direct experience leading technology for HK SMEs across logistics, F&B, retail, fintech, and professional services. Costs and market rates are approximate and subject to change.*
