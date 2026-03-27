---
name: Top 10 University PhD-Level Mechanical Engineering Knowledge
description: Top 10 uni PhD — statics, thermo, fluids, heat transfer, materials, manufacturing, 3D printing, CAD/FEA, robotics, HVAC
type: feedback
---

# Top 10 University PhD-Level Mechanical Engineering Knowledge Base

**Curriculum internalized from:** MIT, Stanford, Caltech, Georgia Tech, University of Michigan, Cambridge, ETH Zurich, Imperial College London, Berkeley, TU Munich

## 1. Statics & Dynamics

### 1.1 Statics Fundamentals

**Free Body Diagrams (FBD)**
- Isolate body, replace all contacts/supports with forces and moments
- Support reactions: pin (Fx, Fy), roller (F⊥), fixed (Fx, Fy, M), cable (tension only)
- Distributed loads → equivalent resultant at centroid of load distribution

**Equilibrium Equations**
- 2D: ΣFx = 0, ΣFy = 0, ΣM_A = 0 (3 unknowns max)
- 3D: ΣF = 0, ΣM = 0 (6 scalar equations, 6 unknowns max)
- Statically determinate: unknowns = equations; indeterminate: unknowns > equations (need compatibility)

**Trusses**
- Method of Joints: solve equilibrium at each pin joint (2 eqns/joint in 2D)
- Method of Sections: cut through max 3 unknown members, apply equilibrium to one side
- Zero-force members: at 2-member unloaded joint with non-collinear members, both are zero-force
- Assumptions: frictionless pins, loads at joints only, members are 2-force members (axial only)

**Frames & Machines**
- Multi-force members (unlike trusses); must dismember and solve member by member
- Internal forces include axial, shear, and bending moment
- Draw FBD of each member; apply Newton's 3rd law at connections

**Friction**
- Static: f_s ≤ μ_s N (impending motion: f_s = μ_s N)
- Kinetic: f_k = μ_k N (μ_k < μ_s typically)
- Belt friction: T_tight / T_slack = e^(μβ) where β is wrap angle in radians
- Wedge: self-locking when friction angle φ ≥ wedge half-angle
- Screw: self-locking when lead angle λ ≤ friction angle φ = arctan(μ)
- Typical μ_s values: steel-steel 0.6, rubber-concrete 0.8, teflon 0.04

### 1.2 Dynamics

**Kinematics — Rectilinear**
- v = ds/dt, a = dv/dt = v dv/ds
- Constant acceleration: v = v₀ + at, s = s₀ + v₀t + ½at², v² = v₀² + 2a(s - s₀)
- Variable acceleration: integrate or differentiate as needed

**Kinematics — Curvilinear**
- Normal-tangential (n-t): a_t = dv/dt (along path), a_n = v²/ρ (toward center of curvature)
- Polar (r-θ): v_r = ṙ, v_θ = rθ̇, a_r = r̈ - rθ̇², a_θ = rθ̈ + 2ṙθ̇
- Cylindrical (r-θ-z): adds v_z = ż, a_z = z̈

**Kinematics — Rigid Body**
- v_B = v_A + ω × r_{B/A}
- a_B = a_A + α × r_{B/A} + ω × (ω × r_{B/A})
- Instantaneous center of zero velocity (IC): pure rotation about IC at that instant
- Rolling without slip: v_center = Rω, a_center = Rα

**Newton's Laws**
- ΣF = ma (particle), ΣF = m·a_G (rigid body translation)
- ΣM_G = I_G · α (rigid body rotation about center of mass)
- ΣM_O = I_O · α (fixed-axis rotation about O)
- Parallel axis theorem: I_O = I_G + m·d²

**Work-Energy**
- T₁ + ΣU_{1→2} = T₂ where T = ½mv² (particle), T = ½mv_G² + ½I_Gω² (rigid body)
- Work: gravity W = -mgΔh, spring W = -½k(x₂² - x₁²), friction W = -f_k · d
- Conservation of energy (conservative systems): T₁ + V₁ = T₂ + V₂
- Power: P = F · v = τ · ω

**Impulse-Momentum**
- Linear: m·v₁ + ΣF·Δt = m·v₂
- Angular: I_G·ω₁ + ΣM_G·Δt = I_G·ω₂
- Impact: coefficient of restitution e = (v_B2 - v_A2)/(v_A1 - v_B1) along line of impact
- e = 1 perfectly elastic, e = 0 perfectly plastic
- Conservation of momentum when ΣF_ext = 0

### 1.3 Vibrations

**Free Undamped (SDOF)**
- m·ẍ + k·x = 0
- ω_n = √(k/m) [rad/s], f_n = ω_n/(2π) [Hz], T = 1/f_n
- x(t) = A·sin(ω_n·t + φ)

**Free Damped**
- m·ẍ + c·ẋ + k·x = 0
- Damping ratio: ζ = c/(2√(mk)) = c/c_cr
- c_cr = 2√(mk) = 2m·ω_n (critical damping)
- Underdamped (ζ < 1): x(t) = A·e^(-ζω_n·t)·sin(ω_d·t + φ), ω_d = ω_n√(1-ζ²)
- Critically damped (ζ = 1): x(t) = (C₁ + C₂t)·e^(-ω_n·t) — fastest return, no oscillation
- Overdamped (ζ > 1): two real exponential decays, no oscillation
- Logarithmic decrement: δ = ln(x_n/x_{n+1}) = 2πζ/√(1-ζ²)

**Forced Vibration (Harmonic)**
- m·ẍ + c·ẋ + k·x = F₀·sin(ωt)
- Steady-state amplitude: X = F₀/k / √[(1-r²)² + (2ζr)²] where r = ω/ω_n
- Phase lag: φ = arctan[2ζr/(1-r²)]
- Resonance: r ≈ 1 (peak near r = √(1-2ζ²) for displacement)
- Transmissibility: T_R = √[1+(2ζr)²] / √[(1-r²)²+(2ζr)²]
- Vibration isolation effective when r > √2

**Multi-DOF & Continuous Systems**
- [M]{ẍ} + [C]{ẋ} + [K]{x} = {F(t)}
- Eigenvalue problem: det([K] - ω²[M]) = 0 for natural frequencies
- Mode shapes: orthogonal eigenvectors
- Modal analysis: decouple equations using modal matrix
- Continuous: beams (Euler-Bernoulli), strings, plates — PDE solutions, infinite modes

---

## 2. Strength of Materials (Mechanics of Materials)

### 2.1 Stress & Strain

**Normal Stress & Strain**
- σ = F/A (axial), ε = ΔL/L₀
- Engineering vs. true: σ_true = σ_eng(1+ε_eng), ε_true = ln(1+ε_eng)
- Poisson's ratio: ν = -ε_lateral/ε_axial (typical: steel 0.3, rubber ~0.5, cork ~0)

**Shear Stress & Strain**
- τ = V/A (average direct shear), γ = shear deformation angle
- G = τ/γ = E/[2(1+ν)]

**Hooke's Law**
- 1D: σ = Eε
- 3D generalized: ε_x = [σ_x - ν(σ_y + σ_z)]/E (and cyclic permutations)
- Shear: τ_xy = G·γ_xy
- Bulk modulus: K = E/[3(1-2ν)]

**Thermal Stress**
- ε_thermal = α·ΔT
- If constrained: σ = -E·α·ΔT (compressive when heated if fully restrained)
- α typical: steel 12×10⁻⁶/°C, aluminum 23×10⁻⁶/°C, invar 1.2×10⁻⁶/°C

### 2.2 Mohr's Circle

- Center: C = (σ_x + σ_y)/2
- Radius: R = √[((σ_x - σ_y)/2)² + τ_xy²]
- Principal stresses: σ₁,₂ = C ± R
- Max shear: τ_max = R = (σ₁ - σ₂)/2
- Principal angle: tan(2θ_p) = 2τ_xy/(σ_x - σ_y)
- 3D: three Mohr's circles; absolute τ_max = (σ₁ - σ₃)/2

### 2.3 Beam Bending

**Internal Forces**
- V(x) = dM/dx, w(x) = -dV/dx (distributed load convention varies)
- Draw shear (V) and moment (M) diagrams: V jumps at point loads, M jumps at point moments
- Max moment typically where V = 0

**Bending Stress**
- σ = -My/I (flexure formula), max at extreme fiber: σ_max = Mc/I = M/S
- I = second moment of area (moment of inertia), S = I/c (section modulus)
- Composite beams: transformed section method (multiply width by modular ratio n = E₂/E₁)

**Shear Stress in Beams**
- τ = VQ/(Ib) where Q = first moment of area above cut, b = width at cut
- Max at neutral axis for rectangular section: τ_max = 3V/(2A)
- Shear flow: q = VQ/I (used in thin-walled sections, built-up beams)

**Beam Deflection**
- EI·y'' = M(x) (double integration method)
- Boundary conditions: pinned (y=0), fixed (y=0, y'=0), free end (M=0, V=0)
- Superposition: combine standard cases (cantilever + simply supported tables)
- Macaulay brackets / singularity functions for discontinuous loads
- Common: cantilever point load δ_max = PL³/(3EI), simply supported center load δ_max = PL³/(48EI)

### 2.4 Torsion

- τ = Tρ/J (circular shafts), τ_max = Tc/J
- J = πd⁴/32 (solid), J = π(d_o⁴ - d_i⁴)/32 (hollow)
- Angle of twist: φ = TL/(GJ)
- Power transmission: P = Tω = 2πnT/60 (n in RPM)
- Non-circular: use membrane analogy, thin-walled closed sections τ = T/(2At) where A = enclosed area

### 2.5 Buckling (Euler)

- P_cr = π²EI/(KL)² where KL = effective length
- K factors: pinned-pinned 1.0, fixed-free 2.0, fixed-pinned 0.7, fixed-fixed 0.5
- Slenderness ratio: λ = KL/r where r = √(I/A)
- Euler valid only for λ > λ_c (long columns); short columns use Johnson parabola or empirical
- λ_c = π√(2E/σ_y) — transition slenderness
- Eccentric loading: secant formula σ_max = P/A[1 + (ec/r²)sec(KL/(2r)√(P/(EA)))]

### 2.6 Fatigue

**S-N Curve (Wöhler)**
- Log-log plot: S_a vs N (cycles to failure)
- Endurance limit S_e (ferrous metals ~0.5 S_u for S_u < 1400 MPa; non-ferrous: no true endurance limit)
- Modified endurance limit: S_e' = k_a·k_b·k_c·k_d·k_e·S_e (surface, size, reliability, temperature, miscellaneous factors — Shigley)

**Goodman Diagram & Mean Stress Effects**
- Goodman (conservative, linear): S_a/S_e + S_m/S_u = 1
- Gerber (parabolic): S_a/S_e + (S_m/S_u)² = 1
- Soderberg (most conservative): S_a/S_e + S_m/S_y = 1
- Modified Goodman most widely used in practice
- Stress ratio: R = σ_min/σ_max (R = -1 fully reversed, R = 0 zero-to-max)

**Stress Concentration**
- K_t = σ_max/σ_nom (theoretical SCF from geometry: holes, fillets, notches)
- K_f = 1 + q(K_t - 1) where q = notch sensitivity (material/size dependent)
- Peterson's charts for K_t; q from Neuber or Peterson
- Fatigue notch factor K_f used in fatigue analysis, K_t in static (brittle materials)

### 2.7 Fracture Mechanics

**Griffith Energy Approach**
- Crack propagates when energy release rate G ≥ G_c = 2γ_s (surface energy)
- Modified for ductile materials: G_c = 2(γ_s + γ_p) where γ_p >> γ_s (plastic work dominates)

**Stress Intensity Factor (SIF)**
- K_I = Yσ√(πa) where Y = geometry factor, a = crack length
- Mode I (opening), Mode II (sliding), Mode III (tearing)
- Fracture criterion: K_I ≥ K_IC (plane strain fracture toughness)
- K_IC is material property; measured per ASTM E399
- Typical K_IC: mild steel ~50 MPa√m, aluminum 2024 ~26, glass ~0.7, CFRP ~30-45

**Fatigue Crack Growth**
- Paris law: da/dN = C(ΔK)^m where ΔK = K_max - K_min
- Three regions: threshold ΔK_th, stable growth (Paris regime), rapid fracture
- Remaining life: integrate Paris law from a_i to a_f

---

## 3. Thermodynamics

### 3.1 Fundamental Laws

**Zeroth Law**: Thermal equilibrium is transitive → defines temperature

**First Law (Energy Conservation)**
- Closed system: Q - W = ΔU (sign convention: Q in positive, W out positive — varies by text)
- Open system (SFEE): Q̇ - Ẇ = ṁ[Δh + Δ(V²/2) + gΔz] (steady-state)
- Enthalpy: h = u + Pv
- Specific heats: c_v = (∂u/∂T)_v, c_p = (∂h/∂T)_p, c_p - c_v = R (ideal gas)
- γ = c_p/c_v (air: γ = 1.4)

**Second Law**
- Clausius: Heat cannot spontaneously flow from cold to hot
- Kelvin-Planck: No heat engine can be 100% efficient
- Entropy: dS ≥ δQ/T (equality for reversible), S_gen ≥ 0 always
- Ideal gas entropy change: Δs = c_v·ln(T₂/T₁) + R·ln(v₂/v₁) = c_p·ln(T₂/T₁) - R·ln(P₂/P₁)
- Isentropic relations: T₂/T₁ = (P₂/P₁)^((γ-1)/γ) = (v₁/v₂)^(γ-1)

**Exergy (Availability)**
- ψ = (h - h₀) - T₀(s - s₀) + V²/2 + gz (flow exergy)
- Exergy destruction: X_dest = T₀·S_gen (Gouy-Stodola theorem)
- Second-law efficiency: η_II = exergy recovered / exergy supplied

### 3.2 Power Cycles

**Carnot Cycle** (theoretical upper bound)
- η_Carnot = 1 - T_L/T_H
- COP_refrigerator = T_L/(T_H - T_L)
- COP_heat_pump = T_H/(T_H - T_L) = COP_ref + 1

**Rankine Cycle** (steam power plants)
- 1→2 pump (isentropic), 2→3 boiler (isobaric), 3→4 turbine (isentropic), 4→1 condenser (isobaric)
- η = (h₃ - h₄) - (h₂ - h₁) / (h₃ - h₂) ≈ (w_turbine - w_pump)/q_in
- Improvements: reheat (avoid wet steam in turbine), regeneration (feedwater heaters: open/closed), superheat
- Supercritical Rankine: P_boiler > P_critical (22.1 MPa for water)

**Brayton Cycle** (gas turbines, jet engines)
- 1→2 compressor, 2→3 combustor, 3→4 turbine
- η = 1 - 1/r_p^((γ-1)/γ) where r_p = pressure ratio
- Improvements: intercooling, reheating, regeneration (recuperator)
- Back-work ratio high (~40-80%); not an issue for Rankine (~1-2%)
- Combined cycle (Brayton topping + Rankine bottoming): η > 60%

**Otto Cycle** (spark-ignition IC engines)
- Two isentropic + two isochoric processes
- η = 1 - 1/r^(γ-1) where r = compression ratio
- Typical r = 8-12 for gasoline; knock limits r

**Diesel Cycle** (compression-ignition)
- η = 1 - [1/(r^(γ-1))]·[(r_c^γ - 1)/(γ(r_c - 1))] where r_c = cutoff ratio
- Higher r (14-22) than Otto → higher η; r_c > 1 makes it slightly less efficient than Otto at same r

### 3.3 Psychrometrics

- Moist air = dry air + water vapor (ideal gas mixture)
- Humidity ratio: ω = 0.622·P_v/(P_atm - P_v) [kg water/kg dry air]
- Relative humidity: φ = P_v/P_sat(T)
- Dew point: T at which φ = 100% for given ω
- Wet-bulb temperature: adiabatic saturation temperature
- Psychrometric chart: T_db on x-axis, ω on y-axis, curves of φ, h, T_wb, v
- Processes: heating (horizontal right), cooling (horizontal left), humidification (up), dehumidification (down + left if below dew point)
- Cooling with dehumidification: cool below dew point → condensation → reheat if needed

### 3.4 Refrigeration

- Vapor-compression cycle: evaporator → compressor → condenser → expansion valve
- COP_cooling = Q_L/W_compressor = h₁-h₄ / h₂-h₁
- Refrigerants: R-134a (automotive, phasing out), R-410A (residential HVAC), R-32, R-290 (propane), CO₂ (R-744, transcritical)
- Absorption refrigeration: heat-driven (LiBr-H₂O, NH₃-H₂O), COP ~ 0.7-1.2

### 3.5 Combustion

- Stoichiometric air-fuel ratio: A/F_stoich (gasoline ~14.7:1, diesel ~14.5:1)
- Equivalence ratio: φ = (A/F)_stoich / (A/F)_actual; φ<1 lean, φ>1 rich
- Adiabatic flame temperature: energy balance with products at T_ad
- Lower/Higher heating value: LHV (water as vapor), HHV (water as liquid)
- Enthalpy of formation: h_f° (standard reference state 25°C, 1 atm)

---

## 4. Fluid Mechanics

### 4.1 Fundamentals

**Properties**
- Density ρ, viscosity μ (dynamic) and ν = μ/ρ (kinematic)
- Surface tension σ, bulk modulus K = -V(dP/dV)
- Newtonian fluid: τ = μ(du/dy); non-Newtonian: shear-thinning, shear-thickening, Bingham plastic

**Fluid Statics**
- P = P₀ + ρgh (hydrostatic pressure)
- Force on submerged surface: F = ρg·h_c·A, center of pressure: y_cp = y_c + I_xc/(y_c·A)
- Buoyancy: F_b = ρ_fluid·g·V_displaced (Archimedes)
- Manometry: ΣρgΔh through each fluid

### 4.2 Governing Equations

**Continuity**: ∂ρ/∂t + ∇·(ρV) = 0; incompressible steady: A₁V₁ = A₂V₂

**Navier-Stokes** (incompressible Newtonian):
- ρ(∂V/∂t + V·∇V) = -∇P + μ∇²V + ρg
- Nonlinear convective term V·∇V makes analytical solutions rare
- Exact solutions: Couette flow, Poiseuille flow, Stokes flow (creeping)

**Bernoulli** (inviscid, incompressible, steady, along streamline):
- P₁ + ½ρV₁² + ρgz₁ = P₂ + ½ρV₂² + ρgz₂
- Modified with losses: add h_L = fL/(D)·V²/(2g) + ΣK·V²/(2g) (Darcy-Weisbach)

**Reynolds Transport Theorem**: relates system (Lagrangian) to control volume (Eulerian)

### 4.3 Reynolds Number & Flow Regimes

- Re = ρVD/μ = VD/ν (inertia/viscous)
- Pipe: Re < 2300 laminar, 2300-4000 transition, > 4000 turbulent
- Flat plate: Re_x_critical ~ 5×10⁵
- Other key dimensionless: Froude (Fr), Mach (Ma), Weber (We), Strouhal (St)

### 4.4 Pipe Flow

**Laminar (Hagen-Poiseuille)**:
- V_avg = ΔP·D²/(32μL), f = 64/Re
- Parabolic velocity profile, Q = πD⁴ΔP/(128μL)

**Turbulent**:
- Moody chart: f = f(Re, ε/D) where ε = surface roughness
- Colebrook equation: 1/√f = -2.0 log(ε/D/3.7 + 2.51/(Re√f)) — implicit, iterate
- Swamee-Jain explicit approximation available
- Minor losses: K values for valves, elbows, tees, expansions, contractions

**Pipe Networks**
- Series: same Q, add head losses
- Parallel: same ΔP, flows sum
- Hardy-Cross method for complex networks

### 4.5 External Flow

**Boundary Layer**
- Laminar BL thickness: δ ~ 5x/√(Re_x) (Blasius)
- Turbulent BL: δ ~ 0.37x/(Re_x)^(1/5)
- Transition at Re_x ~ 5×10⁵
- Drag: C_D = F_D/(½ρV²A)
- Skin friction (viscous) + pressure drag (form drag)
- Sphere: C_D ~ 0.44 (turbulent), Stokes drag C_D = 24/Re (Re < 1)
- Streamlining reduces pressure drag but increases skin friction area

**Lift**
- C_L = F_L/(½ρV²A)
- Airfoils: C_L increases linearly with α until stall
- Kutta-Joukowski: L' = ρV∞Γ (circulation theory)
- Induced drag: C_Di = C_L²/(πeAR) where AR = b²/S, e = Oswald efficiency

### 4.6 Turbomachinery

- Pump: adds energy to fluid; turbine: extracts energy
- Affinity laws: Q ∝ N, H ∝ N², P ∝ N³ (N = rotational speed)
- Specific speed N_s = NQ^(1/2)/H^(3/4) determines pump type (centrifugal, mixed, axial)
- System curve (H vs Q) intersects pump curve at operating point
- NPSH: Net Positive Suction Head; NPSH_available > NPSH_required to avoid cavitation

### 4.7 CFD Basics

**Finite Volume Method (FVM)**
- Discretize domain into control volumes; integrate conservation equations over each CV
- Fluxes evaluated at cell faces; Gauss divergence theorem
- Schemes: upwind (stable, diffusive), central (2nd order, can oscillate), QUICK, TVD

**Turbulence Modeling (RANS)**
- Reynolds decomposition: u = ū + u', leads to Reynolds stress tensor ρu'ᵢu'ⱼ (closure problem)
- k-ε model: two-equation, k (TKE) and ε (dissipation rate); good for free shear, poor near walls without wall functions
- k-ω SST (Menter): blends k-ω (near wall) with k-ε (far field); excellent for adverse pressure gradients, separation; industry standard for external aero
- SA (Spalart-Allmaras): one-equation, designed for aerospace boundary layers
- LES: resolves large eddies, models small; computationally expensive (mesh ~ Re^(9/5))
- DNS: resolves all scales; only feasible for low Re research (mesh ~ Re³)

**Meshing**
- Structured (hex): efficient, high quality, hard to generate for complex geometry
- Unstructured (tet): automatic, flexible, more cells needed
- Polyhedral: good balance
- y+ requirement: wall-resolved y+ < 1 for k-ω SST; wall functions y+ ~ 30-300 for k-ε
- Inflation layers near walls for BL resolution

**Convergence**
- Residuals should drop 3-4 orders of magnitude minimum
- Monitor integrated quantities (forces, mass flow)
- Grid independence study: coarse → medium → fine, check solution change < threshold
- Richardson extrapolation for GCI (Grid Convergence Index)

---

## 5. Heat Transfer

### 5.1 Conduction

**Fourier's Law**: q = -k·dT/dx [W/m²], Q = -kA·dT/dx [W]
- Thermal conductivity k: copper 385, aluminum 237, steel 50, concrete 1.4, air 0.026 [W/m·K]

**Thermal Resistance**
- Plane wall: R = L/(kA)
- Cylindrical: R = ln(r₂/r₁)/(2πkL)
- Spherical: R = (1/r₁ - 1/r₂)/(4πk)
- Convection: R = 1/(hA)
- Series: R_total = ΣR_i; Parallel: 1/R_total = Σ(1/R_i)
- Q = ΔT/R_total (thermal-electrical analogy)

**Critical Radius of Insulation**
- Cylinder: r_cr = k_insulation/h; Sphere: r_cr = 2k/h
- Below r_cr, adding insulation increases heat loss (more area wins over more resistance)

**Transient Conduction**
- Biot number: Bi = hL_c/k_solid (L_c = V/A)
- Bi < 0.1: lumped system → T(t) = T∞ + (T_i - T∞)·e^(-t/τ), τ = ρVc/(hA)
- Bi ≥ 0.1: spatial variation matters → Heisler charts or series solution
- Fourier number: Fo = αt/L² where α = k/(ρc) [thermal diffusivity]

### 5.2 Convection

**Newton's Law of Cooling**: q = h(T_s - T∞)

**Forced Convection Correlations**
- External flat plate laminar: Nu_x = 0.332 Re_x^(1/2) Pr^(1/3) (local)
- External flat plate turbulent: Nu_x = 0.0296 Re_x^(4/5) Pr^(1/3)
- Cylinder in crossflow: Nu = C·Re^m·Pr^(1/3) (Churchill-Bernstein)
- Internal pipe laminar (fully developed): Nu = 3.66 (constant T_s), Nu = 4.36 (constant q)
- Internal pipe turbulent: Dittus-Boelter Nu = 0.023 Re^0.8 Pr^n (n=0.4 heating, 0.3 cooling)
- Gnielinski (more accurate): Nu = (f/8)(Re-1000)Pr / [1+12.7(f/8)^(1/2)(Pr^(2/3)-1)]

**Natural Convection**
- Rayleigh number: Ra = Gr·Pr = gβΔTL³/(να)
- Vertical plate: Nu = {0.825 + 0.387Ra^(1/6)/[1+(0.492/Pr)^(9/16)]^(8/27)}² (Churchill-Chu)
- Ra < 10⁹ laminar, Ra > 10⁹ turbulent
- Enclosures: correlations depend on aspect ratio and orientation

**Dimensionless Numbers**
- Re = VL/ν (inertia/viscous)
- Pr = ν/α = μc_p/k (momentum diffusivity/thermal diffusivity); air ~0.71, water ~7, oils 50-100k
- Nu = hL/k (convection/conduction)
- Gr = gβΔTL³/ν² (buoyancy/viscous)
- Pe = Re·Pr (advection/diffusion)

### 5.3 Radiation

**Stefan-Boltzmann**: E_b = σT⁴ where σ = 5.67×10⁻⁸ W/(m²·K⁴)

**Real Surfaces**
- Emissivity ε: ratio of actual emission to blackbody; ε = α (Kirchhoff's law at thermal equilibrium)
- q_emitted = εσT⁴
- Gray body assumption: ε independent of wavelength
- Typical ε: polished aluminum 0.04, oxidized steel 0.8, black paint 0.95, human skin 0.95

**View Factors**
- F_{ij} = fraction of radiation leaving i that hits j
- Reciprocity: A_i·F_{ij} = A_j·F_{ji}
- Summation rule: ΣF_{ij} = 1 for enclosure
- Common: parallel plates F₁₂ from charts; coaxial cylinders; perpendicular rectangles

**Radiation Exchange (Gray, Diffuse)**
- Radiosity: J = εσT⁴ + (1-ε)G (G = irradiation)
- Two-surface enclosure: Q₁₂ = σ(T₁⁴-T₂⁴) / [1-ε₁)/(ε₁A₁) + 1/(A₁F₁₂) + (1-ε₂)/(ε₂A₂)]
- Radiation shields: N shields reduce Q by factor ~1/(N+1)

### 5.4 Heat Exchangers

**LMTD Method**
- Q = UA·F·LMTD where F = correction factor (1.0 for counterflow/parallel, <1 for multi-pass)
- LMTD = (ΔT₁ - ΔT₂)/ln(ΔT₁/ΔT₂) — use counterflow ΔT definitions with F correction for multi-pass
- Counterflow: most effective (highest LMTD for given temperatures)

**NTU-ε Method** (when outlet temps unknown)
- NTU = UA/C_min where C = ṁc_p
- C_r = C_min/C_max
- ε = Q_actual/Q_max = Q/(C_min·(T_h,in - T_c,in))
- Counterflow: ε = [1 - exp(-NTU(1-C_r))] / [1 - C_r·exp(-NTU(1-C_r))]
- C_r = 0 (condenser/evaporator): ε = 1 - e^(-NTU)

**Types**: shell-and-tube, plate, finned-tube, compact, double-pipe, crossflow

**Overall Heat Transfer Coefficient**
- 1/(UA) = 1/(h_i·A_i) + R_fouling,i/A_i + ln(r_o/r_i)/(2πkL) + R_fouling,o/A_o + 1/(h_o·A_o)
- Fouling factors: add thermal resistance from deposits

### 5.5 Fins & Heat Sinks

- Fin efficiency: η_f = Q_fin/Q_fin,max (if entire fin at base temperature)
- Infinite fin: η = 1/√(mL)... actual: depends on tip condition (adiabatic, convection, specified T)
- m = √(hP/(kA_c)) where P = perimeter, A_c = cross-section area
- Fin effectiveness: ε_f = Q_with_fin/Q_without_fin; must be > 1 to justify fin (typically want > 2)
- Heat sink selection for electronics: R_θ = (T_junction - T_ambient)/Q; choose sink such that total R_θ < limit
- Thermal interface materials (TIM): thermal paste, pads, reduce contact resistance

---

## 6. Materials Science & Engineering

### 6.1 Crystal Structures

- **FCC** (Face-Centered Cubic): Cu, Al, Ni, Au, Ag, γ-Fe (austenite); 4 atoms/cell, APF 0.74, {111}<110> slip systems (12), very ductile
- **BCC** (Body-Centered Cubic): α-Fe (ferrite), Cr, Mo, W, V; 2 atoms/cell, APF 0.68, 48 slip systems but lower density → ductile-to-brittle transition
- **HCP** (Hexagonal Close-Packed): Ti, Mg, Zn, Co; 6 atoms/cell, APF 0.74, limited slip systems (basal plane) → less ductile, texture-dependent
- Miller indices: directions [uvw], planes (hkl), family <uvw>, {hkl}
- Defects: point (vacancy, interstitial, substitutional), line (edge/screw dislocations), planar (grain boundaries, stacking faults), volume (voids, precipitates)

### 6.2 Phase Diagrams (Fe-C)

- **Ferrite (α)**: BCC, soft, magnetic, max 0.022 wt% C at 727°C
- **Austenite (γ)**: FCC, non-magnetic, max 2.14 wt% C at 1147°C
- **Cementite (Fe₃C)**: orthorhombic, hard, brittle, 6.67 wt% C
- **Pearlite**: lamellar α + Fe₃C, forms at eutectoid (0.76 wt% C, 727°C)
- **Hypoeutectoid** (<0.76% C): proeutectoid ferrite + pearlite
- **Hypereutectoid** (>0.76% C): proeutectoid cementite + pearlite
- **Eutectic** (4.30% C, 1147°C): liquid → austenite + cementite (ledeburite)
- Cast iron: >2.14% C (gray, white, ductile, malleable)

### 6.3 TTT & CCT Diagrams

- **TTT** (Time-Temperature-Transformation): isothermal transformation from austenite
  - Nose of C-curve: fastest transformation (~ 540°C for plain carbon steel)
  - Above nose: coarse pearlite (slow cool); below nose: fine pearlite, then bainite
  - Below M_s (martensite start): diffusionless → martensite (BCT, very hard, brittle)
- **CCT** (Continuous Cooling Transformation): shifted right and down from TTT
  - Critical cooling rate: minimum rate to avoid pearlite/bainite → full martensite
  - Hardenability: depth to which martensite forms; Jominy end-quench test

### 6.4 Heat Treatment

- **Annealing**: heat above A₃ (or A₁), slow cool in furnace → soft, ductile, relieve stress
  - Process anneal: below A₁, for cold-worked parts
  - Full anneal: above A₃ (hypo) or A₁ (hyper), furnace cool
  - Normalizing: above A₃, air cool → finer pearlite than annealing, better toughness
- **Quenching**: rapid cooling from austenite → martensite
  - Media: water (fastest), oil, polymer, salt bath, air
  - Risk: distortion, cracking from thermal/transformation stresses
- **Tempering**: reheat martensite (150-650°C) → tempered martensite
  - Reduces hardness/brittleness, increases toughness
  - Temper embrittlement: avoid 250-400°C range for some steels
- **Case hardening**: carburizing, nitriding, carbonitriding — hard surface, tough core
- **Precipitation hardening (age hardening)**: solution treat → quench → age (Al alloys: 2xxx, 6xxx, 7xxx)
  - T6 temper: solution treated + artificially aged (peak hardness)

### 6.5 Engineering Alloys

**Steel Classification**
- AISI/SAE: 10xx plain carbon, 41xx Cr-Mo, 43xx Ni-Cr-Mo, 304/316 austenitic stainless
- Stainless: austenitic (304, 316 — non-magnetic, corrosion resistant), ferritic (430), martensitic (410, 440C), duplex (2205)
- Tool steels: H13 (hot work), D2 (cold work), M2 (HSS)
- HSLA: high strength low alloy, microalloyed (V, Nb, Ti)

**Aluminum Alloys**
- 1xxx: pure Al, electrical conductors
- 2xxx: Al-Cu (2024 — aircraft skin), heat treatable, poor corrosion
- 5xxx: Al-Mg (5052, 5083 — marine), work hardenable, weldable
- 6xxx: Al-Mg-Si (6061 — general structural), heat treatable, good weldability
- 7xxx: Al-Zn (7075 — aerospace), highest strength, poor weldability

**Titanium Alloys**
- α (CP Ti grades 1-4), α+β (Ti-6Al-4V — workhorse 60% of Ti market), β (Ti-5553)
- Ti-6Al-4V: σ_y ~ 880 MPa, excellent fatigue, biocompatible, poor machinability
- High strength-to-weight, corrosion resistant, expensive

### 6.6 Polymers

- **Thermoplastics**: melt/remelt — PE, PP, PET, PVC, ABS, PC, PEEK, nylon
  - Amorphous: transparent (PC, PMMA, PS), T_g defines softening
  - Semi-crystalline: opaque, T_m defines melting (PE, PP, nylon, PEEK)
- **Thermosets**: cross-linked, cannot remelt — epoxy, polyester, phenolic, silicone
- **Elastomers**: large elastic strain — natural rubber, silicone, EPDM, polyurethane
- Key properties: T_g (glass transition), creep, viscoelasticity, UV degradation, chemical resistance
- PEEK: highest-performance thermoplastic (T_g 143°C, T_m 343°C, excellent fatigue, chemical resistance)

### 6.7 Composites

- **CFRP** (Carbon Fiber Reinforced Polymer): specific strength 5-10× steel, aerospace/motorsport
  - Prepreg layup + autoclave (best quality), wet layup, resin infusion (VARTM), filament winding
  - Failure modes: fiber fracture, matrix cracking, delamination, fiber pullout
  - Ply orientation: [0/90/±45]_s quasi-isotropic; unidirectional for specific load paths
- **GFRP** (Glass Fiber): lower cost, good corrosion resistance, marine/construction
- **Aramid** (Kevlar): impact/ballistic resistance, poor compression
- **Rule of mixtures**: E_c = E_f·V_f + E_m·V_m (longitudinal), 1/E_c = V_f/E_f + V_m/E_m (transverse)
- Classical Lamination Theory (CLT): [A/B/D] stiffness matrices

### 6.8 Ceramics

- Ionic/covalent bonding: very hard, brittle, high T_melt, low thermal expansion
- Al₂O₃ (alumina), ZrO₂ (zirconia — toughened, dental), SiC, Si₃N₄, BN
- Applications: cutting tools, thermal barrier coatings, bearings, armor, electronics substrates
- Fracture toughness very low (1-5 MPa√m) — design to avoid tension

### 6.9 Material Selection — Ashby Charts

- Performance index: E/ρ (stiffness/weight), σ_y/ρ (strength/weight), K_IC (toughness)
- Log-log plots of material property pairs; isolines of performance index as selection guide
- Systematic process: translate → screen → rank → seek documentation
- CES EduPack / GRANTA for digital material selection

---

## 7. Manufacturing Processes

### 7.1 Machining (Material Removal)

**Turning** (lathe)
- Single-point tool removes material from rotating workpiece
- Parameters: cutting speed V = πDN, feed f [mm/rev], depth of cut d [mm]
- MRR = V·f·d [mm³/min]
- Tool life (Taylor): VT^n = C (n ~ 0.1-0.5 depending on tool material)

**Milling**
- Rotating multi-tooth cutter; workpiece fed linearly
- Face milling: cutter axis ⊥ surface; peripheral milling: axis ∥ surface
- Climb (down) milling preferred: better surface, less tool wear; conventional (up) milling for unstable setups
- MRR = w·d·f_t·z·N where w = width, f_t = feed per tooth, z = number of teeth

**Drilling**
- Twist drill most common; thrust force + torque
- Point angle: 118° general purpose, 135° for stainless/hard materials
- Peck drilling for deep holes (chip evacuation)

**Grinding**
- Abrasive machining; very tight tolerances (IT5-IT7), excellent surface finish (Ra < 0.4 μm)
- Wheel specification: abrasive-grain size-grade-structure-bond (e.g., A60-K-5-V)
- Dressing: restore wheel sharpness; truing: restore geometry
- Burn risk with excessive material removal rate

**Cutting Theory**
- Merchant's circle: relates cutting force, thrust force, friction, shear
- Chip types: continuous (ductile), discontinuous (brittle), built-up edge (BUE)
- Tool materials: HSS, carbide (WC-Co), cermet, ceramic, CBN, PCD — increasing hardness/speed, decreasing toughness
- Coolant functions: cooling, lubrication, chip evacuation

### 7.2 Casting

- **Sand casting**: versatile, low cost tooling, rough surface (Ra 12-25 μm), wide size range
- **Investment casting** (lost wax): excellent detail & surface, thin walls, aerospace/medical
- **Die casting**: high pressure into metal mold, high production rate, non-ferrous (Al, Zn, Mg)
- **Permanent mold**: gravity or low-pressure, better than sand, reusable metal mold
- Defects: shrinkage porosity, gas porosity, hot tears, misruns, cold shuts
- Risers feed shrinkage; gating system controls metal flow; Chvorinov's rule: t_solidification = C(V/A)²

### 7.3 Forging

- **Open die**: simple shapes, large parts, grain refinement
- **Closed die** (impression die): near-net shape, flash forms, better mechanical properties
- **Precision forging** (flashless): minimal machining, tight tolerances
- Advantages: superior mechanical properties (grain flow follows part shape), no porosity
- Hot forging (above recrystallization T), warm, cold (work hardening, better surface/tolerance)
- Forging force: F = K·σ_f·A (K = shape factor 3-8)

### 7.4 Sheet Metal

- **Shearing/Blanking/Punching**: clearance ~ 5-10% of thickness
- **Bending**: minimum bend radius depends on material ductility; springback compensation needed
  - Bend allowance: L = (π/180)·(R + K·t)·θ where K = bend factor (0.33-0.5)
  - V-die bending force: F = K·σ_u·L·t²/W (W = die opening)
- **Deep Drawing**: punch draws sheet into die cavity
  - Drawing ratio: D₀/D_punch < ~2.0 (first draw); redrawing for deeper cups
  - Blank holder force critical: too low → wrinkling; too high → fracture
  - Forming limit diagram (FLD): safe vs. failure strain combinations

### 7.5 Welding

- **MIG/GMAW**: wire-fed, gas shielded (Ar, CO₂, mix); versatile, easy to automate, good for production
- **TIG/GTAW**: tungsten electrode, manual filler; superior quality, any metal, slower, skilled operator needed
- **Laser welding**: deep penetration, narrow HAZ, high speed, good for automation
- **Friction stir welding (FSW)**: solid-state, rotating tool; excellent for Al, no fumes/spatter, butt/lap joints
- **Electron beam welding**: vacuum, very deep penetration, minimal distortion
- HAZ (Heat Affected Zone): microstructure altered by heat; may soften (age-hardened Al) or harden (carbon steel)
- Weld defects: porosity, incomplete fusion, undercut, slag inclusion, hot/cold cracking
- Pre-heat/post-weld heat treatment (PWHT) for thick sections, high-carbon steels
- Joint design: butt, lap, fillet, T-joint; weld symbols per AWS A2.4

### 7.6 Injection Molding

- Thermoplastic pellets → heated barrel → screw injection → mold cavity → cool → eject
- Cycle time: fill + pack + cool + eject (~15-60s typical)
- Gate types: edge, pin, sub, fan, valve (for hot runner)
- Defects: short shots, flash, sink marks, weld lines, warping, jetting
- Draft angle: 1-3° per side for easy ejection
- Wall thickness: uniform preferred (avoid thick-thin transitions → sink marks/warping)
- Material selection: ABS (general), PC (transparent, tough), PP (flexible, chemical resistant), nylon (strong, wear resistant), POM (gears)

### 7.7 Tolerancing — GD&T (ASME Y14.5) / ISO GPS

**Geometric Tolerances**
- Form: flatness, straightness, circularity, cylindricity (no datum needed)
- Orientation: perpendicularity, angularity, parallelism (datum required)
- Location: position, concentricity, symmetry (datum required)
- Runout: circular runout, total runout (datum required)
- Profile: profile of a line, profile of a surface

**Key Concepts**
- Feature control frame: geometric symbol | tolerance | modifiers | datum references
- MMC (Maximum Material Condition) Ⓜ: bonus tolerance when feature departs from MMC
- LMC (Least Material Condition) Ⓛ: ensures minimum wall thickness
- RFS (Regardless of Feature Size): default in ASME Y14.5-2009+
- True position: location tolerance as cylindrical zone (diameter), replaces ± for holes
- Datum reference frame: establishes coordinate system from physical features (A primary, B secondary, C tertiary)

**Process Capabilities**
- IT grades: IT01 (finest ~0.3 μm) to IT16 (coarsest ~1.3mm for 25mm nominal)
- Turning IT8-IT11, grinding IT5-IT7, EDM IT6-IT8, milling IT8-IT11
- C_p = (USL-LSL)/(6σ), C_pk = min[(USL-μ), (μ-LSL)]/(3σ); C_pk ≥ 1.33 typically required

---

## 8. 3D Printing / Additive Manufacturing

### 8.1 FDM (Fused Deposition Modeling / FFF)

**Process**
- Thermoplastic filament (1.75mm or 2.85mm) → heated nozzle → extruded layer by layer
- Nozzle sizes: 0.4mm standard, 0.2mm for detail, 0.6-0.8mm for speed
- Layer heights: 0.1-0.3mm typical (0.12-0.2 sweet spot for quality/speed)
- Bed temperature: PLA 50-60°C, PETG 70-80°C, ABS 100-110°C, Nylon 60-80°C

**Layer Adhesion**
- Inter-layer bond strength always weaker than in-plane → anisotropic parts
- Optimize: higher nozzle temp (to a point), wider extrusion, slower speed, enclosed chamber
- Z-axis strength typically 50-75% of XY strength

**Infill Patterns**
- Grid/Lines: fast, moderate strength
- Gyroid: excellent omnidirectional strength, good for flexible parts
- Cubic: good all-around
- Honeycomb: high strength-to-weight in compression
- Triangles: high shear strength
- Typical infill: 15-20% for prototypes, 40-60% for functional, 100% for maximum strength
- Perimeter walls (shells) contribute more to strength than infill — 3-4 walls often better than high infill

**Supports & Bridging**
- Overhangs > 45° typically need support (some materials/printers handle 60°+)
- Tree supports (Cura): less contact area, easier removal, but slower to generate
- Bridging: spans between two points without support; depends on cooling, speed, material
- Soluble supports: PVA (with PLA), HIPS (with ABS) — dual extruder required
- Design to minimize supports: orient part, add chamfers, split and glue

**Warping & Bed Adhesion**
- Warping: differential cooling causes corners to lift; worst with ABS, nylon
- Mitigation: heated bed, enclosure, brim (wider first layer), raft, adhesion aids (glue stick, PEI sheet, textured plate)
- First layer: slightly squished (elephant's foot acceptable vs. adhesion failure); Z-offset calibration critical
- Enclosure essential for ABS, beneficial for PETG/nylon; PLA better without (heat creep risk)

### 8.2 SLA/DLP (Stereolithography / Digital Light Processing)

**Process**
- UV light cures liquid photopolymer resin layer by layer
- SLA: single laser traces each layer (Formlabs Form series)
- DLP: projector cures entire layer at once (faster for dense parts)
- MSLA: LCD masking (Elegoo, Anycubic) — affordable, good resolution

**Resolution & Accuracy**
- XY: 25-85 μm (pixel/laser spot size dependent)
- Z (layer height): 25-100 μm
- Surface finish far superior to FDM — nearly injection-mold quality
- Dimensional accuracy ±0.1-0.2mm typical

**Post-Processing**
- Wash in IPA or proprietary solvent (remove uncured resin)
- UV post-cure (405nm) for final mechanical properties
- Support removal (flush cutters, sanding)
- Resins are brittle until post-cured; handle with gloves (uncured resin is toxic/sensitizing)

**Resin Types**
- Standard: rigid, brittle, general prototyping
- Tough/Durable: ABS-like properties, functional parts
- Flexible: rubber-like (Shore A 50-80)
- Castable: burns out cleanly for investment casting (jewelry)
- Dental/Medical: biocompatible, certified
- High-temp: HDT up to 200°C+

### 8.3 SLS (Selective Laser Sintering)

- Powder bed fusion: laser sinters polymer powder (PA12 nylon primary)
- No supports needed — unsintered powder supports part (major advantage)
- Isotropic mechanical properties (nearly)
- Surface: slightly grainy (Ra 10-15 μm), can be dyed or smoothed
- Typical materials: PA12, PA11, TPU, glass-filled nylon (PA12-GF)
- Excellent for functional prototypes, production parts, complex geometries (lattices, living hinges)
- Cost per part: higher than FDM, lower than SLA for batch production (nesting efficiency)

### 8.4 DMLS/SLM (Metal 3D Printing)

- Laser melts metal powder layer by layer (20-60 μm layers)
- Materials: Ti-6Al-4V, 316L SS, AlSi10Mg, Inconel 718/625, maraging steel, CoCr
- Support structures required (anchor to build plate, thermal management)
- Post-processing: stress relief, support removal, HIP (Hot Isostatic Pressing), machining critical surfaces
- Mechanical properties: can meet or exceed wrought after HIP
- Expensive: machine cost $500K+, powder $50-500/kg, slow build rates
- Applications: aerospace (topology-optimized brackets), medical implants (lattice structures for osseointegration), tooling (conformal cooling channels)

### 8.5 MJF (Multi Jet Fusion, HP)

- Inkjet deposits fusing and detailing agents onto powder bed; IR lamp fuses
- Fast: entire layer fused at once (vs. laser point-by-point in SLS)
- PA12, PA11, TPU, PA12-GB (glass bead filled)
- Good surface finish, consistent mechanical properties, fine detail
- Cost-effective for production quantities (100-10,000 parts)
- Dimensional accuracy ±0.2mm typical

### 8.6 Materials for FDM

| Material | Nozzle °C | Bed °C | Properties | Use Cases |
|----------|-----------|--------|------------|-----------|
| PLA | 190-220 | 50-60 | Easy print, stiff, brittle, biodegradable, poor heat resistance (60°C HDT) | Prototypes, decorative, low-stress |
| PETG | 220-250 | 70-80 | Good strength, flexible, chemical resistant, easy print, slight stringing | Functional parts, outdoor, food-safe possible |
| ABS | 230-260 | 100-110 | Tough, heat resistant (100°C), warps badly, fumes (needs enclosure) | Automotive, functional, post-process with acetone |
| Nylon (PA) | 240-270 | 60-80 | Very strong, flexible, fatigue resistant, absorbs moisture (dry before use!) | Gears, hinges, functional, wear parts |
| TPU | 220-240 | 40-60 | Flexible (Shore 85-95A), abrasion resistant, slow print, direct drive preferred | Gaskets, phone cases, wheels, grips |
| ASA | 240-260 | 90-110 | UV resistant (ABS alternative), outdoor use, similar printing challenges to ABS | Outdoor functional parts, automotive |
| PC | 260-310 | 100-120 | Excellent impact strength, high heat resistance (140°C), tough to print | Engineering, high-temp, optical |
| CF-Nylon | 250-280 | 70-80 | Stiff, strong, dimensionally stable, abrasive (need hardened nozzle!) | High-performance structural |

### 8.7 Design for AM (DfAM)

**General Principles**
- Minimum wall thickness: FDM 0.8-1.2mm (2-3 nozzle widths), SLA 0.5mm, SLS 0.7mm
- Minimum hole diameter: FDM ~2mm, SLA ~0.5mm, SLS ~1mm
- Avoid large flat surfaces on bed (warping); add ribs or orient at angle
- Self-supporting angles: >45° from horizontal (FDM), less critical for SLS (powder support)
- Internal channels: design for powder/resin removal (SLS/SLA: drain holes)
- Lattice/gyroid infill for lightweighting
- Topology optimization: ideal complement to AM (organic shapes impossible via subtractive)

**Tolerances & Fits**
- FDM: ±0.2-0.5mm typical; ±0.1mm achievable with calibration
- Press fits: typically 0.1-0.2mm interference (test — depends on printer calibration)
- Clearance fits: 0.2-0.4mm gap for easy assembly
- Holes print smaller than modeled (shrinkage, overextrusion): compensate +0.2mm diameter

### 8.8 Slicer Settings (Cura / PrusaSlicer)

**Critical Parameters**
- Layer height: balance quality vs. speed (mechanical strength relatively insensitive above 0.1mm)
- Line/extrusion width: typically 100-120% of nozzle diameter
- Print speed: PLA 40-80mm/s, PETG 30-50, ABS 40-60; first layer 50% speed
- Retraction: distance (FDM direct 0.5-2mm, Bowden 4-7mm), speed 25-50mm/s — reduces stringing
- Cooling: PLA max fan, PETG 30-50%, ABS minimal/no fan
- Flow rate: calibrate with single-wall cube; adjust ±2-5%
- Seam: aligned (visible line, less blobs), random (distributed, better for organic shapes)
- Ironing: smooths top surfaces (slight increase in time, big visual improvement)
- Adaptive layer height: thin layers for curves, thick for vertical walls — best of both worlds

---

## 9. CAD/CAM & Simulation

### 9.1 Parametric Modeling

**Software**
- **Fusion 360**: cloud CAD/CAM/CAE, integrated, free for personal; excellent for hobbyist/startup
- **SolidWorks**: industry standard (product design, mechanical); Windows only, expensive
- **Onshape**: browser-based, version control built-in, good for collaboration
- **CATIA**: aerospace/automotive (Dassault), surface modeling excellence
- **NX (Siemens)**: automotive/aerospace, integrated CAM, advanced surfacing
- **Creo (PTC)**: parametric modeling pioneer, strong in mechanism/simulation

**Best Practices**
- Fully constrain sketches (black lines, not blue in SW)
- Design intent: which dimensions drive the design? Reference geometry and equations
- Feature tree: logical order, use reference planes, avoid circular references
- Assembly: mates/constraints (coincident, concentric, parallel, distance, angle)
- Large assemblies: use configurations, simplified representations, lightweight mode
- File management: PDM/PLM systems (SolidWorks PDM, Teamcenter, Windchill)

**Surfacing**
- Boundary, loft, sweep, fill, ruled surfaces
- Continuity: G0 (positional), G1 (tangent), G2 (curvature), G3 (rate of change of curvature)
- Zebra stripes / curvature combs to evaluate surface quality
- Class A surfaces (automotive exterior): G2 minimum, often G3

### 9.2 FEA (Finite Element Analysis)

**Process**
1. Pre-processing: geometry cleanup (defeaturing), meshing, material properties, BCs, loads
2. Solving: assemble global stiffness matrix [K]{u}={F}, solve for displacements
3. Post-processing: stress, strain, displacement contour plots, reaction forces

**Element Types**
- 1D: beam, truss, spring
- 2D: triangle (constant strain, avoid if possible), quad (bilinear, preferred)
- 3D: tetrahedral (auto-mesh, less accurate per element), hexahedral (better accuracy, harder to mesh)
- Shell: thin structures (sheet metal, panels) — mid-surface extraction
- Higher-order elements (quadratic: tet10, hex20): much better accuracy, recommended

**Meshing**
- Mesh convergence study: refine mesh until results change < 5% (stress at critical location)
- Aspect ratio < 3:1, Jacobian > 0.5
- Mesh refinement at stress concentrations, fillets, contact regions
- h-refinement (smaller elements) vs. p-refinement (higher-order elements)

**Boundary Conditions**
- Fixed: all DOF constrained (over-constraining → artificially stiff)
- Symmetry: use when applicable (half/quarter model saves compute)
- Contact: bonded (welded), sliding, friction, no-penetration
- Saint-Venant's principle: stress distribution is accurate far from applied BC

**Linear vs. Nonlinear**
- Linear: small deformations, linear elastic material, no contact changes
- Nonlinear sources: material (plasticity, hyperelastic), geometric (large deflection), contact (changing BC)
- Nonlinear requires incremental solving (Newton-Raphson), much more expensive
- When to go nonlinear: >5% strain, yielding, buckling post-buckle, rubber, large rotation

**Modal Analysis**
- Extract natural frequencies and mode shapes: [K]{φ} = ω²[M]{φ}
- Pre-stressed modal: include effect of applied loads on stiffness
- Harmonic response: forced vibration frequency sweep

### 9.3 Topology Optimization

- Define design space, loads, BCs, constraints (mass fraction, displacement, stress)
- Algorithm removes material where stress is low → organic shapes
- SIMP (Solid Isotropic Material with Penalization) most common method
- Result needs interpretation: smoothing, manufacturing constraints (draw direction, symmetry, min member size)
- Ideal for AM (complex shapes achievable); for casting/milling add manufacturing constraints
- Software: Altair OptiStruct, ANSYS, Fusion 360, nTopology

---

## 10. Mechanisms & Machine Elements

### 10.1 Linkages

**Four-Bar Linkage** (most fundamental)
- Grashof criterion: s + l < p + q (s=shortest, l=longest) → at least one link fully rotates
- Crank-rocker: shortest link is crank (input), opposite link rocks
- Double-crank: shortest is frame → both adjacent links rotate fully
- Double-rocker: shortest is coupler → no full rotation
- Coupler curve: complex path traced by coupler point; useful for path generation

**Slider-Crank**
- Piston engines, pumps, compressors
- Displacement: x = r·cosθ + l·cos(arcsin(r·sinθ/l)) (exact)
- Quick-return: offset slider-crank gives different forward/return stroke times

### 10.2 Cams

- Cam profile generates desired follower motion
- Follower types: flat, roller, knife-edge; translating or oscillating
- Motion programs: dwell-rise-dwell-return; polynomial, cycloidal (zero jerk at transitions), modified trapezoid
- Pressure angle: angle between follower velocity and force; keep < 30° (translating), < 45° (oscillating)
- Cam manufacturing: CNC milling/grinding

### 10.3 Gears

**Types**
- **Spur**: parallel axes, simple, noisy at high speed; used in transmissions, clocks
- **Helical**: parallel axes, quieter (gradual engagement), axial thrust force; herringbone eliminates thrust
- **Bevel**: intersecting axes (straight, spiral, Zerol); differential, right-angle drives
- **Worm**: non-intersecting perpendicular axes; high ratio in single stage, self-locking possible (efficiency < 50%); μ = tan(λ) at self-lock
- **Planetary (epicyclic)**: compact, high ratio, coaxial I/O; automatic transmissions, robotic joints

**Gear Fundamentals**
- Module m = d/N (metric), diametral pitch P = N/d (imperial)
- Gear ratio: ω₂/ω₁ = N₁/N₂ = d₁/d₂
- Involute tooth profile: constant pressure angle (14.5° or 20° standard)
- Contact ratio > 1.2 for smooth operation
- Lewis equation (bending): σ = Ft/(bm·Y) where Y = Lewis form factor
- AGMA method: includes dynamic, overload, reliability, life factors
- Hertz contact stress for surface durability (pitting)

**Gear Trains**
- Simple: one gear per shaft
- Compound: multiple gears on shared shafts → multiply ratios
- Planetary: (ω_ring + R·ω_sun)/(1+R) = ω_carrier where R = N_ring/N_sun
- Use tabular method or formula for planetary gear analysis

### 10.4 Bearings

- **Ball bearings**: low friction, high speed, moderate radial + some axial load; deep groove most common
- **Roller bearings**: cylindrical (high radial), tapered (radial + axial), needle (compact radial), spherical (misalignment tolerance)
- **Plain/Journal bearings**: hydrodynamic lubrication, high load at low speed, very long life if oil supply maintained
  - Sommerfeld number: S = (r/c)²·(μN/P) — determines operating point
  - Minimum film thickness: must exceed surface roughness
- **Bearing life**: L₁₀ = (C/P)^p × 10⁶ revolutions (p=3 ball, p=10/3 roller)
  - C = dynamic load rating (catalog); P = equivalent dynamic load
  - Adjusted life: L_na = a₁·a₂·a₃·L₁₀ (reliability, material, lubrication factors)
- **Linear bearings**: guide rails + blocks; Thomson, THK, Hiwin; preload for rigidity

### 10.5 Springs

- Helical compression: F = kδ, k = Gd⁴/(8D³N_a) where d=wire dia, D=coil dia, N_a=active coils
- Wahl correction factor: K_w accounts for curvature and direct shear
- Shear stress: τ = K_w·8FD/(πd³)
- Buckling: spring can buckle if free length/D > ~4 (fixed-free)
- Extension springs: initial tension, hooks are stress concentrators
- Torsion springs: torque = kθ; stress is bending (not shear)
- Belleville (disc): high force in compact space, stackable in series/parallel
- Leaf springs: vehicle suspensions, simple construction

### 10.6 Fasteners

**Bolt Preload & Joint Analysis**
- Preload: F_i = T/(K·d) where T=torque, K=nut factor (~0.2 for dry steel), d=nominal diameter
- Joint stiffness: bolt kb and clamped members km
- External load sharing: bolt gets ΔF_b = C·P, members relieved by (1-C)·P where C = k_b/(k_b+k_m)
- Joint separation when: F_i - (1-C)·P ≤ 0 → FAILURE (loss of clamp)
- Fatigue: bolt sees alternating load ΔF_b = C·P; minimize C (stiff members, flexible bolt) → less bolt fatigue
- Proof load ~ 85-90% of yield; standard preload target: 75% of proof load
- Locking: nyloc nut, prevailing torque, Loctite, safety wire, nord-lock washers
- Grade markings: SAE Grade 5 (85 ksi proof), Grade 8 (120 ksi proof); metric 8.8, 10.9, 12.9

---

## 11. Robotics & Control

### 11.1 Kinematics

**Denavit-Hartenberg (DH) Parameters**
- Convention: 4 parameters per joint — a_i (link length), α_i (link twist), d_i (link offset), θ_i (joint angle)
- Homogeneous transformation: T_i = Rot_z(θ_i)·Trans_z(d_i)·Trans_x(a_i)·Rot_x(α_i)
- Forward kinematics: T_0n = T_01·T_12·...·T_{n-1,n} → end-effector pose from joint values

**Inverse Kinematics**
- Given desired end-effector pose → find joint values
- Analytical: closed-form solutions for 6-DOF with specific geometry (e.g., spherical wrist)
- Numerical: Jacobian-based iterative (Newton-Raphson), damped least squares (DLS)
- Singularities: Jacobian loses rank → loss of DOF, infinite joint velocities
- Redundant manipulator (>6 DOF): infinite IK solutions → use null-space for optimization

**Workspace**
- Reachable workspace: all points end-effector can reach (at least one orientation)
- Dexterous workspace: all points reachable with any orientation
- Workspace analysis critical for robot selection and cell layout

### 11.2 Dynamics

**Lagrangian Formulation**
- L = T - V (kinetic - potential energy)
- d/dt(∂L/∂q̇_i) - ∂L/∂q_i = τ_i (generalized forces/torques)
- Yields: M(q)q̈ + C(q,q̇)q̇ + G(q) = τ
- M: inertia matrix, C: Coriolis/centrifugal, G: gravity vector

**Newton-Euler (Recursive)**
- Forward recursion: velocities and accelerations from base to end-effector
- Backward recursion: forces and torques from end-effector to base
- More computationally efficient than Lagrangian for real-time control (O(n) vs O(n³))

### 11.3 Control

**PID Control**
- u(t) = K_p·e + K_i·∫e dt + K_d·de/dt
- P: proportional response (reduces error, can't eliminate steady-state error alone)
- I: eliminates steady-state error (can cause windup, oscillation)
- D: damping (reduces overshoot, sensitive to noise)
- Tuning: Ziegler-Nichols (ultimate gain method), Cohen-Coon, manual, auto-tune
- Anti-windup: clamp integrator or back-calculation

**Model Predictive Control (MPC)**
- Optimize control sequence over prediction horizon; apply first step; repeat
- Handles constraints explicitly (actuator limits, safety bounds)
- Requires model of system dynamics
- Computationally intensive but increasingly feasible (real-time solvers: OSQP, FORCES Pro)
- Used in: autonomous vehicles, process control, humanoid robots

**State-Space**
- ẋ = Ax + Bu, y = Cx + Du
- Controllability: rank[B, AB, A²B, ...] = n
- Observability: rank[C; CA; CA²; ...] = n
- Pole placement: K such that eigenvalues of (A-BK) at desired locations
- LQR: minimize J = ∫(x'Qx + u'Ru) dt; solve Riccati equation for optimal K
- Kalman filter: optimal state estimation under Gaussian noise

### 11.4 Actuators

- **DC motors**: brushed (simple), brushless (BLDC — efficient, durable, requires ESC)
- **Stepper motors**: open-loop positioning, low speed, holding torque; 3D printers, CNC
- **Servo motors**: closed-loop (encoder + controller), precise position/velocity control
- **Harmonic drives**: high gear ratio (50-320:1) in compact package, zero backlash; robotics joints
- **Linear actuators**: ball screw, lead screw, belt drive, pneumatic cylinder, voice coil
- **Pneumatic**: fast, compliant, binary force; grippers, soft robotics
- **Hydraulic**: very high force density; heavy machinery, aircraft flight controls

### 11.5 Motion Planning

- **Configuration space (C-space)**: represents robot state as point; obstacles map to C-space obstacles
- **RRT (Rapidly-exploring Random Trees)**: probabilistic, grows tree toward random samples; good for high-DOF
- **RRT***: asymptotically optimal variant (rewires tree for shorter paths)
- **A***: graph-based, optimal for discrete search; uses heuristic h(n)
- **PRM (Probabilistic Roadmap)**: pre-compute graph in C-space; query for path
- **Potential fields**: attractive (goal) + repulsive (obstacles); simple, can get stuck in local minima
- **Trajectory optimization**: convert to NLP, optimize smoothness/time/energy subject to dynamics and collision constraints

---

## 12. HVAC (Heating, Ventilation, Air Conditioning)

### 12.1 Psychrometric Chart & Processes

- Already covered in Thermo §3.3; in HVAC context:
- Sensible Heat Ratio (SHR) = Q_sensible / Q_total; determines coil process line slope
- Apparatus Dew Point (ADP): where process line intersects saturation curve
- Bypass factor: BF = (T_leaving - T_ADP)/(T_entering - T_ADP)

### 12.2 Cooling Load Calculation

**Methods**
- CLTD/CLF (simplified), RTS (Radiant Time Series — ASHRAE recommended), HBM (Heat Balance Method — most rigorous)
- Components: conduction through walls/roof/windows, solar gain, infiltration, internal gains (people, lights, equipment)
- People: ~75W sensible + ~55W latent per sedentary person (ASHRAE Fundamentals)
- Lighting: 100% of wattage becomes cooling load (convective + radiative with time delay)
- Equipment: nameplate × diversity factor × use factor
- Peak vs. block load; time lag due to thermal mass

**Design Conditions**
- ASHRAE design day: 0.4%, 1%, 2% annual exceedance (outdoor conditions)
- Indoor: typically 24°C, 50% RH (comfort zone per ASHRAE 55)

### 12.3 Ductwork Design

**Methods**
- Equal friction: same pressure drop per unit length in all ducts (most common for low-velocity)
- Static regain: size ducts to maintain static pressure at each branch takeoff
- Velocity: limit for noise — main ducts 6-8 m/s, branches 3-5 m/s (commercial)

**Components**
- Supply ducts, return ducts, exhaust
- Fittings: elbows (with turning vanes for rectangular), tees, transitions, dampers
- Fitting losses: C_o coefficient × ½ρV² (ASHRAE Duct Fitting Database)
- Fan selection: system resistance curve (ΔP vs. Q) intersects fan curve

### 12.4 Air Handling Units (AHU)

- Components: filter → heating coil → cooling coil → humidifier → fan → supply
- Economizer: use outdoor air for free cooling when T_outdoor < T_return
- VAV (Variable Air Volume): modulate airflow to zones; energy efficient vs. CAV
- Mixed air: T_mixed = (T_outdoor·%OA + T_return·%RA); minimum OA per ASHRAE 62.1
- Enthalpy wheel / total energy recovery: transfer heat + moisture between exhaust and intake

### 12.5 VRF (Variable Refrigerant Flow)

- Inverter-driven compressor modulates capacity (10-100%)
- One outdoor unit serves multiple indoor units via refrigerant piping
- 2-pipe (cooling or heating) vs. 3-pipe (simultaneous cooling/heating with heat recovery)
- Advantages: zonal control, high efficiency (COP 3-5+), compact, quiet
- Limitations: refrigerant charge limits, leak detection required, specialized installation

### 12.6 Heat Pumps

- Air-source (ASHP): COP 2.5-4.5, drops in extreme cold (-15°C+); defrost cycle needed
- Ground-source (GSHP): COP 3.5-5.5, stable ground temp (~10-15°C), high install cost
- Water-source: uses lake/river/well water
- Hybrid: heat pump + gas boiler for extreme cold (bivalent point ~-5 to -10°C)
- Refrigerant: R-410A transitioning to R-32 (lower GWP), R-290 (propane, natural refrigerant)
- Cold climate heat pumps: Mitsubishi Hyper-Heating, Daikin Altherma — rated to -25°C

### 12.7 Energy Recovery

- Sensible heat recovery: plate HX, heat pipe, run-around coil
- Total energy recovery: enthalpy wheel (rotary), membrane plate, twin-tower
- Effectiveness: 50-85% typical; code may require ERV when exhaust > threshold (ASHRAE 90.1)
- CO₂-based DCV (Demand Controlled Ventilation): modulate OA based on occupancy

### 12.8 IAQ Standards

**ASHRAE 62.1 (Commercial)**
- Ventilation Rate Procedure: outdoor air = R_p × people + R_a × area
- Office: 5 cfm/person + 0.06 cfm/ft²
- System ventilation efficiency: multiple-zone correction (E_v)
- Minimum filtration: MERV 8 minimum, MERV 13 recommended (post-COVID)

**ASHRAE 62.2 (Residential)**
- Whole-building ventilation: 0.01A_floor + 7.5(N_br + 1) cfm (A in ft², N_br = bedrooms)
- Local exhaust: kitchen 100 cfm, bathroom 50 cfm

**Comfort (ASHRAE 55)**
- PMV/PPD model (Fanger): predicted mean vote based on metabolic rate, clothing, air temp, radiant temp, air speed, humidity
- Adaptive model: naturally ventilated buildings, comfort temp tracks outdoor running mean
- Draft: air speed > 0.2 m/s at ankle level causes discomfort

---

## 13. Key Textbooks & References

| Subject | Primary Text | Author(s) | Notes |
|---------|-------------|-----------|-------|
| Machine Design | Shigley's Mechanical Engineering Design | Budynas, Nisbett | THE standard; fatigue, gears, bearings, shafts, fasteners |
| Heat Transfer | Fundamentals of Heat and Mass Transfer | Incropera, DeWitt, Bergman, Lavine | Comprehensive; excellent correlations and property tables |
| Thermodynamics | Thermodynamics: An Engineering Approach | Çengel, Boles | Clear exposition; property tables included |
| Fluid Mechanics | Fluid Mechanics: Fundamentals and Applications | Çengel, Cimbala | Accessible; good problem sets |
| Statics | Engineering Mechanics: Statics | Hibbeler | Standard undergraduate; clear FBD methodology |
| Dynamics | Engineering Mechanics: Dynamics | Hibbeler | Kinematics, kinetics, work-energy, impulse-momentum |
| Materials Science | Materials Science and Engineering | Callister, Rethwisch | Crystal structure through applications; Fe-C diagram reference |
| Manufacturing | Fundamentals of Modern Manufacturing | Groover | Comprehensive: machining, casting, forming, welding, AM |
| Control Systems | Control Systems Engineering | Nise | Root locus, Bode, state-space; good for ME students |
| Vibrations | Mechanical Vibrations | Rao (S.S.) | SDOF through continuous systems; modal analysis |
| FEA | A First Course in Finite Elements | Fish, Belytschko | Theory + practical; good for understanding the math |
| Robotics | Introduction to Robotics | Craig (John J.) | DH convention, dynamics, control; standard robotics text |
| HVAC | ASHRAE Handbook (Fundamentals) | ASHRAE | THE reference for HVAC design data |

**Additional PhD-Level References**
- Continuum Mechanics: Malvern, Gurtin
- Nonlinear FEA: Bathe (Finite Element Procedures), Belytschko (Nonlinear Finite Elements)
- Turbulence: Pope (Turbulent Flows)
- Composites: Jones (Mechanics of Composite Materials), Daniel & Ishai
- Fracture Mechanics: Anderson (Fracture Mechanics: Fundamentals and Applications)
- Advanced Dynamics: Greenwood (Principles of Dynamics), Goldstein (Classical Mechanics)
- Advanced Thermo: Bejan (Advanced Engineering Thermodynamics)

---

## Quick Reference: Common Constants & Conversions

| Constant | Value |
|----------|-------|
| g (gravity) | 9.81 m/s² |
| σ (Stefan-Boltzmann) | 5.67×10⁻⁸ W/(m²·K⁴) |
| R (universal gas) | 8.314 J/(mol·K) |
| R_air | 287 J/(kg·K) |
| 1 atm | 101.325 kPa = 14.696 psi |
| 1 HP | 745.7 W |
| 1 BTU | 1055 J |
| 1 inch | 25.4 mm |
| 1 lbf | 4.448 N |
| Water ρ | 1000 kg/m³ at 4°C |
| Water c_p | 4.18 kJ/(kg·K) |
| Air ρ | 1.225 kg/m³ at STP |
| Air c_p | 1.005 kJ/(kg·K) |
| Steel E | ~200 GPa |
| Aluminum E | ~70 GPa |
| Steel ρ | ~7850 kg/m³ |
| Aluminum ρ | ~2700 kg/m³ |
