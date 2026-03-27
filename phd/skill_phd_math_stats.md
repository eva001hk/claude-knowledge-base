---
name: Top 10 University PhD-Level Mathematics & Statistics
description: Top 10 uni PhD — analysis, measure theory, probability, stochastic processes, optimization, Bayesian, causal inference
type: feedback
---

# Top 10 University PhD-Level Mathematics & Statistics Knowledge Base

**Curriculum internalized from:** MIT, Stanford, Princeton, Harvard, Cambridge, Oxford, ETH Zurich, Berkeley, University of Chicago, Columbia

## 1. Linear Algebra

### Vector Spaces & Structure
- **Vector space** V over field F: closure under addition + scalar multiplication, 8 axioms
- **Subspace**: nonempty subset closed under + and scalar mult; test: 0 in S, closed under linear combo
- **Basis**: linearly independent spanning set; **dimension** = |basis| (invariant by Steinitz exchange)
- **Direct sum**: V = U + W with U ∩ W = {0}, written V = U ⊕ W
- **Quotient space** V/U: equivalence classes v + U, dim(V/U) = dim V - dim U
- **Dual space** V*: space of linear functionals V → F, dim V* = dim V (canonical isomorphism for finite dim)

### Linear Maps
- **Rank-nullity**: dim(ker T) + dim(im T) = dim V for T: V → W
- **Matrix representation**: [T]_B^C relative to bases B, C; change of basis: P^{-1}AP
- **Isomorphism**: bijective linear map; V ≅ W iff dim V = dim W (finite dim)

### Eigenvalues & Diagonalization
- **Eigenvalue** λ: Av = λv, characteristic polynomial p(λ) = det(A - λI)
- **Algebraic multiplicity** ≥ **geometric multiplicity** (dim eigenspace)
- **Diagonalizable** iff algebraic = geometric for all eigenvalues (equivalently, eigenvectors form basis)
- **Spectral theorem**: symmetric/Hermitian matrices are orthogonally/unitarily diagonalizable with real eigenvalues
- **Cayley-Hamilton**: every matrix satisfies its own characteristic polynomial

### Jordan Normal Form
- When not diagonalizable: Jordan blocks J_k(λ) = λI + N (N nilpotent shift)
- Jordan form J = P^{-1}AP, unique up to block ordering
- Generalized eigenspaces: V = ⊕ ker(A - λ_i I)^{n_i}
- Minimal polynomial: least degree monic polynomial annihilating A; divides characteristic polynomial

### Matrix Decompositions
- **SVD**: A = UΣV^T (U, V orthogonal, Σ diagonal with singular values σ_i = √(eigenvalues of A^TA))
  - Rank = number of nonzero singular values
  - Best rank-k approximation: truncated SVD (Eckart-Young theorem)
  - ||A||_2 = σ_max, ||A||_F = √(Σσ_i²)
- **QR decomposition**: A = QR (Q orthogonal, R upper triangular)
  - **Gram-Schmidt**: classical (unstable) vs modified (stable); produces orthonormal basis
  - Householder reflections: more numerically stable, O(2n²k) for n×k
  - Givens rotations: sparse structure exploitation
- **LU decomposition**: A = LU (L lower, U upper triangular); with pivoting PA = LU
  - Cost: O(n³/3); used for solving Ax = b efficiently
  - Cholesky: A = LL^T for symmetric positive definite, half the cost of LU
- **Schur decomposition**: A = QTQ* (T upper triangular, Q unitary); always exists over C
- **Polar decomposition**: A = UP (U unitary, P positive semidefinite)

### Positive Definite Matrices
- **SPD** (symmetric positive definite): x^TAx > 0 for all x ≠ 0
- Equivalent: all eigenvalues > 0; all leading minors > 0; Cholesky exists; all pivots > 0
- **Positive semidefinite**: ≥ 0; A = B^TB for some B
- Loewner order: A ≥ B iff A - B is PSD

### Pseudoinverse & Condition Number
- **Moore-Penrose pseudoinverse** A⁺: unique matrix satisfying 4 Penrose conditions
  - Via SVD: A⁺ = VΣ⁺U^T (invert nonzero singular values)
  - Least squares: x = A⁺b minimizes ||Ax - b|| with minimum ||x||
- **Condition number**: κ(A) = ||A|| · ||A⁻¹|| = σ_max/σ_min (for 2-norm)
  - Measures sensitivity to perturbation: ||δx||/||x|| ≤ κ(A) · ||δb||/||b||
  - κ ≈ 1: well-conditioned; κ >> 1: ill-conditioned

---

## 2. Real Analysis

### Metric Spaces
- **Metric** d: X × X → [0,∞): positivity, symmetry, triangle inequality
- **Examples**: Euclidean d_2, taxicab d_1, sup metric d_∞, discrete metric
- **Open ball** B(x,r) = {y : d(x,y) < r}; **closed ball** uses ≤
- **Equivalent metrics**: same open sets (same topology)

### Topology in Metric Spaces
- **Open set**: union of open balls; **closed set**: complement of open
- **Closure** cl(A): smallest closed set containing A; **interior** int(A): largest open subset
- **Dense**: cl(A) = X; **separable**: has countable dense subset
- **Compact**: every open cover has finite subcover
  - In R^n: compact ⟺ closed and bounded (Heine-Borel)
  - In metric spaces: compact ⟺ sequentially compact ⟺ complete + totally bounded
  - Continuous image of compact is compact; continuous function on compact set attains max/min
- **Connected**: not union of two disjoint nonempty open sets
  - Path-connected ⟹ connected (converse false in general, true in R^n open sets)
- **Complete**: every Cauchy sequence converges; **Baire category theorem**: complete metric space is not countable union of nowhere dense sets

### Sequences & Series
- **Bolzano-Weierstrass**: bounded sequence in R^n has convergent subsequence
- **Cauchy criterion**: converges iff Cauchy (in complete spaces)
- **Series convergence tests**: comparison, ratio, root, integral, Dirichlet, Abel
- **Absolute convergence** ⟹ convergence (converse false: alternating harmonic)
- **Power series**: radius of convergence R = 1/limsup|a_n|^{1/n}; uniform convergence on compact subsets of disk

### Continuity & Differentiation
- **Uniform continuity**: δ depends only on ε, not on point; continuous on compact ⟹ uniformly continuous
- **Lipschitz**: |f(x) - f(y)| ≤ L|x-y|; Lipschitz ⟹ uniformly continuous ⟹ continuous
- **Derivative**: f'(x) = lim_{h→0} [f(x+h) - f(x)]/h
- **Mean value theorem**: f(b) - f(a) = f'(c)(b-a) for some c ∈ (a,b)
- **Taylor's theorem**: f(x) = Σ_{k=0}^n f^(k)(a)/k! (x-a)^k + R_n(x)
  - Lagrange remainder: R_n = f^(n+1)(c)/(n+1)! (x-a)^{n+1}
- **Inverse function theorem**: if f'(a) ≠ 0 (or Df(a) invertible in R^n), f is locally invertible
- **Implicit function theorem**: F(x,y) = 0, ∂F/∂y invertible ⟹ y = g(x) locally

### Integration
- **Riemann integral**: sup of lower sums = inf of upper sums; f Riemann integrable iff discontinuities have measure zero
- **Lebesgue integral**: approximate f by simple functions from below; defined via measure theory
  - Lebesgue integrable ⟹ Riemann integrable (when both defined, values agree for bounded functions on bounded intervals)
  - L^1 functions: ∫|f| < ∞
- **Fundamental theorem of calculus**:
  - (1) F(x) = ∫_a^x f(t)dt ⟹ F'(x) = f(x) a.e.
  - (2) ∫_a^b f'(x)dx = f(b) - f(a) if f absolutely continuous
- **Improper integrals**: convergence tests parallel to series

### Function Spaces
- **L^p spaces**: f measurable with ∫|f|^p < ∞; ||f||_p = (∫|f|^p)^{1/p}
  - L^∞: essential supremum; ||f||_∞ = ess sup |f|
  - Holder's inequality: ||fg||_1 ≤ ||f||_p ||g||_q where 1/p + 1/q = 1
  - Minkowski's inequality: ||f+g||_p ≤ ||f||_p + ||g||_p (triangle inequality)
  - L^p complete (Riesz-Fischer theorem) ⟹ Banach space
- **Hilbert space**: complete inner product space; L^2 is Hilbert with ⟨f,g⟩ = ∫fḡ
  - Riesz representation: every continuous linear functional = inner product with some element
  - Orthonormal basis: Parseval's identity ||f||² = Σ|⟨f,e_n⟩|²
  - Projection theorem: closed convex set has unique nearest point
- **Banach space**: complete normed space; L^p (1 ≤ p ≤ ∞), C([a,b]) with sup norm
  - Open mapping theorem, closed graph theorem, uniform boundedness principle (Banach-Steinhaus)

### Convergence Types
- **Pointwise**: f_n(x) → f(x) for each x
- **Uniform**: sup_x |f_n(x) - f(x)| → 0; preserves continuity, allows interchange of limit and integral
- **L^p convergence**: ||f_n - f||_p → 0
- Relationships: uniform ⟹ pointwise; uniform ⟹ L^p (on finite measure spaces); L^p ⟹ convergence in measure ⟹ subsequence converges a.e.

---

## 3. Measure Theory

### Foundations
- **σ-algebra** F on X: contains X, closed under complement and countable union
  - Generated σ-algebra σ(C): smallest σ-algebra containing collection C
  - **Borel σ-algebra** B(R): generated by open sets (equivalently by open intervals, closed sets, etc.)
- **Measure** μ: F → [0,∞]: μ(∅) = 0, countable additivity
  - **Finite measure**: μ(X) < ∞; **σ-finite**: X = ∪A_n with μ(A_n) < ∞
  - **Probability measure**: μ(X) = 1

### Lebesgue Measure
- Unique translation-invariant measure on B(R) with λ([a,b]) = b - a
- **Lebesgue measurable sets**: Borel sets + subsets of measure-zero sets (completion)
- Vitali set: non-measurable (requires axiom of choice)
- Cantor set: uncountable, measure zero, nowhere dense
- **Regularity**: inner/outer regularity for Lebesgue measure

### Measurable Functions
- f: (X,F) → (R,B(R)) measurable iff f⁻¹(B) ∈ F for all B ∈ B(R)
  - Equivalently: {f > a} ∈ F for all a ∈ R
- Sums, products, limits, sup, inf of measurable functions are measurable
- **Simple function**: finite sum Σa_i · 1_{A_i}; every nonneg measurable f is limit of increasing simple functions

### Integration
- **Lebesgue integral** of simple function: ∫Σa_i 1_{A_i} dμ = Σa_i μ(A_i)
- General nonneg f: ∫f dμ = sup{∫s dμ : 0 ≤ s ≤ f, s simple}
- General f: ∫f = ∫f⁺ - ∫f⁻ (defined when at least one is finite; **integrable** when both finite)

### Convergence Theorems
- **Monotone Convergence Theorem (MCT)**: 0 ≤ f_n ↑ f ⟹ ∫f_n ↑ ∫f
- **Fatou's Lemma**: ∫liminf f_n ≤ liminf ∫f_n (for f_n ≥ 0)
- **Dominated Convergence Theorem (DCT)**: f_n → f a.e., |f_n| ≤ g ∈ L¹ ⟹ ∫f_n → ∫f
  - Most important for interchanging limit and integral; dominating function g is crucial
- **Vitali convergence theorem**: generalizes DCT using uniform integrability

### Product Measures & Fubini-Tonelli
- **Product σ-algebra**: F₁ ⊗ F₂ = σ({A₁ × A₂})
- **Product measure**: (μ₁ × μ₂)(A₁ × A₂) = μ₁(A₁)μ₂(A₂)
- **Tonelli** (nonneg): ∫∫f d(μ×ν) = ∫(∫f dν)dμ = ∫(∫f dμ)dν (no integrability needed)
- **Fubini** (integrable): same conclusion when ∫|f| d(μ×ν) < ∞
- Practical: use Tonelli to check integrability, then Fubini to compute

### Radon-Nikodym & Absolute Continuity
- **Absolute continuity** ν << μ: μ(A) = 0 ⟹ ν(A) = 0
- **Radon-Nikodym theorem**: ν << μ (σ-finite) ⟹ ∃ measurable f ≥ 0 with ν(A) = ∫_A f dμ
  - f = dν/dμ is the **Radon-Nikodym derivative** (density)
  - Chain rule: dν/dμ = (dν/dλ)/(dμ/dλ)
- **Lebesgue decomposition**: ν = ν_ac + ν_s (absolutely continuous + singular parts)
- **Singular**: ν ⊥ μ iff ∃A with μ(A) = 0, ν(A^c) = 0

---

## 4. Probability Theory

### Probability Spaces
- **(Ω, F, P)**: sample space, σ-algebra of events, probability measure
- **Random variable** X: Ω → R measurable; **distribution** P_X = P ∘ X⁻¹
- **CDF**: F(x) = P(X ≤ x); right-continuous, non-decreasing, F(-∞) = 0, F(+∞) = 1
- **PDF/PMF**: density f with F(x) = ∫_{-∞}^x f(t)dt (absolutely continuous case)

### Expectation
- E[X] = ∫_Ω X dP = ∫_R x dF(x) (Lebesgue-Stieltjes)
- **Linearity**: always; **monotonicity**: X ≤ Y ⟹ E[X] ≤ E[Y]
- **Jensen's inequality**: φ convex ⟹ φ(E[X]) ≤ E[φ(X)]
- **Markov**: P(|X| ≥ a) ≤ E[|X|]/a
- **Chebyshev**: P(|X - μ| ≥ kσ) ≤ 1/k²
- **Moment generating function**: M(t) = E[e^{tX}]; uniquely determines distribution when exists in neighborhood of 0

### Conditional Expectation
- E[X|G]: G-measurable random variable satisfying ∫_A E[X|G] dP = ∫_A X dP for all A ∈ G
- **Properties**: linearity, tower property E[E[X|G]] = E[X], E[X|G] = E[X] if X independent of G
- **Conditional variance**: Var(X) = E[Var(X|Y)] + Var(E[X|Y]) (law of total variance)
- Regular conditional distribution: version of conditional expectation as a kernel

### Independence
- Events: P(A ∩ B) = P(A)P(B); random variables: joint = product of marginals
- **Mutual independence** ≠ pairwise independence
- **Borel-Cantelli lemmas**:
  - (1) ΣP(A_n) < ∞ ⟹ P(A_n i.o.) = 0
  - (2) A_n independent + ΣP(A_n) = ∞ ⟹ P(A_n i.o.) = 1
- **Kolmogorov 0-1 law**: tail events have probability 0 or 1

### Modes of Convergence
- **Almost sure** (a.s.): P(X_n → X) = 1; strongest practical mode
- **In probability**: P(|X_n - X| > ε) → 0 for all ε > 0
- **In distribution** (weak): F_n(x) → F(x) at continuity points of F
- **L^p convergence**: E[|X_n - X|^p] → 0
- **Relationships**:
  - a.s. ⟹ in probability ⟹ in distribution
  - L^p ⟹ in probability (for p ≥ 1)
  - In probability ⟹ subsequence converges a.s.
  - Convergence in distribution + convergence to constant ⟹ convergence in probability
- **Slutsky's theorem**: X_n →_d X, Y_n →_p c ⟹ X_n + Y_n →_d X + c, X_nY_n →_d cX
- **Continuous mapping theorem**: g continuous, X_n →_d X ⟹ g(X_n) →_d g(X)

### Laws of Large Numbers
- **Weak LLN** (Khintchine): X_i iid, E[X_i] = μ ⟹ X̄_n →_p μ
- **Strong LLN** (Kolmogorov): X_i iid, E[|X_i|] < ∞ ⟹ X̄_n →_{a.s.} μ
- **Kolmogorov's SLLN** (independent, not identical): Σ Var(X_i)/i² < ∞ sufficient

### Central Limit Theorems
- **Lindeberg-Lévy CLT**: X_i iid, E[X_i] = μ, Var(X_i) = σ² < ∞ ⟹ √n(X̄_n - μ)/σ →_d N(0,1)
- **Lindeberg-Feller**: independent (not identical); Lindeberg condition sufficient (Feller: also necessary if max variance is negligible)
  - Lindeberg condition: for all ε > 0, (1/s_n²) Σ E[X_i² 1_{|X_i|>εs_n}] → 0
  - Lyapunov condition (stronger, easier): Σ E[|X_i|^{2+δ}]/s_n^{2+δ} → 0 for some δ > 0
- **Berry-Esseen**: rate of CLT convergence is O(1/√n) (with explicit constant)
- **Multivariate CLT**: √n(X̄ - μ) →_d N(0, Σ)
- **Delta method**: √n(g(X̄_n) - g(μ)) →_d N(0, g'(μ)²σ²)

### Characteristic Functions
- φ_X(t) = E[e^{itX}]; always exists, uniformly continuous, |φ| ≤ 1, φ(0) = 1
- **Uniqueness**: φ_X = φ_Y ⟹ X =_d Y
- **Inversion formula**: recovers distribution from characteristic function
- **Lévy continuity theorem**: φ_n → φ pointwise, φ continuous at 0 ⟹ X_n →_d X with char fn φ
- Independent sum: φ_{X+Y}(t) = φ_X(t)φ_Y(t)
- Moments: E[X^k] = (-i)^k φ^(k)(0) (when moments exist)

### Martingales
- **Martingale**: E[X_{n+1}|F_n] = X_n (submartingale: ≥, supermartingale: ≤)
- **Doob's optional stopping theorem**: E[X_τ] = E[X_0] under boundedness conditions
- **Martingale convergence theorem**: L¹-bounded martingale converges a.s.
- **Doob's maximal inequality**: P(max_{k≤n} X_k ≥ λ) ≤ E[X_n⁺]/λ for submartingale
- **Doob's L^p inequality**: ||max_{k≤n} |X_k| ||_p ≤ (p/(p-1)) ||X_n||_p for p > 1
- **Uniform integrability**: {X_n} UI ⟹ L¹ convergence (not just a.s.)
- **Azuma-Hoeffding**: bounded difference martingale has sub-Gaussian concentration
- Examples: random walks, partial sums, Polya urn, branching processes

---

## 5. Stochastic Processes

### Markov Chains (Discrete Time)
- **Markov property**: P(X_{n+1}|X_n,...,X_0) = P(X_{n+1}|X_n)
- **Transition matrix** P: P_{ij} = P(X_{n+1}=j|X_n=i), rows sum to 1
- **Classification of states**:
  - **Communicating classes**: i ↔ j if i → j and j → i; irreducible if one class
  - **Recurrent** vs **transient**: return probability = 1 vs < 1
  - **Positive recurrent**: expected return time < ∞; **null recurrent**: = ∞
  - **Period** d(i): gcd{n : P^n_{ii} > 0}; **aperiodic** if d = 1
- **Stationary distribution** π: πP = π, Σπ_i = 1
  - Exists and unique for irreducible positive recurrent chains
  - π_i = 1/E_i[T_i] (inverse of expected return time)
- **Ergodic theorem**: irreducible, aperiodic, positive recurrent ⟹ P^n_{ij} → π_j
- **Mixing time**: t_mix(ε) = min{t : max_x ||P^t(x,·) - π||_TV ≤ ε}
  - Spectral gap: 1 - λ_2 controls mixing; t_mix ≈ 1/(1-λ_2) · log(1/ε)
- **Reversibility**: detailed balance π_i P_{ij} = π_j P_{ji}; important for MCMC
- **Coupling**: bound mixing time by constructing joint process

### Continuous Time Markov Chains
- **Generator matrix** Q: Q_{ij} ≥ 0 for i≠j, Q_{ii} = -Σ_{j≠i} Q_{ij}
- **Kolmogorov equations**: P'(t) = QP(t) = P(t)Q; P(t) = e^{Qt}
- **Holding times**: exponential with rate -Q_{ii}

### Poisson Process
- **Definition**: N(t) counts events; N(0) = 0, independent increments, N(t) - N(s) ~ Poisson(λ(t-s))
- **Interarrival times**: iid Exponential(λ)
- **Superposition**: sum of independent Poisson processes is Poisson
- **Thinning**: each event kept with probability p gives Poisson(λp)
- **Compound Poisson**: S(t) = Σ_{i=1}^{N(t)} Y_i; E[S(t)] = λt · E[Y]
- **Non-homogeneous**: rate λ(t), N(t) ~ Poisson(∫₀ᵗ λ(s)ds)

### Brownian Motion
- **Definition**: B(0) = 0, independent increments, B(t) - B(s) ~ N(0, t-s), continuous paths a.s.
- **Properties**:
  - Nowhere differentiable a.s.; unbounded variation on any interval
  - Quadratic variation: [B,B]_t = t
  - Scaling: cB(t/c²) is Brownian motion
  - Time inversion: tB(1/t) is Brownian motion
  - Reflection principle: P(max_{s≤t} B(s) ≥ a) = 2P(B(t) ≥ a) for a > 0
  - Strong Markov property: Markov property holds at stopping times
- **Lévy characterization**: continuous local martingale with [M,M]_t = t ⟹ M is Brownian motion
- **Multidimensional**: independent components; covariance matrix Σ gives B ~ N(0, tΣ)
- **Geometric Brownian motion**: S_t = S_0 exp((μ - σ²/2)t + σB_t); used in Black-Scholes
- **Brownian bridge**: B(t) - tB(1), conditioned to return to 0 at t=1

### Stochastic Integration
- **Itô integral** ∫₀ᵗ H_s dB_s: defined for adapted, square-integrable H
  - **Itô isometry**: E[(∫H dB)²] = E[∫H² ds]
  - Itô integral is a martingale (for L² integrands)
- **Itô's formula** (stochastic chain rule): for f ∈ C²,
  - df(X_t) = f'(X_t)dX_t + ½f''(X_t)(dX_t)²
  - Key: (dB_t)² = dt, dt·dB_t = 0, (dt)² = 0
  - Multidimensional: df = Σ ∂f/∂x_i dX_i + ½ Σ ∂²f/∂x_i∂x_j d[X_i,X_j]
- **Stratonovich integral** ∫H ∘ dB: uses midpoint; obeys classical chain rule
  - Conversion: ∫H ∘ dB = ∫H dB + ½∫H' d[B,B] = ∫H dB + ½∫H'_s ds
  - Preferred in physics (coordinate invariance); Itô preferred in finance (martingale property)

### Stochastic Differential Equations
- **SDE**: dX_t = μ(X_t,t)dt + σ(X_t,t)dB_t
- **Existence & uniqueness**: Lipschitz + linear growth conditions (Picard iteration)
- **Important SDEs**:
  - **Geometric Brownian motion**: dS = μS dt + σS dB; solution S_t = S_0 e^{(μ-σ²/2)t+σB_t}
  - **Ornstein-Uhlenbeck**: dX = -θX dt + σ dB; mean-reverting, Gaussian
  - **CIR process**: dX = κ(θ-X)dt + σ√X dB; used for interest rates
  - **Langevin equation**: dV = -γV dt + σ dB; velocity of particle in fluid
- **Strong vs weak solutions**: pathwise vs distributional existence

### Girsanov Theorem
- **Change of measure**: under new measure Q defined by dQ/dP = Z_T (Radon-Nikodym):
  - Z_t = exp(-∫₀ᵗ θ_s dB_s - ½∫₀ᵗ θ_s² ds) (Doléans-Dade exponential)
  - B̃_t = B_t + ∫₀ᵗ θ_s ds is Brownian motion under Q
- **Novikov condition**: E[exp(½∫₀ᵗ θ_s² ds)] < ∞ ⟹ Z is true martingale
- **Application in finance**: risk-neutral pricing; remove drift to get martingale under Q
- **Cameron-Martin theorem**: special case for deterministic shift

### Feynman-Kac Formula
- Connects PDEs and stochastic processes:
  - If ∂u/∂t + μ(x)∂u/∂x + ½σ²(x)∂²u/∂x² - r(x)u = 0 with u(T,x) = g(x)
  - Then u(t,x) = E[exp(-∫_t^T r(X_s)ds) g(X_T) | X_t = x]
  - Where dX_s = μ(X_s)ds + σ(X_s)dB_s
- **Application**: price derivatives by solving PDE or computing expectation (Black-Scholes both ways)

---

## 6. Optimization

### Convex Optimization
- **Convex set**: line segment between any two points stays in set; λx + (1-λ)y ∈ C
- **Convex function**: f(λx + (1-λ)y) ≤ λf(x) + (1-λ)f(y); epigraph is convex set
  - **Strictly convex**: strict inequality for x ≠ y; **strongly convex**: f - (m/2)||x||² convex
  - First-order: f(y) ≥ f(x) + ∇f(x)^T(y-x); second-order: ∇²f ≥ 0 (PSD)
- **Key property**: local minimum = global minimum for convex functions
- **Operations preserving convexity**: nonneg weighted sum, composition with affine, pointwise supremum, perspective

### Lagrangian Duality
- **Primal**: min f(x) s.t. g_i(x) ≤ 0, h_j(x) = 0
- **Lagrangian**: L(x,λ,ν) = f(x) + Σλ_ig_i(x) + Σν_jh_j(x)
- **Dual function**: g(λ,ν) = inf_x L(x,λ,ν); always concave
- **Weak duality**: d* ≤ p* (always); **strong duality**: d* = p* (Slater's condition: ∃ strictly feasible point)
- **KKT conditions** (necessary for optimality when strong duality holds):
  1. Stationarity: ∇_x L = 0
  2. Primal feasibility: g_i(x) ≤ 0, h_j(x) = 0
  3. Dual feasibility: λ_i ≥ 0
  4. Complementary slackness: λ_i g_i(x) = 0
- For convex problems with strong duality: KKT is necessary AND sufficient

### Gradient Methods
- **Gradient descent**: x_{k+1} = x_k - α_k ∇f(x_k)
  - **Convergence rates**:
    - Convex, Lipschitz gradient: O(1/k) (function value gap)
    - Strongly convex: O((1-m/L)^k) linear convergence (condition number κ = L/m)
  - **Step size rules**: fixed (α < 2/L), backtracking line search (Armijo), exact line search
- **Accelerated gradient** (Nesterov): O(1/k²) for convex; optimal first-order method
- **Stochastic gradient descent (SGD)**: x_{k+1} = x_k - α_k g_k where E[g_k] = ∇f(x_k)
  - Convergence: O(1/√k) for convex with diminishing step sizes (Robbins-Monro)
  - Variance reduction: SVRG, SAGA achieve linear convergence
- **Proximal gradient**: handles f(x) + g(x) where g is nonsmooth (e.g., L1 norm)
  - Proximal operator: prox_g(x) = argmin_u {g(u) + ||u-x||²/2}
  - ISTA/FISTA for LASSO-type problems
- **Coordinate descent**: update one coordinate at a time; efficient for separable penalties
- **ADMM** (Alternating Direction Method of Multipliers): distributed/decomposable optimization

### Newton's Method
- x_{k+1} = x_k - [∇²f(x_k)]⁻¹ ∇f(x_k)
- **Quadratic convergence** near optimum (vs linear for gradient descent)
- Cost per iteration: O(n³) for Hessian solve; practical for moderate n
- **Quasi-Newton** (BFGS, L-BFGS): approximate Hessian inverse, superlinear convergence
- **Gauss-Newton**: for nonlinear least squares; approximates Hessian with J^TJ
- **Levenberg-Marquardt**: Gauss-Newton with regularization (trust region)

### Interior Point Methods
- Solve inequality-constrained problems via barrier function
- **Log barrier**: φ(x) = -Σ log(-g_i(x)); central path: min f(x) + (1/t)φ(x)
- Increase t → ∞ to approach true optimum
- **Complexity**: O(√m · log(1/ε)) Newton steps (polynomial in problem size)
- Practical: very efficient for LP, QP, SDP, SOCP; competitive with simplex for LP

### Linear Programming
- min c^Tx s.t. Ax ≤ b, x ≥ 0
- **Simplex method**: traverse vertices of feasible polyhedron; exponential worst case but fast in practice
  - Bland's rule prevents cycling; revised simplex for efficiency
- **LP duality**: max b^Ty s.t. A^Ty ≤ c, y ≥ 0; strong duality always holds (if feasible)
- **Sensitivity analysis**: shadow prices (dual variables) measure constraint value
- **Integer programming**: LP + integrality constraints; NP-hard in general
  - Branch and bound, cutting planes, branch and cut
  - LP relaxation gives lower bound

### Dynamic Programming
- **Bellman's principle of optimality**: optimal policy has optimal subpolicies
- **Value iteration**: V_{k+1}(s) = max_a {r(s,a) + γ Σ P(s'|s,a) V_k(s')}
- **Policy iteration**: evaluate policy, then improve
- Finite horizon: backward induction; infinite horizon: contraction mapping → convergence
- **Curse of dimensionality**: state space grows exponentially with dimension
- **Approximate DP**: function approximation for value function (basis for reinforcement learning)

### Combinatorial Optimization
- **NP-hard problems**: TSP, knapsack, graph coloring, set cover
- **Approximation algorithms**: guaranteed ratio to optimal (e.g., 2-approx for metric TSP)
- **Greedy algorithms**: matroid theory gives conditions for optimality
- **Relaxation methods**: LP relaxation, semidefinite relaxation (Goemans-Williamson for MAX-CUT)

---

## 7. Numerical Methods

### Floating Point Arithmetic
- **IEEE 754**: sign + exponent + mantissa; double precision: 64 bits, ~16 decimal digits
- **Machine epsilon**: ε_mach ≈ 2.2 × 10⁻¹⁶ (double); smallest ε with fl(1+ε) ≠ 1
- **Catastrophic cancellation**: subtraction of nearly equal numbers loses precision
- **Numerical stability**: algorithm is stable if small perturbations in input give small perturbations in output
  - Backward stable: computed result is exact answer to slightly perturbed problem
- **Conditioning**: property of problem; **stability**: property of algorithm

### Interpolation
- **Lagrange interpolation**: unique polynomial of degree ≤ n through n+1 points
  - L_i(x) = Π_{j≠i} (x-x_j)/(x_i-x_j); error: f(x) - p(x) = f^{(n+1)}(ξ)/(n+1)! · Π(x-x_i)
- **Newton's form**: p(x) = Σ c_i Π_{j<i}(x-x_j); divided differences; O(n) update for new point
- **Runge phenomenon**: high-degree polynomial interpolation oscillates at edges (equispaced)
  - Fix: Chebyshev nodes x_k = cos((2k-1)π/2n); minimize Π|x-x_i|
- **Spline interpolation**:
  - Cubic spline: piecewise cubic, C² continuous; natural (S''=0 at endpoints) or clamped
  - Minimizes ∫(f'')² among all C² interpolants (smoothest)
  - B-splines: basis for spline space; NURBS for CAD/graphics
- **Hermite interpolation**: matches function values AND derivatives

### Numerical Integration (Quadrature)
- **Trapezoidal rule**: ∫f ≈ h/2 · Σ(f(x_i) + f(x_{i+1})); error O(h²)
  - Remarkably good for periodic functions on full period (exponential convergence)
- **Simpson's rule**: uses quadratic interpolation; error O(h⁴)
- **Composite rules**: subdivide interval, apply basic rule on each subinterval
- **Gaussian quadrature**: choose nodes AND weights optimally
  - n-point Gauss-Legendre: exact for polynomials up to degree 2n-1
  - Nodes are zeros of Legendre polynomials
  - Gauss-Hermite, Gauss-Laguerre for weighted integrals on unbounded domains
- **Romberg integration**: Richardson extrapolation on trapezoidal rule
- **Adaptive quadrature**: refine where integrand varies most
- **Monte Carlo integration**: ∫f ≈ (1/N)Σf(X_i); error O(1/√N) regardless of dimension
  - Variance reduction: importance sampling, control variates, stratification, antithetic variates

### ODE Solvers
- **Initial value problem**: y'(t) = f(t,y), y(0) = y₀
- **Euler's method**: y_{n+1} = y_n + hf(t_n,y_n); error O(h) (first order)
  - Implicit Euler: y_{n+1} = y_n + hf(t_{n+1},y_{n+1}); A-stable, good for stiff problems
- **Runge-Kutta methods**:
  - Classical RK4: 4 stages, error O(h⁴); workhorse of ODE solving
  - Butcher tableau: systematic description of RK methods
  - Embedded pairs (e.g., Dormand-Prince RK45): built-in error estimate for adaptive stepping
- **Multistep methods** (Adams):
  - Adams-Bashforth (explicit): uses past function values
  - Adams-Moulton (implicit): better stability
  - BDF (backward differentiation formulas): for stiff systems
- **Stiffness**: eigenvalues of Jacobian have widely varying magnitudes
  - Explicit methods need tiny steps; implicit methods handle stiffness
  - A-stability: stability region contains entire left half-plane
- **Symplectic integrators**: preserve Hamiltonian structure (Verlet/leapfrog); essential for long-time dynamics

### PDE Numerical Methods
- **Finite difference method (FDM)**:
  - Approximate derivatives by difference quotients on grid
  - Forward/backward/central differences; higher-order stencils
  - Heat equation: explicit (CFL condition Δt ≤ Δx²/2) or implicit (Crank-Nicolson: O(Δt² + Δx²))
  - Wave equation: CFL condition c·Δt/Δx ≤ 1
  - Stability analysis: von Neumann (Fourier) analysis
- **Finite element method (FEM)**:
  - Weak formulation: multiply PDE by test function, integrate by parts
  - Discretize with basis functions (piecewise linear, quadratic, etc.)
  - Galerkin method: solution and test space are the same
  - Error estimates: Céa's lemma, a priori estimates
  - Mesh adaptivity: a posteriori error estimators
  - Handles complex geometry naturally
- **Spectral methods**:
  - Expand solution in global basis (Fourier, Chebyshev, Legendre)
  - Exponential convergence for smooth solutions (vs polynomial for FDM/FEM)
  - Pseudospectral: collocation at special nodes
  - Best for smooth problems on simple domains

### Iterative Linear Solvers
- For large sparse Ax = b (direct solvers too expensive: O(n³))
- **Stationary methods**:
  - **Jacobi**: x^{k+1}_i = (b_i - Σ_{j≠i} a_{ij}x^k_j)/a_{ii}; converges if diagonally dominant
  - **Gauss-Seidel**: use updated values immediately; faster convergence
  - **SOR** (successive over-relaxation): accelerate G-S with parameter ω
- **Krylov subspace methods**:
  - **Conjugate gradient (CG)**: for SPD matrices; converges in ≤ n steps (exact arithmetic)
    - Rate: ||e_k||_A ≤ 2((√κ-1)/(√κ+1))^k ||e_0||_A; **preconditioning** reduces κ
  - **GMRES**: for general nonsymmetric; minimizes residual over Krylov subspace
    - Restart after m steps (GMRES(m)) to control memory
  - **BiCGSTAB**: alternative for nonsymmetric; less memory than GMRES
  - **Lanczos**: for symmetric eigenvalue problems
- **Preconditioning**: replace Ax = b with M⁻¹Ax = M⁻¹b where M ≈ A
  - Common preconditioners: incomplete LU/Cholesky, algebraic multigrid, domain decomposition
- **Multigrid**: O(n) complexity for elliptic PDEs; smooth on coarse grid, correct on fine grid

---

## 8. Statistical Inference

### Point Estimation
- **Maximum Likelihood (MLE)**: θ̂ = argmax L(θ|x) = argmax Π f(x_i|θ)
  - Asymptotic properties: consistent, asymptotically normal, efficient (achieves CRLB)
  - Invariance: MLE of g(θ) is g(θ̂)
  - Computed via score equation: ∂ℓ/∂θ = 0 (ℓ = log L); or EM algorithm for latent variables
- **Method of Moments (MOM)**: equate sample moments to population moments
  - Simpler but generally less efficient than MLE
  - **Generalized Method of Moments (GMM)**: E[g(X,θ)] = 0; minimize ||ḡ_n(θ)||²_W
- **Bayesian estimation**: posterior mean, median, or mode (MAP)
  - MAP with flat prior ≈ MLE

### Properties of Estimators
- **Bias**: E[θ̂] - θ; **unbiased**: bias = 0
- **Consistency**: θ̂_n →_p θ; sufficient: bias → 0 and Var → 0
- **Efficiency**: Var(θ̂)/CRLB; efficient if ratio = 1
- **MSE** = Var + Bias²; biased estimator can have lower MSE (bias-variance tradeoff)
- **Sufficiency**: T(X) is sufficient for θ if distribution of X|T doesn't depend on θ
  - **Fisher-Neyman factorization**: f(x|θ) = g(T(x),θ)h(x)
  - **Minimal sufficient**: coarsest sufficient statistic
  - **Complete**: E_θ[g(T)] = 0 for all θ ⟹ g(T) = 0 a.s. (unique UMVUE)
  - **Rao-Blackwell**: condition unbiased estimator on sufficient statistic to reduce variance
  - **Lehmann-Scheffé**: unbiased + function of complete sufficient ⟹ UMVUE

### Fisher Information & Cramér-Rao
- **Score function**: s(θ) = ∂ℓ/∂θ; E[s(θ)] = 0, Var(s(θ)) = I(θ)
- **Fisher information**: I(θ) = E[(∂ℓ/∂θ)²] = -E[∂²ℓ/∂θ²]
- **Cramér-Rao lower bound**: Var(θ̂) ≥ 1/(nI(θ)) for unbiased θ̂
  - Multiparameter: Var(θ̂) ≥ I(θ)⁻¹ (matrix inequality)
- **Asymptotic normality of MLE**: √n(θ̂ - θ) →_d N(0, I(θ)⁻¹)

### Confidence Intervals
- **Exact**: pivotal quantity Q(X,θ) with known distribution (e.g., t-distribution for normal mean)
- **Asymptotic**: θ̂ ± z_{α/2} · SE(θ̂); based on MLE asymptotic normality
- **Bootstrap**: resample B times, use empirical quantiles of θ̂*
  - Percentile, BCa (bias-corrected accelerated), studentized bootstrap
- **Profile likelihood**: for nuisance parameters; invert likelihood ratio test
- **Bayesian credible intervals**: posterior quantiles; highest posterior density (HPD) shortest interval

### Hypothesis Testing
- **Neyman-Pearson framework**: H₀ vs H₁, type I error α, type II error β, power = 1-β
- **Neyman-Pearson lemma**: for simple hypotheses, likelihood ratio test is most powerful at level α
  - Reject H₀ when L(θ₁)/L(θ₀) > c
- **Likelihood ratio test**: Λ = L(θ̂₀)/L(θ̂); -2logΛ →_d χ²_k under H₀ (Wilks' theorem)
- **Score test** (Rao): based on score at θ₀; doesn't need MLE under H₁
- **Wald test**: (θ̂ - θ₀)/SE(θ̂) ~ N(0,1); simple but can be unreliable for small samples
- **p-value**: P(test stat ≥ observed | H₀); reject if p < α
  - NOT P(H₀|data); common misinterpretation
- **Multiple testing corrections**:
  - **Bonferroni**: α/m for m tests; controls FWER; conservative
  - **Holm-Bonferroni**: step-down, uniformly more powerful than Bonferroni
  - **Benjamini-Hochberg (BH)**: controls FDR at level q; sort p-values, find largest k with p_(k) ≤ kq/m
  - **FDR** (False Discovery Rate) = E[V/R] (expected proportion of false rejections among rejections)
- **Permutation tests**: exact finite-sample test under exchangeability
- **Nonparametric tests**: Wilcoxon signed-rank, Mann-Whitney U, Kruskal-Wallis, Kolmogorov-Smirnov

---

## 9. Bayesian Statistics

### Bayesian Framework
- **Bayes' theorem**: π(θ|x) ∝ L(x|θ)π(θ)
  - Posterior ∝ Likelihood × Prior
- **Marginal likelihood** (evidence): m(x) = ∫L(x|θ)π(θ)dθ; normalizing constant
- **Sequential updating**: today's posterior is tomorrow's prior
- **Predictive distribution**: p(x_new|x) = ∫f(x_new|θ)π(θ|x)dθ

### Prior Specification
- **Conjugate priors**: posterior in same family as prior
  - Normal-Normal, Beta-Binomial, Gamma-Poisson, Normal-Inverse-Gamma, Dirichlet-Multinomial
  - Computationally convenient but may not reflect true beliefs
- **Non-informative priors**:
  - Flat/uniform: not invariant under reparametrization
  - **Jeffreys prior**: π(θ) ∝ √det(I(θ)); invariant under reparametrization
  - **Reference priors**: maximize expected KL divergence between prior and posterior
- **Weakly informative**: regularize without dominating data (Gelman's recommendation)
- **Hierarchical priors**: parameters of prior have hyperpriors
  - θ_i ~ N(μ, τ²), μ ~ N(m, s²), τ ~ HalfCauchy(0, σ)
  - Enables **partial pooling**: shrinkage between no-pooling and complete-pooling
- **Spike-and-slab**: variable selection prior; mixture of point mass at 0 and diffuse prior

### Bayes Factor
- BF₁₀ = m₁(x)/m₀(x) = P(x|M₁)/P(x|M₀); ratio of marginal likelihoods
- Interpretation: BF > 10 strong evidence, > 100 decisive (Jeffreys' scale)
- **Savage-Dickey**: for nested models, BF = π(θ₀|M₁)/π(θ₀|x, M₁) at point null
- **Sensitivity**: Bayes factors can be sensitive to prior choice (Jeffreys-Lindley paradox)
- **Information criteria** as approximations: BIC ≈ -2log(BF) for large n

### MCMC Methods
- **Goal**: sample from π(θ|x) when direct sampling impossible
- **Metropolis-Hastings**:
  - Propose θ* ~ q(θ*|θ_t); accept with prob min(1, [π(θ*|x)q(θ_t|θ*)]/[π(θ_t|x)q(θ*|θ_t)])
  - Random walk MH: q(θ*|θ) = θ + ε, ε ~ N(0, σ²); tune σ for ~23% acceptance (optimal for target Normal)
  - Independent MH: q(θ*|θ) = q(θ*); good when q approximates posterior
- **Gibbs sampling**: sample each parameter from full conditional π(θ_i|θ_{-i}, x)
  - Special case of MH with acceptance probability 1
  - Efficient when full conditionals are tractable (conjugate models)
  - Blocked Gibbs: update groups of parameters together
  - Data augmentation: introduce latent variables to simplify conditionals
- **Hamiltonian Monte Carlo (HMC)**:
  - Augment with momentum p; simulate Hamiltonian dynamics H(θ,p) = -log π(θ|x) + p^Tp/2
  - Leapfrog integrator: preserves volume (reversible), nearly preserves H
  - Much less random walk behavior; explores faster in high dimensions
  - Tuning: step size ε, trajectory length L
- **NUTS** (No-U-Turn Sampler): adaptive HMC that automatically tunes L
  - Default in Stan; eliminates need to tune trajectory length
  - Doubling procedure: build tree until U-turn detected
- **Diagnostics**:
  - R̂ (Gelman-Rubin): compare within-chain and between-chain variance; R̂ < 1.01
  - Effective sample size (ESS): accounts for autocorrelation; ESS > 400 per parameter
  - Trace plots, rank plots, divergent transitions (HMC)
  - Geweke, Heidelberger-Welch convergence tests

### Variational Inference
- Approximate posterior π(θ|x) with q*(θ) from tractable family Q
- **ELBO**: maximize Evidence Lower BOund = E_q[log p(x,θ)] - E_q[log q(θ)] = log p(x) - KL(q||π)
- **Mean-field VI**: q(θ) = Π q_i(θ_i); each factor updated via coordinate ascent (CAVI)
- **Stochastic VI**: scale to large datasets with SGD on ELBO
- **Automatic Differentiation VI (ADVI)**: transform to unconstrained space, use Gaussian approximation
- **Normalizing flows**: flexible q using invertible transformations
- **Tradeoff**: much faster than MCMC but may underestimate posterior variance

### Empirical Bayes
- Estimate hyperparameters from data: η̂ = argmax m(x|η)
- Then use π(θ|x, η̂) as approximate posterior
- James-Stein estimator: shrinkage toward grand mean; dominates MLE in dim ≥ 3
- Common in genomics (limma, DESeq2), small area estimation

---

## 10. Regression & Generalized Linear Models

### Linear Regression
- **Model**: Y = Xβ + ε, ε ~ N(0, σ²I)
- **OLS**: β̂ = (X^TX)⁻¹X^TY; BLUE (Gauss-Markov theorem, no normality needed)
  - Var(β̂) = σ²(X^TX)⁻¹
- **WLS**: for heteroscedasticity; β̂ = (X^TWX)⁻¹X^TWY where W = diag(1/σ_i²)
- **GLS**: for correlated errors ε ~ N(0, σ²Ω); β̂ = (X^TΩ⁻¹X)⁻¹X^TΩ⁻¹Y
  - Feasible GLS: estimate Ω from residuals
- **Diagnostics**: residual plots, Q-Q plot, leverage h_ii, Cook's distance, VIF for multicollinearity
- **R²**: proportion of variance explained; adjusted R² penalizes for p

### Generalized Linear Models
- **Components**: random component (exponential family), systematic component (η = Xβ), link function g(μ) = η
- **Exponential family**: f(y|θ) = h(y)exp(θ^Tη(y) - A(θ)); E[Y] = A'(θ), Var(Y) = A''(θ)
- **Common GLMs**:
  - **Logistic**: Y ~ Bernoulli, link = logit; log-odds = Xβ
    - Interpretation: exp(β_j) = odds ratio
    - Separation: MLE doesn't exist when classes perfectly separable (Firth correction)
  - **Poisson**: Y ~ Poisson, link = log; log(μ) = Xβ
    - Overdispersion: Var > mean → quasi-Poisson or negative binomial
  - **Negative binomial**: handles overdispersion; extra dispersion parameter
  - Gamma, inverse Gaussian for continuous positive responses
- **Estimation**: IRLS (iteratively reweighted least squares); Fisher scoring ≈ Newton-Raphson
- **Inference**: Wald, likelihood ratio, score tests; deviance as goodness-of-fit
- **Quasi-likelihood**: specify mean-variance relationship without full distribution

### Regularization
- **Ridge** (L2): min ||Y - Xβ||² + λ||β||²; β̂ = (X^TX + λI)⁻¹X^TY
  - Shrinks coefficients toward 0; handles multicollinearity; does NOT set coefficients exactly to 0
- **LASSO** (L1): min ||Y - Xβ||² + λ||β||₁
  - Produces sparse solutions (variable selection); no closed form; use coordinate descent
  - Geometric: L1 ball has corners on axes → solutions tend to lie at corners
- **Elastic net**: λ₁||β||₁ + λ₂||β||²; combines selection and grouping
  - Handles correlated predictors better than LASSO alone
- **Selection of λ**: cross-validation (typically 5 or 10-fold); 1-SE rule for parsimony
- **Bayesian interpretation**: Ridge = Normal prior; LASSO = Laplace prior; Elastic net = mixture
- **Group LASSO**: penalize groups of variables together; ||β_g||₂ for each group
- **Adaptive LASSO**: weighted penalties; oracle property (consistent selection)

### Generalized Additive Models (GAM)
- g(E[Y]) = β₀ + Σ f_j(x_j); f_j are smooth functions (splines, kernels)
- Estimated via penalized likelihood + backfitting
- Flexibility between linear models and fully nonparametric
- mgcv (R): default smoother is thin plate regression spline with GCV/REML smoothing selection

### Quantile Regression
- Model conditional quantiles: Q_τ(Y|X) = X^Tβ(τ)
- Minimize Σ ρ_τ(y_i - x_i^Tβ) where ρ_τ(u) = u(τ - I(u<0)); linear programming solution
- Robust to outliers; complete picture of conditional distribution

### Mixed Effects Models
- Y = Xβ + Zb + ε; b ~ N(0, D), ε ~ N(0, R) (b = random effects)
- **Fixed effects**: population-level; **random effects**: group-level variation
- **Estimation**: REML (restricted MLE) for variance components; ML for fixed effects comparison
- **Applications**: longitudinal data, hierarchical/clustered data, repeated measures
- GLMM: extend to non-Gaussian responses; estimation via Laplace approximation or adaptive GH quadrature

### Survival Analysis
- **Survival function**: S(t) = P(T > t) = 1 - F(t)
- **Hazard function**: h(t) = f(t)/S(t) = -d/dt log S(t); instantaneous rate of failure
- **Kaplan-Meier**: nonparametric Ŝ(t) = Π_{t_i≤t} (1 - d_i/n_i); handles censoring
  - Log-rank test: compare survival curves between groups
- **Cox proportional hazards**: h(t|x) = h₀(t)exp(β^Tx)
  - Semi-parametric: baseline hazard h₀(t) unspecified
  - Partial likelihood: only uses ordering of event times
  - PH assumption: log(-log S(t)) plots should be parallel; Schoenfeld residuals test
  - Time-varying coefficients, stratification for non-PH covariates
- **Parametric models**: exponential, Weibull, log-normal, log-logistic
- **Accelerated failure time (AFT)**: log T = Xβ + ε; direct modeling of survival time
- **Competing risks**: cause-specific hazards, subdistribution hazard (Fine-Gray)

---

## 11. Time Series Analysis

### Stationarity
- **Strict stationarity**: joint distribution invariant under time shift
- **Weak (covariance) stationarity**: constant mean, covariance depends only on lag
  - E[X_t] = μ, Cov(X_t, X_{t+h}) = γ(h)
- **Ergodicity**: time averages converge to ensemble averages

### ACF/PACF
- **Autocorrelation function**: ρ(h) = γ(h)/γ(0)
- **Partial ACF**: correlation of X_t and X_{t+h} after removing linear dependence on intermediate values
- **Identification**:
  - AR(p): ACF tails off, PACF cuts off at lag p
  - MA(q): ACF cuts off at lag q, PACF tails off
  - ARMA: both tail off
- **Ljung-Box test**: Q = n(n+2) Σ_{k=1}^m ρ̂(k)²/(n-k) ~ χ²_m; test for white noise

### ARIMA Models
- **AR(p)**: X_t = Σ φ_i X_{t-i} + ε_t; stationary iff roots of characteristic polynomial outside unit circle
- **MA(q)**: X_t = ε_t + Σ θ_i ε_{t-i}; always stationary; invertible iff roots outside unit circle
- **ARMA(p,q)**: combines AR and MA; Wold decomposition theorem justifies
- **ARIMA(p,d,q)**: d differences to achieve stationarity; (1-B)^d X_t ~ ARMA(p,q)
  - B = backshift operator: BX_t = X_{t-1}
- **Seasonal ARIMA**: SARIMA(p,d,q)(P,D,Q)_s; seasonal differencing and seasonal AR/MA terms
- **Estimation**: conditional MLE or exact MLE; AIC/BIC for model selection
- **Forecasting**: minimum MSE predictor = conditional expectation; prediction intervals widen with horizon

### State Space Models
- **Observation**: Y_t = Z_t α_t + ε_t
- **State**: α_{t+1} = T_t α_t + R_t η_t
- **Kalman filter**: recursive optimal state estimation
  - Prediction: α_{t|t-1}, P_{t|t-1} (state and covariance one-step ahead)
  - Update: α_{t|t} = α_{t|t-1} + K_t v_t where K_t = Kalman gain, v_t = innovation
- **Kalman smoother**: uses full sample; α_{t|T} for t < T
- Subsumes ARIMA, structural time series, dynamic linear models
- **Nonlinear/non-Gaussian**: extended Kalman filter, unscented KF, particle filter (sequential Monte Carlo)

### Spectral Analysis
- **Spectral density**: f(ω) = (1/2π) Σ γ(h) e^{-iωh}; Fourier transform of autocovariance
- **Periodogram**: I(ω) = |Σ X_t e^{-iωt}|²/n; inconsistent estimator of f(ω)
- **Smoothed periodogram**: Welch, Bartlett, multitaper methods for consistent estimation
- **Spectral representation**: X_t = ∫ e^{iωt} dZ(ω); every stationary process has one

### Cointegration
- Non-stationary series that share a common stochastic trend
- **Engle-Granger**: test residuals from cointegrating regression for stationarity (ADF test)
  - Two-step: (1) OLS regression, (2) unit root test on residuals
- **Johansen**: system-based; test for rank of Π in ΔY_t = ΠY_{t-1} + ... (trace and max-eigenvalue tests)
  - Determines number of cointegrating vectors
- **VECM** (Vector Error Correction Model): ΔY_t = αβ'Y_{t-1} + Σ Γ_i ΔY_{t-i} + ε_t
  - α = adjustment speeds, β = cointegrating vectors

### VAR Models
- **VAR(p)**: Y_t = Σ A_i Y_{t-i} + ε_t; multivariate extension of AR
- **Granger causality**: X Granger-causes Y if past X helps predict Y beyond past Y alone
  - F-test on excluded lags; not true causality
- **Impulse response functions**: effect of one-unit shock over time
  - Structural VAR: identification via restrictions (Cholesky, sign restrictions, external instruments)
- **Forecast error variance decomposition**: proportion of variance due to each shock

### Structural Breaks & Wavelets
- **Structural breaks**: parameter changes at unknown dates
  - Chow test (known break), Bai-Perron (unknown, multiple breaks), CUSUM
- **Wavelets**: time-frequency decomposition
  - Discrete wavelet transform (DWT): multiresolution analysis
  - Daubechies, Haar wavelets; applications in denoising, nonstationary time series

---

## 12. Multivariate Statistics

### PCA (Principal Component Analysis)
- Find directions of maximum variance: eigendecomposition of covariance matrix Σ = VΛV^T
- PC_k = v_k^TX; Var(PC_k) = λ_k; components are uncorrelated
- Equivalent to SVD of centered data matrix: X = UΣV^T; PCs are columns of XV
- **Proportion of variance explained**: λ_k/Σλ_i; scree plot for choosing k
- **Correlation vs covariance PCA**: use correlation when variables on different scales
- **Kernel PCA**: nonlinear extension via kernel trick; implicit mapping to high-dimensional space
- **Probabilistic PCA**: X = Wz + μ + ε; z ~ N(0,I); enables missing data, model comparison

### Factor Analysis
- X = Λf + ε; Λ = factor loadings, f = latent factors, ε = unique factors
- Cov(X) = ΛΛ^T + Ψ (Ψ diagonal); unlike PCA, accounts for unique variance
- **Rotation**: varimax (orthogonal), promax (oblique) for interpretability
- **Estimation**: MLE, principal axis factoring
- **Factor scores**: regression method, Bartlett method

### Canonical Correlation Analysis
- Find linear combinations of X and Y that are maximally correlated
- Solve generalized eigenvalue problem: Σ_{XX}⁻¹Σ_{XY}Σ_{YY}⁻¹Σ_{YX}a = ρ²a
- Applications: relating two sets of variables (e.g., test scores and demographics)

### Discriminant Analysis & MANOVA
- **LDA** (Fisher): maximize between-class / within-class variance ratio
  - Assumes equal covariance; decision boundary is linear
- **QDA**: allows unequal covariances; quadratic decision boundary
- **MANOVA**: test if group mean vectors differ; Wilks' Λ, Pillai's trace, Hotelling-Lawley trace

### Cluster Analysis
- **K-means**: minimize Σ Σ_{x∈C_k} ||x - μ_k||²; Lloyd's algorithm; local optima → multiple restarts
  - K-means++: smart initialization; O(log k) competitive ratio
  - Choosing k: elbow method, silhouette score, gap statistic
- **Hierarchical**: agglomerative (bottom-up) with linkage: single, complete, average, Ward's
  - Dendrogram for visualization; cut at desired level
- **DBSCAN**: density-based; finds arbitrary-shaped clusters; handles noise
  - Parameters: ε (neighborhood radius), minPts
  - Robust to outliers; no need to specify k
- **Gaussian Mixture Models (GMM)**: p(x) = Σ π_k N(x|μ_k, Σ_k); EM algorithm
  - Soft clustering: posterior P(z=k|x)
  - BIC/AIC for number of components
  - More flexible than k-means (non-spherical clusters)

### Dimensionality Reduction (Nonlinear)
- **t-SNE**: minimize KL divergence between high-dim and low-dim pairwise similarity distributions
  - Heavy-tailed t-distribution in low-dim (prevents crowding problem)
  - Perplexity parameter ≈ effective number of neighbors
  - Good for visualization; not for general dimensionality reduction (non-parametric, stochastic)
  - Distances in t-SNE plot not globally meaningful; cluster sizes not meaningful
- **UMAP**: similar goals, faster, better preserves global structure
  - Based on fuzzy simplicial set theory; mathematical foundation via category theory
  - Parameters: n_neighbors (local vs global), min_dist (tightness of clusters)
  - Can be used for general dimensionality reduction (has transform method)

---

## 13. Causal Inference

### Rubin Causal Model (Potential Outcomes)
- **Potential outcomes**: Y_i(1), Y_i(0) for treatment and control
- **Individual treatment effect**: τ_i = Y_i(1) - Y_i(0) (never observed — fundamental problem)
- **ATE** = E[Y(1) - Y(0)]; **ATT** = E[Y(1) - Y(0) | D=1]
- **SUTVA**: stable unit treatment value assumption (no interference, single version of treatment)
- **Ignorability** (unconfoundedness): Y(0), Y(1) ⊥⊥ D | X; treatment assignment independent of potential outcomes given covariates
  - Untestable assumption; must argue from domain knowledge

### Propensity Score Methods
- **Propensity score**: e(x) = P(D=1|X=x)
- **Rosenbaum-Rubin**: if ignorability holds given X, it holds given e(X) (dimension reduction)
- **Methods**:
  - **Matching**: pair treated/control units with similar e(X); nearest neighbor, caliper, kernel
  - **Weighting (IPW)**: weight by 1/e(X) for treated, 1/(1-e(X)) for control
    - Doubly robust: combine IPW with outcome model; consistent if either model correct (AIPW)
  - **Stratification**: block on propensity score quintiles
  - **Regression adjustment**: include e(X) as covariate
- **Balance diagnostics**: standardized mean differences < 0.1; overlap/positivity: 0 < e(x) < 1

### Instrumental Variables
- **Instrument Z**: (1) relevant: Cov(Z,D) ≠ 0, (2) exogenous: Cov(Z,ε) = 0, (3) exclusion: Z affects Y only through D
- **2SLS**: (1) regress D on Z and X, (2) regress Y on D̂ and X
- **LATE** (local average treatment effect): IV estimates effect for compliers (Imbens-Angrist)
- **Weak instruments**: first-stage F < 10 problematic; bias toward OLS; Anderson-Rubin test robust
- **Examples**: draft lottery (military service), distance to college (education), Mendelian randomization (genetics)

### Difference-in-Differences
- **Setup**: treatment and control groups, pre and post periods
- **Estimator**: (Ȳ_T,post - Ȳ_T,pre) - (Ȳ_C,post - Ȳ_C,pre)
- **Parallel trends assumption**: absent treatment, groups would have followed same trend
  - Pre-treatment trends should be parallel (testable for multiple pre-periods)
- **Two-way fixed effects**: Y_it = α_i + γ_t + δD_it + ε_it; δ is DiD estimate
- **Staggered adoption**: recent work shows TWFE can be biased; Callaway-Sant'Anna, Sun-Abraham, de Chaisemartin-D'Haultfoeuille corrections
- **Event study**: leads and lags around treatment; test pre-trends and dynamic effects

### Regression Discontinuity
- **Sharp RD**: treatment assigned deterministically by cutoff: D = I(X ≥ c)
  - Estimate: lim_{x↓c} E[Y|X=x] - lim_{x↑c} E[Y|X=x] = τ_RD
  - Local polynomial regression near cutoff; bandwidth selection (Imbens-Kalyanaraman)
- **Fuzzy RD**: treatment probability jumps at cutoff but not from 0 to 1
  - IV with cutoff indicator as instrument; estimates LATE at cutoff
- **Validity**: no manipulation of running variable (McCrary density test); covariate smoothness at cutoff
- **Bandwidth sensitivity**: results should be robust to bandwidth choice

### Synthetic Control
- Construct synthetic counterfactual from weighted combination of donor units
- **Weights**: chosen to match pre-treatment outcomes (and covariates)
- Inference: placebo tests (apply method to each donor unit); permutation-based p-values
- **Extensions**: augmented SCM (ridge regularization), matrix completion methods

### DAGs & Structural Causal Models (Pearl)
- **DAG** (Directed Acyclic Graph): nodes = variables, edges = direct causal effects
- **d-separation**: X ⊥⊥ Y | Z in DAG → X ⊥⊥ Y | Z in any compatible distribution
  - Paths blocked by: (1) chain A→B→C with B conditioned, (2) fork A←B→C with B conditioned, (3) collider A→B←C with B NOT conditioned
  - **Collider bias**: conditioning on a collider (or its descendant) opens a path
- **do-calculus**: P(Y|do(X=x)) ≠ P(Y|X=x) in general
  - **Adjustment formula**: P(Y|do(X)) = Σ_z P(Y|X,Z)P(Z) when Z satisfies backdoor criterion
  - **Backdoor criterion**: Z blocks all backdoor paths from X to Y, Z contains no descendants of X
  - **Front-door criterion**: alternative identification when backdoor blocked
- **Three rules of do-calculus**: complete for identification in Markov models (Huang-Valtorta, Shpitser-Pearl)
- **Mediation**: direct and indirect effects via mediating variable
  - Natural direct effect: E[Y(1,M(0)) - Y(0,M(0))]
  - Natural indirect effect: E[Y(0,M(1)) - Y(0,M(0))]
  - Sequential ignorability assumption needed

---

## 14. Key Textbooks & References

### Analysis & Measure Theory
- **Rudin, Principles of Mathematical Analysis** ("Baby Rudin"): rigorous intro to analysis; Ch 1-8 essential
- **Rudin, Real and Complex Analysis** ("Big Rudin"): measure theory, L^p spaces, Hilbert spaces, Banach algebras
- **Folland, Real Analysis**: modern measure theory and integration; clearer than Rudin for measure theory
- **Royden/Fitzpatrick, Real Analysis**: gentler measure theory; good for self-study
- **Stein & Shakarchi, Princeton Lectures in Analysis** (4 volumes): beautiful modern treatment

### Probability & Stochastic Processes
- **Durrett, Probability: Theory and Examples**: standard PhD probability; all convergence theorems, martingales, Brownian motion
- **Billingsley, Probability and Measure**: rigorous probability with measure theory; convergence of random variables
- **Williams, Probability with Martingales**: elegant concise treatment; great for martingale theory
- **Øksendal, Stochastic Differential Equations**: accessible intro to Itô calculus, SDEs, applications to finance
- **Karatzas & Shreve, Brownian Motion and Stochastic Calculus**: comprehensive, more advanced than Øksendal
- **Shreve, Stochastic Calculus for Finance** (I & II): discrete then continuous; excellent for quant finance

### Optimization
- **Boyd & Vandenberghe, Convex Optimization**: definitive text; freely available online; clear exposition
- **Nocedal & Wright, Numerical Optimization**: algorithms focus; gradient, Newton, quasi-Newton, CG, trust region
- **Bertsekas, Dynamic Programming and Optimal Control**: comprehensive DP treatment
- **Bertsimas & Tsitsiklis, Introduction to Linear Optimization**: LP, simplex, duality, integer programming

### Statistical Inference
- **Casella & Berger, Statistical Inference**: PhD-level inference; MLE, sufficiency, hypothesis testing, decision theory
- **Lehmann & Casella, Theory of Point Estimation**: advanced estimation theory; UMVUE, decision theory
- **van der Vaart, Asymptotic Statistics**: rigorous asymptotics; MLE consistency, delta method, empirical processes

### Bayesian Statistics
- **Gelman et al., Bayesian Data Analysis (BDA3)**: comprehensive applied Bayesian; MCMC, model checking, hierarchical models
- **Robert, The Bayesian Choice**: more theoretical Bayesian treatment; decision theory, asymptotics
- **McElreath, Statistical Rethinking**: excellent pedagogical introduction; causal inference + Bayesian

### Machine Learning & Modern Methods
- **Hastie, Tibshirani, Friedman, Elements of Statistical Learning (ESL)**: comprehensive ML from stats perspective
- **James et al., Introduction to Statistical Learning (ISL)**: accessible version of ESL; R/Python labs
- **Murphy, Probabilistic Machine Learning** (2 volumes): modern, comprehensive, Bayesian perspective
- **Bishop, Pattern Recognition and Machine Learning**: Bayesian ML; variational inference, graphical models

### Causal Inference
- **Imbens & Rubin, Causal Inference for Statistics**: potential outcomes framework; matching, propensity scores
- **Pearl, Causality**: DAGs, do-calculus, structural causal models; foundational
- **Angrist & Pischke, Mostly Harmless Econometrics**: practical causal methods; IV, DiD, RD
- **Hernán & Robins, Causal Inference: What If**: epidemiological perspective; freely available online

### Numerical Methods
- **Trefethen & Bau, Numerical Linear Algebra**: SVD-centric; beautifully written
- **LeVeque, Finite Difference Methods for ODEs and PDEs**: clear introduction
- **Golub & Van Loan, Matrix Computations**: encyclopedic numerical linear algebra reference

---

## Quick Reference: When to Use What

| Problem | Method |
|---------|--------|
| Estimate parameter | MLE (frequentist), posterior mode/mean (Bayesian) |
| Quantify uncertainty | CI (frequentist), credible interval (Bayesian), bootstrap |
| Compare models | LRT, AIC/BIC (frequentist), Bayes factor, WAIC/LOO (Bayesian) |
| Variable selection | LASSO, elastic net, spike-and-slab, stepwise (avoid) |
| High-dimensional | Regularization, PCA, random forests, boosting |
| Correlated data | Mixed effects, GEE, time series models, spatial models |
| Survival data | Cox PH, Kaplan-Meier, parametric AFT |
| Causal effect (RCT) | Difference in means, Fisher exact test |
| Causal effect (observational) | Matching, IPW, IV, DiD, RD, synthetic control |
| Nonlinear relationship | GAM, kernel regression, neural networks, random forests |
| Clustering | K-means (spherical), GMM (elliptical), DBSCAN (arbitrary shape), hierarchical |
| Dimensionality reduction | PCA (linear), t-SNE/UMAP (visualization), autoencoders |
| Time series forecast | ARIMA, state space, VAR, Prophet, neural (LSTM/Transformer) |
| Solve large linear system | CG (SPD), GMRES (general), with preconditioning |
| Solve PDE | FDM (simple geometry), FEM (complex geometry), spectral (smooth + simple domain) |
| Sample from distribution | MCMC (exact asymptotic), VI (fast approximate) |
| Optimize convex | Gradient descent, Newton, interior point (with constraints) |
| Optimize nonconvex | SGD + momentum, Adam, simulated annealing, genetic algorithms |
