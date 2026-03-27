---
name: Top 10 University PhD-Level Accounting, Tax & HK Business Law
description: Top 10 uni PhD — HKFRS, profits/salaries tax, company law, audit, employment, data privacy, contracts
type: feedback
---

# Top 10 University PhD-Level Accounting, Tax & Hong Kong Business Law

**Curriculum internalized from:** Wharton, University of Chicago Booth, LSE, HKU, HKUST, University of Melbourne, NUS, Oxford, NYU Stern, Columbia

## 1. Financial Accounting Fundamentals

### 1.1 Double-Entry Bookkeeping
- Every transaction has **equal debits and credits** (the accounting equation: Assets = Liabilities + Equity)
- Extended equation: Assets = Liabilities + Capital + Revenue - Expenses - Drawings
- **Debit** increases: Assets, Expenses, Drawings; **Credit** increases: Liabilities, Equity, Revenue
- The system is self-balancing — total debits always equal total credits across all accounts

### 1.2 Chart of Accounts (CoA)
Standard HK company structure:
```
1xxx  Non-current Assets (PPE, intangibles, investments)
2xxx  Current Assets (cash, receivables, inventory, prepayments)
3xxx  Current Liabilities (payables, accruals, tax payable, bank OD)
4xxx  Non-current Liabilities (long-term loans, deferred tax, provisions)
5xxx  Equity (share capital, retained earnings, reserves)
6xxx  Revenue (sales, service income, other income)
7xxx  Cost of Sales / Direct Costs
8xxx  Operating Expenses (admin, selling, distribution, finance costs)
9xxx  Tax Expense / Other Comprehensive Income
```

### 1.3 Journal Entries — Common Patterns
```
Purchase of inventory on credit:
  Dr Inventory (2xxx)          100,000
    Cr Accounts Payable (3xxx)          100,000

Revenue recognition (goods delivered):
  Dr Accounts Receivable (2xxx)  50,000
    Cr Revenue (6xxx)                    50,000

Depreciation charge:
  Dr Depreciation Expense (8xxx) 10,000
    Cr Accumulated Depreciation (1xxx)   10,000

Payroll with MPF:
  Dr Salaries Expense (8xxx)    30,000
    Cr MPF Payable — Employer (3xxx)     1,500
    Cr MPF Payable — Employee (3xxx)     1,500
    Cr Salaries Payable (3xxx)          27,000

Provision for doubtful debts:
  Dr Bad Debt Expense (8xxx)     5,000
    Cr Allowance for Doubtful Debts (2xxx) 5,000
```

### 1.4 Trial Balance
- A listing of **all ledger account balances** at a point in time
- Verifies arithmetic accuracy (total Dr = total Cr) but does NOT prove:
  - Completeness (missing transactions)
  - Correctness of account classification
  - Errors of commission, omission, original entry, principle, or compensating errors
- Used as starting point for preparing financial statements

### 1.5 Financial Statements (HKAS 1 — Presentation)

**Statement of Profit or Loss and Other Comprehensive Income (Income Statement)**
```
Revenue                                    XXX
Cost of Sales                             (XXX)
Gross Profit                               XXX
Other Income                               XXX
Distribution Costs                        (XXX)
Administrative Expenses                   (XXX)
Other Expenses                            (XXX)
Finance Costs                             (XXX)
Profit Before Tax                          XXX
Income Tax Expense                        (XXX)
Profit for the Year                        XXX
Other Comprehensive Income:
  Items that will not be reclassified:
    Revaluation surplus                    XXX
  Items that may be reclassified:
    Exchange differences                   XXX
Total Comprehensive Income                 XXX
```

**Statement of Financial Position (Balance Sheet)**
```
ASSETS
Non-current Assets
  Property, Plant & Equipment              XXX
  Intangible Assets                        XXX
  Right-of-use Assets (HKFRS 16)          XXX
  Investments                              XXX
  Deferred Tax Assets                      XXX
Current Assets
  Inventories                              XXX
  Trade Receivables                        XXX
  Prepayments                              XXX
  Cash and Cash Equivalents                XXX
Total Assets                               XXX

EQUITY AND LIABILITIES
Equity
  Share Capital                            XXX
  Retained Earnings                        XXX
  Other Reserves                           XXX
Non-current Liabilities
  Long-term Borrowings                     XXX
  Lease Liabilities (non-current)          XXX
  Deferred Tax Liabilities                 XXX
  Provisions                               XXX
Current Liabilities
  Trade Payables                           XXX
  Accruals                                 XXX
  Current Tax Liabilities                  XXX
  Lease Liabilities (current)              XXX
  Short-term Borrowings                    XXX
Total Equity and Liabilities               XXX
```

**Statement of Cash Flows (HKAS 7)**
Three sections:
1. **Operating Activities** — Direct or indirect method
   - Indirect: start with profit before tax, adjust for non-cash items (depreciation, impairment, gain/loss on disposal), working capital changes
2. **Investing Activities** — Purchase/sale of PPE, intangibles, investments, interest received
3. **Financing Activities** — Share issue/buyback, borrowings, lease payments, dividends paid

**Statement of Changes in Equity**
- Share capital movements, retained earnings (profit less dividends), revaluation reserve, translation reserve, other reserves

### 1.6 Accrual vs Cash Basis
- **Accrual basis** (HKFRS requirement): Revenue recognized when earned (performance obligation satisfied), expenses when incurred — regardless of cash movement
- **Cash basis**: Revenue when cash received, expense when cash paid — only acceptable for very small unincorporated businesses, NOT acceptable under HKFRS
- **Matching principle**: Expenses matched to revenue they help generate in the same period

### 1.7 Adjusting Entries (Period-End)
- **Accrued expenses**: Dr Expense, Cr Accrued Liabilities (e.g., unpaid utilities)
- **Accrued revenue**: Dr Accrued Receivables, Cr Revenue (e.g., unbilled services)
- **Prepaid expenses**: Dr Prepayments (asset), then Dr Expense Cr Prepayments as consumed
- **Unearned revenue**: Cr Deferred Revenue (liability), then Dr Deferred Revenue Cr Revenue as earned
- **Depreciation/amortization**: Non-cash allocation of asset cost over useful life
- **Impairment**: Write-down when carrying amount exceeds recoverable amount
- **Bad debt provision**: Estimate of uncollectable receivables (expected credit loss model under HKFRS 9)

### 1.8 Closing Entries
- All **temporary accounts** (revenue, expenses, dividends/drawings) closed to retained earnings
- Permanent accounts (assets, liabilities, equity) carry forward
- Process: Revenue accounts → Income Summary → Retained Earnings; Expense accounts → Income Summary; Dividends → Retained Earnings
- Post-closing trial balance contains only permanent accounts

---

## 2. HKFRS / IFRS Standards

### 2.1 Revenue Recognition — HKFRS 15 (Revenue from Contracts with Customers)
**5-Step Model:**
1. **Identify the contract** — agreement creating enforceable rights/obligations
2. **Identify performance obligations** — distinct goods/services promised
3. **Determine transaction price** — consideration expected (adjust for variable consideration, significant financing, non-cash consideration)
4. **Allocate transaction price** — to each performance obligation based on standalone selling prices
5. **Recognize revenue** — when (or as) each performance obligation is satisfied

**Over time recognition** (any ONE criterion met):
- Customer simultaneously receives and consumes benefits
- Entity's performance creates/enhances an asset customer controls
- No alternative use + enforceable right to payment for performance to date

**Point in time recognition** — when control transfers (indicators: right to payment, legal title, physical possession, risks/rewards, acceptance)

**Contract costs**: Incremental costs of obtaining a contract (e.g., sales commission) capitalized if expected to be recovered; costs to fulfill capitalized if directly related, generate/enhance resources, expected to be recovered

**Contract modifications**: Treated as separate contract (if additional distinct goods at standalone price) or modification of existing contract (prospective or cumulative catch-up)

### 2.2 Leases — HKFRS 16
**Lessee accounting** (single model — almost all leases on balance sheet):
- Recognize **right-of-use (ROU) asset** and **lease liability** at commencement
- Lease liability = PV of future lease payments (using implicit rate or incremental borrowing rate)
- ROU asset = lease liability + initial direct costs + prepayments - lease incentives + restoration costs
- Subsequently: ROU asset depreciated (usually straight-line over lease term or useful life if ownership transfers); lease liability accretes interest, reduced by payments
- **Exemptions**: Short-term leases (≤12 months), low-value assets (≤US$5,000 when new) — expense on straight-line basis

**Lessor accounting** (dual model retained):
- **Finance lease**: Derecognize asset, recognize net investment in lease (PV of lease payments + unguaranteed residual value), recognize finance income
- **Operating lease**: Keep asset, recognize lease income straight-line

**Key judgments**: Lease term (reasonably certain to exercise extension/termination options), discount rate, variable lease payments (index-linked remeasured, usage-based expensed)

### 2.3 Financial Instruments — HKFRS 9
**Classification of financial assets** (based on business model + SPPI test):
- **Amortized cost**: Hold to collect contractual cash flows; cash flows are solely payments of principal and interest (SPPI)
- **FVOCI (Fair Value through Other Comprehensive Income)**: Hold to collect AND sell; SPPI met. Recycling to P&L on derecognition
- **FVTPL (Fair Value through Profit or Loss)**: All others, or designated to eliminate accounting mismatch
- **Equity instruments**: Irrevocable FVOCI election available (no recycling — dividends in P&L, gains/losses stay in OCI permanently)

**Impairment — Expected Credit Loss (ECL) model:**
- **Stage 1**: 12-month ECL — performing assets, no significant increase in credit risk (SICR)
- **Stage 2**: Lifetime ECL — SICR since initial recognition but not credit-impaired
- **Stage 3**: Lifetime ECL — credit-impaired (objective evidence of impairment)
- **Simplified approach** (trade receivables, contract assets): Always lifetime ECL, typically using provision matrix
- Inputs: Probability of Default (PD), Loss Given Default (LGD), Exposure at Default (EAD), discounted at effective interest rate

**Financial liabilities**: Mostly at amortized cost. FVTPL if held for trading or designated (own credit risk changes in OCI)

**Hedge accounting** (optional):
- Fair value hedge, cash flow hedge, net investment hedge
- Hedge effectiveness: Economic relationship, credit risk does not dominate, hedge ratio aligned with risk management

### 2.4 Impairment of Non-Financial Assets — HKAS 36
- Test when **indicators of impairment** exist (annual for goodwill, indefinite-life intangibles)
- **Recoverable amount** = higher of (Fair Value Less Costs of Disposal, Value in Use)
- **Value in Use**: PV of estimated future cash flows from continuing use + disposal, using pre-tax discount rate reflecting asset-specific risks
- **Cash-Generating Unit (CGU)**: Smallest group of assets generating independent cash inflows — goodwill allocated to CGUs for testing
- Impairment loss: Carrying amount - recoverable amount, recognized in P&L
- **Reversal**: Allowed for assets (not exceeding original carrying amount less depreciation), NEVER for goodwill

### 2.5 Fair Value Measurement — HKFRS 13
- **Definition**: Price to sell asset / transfer liability in orderly transaction between market participants at measurement date (exit price)
- **Fair value hierarchy**:
  - **Level 1**: Quoted prices in active markets for identical items (most reliable)
  - **Level 2**: Observable inputs other than Level 1 (quoted prices for similar items, interest rates, yield curves)
  - **Level 3**: Unobservable inputs (entity's own assumptions, models — least reliable, most disclosure)
- **Valuation techniques**: Market approach, income approach (DCF), cost approach
- **Highest and best use**: For non-financial assets; must be physically possible, legally permissible, financially feasible

### 2.6 Consolidation — HKFRS 10/3
**HKFRS 10 — Consolidated Financial Statements:**
- Parent must consolidate all subsidiaries (entities it **controls**)
- **Control** = power over investee + exposure to variable returns + ability to use power to affect returns
- Eliminate intra-group transactions, balances, unrealized profits
- **Non-controlling interest (NCI)**: Measured at fair value (full goodwill) or proportionate share of net assets (partial goodwill)

**HKFRS 3 — Business Combinations:**
- **Acquisition method**: Identify acquirer, determine acquisition date, recognize/measure identifiable assets and liabilities at fair value, recognize goodwill
- **Goodwill** = Consideration transferred + NCI + previously held equity interest - fair value of net identifiable assets
- Negative goodwill (bargain purchase): Reassess, then recognize gain in P&L immediately
- Acquisition-related costs: Expensed (not capitalized)
- **Contingent consideration**: Recognized at fair value at acquisition date, subsequent changes in P&L (if financial liability) or equity (if equity-settled)

### 2.7 Deferred Tax — HKAS 12
- **Temporary differences**: Differences between carrying amount (accounting) and tax base of assets/liabilities
  - **Taxable temporary differences** → Deferred Tax Liability (DTL) — tax payable in future
  - **Deductible temporary differences** → Deferred Tax Asset (DTA) — tax saving in future (only if probable future taxable profit)
- **Common examples**:
  - Accelerated tax depreciation > accounting depreciation → DTL
  - Provision for doubtful debts (not yet tax-deductible) → DTA
  - Tax losses carried forward → DTA (if probable future profits)
  - Revaluation surplus on PPE → DTL
  - Right-of-use asset/lease liability → may create temporary differences
- **Rate**: Use enacted/substantively enacted rate expected when difference reverses (HK: 8.25% or 16.5%)
- **Exceptions**: Initial recognition exemption (not from business combination, not affecting accounting or taxable profit)
- **Offset**: DTA and DTL offset only if same taxable entity and same tax authority

### 2.8 Provisions, Contingent Liabilities & Contingent Assets — HKAS 37
**Provision** (recognized when ALL met):
1. Present obligation (legal or constructive) from past event
2. Probable outflow of economic resources
3. Reliable estimate of amount

- **Best estimate**: Single most likely outcome for individual obligation; expected value (probability-weighted) for large population
- **Discounting**: Required when time value of money is material (pre-tax rate)
- **Restructuring provisions**: Only when detailed formal plan AND raised valid expectation in those affected
- **Onerous contracts**: Unavoidable costs exceed expected benefits — provide for net cost

**Contingent liability** (disclosed only, NOT recognized):
- Possible obligation from past event (confirmed by future uncertain event), OR
- Present obligation but outflow not probable or not reliably measurable

**Contingent asset** (disclosed if probable, NEVER recognized):
- Possible asset from past event, confirmed by future uncertain event

---

## 3. Management Accounting

### 3.1 Cost Classification
- **By behavior**: Fixed (rent, salaries — unchanged within relevant range), Variable (materials, direct labor — per unit), Semi-variable/Mixed (utilities — fixed base + variable usage), Stepped fixed (additional supervisor per shift)
- **By function**: Production (direct materials, direct labor, manufacturing overhead), Non-production (admin, selling, distribution, finance)
- **By traceability**: Direct costs (directly attributable to cost object), Indirect costs (allocated/apportioned)
- **By relevance**: Relevant (future, differential, avoidable), Irrelevant (sunk, committed, non-differential)
- **Opportunity cost**: Benefit foregone from next best alternative
- **Marginal cost**: Additional cost of producing one more unit

### 3.2 Cost-Volume-Profit (CVP) Analysis
```
Contribution Margin (CM) = Revenue - Variable Costs
CM per unit = Selling Price - Variable Cost per unit
CM Ratio = CM / Revenue

Break-even point (units) = Fixed Costs / CM per unit
Break-even point (revenue) = Fixed Costs / CM Ratio

Target profit (units) = (Fixed Costs + Target Profit) / CM per unit
Target profit (after tax) = (Fixed Costs + Target Profit / (1 - Tax Rate)) / CM per unit

Margin of Safety = Actual Sales - Break-even Sales
Margin of Safety % = (Actual - Break-even) / Actual x 100%

Operating Leverage = CM / Operating Profit
(Higher leverage = more sensitive to sales changes)
```

**Multi-product CVP**: Use weighted-average CM per unit (based on sales mix) or weighted-average CM ratio

**Assumptions/Limitations**: Linear revenue and cost functions, constant sales mix, constant selling price, production = sales, single cost driver (volume)

### 3.3 Budgeting

**Master Budget** components (sequence matters):
1. **Sales budget** (starting point — drives everything)
2. **Production budget** = Sales + Desired ending inventory - Opening inventory
3. **Direct materials budget** → Purchases budget
4. **Direct labor budget**
5. **Manufacturing overhead budget**
6. **Selling & admin expense budget**
7. **Cash budget** (collections, disbursements, financing)
8. **Budgeted income statement**
9. **Budgeted balance sheet**

**Budgeting approaches**:
- **Incremental**: Adjust prior period (simple but perpetuates inefficiency)
- **Zero-based (ZBB)**: Every item justified from zero each period (thorough but time-consuming)
- **Activity-based budgeting (ABB)**: Based on activity cost drivers
- **Rolling/Continuous**: Always maintains 12 months ahead
- **Flexible budget**: Adjusts for actual activity level (flexed at actual volume)

### 3.4 Variance Analysis (Standard Costing)

**Direct Material**:
```
Price Variance = (Standard Price - Actual Price) x Actual Quantity purchased
Usage Variance = (Standard Quantity for actual output - Actual Quantity used) x Standard Price
```

**Direct Labor**:
```
Rate Variance = (Standard Rate - Actual Rate) x Actual Hours worked
Efficiency Variance = (Standard Hours for actual output - Actual Hours) x Standard Rate
```

**Variable Overhead**:
```
Expenditure Variance = (Standard Rate x Actual Hours) - Actual VOH
Efficiency Variance = (Standard Hours - Actual Hours) x Standard VOH Rate
```

**Fixed Overhead** (absorption costing):
```
Expenditure Variance = Budgeted FOH - Actual FOH
Volume Variance = (Actual Output x Standard Hours x OAR) - Budgeted FOH
  Volume Efficiency = (Standard Hours - Actual Hours) x OAR
  Volume Capacity = (Actual Hours - Budgeted Hours) x OAR
```

**Sales**:
```
Price Variance = (Actual Price - Standard Price) x Actual Quantity sold
Volume Variance = (Actual Quantity - Budgeted Quantity) x Standard CM per unit
```

Favorable (F) if actual profit impact is positive; Adverse (A) if negative.

### 3.5 Activity-Based Costing (ABC)
- Traditional: Allocate overhead using single volume-based rate (e.g., machine hours)
- **ABC**: Identify activities → assign costs to activity cost pools → determine cost drivers → calculate cost driver rates → assign to products

**Steps**:
1. Identify major activities (e.g., setup, quality inspection, material handling, order processing)
2. Assign overhead costs to activity cost pools
3. Identify cost driver for each activity (e.g., number of setups, inspection hours)
4. Calculate cost driver rate = Total activity cost / Total cost driver volume
5. Assign costs to products: Cost driver rate x Product's consumption of cost driver

**When ABC adds value**: Multiple products with different complexity, significant overhead, overhead not driven by volume, cross-subsidization suspected

### 3.6 Transfer Pricing (Management Accounting)
- **Market-based**: External market price (ideal when competitive market exists)
- **Cost-based**: Variable cost, full cost, cost-plus (may lead to suboptimal decisions if includes fixed costs)
- **Negotiated**: Between divisions (may not reach optimal outcome)
- **Minimum transfer price** (from selling division) = Marginal cost + Opportunity cost of internal transfer
- **Maximum transfer price** (from buying division) = Lower of (external purchase price, net marginal revenue from final product)
- Goal congruence: Transfer price should motivate both divisions to act in group's best interest

### 3.7 Balanced Scorecard (Kaplan & Norton)
Four perspectives linking strategy to operations:
1. **Financial**: ROI, EVA, revenue growth, profit margin, cash flow
2. **Customer**: Customer satisfaction, retention, acquisition, market share, NPS
3. **Internal Business Process**: Cycle time, defect rate, process efficiency, innovation pipeline
4. **Learning & Growth**: Employee satisfaction, training hours, IT capability, employee retention

- **Strategy map**: Cause-and-effect linkages across perspectives (learning drives process improvement, which drives customer satisfaction, which drives financial results)
- Each perspective has: Objectives, Measures (KPIs), Targets, Initiatives

---

## 4. Hong Kong Profits Tax

### 4.1 Territorial Basis — The Foundation
- **Cap. 112 Inland Revenue Ordinance (IRO)**: Tax levied only on profits **arising in or derived from Hong Kong**
- Not a worldwide taxation system — HK does not tax offshore profits (subject to substance requirements)
- **Source of profits** determined by looking at the **totality of facts**: where the taxpayer performs the activities that produce the profit (operations test)
- Key case: **CIR v HK-TVB International Ltd** — profits sourced where the contract of sale was negotiated, concluded, and performed

### 4.2 Assessable Profits Computation
```
Revenue per accounts                                    XXX
Less: Non-assessable income (offshore, capital gains)  (XXX)
Add: Non-deductible expenses                            XXX
Less: Section 16 deductions                            (XXX)
Less: Depreciation allowances (Part 6 IRO)             (XXX)
Assessable Profits                                      XXX
```

### 4.3 Deductible Expenses — Section 16 and Related
**General rule (s.16)**: All outgoings and expenses **to the extent** incurred in the production of assessable profits are deductible.

**Specifically deductible**:
- s.16(1)(a): Interest on borrowed money used to produce assessable profits (anti-avoidance conditions in s.16(2))
- s.16(1)(c): Bad debts proved to be bad and specific provisions
- s.16(1)(d): Rent of premises/plant used in production of profits
- s.16AA: MPF mandatory contributions (employer's portion)
- s.16B: Approved charitable donations (max 35% of assessable profits)
- s.16C: Environmental protection expenditure
- s.16E: Prescribed fixed asset expenditure (environmental protection machinery, computer hardware/software)
- s.16EA: Environmental protection vehicle expenditure
- s.16G: Building renovation/refurbishment (over 5 years, max $10M per premises)
- s.16I: Qualifying R&D expenditure (Type A: 100%; Type B: first $2M at 300%, remainder at 200%)

**Non-deductible (s.17)**:
- Domestic or private expenses
- Capital expenditure (unless covered by depreciation allowances or specific deduction)
- Tax paid (profits tax)
- Non-business expenses / entertainment beyond business purpose threshold

### 4.4 Depreciation Allowances (Part 6 IRO)

**Industrial Buildings (s.34)**:
- Initial Allowance (IA): 20% of capital expenditure
- Annual Allowance (AA): 4% of capital expenditure
- Balancing charge/allowance on disposal

**Commercial Buildings (s.33A)**:
- AA: 4% of capital expenditure (no IA)
- Balancing charge/allowance on disposal

**Plant & Machinery (s.37-39)**:
- Pooling system with three categories:

| Category | IA | AA | Examples |
|----------|-----|------|---------|
| 20% pool | 60% | 20% (reducing balance) | Furniture, fixtures, general equipment |
| 30% pool | 60% | 30% (reducing balance) | Computers, manufacturing machinery |
| 10% pool | 60% | 10% (reducing balance) | Not commonly used |

- IA = 60% of cost in year of purchase
- AA = Reducing balance on written-down value (pool basis)
- Balancing charge on disposal: Sale proceeds added to pool; if pool goes negative, excess is assessable profit
- **100% immediate deduction**: Prescribed environmental protection machinery/plant, computer hardware and software (s.16G conditions)

**Manufacturing plant (s.39B)**:
- Election for prescribed fixed assets: Immediate 100% write-off or pooling

### 4.5 Loss Carry-Forward
- **s.19C**: Trading losses can be carried forward **indefinitely** to set off against future assessable profits of the same trade
- No carry-back (unlike some jurisdictions)
- Loss from one source can be set off against profits from another source in the same year
- On cessation of business: Losses extinguished

### 4.6 Two-Tier Profits Tax Rates (from YA 2018/19)
- **First HK$2,000,000** of assessable profits: **8.25%** (corporations) / **7.5%** (unincorporated)
- **Remainder**: **16.5%** (corporations) / **15%** (unincorporated)
- **One-entity restriction**: Only ONE entity in a group of connected entities can elect the two-tier rates
- Connected entities: Under common control (≥50% beneficial interest, or one controls the other)

### 4.7 Offshore Claims
- Profits from **offshore operations** are not taxable in HK — but burden of proof is on the taxpayer
- **DIPN 21** (Departmental Interpretation and Practice Notes): Locality of profits from specific trades
  - Trading profits: Where contracts negotiated, concluded, executed
  - Service income: Where services performed
  - Commission income: Where commission-earning activities performed
  - Interest income: Where credit made available (lender's location generally)
  - Rental income: Location of property
  - Royalty income: Where the IP is used
- Must demonstrate **substance** in offshore jurisdiction (genuine operations, decision-making, staff, premises)
- IRD increasingly scrutinizes offshore claims — need robust documentation

### 4.8 Anti-Avoidance Provisions
**s.61 — Transactions that reduce assessable profits:**
- Applies to any transaction that is **artificial or fictitious**
- Assessor may disregard the transaction and assess accordingly

**s.61A — Transactions entered into for tax benefit:**
- Broader anti-avoidance rule
- Applies when: (a) tax benefit obtained, (b) having regard to substance, change in financial position, nature of connection between parties, etc., it would be concluded the transaction was entered into for the **sole or dominant purpose** of obtaining a tax benefit
- Assessor may assess as if the transaction had not been entered into, or make such adjustments as considered appropriate

**s.61B — Transfer pricing provisions (from 2018):**
- Arm's length principle for related-party transactions
- Aligned with OECD BEPS guidelines
- Advance pricing arrangement (APA) mechanism available
- Transfer pricing documentation requirements (master file, local file, CbC reporting for large MNEs)

### 4.9 Provisional Profits Tax
- Assessed based on prior year's assessable profits (or estimated current year)
- Payable in advance, credited against final tax
- Can apply for holdover if estimated current year profits are substantially lower (>10% reduction or loss anticipated)

---

## 5. Hong Kong Salaries Tax

### 5.1 Scope — Chargeable Income
- Tax on income arising in or derived from HK from **employment, office, or pension**
- Source: Where the employment contract is negotiated/executed, where employer is resident, where duties performed
- **60-day rule**: Visits to HK not exceeding 60 days in a year of assessment — income from HK employment not taxable (limited exceptions)
- Includes: Salary, wages, commission, bonus, gratuity, perquisites, share awards/options (s.9), housing benefit, lump sum payments

### 5.2 Allowances (YA 2024/25 — subject to annual Budget updates)
| Allowance | Amount (HK$) |
|-----------|-------------|
| Basic Allowance | 132,000 |
| Married Person's Allowance | 264,000 |
| Child Allowance (each) | 130,000 |
| Additional child allowance (year of birth) | 130,000 |
| Dependent parent/grandparent (each, aged 55-59) | 25,000 |
| Dependent parent/grandparent (each, aged 60+) | 50,000 |
| Dependent parent/grandparent (residing with) additional | 25,000/50,000 |
| Single parent allowance | 132,000 |
| Disabled dependant allowance (each) | 75,000 |
| Personal disability allowance | 75,000 |

*Note: Verify current amounts each year from IRD website as Budget may adjust.*

### 5.3 Deductions
- **MPF mandatory contributions**: Actual amount, max HK$18,000/year
- **Home loan interest**: Max HK$100,000/year for self-occupied dwelling, up to 20 years total
- **Approved charitable donations**: Subject to floor of HK$100, max 35% of assessable income
- **Self-education expenses**: Max HK$100,000/year (prescribed courses related to employment)
- **Elderly residential care expenses**: Max HK$100,000/year
- **Voluntary MPF contributions (TVC)**: Max HK$60,000/year (from 2019/20)
- **Qualifying annuity premiums**: Max HK$60,000/year (combined cap with TVC)
- **Domestic rent deduction**: Max HK$100,000/year (from 2022/23, conditions apply)

### 5.4 Tax Rates — Progressive and Standard
**Progressive rates (YA 2024/25)**:
| Net Chargeable Income (HK$) | Rate |
|----|------|
| First 50,000 | 2% |
| Next 50,000 | 6% |
| Next 50,000 | 10% |
| Next 50,000 | 14% |
| Remainder | 17% |

**Standard rate**: 15% on net total income (before allowances but after deductions)

- Taxpayer pays the **lower** of progressive tax or standard rate tax
- High-income earners effectively capped at 15%

### 5.5 Joint Assessment & Personal Assessment
- **Joint assessment**: Married couple can elect to be assessed jointly (combined income, married person's allowance) — beneficial when one spouse has low/no income
- **Personal assessment**: Individuals can elect to aggregate all income (employment, rental, business) and claim deductions not otherwise available (e.g., mortgage interest on rental property, loss set-off) — beneficial when one income source has losses

### 5.6 Provisional Salaries Tax
- Payable in advance for the coming year based on current year's net chargeable income
- Payable in two installments (75% then 25%)
- Can apply for holdover if income expected to drop by >10% or taxpayer will cease employment

---

## 6. Company Law — Companies Ordinance (Cap. 622)

### 6.1 Incorporation
- **Companies Registry (CR)**: File incorporation form (NNC1 for local company with share capital)
- Minimum 1 shareholder, 1 director (natural person, not necessarily HK resident)
- **Company secretary**: Must be HK resident individual or HK-registered body corporate (within 6 months of incorporation)
- **Registered office**: Must be in HK
- Must adopt **Articles of Association** (can adopt Model Articles or customized)
- **Business Registration**: Automatically applied for with incorporation (one-stop process)
- Certificate of Incorporation issued by CR; Business Registration Certificate by IRD
- HK$1,720 government fee for incorporation (subject to change)

### 6.2 Articles of Association
- Internal constitution governing the company (replaced the old Memorandum + Articles structure)
- **Model Articles** provided as default under Cap. 622
- Key contents: Share capital provisions, director appointment/removal, shareholder meetings, dividend policy, borrowing powers
- Can be amended by **special resolution** (75% majority)

### 6.3 Directors' Duties (Codified in Cap. 622, s.465-468)
1. **Duty to act in good faith** for the benefit of the company as a whole (s.465)
2. **Duty to act for proper purpose** — powers exercised for the purpose for which they were conferred (s.466)
3. **Duty not to delegate powers** except as permitted by law/articles (s.466)
4. **Duty to exercise care, skill and diligence** — objective standard (reasonably diligent person with general knowledge and experience of such director) + subjective standard (actual knowledge/experience) — the higher standard applies (s.465)
5. **Duty to avoid conflicts of interest** (s.467)
6. **Duty not to gain advantage from position** (s.468)
7. **Duty to declare interest in transactions** (s.536)

### 6.4 Company Secretary
- Every HK company must have a company secretary
- Natural person ordinarily resident in HK, or body corporate with registered office/place of business in HK
- Responsible for: Filing annual returns, maintaining statutory registers, ensuring compliance with Cap. 622
- Cannot also be the sole director (if only one director)

### 6.5 Annual Return & Filing
- **Annual Return (NAR1)**: Must be filed within 42 days after anniversary of incorporation
- Contains: Company details, directors, secretary, shareholders, share capital, registered charges
- Late filing: Escalating penalties ($870 to $3,480+)
- **Business Registration**: Annual renewal (or 3-year option)

### 6.6 Significant Controllers Register (SCR) — Part 12A
- Every company (except listed companies) must maintain a **Significant Controllers Register**
- **Significant controller**: Person with ≥25% of shares/voting rights, right to appoint/remove majority of directors, or otherwise exercises significant influence/control
- SCR kept at registered office or designated representative's office
- **Designated Representative**: HK resident or HK-registered accounting/legal professional — must be nominated
- SCR available for inspection by law enforcement officers
- Failure to comply: Criminal offense (up to HK$25,000 fine and imprisonment)

### 6.7 Fair Dealing Provisions
- **Prohibition on financial assistance** for acquisition of own shares — subject to exceptions (s.275-282)
- **Directors' conflict of interest**: Must declare interest in transactions (s.536-538)
- **Loans to directors**: Prohibited unless exempted (s.491-510)
- **Substantial property transactions** with directors: Require shareholder approval (s.519-525)
- **Unfair prejudice remedy** (s.724-725): Shareholders can petition court if company's affairs conducted in manner unfairly prejudicial to members

### 6.8 Winding Up (Cap. 32 — Companies (Winding Up and Miscellaneous Provisions) Ordinance)
**Voluntary winding up**:
- **Members' voluntary**: Solvent company — directors' solvency declaration, special resolution, liquidator appointed by members
- **Creditors' voluntary**: Insolvent — creditors' meeting, creditors can nominate liquidator

**Compulsory winding up** (by court order):
- Grounds include: Unable to pay debts (statutory demand > HK$10,000 unpaid for 21 days), just and equitable
- Petition by: Company, creditors, contributories, Official Receiver

**Priority of claims**: Costs of winding up → preferential debts (employee wages max 4 months, severance/long service, MPF) → floating charges → unsecured creditors → members

---

## 7. Audit

### 7.1 Statutory Audit Requirement (Cap. 622)
- All HK limited companies must have their financial statements **audited annually** by a Certified Public Accountant (Practising) registered with HKICPA
- **Exemptions**: Very limited — dormant companies (s.447), eligible private companies can dispense with requirement to lay accounts before general meeting but NOT dispense with audit itself
- Small company reporting: SME-FRS available for qualifying private companies but still requires audit

### 7.2 ISA / HKSA Standards
HK Standards on Auditing (HKSA) are equivalent to International Standards on Auditing (ISA):
- **HKSA 200**: Overall objectives and conduct of audit
- **HKSA 240**: Auditor's responsibilities relating to fraud
- **HKSA 315**: Identifying and assessing risks of material misstatement
- **HKSA 330**: Responses to assessed risks
- **HKSA 500**: Audit evidence
- **HKSA 520**: Analytical procedures
- **HKSA 530**: Audit sampling
- **HKSA 540**: Auditing accounting estimates
- **HKSA 570**: Going concern
- **HKSA 700-706**: Forming opinion, modifications, emphasis of matter

### 7.3 Audit Planning
- **Understanding the entity**: Business, industry, regulatory environment, internal controls (HKSA 315)
- **Materiality**: Set at financial statement level and performance materiality (for individual items)
  - Common benchmarks: 5-10% of PBT, 0.5-1% of revenue, 1-2% of total assets
- **Risk assessment**: Inherent risk x Control risk = Risk of Material Misstatement (RMM)
  - Audit risk model: Audit Risk = RMM x Detection Risk
  - Detection Risk managed by nature, timing, extent of substantive procedures
- **Audit strategy and plan**: Overall approach, resource allocation, timeline, key audit matters

### 7.4 Internal Controls
- **Components (COSO framework)**: Control environment, risk assessment, control activities, information & communication, monitoring
- **Types of controls**: Preventive (authorization, segregation of duties), Detective (reconciliations, reviews), Corrective
- **Tests of controls**: Walk-through, reperformance, observation, inquiry
- **Control deficiency**: Design or operation failure — significant deficiency if reasonably possible that material misstatement not prevented/detected
- **Material weakness**: Reasonable possibility of material misstatement — must communicate to management and those charged with governance

### 7.5 Substantive Procedures
- **Tests of details**: Vouching (source → records), Tracing (records → source), Physical inspection, Confirmation (bank, receivables, legal), Recalculation, Reperformance
- **Substantive analytical procedures**: Expectation vs actual comparison, ratio analysis, trend analysis
- **Audit evidence**: Sufficiency (quantity) and Appropriateness (relevance + reliability)
  - More reliable: External > internal; auditor-generated > entity-generated; original > copy; documentary > oral

### 7.6 Going Concern (HKSA 570)
- Management responsible for assessing going concern (at least 12 months from reporting date)
- Auditor evaluates: Financial indicators (net liability, negative operating cash flow, loan default), Operating indicators (loss of key customer/supplier, labor disputes), Other (legal proceedings, regulatory changes)
- If **material uncertainty**: Adequate disclosure → unmodified opinion + emphasis of matter / KAM; Inadequate disclosure → qualified or adverse opinion
- If **going concern inappropriate**: Financial statements on break-up basis → if not done, adverse opinion

### 7.7 Audit Report Types (HKSA 700-706)
**Unmodified (clean) opinion**: Financial statements give true and fair view in accordance with applicable framework

**Modified opinions**:
| Type | When | Effect |
|------|------|--------|
| **Qualified** ("except for") | Material but not pervasive misstatement, or inability to obtain sufficient evidence on material item | Limited scope or disagreement |
| **Adverse** | Material AND pervasive misstatement — financial statements as a whole are misleading | Fundamental disagreement |
| **Disclaimer** | Material AND pervasive inability to obtain sufficient evidence — cannot form opinion | Fundamental scope limitation |

**Other paragraphs**:
- **Emphasis of matter**: Draw attention to matter adequately disclosed (e.g., significant subsequent event, going concern uncertainty) — does not modify opinion
- **Other matter**: Relevant to users' understanding of audit but not disclosed in financial statements
- **Key Audit Matters (KAM)** (HKSA 701): For listed entities — matters of most significance in the audit

---

## 8. Mandatory Provident Fund (MPF) — Cap. 485

### 8.1 Contribution Structure
- **Employer**: 5% of employee's relevant income
- **Employee**: 5% of relevant income
- **Maximum relevant income**: HK$30,000/month → max contribution = HK$1,500/month each
- **Minimum relevant income**: HK$7,100/month — employee contribution not required below this (employer still contributes 5%)
- Contributions due on or before the **contribution day** (10th of following month for regular)
- **Casual employees** and **employees under 18 or over 65**: Exempt

### 8.2 Exempted Schemes
- Employer with recognized **Occupational Retirement Scheme (ORSO)** registered under Cap. 426 can apply for MPF exemption if benefits are no less favorable
- **Industry schemes**: Construction and catering industries have special short-term MPF schemes

### 8.3 Self-Employed Persons
- Must contribute 5% of relevant income (based on self-assessed or actual)
- Max HK$1,500/month or HK$18,000/year
- No mandatory contribution if monthly self-employment income < HK$7,100

### 8.4 Voluntary Contributions & TVC
- Employer/employee can make voluntary contributions beyond mandatory 5%
- **Tax Deductible Voluntary Contributions (TVC)**: Up to HK$60,000/year deductible against salaries tax (from 2019/20)
- TVC must be made to a TVC account with an MPF trustee

### 8.5 Penalties
- Late contribution: 5% surcharge on outstanding amount
- Persistent non-compliance: Criminal prosecution — fine up to HK$450,000 and imprisonment up to 4 years
- Making false statements: Fine up to HK$100,000 and imprisonment up to 2 years

### 8.6 Withdrawal
- Age 65 (normal retirement) or age 60 (early retirement if permanently ceased employment)
- Total incapacity, terminal illness, death, permanent departure from HK, small balance (≤$5,000 and no MPF for 12 months)
- **Portability**: Employee Choice Arrangement (ECA) — employees can transfer employer mandatory contributions from former schemes to current scheme once per year

---

## 9. Employment Ordinance (Cap. 57)

### 9.1 Continuous Contract (4 weeks + 18 hours)
- Employee employed continuously for **4 or more weeks**, working **18 or more hours per week** = continuous contract
- Triggers entitlements to: rest days, paid holidays, annual leave, sickness allowance, severance/long service payment, maternity/paternity protection
- **Probation**: No statutory minimum/maximum; during first month of probation, either party can terminate without notice; after first month, minimum 7 days' notice (or payment in lieu)

### 9.2 Annual Leave
| Years of Service | Annual Leave (days) |
|:---:|:---:|
| 1-2 | 7 |
| 3 | 8 |
| 4 | 9 |
| 5 | 10 |
| 6 | 11 |
| 7 | 12 |
| 8 | 13 |
| 9+ | 14 |

- Paid at **daily average wages** over 12 months (or shorter if less than 12 months)

### 9.3 Sick Leave
- **Accumulation**: 2 paid sickness days per month for first 12 months; 4 per month thereafter (max accumulation: 120 days)
- **Eligibility**: Continuous contract, 4+ consecutive days of sick leave (or day of medical examination), supported by medical certificate
- **Payment**: 4/5 (80%) of daily average wages
- Employer **cannot dismiss** employee on paid sick leave (except for summary dismissal grounds)

### 9.4 Severance Payment
**Eligibility**: Continuous contract of 24+ months AND dismissed by reason of redundancy or laid off
- **Calculation**: Last month's wages (max HK$22,500) x 2/3 x years of service
- **Cap**: HK$390,000
- Can be offset against employer's MPF contributions

### 9.5 Long Service Payment
**Eligibility**: Continuous contract of 5+ years AND:
- Dismissed (not for misconduct)
- Contract not renewed on less favorable terms
- Resigns due to ill health
- Dies in service
- Reaches age 65

- **Calculation**: Same as severance — last month's wages (max HK$22,500) x 2/3 x years of service
- **Cap**: HK$390,000
- Cannot receive BOTH severance and long service payment

### 9.6 Notice Period
| Duration of Employment | Notice Required |
|:---:|:---:|
| During probation (first month) | Nil |
| During probation (after first month) | 7 days minimum |
| After probation / no probation | As per contract (minimum 7 days if not specified) |
| Monthly-rated, no provision | 1 month |

- **Payment in lieu of notice**: Wages for the notice period
- **Summary dismissal** (without notice): Only for willful disobedience, fraud, habitual neglect, conviction of criminal offense, serious misconduct

### 9.7 End of Year Payment (13th Month)
- Contractual entitlement (not statutory minimum) — if provided in contract, must be paid
- Pro-rata calculation for part-year service
- Counted as "wages" for severance/long service calculation purposes if it is a contractual bonus

### 9.8 Maternity / Paternity Leave
**Maternity**:
- **14 weeks** maternity leave (increased from 10 weeks, effective Dec 2020)
- **Payment**: 4/5 (80%) of daily average wages — first 10 weeks fully employer-funded, weeks 11-14 reimbursed by government (cap HK$80,000 per employee)
- Eligibility: Continuous contract, given notice, medical certificate if early leave
- **Protection against dismissal**: From confirmation of pregnancy to expiry of maternity leave

**Paternity**:
- **5 days** paternity leave
- **Payment**: 4/5 (80%) of daily average wages
- Eligibility: Continuous contract, given proper notice, provided birth certificate

### 9.9 Other Leave & Protections
- **Statutory holidays**: 17 days/year (increasing progressively, was 13)
- **Rest days**: At least 1 rest day per 7-day period (continuous contract)
- **Employment protection**: s.72B — unreasonable and unlawful dismissal (e.g., pregnant employee, injured employee, trade union member)
- **Wages protection**: Must pay within 7 days after end of wage period; on termination, all outstanding wages within 7 days

---

## 10. Business Structures in Hong Kong

### 10.1 Sole Proprietorship
- Simplest structure — owner IS the business; unlimited personal liability
- No separate legal entity; profits assessed as personal income (standard/progressive rate, max 15%)
- Register with Business Registration Office (under IRD)
- No audit required; simpler compliance
- Two-tier rates for unincorporated: 7.5% on first $2M, 15% thereafter

### 10.2 Partnership (Cap. 38 — Partnership Ordinance)
- **General partnership**: All partners have unlimited liability; profits shared per agreement (default: equally)
- **Limited partnership** (Cap. 37): At least one general partner (unlimited liability) + limited partners (liability capped at contribution, but must not participate in management)
- Tax: Profits allocated to partners and assessed individually (not a separate taxable entity)
- Partnership agreement governs: Profit sharing, capital contributions, decision-making, dissolution

### 10.3 Limited Company (Cap. 622)
- **Separate legal entity** — limited liability for shareholders (up to unpaid shares)
- Most common: Private company limited by shares
- **Advantages**: Limited liability, perpetual succession, easier to raise capital, credibility
- **Compliance obligations**: Annual audit, annual return, maintain statutory registers, tax filing
- Subject to profits tax at 8.25%/16.5% two-tier rates

### 10.4 Branch Office (Non-HK Company)
- **Part 16 Cap. 622**: Non-HK company establishing a place of business in HK must register
- Not a separate legal entity — parent company has full liability
- Must file: Certified copies of charter/articles, list of directors, authorized representative details
- Must file annual return and financial statements
- Subject to HK profits tax on HK-sourced profits
- **Representative office** (informal — no business activities, marketing/liaison only): No registration needed but cannot enter contracts or generate revenue in HK

### 10.5 Virtual Bank License (HKMA)
- Licensed under Banking Ordinance (Cap. 155)
- No physical branches required
- Must meet HKMA's authorization criteria: minimum capital HK$300M, fit and proper management, robust IT systems
- 8 virtual bank licenses granted as of 2020 (ZA Bank, Mox, WeLab, etc.)
- Same regulatory requirements as traditional banks (capital adequacy, AML/KYC)

---

## 11. Intellectual Property & Data Privacy

### 11.1 Personal Data (Privacy) Ordinance — Cap. 486 (PDPO)

**6 Data Protection Principles (DPP)**:
1. **DPP1 — Purpose & manner of collection**: Data collected for lawful purpose directly related to function/activity; necessary and not excessive; informed of purpose, classes of transferees, right to access/correct; collected by fair and lawful means
2. **DPP2 — Accuracy & retention**: Data accurate and up to date; not kept longer than necessary for the purpose
3. **DPP3 — Use of data**: Only for purpose collected or directly related purpose (unless with prescribed consent)
4. **DPP4 — Security**: Practical steps to protect against unauthorized access, processing, loss, erasure
5. **DPP5 — Openness**: Make generally available policies and practices on personal data; inform what data held and purposes
6. **DPP6 — Access & correction**: Right to access personal data; right to request correction; comply within 40 days

**Direct marketing (Part VIA)**:
- **Opt-in consent** required before using personal data for direct marketing
- Must inform: type of data to be used, classes of marketing subjects, means of communication, right to opt-out
- Must provide opt-out mechanism in every communication
- Penalty for non-compliance: Fine up to HK$1,000,000 and imprisonment up to 5 years (for first sale of data without consent)

**Cross-border transfer**:
- Currently no statutory restriction in force (s.33 not yet operative as of 2025/26)
- PCPD guidance recommends: Contractual/other means to ensure equivalent protection, compliance with DPPs

**Data breach notification**: Not yet mandatory under PDPO but recommended by PCPD; proposed amendments pending (2024-2025 consultation)

**Penalties**: Civil (compensation, enforcement notice) and criminal (up to HK$1,000,000 fine, 5 years imprisonment for serious offenses)

### 11.2 Copyright (Cap. 528 — Copyright Ordinance)
- Automatic protection — no registration required in HK
- Protects: Literary works, musical works, dramatic works, artistic works, films, sound recordings, broadcasts, typographical arrangements
- **Duration**: Author's life + 50 years (literary/dramatic/musical/artistic); 50 years from creation/release for films and sound recordings
- Fair dealing exceptions: Research/private study, criticism/review, news reporting, education
- Criminal liability for commercial-scale infringement

### 11.3 Trademarks (Cap. 559 — Trade Marks Ordinance)
- **Registration**: Apply to Trade Marks Registry (under IP Department)
- Must be **capable of distinguishing** goods/services of one undertaking from others
- **Cannot register**: Descriptive marks, generic terms, marks contrary to public policy, bad faith applications
- **Duration**: 10 years from filing, renewable indefinitely (every 10 years)
- **Nice Classification**: 45 classes (34 goods + 11 services) — register in each relevant class
- **Rights**: Exclusive right to use; infringement if identical/similar mark on identical/similar goods/services causing likelihood of confusion
- **Madrid Protocol**: HK is NOT a member directly (filed through China's accession) — separate HK registration needed

### 11.4 Patents & Designs
- **Patents**: Original Grant Patent (OGP, up to 20 years) and Short-term Patent (STP, up to 8 years) under Cap. 514
- OGP requires substantive examination; STP requires formality check only
- **Designs**: Registered Designs Ordinance (Cap. 522) — protection for appearance/ornamentation, up to 25 years

---

## 12. Contract Law (Common Law — HK follows English common law)

### 12.1 Formation of Contract
**Essential elements**:
1. **Offer**: Definite proposal capable of acceptance — distinguished from invitation to treat (advertisements, display of goods, auctions)
   - Can be terminated by: Revocation (before acceptance), Rejection, Counter-offer (Hyde v Wrench), Lapse of time, Death
2. **Acceptance**: Unconditional agreement to all terms — mirror image rule
   - Communication required (Entores v Miles Far East) — postal rule exception (Adams v Lindsell): acceptance effective when posted
   - Silence ≠ acceptance (Felthouse v Bindley)
3. **Consideration**: Something of value given by each party — need not be adequate but must be sufficient
   - Past consideration not valid (Re McArdle) — exception: implied promise at the time (Lampleigh v Brathwait)
   - Existing duty not consideration unless exceeds duty (Stilk v Myrick vs Hartley v Ponsonby)
   - Practical benefit doctrine (Williams v Roffey) — accepted in HK
   - Promissory estoppel (Central London Property Trust v High Trees): Shield not sword; prevents party from going back on promise where other party relied to detriment
4. **Intention to create legal relations**: Presumed in commercial agreements (rebuttable); NOT presumed in social/domestic arrangements (rebuttable)
5. **Capacity**: Minors — contracts for necessaries and beneficial contracts of service are binding; others voidable. Companies — ultra vires largely abolished under Cap. 622

### 12.2 Terms of Contract
**Classification**:
- **Conditions**: Fundamental terms — breach entitles innocent party to terminate + damages
- **Warranties**: Minor terms — breach entitles only damages, not termination
- **Innominate terms** (Hong Kong Fir Shipping v Kawasaki): Classification depends on severity of breach — if breach deprives innocent party of substantially the whole benefit → treated as condition

**Incorporation of terms**:
- By signature (L'Estrange v Graucob)
- By reasonable notice (Parker v SE Railway) — before or at time of contract
- By course of dealing (between the parties)

**Implied terms**:
- By statute: Sale of Goods Ordinance (Cap. 26) — implied conditions of satisfactory quality, fitness for purpose, correspondence with description/sample
- By custom/trade usage
- By court (business efficacy test, officious bystander test)

### 12.3 Exemption / Exclusion Clauses
- Must be **incorporated** into the contract
- Must **cover the breach** as a matter of construction — contra proferentem rule (interpreted against the party relying on it)
- **Control of Exemption Clauses Ordinance (Cap. 71)** (equivalent to UK UCTA):
  - Cannot exclude liability for death or personal injury caused by negligence
  - Other negligence exclusions subject to **reasonableness test**
  - Cannot exclude implied terms against consumers
  - Reasonableness factors: Bargaining power, inducement/alternative, custom, knowledge, practicability of insurance

### 12.4 Misrepresentation
- False statement of **fact** (not opinion, future intention, or law) inducing the other party to enter the contract
- **Fraudulent** (Derry v Peek): Knowing it is false / without belief in truth / recklessly — damages in tort (deceit), rescission
- **Negligent** (Hedley Byrne): Careless statement by party with special skill — damages, rescission
- **Innocent**: Honestly believed to be true — rescission (bars to rescission: affirmation, lapse of time, third-party rights, restitution impossible)
- **Misrepresentation Ordinance (Cap. 284)**: Damages in lieu of rescission for non-fraudulent misrepresentation

### 12.5 Frustration
- Supervening event, without fault of either party, making contract **impossible, illegal, or radically different** from what was contemplated
- Examples: Destruction of subject matter, outbreak of war, government intervention, death/incapacity
- **NOT frustration**: Mere hardship, self-induced frustration, foreseeable events provided for in contract
- **Effect**: Contract automatically terminated from point of frustration (not void ab initio)
- **Law Amendment and Reform (Consolidation) Ordinance (Cap. 23) s.16**: Money paid recoverable; money payable ceases; just compensation for expenses/benefits conferred

### 12.6 Remedies for Breach
- **Damages**: Primary remedy — compensatory (expectation/reliance measure)
  - Remoteness: Hadley v Baxendale — (1) arising naturally in ordinary course, (2) reasonably contemplated by parties
  - Mitigation: Innocent party must take reasonable steps to minimize loss
  - Liquidated damages: Genuine pre-estimate enforceable; penalty clause unenforceable
- **Specific performance**: Equitable remedy — court orders performance (rare: only when damages inadequate, e.g., unique goods, land)
- **Injunction**: Court order to prevent breach / restrain continuing breach
- **Rescission**: Unwind the contract — restore parties to pre-contract position
- **Quantum meruit**: Reasonable value for work done (where contract terminated before completion)

---

## 13. Stamp Duty (Cap. 117 — Stamp Duty Ordinance)

### 13.1 Property Stamp Duty — Ad Valorem Duty (AVD)
**Scale 2 (applicable to HK permanent residents acquiring first residential property, from 2024):**
| Property Value (HK$) | Rate |
|:---:|:---:|
| Up to 3,000,000 | $100 |
| 3,000,001 - 3,528,240 | 1.5% |
| 3,528,241 - 4,500,000 | 1.5% |
| 4,500,001 - 4,935,480 | 2% |
| 4,935,481 - 6,000,000 | 2% |
| 6,000,001 - 6,642,860 | 3% |
| 6,642,861 - 9,000,000 | 3% |
| 9,000,001 - 10,080,000 | 3.5% |
| 10,080,001 - 20,000,000 | 3.75% |
| 20,000,001 - 21,739,120 | 4% |
| Over 21,739,120 | 4.25% |

*Note: Rates and thresholds subject to change — verify with IRD. As of late 2024/early 2025, government removed/adjusted some demand-side measures.*

**Buyer's Stamp Duty (BSD)**: Previously 15% on residential property acquired by non-HK permanent residents or companies — **suspended/removed** from Oct 2024 onwards (verify current status; the government may reinstate)

**Special Stamp Duty (SSD)**: Previously applied to residential property resold within holding period — **suspended/removed** from Oct 2024 onwards (verify current status)

*The government significantly relaxed demand-side stamp duties in the 2024 Budget and further in late 2024. Always check current rates on IRD website.*

### 13.2 Stock Transfer Stamp Duty
- **Rate**: 0.13% of consideration or net asset value (whichever is higher), paid by each side (total 0.26%)
- Applies to transfer of HK stock (shares in HK incorporated companies)
- Contract notes stamped within 2 days of transaction (for stock exchange transactions) or 30 days (off-market)
- **Exemptions**: Certain corporate restructuring, trust transfers

### 13.3 Lease Stamp Duty
- Based on **average yearly rent**:
  - Lease term ≤ 1 year: 0.25% of total rent
  - Lease term 1-3 years: 0.5% of average yearly rent
  - Lease term > 3 years or uncertain: 1% of average yearly rent
- **Key money/premium**: Ad valorem stamp duty as if it were a sale
- Must stamp within 30 days of execution

### 13.4 Penalties for Late Stamping
| Delay | Penalty |
|:---:|:---:|
| ≤ 1 month | 2x duty |
| 1-2 months | 4x duty |
| > 2 months | 10x duty |

- Unstamped document **not admissible as evidence** in court (can be stamped late with penalty)
- Collector may compound penalties

---

## 14. International Tax

### 14.1 Double Tax Agreements (DTAs)
- HK has signed **comprehensive DTAs** with 45+ jurisdictions (as of 2025/26), including: Mainland China, Japan, UK, France, Canada, South Korea, India, Thailand, etc.
- **Key provisions**: Reduced withholding tax rates on dividends/interest/royalties (HK generally has no withholding tax except on royalties deemed sourced in HK)
- **Tax relief**: Credit method (foreign tax credit for HK residents) or exemption method
- **Permanent Establishment (PE)**: DTA defines when business creates taxable presence in treaty partner jurisdiction
- **Mutual Agreement Procedure (MAP)**: Resolve disputes between tax authorities

### 14.2 Transfer Pricing — BEPS (Base Erosion and Profit Shifting)
- **IRO s.50AAB-50AAK** (effective 2018): Arm's length principle for related-party transactions
- **Transfer pricing methods** (OECD hierarchy):
  1. Comparable Uncontrolled Price (CUP)
  2. Resale Price Method
  3. Cost Plus Method
  4. Transactional Net Margin Method (TNMM)
  5. Profit Split Method
- **Documentation requirements**:
  - **Master file**: Group overview, organizational structure, TP policies, intangibles, intercompany financial activities
  - **Local file**: Entity-specific transactions, comparability analysis, TP method selection
  - **Country-by-Country (CbC) reporting**: MNEs with consolidated revenue ≥ EUR 750M — file with HK IRD if ultimate parent in HK
- **Advance Pricing Arrangement (APA)**: Pre-agreement with IRD on TP methodology
- **Safe harbors**: None formally in HK — full compliance required

### 14.3 CRS / AEOI (Common Reporting Standard / Automatic Exchange of Information)
- HK committed to CRS under OECD framework — implemented via **IRO Part 8A**
- **Financial institutions** (banks, custodians, investment entities, insurance companies) must:
  - Identify reportable accounts (accounts held by tax residents of reportable jurisdictions)
  - Collect self-certifications from account holders
  - Report account information annually to IRD
- **IRD exchanges information** with partner jurisdictions (90+ partners)
- **Information reported**: Name, address, TIN, date of birth, account balance, interest/dividends/gross proceeds
- **Due diligence**: Pre-existing accounts (lower threshold for individuals, entity classification) and new accounts
- **Penalties for non-compliance**: Fine up to HK$50,000 per failure; willful non-compliance up to HK$500,000 and imprisonment

### 14.4 Substance Requirements
- Post-BEPS, offshore claims require genuine **economic substance** in the jurisdiction where profits are booked
- HK IRD scrutinizes: Personnel, premises, decision-making, operational activities, contractual arrangements
- **FHTP (Forum on Harmful Tax Practices)**: HK's regime reviewed — no preferential regime identified but substance requirements emphasized
- For entities claiming offshore profits: Must demonstrate that profit-generating activities occur outside HK with substance in the offshore location
- Merely having a shell company with no employees/operations in a jurisdiction will not withstand scrutiny

---

## 15. Key References

### Legislation
- **Cap. 112 — Inland Revenue Ordinance (IRO)**: Profits tax, salaries tax, property tax, personal assessment, stamp duty admin
- **Cap. 117 — Stamp Duty Ordinance**: All stamp duty matters
- **Cap. 622 — Companies Ordinance (CO)**: Company incorporation, governance, accounts, audit, winding up
- **Cap. 32 — Companies (Winding Up and Miscellaneous Provisions) Ordinance**: Winding up procedures
- **Cap. 57 — Employment Ordinance (EO)**: Employment terms, leave, termination, severance
- **Cap. 485 — Mandatory Provident Fund Schemes Ordinance**: MPF contributions, compliance
- **Cap. 486 — Personal Data (Privacy) Ordinance (PDPO)**: Data protection
- **Cap. 528 — Copyright Ordinance**: Copyright protection
- **Cap. 559 — Trade Marks Ordinance**: Trademark registration and protection
- **Cap. 514 — Patents Ordinance**: Patent protection
- **Cap. 26 — Sale of Goods Ordinance**: Implied terms in sale of goods
- **Cap. 71 — Control of Exemption Clauses Ordinance**: Unfair contract terms
- **Cap. 284 — Misrepresentation Ordinance**: Misrepresentation remedies
- **Cap. 23 — Law Amendment and Reform (Consolidation) Ordinance**: Frustration consequences
- **Cap. 38 — Partnership Ordinance**: Partnership law
- **Cap. 155 — Banking Ordinance**: Bank licensing

### Regulatory Bodies
- **IRD (Inland Revenue Department)**: www.ird.gov.hk — tax filing, DIPN, eTAX
- **Companies Registry**: www.cr.gov.hk — company search, filing, e-Registry
- **HKICPA (Hong Kong Institute of Certified Public Accountants)**: www.hkicpa.org.hk — HKFRS, HKSA, professional standards
- **MPFA (Mandatory Provident Fund Schemes Authority)**: www.mpfa.org.hk — MPF compliance
- **PCPD (Office of the Privacy Commissioner for Personal Data)**: www.pcpd.org.hk — data protection guidance
- **HKMA (Hong Kong Monetary Authority)**: www.hkma.gov.hk — banking regulation
- **SFC (Securities and Futures Commission)**: www.sfc.hk — securities regulation
- **Labour Department**: www.labour.gov.hk — employment ordinance guidance
- **IP Department**: www.ipd.gov.hk — trademarks, patents, designs

### HKICPA Standards
- **HKFRS 1-17**: Financial Reporting Standards (converged with IFRS)
- **HKAS 1-41**: Accounting Standards (converged with IAS)
- **HKSA 200-810**: Auditing Standards (converged with ISA)
- **HKFRS for Private Entities**: Simplified framework for eligible private companies (SME-FRS)

### Key IRD Practice Notes (DIPN)
- **DIPN 21**: Locality of profits
- **DIPN 22**: Profits tax — prepaid or deferred expenses
- **DIPN 28**: Advance rulings
- **DIPN 45**: Relief from double taxation (DTAs)
- **DIPN 46**: Transfer pricing and documentation
- **DIPN 47**: CbC reporting
- **DIPN 48**: Tax treatment of R&D expenditure
- **DIPN 51**: Profits tax — transfer pricing rules

---

## Quick Reference Formulas

### Financial Ratios
```
Current Ratio = Current Assets / Current Liabilities
Quick Ratio = (Current Assets - Inventory) / Current Liabilities
Debt-to-Equity = Total Liabilities / Total Equity
Interest Cover = EBIT / Interest Expense
ROE = Net Profit / Shareholders' Equity
ROA = Net Profit / Total Assets
Gross Margin = Gross Profit / Revenue
Net Margin = Net Profit / Revenue
Asset Turnover = Revenue / Total Assets
Inventory Turnover = COGS / Average Inventory
Receivables Turnover = Revenue / Average Trade Receivables
Days Sales Outstanding = 365 / Receivables Turnover
EPS = (Profit - Preference Dividends) / Weighted Average Ordinary Shares
DuPont: ROE = Net Margin x Asset Turnover x Equity Multiplier
```

### Tax Quick Reference
```
Profits Tax (corporate): 8.25% on first $2M, 16.5% on remainder
Profits Tax (unincorporated): 7.5% on first $2M, 15% on remainder
Salaries Tax: Progressive 2%-17%, capped at standard rate 15%
Property Tax: 15% of net assessable value (80% of rental income)
MPF: 5% each side, max $1,500/month
Depreciation IA: 60% (plant/machinery)
Depreciation AA: 10%/20%/30% reducing balance (by pool)
Industrial Building: 20% IA + 4% AA
Commercial Building: 4% AA (no IA)
Loss carry-forward: Unlimited (same business)
Charitable deduction cap: 35% of assessable profits/income
```

---

*Last updated: 2026-03-26. All rates and thresholds should be verified against current IRD publications and legislation, as the annual Budget may introduce changes.*
