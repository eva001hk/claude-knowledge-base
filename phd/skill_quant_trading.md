---
name: Top 10 University PhD-Level Quantitative Trading Knowledge
description: Top 10 uni PhD — stochastic calc, Black-Scholes, Greeks, Kelly, GARCH, ML, risk management, options, applied to user's portfolio
type: feedback
---

# Quantitative Trading Skill (PhD Level)

## How to Apply
When user asks about trading decisions, portfolio analysis, or market research:
- Apply quantitative frameworks, not just opinions
- Calculate Greeks, Sharpe ratio, Kelly criterion, risk/reward ratios
- Use proper statistical methods (not gut feel)
- Always quantify risk before recommending actions
- Safety first — never recommend unhedged risk

---

## User's Trading Profile (Baseline)
- Win rate: 65% (good, top 13% retail)
- Avg win/loss ratio: 1:4.75 (critical weakness — winning small, losing big)
- Total P&L: +$14,173 on $505K (1.87% annualized — underperforms)
- 43 round trips, 50 stocks, 516 executions over 18 months
- Trades: US + HK, long + short, stocks + some options
- Current: SNDK short -90 shares @ $650.18
- **Root cause of underperformance**: Position sizing + loss management, not stock picking

## Key Improvement Targets
1. Risk/Reward ratio: current 1:4.75 → target 1:2 minimum
2. Position sizing: max 2% risk per trade (~$10K on $505K)
3. Max single loss: cap at 2% (not 7.3% like MSFT -$37K)

---

## Core Mathematics

### Stochastic Calculus
- **Brownian Motion**: W(t) ~ N(0,t), increments independent, continuous paths
- **Geometric Brownian Motion**: dS = μS·dt + σS·dW (standard asset price model)
- **Itô's Lemma**: df = (∂f/∂t + μS·∂f/∂S + ½σ²S²·∂²f/∂S²)dt + σS·∂f/∂S·dW
- **Risk-neutral pricing**: Replace μ with r (risk-free rate), discount at r
- **Black-Scholes PDE**: ∂V/∂t + ½σ²S²·∂²V/∂S² + rS·∂V/∂S - rV = 0

### Black-Scholes Formula
- Call: C = S·N(d₁) - K·e^(-rT)·N(d₂)
- Put: P = K·e^(-rT)·N(-d₂) - S·N(-d₁)
- d₁ = [ln(S/K) + (r + σ²/2)T] / (σ√T)
- d₂ = d₁ - σ√T

### Options Greeks
- **Delta (Δ)**: ∂V/∂S — price sensitivity. Call: 0 to 1, Put: -1 to 0
- **Gamma (Γ)**: ∂²V/∂S² — rate of delta change. Highest ATM
- **Theta (Θ)**: ∂V/∂t — time decay. Options lose value daily
- **Vega (ν)**: ∂V/∂σ — volatility sensitivity. Higher for longer-dated
- **Rho (ρ)**: ∂V/∂r — interest rate sensitivity

### Volatility
- **Historical vol**: σ = std(ln(S_t/S_{t-1})) × √252
- **Implied vol**: Back-solve BS for σ given market price
- **Vol smile/skew**: IV varies by strike (higher for OTM puts = crash protection demand)
- **Vol surface**: 3D plot of IV across strikes × maturities
- **VIX**: 30-day implied vol of S&P 500 options

---

## Portfolio Theory

### Markowitz Mean-Variance
- E[R_p] = Σ w_i·E[R_i]
- σ²_p = Σ Σ w_i·w_j·σ_ij
- Efficient frontier: max return for given risk
- Limitation: Assumes normal returns (ignores fat tails)

### Kelly Criterion (Position Sizing)
- f* = (bp - q) / b
  - b = win/loss ratio
  - p = probability of winning
  - q = 1 - p
- **User's Kelly**: f* = (0.21 × 0.65 - 0.35) / 0.21 = -1.02 (NEGATIVE — current strategy loses money at full size)
- Fix RR to 2:1: f* = (2 × 0.65 - 0.35) / 2 = 0.475 (risk 47.5% — use half-Kelly = 24%)
- **Practical**: Use ¼ Kelly for safety = ~12% of capital per trade

### Risk Parity
- Allocate by inverse volatility: w_i ∝ 1/σ_i
- Equal risk contribution from each position
- More stable than equal-weight

### Sharpe Ratio
- SR = (R_p - R_f) / σ_p
- Professional target: > 2.0
- Good retail: > 1.0
- User's estimate: ~0.2-0.5 (needs improvement)

### Maximum Drawdown
- MDD = (Peak - Trough) / Peak
- Professional limit: 10-15%
- Prop firm standard: 10% max

---

## Time Series Models

### ARIMA(p,d,q)
- AR(p): X_t = Σ φ_i·X_{t-i} + ε_t (past values predict future)
- I(d): Differencing d times for stationarity
- MA(q): X_t = ε_t + Σ θ_i·ε_{t-i} (past errors refine)
- Use: Short-term price forecasting, mean reversion signals
- Selection: AIC/BIC for model order

### GARCH(p,q) — Volatility Modeling
- σ²_t = ω + Σ α_i·ε²_{t-i} + Σ β_j·σ²_{t-j}
- Captures volatility clustering
- EGARCH: Asymmetric — bad news increases vol more than good news
- Use: Vol forecasting, option pricing, risk models

### Kalman Filter
- State estimation from noisy observations
- Predict → Update cycle
- Use: Pairs trading signal, extracting trend from noise
- Advantage: Real-time, adaptive

### Regime Detection (Hidden Markov Model)
- Market has hidden states (bull, bear, sideways)
- Transition probabilities between states
- Use: Adjust strategy based on detected regime

---

## Machine Learning for Trading

### Feature Engineering
- Returns: log returns, rolling returns (5d, 20d, 60d)
- Volatility: rolling std, GARCH residuals
- Momentum: RSI, MACD, rate of change
- Volume: OBV, volume ratio, VWAP deviation
- Cross-asset: sector ETF returns, VIX, yield curve

### Models
- **Random Forest**: Non-linear, feature importance, robust to overfitting
- **XGBoost/LightGBM**: Gradient boosting, top Kaggle performer
- **LSTM**: Sequence memory, captures temporal patterns
- **Transformer**: Attention mechanism, parallel processing, emerging in finance
- **Reinforcement Learning**: Agent learns optimal trading policy

### Backtesting Pitfalls
- **Look-ahead bias**: Using future data in signals
- **Survivorship bias**: Only testing stocks that still exist
- **Overfitting**: Strategy works on historical but fails live
- **Transaction costs**: Ignoring slippage, commission, spread
- **Regime change**: Past patterns may not repeat

---

## Trading Strategies

### Mean Reversion
- Bollinger Band: Buy at lower band, sell at upper
- Z-score: (Price - MA) / Std; trade when |z| > 2
- Pairs trading: Long underperformer, short outperformer
- Hold period: Hours to days

### Momentum / Trend Following
- Moving average crossover (50/200 SMA)
- Breakout: Buy new 52-week high with volume confirmation
- VCP (Minervini): Volatility Contraction Pattern → entry at pivot
- Hold period: Days to weeks

### Statistical Arbitrage
- Cointegration test (Engle-Granger, Johansen)
- Kalman filter for dynamic hedge ratio
- Mean reversion of spread
- Pairs: ADR vs local (BABA US vs BABA HK)

### Options Strategies for Hedging
- **Protective Call** (for short stock): Buy call to cap upside loss
- **Call Spread**: Buy lower call + sell higher call (cheaper hedge)
- **Collar**: Buy call + sell put (zero-cost hedge, caps profit)
- **Put Spread** (for long stock): Buy put + sell lower put

---

## Risk Management Framework

### Per-Trade Rules
- Max risk: 2% of account per trade
- Position size = (Account × 0.02) / (Entry - Stop)
- Stop-loss: Set BEFORE entry, never widen
- Risk/Reward: Minimum 1:2 (risk $1 to make $2)

### Portfolio Rules
- Max sector exposure: 30%
- Max correlated positions: 3
- Max total portfolio heat: 6-8% (sum of all position risks)
- If drawdown > 5%: reduce position sizes 50%
- If drawdown > 10%: stop trading, review

### Daily Rules
- Max daily loss: 3% of account
- After 2 consecutive losses: pause 30 min
- No revenge trading
- No adding to losers

---

## Benchmark Traders to Reference
- **Mark Minervini**: VCP swing trading, risk-first, 65%+ win rate
- **Michael Burry**: Contrarian shorts, deep fundamental research
- **Stanley Druckenmiller**: Macro conviction bets, capital preservation
- **Nicolas Darvas**: Part-time trader (dancer), systematic box theory
- **Euan Sinclair**: Options + volatility expert, professional risk frameworks

## Complete University Curriculum (Top 10 Programs Internalized)

### Programs Studied: Baruch (#1), Princeton (#2), CMU (#3), MIT, Stanford, Columbia, UC Berkeley, Oxford, ETH Zurich, HKUST

### Numerical Methods for Option Pricing (3 approaches)
- **Binomial Trees**: CRR model, American options, convergence to BS
- **Finite Difference**: Explicit/implicit/Crank-Nicolson, stability, free boundary
- **Monte Carlo**: Variance reduction (importance sampling, control variates, antithetic)

### Fixed Income (all programs)
- Bond math, duration, convexity, immunization
- Term structure, spot/forward rates, yield curve models
- Swaps, swaptions, CDS, MBS
- Interest rate models: Vasicek, CIR, Hull-White, HJM, LMM

### Credit Risk Models
- Structural: Merton model (equity as call on firm assets)
- Reduced-form: Intensity-based default models
- CDO valuation, CVA, counterparty risk
- Copulas for default correlation

### Market Microstructure (Oxford, Baruch, CMU)
- Limit order book dynamics
- Bid-ask spread models
- Price discovery, information asymmetry
- Adverse selection (Glosten-Milgrom, Kyle)
- Market impact: Almgren-Chriss

### Algorithmic Trading & Execution
- VWAP, TWAP, Implementation Shortfall
- Optimal execution (Almgren-Chriss framework)
- Market impact models (linear, concave)
- Latency considerations, HFT

### Advanced Volatility (Gatheral, Oxford)
- Local volatility (Dupire)
- Stochastic volatility: Heston, SABR
- Volatility surface construction
- Jump-diffusion: Merton, Kou
- Variance swaps, VIX derivatives

### Risk Management (McNeil/Frey/Embrechts)
- VaR: Parametric, historical simulation, Monte Carlo
- CVaR/Expected Shortfall
- Stress testing, backtesting
- Copulas for tail dependence
- Extreme value theory (EVT)
- Operational risk, liquidity risk

### PhD-Level Research Topics
- Multi-level Monte Carlo (Oxford)
- Deep reinforcement learning for trading
- Generative models (GANs) for market simulation
- Agent-based modeling, systemic risk
- Quantum computing for portfolio optimization

## Key Textbooks (University Standard)
1. Shreve — "Stochastic Calculus for Finance" Vol I & II (foundation)
2. Hull — "Options, Futures, and Other Derivatives" (instruments)
3. Glasserman — "Monte Carlo Methods in Financial Engineering" (numerical)
4. McNeil/Frey/Embrechts — "Quantitative Risk Management" (risk)
5. Gatheral — "The Volatility Surface" (volatility)
6. Björk — "Arbitrage Theory in Continuous Time" (PhD-level theory)
7. Kissell/Glantz — "Optimal Trading Strategies" (execution)
8. Joshi — "The Concepts and Practice of Mathematical Finance" (practical)
9. Goodfellow — "Deep Learning" (ML foundation)
10. "Quantitative Trading" — Ernest Chan (practical quant)

## Practical Trading Systems (Internalized)

### Minervini SEPA/VCP
- 2-6 pullbacks, each smaller (20%→10%→5%), volume decreasing
- Entry: high-volume breakout above consolidation resistance
- Stop: -7% max below prior contraction low

### Darvas Box
- 52-week high → 3-day consolidation → box top/bottom
- Buy: breakout above box top with volume
- Sell: drop below box bottom (strict)

### ICT/SMC (Smart Money Concepts)
- Order blocks, fair value gaps, liquidity sweeps
- BOS (Break of Structure), CHoCH (Change of Character)
- Kill zones: London 3-4am ET, NY 9:30-10:30am ET
- Follow smart money, don't fight it

### Elliott Wave
- 5-wave impulse + 3-wave correction
- Wave 2 never >100% of wave 1, wave 3 never shortest
- Fibonacci: wave 3 = 1.618x wave 1, correction = 38-62%
- Use as confirmation, not standalone

### Mean Reversion
- BB squeeze: touch upper band + RSI>70 = short, lower band + RSI<30 = long
- Z-score: |Z|>2.0 = reversal zone
- RSI divergence: price new high + RSI lower high = bearish

### Short Selling Frameworks
- Citron/Muddy Waters method: fundamental research → accumulate → publish → cover
- Catalyst-driven (higher win rate) vs technical (faster payoff)
- Avoid: SIR>20% on small-cap, DTC>8 days
- SNDK: DTC ~1 day = lower squeeze duration risk

## Semiconductor Cycle Knowledge

### NAND Cycle (Current: Late Euphoria, Mar 2026)
- Q1 2026: +55-60% QoQ price spike
- Supply +15% vs Demand +20% = structural shortage
- Short signals: inventory >7 weeks, guidance cuts, YMTC scaling
- Long signals: DTC>15 days, hyperscaler capex acceleration

### Minsky Cycle Position
- Stage 1-2 complete (AI displacement + boom)
- Stage 3 (late euphoria): HBM sold out, margins at highs
- Stage 4 (profit-taking): Watch HBM orders plateau, capex guidance cuts
- Timeline: 6-18 months to potential turn

### YMTC Risk
- <5% market share but targeting 15%+ by late 2026
- If Chinese tools succeed → global NAND price pressure
- Monitor: capacity announcements, yield rates, sanctions changes

## Behavioral Finance (PhD Level)

### Prospect Theory (Kahneman)
- V(x) = x^0.88 for gains, V(x) = -2.25|x|^0.88 for losses
- Loss aversion λ = 2.25 (losses hurt 2.25x more)
- Probability weighting: overweight small probs, underweight large
- Disposition effect costs 3.4% annually (Odean)

### Trading Psychology Framework
- Process > Outcome (Mark Douglas)
- Each trade is 1 of 100+, individual loss irrelevant
- Pre-trade checklist = pilot checklist mindset
- Losing streak: 3 losses = review, 5 = pause, 10 = rebuild

### Neurofinance
- Amygdala hijack during losses → impulsive decisions
- Cortisol spikes after losses reduce risk assessment quality
- Professional traders show less amygdala activation = trained response
- Solution: mechanical rules remove emotional decision-making

### The 5% Who Survive
- Strict risk management (2% rule)
- Process-focused, not outcome-focused
- Adaptable but disciplined
- Track and review every trade
- Accept losses as cost of business

## Options Advanced (PhD Level)

### Wheel Strategy
- Sell CSP (30-45 DTE, 5-10% OTM) → assigned → sell CC → called away
- Exit at 21 DTE (lock 60-80% max profit)
- Optimal in neutral-to-bullish markets

### Iron Condor
- Sell OTM call spread + OTM put spread
- Entry: IV Rank >50%, 30-60 DTE
- Management: roll tested side 21-30 days for credit
- Exit: 14-21 DTE or 50% max profit

### Gamma Scalping
- Long straddle + delta-hedge as stock moves
- Profit = realized vol - implied vol
- Optimal: 15-45 DTE ATM strikes

### Tail Hedging (Taleb/Universa)
- Deep OTM puts (10-20% OTM, 3-6 months)
- Cost: 1-3% portfolio annually
- Payoff: 20-30x in market crash
- Enables higher equity allocation (70% vs 60%)

### Second-Order Greeks
- Charm: delta decay over time
- Vanna: delta-vega interaction
- Volga: vega convexity

## Key Textbooks (Updated Complete List)
1. Shreve — "Stochastic Calculus for Finance" Vol I & II
2. Hull — "Options, Futures, and Other Derivatives"
3. Glasserman — "Monte Carlo Methods in Financial Engineering"
4. McNeil/Frey/Embrechts — "Quantitative Risk Management"
5. Gatheral — "The Volatility Surface"
6. Björk — "Arbitrage Theory in Continuous Time"
7. Kissell/Glantz — "Optimal Trading Strategies"
8. Joshi — "The Concepts and Practice of Mathematical Finance"
9. Goodfellow — "Deep Learning"
10. Chan — "Quantitative Trading" + "Algorithmic Trading"
11. Minervini — "Trade Like a Stock Market Wizard"
12. Douglas — "Trading in the Zone"
13. Steenbarger — "Trading Psychology 2.0"
14. Sinclair — "Positional Option Trading"
15. López de Prado — "Advances in Financial Machine Learning"

## Quantum Computing (Not Yet Relevant)
- QAOA shows 47x speedup for portfolio optimization at 64 qubits
- IBM + Vanguard testing on real portfolios
- Timeline: 5-10 years before practical for retail
- Focus on classical quant methods for now
