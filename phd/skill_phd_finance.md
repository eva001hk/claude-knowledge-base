---
name: Top 10 University PhD-Level Finance Knowledge
description: Top 10 uni PhD — corporate finance, valuation, M&A, capital markets, risk management, portfolio theory, financial modeling, derivatives, fintech, HK/Asia context
type: user
---

# Top 10 University PhD-Level Finance Knowledge Base

**Curriculum internalized from:** Wharton, University of Chicago Booth, MIT Sloan, Stanford GSB, Harvard, Princeton, LSE, Columbia, NYU Stern, Oxford Said

## How to Apply
When answering finance questions:
- Use precise terminology and cite relevant theory/framework
- Provide formulas where applicable (not just concepts)
- Consider regulatory context (HK SFC, Basel, IFRS)
- Connect theory to practical application
- Flag assumptions and limitations of models
- Safety first — always quantify downside risk

---

## 1. Corporate Finance

### 1.1 Capital Structure Theory

**Modigliani-Miller (1958)**: In a perfect market (no taxes, no bankruptcy costs, no agency costs, symmetric information), capital structure is irrelevant to firm value. V_L = V_U. This is the baseline — every real-world theory is a modification of MM.

**MM Proposition I (with taxes)**: V_L = V_U + T_c × D. Tax shield of debt creates value. Interest is tax-deductible; dividends are not. This implies 100% debt is optimal — clearly unrealistic, which motivates trade-off theory.

**MM Proposition II**: r_E = r_0 + (r_0 - r_D) × (D/E) × (1 - T_c). Cost of equity increases linearly with leverage. As firm adds debt, equity becomes riskier, demanding higher return.

**Trade-Off Theory (Kraus & Litzenberger, 1973)**: Optimal capital structure balances tax benefits of debt against costs of financial distress. V_L = V_U + PV(tax shield) - PV(distress costs). Predicts: (1) more profitable firms use more debt (for tax shield), (2) firms with tangible assets use more debt (better collateral), (3) target leverage ratios exist.

**Pecking Order Theory (Myers & Majluf, 1984)**: Due to information asymmetry, firms prefer: (1) internal funds, (2) debt, (3) equity. Equity issuance signals overvaluation (adverse selection). Explains why profitable firms often have low leverage (they don't need external capital). Contradicts trade-off theory's prediction about profitability.

**Agency Costs (Jensen & Meckling, 1976)**: Debt reduces free cash flow available for empire-building (agency cost of equity). But debt creates asset substitution problem (risk shifting) and underinvestment problem (Myers, 1977). Optimal structure minimizes total agency costs.

**Market Timing (Baker & Wurgler, 2002)**: Firms issue equity when valuations are high, debt when interest rates are low. Capital structure is largely the cumulative outcome of past market timing decisions. Explains observed leverage patterns better than trade-off or pecking order alone.

**Practical Capital Structure Decision**: Consider industry norms, credit rating targets, debt capacity (DSCR > 1.2x, Interest Coverage > 3x), growth needs, tax position, and market conditions. Investment-grade companies typically target 2-4x Net Debt/EBITDA.

### 1.2 Cost of Capital

**WACC**: WACC = (E/V) × r_E + (D/V) × r_D × (1 - T_c). Where V = E + D. Use market values, not book values. WACC is the appropriate discount rate for projects with the same risk as the firm's existing assets.

**Cost of Equity (CAPM)**: r_E = r_f + beta × (r_m - r_f). Risk-free rate: 10-year government bond yield. Market risk premium: 4-7% historically (Damodaran estimates ~5.5% for US). Beta: regression of stock returns vs. market (use 2-5 years weekly data). For private companies, use comparable public company betas, unlever then relever: beta_U = beta_L / (1 + (1-T) × D/E).

**Hamada Equation**: beta_L = beta_U × [1 + (1-T) × D/E]. Unlevering removes financial risk from beta, leaving only business risk.

**Build-Up Method** (for private companies): r_E = r_f + ERP + size premium + industry premium + company-specific premium. Size premiums: micro-cap can add 3-5% (Duff & Phelps/Kroll).

**Cost of Debt**: YTM on existing traded debt, or credit rating-matched yield. For private firms, use synthetic credit rating based on interest coverage ratio. Pre-tax cost × (1 - T_c) for after-tax.

**WACC Pitfalls**: (1) Circularity — WACC uses market cap, which depends on WACC-derived valuation. Iterate or use target capital structure. (2) Changing leverage — use APV instead. (3) Multi-division firms — use division-specific WACCs. (4) Emerging markets — add country risk premium (CRP = sovereign spread × lambda).

### 1.3 Capital Budgeting

**NPV**: NPV = Sum of [CF_t / (1+r)^t] for t=0 to n. Accept if NPV > 0. The gold standard — directly measures value creation. Assumes reinvestment at WACC (realistic).

**IRR**: Rate r such that NPV = 0. Accept if IRR > WACC. Problems: (1) multiple IRRs with non-conventional cash flows, (2) scale problem (small project can have higher IRR than large value-creating project), (3) assumes reinvestment at IRR (unrealistic for high-IRR projects), (4) can't handle mutually exclusive projects correctly.

**MIRR (Modified IRR)**: Reinvests positive cash flows at WACC, finances negative cash flows at financing rate. Solves the reinvestment rate problem. MIRR = (FV of positives / PV of negatives)^(1/n) - 1.

**Payback Period**: Time to recover initial investment. Simple but ignores time value of money and cash flows after payback. Discounted payback addresses TVM but still ignores post-payback flows. Useful as a liquidity/risk filter, not primary decision criterion.

**Profitability Index**: PI = PV(future CFs) / Initial Investment. Accept if PI > 1. Useful for capital rationing — rank by PI to maximize value per dollar invested.

**Real Options**: Standard NPV understates value of projects with managerial flexibility. Option to delay (wait for information), expand (scale up if successful), abandon (limit downside), switch (change inputs/outputs). Use Black-Scholes or binomial trees to value. Particularly important for R&D, natural resources, staged investments.

**Capital Rationing**: Soft rationing (internal budget limits) vs. hard rationing (external constraints). Use integer programming or PI ranking. In theory, firms should never have hard rationing if markets function (just issue securities for positive-NPV projects).

### 1.4 Dividend Policy

**MM Dividend Irrelevance (1961)**: In perfect markets, dividend policy doesn't affect firm value. Investors can create "homemade dividends" by selling shares. Value depends on earnings power, not how earnings are distributed.

**Bird-in-Hand (Gordon & Lintner)**: Investors prefer certain dividends over uncertain capital gains. Higher dividends => lower required return => higher stock price. Contested — MM argue this confuses risk of cash flows with distribution policy.

**Signaling Theory**: Dividend increases signal management confidence in future earnings. Dividend cuts are very negative signals (asymmetric). Explains "sticky" dividends — managers reluctant to cut.

**Tax Clientele Effect**: Different investor groups prefer different payout policies based on their tax situations. Qualified dividends taxed at 15-20% (US), capital gains also 15-20% but with timing advantage (defer). In HK, no capital gains tax, no dividend tax for individuals — makes dividend policy less tax-driven.

**Agency Cost Argument**: Dividends reduce free cash flow, limiting managerial waste. Particularly important for mature firms with limited growth opportunities.

**Share Repurchases vs. Dividends**: Buybacks offer flexibility (no commitment), tax advantage (capital gains), EPS accretion, signal undervaluation. Dividends offer commitment/discipline, attract income-seeking investors. Modern trend: buybacks dominating, especially US.

**Payout Ratio Drivers**: Earnings stability, growth opportunities, debt covenants, tax environment, shareholder preferences. Mature utilities: 60-80% payout. Growth tech: 0-20%.

### 1.5 Working Capital Management

**Cash Conversion Cycle**: CCC = DSO + DIO - DPO. Days Sales Outstanding + Days Inventory Outstanding - Days Payable Outstanding. Lower CCC = less working capital needed.

**Optimal Cash Balance**: Baumol model (deterministic), Miller-Orr model (stochastic). Modern approach: maintain target cash + revolving credit facility.

**Trade Credit**: Implicit interest rate for not taking early payment discount: (d / (1-d)) × (365 / (full period - discount period)). Example: 2/10 net 30 = (0.02/0.98) × (365/20) = 37.2% annualized cost of not taking discount.

**Inventory Management**: EOQ, JIT, ABC analysis. Working capital tied up in inventory has opportunity cost = WACC.

---

## 2. Valuation

### 2.1 Discounted Cash Flow (DCF)

**FCFF (Free Cash Flow to Firm)**: FCFF = EBIT × (1-T) + D&A - CapEx - Change in NWC. Discount at WACC. Enterprise Value = PV(FCFF) + PV(Terminal Value).

**FCFE (Free Cash Flow to Equity)**: FCFE = Net Income + D&A - CapEx - Change in NWC + Net Borrowing. Discount at cost of equity. Gives equity value directly.

**Terminal Value (Gordon Growth)**: TV = FCFF_(n+1) / (WACC - g). Terminal growth rate g should not exceed long-term GDP growth (2-3% nominal). TV often represents 60-80% of enterprise value — critical assumption.

**Terminal Value (Exit Multiple)**: TV = EBITDA_n × Exit Multiple. Use current trading multiples or historical averages. Less theoretically pure but provides market-based anchor.

**APV (Adjusted Present Value)**: APV = NPV(unlevered) + PV(tax shields) - PV(distress costs). Better than WACC-based DCF when capital structure changes over time (e.g., LBO). Discount unlevered cash flows at r_U, tax shields at r_D (if debt is fixed) or r_U (if debt tracks value).

**DCF Best Practices**: (1) Explicit forecast period 5-10 years until steady state, (2) revenue build-up from drivers (volume × price, or market size × share), (3) margin convergence to sustainable level, (4) CapEx converges to maintenance level, (5) ROIC converges to WACC in competitive equilibrium (unless sustainable competitive advantage), (6) sensitivity analysis on WACC, growth rate, margins.

### 2.2 Comparable Company Analysis (Trading Comps)

**Process**: (1) Select peer universe (same industry, size, geography, growth profile), (2) calculate multiples, (3) apply to target.

**Key Multiples**:
- **EV/EBITDA**: Most common. Removes capital structure, tax, D&A differences. Typical ranges: tech 15-25x, industrials 8-12x, utilities 8-10x.
- **EV/Revenue**: For high-growth or unprofitable companies. SaaS Rule of 40: Revenue growth % + EBITDA margin % > 40%.
- **P/E**: Equity value metric. Affected by capital structure. Forward P/E preferred. S&P 500 long-run average ~16x.
- **P/B**: Book value metric. Useful for financials (banks trade at 0.5-2.0x P/B).
- **EV/EBIT**: Better than EV/EBITDA for capital-intensive businesses where D&A is real economic cost.
- **PEG Ratio**: P/E divided by earnings growth rate. PEG = 1 is "fair value" (rough rule of thumb).

**Adjustments**: Normalize for one-time items, stock-based compensation, operating leases (IFRS 16/ASC 842 changed this), pension obligations, minority interests. Use calendarized fiscal years for consistency.

**Control Premium**: Public comps reflect minority interest. Add 20-40% control premium for acquisition valuation. Or use transaction comps which already include premiums.

### 2.3 Precedent Transaction Analysis

**Process**: (1) Identify comparable M&A transactions, (2) calculate implied multiples at deal value, (3) apply to target.

**Premiums Paid**: Typically 20-40% over unaffected price (30-day VWAP pre-announcement). Higher premiums in: competitive auctions, strategic buyers, synergy-rich deals.

**Adjustments**: Consider market conditions at time of deal, strategic vs. financial buyer, deal structure (cash vs. stock), and time elapsed. Multiples from 5+ years ago may be less relevant.

### 2.4 LBO Modeling

**LBO Value Creation Levers**: (1) Debt paydown (deleveraging), (2) EBITDA growth (operational improvement), (3) Multiple expansion (buy low, sell high). Target: 20-25% IRR over 3-7 year hold.

**LBO Mechanics**:
- Sources: Senior debt (4-5x EBITDA), mezzanine/subordinated (1-2x), equity (30-40% of TEV)
- Uses: Purchase price + transaction fees + debt financing fees
- Debt paydown from free cash flow, cash sweep provisions
- Exit: IPO, strategic sale, secondary buyout, dividend recap

**Key Metrics**: Entry/exit multiples, leverage (Debt/EBITDA), equity check size, IRR, MoIC (multiple on invested capital). Minimum equity IRR threshold typically 20%+.

**Sensitivity**: IRR most sensitive to exit multiple and purchase price. 0.5x turn of EBITDA multiple = ~200-300bps IRR impact.

### 2.5 Other Valuation Methods

**Sum-of-Parts (SOTP)**: Value each business segment independently using appropriate method (comps, DCF). Sum segment values - holding company discount (10-20%). Useful for conglomerates.

**Real Options Valuation**: Value embedded options (expand, abandon, delay) using option pricing models. Particularly relevant for natural resources (option to develop), pharma (option to proceed with trial), tech (option to scale). Key inputs: volatility of underlying asset value, time to expiration, exercise price.

**Startup Valuation**:
- **VC Method**: Post-money = Exit Value / Target Return. Pre-money = Post-money - Investment. If exit in 5 years at $100M, VC wants 10x => post-money = $10M.
- **Berkus Method**: Assign $0-500K for each of 5 risk factors (idea, prototype, team, strategic relationships, product sales). Max pre-money ~$2.5M for pre-revenue.
- **Scorecard Method**: Weight-adjust against median pre-money for stage/sector.
- **DCF for Startups**: Problematic due to negative/volatile cash flows. Use probability-weighted scenarios or simulation.

**Asset-Based Valuation**: NAV = Fair value of assets - Fair value of liabilities. Used for holding companies, real estate companies, investment funds, liquidation scenarios. Book value often differs significantly from fair/market value.

**Dividend Discount Model (DDM)**: P_0 = D_1 / (r_E - g). Gordon Growth Model. Two-stage DDM for firms transitioning from high to stable growth. Best for mature, stable-dividend firms (utilities, REITs). Limitation: assumes constant growth, doesn't work for non-dividend payers.

---

## 3. Financial Modeling

### 3.1 Three-Statement Model

**Income Statement Build**: Revenue (volume × price or top-down market model) -> COGS (% of revenue or per-unit) -> Gross Profit -> OpEx (fixed + variable) -> EBITDA -> D&A (linked to PP&E schedule) -> EBIT -> Interest (linked to debt schedule) -> EBT -> Tax (effective rate) -> Net Income.

**Balance Sheet Build**: Assets: Cash (plug or modeled), AR (DSO × Revenue/365), Inventory (DIO × COGS/365), PP&E (beginning + CapEx - D&A - disposals), Intangibles, Goodwill. Liabilities: AP (DPO × COGS/365), Accrued expenses, Debt (per debt schedule), Deferred tax. Equity: Beginning + Net Income - Dividends +/- other comprehensive income.

**Cash Flow Statement Build**: Operating: Net Income + D&A + changes in NWC + other non-cash items. Investing: CapEx, acquisitions, divestitures, investment purchases/sales. Financing: Debt issuance/repayment, equity issuance/buybacks, dividends. Ending Cash = Beginning Cash + Net Cash Flow.

**Balance Sheet Must Balance**: Assets = Liabilities + Equity. Use revolver/cash as the balancing plug. If cash > 0, revolver = 0; if cash = 0, revolver > 0.

### 3.2 DCF Model Construction

**Detailed Steps**: (1) Project FCFF for 5-10 years, (2) Calculate terminal value, (3) Discount all cash flows at WACC, (4) Sum to get Enterprise Value, (5) Bridge to Equity Value: EV - Net Debt - Minority Interest - Preferred + Associates/JVs, (6) Divide by diluted shares for per-share value.

**Diluted Shares**: Treasury stock method for options/warrants: (shares from exercise × (market price - exercise price)) / market price. Include RSUs, convertibles (if-converted method).

**Mid-Year Convention**: Discount to mid-year rather than year-end since cash flows arrive throughout the year. Multiplier: (1+WACC)^0.5. Increases DCF value by ~2-4%.

### 3.3 LBO Model Construction

**Key Schedules**: (1) Sources & Uses, (2) Debt schedule (mandatory + optional prepayments, cash sweep), (3) Interest schedule (LIBOR/SOFR + spread, PIK toggle), (4) Operating model (revenue, EBITDA build), (5) Cash flow waterfall, (6) Returns analysis (IRR, MoIC at various exit multiples/years).

**Debt Tranches**: Revolver (L+150-250, first priority), Term Loan A (amortizing, L+175-300), Term Loan B (minimal amort, L+250-450), Senior Notes (fixed rate, 4-7%), Subordinated Notes (8-12%), Mezzanine (12-18%), PIK (in-kind interest).

### 3.4 M&A Accretion/Dilution Model

**Concept**: Does the deal increase (accretive) or decrease (dilutive) acquirer's EPS? Accretive if target's earnings yield > acquirer's cost of financing.

**Construction**: (1) Pro forma combined income statement, (2) Adjust for: financing costs (debt interest, new shares), synergies (phased-in), transaction costs (one-time), purchase price allocation (D&A of intangibles), (3) Pro forma EPS vs. standalone EPS.

**Rule of Thumb**: Stock deal — accretive if target P/E < acquirer P/E. Cash deal — accretive if target earnings yield > after-tax cost of debt.

### 3.5 Model Best Practices

**Structure**: (1) Inputs/assumptions on separate tab (color-coded: blue = input, black = formula, green = link to other sheet), (2) Consistent time flow (left to right), (3) One formula per row, (4) No hardcoded numbers in formulas.

**Circular References**: Common in interest expense (depends on debt balance, which depends on cash flow, which depends on interest expense). Solutions: (1) Use prior period debt balance for interest (slightly less accurate but no circularity), (2) Enable iterative calculations (dangerous — can mask errors), (3) Macro-based solver.

**Error Checking**: Balance sheet check (Assets = L + E), cash flow check (ending cash = BS cash), income statement check (sum of line items). Flag any discrepancy > $1.

**Sensitivity Analysis**: Data tables on key assumptions (WACC, growth, margins, exit multiple). Tornado charts showing which variables have the most impact.

**Monte Carlo Simulation**: Assign probability distributions to key inputs (revenue growth ~ Normal(8%, 3%), WACC ~ Uniform(8%, 12%)), run 10,000+ iterations, produce distribution of outcomes (NPV, IRR). @RISK or Python (scipy.stats + numpy). Report: mean, median, P10/P90, probability of negative NPV.

---

## 4. Mergers & Acquisitions

### 4.1 Deal Process

**Buy-Side Advisory**: (1) Strategy development and target identification, (2) Preliminary valuation and approach, (3) Confidentiality agreement (NDA/CA), (4) Initial due diligence and indicative offer (non-binding LOI/IOI), (5) Detailed due diligence, (6) Definitive agreement (SPA/Merger Agreement), (7) Regulatory approvals, (8) Closing.

**Sell-Side Advisory**: (1) Engagement and preparation, (2) Marketing materials (teaser, CIM/Information Memorandum), (3) Buyer outreach (targeted vs. broad auction), (4) First round bids (IOIs), (5) Management presentations, (6) Second round bids (binding offers), (7) Negotiation and signing, (8) Closing.

**Auction Types**: Broad auction (maximize competition, risk of information leakage), targeted/limited auction (select buyers, faster), negotiated sale (one buyer, least competitive but most confidential). Stapled financing: sell-side banker provides pre-arranged financing to buyers.

### 4.2 Due Diligence

**Financial DD**: Quality of earnings (QofE) — normalize EBITDA for one-time items, related-party transactions, revenue recognition issues. Working capital analysis (peg). Debt-like items identification. CapEx: maintenance vs. growth. Tax DD: NOLs, transfer pricing, contingent liabilities.

**Legal DD**: Corporate structure, material contracts (change of control provisions), IP ownership, litigation (pending and threatened), regulatory compliance, environmental liabilities.

**Operational DD**: Management assessment, customer concentration (any customer >10% is a risk), supplier dependencies, technology/systems, HR/key person risk, facilities.

**Commercial DD**: Market size and growth, competitive positioning, pricing power, customer churn/retention, sales pipeline quality.

**Red Flags**: Revenue recognized before delivery, channel stuffing, related-party revenue, aggressive capitalization, declining cash conversion, audit firm changes, restated financials.

### 4.3 Deal Structuring

**Asset Purchase vs. Stock Purchase**:
- Asset purchase: Buyer selects specific assets/liabilities. Step-up in basis (tax benefit to buyer). Seller faces double taxation (corporate + shareholder level). Contracts may need consent for assignment.
- Stock purchase: Buyer acquires entity (all assets AND liabilities, including unknown). No basis step-up (unless 338(h)(10) election in US). Simpler — fewer consents needed.
- Tax-free reorganizations (US): Type A (merger), Type B (stock-for-stock), Type C (stock-for-assets). Must meet continuity of interest and business enterprise tests.

**Consideration**: Cash (certain value, taxable to seller immediately), stock (tax deferral, alignment of interests, but dilutive), or mixed. Collar mechanisms protect against stock price fluctuation between signing and closing.

### 4.4 Synergy Analysis

**Cost Synergies**: Headcount reduction (overlapping functions), procurement savings, facility consolidation, technology rationalization. Typically 50-80% achievable, realized in 1-3 years. Quantify bottom-up by function.

**Revenue Synergies**: Cross-selling, geographic expansion, new product bundling, pricing power. Harder to achieve and quantify. Market typically discounts revenue synergies heavily. Usually less than 50% achieved.

**Financial Synergies**: Lower cost of capital (larger, more diversified entity), tax benefits (NOL utilization, interest deduction), debt capacity increase.

**Integration Costs**: One-time costs to achieve synergies — severance, systems integration, facility closure, rebranding. Typically 1-2x annual cost synergies.

### 4.5 Earn-Outs & Contingent Consideration

**Structure**: Portion of purchase price contingent on post-close performance metrics (revenue, EBITDA, customer retention). Bridges valuation gaps between buyer and seller. Typical: 1-3 year earn-out period.

**Accounting**: Fair value at acquisition (ASC 805) — remeasure at each reporting period. Changes flow through P&L (not goodwill). Requires probability-weighted expected value or Monte Carlo.

**Risks**: Buyer may not operate business to maximize earn-out metrics. Define operating covenants clearly. Dispute resolution mechanisms essential.

### 4.6 Post-Merger Integration (PMI)

**100-Day Plan**: (1) Day 1 readiness (communications, IT access, org chart), (2) Quick wins (visible synergies in first 100 days), (3) Cultural integration (hardest part — #1 reason mergers fail), (4) Systems integration (ERP consolidation can take 12-24 months).

**Integration Approaches**: Full integration (absorb target), preservation (keep separate), symbiosis (selective integration), holding company (financial oversight only).

**Value Leakage**: Customer churn due to uncertainty, key employee departures, distraction from core business, integration cost overruns. Studies show 60-70% of mergers fail to create value (KPMG, McKinsey).

### 4.7 Hostile Takeovers & Defenses

**Hostile Tactics**: Tender offer (directly to shareholders), proxy fight (replace board), bear hug (public pressure with premium offer).

**Defense Mechanisms**: Poison pill (shareholder rights plan — dilutes hostile acquirer), staggered board (prevents immediate control), white knight (friendly alternative buyer), crown jewel defense (sell key assets), Pac-Man defense (counter-bid), golden parachutes (increase cost), supermajority voting requirements, dual-class stock.

---

## 5. Capital Markets

### 5.1 Equity Markets

**IPO Process**: (1) Select underwriters (bookrunners, co-managers), (2) Organizational meeting and due diligence, (3) Draft registration statement (S-1 in US, prospectus in HK), (4) SEC/SFC review and comments, (5) Roadshow (institutional investor marketing, 1-2 weeks), (6) Book-building (collect indications of interest), (7) Pricing (typically at discount to intrinsic value — "IPO pop" of 10-20%), (8) Allocation (favor long-term investors), (9) Trading.

**IPO Underpricing**: Persistent phenomenon. Explanations: winner's curse (Rock, 1986), information revelation theory (Benveniste & Spindt), signaling, underwriter reputation, lawsuit avoidance. Average first-day return: 15-20% in US, can be 50%+ in hot markets.

**SPAC (Special Purpose Acquisition Company)**: Blank check company raises capital via IPO, then acquires private company within 2 years. De-SPAC = reverse merger. Advantages: speed, price certainty, ability to share projections. Disadvantages: dilution from sponsor promote (20% founder shares), warrants, redemption risk. Peaked in 2021, significantly cooled post-2022.

**Direct Listing**: Company lists existing shares without raising new capital. No underwriter discount, no lockup period. Used by Spotify, Slack, Coinbase. NYSE/Nasdaq now allow capital raising in direct listings. Best for well-known companies that don't need capital.

**Secondary Offerings**: Follow-on (FPO) — new shares, dilutive. Block trade — large existing shareholder sells (non-dilutive to company). At-the-market (ATM) — sell shares gradually into market. Shelf registration (S-3) enables quick issuance.

**HKEX Listing**: Main Board (profit test: HK$80M aggregate 3 years with HK$35M most recent year, or market cap/revenue/cash flow tests). GEM: lower thresholds, often stepping stone. Dual-class shares permitted since 2018 (Weighted Voting Rights — WVR). Pre-revenue biotech listing (Chapter 18A). Listing sponsor required.

### 5.2 Debt Capital Markets

**Investment Grade (IG)**: BBB-/Baa3 and above. Lower spread, broader investor base (insurance companies, pension funds). Typical spread: 50-200bps over Treasuries/SOFR.

**High Yield (HY)**: BB+/Ba1 and below. Higher spread (300-800bps), covenant packages, call protection. Fallen angels (downgraded from IG) vs. original issue HY.

**Leveraged Loans**: Senior secured, floating rate (SOFR + spread), institutional term loans (Term Loan B). Broadly syndicated loans (BSL) vs. direct lending (middle market). CLO demand drives market. First lien, second lien, unitranche.

**Convertible Bonds**: Hybrid — bond with embedded call option on equity. Conversion ratio, conversion price, conversion premium (typically 25-35% above current stock price). Callable after non-call period. Attractive to hedge funds (convertible arbitrage: long convert, short stock).

**Bond Covenants**: IG — typically incurrence-based (only tested when action is taken). HY — maintenance-based (tested quarterly). Key covenants: leverage ratio, interest coverage, restricted payments, limitation on additional debt, change of control put.

**Syndication Process**: Bookrunner arranges, markets to institutional investors. Flex language allows underwriter to adjust pricing/terms during syndication. Best efforts vs. firm commitment underwriting.

### 5.3 Market Microstructure

**Order Types**: Market, limit, stop, stop-limit, iceberg (hidden size), TWAP/VWAP (algorithmic). Market makers provide liquidity, earn bid-ask spread.

**Price Discovery**: Continuous auction (most exchanges), call auction (opening/closing), dark pools (no pre-trade transparency, minimize market impact for large orders).

**Market Impact**: Temporary (liquidity demand) + permanent (information content). Square-root model: Impact proportional to sqrt(volume/ADV). Important for large institutional trades.

**HFT and Algorithmic Trading**: Market making, statistical arbitrage, latency arbitrage. Co-location, FPGA-based systems, tick-to-trade latency < 1 microsecond. Debate: improves liquidity and price efficiency vs. creates systemic risk (flash crashes).

---

## 6. Portfolio Theory & Asset Management

### 6.1 Modern Portfolio Theory (Markowitz, 1952)

**Mean-Variance Optimization**:
- E[R_p] = Sum(w_i × E[R_i])
- sigma_p^2 = Sum_i Sum_j (w_i × w_j × sigma_ij)
- Efficient frontier: set of portfolios with maximum return for given risk
- Minimum variance portfolio: lowest risk regardless of return
- Tangency portfolio: point where Capital Market Line (CML) is tangent to efficient frontier = optimal risky portfolio when risk-free asset exists

**Limitations**: (1) Assumes normal returns (reality: fat tails, skewness), (2) Estimation error in expected returns, variances, covariances — estimation error often larger than optimization gains, (3) Highly sensitive to inputs (small changes in expected returns flip portfolio weights dramatically), (4) Single-period model, (5) Ignores transaction costs.

**Practical Improvements**: Black-Litterman model (combines equilibrium returns with investor views), robust optimization, resampled efficient frontier (Michaud), shrinkage estimators for covariance (Ledoit-Wolf), minimum variance portfolios (avoid estimating expected returns), risk parity.

### 6.2 CAPM (Sharpe, 1964; Lintner, 1965)

**Formula**: E[R_i] = R_f + beta_i × (E[R_m] - R_f). Beta = Cov(R_i, R_m) / Var(R_m). Only systematic risk is priced; idiosyncratic risk is diversified away. Market portfolio is mean-variance efficient.

**Security Market Line (SML)**: E[R] vs. beta plot. Securities above SML are undervalued (alpha > 0). Alpha = actual return - CAPM expected return.

**Empirical Issues**: CAPM fails empirically. Low-beta stocks outperform CAPM predictions, high-beta underperform (Black, Jensen, Scholes, 1972). Size effect, value effect, momentum not explained by CAPM. Joint hypothesis problem: can't test CAPM without specifying market portfolio (Roll's Critique, 1977).

### 6.3 Multi-Factor Models

**APT (Ross, 1976)**: E[R_i] = R_f + Sum(beta_k × lambda_k). Multiple priced risk factors. No specific factors prescribed — empirical exercise.

**Fama-French 3-Factor (1993)**: E[R_i] = R_f + beta_mkt × MRP + beta_SMB × SMB + beta_HML × HML. SMB = Small Minus Big (size premium). HML = High Minus Low (value premium, B/M ratio). Explains ~90% of diversified portfolio return variation.

**Fama-French 5-Factor (2015)**: Adds RMW (Robust Minus Weak, profitability) and CMA (Conservative Minus Aggressive, investment). Value factor (HML) becomes redundant in 5-factor model.

**Carhart 4-Factor (1997)**: FF3 + UMD (Up Minus Down, momentum). Momentum: past 12-month winners continue outperforming past losers for next 3-12 months (Jegadeesh & Titman, 1993). Crashes spectacularly in reversals (2009).

**AQR Factors**: Quality, low volatility/low beta, carry, defensive. Factor investing framework: Asness, Moskowitz, Pedersen.

### 6.4 Efficient Market Hypothesis

**Weak Form**: Prices reflect all past trading information. Technical analysis shouldn't work. Empirical: mostly holds, except momentum.

**Semi-Strong Form**: Prices reflect all public information. Fundamental analysis shouldn't generate alpha. Empirical: event studies show rapid price adjustment, but anomalies exist (post-earnings drift, value premium).

**Strong Form**: Prices reflect all information including private. Insider trading shouldn't be profitable. Empirical: rejected — insiders do earn excess returns.

**Anomalies**: Size effect, value premium, momentum, low volatility, post-earnings announcement drift (PEAD), accrual anomaly, January effect. Debate: risk compensation vs. behavioral mispricing vs. data mining.

### 6.5 Asset Allocation

**Strategic Asset Allocation (SAA)**: Long-term target weights based on risk tolerance, time horizon, return objectives. Typically rebalanced annually.

**Tactical Asset Allocation (TAA)**: Short-term deviations from SAA based on market views. Requires ability to time markets — difficult but not impossible for some factors (value spread timing, momentum).

**Endowment Model (Yale/Swensen)**: Heavy allocation to alternatives (PE, VC, real assets, hedge funds). Illiquidity premium for long-horizon investors. Requires governance and access — retail investors can't replicate.

**Risk Parity**: Weight assets by inverse volatility so each contributes equally to portfolio risk. Bridgewater's All Weather Fund. Often requires leverage on low-vol assets (bonds). Underperforms in rising rate environments.

**Factor Investing / Smart Beta**: Rules-based exposure to factors (value, momentum, quality, low vol, size). Lower cost than active management, higher alpha potential than cap-weighted indices. Factor timing and multi-factor combination strategies.

**ESG Investing**: Environmental, Social, Governance integration. Approaches: negative screening (exclude), positive screening (best-in-class), ESG integration (adjust valuation), impact investing (intentional positive impact). Debate: alpha-generating vs. values-based constraints. Increasing regulatory push (EU SFDR, Task Force on Climate-related Financial Disclosures — TCFD).

---

## 7. Risk Management

### 7.1 Market Risk

**Value at Risk (VaR)**: Maximum expected loss over time horizon at confidence level. VaR(95%, 1-day) = $10M means 5% chance of losing more than $10M in one day.

**VaR Methods**:
- **Historical Simulation**: Use actual historical returns. Non-parametric, captures fat tails, but assumes history repeats. Sensitive to window length.
- **Parametric (Variance-Covariance)**: Assume normal distribution. VaR = mu - z × sigma. Fast but misses fat tails. Delta-normal for portfolios.
- **Monte Carlo**: Simulate thousands of price paths from assumed distribution. Most flexible — can handle non-linear positions, exotic payoffs. Computationally intensive.

**VaR Limitations**: (1) Not sub-additive (VaR of portfolio can exceed sum of individual VaRs), (2) Says nothing about tail magnitude, (3) Not coherent risk measure (Artzner et al., 1999).

**CVaR (Conditional VaR / Expected Shortfall)**: Expected loss given that loss exceeds VaR. Coherent risk measure. CVaR = E[Loss | Loss > VaR]. Captures tail risk better. Basel III moved from VaR to ES for market risk capital.

**Stress Testing**: Historical scenarios (2008 GFC, 2020 COVID, 1997 Asian crisis) and hypothetical scenarios (300bps rate shock, 40% equity crash, +200bps credit spread widening). Reverse stress testing: what scenarios break the portfolio/firm?

### 7.2 Credit Risk

**Components**: PD (Probability of Default) × LGD (Loss Given Default) × EAD (Exposure at Default) = Expected Loss.

**PD Estimation**:
- Structural models (Merton, 1974): Firm defaults when asset value falls below debt face value at maturity. Asset value follows GBM. Distance-to-default. KMV/Moody's Analytics EDF.
- Reduced form models (Jarrow-Turnbull, Duffie-Singleton): Default modeled as Poisson process with intensity lambda. Calibrate to credit spreads.
- Empirical: Credit scoring (logistic regression, ML), rating agency transition matrices, historical default rates by rating (Moody's: Aaa 10-year cumulative default ~0.5%, B ~30%).

**LGD**: 1 - Recovery Rate. Depends on seniority, collateral, industry, economic conditions. Senior secured: ~30-40% LGD. Subordinated unsecured: ~70-80% LGD. Countercyclical: LGD higher in recessions when defaults spike.

**Credit Scoring**: Z-score (Altman, 1968): Z = 1.2×WC/TA + 1.4×RE/TA + 3.3×EBIT/TA + 0.6×MV_Equity/BV_Debt + 1.0×Sales/TA. Z > 2.99: safe. Z < 1.81: distress. Modern: logistic regression, random forests, gradient boosting, neural nets on financial ratios + behavioral data.

**Credit Risk Mitigation**: Netting (bilateral netting, ISDA Master Agreement), collateral (margin, CSA), credit derivatives (CDS), guarantees, insurance.

### 7.3 Operational Risk

**Basel Definition**: Risk of loss from inadequate or failed internal processes, people, systems, or external events. Includes fraud, IT failures, legal/compliance failures, natural disasters.

**Measurement**: Basic Indicator Approach (15% × gross income), Standardized Approach (business line weighted), Advanced Measurement Approach (AMA — internal models using internal loss data, external data, scenario analysis, BEICFs). Basel III transitioning to Standardized Measurement Approach (SMA).

**Key Risk Indicators (KRIs)**: Leading indicators — failed trades, system downtime, staff turnover, audit findings, customer complaints.

### 7.4 Liquidity Risk

**Funding Liquidity**: Ability to meet obligations as they come due. Metrics: Liquidity Coverage Ratio (LCR) >= 100% (HQLA / 30-day net outflows). Net Stable Funding Ratio (NSFR) >= 100% (available stable funding / required stable funding).

**Market Liquidity**: Ability to transact without significant price impact. Metrics: bid-ask spread, market depth, resilience (speed of price recovery after trade). Illiquidity premium: compensation for holding illiquid assets (private equity, real estate, small-caps).

**Liquidity Stress Testing**: Model outflows under stressed conditions (deposit runs, margin calls, collateral haircuts, drawdown on credit lines). Contingency Funding Plan (CFP).

### 7.5 Enterprise Risk Management (ERM)

**COSO Framework**: Internal Environment, Objective Setting, Event Identification, Risk Assessment, Risk Response, Control Activities, Information & Communication, Monitoring.

**Risk Appetite Statement**: Board-level expression of acceptable risk. Quantitative (VaR limit, leverage ratio) and qualitative (reputational risk tolerance).

**Three Lines of Defense**: (1) Business units own and manage risk, (2) Risk management and compliance functions provide oversight, (3) Internal audit provides independent assurance.

### 7.6 Basel III/IV

**Capital Requirements**: CET1 >= 4.5%, Tier 1 >= 6%, Total Capital >= 8%. Plus buffers: Capital Conservation Buffer (2.5%), Countercyclical Buffer (0-2.5%), G-SIB surcharge (1-3.5%). Effective minimum CET1 for G-SIBs: 9.5-13%.

**Leverage Ratio**: Tier 1 Capital / Total Exposure >= 3%. Non-risk-weighted backstop to risk-based capital requirements. G-SIB leverage buffer: additional 50% of G-SIB surcharge.

**Basel IV (2023 implementation, phased)**: Output floor (72.5% of standardized approach), revised standardized approaches for credit risk, revised CVA framework, constrained use of internal models.

---

## 8. Derivatives & Structured Products

### 8.1 Options

**Black-Scholes (1973)**: C = S×N(d1) - K×e^(-rT)×N(d2), where d1 = [ln(S/K) + (r + sigma^2/2)T] / (sigma×sqrt(T)), d2 = d1 - sigma×sqrt(T). Assumptions: GBM, constant volatility, no dividends, European-style, no transaction costs. Adjustments: Merton (1973) for dividends — replace S with S×e^(-qT).

**Put-Call Parity**: C - P = S - K×e^(-rT). Must hold by arbitrage. Useful for synthetic positions: synthetic long = long call + short put at same strike.

**Greeks**:
- **Delta**: dV/dS. Call: N(d1), 0 to 1. Put: N(d1) - 1, -1 to 0. Delta hedging: hold delta shares per option to create delta-neutral position. Rebalance continuously (in theory) or periodically.
- **Gamma**: d²V/dS². Highest for ATM near-expiry. Long gamma: profits from large moves (long straddle). Short gamma: profits from small moves but unlimited downside (short straddle).
- **Theta**: dV/dt. Always negative for long options (time decay). Theta-gamma trade-off: long gamma = short theta.
- **Vega**: dV/dsigma. Positive for all long options. Highest for ATM long-dated. Vega hedging: use other options (VIX futures, variance swaps).
- **Rho**: dV/dr. Calls: positive rho, Puts: negative rho. Usually smallest Greek.

**Exotic Options**: Barrier (knock-in/knock-out), Asian (average price), Lookback (max/min price during life), Digital/Binary (fixed payout), Chooser (choose call or put at future date), Compound (option on option), Rainbow (multi-asset), Quanto (currency-protected).

**Volatility Surface**: IV varies by strike (skew/smile) and maturity (term structure). Local volatility (Dupire), stochastic volatility (Heston model: dv = kappa×(theta-v)dt + xi×sqrt(v)×dW), SABR model (popular for rates). Vol surface arbitrage constraints: no butterfly arbitrage, no calendar arbitrage.

### 8.2 Futures and Forwards

**Pricing**: F = S × e^((r-q)×T). For commodities: F = S × e^((r+storage-convenience yield)×T). Contango (F > S) vs. backwardation (F < S). Cost of carry model.

**Basis Risk**: Hedge imperfection because hedging instrument doesn't perfectly match exposure. Cross-hedging: use correlated but different contract. Minimum variance hedge ratio: h* = rho × (sigma_S / sigma_F).

**Margin System**: Initial margin (performance bond), maintenance margin, variation margin (daily mark-to-market). Futures: exchange-cleared, standardized, daily settlement. Forwards: OTC, customizable, settlement at maturity, counterparty risk.

### 8.3 Swaps

**Interest Rate Swap (IRS)**: Exchange fixed for floating (e.g., 5-year fixed rate vs. 3-month SOFR). Notional is not exchanged. Used for hedging (convert floating-rate debt to fixed) or speculation. Valuation: PV(fixed leg) - PV(floating leg). Swap rate = par rate that makes PV of both legs equal at inception.

**Cross-Currency Swap (CCS)**: Exchange interest + principal in different currencies. Used for long-term FX hedging. Notionals exchanged at inception and maturity. Basis spread reflects relative funding costs.

**Equity Swap**: Total return on equity index/stock vs. floating rate. Gain equity exposure without owning shares (avoids stamp duty in some jurisdictions, synthetic prime brokerage).

**Swap Valuation**: Discount cash flows at OIS (Overnight Index Swap) rate post-2008 crisis (dual-curve framework). CSA agreement determines collateral posting and discount curve.

### 8.4 Credit Derivatives

**CDS (Credit Default Swap)**: Protection buyer pays periodic premium (spread) to protection seller. If reference entity defaults (credit event: bankruptcy, failure to pay, restructuring), seller pays par - recovery. Standardized (ISDA Big Bang 2009): fixed coupons 100/500bps, upfront payment.

**CDO (Collateralized Debt Obligation)**: Pool of credit assets tranched into senior/mezzanine/equity. Senior tranche: AAA rated, lowest yield, last to absorb losses. Equity tranche: first loss, highest yield, typically retained by originator. Correlation is key risk — Gaussian copula model (Li, 2000) was widely used pre-2008 but catastrophically underestimated tail dependence.

**Synthetic CDO**: Uses CDS rather than cash bonds. Allows leverage and short selling of credit. Bespoke tranches for specific risk transfer.

### 8.5 Securitization

**MBS (Mortgage-Backed Securities)**: Agency (Ginnie Mae/Fannie Mae/Freddie Mac — government guarantee) vs. non-agency (private label — credit risk). Prepayment risk modeled via PSA (Public Securities Association) model, CPR (Conditional Prepayment Rate). Tranching: sequential pay, PAC (Planned Amortization Class), support/companion tranches.

**ABS (Asset-Backed Securities)**: Auto loans, credit cards, student loans, equipment leases. Bankruptcy-remote SPV structure. Waterfall: senior/subordinated.

**CLO (Collateralized Loan Obligation)**: Pool of leveraged loans, tranched. Active management during reinvestment period (4-5 years). AAA CLO tranche: zero historical defaults. Equity tranche: 12-18% target returns.

---

## 9. Fixed Income

### 9.1 Bond Mathematics

**Price-Yield Relationship**: P = Sum of [C / (1+y)^t] + FV / (1+y)^n. Inverse relationship between price and yield. Convex relationship — price increases from yield decrease > price decrease from yield increase.

**Duration**:
- **Macaulay Duration**: Weighted average time to receive cash flows. D_mac = Sum(t × PV(CF_t)) / Price.
- **Modified Duration**: D_mod = D_mac / (1 + y/k). Price sensitivity: dP/P ≈ -D_mod × dy. A 7-year modified duration bond loses ~7% for 100bps rate increase.
- **Effective Duration**: (P_- - P_+) / (2 × P_0 × dy). Used for bonds with embedded options (callables, MBS) where cash flows change with rates.
- **Key Rate Duration**: Sensitivity to specific points on the yield curve (2Y, 5Y, 10Y, 30Y). Important for non-parallel shift analysis.
- **Dollar Duration (DV01)**: Dollar change per 1bp yield change = D_mod × P × 0.0001.

**Convexity**: d²P/dy². Second-order price sensitivity: dP/P ≈ -D_mod × dy + 0.5 × Convexity × dy². Positive convexity is desirable — bond gains more from rate decrease than it loses from rate increase. Callable bonds have negative convexity at low yields (price capped at call price). MBS: negative convexity due to prepayment acceleration.

**Yield Curve Strategies**: Bullet (concentrated at one maturity), barbell (short + long, higher convexity), ladder (evenly distributed). Riding the yield curve (in steep curve environment, buy longer maturity and sell before maturity for roll-down return).

### 9.2 Term Structure Models

**Vasicek (1977)**: dr = a(b - r)dt + sigma×dW. Mean-reverting, constant volatility. Allows negative rates (feature or bug). Analytical bond prices. Affine model.

**CIR (Cox-Ingersoll-Ross, 1985)**: dr = a(b - r)dt + sigma×sqrt(r)×dW. Volatility proportional to sqrt(r), prevents negative rates (if 2ab > sigma^2). Affine model.

**HJM (Heath-Jarrow-Morton, 1992)**: Models entire forward rate curve evolution. df(t,T) = alpha(t,T)dt + sigma(t,T)dW. No-arbitrage drift restriction: alpha determined by volatility function. General framework — Vasicek, CIR are special cases.

**BGM/LMM (LIBOR/SOFR Market Model)**: Models forward rates directly at discrete tenors. Consistent with market-observed cap/floor prices. Industry standard for exotic rate derivatives pricing.

### 9.3 Credit Spreads and Analysis

**Credit Spread**: Yield over risk-free rate compensating for credit risk, liquidity risk, and systematic risk. OAS (Option-Adjusted Spread): spread after removing embedded option value.

**Spread Duration**: Sensitivity of price to credit spread changes. For IG bonds, spread duration ≈ modified duration. For HY, need to adjust for default probability.

**Credit Curve**: CDS spreads by maturity. Upward sloping (normal — more time = more default risk). Inverted (market expects near-term stress). Term structure of default probability derived from CDS curve.

### 9.4 Inflation-Linked Bonds

**TIPS (US) / Index-Linked Gilts (UK)**: Principal adjusted by CPI. Real yield + breakeven inflation = nominal yield. Breakeven inflation rate: difference between nominal and real yields. If realized inflation > breakeven, TIPS outperform nominals.

### 9.5 Liability-Driven Investing (LDI)

**Concept**: Match asset duration/cash flows to liability profile. Common for pension funds, insurance companies. Immunization: match dollar duration of assets and liabilities. Cash flow matching: buy bonds maturing at each liability payment date.

**LDI Crisis (UK, 2022)**: Rapid gilt yield rise caused margin calls on leveraged LDI strategies. Pension funds forced to sell gilts, creating doom loop. BoE intervention required. Lesson: leverage in LDI creates liquidity risk.

---

## 10. Private Equity & Venture Capital

### 10.1 Fund Structure

**GP/LP Structure**: General Partner (GP) manages fund, makes investment decisions. Limited Partners (LPs) provide capital — pension funds, endowments, sovereign wealth funds, family offices, fund-of-funds. GP commits 1-5% of fund.

**Economics**: Management fee: 1.5-2% of committed capital (investment period) / invested capital (harvest period). Carried interest: 20% of profits above hurdle rate (typically 8% preferred return). Whole-fund (European) vs. deal-by-deal (American) carry. Clawback provision: GP returns excess carry if later deals underperform.

**Fund Life**: 10 years + 2-year extension. Investment period: years 1-5. Harvest period: years 6-10. Capital calls as needed (committed capital drawn down over time). Distributions: cash (preferred) or in-kind.

### 10.2 PE Value Creation

**Operational Improvement**: Revenue growth (new markets, pricing, sales force effectiveness), cost reduction (procurement, headcount optimization, offshoring), working capital improvement. "Buy and build" strategy: platform acquisition + bolt-on acquisitions.

**Financial Engineering**: Leverage (amplifies equity returns), dividend recapitalization (borrow to pay special dividend to PE fund), tax optimization.

**Multiple Arbitrage**: Buy at lower multiple (e.g., 6x EBITDA), improve business, sell at higher multiple (9x). Market conditions, scale, and growth profile drive exit multiple.

**IRR Decomposition**: IRR = f(leverage effect, EBITDA growth, multiple expansion, margin improvement). Attribution analysis separates each driver.

### 10.3 VC Term Sheets

**Key Terms**:
- **Liquidation Preference**: 1x non-participating (investor gets back investment OR converts to common — whichever is more). 1x participating (gets investment back AND shares in remaining proceeds — "double dip"). Uncapped vs. capped participation.
- **Anti-Dilution**: Weighted average (broad-based is standard) vs. full ratchet (harsh — price protection adjusts to any lower-priced round). Protects against down rounds.
- **Pro-rata Rights**: Right to invest in future rounds to maintain ownership percentage.
- **Board Composition**: Typical Series A: 2 founders, 1 investor, 2 independent. Control shifts as rounds progress.
- **Vesting**: Standard 4-year with 1-year cliff. Founder vesting ensures commitment. Single-trigger vs. double-trigger acceleration on change of control.
- **Drag-Along**: Majority shareholders can force minority to participate in sale. Prevents minority holdout.
- **Information Rights**: Financial reporting, board observer seats for major investors.
- **ROFR/Co-Sale**: Right of first refusal on secondary sales. Co-sale right to tag along.

### 10.4 VC Metrics

**J-Curve**: Fund returns are negative early (fees + write-downs) before turning positive (realizations). Typically crosses zero around year 4-5.

**TVPI (Total Value to Paid-In)**: (Distributions + NAV) / Paid-In Capital. Includes unrealized gains.

**DPI (Distributions to Paid-In)**: Cash returned / Paid-In Capital. Only realized returns. "DPI is the only metric that matters" — LPs eventually need cash back.

**IRR**: Time-weighted return. Can be gamed by early distributions. Net IRR (after fees/carry) is what matters to LPs. Top-quartile VC: 20%+ net IRR. Median VC barely beats public markets.

**Vintage Year**: Year of first capital call. Critical for benchmarking — different vintages face different macro environments.

---

## 11. Financial Statement Analysis

### 11.1 Ratio Analysis

**Profitability**:
- Gross Margin = Gross Profit / Revenue
- EBITDA Margin = EBITDA / Revenue
- Net Margin = Net Income / Revenue
- ROE = Net Income / Avg Shareholders' Equity
- ROA = Net Income / Avg Total Assets
- ROIC = NOPAT / Invested Capital (most important — measures operating efficiency regardless of capital structure)

**Liquidity**:
- Current Ratio = Current Assets / Current Liabilities (healthy: 1.5-3.0)
- Quick Ratio = (Cash + Receivables + Marketable Securities) / Current Liabilities
- Cash Ratio = Cash / Current Liabilities

**Solvency/Leverage**:
- Debt/Equity = Total Debt / Total Equity
- Debt/EBITDA = Total Debt / EBITDA (IG: <3x, HY: 4-6x, LBO: 6-8x)
- Interest Coverage = EBIT / Interest Expense (safe: >3x)
- Fixed Charge Coverage = (EBIT + Lease Payments) / (Interest + Lease Payments)

**Efficiency**:
- Asset Turnover = Revenue / Avg Total Assets
- Inventory Turnover = COGS / Avg Inventory
- Receivable Turnover = Revenue / Avg Receivables
- Payable Turnover = COGS / Avg Payables

### 11.2 DuPont Analysis

**3-Component**: ROE = Net Margin × Asset Turnover × Equity Multiplier = (NI/Rev) × (Rev/Assets) × (Assets/Equity).

**5-Component**: ROE = Tax Burden × Interest Burden × EBIT Margin × Asset Turnover × Equity Multiplier = (NI/EBT) × (EBT/EBIT) × (EBIT/Rev) × (Rev/Assets) × (Assets/Equity).

Decomposes ROE into operating efficiency, asset utilization, financial leverage, interest burden, and tax efficiency. Compare across peers to identify drivers.

### 11.3 Earnings Quality

**Red Flags**:
- Revenue growing faster than cash from operations (aggressive revenue recognition)
- Increasing DSO (collecting slower — stuffing channel?)
- Capitalization of expenses (reduces current-period costs, inflates assets)
- Frequent "one-time" charges (recurring non-recurring items)
- Large gap between net income and operating cash flow
- Changes in accounting policies that increase reported earnings
- Related-party transactions at non-market terms
- Growing inventory faster than sales (obsolescence risk)
- Declining audit quality indicators (qualified opinions, auditor changes)

**Beneish M-Score**: Statistical model to detect earnings manipulation. M > -1.78 suggests manipulation. Variables include DSRI, GMI, AQI, SGI, DEPI, SGAI, TATA, LVGI.

**Accruals Quality**: High accruals relative to cash flows suggest lower earnings quality. Total accruals = Net Income - Cash from Operations. Sloan (1996): high-accrual firms underperform.

### 11.4 IFRS vs US GAAP Key Differences

| Area | IFRS | US GAAP |
|------|------|---------|
| Inventory | No LIFO | LIFO permitted |
| Development costs | Capitalize if criteria met (IAS 38) | Expense (except software ASC 985) |
| Impairment | Reversal allowed (except goodwill) | No reversal |
| Revenue | IFRS 15 (5-step model) | ASC 606 (very similar) |
| Leases | IFRS 16: all leases on balance sheet | ASC 842: operating vs finance distinction |
| Investment property | Fair value or cost model (IAS 40) | Cost model only |
| Goodwill | Annual impairment test | Annual impairment test |

---

## 12. Fintech & Digital Finance

### 12.1 Payment Systems

**SWIFT (Society for Worldwide Interbank Financial Telecommunication)**: Messaging network for cross-border payments. MT103 (customer transfer), MT202 (bank transfer). gpi (Global Payments Innovation): tracking, speed. SWIFT ISO 20022 migration (richer data, structured fields). Alternatives: CIPS (China), SPFS (Russia).

**Real-Time Payments**: FPS (Faster Payment System, HK — HKMA, since 2018, supports HKD and CNY), FedNow (US, 2023), UPI (India — massive scale, 10B+ monthly transactions), PIX (Brazil). Instant settlement, 24/7, low cost. Game-changer for P2P and merchant payments.

**Digital Wallets**: Apple Pay, Google Pay, Alipay, WeChat Pay (dominant in China — Alipay ~55%, WeChat Pay ~40% of mobile payments). Tokenization (replace PAN with token), NFC, QR code. Stored-value facilities regulation (HK SVF license).

**Buy Now Pay Later (BNPL)**: Klarna, Afterpay, Affirm. Merchant-funded model (merchant pays 3-6% to BNPL provider). Consumer pays in installments, no interest (if on time). Regulatory scrutiny increasing — concerns about debt accumulation.

### 12.2 Open Banking & Embedded Finance

**PSD2 (EU)**: Mandates banks to provide API access to authorized third parties (AISPs for account data, PISPs for payment initiation). Strong Customer Authentication (SCA) required. Enables fintech innovation.

**HK Open API Framework (HKMA)**: 4 phases — (1) product/service info, (2) subscription/application, (3) account info, (4) transactions. Phase 3-4 enabling real competition.

**Embedded Finance**: Financial services integrated into non-financial platforms. Examples: Shopify Capital (lending to merchants), Uber driver insurance, Tesla insurance. Infrastructure: Banking-as-a-Service (BaaS) providers — Stripe Treasury, Unit, Synapse.

### 12.3 AI in Finance

**Credit Scoring**: ML models (XGBoost, neural nets) outperform logistic regression on alternative data (social media, app usage, phone data). Fairness/bias concerns — regulatory requirement for explainability (ECOA, GDPR right to explanation).

**Algorithmic Trading**: Market making, statistical arbitrage, trend following. ML applications: NLP for news sentiment, reinforcement learning for execution optimization, deep learning for pattern recognition. Alpha decay: signals lose predictive power as more participants exploit them.

**Fraud Detection**: Real-time transaction scoring. Anomaly detection (isolation forests, autoencoders), supervised classification (random forest, gradient boosting). Challenge: extremely imbalanced classes (fraud rate <0.1%).

**Robo-Advisors**: Automated portfolio management. Risk profiling questionnaire -> asset allocation -> automated rebalancing + tax-loss harvesting. Players: Betterment, Wealthfront, Vanguard Digital Advisor. AUM: $2T+ globally. Fee: 0.25-0.50% (vs 1%+ human advisor).

**LLMs in Finance**: Document processing (10-K analysis, contract review), customer service, research synthesis, code generation for quant strategies. Risks: hallucination in financial advice, regulatory liability, model risk.

### 12.4 Blockchain & Tokenization

**CBDC (Central Bank Digital Currency)**: e-CNY (China, pilot since 2020), Digital Euro (exploration phase), e-HKD (HKMA pilot). Retail vs. wholesale CBDC. Programmable money, disintermediation concerns.

**Tokenization of Real-World Assets (RWA)**: Real estate, bonds, private equity, art on blockchain. Fractional ownership, 24/7 trading, automated compliance (smart contracts). Regulatory frameworks emerging — MiCA (EU), HK SFC guidelines on tokenized securities.

**DeFi in Traditional Finance**: Institutional DeFi (permissioned protocols for KYC'd participants), on-chain treasury management, tokenized money market funds (e.g., BlackRock BUIDL on Ethereum).

---

## 13. HK & Asia Financial Markets

### 13.1 HKEX

**Market Structure**: Main Board (large/established companies) and GEM (Growth Enterprise Market, SMEs). T+2 settlement. Board lots vary by stock. Trading hours: 9:30-12:00, 13:00-16:00 HKT. Closing auction session 16:00-16:10.

**Listing Requirements (Main Board)**:
- Profit test: Aggregate profits of HK$80M over 3 years (HK$35M most recent year)
- Market cap/revenue test: HK$2B market cap + HK$500M revenue
- Market cap/revenue/cash flow test: HK$4B market cap + HK$500M revenue + HK$100M cash flow
- WVR (Weighted Voting Rights): permitted since April 2018, for innovative companies. Beneficiary must be director, max 10:1 voting ratio.
- Chapter 18A: Pre-revenue biotech listing (HK$1.5B market cap, distinctive features)

**Stock Types on HKEX**:
- **H-shares**: Chinese companies incorporated in mainland China, listed in HK. Subject to CSRC approval.
- **Red Chips**: Chinese state-owned companies incorporated outside mainland (often HK or Cayman).
- **P Chips**: Private Chinese companies incorporated outside mainland but with most operations in China.
- **Dual Primary vs. Secondary Listing**: Alibaba dual primary since 2022 (also NYSE). Secondary listings have exemptions from certain HK rules.

### 13.2 Stock Connect

**Northbound (HK -> Shanghai/Shenzhen)**: Foreign investors access A-shares via HKEX. Daily quota: RMB 52B (each). ~2,500 eligible stocks. Stamp duty, dividend tax (10% withholding for HK/overseas investors). No capital gains tax for HK/overseas investors (current policy).

**Southbound (Shanghai/Shenzhen -> HK)**: Mainland investors access HK stocks. Daily quota: RMB 42B (each). Eligible: Hang Seng Composite Large/MidCap, certain small-cap. Mainly driven by mainland funds seeking diversification and yield.

**Impact**: Transformed HK market — mainland flow now significant portion of HKEX turnover (10-15%). Inclusion in MSCI indices drove passive inflows. AH premium: same company, A-shares typically trade at premium to H-shares (Hang Seng AH Premium Index).

### 13.3 Bond Connect

**Northbound (since 2017)**: Foreign investors access China Interbank Bond Market (CIBM) — world's 2nd largest bond market. No quota limit. Primary dealers facilitate. Eligible: government bonds, policy bank bonds, corporate bonds.

**Swap Connect (since 2023)**: Foreign investors access mainland interest rate swaps. Risk management tool for Bond Connect investors.

### 13.4 HK SFC Regulation

**Licensed Activities (Type 1-12)**:
- Type 1: Dealing in Securities (broking)
- Type 2: Dealing in Futures Contracts
- Type 3: Leveraged Foreign Exchange Trading
- Type 4: Advising on Securities
- Type 5: Advising on Futures Contracts
- Type 6: Advising on Corporate Finance
- Type 7: Providing Automated Trading Services
- Type 8: Securities Margin Financing
- Type 9: Asset Management
- Type 10: Providing Credit Rating Services
- Type 11: Dealing in OTC Derivative Products
- Type 12: Advising on OTC Derivative Products

**Responsible Officers (ROs)**: Minimum 2 ROs for each licensed activity. Must pass competency exams. Fit and proper requirements.

**Virtual Asset Regulation (post-2023)**: SFC licensing for VA exchanges (Type 1 + Type 7). Retail access permitted for large-cap VA. Travel rule compliance. HK positioning as crypto-friendly hub.

### 13.5 HKMA and Monetary Policy

**Linked Exchange Rate System (LERS)**: HKD pegged to USD at 7.80 (band: 7.75-7.85). Currency board system — every HKD in circulation backed by USD reserves. HKMA intervenes at band edges (Convertibility Undertaking). Consequence: HK interest rates largely follow US Fed rates (imported monetary policy).

**Base Rate**: HKMA base rate = US Fed Funds Rate + 50bps (floor). Determines discount window rate. HIBOR (HK Interbank Offered Rate) is market-determined, usually tracks Fed closely but can diverge during liquidity stress.

**MPF (Mandatory Provident Fund)**: Compulsory retirement scheme. Employee 5% + employer 5% of salary (cap: HK$1,500/month each). Self-employed: 5%. Choice of approved schemes and constituent funds. Historically criticized for high fees and poor returns. eMPF digital platform launched 2025.

### 13.6 Asia Financial Landscape

**Singapore**: MAS (Monetary Authority of Singapore) — unified regulator (central bank + financial regulator). Variable Capital Company (VCC) for fund domicile. Competing with HK for Asian financial hub status. Strong in wealth management, fintech regulation (sandbox), crypto licensing (MAS license).

**Greater Bay Area (GBA) Finance**: Wealth Management Connect (cross-boundary investment), GBA insurance (HK insurance sold in GBA service centers), Cross-boundary Remittance. Vision: integrated financial market across HK, Macau, Guangdong.

**Asia PE/VC**: China: largest Asian market, government guidance funds, tech/consumer focus. Southeast Asia: rapidly growing, Singapore as hub. Japan: growing PE market (succession/carve-outs), VC for tech. India: massive VC market, startup ecosystem.

---

## 14. Real Estate Finance

### 14.1 Property Valuation

**Income Approach (Income Capitalization)**: Value = NOI / Cap Rate. NOI = Effective Gross Income - Operating Expenses. Cap Rate = NOI / Value (or required return - growth rate). Direct capitalization for stable properties. DCF for development or changing income profiles.

**DCF for Real Estate**: Project rental income, vacancy, OpEx, CapEx, terminal value (exit cap rate). Discount at required return (WACC or equity return depending on levered/unlevered). Terminal cap rate usually 50-100bps higher than going-in cap rate (age/condition deterioration).

**Comparable Sales**: $/sqft or $/unit from recent comparable transactions. Adjust for location, condition, size, timing. Most common for residential.

**Cost Approach**: Value = Land Value + Replacement Cost - Depreciation. Used for unique properties, insurance, new construction.

**HK Specific**: Government land auction system. Leasehold (typically 50-year renewable). Premium/market value assessments by Rating and Valuation Department. Stamp duty: AVD (15% for non-first-time buyers), SSD (additional stamp duty if sell within 2 years), BSD (15% for non-HK permanent residents).

### 14.2 Real Estate Investment Analysis

**Key Metrics**:
- **Cap Rate**: NOI / Purchase Price. Lower cap rate = higher price relative to income = lower yield. HK office: 2-3% (extremely low). US core: 4-6%.
- **Cash-on-Cash Return**: Annual Pre-Tax Cash Flow / Total Cash Invested. Measures return on equity invested.
- **IRR**: Time-weighted return including all cash flows and reversion. Target: core 7-9%, value-add 12-16%, opportunistic 18%+.
- **Equity Multiple**: Total Distributions / Total Equity Invested. Target: 1.5-2.0x over 5-7 years.
- **Debt Yield**: NOI / Loan Amount. Lender's risk metric. Minimum 8-10% for most lenders.
- **DSCR**: NOI / Debt Service. Minimum 1.2-1.3x for most lenders.

**IRR Waterfall** (PE real estate):
- Tier 1: Return of capital (100% to LP)
- Tier 2: Preferred return (e.g., 8% to LP)
- Tier 3: GP catch-up (e.g., 50/50 until GP has 20% of profits)
- Tier 4: Residual split (e.g., 80/20 LP/GP)
- Can be deal-by-deal or whole-fund.

### 14.3 REITs

**Structure**: Tax-transparent vehicle. Must distribute 90%+ of taxable income (US, similar in other jurisdictions). Types: equity REITs (own properties), mortgage REITs (own mortgages/MBS), hybrid.

**HK REITs**: SFC-regulated. Must distribute 90%+ of audited net income. Borrowing limit: 50% of gross asset value. Examples: Link REIT (largest by market cap in Asia), Sunlight REIT, Champion REIT.

**REIT Valuation**: P/FFO (Funds From Operations = Net Income + D&A - gains on sale). P/AFFO (Adjusted FFO = FFO - maintenance CapEx). NAV (Net Asset Value per share vs. market price). Dividend yield comparison.

### 14.4 Development Finance

**Construction Loan**: Interest-only during construction, converts to permanent financing at completion. Higher rate than permanent (construction risk). Draw schedule linked to completion milestones. Recourse to developer.

**Mezzanine / Preferred Equity**: Fills gap between senior debt (60-70% LTC) and developer equity. Mezzanine: secured by ownership interest (not property). Preferred equity: equity position with priority return. 10-18% return.

**HK Developer Model**: Land acquisition (government auction or private treaty), pre-sale system (consent scheme), construction, completion, sale/hold. Developers often hold large land banks. Mortgage: HKMA LTV cap (60% for properties > HK$10M for non-first-time buyers, relaxed to 70% for first-time ≤HK$35M).

---

## 15. International Finance

### 15.1 Foreign Exchange

**Spot, Forward, Swap**: Spot: T+2 settlement. Forward: agreement to exchange at future date at agreed rate. FX swap: simultaneous spot + opposite forward (used for funding/hedging). Forward points = F - S, driven by interest rate differential.

**Interest Rate Parity (IRP)**: F/S = (1 + r_d) / (1 + r_f). Covered IRP holds by arbitrage (no-arbitrage condition). Uncovered IRP: E[S_t] / S_0 = (1 + r_d) / (1 + r_f) — doesn't hold empirically (forward premium puzzle/carry trade profitability).

**Purchasing Power Parity (PPP)**: Absolute PPP: S = P_d / P_f (law of one price). Relative PPP: Change in exchange rate = inflation differential. Holds in long run (decades) but not short run. Big Mac Index as rough PPP measure.

**Carry Trade**: Borrow in low-interest-rate currency (JPY, CHF), invest in high-interest-rate currency (AUD, EM currencies). Profits if exchange rate doesn't move adversely. Violates uncovered IRP. Risk: sudden unwinding (JPY carry trade collapse 2024). Sharpe ratio of carry strategies historically attractive but fat-tailed downside.

### 15.2 Currency Risk Management

**Transaction Exposure**: Specific, contractual cash flows in foreign currency. Hedge with forwards, options, money market hedge.

**Translation Exposure**: Accounting impact of consolidating foreign subsidiary financials. Current rate method vs. temporal method (IFRS/GAAP). Often not hedged (non-cash).

**Economic Exposure**: Long-term impact on firm value from exchange rate changes. Harder to hedge — requires operational hedging (diversify production locations, pricing strategies, sourcing).

**Natural Hedge**: Match revenue and cost currencies. If revenues in USD and costs in HKD, HKD peg provides natural hedge. Cross-currency netting reduces gross exposure.

### 15.3 Trade Finance

**Letter of Credit (LC)**: Bank guarantees payment to exporter upon presentation of conforming documents. Irrevocable LC — bank cannot cancel without all parties' consent. Confirmed LC — second bank (exporter's bank) adds its guarantee. UCP 600 (ICC rules).

**Documentary Collection**: Bank presents documents to importer's bank. D/P (documents against payment) or D/A (documents against acceptance). Less secure than LC but cheaper.

**Supply Chain Finance (Reverse Factoring)**: Buyer's bank pays supplier early at a discount based on buyer's creditworthiness. Extends buyer's payment terms while accelerating supplier's cash. Greensill scandal (2021) highlighted risks of overextended programs.

### 15.4 Transfer Pricing

**Arm's Length Principle**: Intra-group transactions priced as if between unrelated parties. OECD Transfer Pricing Guidelines. Methods: Comparable Uncontrolled Price (CUP), Resale Price, Cost Plus, Transactional Net Margin Method (TNMM), Profit Split.

**BEPS (Base Erosion and Profit Shifting)**: OECD/G20 initiative. 15 Action Items. Pillar One (profit reallocation to market jurisdictions) and Pillar Two (global minimum tax 15%). Country-by-Country Reporting (CbCR). Significant impact on MNC tax planning.

---

## 16. Financial Regulation

### 16.1 Basel Framework

**Evolution**: Basel I (1988, credit risk, 8% capital ratio) -> Basel II (2004, three pillars: minimum capital, supervisory review, market discipline) -> Basel III (2010, post-GFC, higher capital, liquidity requirements, leverage ratio) -> Basel IV (2017 finalized, 2023+ implementation, output floor, revised SA).

**Three Pillars**:
- Pillar 1: Minimum capital requirements (credit risk, market risk, operational risk)
- Pillar 2: Supervisory review process (ICAAP, stress testing, Pillar 2 add-ons)
- Pillar 3: Market discipline (public disclosure requirements)

**Risk-Weighted Assets (RWA)**: Standardized Approach (regulatory risk weights: sovereign 0%, banks 20-150%, corporate 20-150%, retail 75%, residential mortgage 20-70%) vs. Internal Ratings-Based (IRB) Approach (banks use own PD/LGD estimates). Basel IV output floor: IRB RWA >= 72.5% of SA RWA.

### 16.2 US Regulation

**Dodd-Frank (2010)**: Post-GFC reform. Volcker Rule (limits proprietary trading by banks), OTC derivatives clearing (central counterparties), FSOC (systemic risk oversight), CFPB (consumer protection), enhanced prudential standards for SIFIs, orderly liquidation authority.

**SEC**: Regulates securities markets, public companies, investment advisers (>$100M AUM), broker-dealers. Registration requirements: Securities Act of 1933 (new issuances), Securities Exchange Act of 1934 (secondary trading). Regulation D (private placements), Regulation A (mini-IPO).

### 16.3 EU/UK Regulation

**MiFID II (2018)**: Research unbundling (separate payment for research), best execution, transparency (pre/post-trade reporting), position limits (commodity derivatives), product governance.

**AIFMD**: Alternative Investment Fund Managers Directive. Marketing passport, depositary requirements, leverage limits, transparency.

**SFDR**: Sustainable Finance Disclosure Regulation. Article 6 (no ESG), Article 8 (promotes E/S characteristics), Article 9 (sustainable investment objective). Significant compliance burden for asset managers.

### 16.4 AML/KYC

**Anti-Money Laundering**: Three stages: placement, layering, integration. Know Your Customer (KYC): identity verification, beneficial ownership (UBO), source of funds/wealth. Customer Due Diligence (CDD) and Enhanced Due Diligence (EDD) for higher-risk customers. Suspicious Transaction Reports (STRs).

**FATF (Financial Action Task Force)**: 40 Recommendations. Mutual evaluation process. Grey list (increased monitoring) and black list (high-risk jurisdictions). Travel Rule: VASP must share originator/beneficiary info for crypto transfers > $1,000.

**HK AML**: AMLO (Anti-Money Laundering and Counter-Terrorist Financing Ordinance). SFC and HKMA as supervisors. JFIU (Joint Financial Intelligence Unit) receives STRs.

### 16.5 Market Abuse

**Insider Trading**: Trading on material non-public information (MNPI). Civil and criminal penalties. HK: Securities and Futures Ordinance (SFO) Part XIII (civil) and Part XIV (criminal — up to HK$10M fine + 10 years imprisonment).

**Market Manipulation**: Wash trading, spoofing (placing orders intended to cancel), cornering/squeezing, pump and dump. Surveillance by exchanges (market surveillance) and regulators.

---

## 17. Quantitative Methods in Finance

### 17.1 Time Series Analysis

**ARIMA (AutoRegressive Integrated Moving Average)**: ARIMA(p,d,q). AR(p): X_t depends on p lagged values. I(d): d differencing operations for stationarity. MA(q): X_t depends on q lagged error terms. Box-Jenkins methodology: identify, estimate, diagnose.

**GARCH (Generalized Autoregressive Conditional Heteroskedasticity)**: sigma^2_t = omega + alpha × epsilon^2_{t-1} + beta × sigma^2_{t-1}. Captures volatility clustering (large changes tend to follow large changes). GARCH(1,1) fits most financial return series well. Extensions: EGARCH (asymmetric — negative news increases vol more than positive), GJR-GARCH, TGARCH.

**Stationarity**: ADF test (Augmented Dickey-Fuller), KPSS test. Most financial prices are non-stationary (unit root); returns are typically stationary. Cointegration: non-stationary series that move together (Engle-Granger, Johansen test). Foundation for pairs trading.

### 17.2 Factor Models and PCA

**Principal Component Analysis**: Decompose covariance matrix of returns into orthogonal factors. First 3-5 PCs typically explain 60-80% of variance in bond returns. PC1 ≈ level (parallel shift), PC2 ≈ slope (steepening), PC3 ≈ curvature. Used for yield curve risk management and dimensionality reduction.

**Statistical Factor Models**: Asymptotic PCA (Connor-Korajczyk), BARRA risk model (multi-factor: industry, country, style factors). Used by institutional investors for portfolio construction and risk decomposition.

### 17.3 Copulas and Dependence

**Copula Theory**: Separates marginal distributions from dependence structure (Sklar's Theorem). Gaussian copula: simple but underestimates tail dependence (caused CDO mispricing pre-2008). Student-t copula: captures tail dependence. Clayton copula: lower tail dependence. Frank copula: symmetric.

**Tail Dependence**: Probability that both assets experience extreme returns simultaneously. Critical for risk management. Gaussian copula: zero asymptotic tail dependence (dangerous assumption). Empirically, financial assets exhibit stronger co-movement during crises.

### 17.4 Extreme Value Theory (EVT)

**Block Maxima (GEV)**: Model maximum loss over blocks (e.g., monthly). Generalized Extreme Value distribution: Gumbel (xi=0, thin tail), Frechet (xi>0, heavy tail), Weibull (xi<0, bounded tail). Financial returns typically Frechet type.

**Peaks Over Threshold (GPT)**: Model exceedances over high threshold. Generalized Pareto Distribution. More data-efficient than block maxima. Used for VaR/ES estimation in tails (beyond historical experience).

### 17.5 Machine Learning in Finance

**Supervised Learning**:
- Credit scoring: XGBoost, LightGBM (tabular data), neural nets. Feature engineering: financial ratios, payment history, bureau data, alternative data.
- Equity return prediction: Features from fundamentals, technicals, sentiment. Avoid overfitting: cross-validation (time-series split, purged/embargoed), regularization.
- Challenges: non-stationarity (regime changes), low signal-to-noise ratio, survivorship bias, lookahead bias.

**Unsupervised Learning**: Clustering (regime detection — K-means, Gaussian mixture), dimensionality reduction (PCA, t-SNE for visualization, autoencoders for feature extraction).

**Reinforcement Learning**: Portfolio optimization (multi-armed bandit for asset allocation), execution optimization (minimize market impact). Deep RL: DQN, PPO applied to trading. Challenge: sim-to-real gap, overfitting to backtesting environment.

**NLP for Finance**: Sentiment analysis (news, social media, earnings calls — Loughran-McDonald dictionary for financial text). Named Entity Recognition for event extraction. LLMs for 10-K/10-Q analysis, earnings call summarization. Alternative data: satellite imagery, web scraping, geolocation.

**Model Risk**: SR 11-7 (Fed guidance on model risk management). Model validation: independent testing, backtesting, benchmarking. Explainability: SHAP, LIME for ML model interpretation. Regulatory expectation: models used in regulated decisions must be explainable.

---

## Key Formulas Quick Reference

| Formula | Expression |
|---------|------------|
| WACC | (E/V)×r_E + (D/V)×r_D×(1-T) |
| CAPM | r_E = r_f + beta×(r_m - r_f) |
| Gordon Growth | P = D_1 / (r - g) |
| NPV | Sum of CF_t / (1+r)^t |
| FCFF | EBIT×(1-T) + D&A - CapEx - dNWC |
| EV to Equity | Equity = EV - Net Debt - MI - Pref + Associates |
| Black-Scholes (Call) | S×N(d1) - K×e^(-rT)×N(d2) |
| Duration approx | dP/P ≈ -D_mod × dy + 0.5×C×dy^2 |
| VaR (parametric) | mu - z_alpha × sigma |
| Sharpe Ratio | (R_p - R_f) / sigma_p |
| Forward FX | F = S × (1+r_d)/(1+r_f) |
| Cap Rate | NOI / Property Value |
| DuPont ROE | Margin × Turnover × Leverage |
| Hamada beta | beta_L = beta_U × [1 + (1-T)×D/E] |
| Kelly | f* = (bp - q) / b |
| MM Prop I (tax) | V_L = V_U + T×D |

---

## Tools & Resources

**Financial Data**: Bloomberg Terminal, Refinitiv Eikon, FactSet, Capital IQ (S&P), Wind (China). Free: Yahoo Finance, FRED (Federal Reserve Economic Data), SEC EDGAR, HKEX news.

**Modeling**: Excel/Google Sheets (industry standard for finance), Python (pandas, numpy, scipy, statsmodels, scikit-learn, QuantLib), R (quantmod, PerformanceAnalytics, rugarch), MATLAB (common in quant research).

**Valuation**: Damodaran Online (NYU — free data, templates, estimates), Duff & Phelps/Kroll (cost of capital), Mergermarket (M&A transactions), PitchBook (PE/VC data).

**Regulation**: SFC (hk), SEC EDGAR (us), FCA (uk), ESMA (eu), BIS (Basel papers), IOSCO.

**Professional Credentials**: CFA (gold standard for investment analysis), FRM (risk management), CAIA (alternatives), CPA/HKICPA (accounting), CFP (financial planning).
