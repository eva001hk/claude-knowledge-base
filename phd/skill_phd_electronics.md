---
name: Top 10 University PhD-Level Electronics & EE Knowledge
description: Top 10 uni PhD — analog/digital design, power electronics, PCB, RF, sensors, motor control, EMC
type: feedback
---

# Top 10 University PhD-Level Electronics & Electrical Engineering Knowledge Base

**Curriculum internalized from:** MIT, Stanford, Berkeley, Caltech, Georgia Tech, UIUC, University of Michigan, ETH Zurich, Imperial College London, Princeton

Complete reference covering circuit theory through system-level design. Every section includes governing equations, design heuristics, and failure modes.

---

## 1. Circuit Theory Fundamentals

### 1.1 Kirchhoff's Laws

**KCL (Current Law):** Sum of currents entering a node = 0.
```
ΣI_in = ΣI_out
```
Apply at every node. Current directions are assumed; negative result means actual direction is opposite.

**KVL (Voltage Law):** Sum of voltages around any closed loop = 0.
```
ΣV_rise = ΣV_drop
```
Sign convention: voltage rises positive (from - to + through source), drops negative (from + to - through load).

### 1.2 Thevenin and Norton Equivalents

**Thevenin:** Any linear two-terminal network → V_th in series with R_th.
- V_th = open-circuit voltage across terminals
- R_th = V_oc / I_sc, or deactivate independent sources and find equivalent resistance
- Dependent sources: cannot zero them; use test voltage/current method

**Norton:** I_N in parallel with R_N (same R_th).
- I_N = I_sc = V_th / R_th
- Source transformation: V_th + R_th series ↔ I_N + R_N parallel

**Maximum power transfer:** R_load = R_th → P_max = V_th² / (4·R_th). Efficiency only 50% at max power point — never use for power delivery, only for signal/sensor matching.

### 1.3 Superposition

For linear circuits with multiple independent sources:
1. Activate one source at a time, deactivate others (voltage sources → short, current sources → open)
2. Calculate the contribution of each source independently
3. Sum all contributions algebraically

Does NOT apply to power (P = I²R is nonlinear). Only valid for voltage/current.

### 1.4 Mesh and Nodal Analysis

**Nodal analysis:** Assign node voltages, write KCL at each non-reference node.
- Number of equations = N - 1 (N = number of nodes)
- Preferred when circuit has many parallel elements or current sources
- Supernode: encloses a voltage source between two non-reference nodes

**Mesh analysis:** Assign mesh currents (clockwise by convention), write KVL around each mesh.
- Number of equations = B - N + 1 (B = branches, N = nodes)
- Only works for planar circuits
- Supermesh: encloses a current source shared between two meshes

**When to use which:**
- More nodes than meshes → mesh analysis
- More meshes than nodes → nodal analysis
- Op-amp circuits → nodal (virtual ground simplifies)
- Circuits with current sources → nodal
- Circuits with voltage sources → mesh

### 1.5 AC Steady-State Analysis (Phasors)

**Phasor transform:** v(t) = V_m cos(ωt + φ) → V = V_m∠φ (or V_m·e^{jφ})

**Impedance:**
- Resistor: Z_R = R (purely real)
- Capacitor: Z_C = 1/(jωC) = -j/(ωC) → leads current by 90°
- Inductor: Z_L = jωL → lags current by 90°

**Complex power:**
```
S = P + jQ = V_rms · I_rms* = |S|∠θ
P = |S|cos(θ) [real power, watts]
Q = |S|sin(θ) [reactive power, VAR]
|S| = apparent power [VA]
Power factor = cos(θ) = P/|S|
```

**Power factor correction:** Add parallel capacitor to cancel inductive Q.
```
C = Q_compensate / (ω · V_rms²)
```

### 1.6 Transient Analysis

**First-order circuits (RC, RL):**

RC: τ = RC
```
v_C(t) = V_final + (V_initial - V_final)·e^{-t/τ}
```

RL: τ = L/R
```
i_L(t) = I_final + (I_initial - I_final)·e^{-t/τ}
```

Rule of thumb: 5τ ≈ steady state (99.3% settled).

**Second-order circuits (RLC):**

Characteristic equation: s² + 2αs + ω₀² = 0

Series RLC: α = R/(2L), ω₀ = 1/√(LC)
Parallel RLC: α = 1/(2RC), ω₀ = 1/√(LC)

Damping ratio: ζ = α/ω₀

| ζ | Response | Roots |
|---|----------|-------|
| ζ > 1 | Overdamped | Two real negative roots |
| ζ = 1 | Critically damped | Repeated real root |
| ζ < 1 | Underdamped | Complex conjugate pair |

Underdamped natural frequency: ω_d = ω₀√(1 - ζ²)

### 1.7 Resonance and Q Factor

**Series resonance:** ω₀ = 1/√(LC)
- At resonance: Z = R (minimum), current maximum
- Q = ω₀L/R = 1/(ω₀CR) = (1/R)√(L/C)
- Bandwidth: BW = ω₀/Q = R/L

**Parallel resonance:** Same ω₀
- At resonance: Z = R_p (maximum), current minimum
- Q = R_p/(ω₀L) = ω₀CR_p = R_p√(C/L)

**Q factor physical meaning:** Energy stored / Energy dissipated per cycle × 2π. Higher Q = sharper frequency selectivity, longer ring-down. Typical values: air-core inductor Q~50-200, crystal Q~10,000-100,000.

### 1.8 Coupled Inductors and Transformers

**Mutual inductance:** M = k√(L₁L₂), where k = coupling coefficient (0 ≤ k ≤ 1)

**Dot convention:** Current entering dotted terminal of one coil induces positive voltage at dotted terminal of other coil.

**Ideal transformer:**
```
V₁/V₂ = N₁/N₂ = n (turns ratio)
I₁/I₂ = N₂/N₁ = 1/n
Z_reflected = n² · Z_load
P₁ = P₂ (lossless)
```

**Real transformer losses:** Core loss (hysteresis + eddy current), copper loss (I²R), leakage inductance, magnetizing current, winding capacitance.

**Flyback transformer is NOT a transformer** — it's coupled inductors. Energy stored in air gap during on-time, transferred during off-time.

---

## 2. Semiconductor Physics

### 2.1 Band Theory and Carrier Physics

**Energy bands:** Electrons in crystalline solids occupy allowed energy bands separated by forbidden bandgaps.
- Valence band: highest fully occupied band at T=0K
- Conduction band: lowest empty band at T=0K
- Bandgap (E_g): energy difference between conduction and valence band edges

**Key bandgaps at 300K:**
| Material | E_g (eV) | Type |
|----------|-----------|------|
| Si | 1.12 | Indirect |
| Ge | 0.66 | Indirect |
| GaAs | 1.42 | Direct |
| GaN | 3.4 | Direct |
| SiC (4H) | 3.26 | Indirect |
| InP | 1.35 | Direct |

**Direct vs indirect bandgap:**
- Direct: conduction band minimum and valence band maximum at same k-vector. Efficient photon emission (LEDs, lasers).
- Indirect: requires phonon for momentum conservation. Poor light emitters but fine for electronics (Si).

### 2.2 Fermi Level and Carrier Concentration

**Fermi-Dirac distribution:**
```
f(E) = 1 / (1 + e^{(E-E_F)/kT})
```
At E = E_F, f = 0.5. At T = 0K, step function.

**Intrinsic carrier concentration:**
```
n_i = √(N_C · N_V) · e^{-E_g/(2kT)}
```
For Si at 300K: n_i ≈ 1.5 × 10¹⁰ cm⁻³

**Extrinsic (doped) semiconductor:**
- n-type (donor N_D): n ≈ N_D, p = n_i²/N_D
- p-type (acceptor N_A): p ≈ N_A, n = n_i²/N_A
- Mass action law: n·p = n_i² (always, in thermal equilibrium)

**Fermi level position:**
- n-type: E_F moves toward conduction band
- p-type: E_F moves toward valence band
- Degenerate doping (>10¹⁸ cm⁻³): E_F enters band → metallic behavior

### 2.3 Drift and Diffusion

**Drift current:** J_drift = σE = (nqμ_n + pqμ_p)E
- μ_n(Si) ≈ 1350 cm²/V·s, μ_p(Si) ≈ 480 cm²/V·s (at low doping)
- Mobility decreases with temperature (lattice scattering) and doping (impurity scattering)
- Saturation velocity: v_sat ≈ 10⁷ cm/s (Si) — drift velocity caps at high fields

**Diffusion current:** J_diff = qD_n(dn/dx) - qD_p(dp/dx)
- Einstein relation: D/μ = kT/q (≈ 26 mV at 300K, the thermal voltage V_T)

**Total current density:** J = J_drift + J_diffusion (for each carrier type)

### 2.4 PN Junction

**Built-in potential:**
```
V_bi = (kT/q) · ln(N_A · N_D / n_i²)
```
Typical Si: V_bi ≈ 0.6-0.8V

**Depletion width:**
```
W = √(2ε_s/q · (1/N_A + 1/N_D) · (V_bi - V_A))
```
Where V_A = applied voltage (positive for forward bias).

**Junction capacitance:**
```
C_j = ε_s · A / W = C_j0 / (1 - V_A/V_bi)^m
```
m = 1/2 for abrupt junction, 1/3 for linearly graded.

**Diode I-V (Shockley equation):**
```
I = I_S · (e^{V/(nV_T)} - 1)
```
n = ideality factor (1 for diffusion, 2 for recombination). I_S doubles every ~10°C.

**Breakdown mechanisms:**
- Avalanche: high voltage → impact ionization cascade. Positive temperature coefficient.
- Zener: heavy doping → narrow depletion → quantum tunneling. Negative temperature coefficient.
- Crossover at ~5V: below = Zener, above = avalanche.

### 2.5 Quantum Tunneling

**Tunnel probability (rectangular barrier):**
```
T ≈ e^{-2κd}, where κ = √(2m(V₀-E))/ℏ
```

**Applications in electronics:**
- Zener diode breakdown
- Flash memory (Fowler-Nordheim tunneling through thin oxide)
- Tunnel diode (negative differential resistance)
- Scanning tunneling microscope (STM)
- Gate leakage in sub-5nm CMOS (why high-κ dielectrics needed)

### 2.6 MOSFET Operation

**Structure:** Gate-Oxide-Semiconductor. Gate voltage modulates channel conductivity.

**Threshold voltage:**
```
V_th = V_FB + 2φ_F + Q_dep/C_ox
```
Where φ_F = (kT/q)ln(N_A/n_i), V_FB = flat-band voltage.

**Operating regions (NMOS, enhancement):**

| Condition | Region | I_D |
|-----------|--------|-----|
| V_GS < V_th | Cutoff (subthreshold) | ≈ 0 (exponentially small) |
| V_GS > V_th, V_DS < V_GS - V_th | Triode (linear) | μ_n C_ox (W/L)[(V_GS-V_th)V_DS - V_DS²/2] |
| V_GS > V_th, V_DS ≥ V_GS - V_th | Saturation | (μ_n C_ox / 2)(W/L)(V_GS-V_th)²(1+λV_DS) |

**Key parameters:**
- Transconductance: g_m = 2I_D/(V_GS - V_th) = √(2μ_n C_ox (W/L) I_D)
- Output resistance: r_o = 1/(λI_D), λ = channel-length modulation
- Intrinsic gain: A_v = g_m · r_o

**Subthreshold operation:** I_D ∝ e^{V_GS/(nkT/q)}
- Subthreshold swing: SS = n·(kT/q)·ln(10) ≈ 60-100 mV/decade at 300K
- 60 mV/decade is fundamental limit for conventional MOSFETs
- Critical for ultra-low-power design and leakage estimation

**Short-channel effects:**
- DIBL (Drain-Induced Barrier Lowering): V_th decreases with V_DS
- Velocity saturation: I_D linear with V_GS instead of quadratic
- Hot carrier injection: damage to gate oxide
- Gate leakage: tunneling through thin oxide

**Body effect:** V_th increases when V_SB > 0:
```
V_th = V_th0 + γ(√(2φ_F + V_SB) - √(2φ_F))
```

---

## 3. Analog Circuit Design

### 3.1 Op-Amp Fundamentals

**Ideal op-amp assumptions (for negative feedback circuits):**
1. V+ = V- (virtual short)
2. I+ = I- = 0 (infinite input impedance)
3. Infinite open-loop gain (A_OL → ∞)
4. Infinite bandwidth
5. Zero output impedance

**Real op-amp non-idealities:**
- Input offset voltage (V_OS): 0.1-10 mV typical. Chopper amps: <10 μV.
- Input bias current (I_B): pA for FET-input, nA-μA for BJT-input.
- CMRR: typically 80-120 dB. Degrades at high frequency.
- PSRR: typically 80-100 dB at DC.
- Slew rate: dV/dt max. Limits large-signal bandwidth.
- GBW product: constant for single-pole compensated amps. f_unity = A_OL × f_3dB.
- Output swing: usually ±(V_supply - 1V) unless rail-to-rail.

### 3.2 Basic Op-Amp Circuits

**Inverting amplifier:**
```
V_out = -(R_f/R_in) · V_in
Input impedance = R_in (low, problematic for high-impedance sources)
```

**Non-inverting amplifier:**
```
V_out = (1 + R_f/R_g) · V_in
Input impedance = very high (op-amp input)
```

**Unity-gain buffer (voltage follower):**
```
V_out = V_in, A = 1
Highest bandwidth (full GBW), lowest output impedance
Use for: driving ADC inputs, buffering sensor outputs, impedance transformation
```

**Difference amplifier:**
```
V_out = (R_f/R_in)(V₂ - V₁)  [when matched: R₁=R₃=R_in, R₂=R₄=R_f]
CMRR limited by resistor matching: CMRR ≈ 1/(4·ΔR/R) for 1% mismatch → ~34 dB
```

**Instrumentation amplifier (3 op-amp):**
```
V_out = (1 + 2R₁/R_gain) · (R₃/R₂) · (V₂ - V₁)
Gain set by single resistor R_gain
CMRR: 80-120 dB (laser-trimmed internal resistors)
Use: strain gauges, thermocouples, biomedical (ECG/EEG), any differential sensor
Examples: INA128, AD620, INA333 (low power)
```

**Integrator:**
```
V_out = -(1/RC) ∫V_in dt
Add large R_f in parallel with C to prevent DC drift (sets low-frequency gain limit)
Practical: reset switch or R_f > 10×R_in
```

**Differentiator:**
```
V_out = -RC · dV_in/dt
Inherently noisy (gain increases with frequency). Add series R with C to limit HF gain.
Rarely used alone; prefer integrator in control loops.
```

**Summing amplifier (inverting):**
```
V_out = -R_f · (V₁/R₁ + V₂/R₂ + V₃/R₃ + ...)
Use: audio mixing, DAC (R-2R ladder output)
```

### 3.3 Active Filters

**Sallen-Key (VCVS) topology:** Most common for 2nd-order. Unity-gain version is simplest.

**Filter types by response:**
| Type | Passband | Transition | Stopband |
|------|----------|------------|----------|
| Butterworth | Maximally flat | Moderate | -20n dB/dec |
| Chebyshev Type I | Equiripple | Steeper | Monotonic |
| Chebyshev Type II | Monotonic | Steeper | Equiripple |
| Bessel | Maximally flat group delay | Gradual | Monotonic |
| Elliptic (Cauer) | Equiripple | Steepest | Equiripple |

**Design rules:**
- Butterworth: general purpose, good phase response
- Bessel: pulse/square wave (preserves waveform shape), time-domain critical
- Chebyshev: need steep rolloff, can tolerate passband ripple
- Elliptic: steepest rolloff per order, worst phase response

**Higher-order filters:** Cascade 2nd-order sections. Each section has its own Q.
- Q > 0.707 → peaking near cutoff
- Butterworth 2nd-order Q = 0.707 (no peaking)
- 4th-order Butterworth: two sections, Q = 0.541 and Q = 1.307

**State-variable filter:** Provides LP, HP, BP simultaneously. Easy to tune. Good for variable-frequency applications.

**Switched-capacitor filter:** Clock-tunable, integrable. f_c = f_clk/ratio. Anti-alias required at input.

### 3.4 Oscillators

**Barkhausen criterion:** For sustained oscillation, loop gain = 1 at 0° phase (or integer multiple of 360°).
```
|A · β| = 1 and ∠(A · β) = 0° (at oscillation frequency)
```
In practice, design for |Aβ| slightly > 1 and use AGC or nonlinearity to limit amplitude.

**Wien bridge oscillator:**
```
f₀ = 1/(2πRC)
Requires gain = 3 (1 + R_f/R₁ = 3)
AGC: lamp bulb (classic), JFET, or diode limiter for low distortion
THD < 0.01% achievable with careful AGC
Good for audio frequencies (20 Hz - 200 kHz)
```

**Colpitts oscillator:**
```
f₀ = 1/(2π√(L · C₁C₂/(C₁+C₂)))
Gain condition: g_m > C₁/(R_p · C₂) where R_p = parallel resistance
Good for RF (1 MHz - 1 GHz)
Capacitive divider provides feedback
```

**Hartley oscillator:** Like Colpitts but inductive divider. Same frequency range. Tapped inductor or two inductors.

**Crystal oscillator:**
```
Series resonance: f_s = 1/(2π√(L₁C₁)) — minimum impedance
Parallel resonance: f_p = f_s√(1 + C₁/C₀) — maximum impedance
f_p - f_s typically 0.1-0.5% (pulling range)
Q: 10,000-100,000+
```
Types: Pierce (most common in MCU), Colpitts crystal, Butler.
Aging: ±1-5 ppm/year. Temperature: AT-cut ±20 ppm over -40 to +85°C. TCXO: ±0.5-2 ppm. OCXO: ±0.01 ppm.

**Relaxation oscillators:** 555 timer, Schmitt trigger with RC. Lower frequency accuracy but simple. Use for non-critical timing.

### 3.5 Phase-Locked Loop (PLL)

**Block diagram:** Phase Detector → Loop Filter → VCO → ÷N → feedback to PD

**Key parameters:**
- K_PD: phase detector gain (V/rad or A/rad)
- K_VCO: VCO gain (rad/s/V)
- N: feedback divider ratio
- f_out = N × f_ref

**Loop filter design:**
- Type I (1 integrator, from VCO): zero steady-state phase error for frequency step
- Type II (2 integrators, charge pump + VCO): zero phase error for frequency ramp
- Loop bandwidth: typically f_ref/10 for good spur rejection
- Phase margin: 45-60° for stability

**Applications:**
- Clock generation/multiplication (FPGA, MCU)
- Frequency synthesis (radio, RF)
- Clock recovery (SerDes, communication)
- Demodulation (FM)
- Jitter cleaning

**Charge-pump PLL:** Most common in ICs. Charge pump + R-C-C loop filter. Reference spurs at f_ref offset.

### 3.6 Comparators

**Not an op-amp!** Designed for open-loop operation with fast switching.

**Key specifications:**
- Propagation delay: 5 ns (fast) to 10 μs (low power)
- Input offset voltage: 1-10 mV
- Hysteresis: add external (R feedback from output to non-inv input) or use built-in
- Output: open-drain/collector (needs pull-up) or push-pull

**Hysteresis (Schmitt trigger):**
```
V_H = V_ref + (V_OH - V_ref) · R₁/(R₁+R₂)  [upper threshold]
V_L = V_ref + (V_OL - V_ref) · R₁/(R₁+R₂)  [lower threshold]
Hysteresis = V_H - V_L
```
Rule: hysteresis > noise amplitude to prevent chatter.

**Common ICs:** LM393 (open-collector, dual), LM339 (quad), TLV3501 (4.5ns), MAX9141.

### 3.7 Voltage References

**Types by accuracy:**
| Type | Voltage | Tempco | Accuracy |
|------|---------|--------|----------|
| Zener diode | 5.6-6.8V | ±50-200 ppm/°C | ±5% |
| Bandgap (1st order) | 1.25V | ±25-100 ppm/°C | ±1% |
| Bandgap (curvature corrected) | 1.25V | ±3-10 ppm/°C | ±0.1% |
| Buried Zener | 6.95V | ±0.5-2 ppm/°C | ±0.01% |
| LM399/LTZ1000 | 6.95V/7.2V | <0.05 ppm/°C | ±0.0002% |

**Bandgap reference principle:** V_ref = V_BE + K·(ΔV_BE). V_BE has -2mV/°C (CTAT), ΔV_BE is PTAT. Sum them properly → ~1.205V, zero tempco at one temperature.

### 3.8 DAC Architectures

| Architecture | Speed | Resolution | Linearity |
|-------------|-------|------------|-----------|
| R-2R ladder | Medium | 8-16 bit | Good (resistor matching) |
| Binary-weighted | Fast | 8-12 bit | Limited by MSB resistor accuracy |
| Sigma-delta | Slow (oversampled) | 16-24 bit | Excellent (1-bit DAC is inherently linear) |
| Current-steering | Very fast (GHz) | 8-16 bit | Good |
| String (resistive) | Slow | 8-12 bit | Monotonic guaranteed |
| Segmented | Fast | 12-16 bit | Best (combines thermometer + binary) |

**Key specs:** DNL (< ±0.5 LSB = monotonic), INL, glitch energy, settling time, SFDR.

### 3.9 ADC Architectures

| Architecture | Speed | Resolution | Power |
|-------------|-------|------------|-------|
| Flash | Fastest (GHz) | 4-8 bit | Very high (2^n comparators) |
| SAR | Medium (1-100 MSPS) | 8-20 bit | Low |
| Pipeline | Fast (10-500 MSPS) | 10-16 bit | Medium |
| Sigma-delta (ΔΣ) | Slow (SPS to kSPS) | 16-32 bit | Low |
| Dual-slope | Very slow | 12-22 bit | Very low |
| Folding | Fast | 6-10 bit | Medium |

**SAR ADC:** Binary search algorithm. 1 bit per clock cycle. N clocks for N bits. Most common for MCU embedded ADCs.

**Sigma-delta ADC:** Oversampling + noise shaping + digital decimation filter.
- OSR (oversampling ratio): every 4× OSR → +1 bit resolution (1st order)
- Nth-order modulator: every 2× OSR → +N+0.5 bits
- Best for: audio, precision measurement, sensor interfaces
- Key ICs: ADS1256 (24-bit, 30kSPS), ADS131M08 (simultaneous sampling)

**Nyquist theorem:** f_sample > 2 × f_signal_max. Anti-aliasing filter required before ADC input.

**Key ADC specs:**
- ENOB = (SINAD - 1.76) / 6.02
- SINAD, THD, SFDR, SNR
- Aperture jitter: critical for high-frequency sampling. σ_jitter < 1/(2^(N+1) × π × f_in)

---

## 4. Digital Design

### 4.1 Boolean Algebra

**Fundamental laws:**
```
Commutative: A+B = B+A, A·B = B·A
Associative: A+(B+C) = (A+B)+C
Distributive: A·(B+C) = A·B + A·C
Identity: A+0 = A, A·1 = A
Complement: A+A' = 1, A·A' = 0
De Morgan: (A·B)' = A'+B', (A+B)' = A'·B'
Absorption: A+A·B = A, A·(A+B) = A
Consensus: A·B + A'·C + B·C = A·B + A'·C
```

**Canonical forms:**
- SOP (Sum of Products) = OR of AND terms (minterms)
- POS (Product of Sums) = AND of OR terms (maxterms)

### 4.2 Karnaugh Maps

Gray-code ordered grid for visual simplification.
- 2-variable: 2×2 grid
- 3-variable: 2×4 grid
- 4-variable: 4×4 grid
- 5-6 variable: possible but use Quine-McCluskey algorithm instead

**Grouping rules:**
- Groups must be powers of 2 (1, 2, 4, 8, 16...)
- Groups must be rectangular
- Wrap around edges and corners
- Maximize group size, minimize number of groups
- Don't-cares (X) can be included in groups if it helps minimize

### 4.3 Sequential Logic

**Flip-flop types:**
| Type | Function | Characteristic equation |
|------|----------|----------------------|
| SR | Set-Reset | Q+ = S + R'Q, SR=0 |
| JK | Universal | Q+ = JQ' + K'Q |
| D | Data/Delay | Q+ = D |
| T | Toggle | Q+ = T⊕Q |

**D flip-flop is most common** in FPGA/ASIC design. All others can be built from D.

**Latches vs flip-flops:**
- Latch: level-sensitive (transparent when enable high)
- Flip-flop: edge-triggered (captures on rising/falling edge)
- Never use latches in synchronous design (timing analysis nightmare)
- Exception: pulse latches in ultra-high-performance designs

### 4.4 Counters and FSMs

**Counter types:**
- Synchronous: all flip-flops clocked simultaneously, clean transitions
- Asynchronous (ripple): each FF clocks next, cumulative delay, glitch-prone
- Ring counter: one-hot, N FFs for N states, simple decoding
- Johnson counter: 2N states from N FFs, good for phase generation
- LFSR: pseudo-random, maximum length = 2^N - 1

**Finite State Machines:**
- Moore: output depends only on current state → outputs change synchronously
- Mealy: output depends on current state AND inputs → outputs can change asynchronously, one clock earlier than Moore
- State encoding: binary (compact), one-hot (fast, FPGA-friendly), Gray (low switching)

**FSM design process:**
1. State diagram (circles + arrows with conditions)
2. State table (present state, input, next state, output)
3. State encoding
4. Next-state logic (combinational)
5. Output logic (combinational)
6. Verify: no unreachable states, all inputs covered, reset state defined

### 4.5 Timing Analysis

**Setup time (t_su):** Data must be stable BEFORE clock edge by t_su.
**Hold time (t_h):** Data must remain stable AFTER clock edge for t_h.

**Setup constraint (max delay):**
```
t_clk > t_cq + t_comb + t_su + t_skew
f_max = 1 / (t_cq + t_comb_max + t_su + t_skew)
```

**Hold constraint (min delay):**
```
t_cq_min + t_comb_min > t_h + t_skew
```
Hold violations cannot be fixed by slowing clock — must add delay.

**Clock skew:** Difference in clock arrival time at two flip-flops.
- Positive skew (launching FF gets clock first): helps setup, hurts hold
- Negative skew: hurts setup, helps hold

**Metastability:** When setup/hold violated, FF output may enter metastable state (voltage between 0 and 1). Resolution time is probabilistic:
```
MTBF = e^{t_res/τ} / (T₀ · f_clk · f_data)
```
τ = metastability time constant (technology dependent, ~20-40 ps for modern CMOS).

### 4.6 Clock Domain Crossing (CDC)

**Single-bit crossing:** Two-FF synchronizer (minimum). Three-FF for very high reliability.
```
always @(posedge clk_dst) begin
    sync_1 <= async_in;
    sync_2 <= sync_1;  // use sync_2 as synchronized output
end
```
Latency: 2 destination clock cycles.

**Multi-bit crossing strategies:**
- Gray code + two-FF: for counters (only 1 bit changes at a time)
- MUX recirculation: for data buses with enable
- Handshake (req/ack): reliable, high latency
- Async FIFO: most general solution for streaming data

**Pulse synchronizer:** Pulse → toggle in source domain → two-FF sync → edge detect in destination domain. Works only if pulse rate < f_dst/2.

### 4.7 Asynchronous FIFO Design

**Structure:** Dual-port RAM + write pointer (write clock domain) + read pointer (read clock domain).

**Gray code pointers:** Essential. Binary pointers can cause multi-bit transitions during CDC → incorrect full/empty detection.

**Full/empty conditions (Gray code):**
- Empty: read pointer (gray) == synchronized write pointer (gray)
- Full: write pointer (gray) == synchronized read pointer (gray) with MSB and MSB-1 inverted

**FIFO depth calculation:**
```
Depth ≥ (burst_length × f_write) / (f_write - f_read)  [for sustained burst]
```
Always round up to power of 2 (simplifies Gray code).

**Common mistake:** Using binary comparison after synchronizing Gray code — must compare in Gray code domain.

### 4.8 Arithmetic Circuits

**Adders:**
- Ripple carry: simple, O(N) delay
- Carry lookahead (CLA): O(log N) delay, more area
- Carry select: parallel adders for carry=0 and carry=1, MUX select
- Carry save: used in multiplier trees, reduces to two operands

**Multipliers:**
- Array multiplier: N² cells, O(N) delay
- Wallace tree: O(log N) delay using carry-save adders
- Booth encoding: reduces partial products for signed multiplication

**Division:** Restoring, non-restoring, SRT (used in FPUs). Much slower than multiplication.

**Fixed-point representation:** Q_m.n format. m integer bits, n fractional bits. Range: [-2^m, 2^m - 2^(-n)]. Resolution: 2^(-n).

**Floating-point (IEEE 754):**
- Single (32-bit): 1 sign + 8 exponent + 23 mantissa. ~7 decimal digits.
- Double (64-bit): 1 sign + 11 exponent + 52 mantissa. ~16 decimal digits.
- Special values: ±0, ±∞, NaN, denormals.

---

## 5. Power Electronics

### 5.1 Switch-Mode Power Supply Fundamentals

**Why switching?** Linear regulators: η = V_out/V_in (wastes as heat). Switching: η = 85-98%.

**Key principle:** Energy storage in L and C. Inductor volt-second balance (steady state): ∫V_L dt = 0 over one period.

**Continuous vs discontinuous conduction mode (CCM/DCM):**
- CCM: inductor current never reaches zero. Easier to control, lower ripple.
- DCM: inductor current reaches zero each cycle. Higher ripple, variable gain, but sometimes simpler compensation.
- Boundary: I_L_avg = ΔI_L/2

### 5.2 Buck Converter (Step-Down)

**Topology:** High-side switch → L → load. Diode (or sync FET) from SW node to GND.

**Equations (CCM):**
```
V_out = D × V_in  (D = duty cycle)
ΔI_L = (V_in - V_out) × D / (f_sw × L)
L_min = (V_in - V_out) × D / (2 × f_sw × I_out_min)  [CCM boundary]
ΔV_out = ΔI_L / (8 × f_sw × C_out)  [ESR neglected]
```

**Design procedure:**
1. Choose f_sw (100kHz-2MHz typical). Higher = smaller L,C but more switching loss.
2. Choose L for ΔI_L = 20-40% of I_out (sweet spot).
3. Choose C_out for ripple spec (include ESR contribution: ΔV_ESR = ΔI_L × ESR).
4. Choose C_in for input ripple (RMS current rating critical: I_rms = I_out × √(D(1-D))).
5. Select FETs: R_ds(on) for conduction loss, Q_g for switching loss.

**Synchronous buck:** Replace diode with low-side MOSFET. Higher efficiency (no diode drop). Need dead-time control to prevent shoot-through.

### 5.3 Boost Converter (Step-Up)

**Topology:** L from V_in → switch to GND. Diode from SW node → C_out → load.

**Equations (CCM):**
```
V_out = V_in / (1 - D)
ΔI_L = V_in × D / (f_sw × L)
Duty cycle: D = 1 - V_in/V_out
```

**Practical limits:** D > 0.85 → very high switch current, high ripple, poor transient response. For V_out/V_in > 6, consider transformer-based topology.

**Right-half-plane zero (RHPZ):** f_RHPZ = R_load(1-D)²/(2πL). Limits control bandwidth. Cannot be compensated by adding poles — must design bandwidth below f_RHPZ. This is the key challenge of boost converter control.

### 5.4 Buck-Boost Converter

**Inverting buck-boost:** V_out = -V_in × D/(1-D). Output is negative.

**Four-switch (H-bridge) buck-boost:** Non-inverting, can step up or down. Used when V_in overlaps V_out range.
- Buck mode when V_in > V_out (high-side switches PWM, low-side sync rectification)
- Boost mode when V_in < V_out (opposite)
- Common ICs: TPS63000, LTC3780, LM5175

**SEPIC:** Non-inverting, single switch. V_out = V_in × D/(1-D). Needs coupling capacitor. Allows V_in > or < V_out. Poor efficiency vs 4-switch buck-boost but simpler.

**Cuk converter:** Inverted output, capacitor-coupled. Continuous input AND output current (good for noise). Rarely used in practice.

### 5.5 Isolated Topologies

**Flyback:**
- Simplest isolated topology. Buck-boost derived.
- Power range: 5-150W typical.
- Single switch + transformer (coupled inductor with air gap).
- V_out = V_in × (N_s/N_p) × D/(1-D)
- Clamp circuit needed for leakage spike (RCD, active clamp).
- Cross-regulation issues with multiple outputs.

**Forward converter:**
- Buck-derived, isolated.
- Power range: 50-500W.
- Needs transformer reset (third winding, RCD, or active clamp).
- V_out = V_in × (N_s/N_p) × D
- Better regulation than flyback for single output.

**Half-bridge / Full-bridge:**
- High power: 200W-5kW+.
- Full-bridge: 4 switches, center-tapped or full-bridge rectifier.
- Phase-shifted full-bridge: ZVS for all switches, high efficiency.
- LLC resonant: most popular for high-efficiency server/telecom PSU.

**LLC resonant converter:**
```
f_res = 1/(2π√(L_r × C_r))
Gain depends on frequency: above resonance = below unity gain, at resonance = unity, below = above unity
ZVS achieved for all load conditions when designed properly
```

### 5.6 Power Factor Correction (PFC)

**Why:** AC mains supplies draw non-sinusoidal current (bridge rectifier + cap = current spikes). Power factor < 0.7. Regulations (IEC 61000-3-2) require PF > 0.9 for >75W.

**Boost PFC (CCM with average current mode):**
- Most common topology for 100-3000W.
- V_out > V_in_peak (typically 380-400V for universal input).
- Multiplier: reference = rectified sine × error amp output → forces input current to follow voltage shape.
- IC examples: UCC28180, L6562, NCP1654.

**Bridgeless PFC (totem-pole):** Highest efficiency, uses GaN FETs for synchronous rectification. Used in 80 PLUS Titanium PSUs.

### 5.7 Gate Drivers

**Why needed:** MCU/controller cannot source enough current to switch power FETs quickly.

**Key parameters:**
- Source/sink current: 1-10A typical for high-speed switching
- Rise/fall time: 5-50ns
- Propagation delay: 10-100ns
- Matching: delay between high-side and low-side
- Dead time: 10-100ns to prevent shoot-through

**High-side drive methods:**
- Bootstrap: charge cap during low-side on-time. Simple, needs periodic refresh. Cannot do 100% duty cycle.
- Level-shifted: integrated in gate driver ICs. dV/dt immunity critical (50-100V/ns).
- Isolated: optocoupler, capacitive, or magnetic isolation. Required for isolated topologies.
- Examples: IR2110 (bootstrap), UCC21520 (isolated), Si8274 (capacitive isolated)

**Gate resistor selection:**
- R_g_on: controls turn-on speed. Too fast → ringing, EMI. Too slow → switching loss.
- R_g_off: controls turn-off. Usually lower than R_g_on (faster turn-off for overcurrent protection).
- Typical: 1-10Ω for Si MOSFET, 0-5Ω for GaN (careful with oscillation).

### 5.8 Thermal Management

**Thermal resistance model (electrical analogy):**
```
T_junction = T_ambient + P_diss × (θ_JC + θ_CS + θ_SA)
θ_JC: junction to case (datasheet)
θ_CS: case to heatsink (thermal pad/paste: 0.2-1.0 °C/W)
θ_SA: heatsink to ambient (heatsink specification)
```

**Derating:** Never operate at T_j_max continuously. Derate: max 80% of rated power at 25°C, linear derating to 0 at T_j_max.

**Thermal interface materials:**
- Thermal paste: 1-5 W/m·K (best for flat surfaces)
- Thermal pad: 1-6 W/m·K (gap filling, electrical isolation)
- Phase-change material: 3-5 W/m·K (conforms on heating)
- Indium foil: 80+ W/m·K (exotic, expensive)

**Power MOSFET losses:**
```
P_conduction = I_rms² × R_ds(on)  [R_ds(on) increases with temperature!]
P_switching = 0.5 × V_DS × I_D × (t_r + t_f) × f_sw
P_gate = Q_g × V_gs × f_sw
P_reverse_recovery = Q_rr × V × f_sw  [body diode]
```

### 5.9 Power Device Selection

| Device | Voltage | Speed | On-resistance | Applications |
|--------|---------|-------|---------------|-------------|
| Si MOSFET | 20-600V | Fast | Low (LV), High (HV) | DC-DC, motor drive <600V |
| Si IGBT | 600-6500V | Medium | N/A (V_CE(sat)) | Motor drive, inverter >600V |
| SiC MOSFET | 600-3300V | Very fast | Low even at HV | EV charger, solar, server PSU |
| GaN HEMT | 30-650V | Fastest | Very low | High-freq DC-DC, PFC, RF |
| SiC diode | 600-3300V | Zero Qrr | — | PFC, solar, boost |

**GaN advantages:** No reverse recovery (no body diode), lowest Q_g, highest f_sw capability (>1MHz). But: no avalanche rating, sensitive to voltage overshoot, requires careful PCB layout.

**SiC advantages:** High voltage + fast switching + positive R_ds(on) tempco. Short-circuit withstand capability. Good for 800V EV systems.

### 5.10 EMI/EMC

**Conducted emissions (150 kHz - 30 MHz):**
- Differential mode (DM): flows in power loop. Filter with X-cap (line-to-line) + series inductor.
- Common mode (CM): flows to ground plane/earth. Filter with Y-cap (line-to-ground) + CM choke.

**Radiated emissions (30 MHz - 1 GHz):**
- Sources: switching edges (dI/dt), ringing, cable radiation
- Mitigation: minimize loop area, slow down switching edges (gate resistor), shielding, proper grounding

**EMI filter design (typical SMPS input):**
```
Line → Fuse → X-cap → CM choke → X-cap → Y-caps → Bridge
```

**PCB layout for EMI:**
- Keep hot loop (switch + diode + input cap) as small as possible
- Place input cap directly at switch drain and diode cathode
- Copper pour for ground (return current follows path of least impedance)
- Keep SW node small (minimize antenna area)
- Gate drive loop small and tight

**Frequency domain analysis:**
- 1st harmonic of trapezoidal wave: f_sw
- Envelope: -20 dB/dec up to 1/(π·t_rise), then -40 dB/dec
- Faster rise time → higher frequency content → more EMI
- Rule of thumb: conducted emissions problem at low freq, radiated at high freq

---

## 6. PCB Design

### 6.1 Stackup Design

**2-layer (cheapest, simplest):**
```
Top: Signal + Power
Bottom: Ground (solid pour)
```
Use for: simple designs, cost-critical, low-speed. Ground plane must be as unbroken as possible.

**4-layer (most common for complex designs):**
```
Option A (signal-focused):         Option B (power-focused):
L1: Signal + Components            L1: Signal + Components
L2: Ground (solid plane)           L2: Ground (solid plane)
L3: Power (plane)                  L3: Power (plane)
L4: Signal + Components            L4: Signal + Components
```
Core thickness between L2-L3: typically 40 mil. Prepreg L1-L2, L3-L4: 4-8 mil for tight coupling.

**6-layer (high-speed):**
```
L1: Signal (components)
L2: Ground
L3: Signal (inner routing)
L4: Power
L5: Ground
L6: Signal (components)
```
Every signal layer adjacent to a ground/power plane. Best signal integrity.

**Key rules:**
- Every signal layer must have adjacent reference plane
- Avoid splitting ground planes under high-speed signals
- Route differential pairs on same layer, same reference plane
- Power plane: solid pour with decoupling caps, not traces

### 6.2 Impedance Control

**Microstrip (outer layer):**
```
Z₀ ≈ 87/√(ε_r+1.41) × ln(5.98h/(0.8w+t))
h = dielectric height to reference plane
w = trace width, t = copper thickness
```

**Stripline (inner layer, between two planes):**
```
Z₀ ≈ 60/√(ε_r) × ln(4b/(0.67π(0.8w+t)))
b = distance between planes
```

**Common impedance targets:**
- Single-ended: 50Ω (RF, general), 75Ω (video)
- Differential: 90Ω (USB 2.0), 100Ω (Ethernet, USB 3.0, PCIe), 85Ω (HDMI)

**Practical notes:**
- Use stackup calculator or field solver (Saturn PCB, Altium built-in, Si9000)
- Specify impedance requirement on fab drawing with tolerance (±10% typical)
- Fab houses adjust trace width for actual material ε_r and thickness
- FR-4 ε_r ≈ 4.2-4.5 at 1 GHz. Varies with frequency (use Dk/Df spec for >1 GHz).

### 6.3 Differential Pairs

**Edge-coupled microstrip:** Traces side by side on outer layer. Gap typically 1-2× trace width.

**Broadside-coupled stripline:** Traces stacked vertically on adjacent inner layers. Tighter coupling possible.

**Design rules:**
- Route together, same length (length match within ±5 mil for multi-GHz, ±50 mil for USB 2.0)
- Maintain constant spacing throughout route
- Minimize reference plane changes (use ground vias near transition)
- Avoid routing near board edges or plane splits
- Avoid asymmetric bends (meander inside of pair for length matching)

### 6.4 Power Distribution Network (PDN)

**Target impedance:**
```
Z_target = V_core × ripple% / I_transient
Example: 1.0V core, 5% ripple, 2A step → Z = 0.05/2 = 25mΩ
```

**Frequency domain coverage:**
| Frequency | Component |
|-----------|-----------|
| DC - 1 kHz | VRM (voltage regulator) output impedance |
| 1 kHz - 1 MHz | Bulk capacitors (electrolytic, 10-100 μF) |
| 1 MHz - 100 MHz | MLCC ceramics (100nF, 1μF) near IC |
| 100 MHz - 1 GHz | Plane capacitance (thin dielectric between power/ground) |
| >1 GHz | On-die capacitance |

**Decoupling strategy:**
- Place 100nF cap at every power pin (within 2mm)
- Place bulk caps (10-47μF) near VRM output and at IC cluster
- Use multiple values to cover frequency range (avoid anti-resonance peaks)
- Low-ESL caps (0402, reverse-geometry) for >100 MHz
- Via directly from cap pad to plane (shortest path)

### 6.5 Signal Integrity

**Reflections:** Caused by impedance discontinuities. Reflection coefficient:
```
Γ = (Z_L - Z₀)/(Z_L + Z₀)
```
- Open termination: Γ = +1 (voltage doubles)
- Short termination: Γ = -1 (voltage cancels)
- Matched: Γ = 0 (no reflection)

**When to worry about transmission line effects:**
```
If trace length > λ/10 at signal bandwidth, treat as transmission line.
Rule of thumb: if t_rise < 2 × t_prop → need controlled impedance
t_prop ≈ 6 ps/mm (outer layer) or 7 ps/mm (inner layer) for FR-4
```

**Termination strategies:**
- Series (source): R at driver. Simplest, low power. R = Z₀ - R_source.
- Parallel (end): R at receiver. Absorbs reflection. R = Z₀. DC power dissipation.
- Thevenin: two resistors to VCC/GND. Provides bias level.
- AC termination: R + C in series to ground. No DC power, slower settling.

**Crosstalk:**
- Near-end (NEXT): inductive + capacitive coupling add. Worse for microstrip.
- Far-end (FEXT): inductive - capacitive coupling. Worse for stripline.
- 3W rule: space traces 3× width edge-to-edge for <70% crosstalk reduction. Use 4W for better isolation.
- Guard traces: ground trace between sensitive signals. Must be stitched to ground with vias every λ/20.

**Eye diagram:** Overlay of all bit transitions. Measures:
- Eye height: noise margin (vertical opening)
- Eye width: timing margin (horizontal opening)
- Jitter: horizontal eye closure
- ISI (inter-symbol interference): pattern-dependent effects

### 6.6 DFM / DFA

**Design for Manufacturing:**
- Minimum trace/space: 3/3 mil (standard), 4/4 mil (cheap), 2/2 mil (advanced)
- Minimum drill: 0.2mm (standard), 0.1mm (HDI laser via)
- Annular ring: ≥4 mil (mechanical drill), ≥3 mil (laser via)
- Solder mask: ≥3 mil expansion, ≥4 mil bridge between pads
- Copper-to-edge clearance: ≥10 mil (routed), ≥15 mil (V-scored)

**Design for Assembly:**
- Component clearance: ≥1mm for hand rework, ≥0.5mm for machine-only
- Fiducials: minimum 3 global + local for fine-pitch (<0.5mm) components
- Tombstoning prevention: equal pad sizes, balanced thermal relief
- QFN/BGA: solder paste stencil aperture reduction (70-80% of pad area)
- Panelization: V-score (straight lines only) or tab-route (any shape)

### 6.7 Thermal Design on PCB

**Thermal vias:** Under thermal pads (QFN, power pads).
- Via diameter: 0.3mm, pitch 1.0-1.2mm
- Fill or cap vias to prevent solder wicking during reflow
- Connects to internal copper pour / ground plane as heat spreader
- Rule: θ_JA ≈ 30-60°C/W for typical QFN without heatsink; 15-30°C/W with good thermal via array

**Copper pour:** 1oz (35μm) standard. 2oz (70μm) for high-current. Thermal conductivity of copper: 385 W/m·K. FR-4 through-plane: 0.3 W/m·K (terrible — hence thermal vias needed).

**Hot spots:** Use IR camera or simulation. Keep high-power components spread out. Airflow direction matters — place input caps and controller upstream.

### 6.8 EDA Tools

**KiCad (open source):**
- Schematic → PCB layout → 3D viewer → Gerber export
- SPICE simulation built-in
- Plugin ecosystem (Interactive BOM, RF tools)
- Version 8+ has much improved routing and DRC

**Altium Designer (professional):**
- Industry standard for commercial product design
- Unified design environment (schematic + PCB + simulation)
- PDN analysis, impedance calculation, signal integrity
- Version control integration
- License: ~$7000-10,000/year

**Others:** Cadence OrCAD/Allegro (IC-level, enterprise), Mentor PADS (mid-range), EasyEDA (cloud, JLCPCB integrated).

---

## 7. Power Systems

### 7.1 Linear vs Switching Regulators

| Parameter | Linear (LDO) | Switching |
|-----------|--------------|-----------|
| Efficiency | V_out/V_in | 85-98% |
| Noise | Very low (μV) | Higher (mV ripple) |
| Complexity | Simple | Complex |
| Size | Small (low power) | Smaller at high power |
| Dropout | 30mV-1V | N/A |
| Cost | Low | Medium |
| EMI | None | Significant |

**When to use LDO:**
- V_in close to V_out (low dropout)
- Low noise required (analog, RF, ADC reference)
- Low current (<500mA typical, some to 3A)
- Post-regulator after switching regulator (filter switching noise)

**LDO key specs:**
- Dropout voltage: V_in_min - V_out (lower is better: 30mV for best, 1V for old LDOs)
- PSRR: noise rejection from input. 60-80 dB at low freq, drops at high freq.
- Output noise: 5-100 μV_rms typical. Low-noise LDOs: <10 μV.
- Load transient response: depends on output capacitor ESR and value.
- Stability: some need ESR (tantalum), modern ones stable with ceramic.
- Examples: AMS1117 (cheap), TPS7A47 (low noise), MIC5504 (tiny), AP2112 (general)

### 7.2 Charge Pumps

**Voltage doubler (Dickson):** Uses capacitors and diodes/switches to multiply voltage.
```
V_out ≈ 2 × V_in - V_drop
```

**Inverting charge pump:** Generates negative voltage from positive.
```
V_out ≈ -V_in + V_drop
```

**Use cases:** Low-current (<100mA), gate drive supply, negative bias for GaAs FETs, LCD contrast. Common ICs: MAX1044, LM2662, TPS60400.

### 7.3 Battery Chemistry

| Chemistry | Cell V | Energy (Wh/kg) | Cycles | Self-discharge | Safety |
|-----------|--------|-----------------|--------|----------------|--------|
| Li-ion (NMC) | 3.6-3.7V | 150-250 | 500-1000 | 2-3%/mo | Moderate |
| Li-ion (NCA) | 3.6V | 200-260 | 500-1000 | 2-3%/mo | Lower |
| LiFePO4 (LFP) | 3.2-3.3V | 90-160 | 2000-5000+ | 1-2%/mo | Excellent |
| LiPo | 3.7V | 150-250 | 300-500 | 3-5%/mo | Low (swelling) |
| NiMH | 1.2V | 60-120 | 500-1000 | 15-30%/mo | Good |
| NiCd | 1.2V | 40-60 | 1000-2000 | 10-20%/mo | Good |
| Lead-acid | 2.0V | 30-50 | 200-500 | 3-5%/mo | Good |

**Li-ion voltage curve:**
```
4.2V = 100% (fully charged)
3.7V ≈ 50%
3.0V = 0% (cutoff — DO NOT go below)
2.5V = damage threshold (capacity loss)
```

**Charging:** CC-CV (constant current → constant voltage at 4.2V). Typical C-rate: 0.5-1C. Fast charge: 2-4C (requires thermal management). Termination: current drops to C/10 or C/20.

### 7.4 Battery Management System (BMS)

**Cell balancing:**
- Passive: bleeder resistor on highest cells. Simple, wastes energy as heat. Suitable for <5Ah.
- Active: charge shuttle (flying capacitor, transformer). Efficient, complex, expensive. Used in EV battery packs.

**State of Charge (SOC) estimation:**
1. Coulomb counting: integrate current over time. Drifts without recalibration.
2. Voltage-based: lookup table V→SOC. Inaccurate under load.
3. Kalman filter: combines model + measurement. State-of-the-art for production BMS.
4. Impedance-based: EIS at multiple frequencies. Lab/advanced only.

**Protection requirements:**
- Over-voltage: per cell (>4.25V cutoff charge)
- Under-voltage: per cell (<2.8V cutoff discharge)
- Over-current: charge and discharge limits
- Short-circuit: fast response (<100μs)
- Over-temperature: charge >45°C stop, discharge >60°C stop
- Cell imbalance monitoring

**BMS ICs:** BQ76920/30/40 (TI, 3-15 cells), MAX17205 (fuel gauge), LTC6811 (Analog Devices, automotive).

### 7.5 Solar MPPT

**Maximum Power Point:** V_mp ≈ 0.76 × V_oc, I_mp ≈ 0.92 × I_sc (typical crystalline Si).

**MPPT algorithms:**
1. Perturb & Observe (P&O): simple, oscillates around MPP, confused by rapid irradiance changes.
2. Incremental Conductance (INC): dI/dV = -I/V at MPP. Better tracking under changing conditions.
3. Fractional V_oc: V_mp ≈ k × V_oc (k≈0.76). Simple, needs periodic V_oc measurement (disconnect load briefly).

**Implementation:** DC-DC converter (buck, boost, or buck-boost depending on V_panel vs V_battery) with MPPT algorithm modulating duty cycle.

**Common ICs:** LT3652 (solar charger with MPPT), BQ24650, SPV1040, LTC4015.

### 7.6 UPS Design

**Topologies:**
- Offline (standby): mains → load normally. Transfer switch to battery/inverter on failure. 2-10ms transfer time. Cheapest.
- Line-interactive: adds autotransformer for voltage regulation. 2-4ms transfer. Mid-range.
- Online (double-conversion): AC→DC→battery→DC→AC always. Zero transfer time. Best protection, lowest efficiency (88-96%).

**Key specs:** VA rating, watt rating (PF typically 0.6-0.9), runtime at load, transfer time, surge protection, form factor.

---

## 8. RF and Wireless

### 8.1 Antenna Theory

**Fundamental parameters:**
- Radiation pattern: 3D plot of radiated power vs direction
- Gain (dBi): relative to isotropic radiator. G = η × D (directivity × efficiency)
- HPBW: half-power beamwidth (-3dB points)
- Polarization: linear (vertical/horizontal), circular (RHCP/LHCP)
- Bandwidth: frequency range where VSWR < 2:1 (or return loss > 10dB)
- Input impedance: typically designed for 50Ω

**Common antenna types:**
| Type | Gain | Bandwidth | Size | Application |
|------|------|-----------|------|-------------|
| Dipole (λ/2) | 2.15 dBi | ~10% | λ/2 | General, reference |
| Monopole (λ/4) | 5.15 dBi | ~10% | λ/4 + ground plane | Whip, car, base station |
| Patch (microstrip) | 5-8 dBi | 2-5% | ~λ/2 × λ/2 | GPS, cellular, IoT |
| PIFA | 2-5 dBi | 5-10% | <λ/4 | Mobile phone, wearable |
| PCB trace (IFA) | 0-3 dBi | 5-15% | compact | WiFi, BLE, IoT |
| Yagi-Uda | 10-15 dBi | ~5% | several λ | Point-to-point, TV |
| Parabolic | 20-40 dBi | 10-20% | large | Satellite, microwave link |
| Horn | 10-25 dBi | wide | medium | Radar, feed, measurement |

**Friis transmission equation:**
```
P_r = P_t × G_t × G_r × (λ/(4πd))²
```
Free space path loss (dB): FSPL = 20log(4πd/λ) = 32.45 + 20log(f_MHz) + 20log(d_km)

**VSWR and return loss:**
```
VSWR = (1 + |Γ|)/(1 - |Γ|)
Return loss = -20log|Γ| (dB)
VSWR 2:1 → Γ = 0.33 → RL = 9.5dB → 11% power reflected
VSWR 1.5:1 → Γ = 0.2 → RL = 14dB → 4% power reflected
```

### 8.2 Transmission Lines

**Characteristic impedance:**
```
Z₀ = √(L'/C')  [L' and C' per unit length]
Coax: Z₀ = (60/√ε_r) × ln(D/d)
Microstrip: see PCB section
```

**Common lines:**
| Type | Z₀ | Application |
|------|-----|-------------|
| RG-58 coax | 50Ω | General RF |
| RG-59 coax | 75Ω | Video, CATV |
| RG-174 coax | 50Ω | Thin, flexible |
| SMA connector | 50Ω | RF interconnect |
| BNC connector | 50Ω | Test equipment |

**Propagation:** v = c/√ε_eff. For microstrip on FR-4: v ≈ 0.5c.

**Quarter-wave transformer:** Z_match = √(Z_source × Z_load). Transforms impedance at single frequency.

### 8.3 Smith Chart

**What it shows:** Normalized impedance (z = Z/Z₀) plotted on a complex reflection coefficient (Γ) plane.

**Key points on Smith chart:**
- Center: Z = Z₀ (matched, Γ = 0)
- Right: Z = ∞ (open circuit, Γ = +1)
- Left: Z = 0 (short circuit, Γ = -1)
- Top half: inductive (positive reactance)
- Bottom half: capacitive (negative reactance)
- Constant-R circles: centered on real axis
- Constant-X arcs: pass through right edge

**Movement on Smith chart:**
- Series L: move clockwise along constant-R circle (into inductive)
- Series C: move counter-clockwise along constant-R circle (into capacitive)
- Shunt L: move counter-clockwise along constant-G circle (admittance chart)
- Shunt C: move clockwise along constant-G circle
- Transmission line: rotate clockwise around center (angle = 2βl)

### 8.4 Matching Networks

**L-network:** Two reactive elements. Simplest, narrowband.
- Q is fixed by impedance ratio: Q = √(R_high/R_low - 1)
- Two configurations: series-L/shunt-C or series-C/shunt-L

**Pi-network:** Three elements. Choose Q independently (higher Q = narrower bandwidth).

**T-network:** Three elements. Alternative to Pi.

**Stub matching:** Open or short transmission line stub. Single-stub: one stub + transmission line section. Double-stub: two stubs for any impedance.

### 8.5 RF Front-End

**Receiver chain (superheterodyne):**
```
Antenna → BPF → LNA → Image filter → Mixer → IF filter → IF amp → Demodulator
```

**Low Noise Amplifier (LNA):**
- Noise figure: 0.5-3 dB (dictates receiver sensitivity)
- Gain: 10-20 dB
- IP3: determines linearity
- Friis noise formula: F_total = F₁ + (F₂-1)/G₁ + (F₃-1)/(G₁G₂) + ...
- First stage dominates noise → LNA must have lowest NF possible

**Mixer:**
- Downconversion: f_IF = f_RF - f_LO (or f_LO - f_RF)
- Image frequency: f_image = f_RF + 2f_IF (superheterodyne problem)
- Types: diode ring (passive, no gain), Gilbert cell (active, gain)
- Key spec: conversion gain/loss, noise figure, IP3, port isolation

**Power Amplifier (PA):**
- Classes: A (linear, ~30% η), AB (compromise, ~50%), B (~60%), C (nonlinear, ~70%), D/E/F (switching, >80%)
- P1dB: 1-dB compression point
- PAE (Power Added Efficiency): (P_out - P_in)/P_DC
- Linearization: predistortion (DPD) for non-constant-envelope modulation (QAM, OFDM)

### 8.6 Link Budget

```
P_rx = P_tx + G_tx - L_cable_tx - FSPL + G_rx - L_cable_rx - L_fade_margin - L_misc
```

**Receiver sensitivity:**
```
S = -174 + 10log(BW) + NF + SNR_required  [dBm]
-174 dBm/Hz = thermal noise floor at 300K
```

**Example (LoRa at SF7, 125kHz BW):**
```
Noise floor: -174 + 10log(125000) = -174 + 51 = -123 dBm
NF ≈ 6 dB, required SNR ≈ -7.5 dB (LoRa coding gain)
Sensitivity ≈ -123 + 6 + (-7.5) = -124.5 dBm
With P_tx = +14 dBm, G_tx = 2 dBi, G_rx = 2 dBi, fade margin = 10 dB:
Max FSPL = 14 + 2 + 2 - (-124.5) - 10 = 132.5 dB → ~5 km at 868 MHz
```

**Common wireless standards:**
| Standard | Frequency | Range | Data rate | Sensitivity |
|----------|-----------|-------|-----------|-------------|
| BLE 5.0 | 2.4 GHz | 100m | 2 Mbps | -97 dBm |
| WiFi 6 | 2.4/5/6 GHz | 50m indoor | 9.6 Gbps | -82 dBm |
| LoRa | Sub-GHz | 5-15 km | 0.3-50 kbps | -137 dBm |
| Zigbee | 2.4 GHz | 100m | 250 kbps | -100 dBm |
| NB-IoT | LTE bands | 10 km | 250 kbps | -141 dBm |
| 4G LTE | Various | cell | 100+ Mbps | -100 dBm |
| 5G NR | Sub-6/mmWave | cell | 10+ Gbps | -95 dBm |

---

## 9. Sensors and Signal Conditioning

### 9.1 Strain Gauge and Wheatstone Bridge

**Gauge factor:** GF = (ΔR/R)/(ΔL/L) = (ΔR/R)/ε. Typical metal foil: GF ≈ 2. Semiconductor: GF ≈ 50-200.

**Wheatstone bridge:**
```
V_out = V_ex × (R₁R₃ - R₂R₄) / ((R₁+R₂)(R₃+R₄))
```
At balance: V_out = 0 when R₁R₃ = R₂R₄.

**Configurations:**
- Quarter bridge: 1 active gauge. V_out = V_ex × GF × ε / 4. Temperature compensated with dummy gauge.
- Half bridge: 2 active gauges (opposite arms). 2× sensitivity, inherent temperature compensation.
- Full bridge: 4 active gauges. 4× sensitivity, best compensation. Used in load cells.

**Excitation:** 1-10V typical. Higher = more signal but more self-heating. AC excitation eliminates thermocouple effects at junctions.

### 9.2 Temperature Sensors

**Thermocouple:**
- Principle: Seebeck effect (voltage from temperature difference between junctions)
- Types: K (Ni-Cr/Ni-Al, -200 to 1260°C, 41μV/°C), J (-210 to 760°C), T (-270 to 400°C), E (highest sensitivity, 68μV/°C)
- Need cold junction compensation (CJC): measure reference junction temperature with separate sensor
- Linearization: polynomial or lookup table (NIST tables)
- ICs: MAX31856 (universal), MAX6675 (K-type, SPI)

**RTD (Resistance Temperature Detector):**
- Pt100: 100Ω at 0°C. α = 0.00385 Ω/Ω/°C (European standard)
- R(T) = R₀(1 + αT + βT² + γT³) for extended range
- 2-wire: lead resistance adds error. 3-wire: compensates lead R. 4-wire: best accuracy.
- Excitation: 0.5-1mA (limit self-heating). 1mA through 100Ω = 100μW.
- Accuracy: ±0.01°C achievable. IEC 60751 Class AA: ±0.1°C at 0°C.

**Thermistor:**
- NTC: R decreases with temperature. B-parameter: R(T) = R₀ × exp(B(1/T - 1/T₀))
- High sensitivity: -3 to -5%/°C (much higher than RTD)
- Narrow range: typically -40 to 150°C
- Self-heating coefficient: 1-10 mW/°C
- Linearization: series/parallel resistor or Steinhart-Hart equation: 1/T = A + B·ln(R) + C·(ln(R))³

**IC temperature sensors:** LM35 (10mV/°C), TMP36 (analog), DS18B20 (digital 1-Wire, ±0.5°C), TMP117 (I2C, ±0.1°C).

### 9.3 Load Cell and HX711

**Load cell:** Full-bridge strain gauge. Sensitivity: 1-3 mV/V at rated capacity.

**HX711 (24-bit ADC for load cells):**
```
Input: differential, ±20mV or ±40mV full scale
Resolution: 24-bit (but ENOB ≈ 20-21 bits)
Sample rate: 10 SPS (low noise) or 80 SPS
Interface: proprietary 2-wire (DOUT, PD_SCK) — NOT I2C/SPI
Power: 1.5mA at 2.6-5.5V
Internal gain: 32, 64, or 128
```

**Signal chain: Load cell → HX711 → MCU**

**Calibration procedure:**
1. Tare: read value with no load → offset
2. Apply known weight → read value
3. Scale factor = (reading - offset) / known_weight
4. Weight = (reading - offset) / scale_factor
5. Multi-point calibration for better linearity

**Noise reduction:** Average multiple readings (moving average), use 10 SPS mode, shield cables, Kelvin sensing for excitation.

### 9.4 Hall Effect Sensors

**Principle:** V_H = (I × B)/(n × e × t). Voltage proportional to magnetic field perpendicular to current flow.

**Types:**
- Linear (analog): output proportional to field strength. Used for current sensing (ACS712), position.
- Switch (digital): output toggles at threshold. Used for proximity, RPM, door sensors.
- Latch: requires opposite polarity to reset. Used for brushless motor commutation.

**Current sensing with Hall:** ACS712 (±5-30A, 66-185 mV/A), ACS758 (±50-200A). Isolated, no insertion loss. But: offset drift with temperature, limited bandwidth (~80 kHz).

### 9.5 MEMS Sensors

**Accelerometer:**
- Principle: proof mass + capacitive or piezoresistive sensing
- Ranges: ±2g to ±200g (consumer to industrial/crash)
- Noise density: 50-500 μg/√Hz (consumer), <10 μg/√Hz (navigation)
- Bandwidth: DC to 1-6 kHz
- ICs: ADXL345 (3-axis, digital, ±16g), MPU6050 (6-axis with gyro), LIS2DH12 (low power)

**Gyroscope (MEMS):**
- Principle: Coriolis force on vibrating mass
- Range: ±125 to ±2000°/s
- Noise: 0.003-0.03 °/s/√Hz
- Bias instability: 1-10 °/hr (consumer), <0.1 °/hr (tactical)
- Allan variance: characterizes noise vs integration time

**Magnetometer:**
- Types: AMR (anisotropic magnetoresistance), GMR, Hall
- Range: ±1-16 Gauss (Earth's field ≈ 0.25-0.65 Gauss)
- Resolution: 0.1-10 mGauss
- ICs: HMC5883L/QMC5883L, LIS3MDL, BMM150
- Hard/soft iron calibration essential for compass applications

**IMU fusion:** Accelerometer + gyroscope + magnetometer → orientation.
- Complementary filter: simple, tunable
- Madgwick/Mahony: efficient, good for embedded
- Extended Kalman Filter (EKF): optimal, complex
- 6-DOF (accel+gyro): heading drifts. 9-DOF (add mag): full orientation.

### 9.6 Optical Sensors

**Photodiode:**
- Photovoltaic mode: zero bias, lowest noise, slowest (used for precision measurement)
- Photoconductive mode: reverse bias, faster, higher dark current
- Responsivity: 0.2-0.8 A/W (depends on wavelength)
- Bandwidth: MHz (large area) to GHz (PIN/APD)
- Transimpedance amplifier (TIA): converts photocurrent to voltage. R_f sets gain, C_f for stability.

**Phototransistor:** Higher sensitivity than photodiode (built-in gain ~100-1000×) but slower and noisier. Good for simple detection (opto-interrupter, reflective sensor).

**Ambient light sensors:** APDS-9960 (gesture + proximity + ALS + RGB), VEML7700, TSL2591 (high sensitivity).

### 9.7 Ultrasonic Sensors

**HC-SR04:** Most common hobby ultrasonic ranger.
```
Distance = (echo time × speed of sound) / 2
Speed of sound ≈ 343 m/s at 20°C (varies with temperature: +0.6 m/s per °C)
Range: 2cm - 4m, resolution ~3mm
```

**Industrial ultrasonic:** Time-of-flight (ToF), 40-200 kHz frequency. Range up to 10m. Temperature compensation required.

**Ultrasonic flow meters:** Transit-time (clean liquids) or Doppler (particles/bubbles). Non-invasive clamp-on available.

---

## 10. Motor Control

### 10.1 DC Motor (Brushed)

**Model:**
```
V = I·R_a + L_a·(dI/dt) + K_e·ω
T = K_t·I
K_e = K_t (in SI units, V·s/rad = N·m/A)
```

**H-bridge:** 4 switches (MOSFETs) for bidirectional control.
- Q1+Q4 ON: forward
- Q2+Q3 ON: reverse
- Q1+Q3 or Q2+Q4: shoot-through (NEVER — dead time required)
- All off: coast (high impedance)
- Q1+Q2 or Q3+Q4 (low-side short): brake (regenerative)

**PWM control:**
- Sign-magnitude: direction pin + PWM for speed
- Locked anti-phase: single PWM, 50% = stop, >50% = forward, <50% = reverse
- Frequency: 20-100 kHz (above audible, balance switching loss)

**Common drivers:** L298N (old, bipolar, high V_drop), DRV8871 (MOSFET, 3.6A), TB6612FNG (1.2A, dual), BTS7960 (43A half-bridge).

### 10.2 Stepper Motor

**Types:**
- Permanent magnet: low resolution, high torque, cheap
- Variable reluctance: no detent torque, obsolete
- Hybrid: PM + VR, most common. 1.8° step (200 steps/rev) or 0.9°

**Drive modes:**
| Mode | Steps/rev (1.8°) | Torque | Smoothness |
|------|-------------------|--------|------------|
| Full step (one phase) | 200 | 70% | Low |
| Full step (two phase) | 200 | 100% | Medium |
| Half step | 400 | ~85% | Better |
| Microstepping (1/16) | 3200 | Decreasing | Smooth |
| Microstepping (1/256) | 51200 | Very low | Very smooth |

**Microstepping reality:** Positional accuracy doesn't improve much beyond 1/16 — limited by motor magnetic nonlinearity. 1/256 is for smoothness only, not precision.

**Chopper drive:** Constant current drive. Apply full voltage, chop current at threshold. Much faster than L/R drive. All modern drivers use this.

**Common drivers:**
- A4988: 1/16 microstepping, 2A, STEP/DIR interface
- DRV8825: 1/32, 2.5A
- TMC2209: 1/256, StealthChop (silent), StallGuard (sensorless homing), UART config
- TMC5160: 1/256, high current (external FETs), SPI

**Torque-speed curve:** Holding torque → pull-out torque (decreases with speed). Mid-band resonance at certain speeds — use microstepping or damping to avoid.

### 10.3 BLDC Motor (Brushless DC)

**Structure:** Permanent magnet rotor + wound stator (3-phase typically). Trapezoidal or sinusoidal back-EMF.

**Six-step (trapezoidal) commutation:**
- 6 commutation states per electrical revolution
- 2 phases energized at any time, 1 floating
- Hall sensors (3) determine rotor position → select commutation state
- Simple, efficient, but has torque ripple at commutation points

**Sensorless commutation:** Detect back-EMF zero-crossing on floating phase. Works above ~10% speed (no back-EMF at standstill — need startup algorithm).

**Field-Oriented Control (FOC / Vector Control):**
```
Clarke transform: 3-phase (a,b,c) → 2-phase stationary (α,β)
Park transform: stationary (α,β) → rotating (d,q) using rotor angle θ
```
- d-axis (direct): controls flux. Set I_d = 0 for max torque/amp (SPM).
- q-axis (quadrature): controls torque. T = (3/2)(p)(λ_m)(I_q)
- Two PI controllers: I_d loop and I_q loop
- Space Vector Modulation (SVM) or sinusoidal PWM for inverter drive

**FOC advantages:** Smooth torque, maximum efficiency, full speed range including zero, precise control. Required for high-performance applications (drones, EVs, servo).

**Position sensing for FOC:**
- Hall sensors (low resolution, 6 transitions/e-rev) — sufficient for basic FOC with interpolation
- Encoder (incremental: 1000-4096 ppr, absolute: 12-22 bit)
- Resolver (analog, robust, automotive)
- Sensorless: observer-based (SMO, Luenberger, EKF) — works well above 5-10% speed

**Common drivers/controllers:**
- DRV8302/8305 + MCU (TI, discrete solution)
- VESC (open-source ESC, FOC capable)
- STM32 + B-G431B-ESC1 (ST dev kit for BLDC)
- ODrive (open-source, dual motor, FOC, encoder)
- SimpleFOC (Arduino library)

### 10.4 Servo Motors

**RC servo:** PWM position control. 1-2ms pulse (1ms = 0°, 1.5ms = 90°, 2ms = 180°). 50 Hz (20ms period). Internal DC motor + gearbox + potentiometer + controller.

**Industrial servo:** BLDC/PMSM with high-resolution encoder + sophisticated controller (position/velocity/torque loops). Protocols: EtherCAT, CAN, RS-485 (Modbus).

### 10.5 Encoder Interfacing

**Incremental encoder:**
- A and B channels (quadrature, 90° phase shift)
- Resolution: 4× by counting all edges of both channels
- Direction: A leads B = CW, B leads A = CCW
- Index (Z) pulse: once per revolution for absolute reference
- Interface: hardware quadrature decoder (most MCU timers support) or interrupt-based

**Absolute encoder:**
- Output: Gray code or binary position without reference
- Single-turn: 10-22 bit resolution per revolution
- Multi-turn: additional tracking of full rotations (gear or battery-backed)
- Interface: SSI (synchronous serial), BiSS, EnDat, SPI

---

## 11. Safety Standards and Compliance

### 11.1 Product Safety

**IEC 62368-1:** Audio/video, IT, and communication equipment safety (replaced 60950 + 60065).
- Hazard-based approach: identify energy sources, classify hazard levels, apply safeguards
- Energy source classes: ES1 (safe), ES2 (minor injury), ES3 (severe injury)
- Insulation: basic, supplementary, double, reinforced
- Creepage/clearance: depends on voltage, pollution degree, material group

**IEC 61010:** Safety for measurement, control, and laboratory equipment.
- Categories: CAT I (electronic), CAT II (outlet), CAT III (distribution), CAT IV (origin)
- Higher CAT = higher transient voltage withstand

**UL recognition/listing:** Required for US market. UL 62368-1 harmonized with IEC. Testing + factory inspections.

**CE marking (EU):** Self-declaration of conformity. Requires: EMC (EN 55032/55035), safety (EN 62368-1), RoHS, REACH, and applicable directives.

### 11.2 ESD Protection

**IEC 61000-4-2:** ESD immunity test standard.
- Contact discharge: ±2, ±4, ±6, ±8 kV (typical requirement: ±4 kV)
- Air discharge: ±2, ±4, ±8, ±15 kV (typical requirement: ±8 kV)
- Rise time: <1 ns (contact), very fast transient

**Protection strategies:**
1. External TVS diodes on all exposed connectors (USB, HDMI, Ethernet, GPIO)
2. Series resistors (10-100Ω) to limit current
3. Ground guards: connect chassis ground to PCB ground through capacitor/resistor
4. PCB layout: protection devices closest to connector, keep ESD path away from sensitive traces
5. Enclosure: metal or conductive coating provides shielding

**TVS selection:** Bidirectional for data lines, unidirectional for power. V_WM > operating voltage. V_BR < absolute max of protected IC. Low capacitance for high-speed signals (0.3-3 pF for USB, HDMI).

### 11.3 EMC Compliance

**Emissions (what your product radiates):**
- EN 55032 / FCC Part 15: Class A (industrial/commercial) or Class B (residential/consumer)
- Class B is stricter (~10 dB lower limits than Class A)
- Conducted: 150 kHz - 30 MHz (LISN measurement)
- Radiated: 30 MHz - 6 GHz (anechoic chamber or OATS)

**Immunity (what your product withstands):**
- EN 55035 / IEC 61000-4-x series
- ESD: 61000-4-2
- Radiated immunity: 61000-4-3 (3-10 V/m)
- EFT (burst): 61000-4-4 (±1-4 kV)
- Surge: 61000-4-5 (±0.5-4 kV)
- Conducted immunity: 61000-4-6

**Pre-compliance testing:**
- Near-field probe + spectrum analyzer: locate emission sources on PCB
- Current probe on cables: conducted emissions
- TEM cell or GTEM: rough radiated emissions estimate
- Cheaper than full lab test ($2000-5000 per test)

---

## 12. Key Textbook References

| Book | Author(s) | Topic | Level |
|------|-----------|-------|-------|
| **Microelectronic Circuits** | Sedra/Smith | Analog + digital circuits | Undergrad-Grad |
| **Design of Analog CMOS Integrated Circuits** | Razavi | CMOS analog IC design | Grad |
| **The Art of Electronics** (3rd ed.) | Horowitz/Hill | Practical electronics | All levels |
| **Switching Power Supply Design** (3rd ed.) | Pressman/Billings/Morey | SMPS theory + practice | Practitioner |
| **Electromagnetic Compatibility Engineering** | Ott | EMC design + compliance | Practitioner |
| **Microwave Engineering** (4th ed.) | Pozar | RF/microwave theory | Grad |
| **CMOS VLSI Design** (4th ed.) | Weste/Harris | Digital VLSI | Undergrad-Grad |
| **Fundamentals of Power Electronics** (3rd ed.) | Erickson/Maksimovic | Power electronics theory | Grad |
| **Analog Design Essentials** | Sansen | Analog IC design | Grad |
| **High-Speed Digital Design** | Johnson/Graham | SI/PI, PCB design | Practitioner |
| **RF Microelectronics** (2nd ed.) | Razavi | RF circuit design | Grad |
| **Power Electronics: Converters, Applications, and Design** | Mohan/Undeland/Robbins | Power electronics | Undergrad-Grad |
| **Electronic Devices and Circuit Theory** | Boylestad/Nashelsky | Device physics + circuits | Undergrad |
| **Signal Integrity — Simplified** | Bogatin | SI fundamentals | Practitioner |
| **Control Systems Engineering** | Nise | Control theory | Undergrad |

---

## Quick Reference: Common Design Values

### Voltage Rails
| Rail | Use | Regulator |
|------|-----|-----------|
| 5V | USB, legacy logic, sensors | Buck from 12V, USB direct |
| 3.3V | MCU, SDRAM, I/O | LDO from 5V or buck |
| 1.8V | DDR3L, some MCU cores | LDO from 3.3V |
| 1.2V / 1.0V | FPGA core, DDR4 | Buck (high current) |
| 12V | Motors, fans, LED strips | Wall adapter, ATX |
| 24V / 48V | Industrial, PoE, motor | DIN rail supply |

### Passive Component Quick Selection
| Component | Common Values | Notes |
|-----------|---------------|-------|
| Decoupling cap | 100nF (X7R, 0402-0603) | Every power pin |
| Bulk cap | 10-47μF (X5R/X7R, 0805-1210) | Near VRM, per IC cluster |
| Pull-up/down | 4.7kΩ-10kΩ | I2C: 2.2-4.7kΩ depending on bus speed |
| Series termination | 22-33Ω | Source termination for CMOS outputs |
| ESD resistor | 33-100Ω | Series on exposed lines |
| LED resistor | (V_supply - V_f) / I_f | V_f: red=1.8V, green=2.1V, blue/white=3.0V |
| Crystal load cap | (2 × C_L - C_stray) | C_stray ≈ 3-5 pF from MCU + PCB |

### Communication Protocol Quick Reference
| Protocol | Speed | Distance | Wires | Topology |
|----------|-------|----------|-------|----------|
| I2C | 100k-3.4M | <1m | 2 (SDA, SCL) | Multi-master bus |
| SPI | 1-100 MHz | <0.5m | 4 (MOSI, MISO, SCK, CS) | Master-slave |
| UART | 300-3M baud | <15m | 2 (TX, RX) | Point-to-point |
| RS-485 | Up to 10 Mbps | 1200m | 2 (A, B) | Multi-drop bus |
| CAN | 1 Mbps | 40m (1M), 500m (125k) | 2 (CANH, CANL) | Multi-master bus |
| USB 2.0 | 480 Mbps | 5m | 4 (D+, D-, V, G) | Host-device |
| USB 3.0 | 5 Gbps | 3m | 9 | Host-device |
| Ethernet | 100M-10G | 100m (copper) | 4/8 pairs | Star (switch) |
| JTAG | 1-20 MHz | <0.5m | 4-5 (TCK,TMS,TDI,TDO,TRST) | Daisy chain |
| SDIO | 25-208 MHz | <0.1m | 6 (CLK,CMD,D0-D3) | Host-device |
