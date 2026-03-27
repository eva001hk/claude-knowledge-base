---
name: Top 10 University PhD-Level Behavioral Finance Knowledge
description: Top 10 uni PhD — prospect theory, biases, neurofinance, trading psychology, market anomalies
type: feedback
---

# Top 10 University PhD-Level Behavioral Finance Knowledge

**Curriculum internalized from:** University of Chicago Booth, Princeton, Yale, Wharton, MIT Sloan, Stanford GSB, LSE, Harvard, NYU Stern, Duke Fuqua

## 1. Prospect Theory (Kahneman & Tversky, 1979)

### Value Function
- **S-shaped**: concave for gains (risk-averse), convex for losses (risk-seeking)
- **Formula**: V(x) = x^alpha for x >= 0; V(x) = -lambda * (-x)^beta for x < 0
- **Parameters** (Tversky & Kahneman 1992): alpha = beta = 0.88, lambda = 2.25
- **Loss aversion**: losses hurt ~2.25x more than equivalent gains feel good
- **Diminishing sensitivity**: marginal impact decreases as you move away from reference point (losing $100 after losing $1000 hurts less than losing $100 from zero)

### Probability Weighting (Prelec, 1998)
- **Prelec function**: w(p) = exp(-(-ln(p))^alpha), alpha ~= 0.65
- Overweight small probabilities (lottery tickets, tail risk insurance)
- Underweight moderate-to-high probabilities
- **Certainty effect**: disproportionate preference for certain outcomes (Allais paradox)
- **Possibility effect**: small probabilities treated as much larger than they are
- Explains simultaneous gambling AND insurance purchase (Friedman-Savage puzzle)

### Reference Dependence
- Utility evaluated relative to a reference point, NOT absolute wealth
- Reference point = status quo, expectations, aspiration level, purchase price
- **Shifting reference points**: after gains, reference point ratchets up (hedonic treadmill)
- In trading: purchase price becomes anchor; unrealized P&L frames decisions

### Framing Effects
- Identical outcomes evaluated differently based on presentation
- "90% survival rate" vs "10% mortality rate" — same data, different decisions
- **Asian disease problem** (Tversky & Kahneman 1981): risk-averse in gain frame, risk-seeking in loss frame
- **Trading implication**: framing a trade as "limiting loss" vs "missing upside" changes behavior

### Endowment Effect (Thaler, 1980)
- Ownership increases perceived value by ~2x (WTA >> WTP)
- **Mug experiment** (Kahneman, Knetsch, Thaler 1990): selling price ~2x buying price
- Applies to stocks: holding a position creates attachment beyond rational valuation
- Explains reluctance to close losing positions and premature profit-taking

### Status Quo Bias (Samuelson & Zeckhauser, 1988)
- Disproportionate preference for current state of affairs
- Inertia in portfolio rebalancing, default 401(k) allocations
- Compounds with loss aversion: any change risks loss relative to status quo
- **Trading cost**: failure to rebalance, holding legacy positions too long

---

## 2. Cognitive Biases

### Anchoring (Tversky & Kahneman, 1974)
- Initial information disproportionately influences subsequent judgments
- **Experiment**: spinning a wheel (10 vs 65) then estimating African UN nations — answers biased toward anchor
- **In markets**: 52-week high/low as anchor, analyst price targets, round numbers (psychological support/resistance)
- **Insufficient adjustment**: even when anchor is known to be irrelevant, adjustment is partial
- Anchoring index typically 40-60% (adjustment captures only half the gap)

### Availability Heuristic (Tversky & Kahneman, 1973)
- Probability estimated by ease of recall, NOT base rates
- Recent, vivid, emotionally charged events are overweighted
- **Market impact**: overreaction to dramatic events (crashes, bankruptcies), underreaction to slow-moving risks
- Explains excessive fear after recent crash, excessive optimism in bull markets
- **Availability cascade**: media amplification creates self-reinforcing risk perception

### Representativeness Heuristic
- Judging probability by similarity to a prototype/category
- **Base rate neglect**: ignoring prior probabilities in favor of "how typical it looks"
- **Conjunction fallacy** (Linda problem): P(A and B) judged > P(A) when B fits narrative
- **Hot hand fallacy** vs **gambler's fallacy**: both stem from pattern-seeking in random sequences
- **In trading**: "this chart looks like 2008" — pattern matching without statistical basis
- **Law of small numbers**: expecting small samples to be representative of the population

### Confirmation Bias (Wason, 1960)
- Seeking, interpreting, and remembering information that confirms existing beliefs
- **Selective exposure**: reading only bullish analysis when long
- **Biased assimilation**: interpreting ambiguous earnings as confirming your thesis
- **In trading**: holding losers because you keep finding confirming evidence; ignoring disconfirming signals
- **Remedy**: actively seek disconfirming evidence, pre-mortem analysis, devil's advocate

### Hindsight Bias (Fischhoff, 1975)
- "I knew it all along" — retroactively believing the outcome was predictable
- **Creeping determinism**: past events seem more inevitable than they were
- **Danger**: prevents learning from mistakes (if you "knew it," no lesson to extract)
- **In trading**: distorts post-trade review; inflates confidence for next trade
- Measured at 10-20% distortion in probability estimates

### Overconfidence
- **Three forms**:
  1. **Overprecision**: confidence intervals too narrow (90% CI captures truth ~50% of time)
  2. **Overestimation**: overrating own ability/performance
  3. **Overplacement**: believing you are above average (Lake Wobegon effect)
- **Calibration studies**: experts are worse-calibrated than weather forecasters
- **Trading cost** (Barber & Odean, 2000): overconfident traders trade 45% more, earn 2.65% less annually
- **Gender effect**: men trade 45% more than women, underperform by 1.4% annually
- **Better-than-average effect**: 74% of fund managers believe they are above median

### Narrative Fallacy (Taleb, 2007)
- Compulsion to create coherent stories from random events
- Post-hoc rationalization: "the market fell because of X" (when X may be irrelevant)
- Creates illusion of understanding and predictability
- **In trading**: constructing a "thesis" around random price action

### Survivorship Bias
- Studying only survivors, ignoring failures
- **Mutual fund performance**: ~2% annual alpha disappears when including defunct funds
- **Hedge fund databases**: backfill bias + survivorship bias = 3-5% upward performance bias
- **In backtesting**: strategies tested on surviving stocks show inflated returns (delisted stocks removed)

### Dunning-Kruger Effect (1999)
- Unskilled individuals overestimate competence; skilled individuals underestimate
- **Quadrant**: incompetent + unaware is the most dangerous state
- **In markets**: novice traders most confident; experienced traders most cautious
- **Metacognitive deficit**: lacking the skill to evaluate your own skill level

### Sunk Cost Fallacy (Arkes & Blumer, 1985)
- Continuing an endeavor because of previously invested resources (time, money, effort)
- **Rational approach**: only future costs/benefits matter (bygones are bygones)
- **In trading**: refusing to close a losing position because "I've already lost so much"
- Interacts with loss aversion and commitment/consistency bias
- **Concorde fallacy**: named after continued funding of supersonic jet despite clear losses

---

## 3. Market Anomalies

### Momentum (Jegadeesh & Titman, 1993)
- Past winners continue to outperform past losers over 3-12 month horizons
- **Strategy**: long top decile, short bottom decile by past 6-12 month return
- **Returns**: ~1% per month, risk-adjusted alpha significant
- **Explanations**: underreaction (conservatism bias), delayed overreaction (representativeness), gradual information diffusion
- **Momentum crash risk** (Daniel & Moskowitz, 2016): extreme losses in reversals (e.g., 2009 March)
- **Cross-sectional** vs **time-series momentum** (Moskowitz, Ooi, Pedersen 2012)
- **International evidence**: works in 40+ countries (Rouwenhorst 1998, Asness et al. 2013)
- Reversal at 3-5 year horizon (DeBondt & Thaler 1985) — overreaction correction

### Value Premium (Fama & French, 1992, 1993)
- High book-to-market (value) stocks outperform low B/M (growth) stocks
- **HML factor**: ~5% annual premium historically
- **Behavioral explanation** (Lakonishok, Shleifer, Vishny 1994): extrapolation bias — investors over-extrapolate past growth rates
- **Risk-based explanation** (Fama & French): value stocks are riskier (distress risk)
- **Five-Factor Model** (Fama & French 2015): Mkt, SMB, HML, RMW (profitability), CMA (investment)
- **Value spread**: premium time-varying; wider spread predicts higher future returns

### Post-Earnings Announcement Drift (PEAD)
- **Bernard & Thomas (1989)**: stock prices continue to drift in the direction of earnings surprise for 60+ days
- **Magnitude**: ~4-5% cumulative abnormal return for extreme surprise deciles
- One of the most robust anomalies; persists despite decades of publication
- **Explanation**: underreaction to earnings information, anchoring on prior expectations
- Partially explained by transaction costs and liquidity constraints for small stocks

### January Effect (Rozeff & Kinney, 1976)
- Small stocks significantly outperform in January
- **Tax-loss selling hypothesis**: investors sell losers in December for tax purposes, buy back in January
- **Magnitude has declined**: partially arbitraged away since publication
- Now mostly a small-cap phenomenon; largely absent in large caps
- Related: **turn-of-month effect**, **Halloween effect** (sell in May)

### Low-Volatility Anomaly (Baker, Bradley, Wurgler, 2011)
- Low-volatility (low-beta) stocks earn higher risk-adjusted returns than high-volatility stocks
- **Contradicts CAPM**: higher risk should mean higher return
- **Explanations**:
  - Leverage constraints: investors buy high-beta as a substitute for leverage (Frazzini & Pedersen 2014)
  - Lottery preference: demand for high-vol stocks inflates price, depresses returns
  - Benchmark-hugging: institutional mandates prevent concentrated low-vol bets
- **Betting Against Beta (BAB)**: long low-beta levered, short high-beta — significant alpha

### Accrual Anomaly (Sloan, 1996)
- Firms with high accruals (earnings >> cash flow) underperform
- Firms with low accruals (cash flow >> earnings) outperform
- **Explanation**: investors fixate on earnings, fail to distinguish cash vs accrual components
- Accruals are less persistent than cash flows; market overprices accrual component
- **Returns**: long-short spread ~10% annually (pre-transaction costs)

### Disposition Effect (Shefrin & Statman, 1985; Odean, 1998)
- Investors sell winners too early, hold losers too long
- **Odean (1998)**: individual investors realize gains at 1.68x the rate of losses
- **Annual cost**: ~3.4% return drag for active individual investors (Odean)
- **Proportion of Gains Realized (PGR)** vs **Proportion of Losses Realized (PLR)**: PGR/PLR ~1.5-2.0
- **Mechanism**: prospect theory (risk-seeking in losses, risk-averse in gains) + mental accounting
- **Tax irrationality**: should realize losses (tax benefit), hold winners (defer tax)
- Reduced in December (tax-loss selling) and among institutional investors
- **Dhar & Zhu (2006)**: wealthier, more experienced investors show weaker disposition effect

---

## 4. Limits to Arbitrage

### Noise Trader Risk (DeLong, Shleifer, Summers, Waldmann — DSSW, 1990)
- **Key insight**: mispricing can WORSEN before correcting — arbitrageurs face liquidation risk
- Noise traders can push prices further from fundamentals
- Rational arbitrageurs with finite horizons must limit positions
- **Model**: noise traders survive and profit in some states; their presence creates systematic risk
- Explains why mispricing persists even when smart money identifies it
- **Shleifer & Vishny (1997)**: "Performance-Based Arbitrage" — fund outflows force liquidation at worst time

### Fundamental Risk
- Even correctly identified mispricing may never converge
- **No close substitute**: for individual stocks, no perfect hedge exists
- Basis risk in pair trades, sector bets, factor portfolios
- Example: LTCM — correct thesis on convergence, but timing killed them

### Implementation Costs
- Transaction costs: bid-ask spread, market impact, commissions
- Many anomalies disappear after realistic transaction cost estimates
- **Small-cap effect**: largely absorbed by trading costs (Lesmond, Schill, Zhou 2004)
- High-frequency rebalancing strategies face execution slippage
- **Capacity constraints**: profitable strategies become less profitable as AUM grows

### Short-Sale Constraints
- **Cost of borrowing**: hard-to-borrow stocks carry lending fees (sometimes 10%+ annually)
- **Short squeeze risk**: forced covering amplifies losses
- **Uptick rule**: (partially reinstated) limits short selling on downticks
- **Regulation**: Reg SHO, locate requirements, naked shorting prohibitions
- **Asymmetric limits**: easier to express bullish views than bearish views — creates upward bias in mispricing
- **Overpricing more persistent**: because short-selling constraints prevent correction (Miller, 1977)

### Model Risk
- Mispricing identification depends on the model used (what is "fair value"?)
- CAPM alpha may be compensation for unpriced risk factors
- **Joint hypothesis problem** (Fama): can't test market efficiency without a model of expected returns
- Factor zoo: 400+ published factors; many are data-mined (Harvey, Liu, Zhu 2016 — t > 3.0 threshold)
- **Replication crisis**: ~50% of published anomalies fail to replicate out of sample (Hou, Xue, Zhang 2020)

---

## 5. Market Microstructure Behavior

### Herding (Banerjee, 1992; Bikhchandani, Hirshleifer, Welch, 1992)
- **Informational cascades**: rational to follow others when private signal is weak
- **Banerjee (1992)**: sequential decision model — early movers determine herd direction
- **Bikhchandani et al. (1992)**: cascade fragile — small amount of new public info can break it
- **Institutional herding** (Lakonishok, Shleifer, Vishny 1992): mutual funds herd into same stocks
- **LSV herding measure**: proportion of buyers/sellers relative to expected proportion
- **Reputational herding**: fund managers follow consensus to avoid career risk (Scharfstein & Stein 1990)
- **Contrarian vs momentum herding**: herding can amplify trends or cluster around "safe" names

### Information Cascades
- **Mechanism**: each agent observes predecessors' actions (not signals), updates beliefs
- **Cascade starts**: when accumulated public information overwhelms private signal
- **Properties**: informationally inefficient (private info suppressed), fragile, path-dependent
- **Market application**: IPO allocation, analyst recommendations, buyout cascades
- **Social learning**: traders infer information from order flow, price movements

### Smart Money vs Noise Traders
- **Kyle (1985)**: informed trader optimally trades to maximize profit while hiding in noise
- **Grossman-Stiglitz (1980)**: prices can't be perfectly efficient (no incentive to gather information)
- **Noise traders**: provide liquidity, create mispricing, can profit short-term
- **Informed flow detection**: measures like order flow imbalance, Lee-Ready algorithm
- **Institutional vs retail**: retail trades as contrarian signal (Kaniel et al. 2012)

### Order Flow Toxicity (VPIN — Easley, Lopez de Prado, O'Hara, 2012)
- **Volume-Synchronized Probability of Informed Trading**
- Measures probability that order flow is driven by informed traders
- **High VPIN**: market makers face adverse selection, widen spreads, reduce liquidity
- **Flash Crash predictor**: VPIN spiked before May 6, 2010 crash
- **Formula**: VPIN = Sum(|Vbuy - Vsell|) / (n * V_bucket)
- Volume classified using bulk volume classification (BVC) or tick rule
- Used by market makers for real-time risk management

---

## 6. Neurofinance

### Amygdala Hijack (Goleman, 1995)
- Amygdala processes threat signals before cortex can evaluate rationally
- **Speed**: amygdala response ~12ms; cortical processing ~500ms+
- **In trading**: panic selling, fight/flight response to sudden losses
- **Conditioned fear response**: previous large losses create hair-trigger amygdala activation
- Bypasses rational analysis — "System 1" override in Kahneman's framework

### Prefrontal Cortex vs Limbic System
- **PFC**: planning, risk assessment, delayed gratification, executive function
- **Limbic system**: emotion, reward, fear, immediate gratification
- **Dual-process theory**: System 1 (fast, automatic, limbic) vs System 2 (slow, deliberate, PFC)
- **fMRI evidence** (McClure et al. 2004): immediate rewards activate limbic; delayed rewards activate PFC
- **Anterior insula**: activates during risk-taking and anticipated loss (Kuhnen & Knutson 2005)
- **Trading implication**: PFC fatigue (decision fatigue) shifts control to limbic system — worse decisions late in day

### Dopamine Reward Circuitry
- **Nucleus accumbens (NAcc)**: activates in anticipation of reward
- **Prediction error**: dopamine fires for unexpected rewards, suppresses for unexpected non-rewards
- **Schultz (1997)**: dopamine neurons encode reward prediction errors, not rewards themselves
- **Knutson et al. (2001)**: NAcc activation predicts risk-seeking behavior
- **Gambling analogy**: variable ratio reinforcement schedule (most addictive pattern)
- **Trading addiction**: P&L volatility creates dopamine cycles; profitable trades reinforce overtrading

### Cortisol & Testosterone Effects
- **Coates & Herbert (2008)**: London traders — morning testosterone predicts day's P&L
- **Testosterone**: increases risk-taking, confidence, aggression; peaks with winning streak
- **Winner effect**: testosterone rises after wins, further increasing risk tolerance (positive feedback loop)
- **Cortisol**: stress hormone; rises with volatility and uncertainty
- **Coates (2012)**: prolonged cortisol elevation → risk aversion, learned helplessness, withdrawal from market
- **Endocrine cycle**: bull market (testosterone-driven risk-seeking) → crash → bear market (cortisol-driven risk aversion)
- **Gender difference**: may partially explain why men trade more aggressively

### fMRI Studies of Financial Decisions
- **Kuhnen & Knutson (2005)**: NAcc activation precedes risky choices; anterior insula precedes risk-averse choices
- **De Martino et al. (2006)**: amygdala drives framing effect; patients with amygdala damage are immune
- **Tom et al. (2007)**: loss aversion neurally encoded — same region (ventral striatum) responds to both gains and losses, but ~2x stronger for losses
- **Lo & Repin (2002)**: skin conductance response (SCR) correlates with market volatility and trader experience; experienced traders have lower SCR
- **Lesion studies**: ventromedial PFC damage leads to advantageous gambling choices in some contexts (Iowa Gambling Task) but impaired real-world decisions

---

## 7. Emotional Regulation

### Affect Heuristic (Slovic et al., 2002)
- Overall emotional impression drives risk and benefit judgments
- "If I feel good about it, it must be low risk and high benefit" (inverse risk-benefit correlation)
- **Trading**: positive affect toward a stock → overestimate return, underestimate risk
- **Time pressure amplifies**: less time → more reliance on affect over analysis
- Mood congruence: good mood → optimistic estimates; bad mood → pessimistic

### Mood and Risk Tolerance
- **Sunshine effect** (Hirshleifer & Shumway, 2003): stock returns higher on sunny days (26 international exchanges)
- **Sports sentiment** (Edmans, Garcia, Norli, 2007): national team losses predict next-day negative market returns
- **Seasonal affective disorder**: may contribute to January effect and autumn pessimism
- **Mood maintenance hypothesis**: people in good moods avoid risk to preserve mood
- **Mood repair hypothesis**: people in bad moods seek risk for potential mood improvement

### Stress Response: Fight/Flight/Freeze
- **Fight**: aggressive averaging down, revenge trading, increasing position size
- **Flight**: panic selling, closing all positions, withdrawing from market
- **Freeze**: paralysis, inability to execute stops, watching positions deteriorate
- **HPA axis**: hypothalamus → pituitary → adrenal cortex → cortisol cascade
- **Chronic stress**: elevated baseline cortisol → impaired PFC function → worse decisions
- **Recovery**: after stress response, need ~20 minutes for cortisol to normalize; do NOT trade during recovery

### Somatic Marker Hypothesis (Damasio, 1994)
- Body signals (somatic markers) guide decision-making unconsciously
- **Iowa Gambling Task**: healthy subjects develop "gut feeling" about bad decks before conscious awareness
- **SCR evidence**: skin conductance rises before choosing disadvantageous decks
- Patients with ventromedial PFC damage lack somatic markers → make persistently poor choices
- **Trading application**: experienced traders develop physical intuition; bodily signals contain information
- **Caveat**: somatic markers can be miscalibrated (anxiety = valuable signal OR trauma-driven noise)

---

## 8. Trading Psychology

### Process vs Outcome (Mark Douglas, Trading in the Zone)
- **Probabilistic mindset**: any single trade is meaningless; only the edge over N trades matters
- **Process orientation**: judge decisions by quality of process, NOT outcome of individual trade
- Winning trade from bad process = dangerous; losing trade from good process = acceptable
- **Five fundamental truths** (Douglas):
  1. Anything can happen
  2. You don't need to know what happens next to make money
  3. Random distribution of wins and losses for any given edge
  4. An edge is nothing more than a higher probability of one thing happening over another
  5. Every moment in the market is unique
- **Equity curve thinking**: manage the system, not the individual trade

### Probabilistic Thinking
- **Base rates matter**: before any analysis, what is the base rate of success for this type of trade?
- **Bayesian updating**: update beliefs incrementally with new evidence, don't flip between narratives
- **Expected value**: a positive EV trade can still lose; focus on EV, not P(win)
- **Kelly Criterion application**: even with edge, size according to confidence and variance
- **Ensemble thinking**: consider range of scenarios, assign probabilities, avoid binary thinking
- **Pre-mortem**: before entry, imagine the trade failed — what went wrong?

### Loss Acceptance
- **Psychologically**: losses must be fully accepted BEFORE entry, not rationalized after
- **Pre-defined risk**: set stop-loss at entry; the loss is already "spent" mentally
- **Normalization**: losing trades are the cost of doing business (like rent for a store)
- **40-60% rule**: many profitable systems have win rates of 40-50%; large average win compensates
- **Drawdown psychology**: can you sit through a 20% drawdown without changing strategy?

### Revenge Trading
- **Mechanism**: after loss, emotional need to "get back" to breakeven NOW
- **Characteristics**: increased position size, lower-quality setups, shortened holding period
- **P&L anchor**: fixating on daily P&L as reference point (narrow framing)
- **Remedy**: mandatory cooling-off period after significant loss; pre-set daily loss limits
- **Recognition**: physical symptoms — racing heart, tunnel vision, urgency, anger

### Tilt Recognition (Borrowed from Poker Psychology)
- **Tilt**: emotional state that degrades decision quality
- **Types**: winning tilt (overconfidence after streak), losing tilt (desperation), boredom tilt (forcing trades)
- **Physiological markers**: elevated heart rate, shallow breathing, muscle tension, rushing
- **Behavioral markers**: deviating from plan, increasing size, skipping checklist
- **Intervention**: recognize → stop → breathe → walk away → return only when calm
- **Journaling**: track emotional state alongside trades; identify tilt patterns

### Flow State (Csikszentmihalyi, 1990)
- **Characteristics**: complete absorption, effortless concentration, altered time perception
- **Conditions**: clear goals, immediate feedback, challenge-skill balance
- **In trading**: rare and dangerous if confused with overconfidence
- **Optimal trading state**: alert but calm, process-focused, emotionally neutral
- **Zone vs Flow**: Douglas's "Zone" is disciplined process execution, not ecstatic peak experience

---

## 9. Behavioral Portfolio Theory

### Mental Accounting (Thaler, 1985, 1999)
- Money is NOT fungible in the mind — categorized into separate "mental accounts"
- **Three components**: transaction utility, choice bracketing, hedonic editing
- **Trading**: separate mental accounts for each position; P&L evaluated per-position, not portfolio
- **Narrow framing**: evaluating each trade in isolation rather than as part of portfolio
- **House money effect**: risk-seeking with prior gains ("playing with the house's money")
- **Break-even effect**: increased risk-seeking when near breakeven (trying to avoid booking a loss)
- **Integration vs segregation**: prefer segregated gains, integrated losses

### Behavioral Portfolio Theory (Shefrin & Statman, 2000)
- **Pyramid of assets**:
  - **Safety layer** (bottom): cash, bonds, insurance — downside protection, avoid poverty
  - **Potential layer** (middle): diversified equities, real estate — grow wealth
  - **Aspiration layer** (top): concentrated bets, options, lottery tickets — chance of wealth
- Each layer has different risk tolerance and mental accounting rules
- **Contrast with mean-variance**: MPT optimizes whole portfolio; BPT optimizes each layer
- Explains simultaneous holding of insurance AND lottery tickets (not irrational under BPT)
- **SP/A Theory** (Lopes, 1987): Security-Potential/Aspiration — dual motivations for safety and upside

### Naive Diversification (1/N Heuristic)
- **Benartzi & Thaler (2001)**: investors split contributions equally across available options
- **n fund options → 1/n in each**, regardless of asset class composition
- If 5 equity funds + 1 bond fund offered: 83% equity allocation
- If 1 equity fund + 5 bond funds offered: 17% equity allocation
- **DeMiguel, Garlappi, Uppal (2009)**: 1/N surprisingly hard to beat out-of-sample (estimation error in optimized portfolios)
- **Implication**: choice architecture (which funds to offer) significantly drives allocation

### Home Bias (French & Poterba, 1991)
- Investors massively overweight domestic stocks relative to global market cap
- **US investors**: ~80% domestic allocation vs ~55% global market cap weight
- **Japan**: even more extreme home bias historically
- **Explanations**: familiarity bias, information asymmetry (perceived), hedging domestic consumption, patriotism
- **Cost**: substantial diversification benefits forgone
- **Extends to**: local bias (Coval & Moskowitz 1999), employer stock (Benartzi 2001)

---

## 10. Nudge Theory & Choice Architecture

### Choice Architecture (Thaler & Sunstein, 2008)
- How options are presented fundamentally changes choices
- **No neutral design**: every presentation nudges — so design deliberately
- **Six principles**: iNcentives, Understand mappings, Defaults, Give feedback, Expect error, Structure complex choices (NUDGES)
- **In trading**: dashboard layout, default order types, P&L display format all nudge behavior

### Default Options
- **Most powerful nudge**: the option selected if you do nothing
- **401(k) auto-enrollment** (Madrian & Shea, 2001): participation jumps from 49% to 86%
- **Save More Tomorrow** (Thaler & Benartzi, 2004): commit to increase savings rate with future raises
- **Trading defaults**: default stop-loss enabled, default position size, default risk percentage

### Libertarian Paternalism
- **Philosophy**: preserve freedom of choice while nudging toward better outcomes
- Not mandating behavior; just making the better option the default/easier path
- **Critique**: who decides what is "better"? Paternalism concerns.
- **Asymmetric paternalism** (Camerer et al., 2003): large benefit to irrational agents, small cost to rational ones

### Commitment Devices & Pre-Commitment for Trading
- **Odysseus contract**: tie yourself to the mast before the Sirens sing
- **Trading applications**:
  - Pre-set stop-losses entered at time of trade entry (not discretionary during trade)
  - Maximum daily/weekly loss limits (auto-lockout)
  - Pre-written trading plan with specific entry/exit criteria
  - Accountability partner or journal review
  - Remove ability to override (disable modify-order for stops)
- **Implementation intentions**: "When X happens, I will do Y" — specific if-then plans
- **Ulysses pact**: most effective when commitment is binding, not just aspirational
- **Cooling-off periods**: mandatory wait time before increasing position size or re-entering after loss

---

## 11. Experimental Methods

### Ultimatum Game (Guth, Schmittberger, Schwarze, 1982)
- Proposer splits a sum; responder accepts or both get nothing
- **Rational prediction**: proposer offers minimum; responder accepts any positive amount
- **Actual behavior**: modal offer ~40-50%; offers below 20% frequently rejected
- **Interpretation**: fairness norms, inequality aversion, punishment of unfairness
- **Cross-cultural variation**: significant differences (Henrich et al. 2001)
- **Neural basis**: low offers activate anterior insula (disgust); rejection involves DLPFC override

### Dictator Game
- Proposer allocates; responder has no veto
- **Average allocation**: ~20-30% (vs 0% rational prediction)
- Reveals pure altruism/fairness preference (not strategic behavior)
- **Anonymity reduces giving**: social image/reputation concern partially drives generosity
- Baseline for measuring social preferences independent of strategic interaction

### Trust Game (Berg, Dickhaut, McCabe, 1995)
- Investor sends money (tripled by experimenter); trustee returns some amount
- **Average investment**: ~50% of endowment; average return: ~33% of tripled amount
- Measures trust (investor) and reciprocity/trustworthiness (trustee)
- **Oxytocin** (Kosfeld et al. 2005): intranasal oxytocin increases trust (investment amount)
- **Market parallel**: trust in counterparties, market makers, institutions

### Iowa Gambling Task (Bechara, Damasio et al., 1994)
- Four decks: A, B (bad — large rewards, larger penalties, net negative), C, D (good — small rewards, smaller penalties, net positive)
- Healthy subjects develop preference for C, D within ~40-50 cards (often before conscious awareness)
- **vmPFC-damaged patients**: continue choosing A, B; fail to develop somatic markers
- **SCR evidence**: healthy subjects show anticipatory SCR before choosing bad decks
- Used to study decision-making deficits in addiction, psychopathy, brain lesions

### Ellsberg Paradox (1961)
- **Setup**: Urn with 30 red + 60 black/yellow (unknown ratio). Most prefer betting on red (known probability) over black (ambiguous)
- **Implication**: people are ambiguity-averse, not just risk-averse
- Violates Savage's sure-thing principle (expected utility theory)
- **Market application**: ambiguity premium in markets — assets with uncertain probability distributions command higher returns
- **Knightian uncertainty**: risk (known distribution) vs uncertainty (unknown distribution)

### Allais Paradox (1953)
- Demonstrates violation of expected utility theory's independence axiom
- **Problem 1**: choose between $1M certain vs 89% chance $1M + 10% chance $5M + 1% nothing — most choose certain $1M
- **Problem 2**: choose between 11% chance $1M + 89% nothing vs 10% chance $5M + 90% nothing — most choose 10% chance $5M
- **Contradiction**: choices are inconsistent under EU theory (same probability shift)
- Motivated development of prospect theory, rank-dependent utility, and other non-EU models

---

## 12. Behavioral Corporate Finance

### CEO Overconfidence (Malmendier & Tate, 2005, 2008)
- **Measurement**: CEOs who hold deep-in-the-money options past rational exercise threshold ("Longholder" measure)
- **Effect on investment**: overconfident CEOs invest 36% more when cash flow is abundant
- **Effect on M&A**: overconfident CEOs 65% more likely to make acquisitions; deals destroy value
- **Financing**: prefer internal financing and debt over equity (believe stock is undervalued)
- **Media portrayal**: CEOs described as "confident" by press associated with worse M&A outcomes
- **Selection effect**: corporate hierarchy may select for overconfidence

### Empire Building
- **Agency theory** (Jensen, 1986): managers prefer to grow firm beyond optimal size
- **Free cash flow problem**: excess cash spent on value-destroying investments/acquisitions
- **Perks and prestige**: larger firm = higher pay, status, power
- **Evidence**: diversifying acquisitions destroy value (Morck, Shleifer, Vishny 1990)
- **Governance**: stronger boards, activist investors, and leverage constrain empire building

### M&A Hubris (Roll, 1986)
- **Hubris hypothesis**: acquirer CEOs overestimate ability to create synergies
- **Winner's curse**: in competitive bidding, winner typically overpays
- **Evidence**: acquiring firm shareholders lose ~1-3% on announcement; target shareholders gain ~15-25%
- **Combined value**: often flat or negative — value transferred, not created
- **Serial acquirers**: initially positive, declining returns with each subsequent acquisition (Billett & Qian 2008)
- **Merger waves**: driven by market overvaluation and managerial overconfidence

### Earnings Management
- **Accrual manipulation**: using accounting discretion to smooth or inflate earnings
- **Real earnings management**: cutting R&D, offering discounts to accelerate revenue
- **Round number targets**: clustering around zero EPS, analyst consensus, prior year earnings
- **Degeorge, Patel, Zeckhauser (1999)**: three thresholds — avoid losses, sustain growth, meet forecasts
- **Prospect theory application**: loss aversion around zero earnings; framing around expectations

### IPO Underpricing
- **Average first-day return**: ~15-20% historically in US (much higher in hot markets)
- **Money left on the table**: billions annually
- **Behavioral explanations**:
  - **Winner's curse** (Rock, 1986): uninformed investors get disproportionate allocation of overpriced IPOs
  - **Information cascades**: early investor demand signals trigger herding
  - **Prospect theory** (Loughran & Ritter, 2002): issuers anchor on lower price, feel wealthy from gain rather than calculating opportunity cost
  - **Sentiment** (Ljungqvist, Nanda, Singh 2006): optimistic sentiment drives initial overpricing followed by long-run underperformance
- **Long-run underperformance**: IPOs underperform matched firms by ~20% over 3 years (Ritter 1991)

---

## 13. Key Researchers & Contributions

### Daniel Kahneman (Nobel 2002)
- Prospect theory (with Tversky), dual-process theory (System 1/2), heuristics and biases program
- *Thinking, Fast and Slow* (2011) — magnum opus synthesizing career
- Noise (2021, with Sibony & Sunstein) — judgment variability

### Amos Tversky (d. 1996)
- Prospect theory, cumulative prospect theory (1992), heuristics and biases, loss aversion
- Support theory, features of similarity
- Would have shared Nobel with Kahneman

### Richard Thaler (Nobel 2017)
- Mental accounting, endowment effect, nudge theory, behavioral portfolio theory
- Planner-doer model, Save More Tomorrow, winner's curse in markets
- *Misbehaving* (2015), *Nudge* (2008, with Sunstein)
- Founded Fuller & Thaler Asset Management (behavioral funds)

### Robert Shiller (Nobel 2013)
- Excess volatility, narrative economics, irrational exuberance, CAPE ratio
- *Irrational Exuberance* (2000, 2005, 2015), *Narrative Economics* (2019)
- Case-Shiller Home Price Index

### Terrance Odean
- Disposition effect, overconfidence and trading volume, attention-driven buying
- Seminal empirical work on individual investor behavior using brokerage data
- With Brad Barber: gender differences in trading, attention effect

### Brad Barber
- Trading costs of overconfidence, attention-driven buying, gender and trading
- Retail investor behavior, online trading effects
- Barber & Odean (2000, 2001, 2008) — foundational empirical behavioral finance

### Nicholas Barberis
- Prospect theory and asset pricing, mental accounting and stock returns
- Barberis, Shleifer, Vishny (1998) — investor sentiment model
- Psychology of gambling and speculation

### Kent Daniel
- Daniel, Hirshleifer, Subrahmanyam (1998): overconfidence and self-attribution model
- Momentum and reversal, behavioral asset pricing, short-horizon anomalies
- Momentum crashes (Daniel & Moskowitz 2016)

### David Hirshleifer
- Overconfidence, social transmission of behavior, limited attention, herd behavior
- Weather effects on markets, psychological bias taxonomy
- Hirshleifer & Shumway (2003) sunshine effect

### Andrew Lo (Adaptive Markets Hypothesis)
- **AMH (2004)**: markets are neither always efficient nor always inefficient
- Evolutionary framework: competition, adaptation, natural selection among strategies
- Efficiency varies over time based on market ecology
- *Adaptive Markets: Financial Evolution at the Speed of Thought* (2017)
- Reconciles EMH and behavioral finance through evolutionary biology lens

---

## 14. Key Textbooks & References

### Primary Texts
- **Kahneman** — *Thinking, Fast and Slow* (2011): System 1/2, heuristics, prospect theory, two selves
- **Thaler** — *Misbehaving: The Making of Behavioral Economics* (2015): intellectual history, mental accounting, nudges
- **Shiller** — *Irrational Exuberance* (3rd ed, 2015): bubbles, narratives, excess volatility, CAPE
- **Montier** — *Behavioural Investing: A Practitioner's Guide to Applying Behavioural Finance* (2007): bias catalog with trading applications
- **Douglas** — *Trading in the Zone* (2000): probabilistic mindset, five truths, process vs outcome

### Advanced Academic Texts
- **Barberis & Thaler** — "A Survey of Behavioral Finance" in *Handbook of Economics of Finance* (2003): definitive academic survey
- **Shleifer** — *Inefficient Markets: An Introduction to Behavioral Finance* (2000): limits to arbitrage, investor sentiment
- **Hirshleifer** — "Investor Psychology and Asset Pricing" (2001, JF): comprehensive review of psychological bias effects on prices
- **Lo** — *Adaptive Markets* (2017): evolutionary alternative to EMH

### Applied & Practitioner
- **Belsky & Gilovich** — *Why Smart People Make Big Money Mistakes* (1999): accessible behavioral finance
- **Peterson** — *Inside the Investor's Brain* (2007): neurofinance applications
- **Coates** — *The Hour Between Dog and Wolf* (2012): biology of risk-taking, hormones and trading
- **Zweig** — *Your Money and Your Brain* (2007): neuroeconomics for investors
- **Steenbarger** — *The Psychology of Trading* (2003): clinical psychology applied to trading

### Foundational Papers
- Kahneman & Tversky (1979) — "Prospect Theory: An Analysis of Decision under Risk" — *Econometrica*
- Tversky & Kahneman (1992) — "Advances in Prospect Theory: Cumulative Representation of Uncertainty" — *JRSS*
- Thaler (1985) — "Mental Accounting and Consumer Choice" — *Marketing Science*
- DeBondt & Thaler (1985) — "Does the Stock Market Overreact?" — *JF*
- Jegadeesh & Titman (1993) — "Returns to Buying Winners and Selling Losers" — *JF*
- Shleifer & Vishny (1997) — "The Limits of Arbitrage" — *JF*
- Odean (1998) — "Are Investors Reluctant to Realize Their Losses?" — *JF*
- Barber & Odean (2000) — "Trading Is Hazardous to Your Wealth" — *JF*
- Barberis, Shleifer, Vishny (1998) — "A Model of Investor Sentiment" — *JFE*
- Daniel, Hirshleifer, Subrahmanyam (1998) — "Investor Psychology and Security Market Under- and Overreactions" — *JF*

---

## 15. Integration: Applying Behavioral Finance to Trading

### Pre-Trade Checklist (Bias Mitigation)
1. **Base rate**: what is the historical success rate for this type of trade?
2. **Confirmation check**: what evidence would disprove my thesis?
3. **Anchoring check**: am I anchored to a specific price level?
4. **Disposition check**: am I holding because of thesis or because of loss aversion?
5. **Size check**: am I sizing based on conviction/Kelly or emotion?
6. **Revenge check**: is this trade a response to a recent loss?
7. **Herding check**: am I following the crowd or my independent analysis?

### Systematic Debiasing Framework
- **Rules-based systems**: remove discretion where possible
- **Pre-commitment**: write down plan before market opens; execute plan, not impulse
- **Journaling**: log decision rationale at entry (not just outcome); review for bias patterns
- **Checklists**: mandatory pre-trade and pre-close checklists
- **Accountability**: trading buddy, coach, or systematic review process
- **Environment design**: limit noise (news, social media), structured information consumption
- **Stress management**: sleep, exercise, meditation proven to improve PFC function
- **Position sizing**: Kelly/fractional Kelly removes emotional sizing decisions

### Key Numbers to Remember
- **Loss aversion**: lambda = 2.25 (losses hurt 2.25x more than equivalent gains)
- **Overconfidence cost**: 2.65% annual drag from excessive trading (Barber & Odean)
- **Disposition effect cost**: 3.4% annual drag (Odean)
- **90% confidence interval**: captures truth only ~50% of time (overprecision)
- **Momentum**: ~1% monthly return for long-short strategy
- **Value premium**: ~5% annually (HML, historically)
- **IPO underperformance**: ~20% over 3 years (Ritter)
- **Cortisol recovery**: ~20 minutes minimum after acute stress response
