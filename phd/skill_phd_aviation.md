---
name: Top 10 University PhD-Level Aviation Theory Knowledge
description: Top 10 uni PhD — aerodynamics, performance, navigation, meteorology, human factors, A350 systems, regulations
type: feedback
---

# Top 10 University PhD-Level Aviation Theory Knowledge Base

**Curriculum internalized from:** MIT, Stanford, Cranfield, Embry-Riddle, Caltech, Georgia Tech, TU Delft, University of Michigan, Imperial College London, UNSW Sydney

Comprehensive reference for answering aviation questions at ATPL/PhD level. Cross-reference with CX manuals (FCOM/FCTM/OMA) per `skill_cx_manual_kb.md`.

---

## 1. AERODYNAMICS

### 1.1 Fundamental Equations

**Navier-Stokes Equations** — govern viscous fluid flow. For incompressible Newtonian fluid:

```
rho * (du/dt + u . nabla(u)) = -nabla(p) + mu * nabla^2(u) + rho * g
```

- Left side: inertial forces (local acceleration + convective acceleration)
- Right side: pressure gradient + viscous diffusion + body forces
- Reynolds number Re = rho * V * L / mu determines flow regime
- No general closed-form solution exists (Millennium Prize problem)
- CFD discretises these via FDM/FVM/FEM; turbulence modelled by RANS, LES, or DNS

**Euler Equations** — inviscid subset (mu = 0). Useful for flow away from surfaces.

**Bernoulli's Equation** — further simplification for steady, incompressible, irrotational flow along a streamline:
```
p + 0.5 * rho * V^2 + rho * g * h = constant
```

**Circulation Theory (Kutta-Joukowski):**
```
L' = rho * V_inf * Gamma   (lift per unit span)
```
- Kutta condition: flow leaves trailing edge smoothly, fixes circulation
- Starting vortex shed to satisfy Kelvin's theorem (conservation of circulation)

### 1.2 Boundary Layer Theory

**Prandtl's Boundary Layer (1904):**
- Thin region near surface where viscous effects dominate
- Velocity changes from zero (no-slip) to freestream over boundary layer thickness delta
- Displacement thickness delta* — effective thickening of body seen by inviscid flow
- Momentum thickness theta — momentum deficit measure
- Shape factor H = delta*/theta (laminar ~2.6, turbulent ~1.3-1.4)

**Laminar Boundary Layer:**
- Blasius solution: delta ~ 5x / sqrt(Re_x)
- Lower skin friction: Cf ~ 0.664 / sqrt(Re_x)
- Susceptible to adverse pressure gradient separation

**Turbulent Boundary Layer:**
- Higher skin friction: Cf ~ 0.027 / Re_x^(1/7)
- Fuller velocity profile, more momentum near wall
- More resistant to separation (critical for stall recovery)
- Turbulent mixing via Reynolds stresses: -rho * u'v'

**Laminar-Turbulent Transition:**
- Natural transition: Tollmien-Schlichting waves amplify → turbulent spots → fully turbulent
- Critical Re_x ~ 5 x 10^5 for flat plate (much lower with adverse pressure gradient, roughness, noise)
- e^N method: transition when amplification factor reaches N ~ 9
- Natural Laminar Flow (NLF) airfoils: favorable pressure gradient maintained over long chord %
- A350 wing designed with some NLF sections for drag reduction

**Separation:**
- Occurs when dp/dx > 0 (adverse pressure gradient) exceeds boundary layer momentum
- du/dy|wall = 0 at separation point
- Laminar separation bubble: laminar BL separates, transitions, reattaches as turbulent
- Vortex generators energize BL to delay separation

### 1.3 Compressible Flow

**Speed of Sound:**
```
a = sqrt(gamma * R * T)    (gamma = 1.4 for air, R = 287 J/kg.K)
```
At FL350, T ~ 218.8K → a ~ 296 m/s (~575 kt TAS)

**Mach Number Regimes:**
- Subsonic: M < 0.75 (no shocks anywhere)
- Transonic: 0.75 < M < 1.2 (mixed sub/supersonic regions)
- Supersonic: 1.2 < M < 5
- Hypersonic: M > 5

**Critical Mach Number (Mcrit):**
- Freestream Mach at which local flow first reaches M = 1.0 (typically on upper wing surface)
- A350: Mcrit ~ 0.82-0.84 depending on CL

**Drag Divergence Mach (Mdd):**
- Mach at which Cd rises sharply (dCd/dM = 0.1 by Korn criterion)
- Defines practical cruise speed limit
- A350 Mdd ~ 0.85-0.86

**Transonic Flow Features:**
- Normal shock on upper surface terminates supersonic pocket
- Shock-boundary layer interaction: thickens BL, can cause shock-induced separation
- Lambda shock foot structure in strong interactions
- Supercritical airfoil (Whitcomb): flat upper surface delays shock, aft camber recovers lift
- Area rule (Whitcomb): smooth cross-sectional area distribution minimizes wave drag

**Mach Tuck:**
- Nose-down pitch tendency as Mach increases in transonic regime
- Cause: aft movement of center of pressure as shock moves rearward on wing
- Also: shock-induced separation reduces downwash on tailplane
- A350: Mach trim function automatically compensates (transparent to pilot)
- In manual/degraded law: pilot must actively trim nose-up

**Supersonic Considerations:**
- Oblique shocks: turn flow, weaker than normal shocks
- Expansion fans (Prandtl-Meyer): turn flow, isentropic
- Wave drag: unavoidable in supersonic flight
- Not relevant to A350 normal ops but relevant to understanding overspeed scenarios

### 1.4 Swept Wing Aerodynamics

**Sweep Theory:**
- Only component of velocity perpendicular to leading edge affects pressure distribution
- Effective Mach: M_eff = M * cos(Lambda)
- Increases Mcrit by factor ~ 1/cos(Lambda)
- A350 wing sweep: ~31.9 degrees (quarter-chord)

**Sweep Effects:**
- Reduced lift curve slope: CL_alpha_swept = CL_alpha_2D * cos(Lambda) / (1 + ...)
- Tip stall tendency: spanwise flow along swept wing thickens tip BL
- Pitch-up at stall: loss of lift outboard (aft of CG) → nose-up moment
- Remedies: washout (geometric twist), vortex generators, leading edge devices, wing fences

**Spanwise Flow:**
- Pressure gradient drives BL flow from root to tip on upper surface
- Thickens outboard BL, promotes tip stall
- On lower surface: flow drifts inboard

### 1.5 Dutch Roll

- Coupled yaw-roll oscillation, characteristic of swept-wing aircraft
- Mechanism: sideslip → differential sweep effect → rolling moment + weathercock → overshoot → opposite sideslip
- Higher sweep and lower directional stability (Cn_beta) worsen Dutch roll
- Damped by yaw damper (essential for swept-wing jets)
- A350: dual yaw dampers, continuously active; failure annunciated, reduced passenger comfort
- Natural frequency typically 0.3-1.0 Hz, period 1-3 seconds
- Pilot technique if no yaw damper: rudder inputs in phase with yaw to damp

**Other Lateral-Directional Modes:**
- Spiral mode: slow divergence/convergence in bank (usually slightly unstable)
- Roll subsidence: pure roll damping (always stable, fast)

### 1.6 High-Lift Devices

**Trailing Edge Flaps:**
- Plain flap: hinged portion, moderate CL increase
- Split flap: lower surface deflects, high drag
- Slotted flap: gap allows high-energy air to BL upper surface, delays separation
- Fowler flap: translates aft AND deflects → increases chord AND camber
- Double/triple slotted Fowler: highest CL_max (~3.0+)
- A350: single-slotted Fowler flaps (adaptive dropped-hinge), simpler than A380 but effective with droop nose

**Leading Edge Devices:**
- Fixed slot: permanent gap, always energizes BL (drag penalty)
- Slat (movable): extends forward and down, creates slot
  - Increases chord, re-energizes upper surface BL
  - Delays stall to higher alpha by ~8-10 degrees
  - A350: full-span slats
- Krueger flap: hinged panel on lower leading edge, swings forward
  - Used on A380 inboard, not on A350 (A350 uses slats throughout)
  - Simpler than slats but less effective at high alpha

**A350 High-Lift Configuration:**
- CONF 0: clean (slats/flaps retracted)
- CONF 1: slats extended (1+F adds flaps to intermediate)
- CONF 1+F: slats + flaps position 1
- CONF 2: slats + flaps position 2 (typical takeoff)
- CONF 3: slats + flaps position 3 (typical landing)
- CONF FULL: maximum extension (steepest approach, highest drag)

### 1.7 Ground Effect

- Significant below ~1 wingspan altitude (b/2 rule of thumb, strongest below b/4)
- Reduced induced drag: wingtip vortices constrained by ground → increased effective aspect ratio
- Reduced downwash → increased effective alpha → more lift at same alpha
- Nose-down pitch change (reduced downwash on tail increases tail download)
- Effects on landing: float tendency, delayed deceleration
- Effects on takeoff: aircraft may become airborne below free-air Vs but unable to climb out of ground effect
- Screen height: 35ft (dry), 15ft (wet/contaminated) for takeoff performance certification

### 1.8 Windshear Recovery

**Types:**
- Headwind shear (increasing then decreasing headwind): initial performance increase then degradation
- Tailwind shear: sudden performance loss (most dangerous on approach)
- Downdraft/microburst: loss of altitude and airspeed simultaneously
- Combined: microburst typically has all components

**Microburst Escape Maneuver (A350 FCTM):**
1. TOGA thrust (call "TOGA")
2. Rotate toward 17.5 degrees pitch (SRS if available)
3. Follow SRS/FD commands if available
4. Do NOT change configuration (no flap retraction until safe)
5. Do NOT attempt to maintain altitude at expense of speed
6. If stick shaker: maintain pitch, do not push nose down
7. Alpha floor provides protection in normal law
8. If ground contact imminent: wings level, slight nose-up

**Predictive Windshear Detection:**
- A350: PWS (Predictive Windshear System) uses weather radar
- Alerts 10-60 seconds ahead: amber caution (MONITOR) → red warning (GO AROUND / WINDSHEAR AHEAD)
- Below 1500ft RA on approach / below 800ft RA on takeoff

**Reactive Windshear Detection:**
- FAC computes wind variations (airspeed vs groundspeed delta)
- Alert when energy change rate exceeds threshold
- "WINDSHEAR" red warning on PFD

---

## 2. PERFORMANCE

### 2.1 Thrust Ratings

**TOGA (Takeoff/Go-Around):**
- Maximum certified thrust
- Time limited: 5 minutes (10 min for go-around per some authorities)
- Used when maximum performance required
- A350 Trent XWB-84: ~84,000 lbf (374 kN) per engine at sea level ISA

**FLEX (Flexible/Assumed Temperature) Takeoff:**
- Reduced thrust takeoff using assumed temperature method
- Engine "thinks" it's hotter → delivers less thrust
- Minimum FLEX temp: actual OAT + some minimum margin
- Maximum FLEX temp: limited by V-speeds, runway length, obstacle clearance, VMCG
- Benefits: reduced engine wear, lower maintenance costs, noise reduction
- FLEX thrust typically 10-25% below TOGA
- NOT permitted on contaminated runways (operator-dependent)

**MCT (Maximum Continuous Thrust):**
- Maximum thrust for unlimited duration
- Used after engine failure in climb/cruise
- Typically ~90% of TOGA
- A350: automatically set after TOGA timeout or manually selected

**CLB (Climb Thrust):**
- Optimized for normal climb
- Typically ~85-90% of MCT

**CRZ (Cruise Thrust):**
- Optimized for level flight efficiency
- Varies with cost index, altitude, weight

### 2.2 V-Speeds

**V1 — Takeoff Decision Speed:**
- Maximum speed at which takeoff can be rejected and stop within remaining runway
- Minimum speed at which takeoff can be continued after engine failure and achieve required climb
- V1 >= VMCG and V1 >= V1_MCG (to maintain directional control)
- V1 <= VR (always)
- V1 <= VMBE (maximum brake energy speed)
- "At or above V1, the takeoff MUST be continued"
- Determined by: runway length, slope, wind, weight, temperature, pressure altitude, runway condition

**VR — Rotation Speed:**
- Speed at which pilot initiates rotation (3 deg/sec pitch rate)
- VR >= V1
- VR >= 1.05 VMCA (ensures controllability after rotation with engine failure)
- VR allows reaching V2 by screen height (35ft) with one engine inoperative
- Must provide adequate rotation rate considering CG position

**V2 — Takeoff Safety Speed:**
- Minimum speed to be maintained at screen height after engine failure
- V2 >= 1.13 VS1G (in takeoff configuration) or V2 >= 1.08 VS1G for fly-by-wire with alpha protection
- V2 >= 1.10 VMCA
- Used as target speed for initial climb after engine failure
- V2 + 10 kt typical target for all-engine initial climb

**VMCA — Minimum Control Speed (Air):**
- Minimum speed for directional control with one engine inoperative, critical engine
- Max 5 degrees bank toward operative engine
- Factors: thrust asymmetry, rudder authority, bank angle
- Decreases with altitude (thrust decreases)
- Certified at sea level, TOGA, most adverse conditions

**VMCG — Minimum Control Speed (Ground):**
- Minimum speed for directional control on ground, engine failure
- Using NWS (nose wheel steering) and rudder only, NO differential braking
- Lateral deviation <= 30 ft from centerline
- V1 >= VMCG always

**VLS — Lowest Selectable Speed:**
- Airbus-specific: lowest speed the pilot should select in normal operations
- Approximately 1.23 VS1G in clean, 1.23 VS1G in config (corrected for Mach)
- Displayed as top of amber strip on PFD speed scale
- In normal law: if speed decays below VLS, alpha protection intervenes

**VFE — Maximum Flap Extended Speed:**
- Maximum speed for each flap/slat configuration
- Exceeding → structural damage risk
- A350 typical values (approximate):
  - CONF 1: 250 kt (VFE NEXT shown on PFD for planning)
  - CONF 2: 220 kt
  - CONF 3: 210 kt
  - CONF FULL: 190 kt

**Other Critical V-Speeds:**
- VS1G: stall speed at 1G (reference for FBW calculations)
- VSW: stall warning speed
- VFE NEXT: max speed for next flap config (displayed green on A350 PFD)
- VAPP: approach speed = VLS + wind correction (max 1/3 headwind + full gust, limited)
- VLS (managed): target speed on approach (auto-calculated)
- VMO/MMO: 340 kt / M0.89 for A350 (never exceed in normal ops)
- VLE: max speed landing gear extended (~280 kt typical)
- VLO: max speed gear operating (extend ~250 kt, retract ~220 kt typical)
- Green Dot: best L/D speed clean configuration (single engine ops reference)

### 2.3 Takeoff Performance

**Takeoff Distance Definitions:**
- TODR (Takeoff Distance Required): distance to reach 35ft screen height (or 15ft wet)
- TODA (Takeoff Distance Available): TORA + clearway (max 50% of TORA)
- TORR (Takeoff Run Required): distance to liftoff point + 1/2 of airborne distance to 35ft
- TORA (Takeoff Run Available): physical runway length
- ASDR (Accelerate-Stop Distance Required): from brake release to full stop after V1 reject
- ASDA (Accelerate-Stop Distance Available): TORA + stopway

**Balanced Field Length:**
- TODR = ASDR at a specific V1 → "balanced V1"
- Maximizes allowable takeoff weight for given runway
- Unbalanced field: V1 adjusted if clearway/stopway different lengths

**Contaminated Runway:**
- Standing water > 3mm, slush, snow, ice
- Increased rolling resistance on acceleration
- Decreased braking action on deceleration (ASDR increases dramatically)
- Reduced screen height: 15ft instead of 35ft
- V1 may be substantially reduced
- FLEX thrust may be prohibited (operator-specific)
- Contaminant drag: impingement drag + displacement drag + spray drag
- Performance penalties from manufacturer: AFM or OPT (Onboard Performance Tool)

**Runway Analysis Factors:**
- Pressure altitude (density altitude)
- OAT (high temp → reduced air density → reduced thrust + increased TAS for same CAS)
- Wind component (headwind improves, tailwind degrades)
- Runway slope (uphill degrades, limited to 2% for certification)
- Runway condition (dry/wet/contaminated → braking action)
- Obstacles in departure path (may limit weight or require special procedures)
- Anti-ice on/off (bleed air penalty)
- A/C on/off (same bleed penalty)

### 2.4 Climb Performance

**Required Climb Gradients (CS-25 / FAR 25):**

| Segment | Engines | Config | Gradient (2 eng) | Speed |
|---------|---------|--------|-------------------|-------|
| 1st | N-1 | T/O, gear up in transit | Positive | V2 |
| 2nd | N-1 | T/O, gear up | 2.4% | V2 |
| 3rd | N-1 | Accel, clean | level accel segment | V2 to Vfinal |
| Final | N-1 | Clean | 1.2% | >= 1.25 VS |
| Go-around | N-1 | Approach config | 2.1% | VAPP |
| Go-around | N-1 | Landing config | 3.2% | VREF |

**Net vs Gross Gradient:**
- Net = gross - margin (0.8% for 2-engine)
- Used for obstacle clearance calculations
- Gross is actual aircraft capability

**Drift Down:**
- After engine failure at cruise: cannot maintain altitude
- Must drift down to single-engine ceiling
- Net flight path must clear all terrain/obstacles by required margin (1000ft en route, 2000ft mountainous)
- A350 single-engine ceiling: ~FL250-FL300 depending on weight

### 2.5 Cruise Optimization

**Cost Index (CI):**
```
CI = Cost_of_Time / Cost_of_Fuel (kg/min basis)
```
- CI = 0: minimum fuel (MRC speed, slow)
- CI = max (999 for Airbus): minimum time (fast, high fuel burn)
- Typical airline CI: 30-80 (depends on route, fuel price, schedule pressure)
- Affects: climb speed, cruise Mach, descent profile
- CX typical CI values vary by route (long-haul generally lower CI)

**Long Range Cruise (LRC):**
- Speed where 1% increase in speed costs 1% increase in fuel (99% of max SAR)
- Typically M0.82-0.84 for A350
- Good compromise for most operations

**Maximum Range Cruise (MRC):**
- Speed for absolute minimum fuel consumption per distance
- Maximum Specific Air Range (SAR = nm/kg fuel)
- Typically M0.80-0.82 for A350
- Very slow, rarely used operationally

**SAR (Specific Air Range):**
```
SAR = TAS / Fuel_Flow = V / (TSFC * D) = V * L/D / (TSFC * W)
```
- Maximized at altitude where L/D and V/TSFC are optimized
- Increases as weight decreases (burn fuel = climb capability)

**Step Climb:**
- As fuel burns and weight decreases, optimum altitude increases
- Jet transport: optimum altitude increases ~2000ft per ~10-15 tonnes fuel burned
- Step climb: FL350 → FL370 → FL390 etc.
- Each step improves fuel efficiency
- RVSM allows 1000ft steps (FL290-FL410)
- Timing: step when benefit of higher altitude > fuel cost of climb

**Optimum Altitude:**
- Where SAR is maximized for current weight
- Higher altitude: lower drag (lower density) but engine thrust limited
- Coffin corner consideration: as altitude increases, speed envelope narrows
  - Low speed: buffet/stall (CL increases as rho decreases)
  - High speed: Mmo/high-speed buffet
  - At "aerodynamic ceiling": the two merge → zero margin

### 2.6 Fuel Planning

**Minimum Fuel Requirements (ICAO/EASA/HKCAD):**

| Category | Description |
|----------|-------------|
| Taxi fuel | APU + taxi to runway (operator specific, typically 10-20 min) |
| Trip fuel | Gate-to-gate for planned route, altitude, wind, weight |
| Contingency | Max of: 5% of trip fuel / 5 min at 1500ft holding speed / 3% with en-route alternate / statistical (operator approved) |
| Alternate fuel | Fuel from destination missed approach to alternate (and approach) |
| Final reserve | 30 min at 1500ft above alternate at holding speed (EASA) / 30 min (ICAO) |
| Additional fuel | If alternate not required: fuel for 15 min at 1500ft holding |
| Extra fuel | Commander's discretion (weather, ATC, tech issues) |

**Tankering:**
- Carrying extra fuel from cheap fuel station to avoid expensive uplift at destination
- Trade-off: extra weight = extra burn vs fuel price differential
- Break-even: tankering ratio = fuel_price_dest / fuel_price_origin must exceed carriage penalty
- Carriage penalty typically 3-5% (carry 1000kg extra → burn 30-50kg more per hour)
- Environmental consideration: always burns more total fuel

**Minimum Diversion Fuel:**
- At any point en route: fuel remaining >= fuel to divert to nearest adequate airport + final reserve
- Must be checked for ETOPS critical points

**Fuel Emergency Declarations:**
- MINIMUM FUEL: advisory, no priority but ATC aware (expect no delay)
- MAYDAY FUEL: emergency, fuel expected to be less than final reserve at landing

---

## 3. NAVIGATION

### 3.1 RNAV and RNP

**RNAV (Area Navigation):**
- Navigate on any desired flight path, not limited to ground-based navaids
- Uses multiple inputs: GNSS, DME/DME, VOR/DME, INS/IRS
- RNAV 5 (B-RNAV): +/- 5nm 95% of time (en route)
- RNAV 1 (P-RNAV): +/- 1nm 95% (terminal)
- RNAV 2: +/- 2nm (en route/terminal)

**RNP (Required Navigation Performance):**
- RNAV with on-board performance monitoring and alerting
- RNP 4: +/- 4nm (oceanic)
- RNP 2: +/- 2nm (en route)
- RNP 1: +/- 1nm (terminal/approach)
- RNP 0.3: +/- 0.3nm (approach)

**RNP AR (Authorization Required):**
- RNP values from 0.1 to 0.3nm
- Curved paths (radius-to-fix legs, RF legs)
- Requires specific crew training + aircraft approval
- Used for approaches into terrain-constrained airports (e.g., Queenstown, Innsbruck)
- A350: RNP AR capable

**PBN (Performance Based Navigation) — ICAO Doc 9613:**
- Framework encompassing all RNAV and RNP specifications
- Navigation specification = RNAV or RNP + accuracy value
- Implementation: states publish requirements, operators demonstrate compliance
- Goal: replace sensor-specific requirements with performance-based

### 3.2 Ground-Based and Satellite Augmentation

**GBAS (Ground-Based Augmentation System):**
- Ground station at airport broadcasts corrections to GPS
- VDB (VHF Data Broadcast) uplink
- GBAS approach service type (GAST):
  - GAST-C: CAT I equivalent
  - GAST-D: CAT III equivalent (in development/early deployment)
- Benefits: single ground station serves all runways, curved approaches possible
- A350: GBAS (GLS) capable

**SBAS (Satellite-Based Augmentation System):**
- Geostationary satellites broadcast corrections over wide area
- Systems: WAAS (US), EGNOS (Europe), MSAS (Japan), GAGAN (India)
- LPV (Localizer Performance with Vertical guidance):
  - Similar to ILS CAT I minima
  - Decision altitude as low as 200ft
  - No ground-based equipment at airport needed
- LPV200: DA 200ft, visibility 1/2 mile (equivalent to CAT I)
- A350: SBAS capable (EGNOS/WAAS)

### 3.3 ILS Categories

| Category | DH | RVR | Comments |
|----------|-----|-----|----------|
| CAT I | >= 200ft | >= 550m (1800ft) | Standard ILS |
| CAT II | >= 100ft | >= 300m (1000ft) | Requires HUD or autoland capable, special crew qual |
| CAT IIIA | < 100ft (or none) | >= 200m (700ft) | Autoland, alert height |
| CAT IIIB | < 50ft (or none) | >= 75m (250ft) | Autoland + rollout guidance |
| CAT IIIC | None | None | Full auto (not yet implemented operationally) |

**ILS Components:**
- Localizer (LOC): lateral guidance, 108.10-111.95 MHz, +/- 2.5 degrees typical
- Glideslope (GS): vertical guidance, 329.15-335.00 MHz, typically 3 degrees
- Marker beacons: OM (5nm), MM (0.5nm), IM (at DH) — being phased out
- DME often paired for distance information
- ILS critical/sensitive areas: must be protected for CAT II/III

**A350 Autoland:**
- Dual autopilot engagement for CAT II/III
- Triple redundancy: 3 ADIRUs, dual FMGCs, dual radio altimeters
- Alert height (CAT III): height at which if fault detected, go-around commanded
- Fail-operational (CAT IIIB): can continue after single failure
- Fail-passive (CAT IIIA): reverts to manual on failure, no dangerous deviation

### 3.4 Conventional Navigation Aids

**VOR (VHF Omnidirectional Range):**
- 108.0-117.95 MHz (shared with ILS localizer in 108-112 range)
- Reference signal (30 Hz rotating) compared with variable signal → radial
- Accuracy: +/- 1 degree conventional VOR, +/- 0.5 degree DVOR
- Service volume: up to 130nm (high-altitude VOR)
- Declining use but still backbone in many regions

**DME (Distance Measuring Equipment):**
- 960-1215 MHz (UHF), paired with VOR or ILS
- Aircraft interrogates, ground transponds → slant range
- Accuracy: +/- 0.5nm or 3% (whichever greater)
- DME/DME RNAV: FMS uses 2+ DME stations for position
- DME arc approaches still published

**NDB (Non-Directional Beacon):**
- 190-535 kHz (LF/MF)
- ADF receiver determines bearing to station
- Subject to: coastal refraction, night effect, mountain effect, thunderstorm effect, quadrantal error
- Being phased out globally
- Still required for some remote approaches

### 3.5 FMS Navigation Modes

**LNAV (Lateral Navigation):**
- FMS computes lateral flight path from waypoint to waypoint
- Track-to-fix (TF), direct-to-fix (DF), course-to-fix (CF), radius-to-fix (RF) legs
- A350: managed lateral mode "NAV" follows FMGC flight plan

**VNAV (Vertical Navigation):**
- FMS computes vertical profile: climb, cruise, descent
- A350: managed vertical modes:
  - CLB: managed climb (green dot to cruise)
  - CRZ: managed cruise (step climb logic)
  - DES: managed descent (idle thrust, speed/altitude constraints)
  - APPROACH: final approach management
- Open descent vs managed descent (idle vs VNAV path)

**Managed vs Selected:**
- Managed (dots on FCU): FMS controls target
- Selected (dashes on FCU): pilot sets target directly
- Managed preserves flight plan constraints; selected overrides them

### 3.6 Great Circle vs Rhumb Line

**Great Circle:**
- Shortest distance between two points on sphere
- Constantly changing track angle (except N-S or along equator)
- Used for flight planning (saves significant fuel on long routes)
- SFO-HKG great circle passes near North Pacific / Japan
- Departure: ~310 degrees true; arrival: ~220 degrees true (approximate)
- Gnomonic projection: great circles appear as straight lines

**Rhumb Line (Loxodrome):**
- Constant track angle (crosses all meridians at same angle)
- Longer than great circle (except along meridians or equator)
- Spiral toward poles
- Appears as straight line on Mercator projection
- Historically used for marine navigation (constant compass heading)

**RNAV flights use great circle segments between waypoints**

### 3.7 Magnetic Variation

- Angle between true north and magnetic north
- Changes with location and time (secular variation ~0.1 deg/year typical)
- World Magnetic Model (WMM): updated every 5 years
- Isogonic lines connect points of equal variation
- Agonic line: zero variation
- Near poles: magnetic navigation unreliable → true track reference used
- A350 ADIRU stores magnetic variation model; updated periodically
- Runway designators based on magnetic heading (rounded to nearest 10)
- In Canadian/polar regions: true tracks used (NRST operations)

---

## 4. METEOROLOGY

### 4.1 Jet Streams

- Narrow bands of strong wind (>60 kt) near tropopause
- Polar jet: ~30-60N/S latitude, FL270-FL400, associated with polar front
- Subtropical jet: ~20-30N/S, generally higher (FL350-FL450)
- Core speeds: typically 80-150 kt, can exceed 200 kt
- Jet streak: localized speed maximum within jet stream
  - Four-quadrant model: divergence in right entrance/left exit → ascending air
  - Convergence in left entrance/right exit → descending air
- Flight planning: use tailwind component, avoid headwind
- SFO-HKG routing heavily influenced by Pacific jet stream position

### 4.2 Clear Air Turbulence (CAT)

**Jet Stream CAT:**
- Found on cyclonic (poleward) side of jet core
- Strongest where horizontal and vertical wind shear greatest
- Often 50-100nm wide, 1000-5000ft deep, 100+ nm long
- Richardson number < 0.25 indicates high probability:
  ```
  Ri = (g/theta) * (d_theta/dz) / (du/dz)^2
  ```
- Low Ri = strong shear relative to stability

**Mountain Wave CAT:**
- Lee waves downstream of mountain ranges
- Can propagate to stratosphere (FL400+)
- Rotor turbulence at lower levels (most severe)
- Standing lenticular clouds indicate wave activity
- Critical layer: where wind reversal causes wave breaking → severe CAT
- Rockies, Andes, Alps, Himalayas, Japan Alps all significant

**Frontal CAT:**
- Near jet stream / frontal zone intersections
- Upper-level fronts can produce moderate turbulence

**Detection:**
- Pilot reports (PIREPs/PIREPS) — primary source
- GTG (Graphical Turbulence Guidance): NWP-based forecast product
- WAFS: World Area Forecast System (SIGWX charts)
- EDR (Eddy Dissipation Rate): quantitative turbulence measure
  - Light: EDR < 0.15
  - Moderate: 0.15-0.35
  - Severe: 0.35-0.50
  - Extreme: > 0.50

### 4.3 Convective Weather (CB/TS)

**Thunderstorm Development Stages:**
1. Cumulus/developing: strong updrafts (up to 3000 ft/min), no precipitation at surface
2. Mature: updrafts AND downdrafts coexist, heaviest rain/hail, maximum severity
3. Dissipating: downdrafts dominate, anvil spreads, precipitation weakens

**Requirements for CB development:**
- Moisture (dew point)
- Instability (lapse rate > moist adiabatic)
- Lifting mechanism (frontal, orographic, convergence, heating)

**Hazards:**
- Severe turbulence (up to extreme in/near CB)
- Hail (can be thrown 10-20nm from visible cloud)
- Lightning (can damage aircraft, temporary blindness)
- Heavy rain (reduced visibility, engine water ingestion)
- Icing (severe above freezing level)
- Microbursts/downbursts (see windshear section)
- Tornadoes (associated with supercells)

**Avoidance:**
- Minimum 20nm lateral clearance from CB core (radar)
- Do not fly between cells if gap < 40nm
- Do not fly under anvil
- Avoid tops penetration (severe turbulence above visible tops)
- A350 weather radar: tilt management critical for painting true picture

### 4.4 SIGMET and AIRMET

**SIGMET (Significant Meteorological Information):**
- Issued by MWO (Meteorological Watch Office)
- Covers: TS, severe turbulence, severe icing, mountain wave, volcanic ash, tropical cyclone, radioactive cloud
- WS: non-convective SIGMET (turbulence, icing, mountain wave)
- WC: tropical cyclone SIGMET
- WV: volcanic ash SIGMET
- Valid: up to 4 hours (WS), 6 hours (WC), 6 hours (WV)

**AIRMET:**
- Lower-level phenomena significant for light aircraft
- Moderate turbulence, moderate icing, mountain obscuration
- Not operationally critical for A350 but situational awareness

### 4.5 Volcanic Ash

- Silicate particles: melt in turbine (~1100C) → coat turbine blades, block fuel nozzles
- Can cause multi-engine flameout (BA Flight 9, KLM 867)
- Windshield: sandblasting effect, abrasion
- Pitot/static: blockage
- ICAO policy: "No tolerance" evolved to "Safety Risk Assessment"
- Volcanic Ash Advisory Centers (VAACs): 9 centers worldwide
- Detection: GOES/METEOSAT satellite, VAA/VAG charts
- A350: if encounter → throttle to idle (reduce turbine temp), exit ash cloud immediately, avoid relight attempts until clear
- Contamination zones: LOW (< 2 mg/m3), MEDIUM (2-4), HIGH (> 4)

### 4.6 Icing

**Types:**
- Clear/glaze ice: large supercooled droplets, freezing on impact, hard, difficult to remove, most dangerous
- Rime ice: small supercooled droplets, rough white deposit, easier to remove
- Mixed ice: combination
- Frost: sublimation/deposition, must be removed before flight (critical lift penalty ~30% CL reduction)

**SLD (Supercooled Large Droplets):**
- Droplets > 40 microns diameter
- Can impinge aft of protected areas (ice boots, bleed air anti-ice)
- Extremely hazardous: certification assumes normal droplet sizes
- Associated with freezing drizzle/rain
- CS-25 Amendment: SLD certification now required for new types
- Visual cues: ice forming aft of protected areas, unusual ice shapes

**Icing Conditions:**
- Temperature: 0C to -40C (most likely -2C to -20C)
- Visible moisture (cloud, precipitation)
- Most severe in large cumulus with strong updrafts (large supercooled droplet generation)

**A350 Ice Protection:**
- Wing leading edge: bleed air (slats)
- Engine nacelle: hot air from engine
- Windshield: electrical heating
- Pitot/AOA probes: electrical heating (always on in flight)
- Wing anti-ice on below 10C TAT (or as per SOP)
- Engine anti-ice on below 10C TAT in visible moisture (or on ground, ice crystals)

### 4.7 TAF/METAR Decode

**METAR Example:**
```
METAR VHHH 260730Z 07008KT 9999 FEW020CB SCT040 BKN100 25/20 Q1013 NOSIG
```
- VHHH: Hong Kong International
- 260730Z: 26th day, 0730 UTC
- 07008KT: wind 070 degrees, 8 knots
- 9999: visibility 10km+
- FEW020CB: few CB at 2000ft
- SCT040: scattered at 4000ft
- BKN100: broken at 10000ft
- 25/20: temp 25C, dewpoint 20C
- Q1013: QNH 1013 hPa
- NOSIG: no significant change expected

**TAF Example:**
```
TAF VHHH 260500Z 2606/2712 06010KT 9999 FEW020 SCT040
  TEMPO 2606/2612 3000 TSRA FEW015CB BKN020
  BECMG 2618/2621 36008KT
```
- Valid: 26th 0600Z to 27th 1200Z
- TEMPO: temporary (total < 50% of period)
- BECMG: becoming (gradual change between times)
- PROB30/40: probability 30-40% (only with TEMPO)

### 4.8 Windshear Detection Systems

**Predictive (Look-Ahead):**
- Weather radar-based: detects Doppler shift in precipitation returns
- A350 PWS: ~10-60 second warning
- Effective in precipitation; limited in dry microbursts
- LIDAR-based (TDWR at airports): ground system, detects dry microbursts

**Reactive (Real-Time):**
- FAC computation: compares inertial groundspeed changes with airspeed changes
- Alerts when energy change rate exceeds threshold
- Instantaneous detection but no look-ahead
- Both caution and warning levels

**Microburst Escape:**
- See Section 1.8 above
- Key: TOGA, pitch 17.5 degrees, follow SRS, do NOT reduce config, terrain avoidance primary
- Accept stick shaker if necessary to maintain flight path

---

## 5. HUMAN FACTORS

### 5.1 SHELL Model (Edwards/Hawkins)

- **S** — Software: procedures, checklists, manuals, symbology
- **H** — Hardware: aircraft design, controls, displays, seat
- **E** — Environment: temperature, noise, vibration, lighting, weather, regulatory
- **L** — Liveware (central): the individual human
- **L** — Liveware (peripheral): other crew, ATC, ground staff

**Interfaces (where errors occur):**
- L-H: poor cockpit design, confusing switches
- L-S: ambiguous procedures, checklist design
- L-E: fatigue from environment, time pressure
- L-L: communication failures, CRM breakdown, authority gradient

### 5.2 Reason's Swiss Cheese Model

- Accident = alignment of holes in multiple defensive layers
- Layers: organizational influences → unsafe supervision → preconditions → unsafe acts
- **Active failures**: errors/violations by front-line operators (immediate effect)
- **Latent conditions**: organizational decisions, design flaws, management (delayed effect)
- Key insight: focus on system, not blame individual
- Application: just culture, reporting systems (mandatory + voluntary)

### 5.3 TEM (Threat and Error Management)

**ICAO Doc 9683 endorsed framework:**

**Threats** — external events that increase complexity:
- Environmental: weather, terrain, traffic, airport
- Organizational: time pressure, aircraft MEL, crew pairing
- Cannot be eliminated, must be managed

**Errors** — crew actions/inactions that deviate from intention/expectation:
- Aircraft handling errors
- Procedural errors
- Communication errors
- Can be: detected/undetected, responded/not responded to

**Undesired Aircraft States (UAS):**
- Result of unmanaged threats/errors
- Aircraft position, speed, configuration, or trajectory deviates
- Examples: unstable approach, incorrect altitude, wrong runway
- Final opportunity to break error chain before incident/accident

**TEM Countermeasures:**
- SOPs, briefings, cross-checks, monitoring, assertive communication
- Planning and preparation
- Workload management
- Automation management
- Team situational awareness

### 5.4 CRM (Crew Resource Management)

**Evolution:**
- 1st gen (1980s): cockpit authority, assertiveness
- 2nd gen: team building, interpersonal skills
- 3rd gen: integration with flight operations
- 4th gen: organizational culture, error management
- 5th gen: TEM-based CRM
- 6th gen: resilience engineering, competency-based

**Core Skills:**
- Communication: inquiry, advocacy, conflict resolution
- Situational awareness: perception, comprehension, projection (Endsley model)
- Decision making: FORDEC (Facts, Options, Risks, Decision, Execution, Check)
- Workload management: task prioritization, delegation
- Leadership/followership: authority gradient management
- Team building: briefing, debriefing, shared mental model

**Monitoring and Cross-Checking:**
- PF/PM roles clearly defined
- PM monitors PF actions and aircraft state
- Challenge-and-response checklist reading
- "Two-communication rule" for critical items

### 5.5 Fatigue Risk Management (FRMS)

**ICAO FRMS Framework (Doc 9966):**
1. Management commitment and safety policy
2. FRMS processes:
   - Flight time limitations (FTL)
   - Fatigue reporting system
   - Fatigue risk assessment
   - Fatigue safety action group
3. FRMS safety assurance
4. FRMS promotion

**Circadian Rhythm:**
- ~24-hour internal clock, governed by suprachiasmatic nucleus
- WOCL (Window of Circadian Low): 0200-0600 local body time
- Performance nadir: 0300-0500 (worst alertness, reaction time)
- Secondary dip: ~1400-1600 (post-lunch)
- Zeitgebers: light (strongest), meals, social activity
- Phase shift: ~1 hour per day adjustment for timezone change
- HKG-SFO: ~15 hours time difference → typically 5-8 days full adaptation

**Sleep Physiology:**
- Sleep stages: N1 (light), N2 (main), N3/SWS (deep/restorative), REM (memory consolidation)
- Full cycle: ~90 minutes, 4-5 cycles per night
- Sleep debt: cumulative effect of insufficient sleep
- Minimum effective rest: depends on duty type and timing
- Controlled rest on flight deck: ICAO allows, CX procedures exist (one pilot at a time, max 40 min, not in critical phases)

**Fatigue Countermeasures:**
- Pre-duty: adequate sleep opportunity (8+ hours)
- In-flight: controlled rest, crew augmentation, caffeine (strategic use)
- Post-duty: recovery sleep, nap before duty if possible
- Bio-mathematical models: SAFE, SAFTE-FAST (predict alertness based on schedule)

### 5.6 Automation Complacency

- Over-reliance on automation → reduced monitoring
- Skill degradation in manual flying
- Mode confusion: misunderstanding what automation is doing
- Automation surprise: unexpected automation behavior
- "Children of the Magenta": over-dependence on FD/AP guidance
- Mitigations: regular manual flying practice, mode awareness training, call out FMA changes
- A350 FMA (Flight Mode Annunciator): MUST be monitored for every change, both pilots confirm

### 5.7 Startle Effect

- Unexpected event → fight/flight/freeze response
- Sympathetic nervous system activation: increased HR, tunnel vision, cognitive narrowing
- Can cause: channelized attention, perseveration, freezing
- Recovery: trained responses, SOPs, callouts help break startle
- Training: LOFT scenarios with unexpected failures
- First action: FLY THE AIRCRAFT (aviate, navigate, communicate)
- Allow 30-60 seconds for cognitive recovery before complex decision-making

---

## 6. A350 SYSTEMS

### 6.1 Fly-By-Wire Flight Control Laws

**Normal Law:**
- Full flight envelope protection
- Load factor demand in pitch (neutral stability): pilot commands G, not pitch rate
- Flight path stability at low speed
- Roll rate demand: proportional to sidestick deflection
- Protections active:
  - **Alpha floor**: automatic TOGA thrust at high AOA (near stall)
  - **Alpha protection**: high AOA → load factor demand → pitch protection (alpha max)
  - **Pitch attitude protection**: limits nose-up to 30 degrees, nose-down to 15 degrees
  - **Bank angle protection**: limits to 67 degrees; >33 degrees → spiral stability introduced
  - **Vmo/Mmo protection**: positive nose-up command at overspeed
  - **Load factor limiting**: +2.5G / -1.0G (clean), +2.0G / 0G (config)

**Alternate Law:**
- Reduced protections (some retained, some lost)
- Load factor demand retained in pitch but with reduced protections
- Low speed stability becomes conventional (speed stability returns)
- Overspeed protection may be lost (depends on failure)
- Bank angle protection reduced to 45 degrees (or lost)
- Alpha floor: LOST → stall possible
- Activated by: multiple ADR failure, multiple IR failure, certain double failures

**Direct Law:**
- Stick deflection → proportional surface deflection (no augmentation)
- No protections whatsoever
- Aircraft behaves conventionally — pilot must manage all parameters
- Yaw damping: manual rudder or backup yaw damper
- Very rare — only with multiple catastrophic failures
- Landing in direct law: no flare law → manual flare required

**Flare Law:**
- Below 50ft RA in normal law: transitions from load factor demand to direct pitch control
- Allows conventional flare technique
- Ground spoilers auto-deploy at main gear compression

### 6.2 ADIRU (Air Data Inertial Reference Unit)

- A350: 3 ADIRUs (ADIRU 1, 2, 3)
- Each contains:
  - ADR (Air Data Reference): pitot, static, AOA → CAS, Mach, altitude, AOA, TAT
  - IR (Inertial Reference): laser ring gyros + accelerometers → attitude, heading, position, groundspeed
- Voting logic: 3 sources, majority wins, outlier rejected
- ADR disagreement: rejected ADR flagged, USE BARO ON CAPT/FO SIDE
- IR alignment: ~10 minutes on ground (must be stationary)
- A350 uses AHRS (Attitude Heading Reference System) as backup

### 6.3 EIS (Electronic Instrument System)

**A350 Cockpit Displays:**
- 6 large LCD panels (15.4-inch landscape), fully interchangeable
- Captain: PFD (left), ND (center-left)
- First Officer: PFD (right), ND (center-right)
- Center: upper ECAM (Engine/Warning), lower ECAM (System Display) / OIT (Onboard Information Terminal)
- HUD: optional (CX A350s equipped with HUD)
- EFB: Class 3 electronic flight bag (iPad or built-in)

**PFD Elements:**
- Speed scale (left): CAS, speed trend, VLS, V speeds, speed protection zones
- Attitude indicator (center): pitch, roll, flight director bars/path vector
- Altitude scale (right): baro altitude, altitude trend, decision height/altitude
- Heading/track (bottom): selected/managed heading, track
- FMA (top): thrust mode, lateral mode, vertical mode, approach capability
- Radio altimeter (bottom center): below 2500ft
- Vertical speed (right edge)

**ND Modes:**
- ROSE ILS: compass rose with ILS deviation
- ROSE VOR: compass rose with VOR bearing
- ROSE NAV: compass rose with flight plan
- ARC: forward-looking 90-degree arc
- PLAN: north-up flight plan view
- Range: 10, 20, 40, 80, 160, 320 nm

### 6.4 Hydraulic System

**A350 Architecture (2 systems + local electro-hydraulic):**
- Green system: Engine 1 driven pump + electric pump
- Yellow system: Engine 2 driven pump + electric pump
- Pressure: 5000 psi (A350 unique — higher than legacy 3000 psi)
- Higher pressure = smaller actuators/lines = weight saving

**Local Electro-Hydraulic Actuators (EHAs):**
- Self-contained: electric motor + hydraulic pump + actuator
- Used for: some flight control surfaces as backup
- Advantage: no long hydraulic lines, reduced leak risk, weight saving

**Electro-Hydrostatic Actuators (EHAs) and EBHA (Electrical Backup Hydraulic Actuators):**
- Backup mode: if both hydraulic systems fail, EHAs provide control
- Represents significant design evolution from A330/A340

**Flight Controls Powered By:**
- Ailerons: green + yellow + EHA backup
- Elevators: green + yellow + EHA backup
- Rudder: green + yellow
- Spoilers: green + yellow
- Slats/flaps: green + yellow (dual redundancy)
- Trimmable horizontal stabilizer (THS): mechanical + electric

### 6.5 Electrical System

**A350 Electrical Architecture:**
- Variable Frequency Generators (VFGs) — NOT constant frequency
  - 2 VFGs (one per engine): ~360-800 Hz, 230V AC (variable frequency)
  - No IDG (Integrated Drive Generator) — eliminating CSD reduces maintenance
  - Power converters handle frequency-sensitive loads
- APU generator: similar VFG concept
- Emergency generator: RAT (Ram Air Turbine) — extends automatically below 50 kt on both engines failed
- Batteries: 2 main batteries, 1 APU battery (lithium-ion on some, dependent on mod status)
- 28V DC: via TRUs (Transformer Rectifier Units)
- 115V AC 400Hz: via static inverters where constant frequency required
- Bus architecture: AC BUS 1, AC BUS 2, AC ESS BUS, DC BUS 1, DC BUS 2, DC ESS BUS, HOT buses

**Electrical Load Management:**
- ELMS (Electrical Load Management System): automated load shedding
- In emergency: sheds non-essential loads to preserve critical systems
- Priority: flight controls > instruments > communications > cabin

### 6.6 Pneumatic System (Bleed Air)

**A350 Design Philosophy:**
- "More Electric Aircraft" — reduced bleed air usage compared to A330
- Wing anti-ice: STILL uses bleed air (slats)
- Engine start: bleed air from APU or cross-bleed
- Cabin pressurization: electric compressors (NOT engine bleed — major A350 difference)
- Pack cooling: electric (cabin air compressors, no traditional packs)
- This reduces engine bleed demand → improves fuel efficiency by ~1-2%

**Pressurization:**
- Cabin altitude: max 6000ft at FL410 (lower than older types = passenger comfort)
- Max differential: ~9.5 psi
- Outflow valves: 2 (forward + aft), electrically controlled
- Safety valves: positive pressure relief + negative pressure relief
- Ditching button: closes all valves below waterline
- Rate of change: controlled to <500 ft/min cabin altitude change

### 6.7 Fuel System

**A350 Fuel Architecture:**
- Inner tanks (2): main fuel storage, in wing root
- Outer tanks (2): in outer wing
- Center tank (1): fuselage
- Trim tank (1): in horizontal stabilizer (for CG optimization)
- Total capacity: ~141,000 liters (~111 tonnes Jet A-1)
- Fuel type: Jet A-1 (density varies: 0.775-0.840 kg/L, planning value 0.8 kg/L)

**Fuel Management:**
- Automatic fuel transfer: center → inner (used first)
- Trim tank: auto fuel transfer for CG optimization
  - Forward CG = more trim drag = more fuel burn
  - Aft CG = less trim drag = fuel saving (~1-2% on long-haul)
  - System moves fuel to trim tank in cruise, returns before landing
- Fuel jettison: available, dumps to MTOW in ~15-20 minutes (outer wing dump masts)
- Crossfeed: allows any engine to draw from any tank
- Center tank pumps: 2 per tank, low pressure warning
- Fuel temperature monitoring: minimum -40C for Jet A-1 (freeze point concern on ultra-long haul)

### 6.8 APU (Auxiliary Power Unit)

- Honeywell HGT1700 (A350)
- Located in tail cone
- Functions: electrical power (up to FL410), bleed air for engine start and ground operations
- Start envelope: up to FL410 (electrical), bleed available up to ~20,000ft
- Fuel supply: from left inner tank
- Fire protection: dedicated fire extinguisher bottle, auto-shutdown
- ETOPS: APU must be serviceable for dispatch on extended ETOPS (operator dependent)

---

## 7. REGULATIONS

### 7.1 ICAO Annex 6 (Operation of Aircraft)

- Part I: International Commercial Air Transport — Aeroplanes
- Covers: flight operations, performance, instruments/equipment, flight crew, cabin crew, manuals, flight recording, security
- Performance classes: Class A (multi-engine, can sustain engine failure at any point), Class B/C
- A350 operates under Class A performance requirements
- Flight recorder requirements: FDR (mandatory >5700kg MTOW), CVR (mandatory >5700kg), minimum 25 hours FDR / 2 hours CVR
- Recent: image recording (cockpit camera) recommended post-MH370

### 7.2 EASA OPS (Air OPS Regulation)

- EU Regulation 965/2012 and amendments
- Annexes:
  - Annex I: Definitions
  - Annex II: Authority requirements (ARO)
  - Annex III: Organisation requirements (ORO) — including FTL, training
  - Annex IV: Commercial Air Transport (CAT) — main operational rules
  - Annex V: Specific operations (SPO)
  - Annex VI: NCC (non-commercial complex)
  - Annex VII: NCO (non-commercial other)
  - Annex VIII: SPO (specialised operations)
- FTL: flight duty period limits, rest requirements, augmented crew rules
- EASA OPS superseded EU-OPS and JAR-OPS

### 7.3 HKCAD Requirements

- Air Navigation (Hong Kong) Order (AN(HK)O)
- Based on ICAO standards with local variations
- CAD 360: Airworthiness requirements
- AOC requirements aligned with ICAO Annex 6
- FTL: CAD 371 (Flight Time Limitations Scheme) — prescriptive scheme
- Medical standards: Class 1 medical (aligned with ICAO Annex 1)
- CX operates under HKCAD AOC + EASA third-country operator approval

### 7.4 ETOPS (Extended Diversion Time Operations)

**ETOPS Ratings:**
- ETOPS 60/90/120: legacy twin-engine rules
- ETOPS 180: standard for modern twins (A350 certified)
- ETOPS 240: extended (A350 approved for some operators)
- ETOPS 330/370: beyond 180 (LROPS for 4-engine historically, now twins)

**Key Concepts:**
- **Diversion time**: maximum time from any point on route to adequate aerodrome at single-engine cruise speed
- **Equal Time Point (ETP)**: point where time to divert to either of two alternates is equal
  - Calculated for: engine failure, depressurization (different speeds), medical emergency
  - ETP shifts with wind (towards headwind alternate)
- **Critical Point (CP)**: similar to ETP but may consider fuel
- **ETOPS Entry Point / Exit Point**: where route enters/exits ETOPS area

**ETOPS Planning Requirements:**
- Suitable ETOPS alternates (weather, runway, facilities, fuel)
- MEL restrictions: ETOPS significant items must be serviceable
- Fuel: enough to reach ETOPS alternate + 15% of diversion fuel or extra contingency + final reserve
- Maintenance: ETOPS maintenance program (MRBR, task cards, pre-departure checks)
- APU: must be serviceable (operator-dependent for ETOPS 180+)
- Oil consumption monitoring: engine oil usage trends

### 7.5 RVSM (Reduced Vertical Separation Minimum)

- FL290 to FL410: 1000ft vertical separation (instead of 2000ft)
- Aircraft requirements: 2 independent altitude measurement systems, altitude alerting, autopilot with altitude hold, transponder with Mode C/S
- Altimetry: +/- 75ft ASE (Altimetry System Error), +/- 200ft TTE (Total Vertical Error)
- Height monitoring: periodic checks at Height Monitoring Units (HMU)
- A350: RVSM approved standard
- RVSM airspace: global (except some remote areas)

### 7.6 MNPS/NAT HLA (North Atlantic High Level Airspace)

**NAT HLA (replaced MNPS 2020):**
- FL290-FL410 over North Atlantic
- Organized Track System (OTS): published tracks based on jet stream position
  - Westbound: published early morning (depart Europe evening)
  - Eastbound: published afternoon (depart North America evening)
- Random routing: outside OTS when traffic permits
- Separation: Mach number technique (assigned Mach within OTS), lateral 1 degree or 60nm, longitudinal 10 min/60nm

**Navigation Requirements (NAT):**
- NAT HLA RLatSM (Reduced Lateral Separation Minimum): 25nm lateral
  - Requires: RNP 4, ADS-B Out, CPDLC (Controller-Pilot Datalink)
- NAT HLA RLongSM (Reduced Longitudinal Separation): 14nm/5min
  - Requires: ADS-C, CPDLC
- A350: fully equipped for NAT HLA operations

### 7.7 Wake Turbulence Categories (RECAT-EU)

| Category | Label | MTOW Range | Example |
|----------|-------|------------|---------|
| CAT-A | Super Heavy | > 560t | A380 |
| CAT-B | Upper Heavy | 200-560t | B777, A350 |
| CAT-C | Lower Heavy | 136-200t | A321XLR (close), B767 |
| CAT-D | Upper Medium | 50-136t | A320, B737 |
| CAT-E | Lower Medium | 15-50t | E190, CRJ |
| CAT-F | Light | < 15t | C172, PA28 |

- A350 MTOW: ~280-316 tonnes → **CAT-B (Upper Heavy)**
- RECAT-EU: finer categories than legacy H/M/L → reduced separation possible → increased capacity
- Time/distance-based separation on approach: CAT-A → CAT-B: reduced from legacy SUPER → HEAVY spacing

---

## 8. FLIGHT PLANNING

### 8.1 NOTAM Categories

**NOTAM (Notice to Air Missions — renamed from Notice to Airmen):**
- Class I: distributed by telecommunications (FNS — Fixed Telecommunication Network Service)
- Class II: distributed by mail/other means (less urgent)

**Types:**
- NOTAM N: new
- NOTAM R: replacement
- NOTAM C: cancellation

**Q-line coding (ICAO format):**
- FIR / NOTAM code (2nd+3rd letter) / traffic type / purpose / scope / lower limit / upper limit / coordinates+radius
- Example: EGTT/QMRLC/IV/NBO/A/000/999/5129N00028W005
  - QMRLC = runway (MR) closed (LC)

**Content Areas:**
- Aerodrome: runway closures, PAPI/ILS outages, construction
- Airspace: TFRs, restricted areas, military exercises
- Navigation: NAVAID outages (VOR, ILS, NDB)
- Communication: frequency changes, ATIS
- Obstacle: crane, new tower
- Special: volcanic ash, space launch, VIP movements

**Pre-flight NOTAM Briefing:**
- Departure aerodrome
- Destination + alternates
- En route (FIR NOTAMs)
- All relevant to flight level, route, time
- CX: operations center provides filtered NOTAM package

### 8.2 Route Planning

**Considerations:**
- Minimum time route vs minimum fuel route (cost index dependent)
- Wind optimization: use jet stream tailwind, avoid headwind
- Great circle as baseline, then adjust for:
  - Airspace restrictions (overflight permits, conflict zones)
  - ETOPS constraints (adequate alternate availability)
  - Weather avoidance (CB areas, volcanic ash, jet stream CAT)
  - Terrain clearance (engine-out drift down)
  - NAT OTS track availability
- Fuel optimization: step climb planning, cruise altitude optimization
- Reclearance routes: planned re-routing if conditions change

### 8.3 Weight and Balance

**Key Weights:**
- OEW (Operating Empty Weight): aircraft + crew + catering + supplies
- ZFW (Zero Fuel Weight): OEW + payload
- MZFW: maximum ZFW (structural limit — prevents wing root bending with heavy fuselage + no fuel support)
- TOW (Takeoff Weight): ZFW + fuel at takeoff
- MTOW: maximum TOW (structural/performance limit)
- LW (Landing Weight): TOW - trip fuel
- MLW: maximum LW (structural/landing gear/ground loads limit)

**A350-900 Typical Limits:**
- MTOW: ~280,000 kg (CX version)
- MZFW: ~195,000 kg
- MLW: ~205,000 kg
- OEW: ~142,000 kg
- Max fuel: ~111,000 kg

**CG (Center of Gravity):**
- Expressed as %MAC (Mean Aerodynamic Chord)
- Forward CG limit: ~17% MAC (stability consideration)
- Aft CG limit: ~40% MAC (stability/controllability)
- Operational target: as aft as practical → reduced trim drag → fuel saving
- A350 trim tank: automatically optimizes CG in cruise

**CG Effects:**
- Forward CG: more stable, higher stall speed (more trim download), more fuel burn, higher VAPP
- Aft CG: less stable (but within envelope), lower fuel burn, lower stall speed
- Extreme aft CG: may lack nose-down authority → dangerous

**Load Sheet:**
- Trim sheet / electronic loadsheet (ELS)
- Computed by load control: passenger count, cargo, fuel
- Captain verifies: weights within limits, CG within envelope
- "Last minute change" (LMC) procedures for late changes

### 8.4 Alternate Requirements

**Destination Alternate Required Unless (EASA CAT.OP.MPA.182):**
- Destination has 2 separate usable runways AND
- Weather at ETA +/- 1 hour: ceiling >= 2000ft or circling MDA + 500ft (whichever higher) AND visibility >= 5km
- These conditions met = "no alternate required" (still carry additional fuel)

**Number of Alternates:**
- 1 alternate: standard
- 2 alternates: if destination weather marginal (below planning minima but above alternate requirements)
- 0 alternates: isolated aerodrome procedure (extra fuel requirements)
- ETOPS alternates: separate from destination alternate

**Alternate Weather Requirements (planning minima):**
- Precision approach: ceiling >= DH/DA + 200ft, visibility >= landing minimum + 1km (or minimum visibility 1500m)
- Non-precision: ceiling >= MDA + 400ft, visibility >= landing minimum + 1.5km
- Varies by regulation set (EASA/HKCAD specifics may differ slightly)

---

## 9. ACCIDENT INVESTIGATION

### 9.1 ICAO Annex 13

- **Purpose**: prevention of future accidents, NOT apportioning blame
- **State of Occurrence**: responsible for initiating investigation
- **State of Registry**: entitled to appoint accredited representative
- **State of Operator**: entitled to appoint accredited representative
- **State of Design/Manufacture**: entitled to appoint accredited representative
- **Investigator-in-Charge (IIC)**: leads investigation, has authority over investigation site
- **Final Report**: includes findings, causes/contributing factors, safety recommendations
- **Safety Recommendation**: addressee must respond within 90 days with action taken/planned
- **No blame/liability**: investigation evidence should not be used in judicial proceedings (varies by jurisdiction)

### 9.2 Investigation Methodology

**BEA (Bureau d'Enquetes et d'Analyses — France):**
- Investigates all French-registered/occurred accidents + Airbus events
- Systemic approach, human factors integration
- Notable: AF447 (A330 Atlantic 2009), published comprehensive final report
- Known for thorough FDR/CVR analysis and simulator reconstruction

**NTSB (National Transportation Safety Board — USA):**
- Independent US federal agency
- Party system: manufacturer, airline, unions participate under NTSB direction
- Probable cause determination (unique to NTSB among global agencies)
- Public hearing process for major accidents
- Docket system: all factual reports publicly released

**General Methodology:**
1. Notification and initial response (go-team deployment)
2. Site investigation: wreckage mapping, documentation, recovery
3. FDR/CVR readout and analysis (see below)
4. Systems group, structures group, operations group, human performance group
5. Witness interviews, ATC recordings, radar data
6. Examination and testing (metallurgy, systems testing, simulator trials)
7. Analysis: sequence of events, contributing factors, systemic issues
8. Report writing: factual information, analysis, conclusions, recommendations

### 9.3 FDR/CVR Analysis

**FDR (Flight Data Recorder):**
- Minimum 88 parameters (ICAO), typically 1000+ on modern aircraft
- A350: records 2000+ parameters
- 25 hours minimum recording duration
- Parameters: flight controls, engine, navigation, autopilot, time, warnings
- Crash-survivable: 3400G impact, 1100C fire for 30 min, 20,000ft depth immersion
- Solid-state memory (no tape on modern aircraft)
- ULD (Underwater Locator Device): 37.5 kHz pinger, 90-day battery (now some 180-day)

**CVR (Cockpit Voice Recorder):**
- 2 hours minimum recording (25 hours on newest mandate)
- 4 channels: captain, first officer, cockpit area microphone, observer/PA
- A350: combined voice and data recorder option
- Same crash-survivable standards as FDR
- Post-accident: crew organization briefed on CVR transcript for factual accuracy (only investigation use)

**Combined FDR+CVR (CVFDR):** Modern standard, single unit records both

**Analysis Tools:**
- SAGE (FDR playback software)
- Simulator reconstruction from FDR data
- Animation generation for investigation and presentation
- Engineering units conversion from raw binary data

### 9.4 Organizational Accidents (Reason)

- Most accidents have organizational preconditions, not just pilot error
- Reason's "organizational accident": latent conditions create error-producing conditions
- Example factors: inadequate training programs, maintenance culture, scheduling pressure, regulatory gaps
- Drift into failure (Dekker): gradual normalization of deviance
- High Reliability Organizations (HROs): characteristics that prevent organizational accidents
  - Preoccupation with failure
  - Reluctance to simplify
  - Sensitivity to operations
  - Commitment to resilience
  - Deference to expertise

---

## 10. KEY TEXTBOOKS AND REFERENCES

### Aerodynamics
- **Hurt, H.H.** — *Aerodynamics for Naval Aviators* (NAVWEPS 00-80T-80): classic practical aerodynamics, stall/spin, performance, stability
- **Anderson, J.D.** — *Fundamentals of Aerodynamics* (6th ed): university-level, comprehensive, excellent theory
- **Anderson, J.D.** — *Introduction to Flight* (8th ed): broader, includes propulsion and performance
- **Kermode, A.C.** — *Mechanics of Flight* (12th ed): UK ATPL standard, intuitive explanations
- **McCormick, B.W.** — *Aerodynamics, Aeronautics, and Flight Mechanics*: good for stability and control

### ATPL Theory (Exam Preparation)
- **Oxford Aviation Academy (OAA/CAE)** — ATPL series (14 books): comprehensive EASA ATPL syllabus
- **Bristol Ground School (BGS)** — ATPL Distance Learning: alternative ATPL ground school
- **Nordian/Aviationexam** — Question banks and study guides
- **Jeppesen** — EASA ATPL Training series

### Performance and Flight Planning
- **ICAO Doc 9613** — *Performance-based Navigation (PBN) Manual*: definitive PBN reference
- **Airbus A350 FCOM/FCTM** — primary operational reference
- **Airbus Getting to Grips Series** — *Fuel Economy*, *Aircraft Performance*, *Weight and Balance*: excellent Airbus-specific deep dives
- **Boeing AERO Magazine** — comparative perspective articles

### Navigation
- **ICAO Doc 8168** — *PANS-OPS*: procedure design criteria
- **ICAO Doc 9613** — PBN Manual
- **Kayton & Fried** — *Avionics Navigation Systems*: engineering-level navigation theory

### Meteorology
- **ICAO Doc 7488** — Standard Atmosphere
- **FAA AC 00-6B** — *Aviation Weather*: comprehensive free resource
- **FAA AC 00-45H** — *Aviation Weather Services*: METAR/TAF/chart interpretation
- **Pilot's Handbook of Aeronautical Knowledge (PHAK)** — Chapter 12-13

### Human Factors
- **ICAO Doc 9683** — *Human Factors Training Manual*
- **ICAO Doc 9966** — *Manual for the Oversight of Fatigue Management Approaches*
- **Reason, J.** — *Human Error* (1990), *Managing the Risks of Organizational Accidents* (1997)
- **Dekker, S.** — *The Field Guide to Understanding Human Error* (3rd ed)
- **Helmreich, R.L.** — CRM research papers (UT Austin)

### Regulations
- **ICAO Annexes** — 1 (Personnel), 2 (Rules of the Air), 6 (Operations), 8 (Airworthiness), 13 (Investigation), 14 (Aerodromes)
- **EASA Easy Access Rules** — Air OPS (Regulation 965/2012)
- **HKCAD AN(HK)O** — Local requirements

### Systems
- **Airbus A350 FCOM** — Volume 1 (Systems Description): primary systems reference
- **Moir & Seabridge** — *Aircraft Systems* (4th ed): comprehensive systems engineering
- **Pallett, E.H.J.** — *Aircraft Electrical Systems*
- **Wild, T.W.** — *Transport Category Aircraft Systems*

---

## Quick Reference: How to Answer Aviation Questions

1. **Identify the domain** (aero, perf, nav, met, HF, systems, regs)
2. **Cross-reference CX manuals** per `skill_cx_manual_kb.md` — FCOM for procedures/limits, FCTM for technique, OMA for company policy
3. **State the principle** with proper terminology and equations where applicable
4. **Give the A350-specific application** (configurations, limits, system behavior)
5. **Note any regulatory requirements** (ICAO/EASA/HKCAD)
6. **Cite the source** (textbook, ICAO doc, FCOM section)
7. **Safety implications** — always highlight operational safety relevance
