---
name: Top 10 University PhD-Level Signal Processing Knowledge
description: Top 10 uni PhD — Fourier, filters, Kalman, sensor fusion, image/audio processing, communications, radar
type: feedback
---

# Top 10 University PhD-Level Signal Processing Knowledge Base

**Curriculum internalized from:** MIT, Stanford, Caltech, Georgia Tech, UIUC, University of Michigan, Princeton, ETH Zurich, Imperial College London, UC San Diego

## 1. Continuous-Time Signals & Systems

### 1.1 Fourier Series
- Any periodic signal x(t) with period T can be decomposed into harmonically related sinusoids
- **Synthesis**: x(t) = sum_{k=-inf}^{inf} c_k * exp(j*2*pi*k*t/T)
- **Analysis**: c_k = (1/T) * integral_0^T x(t) * exp(-j*2*pi*k*t/T) dt
- **Convergence**: Dirichlet conditions — piecewise continuous, finite discontinuities, absolutely integrable over one period
- **Gibbs phenomenon**: ~9% overshoot at discontinuities persists regardless of number of terms; Fejer (Cesaro) summation eliminates it
- **Parseval's theorem (periodic)**: (1/T) * integral_0^T |x(t)|^2 dt = sum_{k=-inf}^{inf} |c_k|^2
- Real signals: c_{-k} = c_k* (conjugate symmetry), so magnitude spectrum is even, phase is odd

### 1.2 Fourier Transform (CTFT)
- **Forward**: X(omega) = integral_{-inf}^{inf} x(t) * exp(-j*omega*t) dt
- **Inverse**: x(t) = (1/2*pi) * integral_{-inf}^{inf} X(omega) * exp(j*omega*t) d(omega)
- Exists when integral |x(t)| dt < inf (sufficient, not necessary — sinc has a FT but isn't L1)
- **Key properties**:
  - Linearity: a*x(t) + b*y(t) <-> a*X(omega) + b*Y(omega)
  - Time shift: x(t-t0) <-> X(omega)*exp(-j*omega*t0)
  - Frequency shift: x(t)*exp(j*omega_0*t) <-> X(omega - omega_0)
  - Time scaling: x(at) <-> (1/|a|)*X(omega/a) — compression in time = expansion in frequency
  - Convolution: x(t)*y(t) <-> X(omega)*Y(omega)
  - Multiplication: x(t)*y(t) <-> (1/2*pi)*X(omega)**Y(omega) (frequency-domain convolution)
  - Differentiation: dx/dt <-> j*omega*X(omega)
  - Duality: X(t) <-> 2*pi*x(-omega)
- **Parseval's theorem**: integral |x(t)|^2 dt = (1/2*pi) * integral |X(omega)|^2 d(omega)
- **Uncertainty principle**: sigma_t * sigma_omega >= 1/2 (Gaussian achieves equality — the Gabor limit)

### 1.3 Laplace Transform
- **Definition**: X(s) = integral_0^{inf} x(t) * exp(-s*t) dt, where s = sigma + j*omega
- **Region of Convergence (ROC)**: critical for uniqueness; same X(s) with different ROC = different x(t)
  - Causal signals: ROC is right-half plane Re(s) > sigma_max
  - Anti-causal: ROC is left-half plane
  - Two-sided: ROC is a vertical strip
  - For BIBO stability: ROC must include j*omega axis
- **Transfer function**: H(s) = Y(s)/X(s) for zero-state LTI systems
  - Poles: values of s where H(s) -> inf (roots of denominator)
  - Zeros: values of s where H(s) = 0 (roots of numerator)
  - Pole-zero plot completely characterizes H(s) up to a gain constant
- **Relationship to Fourier**: X(omega) = X(s)|_{s=j*omega} when ROC includes j*omega axis
- **Key pairs**: exp(-at)*u(t) <-> 1/(s+a), ROC: Re(s) > -a; delta(t) <-> 1; t^n*u(t) <-> n!/s^{n+1}
- **Final value theorem**: lim_{t->inf} x(t) = lim_{s->0} s*X(s) (if limit exists, all poles of sX(s) in LHP)
- **Initial value theorem**: lim_{t->0+} x(t) = lim_{s->inf} s*X(s)

### 1.4 Convolution & Impulse Response
- **LTI system output**: y(t) = integral_{-inf}^{inf} x(tau) * h(t - tau) d(tau) = x(t) * h(t)
- h(t) = system response to delta(t); completely characterizes any LTI system
- **Properties**: commutative, associative, distributive
- **Causality**: h(t) = 0 for t < 0
- **BIBO stability**: integral_{-inf}^{inf} |h(t)| dt < inf (absolutely integrable impulse response)
- Cascade of systems: h_total(t) = h1(t) * h2(t), or H_total(s) = H1(s)*H2(s)
- Parallel: h_total(t) = h1(t) + h2(t)

### 1.5 Bode Plots
- Plot |H(j*omega)| in dB and angle(H(j*omega)) in degrees vs log10(omega)
- **First-order pole** at omega_p: -20 dB/decade slope above omega_p, -45 deg at omega_p, -90 deg asymptote
- **First-order zero** at omega_z: +20 dB/decade above omega_z, +45 deg at omega_z
- **Second-order**: depends on damping ratio zeta
  - Underdamped (zeta < 1): resonance peak at omega_n*sqrt(1-2*zeta^2), peak = -20*log10(2*zeta*sqrt(1-zeta^2)) dB
  - -40 dB/decade roll-off, -180 deg phase shift
- **Gain margin**: how much gain can increase before instability (measured at phase = -180 deg)
- **Phase margin**: how much additional phase lag before instability (measured at |H|=0 dB crossing)
- Rule of thumb: phase margin > 45 deg for well-damped response

---

## 2. Discrete-Time Signals & Systems

### 2.1 Sampling Theorem (Nyquist-Shannon)
- **Statement**: A bandlimited signal with maximum frequency f_max can be perfectly reconstructed from samples taken at f_s > 2*f_max
- **Nyquist rate** = 2*f_max (minimum sampling rate)
- **Nyquist frequency** = f_s/2 (maximum representable frequency)
- **Proof**: sampling = multiplication by impulse train; in frequency domain this creates copies of X(f) at intervals of f_s; if f_s > 2*f_max, copies don't overlap and can be isolated by ideal LPF
- **Reconstruction**: x(t) = sum_{n} x[n] * sinc((t - n*T_s)/T_s), where sinc(x) = sin(pi*x)/(pi*x)
  - This is ideal interpolation with an ideal lowpass filter at f_s/2
  - Practical: use zero-order hold + analog anti-imaging filter, or polyphase interpolation

### 2.2 Aliasing
- When f_s < 2*f_max, spectral copies overlap — high frequencies masquerade as low frequencies
- A tone at frequency f aliases to |f - k*f_s| for integer k that brings it into [-f_s/2, f_s/2]
- **Anti-aliasing filter**: analog LPF before ADC, cutoff at f_s/2 (in practice, slightly below with transition band)
- Cannot be fixed after sampling — this is why anti-aliasing must be analog
- **Practical**: oversampling + digital filtering relaxes analog filter requirements (sigma-delta ADCs exploit this heavily)

### 2.3 Z-Transform
- **Definition**: X(z) = sum_{n=-inf}^{inf} x[n] * z^{-n}, z = r*exp(j*omega)
- ROC: annular region in z-plane where sum converges
  - Causal: ROC is exterior of circle |z| > r_max (outermost pole)
  - Anti-causal: interior |z| < r_min
  - BIBO stable: ROC includes unit circle |z| = 1
  - Causal + stable: all poles strictly inside unit circle
- **Key properties**:
  - Time shift: x[n-k] <-> z^{-k} * X(z) (delay = multiply by z^{-1})
  - Convolution: x[n]*h[n] <-> X(z)*H(z)
  - z-domain differentiation: n*x[n] <-> -z * dX(z)/dz
- **Transfer function**: H(z) = Y(z)/X(z) = (b0 + b1*z^{-1} + ... + bM*z^{-M}) / (1 + a1*z^{-1} + ... + aN*z^{-N})
  - FIR: all a_k = 0, so H(z) is polynomial in z^{-1} — all poles at z=0 (always stable)
  - IIR: has feedback (a_k != 0), poles can be anywhere — stability requires |p_i| < 1
- **Relationship to DTFT**: X(e^{j*omega}) = X(z)|_{z=exp(j*omega)} when ROC includes unit circle

### 2.4 DTFT (Discrete-Time Fourier Transform)
- **Forward**: X(e^{j*omega}) = sum_{n=-inf}^{inf} x[n] * exp(-j*omega*n)
- **Inverse**: x[n] = (1/2*pi) * integral_{-pi}^{pi} X(e^{j*omega}) * exp(j*omega*n) d(omega)
- Periodic in omega with period 2*pi (consequence of discrete time)
- Continuous function of omega (infinite-length sequence -> continuous spectrum)
- Exists for absolutely summable sequences; also for finite-energy sequences in L2 sense

### 2.5 DFT / FFT
- **DFT**: X[k] = sum_{n=0}^{N-1} x[n] * exp(-j*2*pi*k*n/N), k = 0,...,N-1
- **IDFT**: x[n] = (1/N) * sum_{k=0}^{N-1} X[k] * exp(j*2*pi*k*n/N)
- Samples the DTFT at N equally spaced points: X[k] = X(e^{j*omega})|_{omega=2*pi*k/N}
- Frequency resolution: delta_f = f_s / N; increase N (longer window) for finer resolution
- **Circular convolution**: DFT of x[n] circularly convolved with h[n] = X[k]*H[k]; for linear convolution, zero-pad to length >= N_x + N_h - 1
- **Overlap-add / overlap-save**: efficient methods for long convolutions using short FFTs

#### FFT Algorithms
- **Cooley-Tukey radix-2**: divide-and-conquer; N-point DFT = 2 x (N/2)-point DFTs + N/2 twiddle multiplies
  - Complexity: O(N*log2(N)) vs O(N^2) for direct DFT
  - Requires N = 2^m (zero-pad if not)
  - Decimation-in-time (DIT): split even/odd indices; butterfly operates on time-domain
  - Decimation-in-frequency (DIF): split first/second halves; butterfly in frequency domain
  - Both equivalent in complexity; DIT requires bit-reversed input order
- **Split-radix**: combines radix-2 and radix-4; ~4/3 * N*log2(N) real multiplications (near theoretical minimum)
- **Bluestein's (chirp-z)**: converts arbitrary-N DFT to convolution; O(N*log(N)) for any N via zero-padded power-of-2 FFT
- **Prime factor (Good-Thomas)**: when N = N1*N2 with gcd(N1,N2)=1, no twiddle factors needed
- **Winograd FFT (WFTA)**: minimizes multiplications at cost of more additions; good for small N

#### Windowing
- Applying DFT to finite segment = multiplying by rectangular window = convolving spectrum with sinc -> spectral leakage
- Windows trade off main lobe width (frequency resolution) vs side lobe level (leakage suppression)

| Window     | Main Lobe Width | First Side Lobe | Side Lobe Roll-off | Use Case |
|------------|----------------|-----------------|-------------------|----------|
| Rectangular | 4*pi/N (narrowest) | -13 dB | -6 dB/octave | Maximum resolution, high leakage |
| Hann (Hanning) | 8*pi/N | -31 dB | -18 dB/octave | General purpose, good leakage suppression |
| Hamming    | 8*pi/N | -42 dB | -6 dB/octave (doesn't improve) | Better side lobe than Hann, but slower roll-off |
| Blackman   | 12*pi/N | -58 dB | -18 dB/octave | Very low leakage, wider main lobe |
| Kaiser     | variable (beta param) | variable | variable | Tunable tradeoff via beta; beta=0 -> rectangular, beta=8.96 -> near-Blackman |
| Flat-top   | very wide | -93 dB | fast | Amplitude accuracy (calibration) |

- **Kaiser window**: w[n] = I_0(beta*sqrt(1-(2n/N-1)^2)) / I_0(beta), where I_0 is zeroth-order modified Bessel function
  - Given desired attenuation A (dB) and transition width delta_omega:
    - beta = 0.1102*(A-8.7) if A > 50; 0.5842*(A-21)^0.4 + 0.07886*(A-21) if 21 <= A <= 50; 0 if A < 21
    - N >= (A-8) / (2.285*delta_omega) + 1 (Kaiser's formula for filter order)

---

## 3. Filter Design

### 3.1 FIR Filter Design
- **Properties**: inherently stable (no feedback), can have exact linear phase (symmetric/antisymmetric coefficients), higher order than equivalent IIR
- **Linear phase types** (4 types based on symmetry and even/odd N):
  - Type I: symmetric, odd N — can implement any filter type
  - Type II: symmetric, even N — zero at z=-1, cannot do highpass/bandstop
  - Type III: antisymmetric, odd N — zeros at z=+1 and z=-1, for differentiators/Hilbert
  - Type IV: antisymmetric, even N — zero at z=+1, for differentiators/Hilbert

#### Windowed Sinc Method
1. Start with ideal (infinite) impulse response: h_ideal[n] = (omega_c/pi) * sinc(omega_c*n/pi) for LPF
2. Truncate to N points and apply window to control Gibbs/sidelobes
3. Shift by (N-1)/2 for causality
- Simple but suboptimal — no equiripple guarantee

#### Parks-McClellan (Remez Exchange Algorithm)
- **Optimal equiripple FIR design** — minimizes maximum error (Chebyshev/minimax criterion)
- Based on alternation theorem: optimal Chebyshev approximation of order N has at least N+2 alternations of maximum error
- **Algorithm**:
  1. Initialize N+2 extremal frequency points
  2. Solve for filter coefficients that interpolate at these points (Lagrange)
  3. Evaluate error across all frequencies, find actual extremal points
  4. If new extremals = old extremals, done; else update and repeat
- **Inputs**: filter order N, band edges, desired response, weights per band
- **Design equations** (approximate):
  - N ≈ -10*log10(delta_p * delta_s) / (14.6 * delta_f / f_s) - 1 (Bellanger's estimate)
  - delta_p = passband ripple, delta_s = stopband attenuation (linear), delta_f = transition bandwidth
- Standard function in scipy: `scipy.signal.remez(numtaps, bands, desired, weight)`

#### Least-Squares FIR
- Minimizes integral of squared error over frequency bands
- Better for smooth approximation (doesn't force equiripple)
- Solved via linear algebra: h = (A^T*W*A)^{-1} * A^T*W*d (weighted least squares)
- `scipy.signal.firls(numtaps, bands, desired, weight)`

### 3.2 IIR Filter Design
- **Properties**: lower order than FIR for same specifications (efficient), cannot have linear phase, potential instability
- **General approach**: design analog prototype -> convert to digital via bilinear transform

#### Analog Prototypes

**Butterworth** (maximally flat magnitude):
- |H(j*omega)|^2 = 1 / (1 + (omega/omega_c)^{2N})
- Monotonically decreasing — no ripple in passband or stopband
- -20*N dB/decade roll-off
- Poles equally spaced on left half of circle: s_k = omega_c * exp(j*pi*(2k+N-1)/(2N))
- Order estimation: N = ceil(log10((10^{A_s/10}-1)/(10^{A_p/10}-1)) / (2*log10(omega_s/omega_p)))
- Good general-purpose; poor transition band efficiency

**Chebyshev Type I** (equiripple passband):
- |H(j*omega)|^2 = 1 / (1 + epsilon^2 * T_N^2(omega/omega_c)), T_N = Chebyshev polynomial
- Passband ripple = 10*log10(1+epsilon^2) dB
- Steeper transition than Butterworth for same order
- Poles on ellipse in s-plane

**Chebyshev Type II** (equiripple stopband, a.k.a. inverse Chebyshev):
- Flat passband, equiripple stopband
- Has finite zeros on j*omega axis (creating stopband nulls)
- Less common than Type I

**Elliptic (Cauer)**:
- Equiripple in BOTH passband and stopband
- Minimum order for given specs — most efficient transition band
- Uses Jacobi elliptic functions
- Has zeros on j*omega axis
- Order advantage over Butterworth can be 2-3x for tight specs
- Phase response is worst (most nonlinear) among the four

**Comparison for same specs (e.g., 1 dB passband ripple, 40 dB stopband):**
- Elliptic: N=4 | Chebyshev I: N=5 | Chebyshev II: N=6 | Butterworth: N=8 (typical)

#### Bilinear Transform
- Maps s-plane to z-plane: s = (2/T) * (1 - z^{-1}) / (1 + z^{-1})
- **Frequency warping**: omega_a = (2/T) * tan(omega_d * T/2) — must pre-warp critical frequencies
  - omega_a = analog frequency, omega_d = desired digital frequency, T = sampling period
- **Properties**:
  - Entire j*omega axis maps to unit circle (no aliasing, unlike impulse invariance)
  - Left half s-plane -> interior of unit circle (stability preserved)
  - Nonlinear frequency mapping (compression at high frequencies)
- **Design procedure**:
  1. Pre-warp digital specifications to analog: omega_a = (2*f_s) * tan(pi*f_d/f_s)
  2. Design analog prototype meeting warped specs
  3. Apply bilinear transform: substitute s = (2*f_s)*(z-1)/(z+1)
  4. Simplify to get H(z) in terms of z^{-1}

#### Other Analog-to-Digital Methods
- **Impulse invariance**: h_d[n] = T * h_a(n*T); preserves time-domain shape but aliases in frequency — only for bandlimited designs (LPF, BPF)
- **Matched z-transform**: map poles/zeros directly: s_i -> z_i = exp(s_i * T); simple but no optimality guarantee
- **Step invariance**: match step response; useful for control systems

### 3.3 Filter Stability
- **Discrete**: all poles strictly inside unit circle (|p_i| < 1)
- **Continuous**: all poles strictly in left half plane (Re(p_i) < 0)
- **Marginal stability**: poles on boundary (unit circle or j*omega axis) — bounded output only for bounded input
- **Jury stability test** (discrete analog of Routh-Hurwitz): tabular method to check pole locations without factoring
- **Schur-Cohn**: alternative test based on inner determinants
- **Practical**: in fixed-point implementations, quantization of coefficients can move poles outside unit circle — always verify with quantized coefficients
- **Limit cycles**: in fixed-point IIR, nonlinear oscillations can persist at zero input due to rounding in feedback

---

## 4. Adaptive Filters

### 4.1 LMS (Least Mean Squares)
- **Widrow-Hoff algorithm** — simplest and most widely used adaptive filter
- **Update**: w[n+1] = w[n] + mu * e[n] * x[n]
  - w = filter weight vector (length M)
  - x[n] = input vector [x[n], x[n-1], ..., x[n-M+1]]^T
  - e[n] = d[n] - w^T[n]*x[n] (error = desired - output)
  - mu = step size (learning rate)
- **Convergence**: 0 < mu < 2/(M * sigma_x^2), where sigma_x^2 = input power; practically mu < 1/(3*M*sigma_x^2)
- **Misadjustment**: M_adj = mu * M * sigma_x^2 / 2 — excess MSE relative to Wiener solution
- **Tradeoff**: larger mu = faster convergence but higher steady-state error
- **Complexity**: O(M) per sample (2M multiply-accumulates)
- **Limitations**: slow convergence when eigenvalue spread of input correlation matrix is large (lambda_max/lambda_min >> 1)

### 4.2 NLMS (Normalized LMS)
- **Update**: w[n+1] = w[n] + (mu / (epsilon + ||x[n]||^2)) * e[n] * x[n]
- Normalizes step size by input power — makes convergence independent of input scaling
- epsilon = small constant to prevent division by zero
- Stable for 0 < mu < 2
- Standard choice: mu between 0.1 and 1.0
- Same complexity as LMS: O(M)

### 4.3 RLS (Recursive Least Squares)
- Minimizes sum of exponentially weighted squared errors: sum_{i=1}^{n} lambda^{n-i} * |e[i]|^2
- **Update**:
  - k[n] = (P[n-1]*x[n]) / (lambda + x[n]^T*P[n-1]*x[n])  (Kalman gain)
  - e[n] = d[n] - w[n-1]^T*x[n]  (a priori error)
  - w[n] = w[n-1] + k[n]*e[n]
  - P[n] = (1/lambda)*(P[n-1] - k[n]*x[n]^T*P[n-1])  (inverse correlation matrix update)
- lambda = forgetting factor, typically 0.95-1.0 (lambda=1 = infinite memory)
- Initialize P[0] = delta*I (delta large, e.g., 100)
- **Convergence**: much faster than LMS (doesn't depend on eigenvalue spread)
- **Complexity**: O(M^2) per sample — significantly more expensive than LMS
- **Numerical issues**: P can lose positive-definiteness; use square-root RLS or QR-decomposition variant

### 4.4 Wiener Filter
- **Optimal linear filter** minimizing MSE: w_opt = R_xx^{-1} * r_xd
  - R_xx = input autocorrelation matrix (MxM)
  - r_xd = cross-correlation vector between input and desired
- **Wiener-Hopf equation**: R_xx * w_opt = r_xd
- **Non-causal Wiener filter** (frequency domain): H(omega) = S_xd(omega) / S_xx(omega)
  - S_xd = cross-spectral density, S_xx = input PSD
- **Causal Wiener filter**: requires spectral factorization — more complex
- LMS/NLMS/RLS all converge toward the Wiener solution; RLS converges fastest
- The Wiener filter is the MMSE linear estimator — Kalman filter is its time-varying generalization

### 4.5 Kalman Filter

#### Linear Kalman Filter (LKF)
- Optimal state estimator for linear systems with Gaussian noise
- **State-space model**:
  - State transition: x[k] = F*x[k-1] + B*u[k-1] + w[k-1], w ~ N(0, Q)
  - Measurement: z[k] = H*x[k] + v[k], v ~ N(0, R)
- **Predict**:
  - x_pred[k] = F*x[k-1] + B*u[k-1]
  - P_pred[k] = F*P[k-1]*F^T + Q
- **Update**:
  - y[k] = z[k] - H*x_pred[k]  (innovation/residual)
  - S[k] = H*P_pred[k]*H^T + R  (innovation covariance)
  - K[k] = P_pred[k]*H^T*S[k]^{-1}  (Kalman gain)
  - x[k] = x_pred[k] + K[k]*y[k]
  - P[k] = (I - K[k]*H)*P_pred[k]  (use Joseph form for numerical stability: P = (I-KH)*P_pred*(I-KH)^T + K*R*K^T)
- **Properties**: unbiased, minimum variance, consistent (if model is correct)
- **Tuning**: Q too large -> trusts measurements too much (noisy); Q too small -> trusts model too much (sluggish); R reflects actual sensor noise

#### Extended Kalman Filter (EKF)
- For nonlinear systems: x[k] = f(x[k-1], u[k-1]) + w, z[k] = h(x[k]) + v
- Linearizes around current estimate using Jacobians:
  - F = df/dx|_{x_hat}, H = dh/dx|_{x_hat}
- Same predict/update structure but with these Jacobians replacing constant matrices
- **Limitations**: can diverge if nonlinearity is severe; Jacobian computation can be complex; not optimal

#### Unscented Kalman Filter (UKF)
- Uses sigma points to capture mean and covariance through nonlinear transformation (no Jacobians needed)
- **Sigma points**: 2n+1 points (n = state dimension): x_0 = mean, x_i = mean +/- sqrt((n+lambda)*P) columns
  - lambda = alpha^2*(n+kappa) - n; typical: alpha=1e-3, kappa=0, beta=2 (optimal for Gaussian)
- **Weights**: W_0^m = lambda/(n+lambda), W_0^c = W_0^m + (1-alpha^2+beta), W_i = 1/(2*(n+lambda))
- Pass sigma points through nonlinear function, reconstruct mean/covariance from transformed points
- Generally superior to EKF for strongly nonlinear systems; same O(n^3) complexity
- No Jacobians needed — major advantage for complex models

#### Particle Filter (Sequential Monte Carlo)
- For arbitrary nonlinear/non-Gaussian systems
- Represents posterior distribution with weighted particles: {x_i, w_i}, i=1..N_p
- **Algorithm (SIR — Sequential Importance Resampling)**:
  1. Predict: draw x_i[k] ~ p(x[k] | x_i[k-1]) (propagate particles through dynamics with process noise)
  2. Update: w_i[k] = p(z[k] | x_i[k]) (weight by measurement likelihood)
  3. Normalize: w_i = w_i / sum(w_j)
  4. Resample: if N_eff = 1/sum(w_i^2) < threshold, resample (systematic/stratified resampling preferred)
- **Degeneracy**: without resampling, one particle dominates; N_eff monitors this
- **Sample impoverishment**: after resampling, many copies of same particle; regularization/jittering helps
- **Complexity**: O(N_p * n) per step; N_p typically 100-10000 depending on state dimension
- **Curse of dimensionality**: required N_p grows exponentially with state dimension — practical for dim < ~10
- Rao-Blackwellized particle filter: analytically marginalize linear sub-states (Kalman) + particle filter for nonlinear part

---

## 5. Statistical Signal Processing

### 5.1 Power Spectral Density (PSD)
- S_xx(omega) = DTFT of autocorrelation: S_xx(e^{j*omega}) = sum_{m=-inf}^{inf} r_xx[m] * exp(-j*omega*m)
- **Wiener-Khinchin theorem**: PSD = Fourier transform of autocorrelation function (for wide-sense stationary processes)
- Total power = (1/2*pi) * integral_{-pi}^{pi} S_xx(omega) d(omega) = r_xx[0]
- For real signals: S_xx(omega) is real, non-negative, and even

#### Periodogram
- S_hat(omega) = (1/N) * |X(omega)|^2 — direct estimate from data
- **Bias**: expected value = true PSD convolved with Fejer kernel — biased for finite N, asymptotically unbiased
- **Variance**: does NOT decrease with N — inconsistent estimator (variance ~ S_xx^2 regardless of N)
- This is the fundamental problem: more data doesn't help the basic periodogram

#### Welch's Method
- **Procedure**: split signal into overlapping segments, window each, compute periodograms, average
  - K segments of length L with overlap D (typically 50%)
  - Apply window (Hann is common) to each segment
  - Average K periodograms
- **Variance reduction**: by factor of ~K (approximately, depends on overlap and window)
- **Tradeoff**: frequency resolution = f_s/L (worse than f_s/N of full periodogram)
- This is the standard method in practice — `scipy.signal.welch`
- **Overlap**: 50% is optimal for Hann window (balances new information vs segment count)

#### Parametric / Model-Based Spectral Estimation

**AR (Autoregressive) model**: x[n] = -sum_{k=1}^{p} a_k*x[n-k] + e[n]
- PSD: S_xx(omega) = sigma_e^2 / |1 + sum a_k*exp(-j*omega*k)|^2
- Good for peaky spectra (formants, resonances)
- Estimation: Yule-Walker equations, Burg's method (reflection coefficients), covariance/modified covariance
- Order selection: AIC = N*ln(sigma_e^2) + 2p, BIC = N*ln(sigma_e^2) + p*ln(N) — minimize

**MA (Moving Average) model**: x[n] = sum_{k=0}^{q} b_k*e[n-k]
- PSD: S_xx(omega) = sigma_e^2 * |sum b_k*exp(-j*omega*k)|^2
- Good for spectral nulls (zeros, notches)
- Estimation: higher-order statistics or iterative methods needed

**ARMA**: combines AR and MA — most general linear model, but estimation is nonlinear (iterative)

**MUSIC (Multiple Signal Classification)**:
- High-resolution method for sinusoids in noise
- Eigendecompose correlation matrix R = sum lambda_i * e_i * e_i^T
- Separate signal subspace (largest eigenvalues) from noise subspace
- Pseudo-spectrum: P(omega) = 1 / |a^H(omega) * E_n * E_n^H * a(omega)|
  - a(omega) = steering vector, E_n = noise subspace eigenvectors
- Resolution: can resolve closely spaced sinusoids beyond Fourier limit
- Requires knowledge of number of signals (model order)

**ESPRIT**: similar resolution to MUSIC, directly estimates frequencies without spectrum search — computationally more efficient

### 5.2 Cross-Correlation & Coherence
- **Cross-correlation**: r_xy[m] = E[x[n]*y*[n-m]]
  - Measures similarity/delay between two signals
  - Peak location = time delay estimate (used in TDOA, radar, sonar)
- **Cross-spectral density**: S_xy(omega) = DTFT of r_xy[m]
- **Coherence**: gamma_xy^2(omega) = |S_xy(omega)|^2 / (S_xx(omega) * S_yy(omega))
  - Range: 0 to 1; measures linear relationship at each frequency
  - gamma^2 = 1: output is perfectly linearly related to input at that frequency
  - gamma^2 < 1: noise, nonlinearity, or unrelated inputs
  - Used for: system identification quality, detecting common sources, transfer function validity

---

## 6. Sensor Fusion

### 6.1 Complementary Filter (IMU)
- Simple fusion of accelerometer (good at low frequency) and gyroscope (good at high frequency)
- **First-order**: angle = alpha * (angle + gyro*dt) + (1-alpha) * accel_angle
  - alpha = tau / (tau + dt), tau = time constant (typically 0.02-0.1s for IMU)
  - High-pass on gyro (removes drift), low-pass on accel (removes vibration)
- **Frequency domain**: H_gyro(s) = s*tau/(1+s*tau), H_accel(s) = 1/(1+s*tau); H_gyro + H_accel = 1 (complementary)
- Very computationally cheap; no matrix operations; good for embedded

### 6.2 Madgwick Filter
- Gradient descent-based orientation filter using quaternions
- Fuses gyroscope, accelerometer, and optionally magnetometer
- **Quaternion update**: q_dot = 0.5 * q (x) omega_gyro - beta * gradient(f)
  - f = objective function representing error between measured and predicted gravity/magnetic field directions
  - gradient = df/dq / ||df/dq|| — normalized gradient of objective
  - beta = filter gain (sqrt(3/4) * gyro_measurement_error in rad/s is optimal)
- Computationally efficient: ~270 scalar operations (no matrix inversions)
- Performance comparable to EKF for IMU fusion
- Handles magnetic distortion better than complementary filter
- `beta` tuning: higher = more accel/mag trust (more stable but slower response); lower = more gyro trust (faster but drifts)

### 6.3 Mahony Filter
- Explicit complementary filter on SO(3) using quaternions or DCM
- Uses proportional-integral (PI) controller on orientation error
- **Error**: e = a_measured x a_predicted + m_measured x m_predicted (cross product of measured vs expected vectors)
- **Gyro correction**: omega_corrected = omega_gyro + Kp*e + Ki*integral(e)
- **Quaternion update**: q_dot = 0.5 * q (x) omega_corrected
- Kp, Ki = proportional and integral gains (Kp ~ 2-10, Ki ~ 0.005-0.05)
- Simpler than Madgwick, equally performant for many applications
- Natural integral term removes gyro bias over time

### 6.4 EKF for GPS/INS Fusion
- **State vector** (typical 15-state): [position(3), velocity(3), attitude(3), accel_bias(3), gyro_bias(3)]
- **IMU mechanization** (predict step at ~100-400 Hz):
  - Attitude: integrate corrected gyro rates (quaternion kinematics)
  - Velocity: rotate accel to nav frame, subtract gravity, integrate
  - Position: integrate velocity
  - Bias: random walk model (slow drift)
- **GPS update** (at 1-10 Hz):
  - Position measurement: z = [lat, lon, alt] with R ~ diag([sigma_pos^2])
  - Optionally velocity from GPS Doppler
  - H matrix maps state to measurement (typically selects position/velocity components)
- **Loosely coupled**: use GPS position/velocity solutions as measurements
- **Tightly coupled**: use GPS pseudoranges/Doppler directly — better in degraded GPS (fewer than 4 satellites)
- **Ultra-tight**: GPS tracking loops aided by INS — best performance in challenging environments
- **Allan variance**: characterizes IMU noise (angle random walk, bias instability, rate random walk) — critical for Q matrix tuning

### 6.5 Multi-Sensor Fusion Architectures
- **Centralized**: all raw measurements into one estimator — optimal but high computational cost, single point of failure
- **Decentralized**: each sensor has local filter; fuse estimates — scalable, robust, but correlation handling is tricky
- **Federated**: local filters + master filter; can operate in reset or no-reset mode
- **Covariance intersection**: fuses estimates without knowing cross-correlations — conservative but consistent
- **Factor graph / iSAM2**: represents sensor fusion as graphical model; incremental optimization; popular in SLAM and modern robotics

---

## 7. Image Processing

### 7.1 Convolution Kernels
- 2D discrete convolution: g[m,n] = sum_i sum_j f[i,j] * h[m-i, n-j]
- **Common kernels**:
  - Box blur (3x3 of 1/9s): simple average, separable
  - Gaussian: h[x,y] = (1/2*pi*sigma^2) * exp(-(x^2+y^2)/(2*sigma^2)); separable into 1D row * 1D column
  - Sharpen: center=5/9, neighbors=-1/9 (Laplacian enhancement: original + alpha*Laplacian)
- **Separable kernels**: if h[x,y] = h_r[x]*h_c[y], then 2D convolution = two 1D convolutions — reduces O(N^2*M^2*K^2) to O(N^2*M^2*2K)

### 7.2 Edge Detection

**Sobel operator**:
- Gradient approximation using 3x3 kernels:
  - Gx = [[-1,0,1],[-2,0,2],[-1,0,1]], Gy = Gx^T
  - Magnitude = sqrt(Gx^2 + Gy^2), Direction = atan2(Gy, Gx)
- Separable: Sobel = smoothing (1D Gaussian approx) x differentiation

**Canny edge detector** (gold standard for edge detection):
1. Gaussian smoothing (sigma typically 1-3)
2. Gradient computation (Sobel or Gaussian derivative)
3. Non-maximum suppression: thin edges by keeping only local maxima along gradient direction
4. Double thresholding: strong edges (> high threshold), weak edges (between low and high)
5. Edge tracking by hysteresis: weak edges connected to strong edges are kept; others discarded
- Parameters: sigma (smoothing), low/high thresholds (often ratio 1:2 or 1:3)

**Laplacian**: second derivative — detects edges as zero crossings
- Kernel: [[0,1,0],[1,-4,1],[0,1,0]] or [[1,1,1],[1,-8,1],[1,1,1]]
- **Laplacian of Gaussian (LoG)**: smooth first then Laplacian; approximated by Difference of Gaussians (DoG)
- Sensitive to noise (second derivative amplifies noise); must smooth first

### 7.3 Morphological Operations
- Operate on binary/grayscale images using a structuring element (SE)
- **Erosion**: pixel = min of neighborhood defined by SE — shrinks bright regions, removes small objects
- **Dilation**: pixel = max of neighborhood — expands bright regions, fills holes
- **Opening**: erosion then dilation — removes small bright spots, smooths contours
- **Closing**: dilation then erosion — fills small dark holes, connects nearby objects
- **Gradient**: dilation - erosion — gives object boundaries
- **Top-hat**: original - opening — extracts bright details smaller than SE
- **Black-hat**: closing - original — extracts dark details

### 7.4 Hough Transform
- Detects parametric shapes (lines, circles) by voting in parameter space
- **Lines**: each edge point (x,y) votes for all lines passing through it in (rho, theta) space
  - rho = x*cos(theta) + y*sin(theta)
  - Accumulator: 2D array indexed by (rho, theta); peaks = detected lines
  - Complexity: O(N_edge * N_theta); N_theta typically 180 bins
- **Circles**: 3D parameter space (a, b, r) — computationally expensive; often fix r or use gradient direction to reduce dimensions
- **Generalized Hough**: arbitrary shapes via lookup table of edge directions relative to reference point
- **Probabilistic Hough**: random subset of edge points — faster, often sufficient

### 7.5 Feature Detection

**SIFT (Scale-Invariant Feature Transform)**:
1. **Scale-space extrema**: build Gaussian pyramid, compute DoG images, find local extrema across scale+space
2. **Keypoint localization**: sub-pixel/sub-scale refinement via Taylor expansion; reject low-contrast and edge responses
3. **Orientation assignment**: gradient histogram in 36-bin around keypoint; dominant orientation(s) assigned
4. **Descriptor**: 16x16 patch around keypoint, divided into 4x4 sub-patches; 8-bin orientation histogram per sub-patch -> 128-dim vector; normalized for illumination invariance
- **Properties**: invariant to scale, rotation, and partially to affine/illumination changes
- Patent expired (2020); standard benchmark
- Matching: nearest-neighbor with Lowe's ratio test (distance to 1st / distance to 2nd < 0.7)

**ORB (Oriented FAST and Rotated BRIEF)**:
- FAST corner detection (segment test on 16-pixel circle) + Harris corner score for ranking
- Orientation: intensity centroid method
- Descriptor: rBRIEF — rotated BRIEF binary descriptor (256-bit)
- **Advantages**: very fast (real-time), free (no patent), binary descriptor enables Hamming distance matching
- ~100x faster than SIFT with ~80% of matching performance
- Good for embedded/mobile; used in ORB-SLAM

**Other notable detectors**:
- SURF: faster SIFT variant (Hessian-based, integral images); 64-dim descriptor
- Harris corner: det(M) - k*trace(M)^2 > threshold, where M = structure tensor
- Shi-Tomasi: min(lambda_1, lambda_2) > threshold (better corner criterion)
- AKAZE: nonlinear scale space (preserves edges better than Gaussian); open-source

### 7.6 Homography
- Projective transformation mapping one plane to another: x' = H*x (3x3 matrix, 8 DOF)
- Used for: image stitching, AR marker tracking, planar object recognition, perspective correction
- **Estimation**: 4+ point correspondences; solve with DLT (Direct Linear Transform)
  - Stack equations: A*h = 0 (h = vectorized H); SVD of A, solution = last column of V
- **RANSAC**: robustly estimate H with outliers
  1. Randomly select 4 correspondences
  2. Compute H
  3. Count inliers (reprojection error < threshold, typically 3-5 pixels)
  4. Repeat N iterations; keep H with most inliers
  5. Refit using all inliers
  - N = log(1-p) / log(1-w^s), p=desired success prob, w=inlier ratio, s=sample size
- **Decomposition**: H = K' * (R - t*n^T/d) * K^{-1} — relates to rotation R, translation t, plane normal n, distance d

---

## 8. Audio Processing

### 8.1 Spectrogram
- Time-frequency representation: STFT magnitude squared
- STFT: X[m,k] = sum_{n=0}^{N-1} x[n+m*H] * w[n] * exp(-j*2*pi*k*n/N)
  - m = frame index, H = hop size, w[n] = window, N = FFT size
- **Resolution tradeoff**: long window = good frequency resolution, poor time resolution; short window = opposite (uncertainty principle)
- **Typical settings**:
  - Speech: 25ms frame, 10ms hop, Hamming window, 512 or 1024 FFT
  - Music: 46ms frame (2048 @ 44.1kHz), 50% overlap, Hann window
- Display: log frequency scale (mel/ERB) + log magnitude (dB) for perceptual relevance

### 8.2 MFCC (Mel-Frequency Cepstral Coefficients)
1. Pre-emphasis: y[n] = x[n] - 0.97*x[n-1] (boost high frequencies)
2. Framing + windowing (25ms, 10ms hop, Hamming)
3. FFT -> power spectrum
4. Apply mel filterbank (20-40 triangular filters, linearly spaced below 1kHz, log-spaced above)
   - Mel scale: m = 2595 * log10(1 + f/700) (or m = 1127 * ln(1 + f/700))
5. Log of filterbank energies
6. DCT -> keep first 12-13 coefficients (decorrelation + compression)
- **Delta and delta-delta**: first and second derivatives of MFCCs over time -> 39-dim feature vector
- Standard feature for ASR (speech recognition); being superseded by learned features (wav2vec, whisper) but still fundamental

### 8.3 Pitch Detection
- **Autocorrelation method**: compute autocorrelation of windowed frame; first peak after zero-lag = fundamental period
  - Refine with parabolic interpolation
  - Works well for periodic signals; struggles with polyphonic
- **YIN algorithm**: improved autocorrelation with cumulative mean normalized difference — reduces octave errors
- **CREPE**: CNN-based pitch estimation (learned, highly accurate, real-time capable)
- **Harmonic product spectrum**: downsample spectrum by integer factors and multiply — peaks align at fundamental
- **Cepstral method**: IFFT of log spectrum; peak in cepstrum = fundamental period (quefrency domain)
- Pitch range: ~80-400 Hz (male speech: 85-180, female: 165-255, singing: wider)

### 8.4 Noise Reduction

**Spectral subtraction**:
- Estimate noise spectrum from silence periods: S_noise(omega) = average of |X(omega)|^2 during noise-only frames
- Enhanced: |S_clean(omega)|^2 = max(|X(omega)|^2 - alpha*S_noise(omega), beta*S_noise(omega))
  - alpha = oversubtraction factor (1-5), beta = spectral floor (0.01-0.1)
- Simple but introduces musical noise (isolated spectral peaks); mitigated by temporal smoothing

**Wiener filter (spectral domain)**:
- H(omega) = S_xx(omega) / (S_xx(omega) + S_nn(omega)) = SNR(omega) / (1 + SNR(omega))
- Estimates clean signal spectrum from noisy observation
- Iterative: estimate SNR -> apply filter -> re-estimate; converges in 2-3 iterations
- Decision-directed approach (Ephraim-Malah): smooth SNR estimate using previous frame's estimate

**Modern approaches**: deep learning (denoising autoencoders, U-Net architectures, Meta's Demucs, RNNoise for real-time)

### 8.5 Echo Cancellation (AEC)
- Remove acoustic echo (speaker -> microphone path) in full-duplex communication
- **Architecture**: adaptive filter models echo path; subtracts predicted echo from microphone signal
  - Reference signal = far-end signal sent to speaker
  - Echo path = room impulse response (can be 100-500ms -> filter length 800-4000 taps at 8kHz)
  - Microphone = near-end speech + echo + noise
- **Algorithm**: NLMS is standard; frequency-domain (FBLMS/MDF) for long filters — O(N*log(N))
- **Double-talk detection**: when near-end speaks, must freeze/slow adaptation (otherwise filter diverges)
  - Geigel detector: compare mic level to reference level
  - Correlation-based: normalized cross-correlation between error and reference
- **Nonlinear processing (NLP)**: residual echo suppression after linear cancellation (comfort noise injection)
- **Standard**: ITU-T G.168 specifies performance requirements

### 8.6 Beamforming
- Use microphone array to spatially filter sound
- **Delay-and-sum**: align signals by time delay based on geometry, then average
  - Delay for direction theta: tau_m = m*d*cos(theta)/c, where d=spacing, c=speed of sound
  - Simple but limited sidelobe rejection
- **MVDR (Capon)**: w = R^{-1}*a / (a^H*R^{-1}*a) — minimizes output power subject to unit gain in look direction
  - Requires estimating noise+interference covariance R
  - Much better interference rejection than delay-and-sum
- **LCMV**: multiple linear constraints (null specific directions while maintaining desired response)
- **GSC (Generalized Sidelobe Canceller)**: splits into fixed beamformer + adaptive blocking matrix — standard AEC+beamforming architecture
- **Array spacing**: d < lambda_min/2 for spatial Nyquist (no spatial aliasing); for speech up to 8kHz, d < ~2cm
- **Far-field vs near-field**: far-field assumes planar wavefront (simpler); near-field requires spherical model (for sources close to array)

---

## 9. Compression

### 9.1 Lossless Compression

**Huffman Coding**:
- Variable-length prefix code: frequent symbols -> short codes
- **Algorithm**: build binary tree bottom-up; two lowest-probability nodes merge iteratively
- Optimal prefix code when symbol probabilities are powers of 1/2; otherwise within 1 bit of entropy
- **Entropy bound**: H = -sum p_i * log2(p_i) bits/symbol; Huffman achieves H <= L_avg <= H+1
- Used in JPEG (after quantization), DEFLATE (combined with LZ77)

**LZW (Lempel-Ziv-Welch)**:
- Dictionary-based: builds dictionary of repeated patterns on the fly
- Encoder and decoder build identical dictionaries independently (no need to transmit dictionary)
- Used in GIF, Unix compress, PDF
- **LZ77** (sliding window): reference previous occurrences with (offset, length, next) tuples; basis of DEFLATE/gzip/zstd

**Arithmetic Coding**:
- Encodes entire message as single fraction in [0,1) interval
- Can achieve arbitrarily close to entropy (even < 1 bit per symbol for highly skewed distributions)
- More complex than Huffman but strictly more efficient
- Used in JPEG2000, H.264 CABAC, HEVC

### 9.2 DCT-Based Compression (JPEG)
1. **Color space**: RGB -> YCbCr; subsample chroma (4:2:0 common — human eye less sensitive to color detail)
2. **Block**: divide into 8x8 blocks
3. **DCT**: type-II DCT on each block -> 64 coefficients; DC = average, AC = frequency content
   - DCT: C[k] = sum_{n=0}^{N-1} x[n] * cos(pi*(2n+1)*k/(2N))
   - Similar to DFT but real-valued, better energy compaction (fewer coefficients capture most energy)
4. **Quantization**: divide by quantization matrix Q[i,j] and round; this is the lossy step
   - Q[i,j] scales with quality setting; higher frequencies quantized more coarsely (HVS less sensitive)
   - Most AC coefficients become zero after quantization
5. **Entropy coding**: zigzag scan (DC, low->high frequency), DPCM on DC, run-length on AC zeros, Huffman
- **Quality factor**: 1-100; ~75 is visually lossless for most content; ~50-60 for web
- **Artifacts**: blocking (visible 8x8 edges at low quality), ringing (near sharp edges), color bleeding

### 9.3 Wavelet Compression (JPEG2000)
- **DWT** (Discrete Wavelet Transform): hierarchical decomposition into subbands (LL, LH, HL, HH at each level)
  - Daubechies 9/7 wavelet (lossy) or LeGall 5/3 (lossless) are standard in JPEG2000
  - No block boundaries -> no blocking artifacts
- **EBCOT** (Embedded Block Coding with Optimized Truncation): code each subband block independently; allows progressive/scalable bitstream
- **Advantages over JPEG**: no blocking, progressive decoding (resolution/quality), better at low bitrates, ROI coding
- **Disadvantages**: more complex, slower encoding, less hardware support
- Used in: digital cinema (DCI), medical imaging (DICOM), geospatial (GeoTIFF)

### 9.4 Video Codecs

**H.264/AVC**:
- Block-based hybrid codec: prediction (intra/inter) + transform (4x4/8x8 integer DCT) + entropy coding (CAVLC/CABAC)
- **Intra prediction**: 9 modes for 4x4, 4 modes for 16x16 — predict from neighboring decoded pixels
- **Inter prediction**: motion estimation with sub-pixel accuracy (quarter-pel), multiple reference frames, B-frames
- **Loop filter**: deblocking filter reduces blocking artifacts, operates inside the prediction loop
- **Profiles**: Baseline (mobile/video conferencing), Main (broadcast), High (Blu-ray)
- Still dominant codec; excellent hardware support

**H.265/HEVC**:
- ~50% bitrate reduction vs H.264 at same quality
- Larger coding blocks (up to 64x64 CTU), more intra modes (35), improved motion prediction
- SAO (Sample Adaptive Offset) filter in addition to deblocking
- Higher encoding complexity (~2-10x H.264)
- Licensing issues led to alternatives

**AV1** (Alliance for Open Media):
- Royalty-free, ~30% better than H.265
- 128x128 superblocks, 56 intra prediction modes, CDEF + loop restoration filters
- Film grain synthesis: model grain noise, strip from bitstream, re-synthesize at decoder
- Supported in Chrome, Firefox, Netflix, YouTube
- Encoding is slow but improving (SVT-AV1, rav1e)
- Successor AV2 in development

### 9.5 Audio Codecs

**AAC (Advanced Audio Coding)**:
- MPEG-2/4 standard; successor to MP3
- MDCT (Modified DCT) with window switching (long 2048 for stationary, short 256 for transients)
- Psychoacoustic model: simultaneous masking (louder sounds mask nearby quieter sounds in frequency), temporal masking
- TNS (Temporal Noise Shaping): shapes quantization noise in time domain
- SBR (Spectral Band Replication): encodes only low frequencies, regenerates highs — enables HE-AAC at 48-64 kbps
- Transparent quality at ~128 kbps stereo (vs ~192 for MP3)

**Opus** (IETF RFC 6716):
- State-of-the-art: SILK (speech, 6-20 kbps) + CELT (music/general, 32-512 kbps), seamless blending
- 6 kbps to 510 kbps; 8-48 kHz sample rate; frame sizes 2.5-60ms
- Ultra-low latency: 5ms algorithmic delay (vs 100ms+ for AAC)
- Mandatory in WebRTC; excellent for voice chat, streaming, music
- Outperforms all other codecs across the entire bitrate range

---

## 10. Communications

### 10.1 Modulation

**Amplitude Modulation (AM)**:
- DSB-FC: s(t) = A_c*(1 + m*x(t))*cos(omega_c*t); m = modulation index; envelope detection (simple, inefficient — at most 33% power efficiency at m=1)
- DSB-SC: s(t) = A_c*x(t)*cos(omega_c*t); no carrier, 100% efficient, but needs coherent demodulation
- SSB: transmit only upper or lower sideband; bandwidth = W (vs 2W for DSB); Hilbert transform to generate

**Frequency Modulation (FM)**:
- s(t) = A_c * cos(omega_c*t + 2*pi*k_f * integral x(tau) d(tau))
- **Bandwidth**: Carson's rule: BW ≈ 2*(delta_f + f_max) = 2*f_max*(beta+1), where beta = delta_f/f_max (modulation index)
- Wideband FM (broadcast): beta >> 1, BW ~ 200 kHz; narrowband FM (voice): beta < 1
- FM has capture effect (stronger signal suppresses weaker) and threshold effect (~10-12 dB SNR)
- Pre-emphasis/de-emphasis: boost highs before TX, cut after RX — improves SNR for speech/music

**QAM (Quadrature Amplitude Modulation)**:
- s(t) = I(t)*cos(omega_c*t) - Q(t)*sin(omega_c*t); constellation: I-Q grid
- **Orders**: 4-QAM (= QPSK, 2 bits/symbol), 16-QAM (4 bits/symbol), 64-QAM (6), 256-QAM (8), 1024-QAM (10)
- **Spectral efficiency**: log2(M) bits/s/Hz
- **BER performance**: higher order -> closer constellation points -> higher required SNR
  - Approximate: SNR per bit for BER=10^{-6}: QPSK ~10.5 dB, 16-QAM ~14.5 dB, 64-QAM ~18.5 dB
- Gray coding: adjacent symbols differ by 1 bit — minimizes BER at high SNR
- **Pulse shaping**: raised-cosine / root-raised-cosine filter — zero ISI at symbol rate, controlled bandwidth (roll-off alpha 0.1-0.5)

**OFDM (Orthogonal Frequency Division Multiplexing)**:
- Divide wideband channel into N narrowband subcarriers; each modulated independently (QAM)
- **Orthogonality**: subcarrier spacing = 1/T_sym; implemented via IFFT at transmitter, FFT at receiver
- **Cyclic prefix (CP)**: copy tail of OFDM symbol to front; length >= channel delay spread; converts linear convolution to circular — enables single-tap equalization per subcarrier
- **Advantages**: robust to multipath (CP absorbs it), simple equalization (1 complex multiply per subcarrier), spectral efficiency
- **Disadvantages**: high PAPR (peak-to-average power ratio; clipping, need linear PA), sensitive to frequency offset (destroys orthogonality), requires synchronization
- **Used in**: WiFi (802.11a/g/n/ac/ax), 4G LTE, 5G NR (with variations), DVB-T/T2, DAB

### 10.2 Channel Coding

**Convolutional Codes**:
- Shift register encoder with constraint length K; code rate R = k/n (e.g., R=1/2, K=7 for IS-95)
- **Free distance** d_free: minimum Hamming distance between codewords; error correction: t = floor((d_free-1)/2)
- **Viterbi decoding**: ML sequence estimation; trellis search, complexity O(2^K) per bit
  - Soft-decision decoding: ~2 dB gain over hard-decision
  - Standard path memory length: 5*K
- **Turbo codes** (1993, Berrou): two recursive systematic convolutional encoders + interleaver
  - Iterative decoding (BCJR/MAP algorithm); approaches Shannon limit within ~0.5 dB
  - Used in 3G/4G, deep space (Mars rovers)

**LDPC (Low-Density Parity-Check)**:
- Gallager 1963, rediscovered 1996; sparse parity-check matrix H
- **Belief propagation** (sum-product) decoding: messages pass between variable nodes and check nodes on Tanner graph
- Can be designed to approach Shannon limit within ~0.1 dB for long codes
- **Advantages**: parallelizable decoder, flexible rate/length
- **Used in**: WiFi (802.11n/ac/ax), 5G NR data channel, DVB-S2, 10GBase-T Ethernet, SSD controllers

**Polar Codes** (Arikan 2009):
- First provably capacity-achieving codes with polynomial complexity
- Based on channel polarization: split N uses of channel into N virtual channels; some become noiseless, others useless
- Successive cancellation (SC) decoding: O(N*log(N)); SC-List (SCL) decoding for better finite-length performance
- CRC-aided SCL: competitive with LDPC/turbo at short to moderate block lengths
- **Used in**: 5G NR control channel

**Comparison (approximate at BER=10^{-4}, rate 1/2, block length ~10000)**:
- Shannon limit: ~0 dB Eb/N0 (capacity)
- LDPC/Turbo: ~0.5-1 dB from capacity
- Polar (SCL-32): ~1-1.5 dB from capacity
- Convolutional (K=7, soft Viterbi): ~3 dB from capacity
- Uncoded BPSK: ~8.4 dB

### 10.3 MIMO (Multiple-Input Multiple-Output)
- N_T transmit antennas, N_R receive antennas; channel matrix H (N_R x N_T)
- **Capacity**: C = log2(det(I + (SNR/N_T)*H*H^H)) bits/s/Hz; scales with min(N_T, N_R) in rich scattering
- **Spatial multiplexing**: send independent streams on different antennas; decode with ZF, MMSE, or ML
  - ZF: W = (H^H*H)^{-1}*H^H — noise enhancement
  - MMSE: W = (H^H*H + sigma^2*I)^{-1}*H^H — regularized
  - ML: exhaustive search, optimal but O(M^{N_T}) complexity
- **Beamforming**: SVD of H = U*Sigma*V^H; transmit along V columns (eigenmodes); precode for maximum gain
- **Space-time coding**: Alamouti (2x1, full rate, full diversity); achieves diversity order N_T*N_R
- **Massive MIMO** (5G): 64-256 antennas at BS; MRC/ZF become near-optimal; channel hardening; pilot contamination is key limit

### 10.4 Equalization
- Combat ISI (inter-symbol interference) from multipath channel
- **Zero-forcing**: inverse channel filter; eliminates ISI but amplifies noise at spectral nulls
- **MMSE**: minimizes mean squared error (balances ISI suppression vs noise enhancement)
- **DFE (Decision Feedback Equalizer)**: feedforward + feedback filter; feedback uses past decisions to cancel post-cursor ISI; better than linear at same complexity; error propagation risk
- **Viterbi equalizer (MLSE)**: models channel as trellis; ML sequence detection; optimal but complexity O(M^L) where L=channel memory; used in GSM
- **Turbo equalization**: iterate between equalizer and channel decoder — approaching capacity of ISI channels
- **OFDM**: reduces equalization to per-subcarrier single-tap; channel estimation via pilot subcarriers (LS or MMSE interpolation)

### 10.5 Synchronization
- **Timing recovery**: determine optimal sampling instant within each symbol
  - Mueller-Muller: decision-directed; uses sign of past/current symbols and samples
  - Gardner: non-data-aided; uses mid-point and on-time samples
  - Early-late gate: correlate with early and late copies of reference
- **Carrier frequency offset (CFO) estimation**:
  - In OFDM: Schmidl-Cox (preamble with repeated halves); Moose (repeated OFDM symbols)
  - Integer CFO: pilot subcarrier correlation; fractional CFO: CP correlation
- **Frame synchronization**: preamble detection via correlation (Barker codes, Zadoff-Chu sequences — perfect autocorrelation)

---

## 11. Radar / Lidar

### 11.1 Radar Fundamentals
- **Radar range equation**: P_r = (P_t * G_t * G_r * lambda^2 * sigma) / ((4*pi)^3 * R^4 * L)
  - P_r = received power, P_t = transmitted, G = antenna gains, sigma = RCS, R = range, L = losses
  - SNR = P_r / (k*T_s*B*F) where k=Boltzmann, T_s=system temperature, B=bandwidth, F=noise figure
- **Range resolution**: delta_R = c / (2*B), where B = signal bandwidth
- **Maximum unambiguous range**: R_ua = c / (2*PRF)
- **Doppler resolution**: delta_f_d = 1/T_coh (coherent integration time)
- **Range-Doppler ambiguity**: PRF tradeoff — high PRF = unambiguous Doppler but ambiguous range, and vice versa

### 11.2 Pulse Compression & Matched Filter
- **Matched filter**: filter maximizing output SNR; h(t) = s*(T-t) (time-reversed, conjugated replica of transmitted signal)
  - Output SNR = 2*E/N_0 (depends only on signal energy, not shape)
- **Linear FM chirp (LFM)**: s(t) = exp(j*pi*mu*t^2), mu = B/T (chirp rate)
  - After matched filtering: compressed pulse width ~ 1/B
  - Time-bandwidth product: BT >> 1 (e.g., 100-1000); processing gain = 10*log10(BT) dB
  - Range sidelobes at -13.2 dB (sinc-like); reduce with windowing (Taylor, Hamming) at cost of resolution
- **Phase-coded pulses**: Barker codes (up to length 13, -20*log10(N) dB sidelobes), polyphase codes (Frank, Zadoff-Chu)
- **Stretch processing**: for wideband LFM, mix received signal with replica to produce narrowband beat frequency; reduces ADC requirements

### 11.3 Doppler Processing
- Moving target produces frequency shift: f_d = 2*v_r/lambda (radial velocity v_r, wavelength lambda)
- **MTI (Moving Target Indication)**: cancel clutter by subtracting successive pulses (high-pass in slow-time)
  - Single-delay canceller: H(z) = 1 - z^{-1}; notch at f_d = 0 (clutter) and f_d = PRF
  - Double canceller: H(z) = (1 - z^{-1})^2; wider clutter notch
- **Pulse-Doppler processing**: FFT across pulses (slow-time) at each range bin -> range-Doppler map
  - Coherent Processing Interval (CPI): N pulses; Doppler resolution = PRF/N
  - Velocity ambiguity: v_max = lambda*PRF/4

### 11.4 CFAR (Constant False Alarm Rate)
- Adaptive threshold that maintains constant P_fa as background noise/clutter varies
- **Cell-Averaging CFAR (CA-CFAR)**:
  1. For each cell under test (CUT): estimate noise power from neighboring reference cells (N/2 leading + N/2 lagging), excluding guard cells
  2. Threshold T = alpha * noise_estimate; detect if CUT > T
  3. alpha set from desired P_fa: alpha = N*(P_fa^{-1/N} - 1) for exponential (Swerling I) targets
- **OS-CFAR (Ordered Statistic)**: sort reference cells, use k-th largest — robust to interfering targets in reference window
- **GO-CFAR / SO-CFAR**: Greatest-of / Smallest-of the leading and lagging window estimates; GO avoids clutter edge false alarms
- **2D CFAR**: extend to range-Doppler map (2D neighborhood)

### 11.5 SAR (Synthetic Aperture Radar)
- Moving platform synthesizes large antenna by coherent processing of returns along flight path
- **Azimuth resolution**: delta_az = D/2 (real antenna length), independent of range (counterintuitive)
- **Range resolution**: delta_r = c/(2*B) (same as conventional)
- **Processing**: range compression (matched filter for LFM), azimuth compression (matched filter for Doppler history)
  - Range-Doppler algorithm: range FFT -> range cell migration correction -> azimuth FFT -> azimuth matched filter
  - Omega-k (wavenumber domain): exact focusing, handles range migration precisely
  - Back-projection: time-domain, handles arbitrary trajectories, O(N^3) but parallelizable
- **Modes**: stripmap (continuous), spotlight (steered beam for finer resolution), ScanSAR (wide swath, coarser resolution)
- **InSAR**: two SAR images from slightly different positions -> phase difference -> elevation (DEM generation)

### 11.6 FMCW (Frequency Modulated Continuous Wave)
- Transmit continuous chirp; mix received with transmitted -> beat frequency proportional to range
- **Beat frequency**: f_b = (2*R*B)/(c*T_sweep) for triangular or sawtooth chirp
- **Range**: R = f_b * c * T_sweep / (2*B)
- **Velocity**: from phase change between consecutive chirps; v = lambda * delta_phi / (4*pi*T_sweep)
- **Range resolution**: c/(2*B), **velocity resolution**: lambda/(2*N*T_sweep)
- **Advantages**: low peak power (continuous), simultaneous range+velocity, compact (no T/R switch needed)
- **Applications**: automotive radar (77 GHz), level measurement, altimeter, gesture recognition
- **Processing chain**: 1) dechirp (mix), 2) range FFT per chirp, 3) Doppler FFT across chirps, 4) CFAR detection, 5) angle estimation (if array)

### 11.7 Lidar Processing
- **Time-of-flight**: R = c*delta_t/2; resolution depends on timing precision (~cm at 67 ps)
- **Point cloud processing**: ground segmentation, clustering (DBSCAN, Euclidean), object classification
- **Registration**: ICP (Iterative Closest Point) for aligning point clouds; NDT (Normal Distribution Transform) for faster convergence
- **SLAM**: lidar-based SLAM (LOAM, LIO-SAM) — extract edge/planar features, scan matching, factor graph optimization
- **Solid-state lidar**: MEMS mirror, OPA (optical phased array), flash lidar — no mechanical rotation

---

## 12. ADC / DAC

### 12.1 Key Specifications
- **Resolution**: N bits -> 2^N quantization levels; LSB = V_ref / 2^N
- **Quantization noise**: uniformly distributed over [-LSB/2, LSB/2]; SNR_q = 6.02*N + 1.76 dB (for sinusoidal input spanning full scale)
- **DNL (Differential Nonlinearity)**: deviation of actual step size from ideal 1 LSB; |DNL| < 1 LSB required for monotonicity
- **INL (Integral Nonlinearity)**: cumulative sum of DNL; maximum deviation of transfer function from ideal line; determines linearity
- **ENOB (Effective Number of Bits)**: ENOB = (SINAD - 1.76) / 6.02; accounts for all noise and distortion
- **SFDR**: ratio of fundamental to strongest spurious component; critical for RF receivers
- **Aperture jitter**: timing uncertainty in sampling instant; degrades SNR at high input frequencies: SNR_jitter = -20*log10(2*pi*f_in*t_j)
  - At 100 MHz input, 1 ps jitter -> SNR ~ 64 dB (limits ENOB to ~10.4 bits)

### 12.2 Oversampling
- Sample at OSR * f_Nyquist where OSR = oversampling ratio
- Spreads quantization noise over wider bandwidth; after digital filtering to signal bandwidth:
  - SNR improvement = 10*log10(OSR) dB, or +0.5 bits per doubling of OSR
- Relaxes anti-aliasing filter requirements (transition band = (OSR-1)*f_Nyquist)
- Combined with noise shaping (sigma-delta): much greater improvement

### 12.3 Sigma-Delta (Delta-Sigma) ADC
- **Architecture**: 1-bit ADC + oversampling + noise shaping + digital decimation filter
- **Noise shaping**: feedback loop pushes quantization noise to high frequencies (out of band of interest)
  - First-order: NTF(z) = 1 - z^{-1}; shapes noise by |1-e^{j*omega}|^2 -> noise rises as omega^2
  - L-th order: quantization noise shaped by (1-z^{-1})^L; in-band noise falls by (L+0.5)*3 dB per doubling of OSR
- **SNR for L-th order, OSR**: SNR = 6.02*N + 1.76 + 10*log10((2L+1)*OSR^{2L+1}/(pi^{2L})) dB (N = internal quantizer bits)
  - First-order, 1-bit, OSR=256: ~97 dB SNR (~16 bits ENOB)
  - Third-order, 1-bit, OSR=64: ~100 dB (~16+ bits)
- **Stability**: high-order (>2) single-bit modulators can be unstable; mitigations: multi-stage (MASH), multi-bit internal quantizer, careful design of NTF zeros
- **Digital decimation**: CIC (Cascaded Integrator-Comb) filter for first stage (efficient, no multiplies) -> FIR for final stage
- **Applications**: audio ADC (24-bit), precision measurement, sensor interfaces; NOT for high-frequency (bandwidth limited by high OSR)

### 12.4 Successive Approximation Register (SAR) ADC
- Binary search algorithm: compare input against DAC output, starting from MSB
- **Speed**: N clock cycles per conversion; typical 1-100 MSPS
- **Resolution**: 8-20 bits practical (12-16 common)
- **Power**: very low (no op-amps in basic topology); dominant in IoT, battery-powered, embedded
- **Architecture**: sample-and-hold + comparator + N-bit DAC + SAR logic
- **Limitations**: DNL/INL limited by DAC matching; calibration (digital correction of capacitor mismatch) enables higher resolution
- **Charge-redistribution SAR**: uses binary-weighted capacitor array as both S/H and DAC

### 12.5 Sample-and-Hold
- Must hold input constant during conversion (aperture time)
- **Aperture time**: time from sample command to when input is fully disconnected
- **Droop rate**: rate of voltage decay during hold (capacitor leakage); limits minimum conversion time
- **Acquisition time**: time to charge hold capacitor to within specified accuracy of new input
- **Track-and-hold**: variation that tracks input continuously then holds; reduces acquisition time
- **Switched-capacitor**: dominant CMOS implementation; charge injection and clock feedthrough are key error sources

### 12.6 Other ADC Architectures
- **Flash**: parallel comparators (2^N - 1); fastest (GHz), lowest resolution (typically 6-8 bits); huge power/area
- **Pipelined**: cascade of low-resolution stages (1.5-3 bits per stage); 10-14 bits at 50-500 MSPS; standard for video/communications
  - Each stage: ADC -> DAC -> subtract -> amplify by 2^k -> feed to next stage
  - Digital error correction handles comparator offset (1.5 bits/stage with redundancy)
- **Folding/interpolating**: reduce comparator count vs flash; 6-10 bits at high speed
- **Time-interleaved**: N parallel ADCs sample at staggered times; effective rate = N * individual rate; calibration critical (gain, offset, timing mismatch)

---

## 13. Key Textbooks & References

### Foundational
- **Oppenheim & Willsky**, "Signals and Systems" (2nd ed., 1996) — THE undergraduate text; continuous + discrete time, Fourier, Laplace, Z-transform, sampling, LTI systems; rigorous and elegant
- **Oppenheim & Schafer**, "Discrete-Time Signal Processing" (3rd ed., 2010) — Graduate DT bible; DFT/FFT, filter design, multirate, spectral analysis; problem sets are legendary
- **Haykin**, "Adaptive Filter Theory" (5th ed., 2014) — Definitive adaptive filtering; LMS through RLS, Kalman filter, neural networks; good balance of theory and implementation
- **Proakis & Manolakis**, "Digital Signal Processing" (4th ed., 2007) — Comprehensive DSP; strong on filter design, FFT implementations, practical algorithms; good for engineers

### Advanced / Specialized
- **Kay**, "Fundamentals of Statistical Signal Processing" (Vol. I: Estimation, Vol. II: Detection) — PhD-level; CRLB, ML/MAP estimation, Neyman-Pearson, GLRT; essential for radar/sonar/comms
- **Haykin**, "Communication Systems" (4th ed.) — Modulation, noise, information theory
- **Proakis & Salehi**, "Digital Communications" (5th ed.) — Graduate communications; modulation, coding, equalization, MIMO, OFDM
- **Bar-Shalom, Li & Kirubarajan**, "Estimation with Applications to Tracking and Navigation" — Kalman filtering, target tracking, sensor fusion; definitive for aerospace/defense
- **Gonzalez & Woods**, "Digital Image Processing" (4th ed.) — Standard image processing text; spatial/frequency filtering, morphology, segmentation, color
- **Skolnik**, "Introduction to Radar Systems" (3rd ed.) — Radar bible; range equation, pulse compression, Doppler, SAR, tracking
- **Richards**, "Fundamentals of Radar Signal Processing" (2nd ed.) — Modern radar DSP; matched filter, pulse Doppler, CFAR, SAR algorithms
- **Groves**, "Principles of GNSS, Inertial, and Multisensor Integrated Navigation Systems" (2nd ed.) — Navigation and sensor fusion; Kalman filtering for GPS/INS; the book for aerospace fusion

### Implementation
- **Smith**, "The Scientist and Engineer's Guide to Digital Signal Processing" — Free online; practical, intuitive explanations with code
- **Lyons**, "Understanding Digital Signal Processing" (3rd ed.) — Excellent for building intuition; practical focus
- **Prandoni & Vetterli**, "Signal Processing for Communications" — Concise, modern, freely available; good for self-study

### Software References
- **Python/scipy.signal**: filter design (butter, cheby1, ellip, remez, firwin), spectral analysis (welch, stft, spectrogram), signal generation
- **MATLAB Signal Processing Toolbox**: industry standard; fir1, butter, freqz, spectrogram, designfilt
- **GNU Radio**: SDR framework; real-time signal processing, modulation/demodulation, radio prototyping
- **NumPy/SciPy FFT**: np.fft.fft, scipy.fft.fft (faster, supports real FFT rfft); zero-padding for interpolation
- **librosa**: audio analysis (MFCC, pitch, onset detection, time-stretch)
- **OpenCV**: image processing, feature detection (SIFT, ORB, homography), morphology

---

## Quick Reference: Critical Formulas

| Concept | Formula | Notes |
|---------|---------|-------|
| Nyquist rate | f_s > 2*f_max | Minimum sampling rate |
| DFT frequency resolution | delta_f = f_s / N | Longer window = finer resolution |
| FFT complexity | O(N*log2(N)) | vs O(N^2) direct DFT |
| Quantization SNR | 6.02*N + 1.76 dB | N = ADC bits, sinusoidal input |
| Radar range resolution | c / (2*B) | B = bandwidth |
| Doppler shift | f_d = 2*v_r / lambda | Radial velocity |
| OFDM subcarrier spacing | delta_f = 1/T_sym | Orthogonality condition |
| Kalman gain | K = P_pred*H^T*(H*P_pred*H^T+R)^{-1} | Balances prediction vs measurement |
| Wiener filter | H = S_xd / S_xx | MMSE linear estimate |
| Shannon capacity | C = B*log2(1 + SNR) | bits/s, AWGN channel |
| Matched filter output SNR | 2*E/N_0 | Depends only on energy |
| ENOB | (SINAD - 1.76) / 6.02 | Effective ADC bits |
| LMS convergence | 0 < mu < 2/(M*sigma_x^2) | Step size bound |
| Complementary filter | alpha*gyro + (1-alpha)*accel | alpha = tau/(tau+dt) |
| Canny thresholds | low:high = 1:2 or 1:3 | Hysteresis edge tracking |
| SIFT descriptor | 128-dim (4x4x8) | Scale/rotation invariant |
| Carson's rule | BW = 2*(delta_f + f_max) | FM bandwidth |
