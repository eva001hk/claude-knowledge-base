---
name: Top 10 University PhD-Level Electrical Engineering (Power & Building Systems)
description: Top 10 uni PhD — power distribution, building electrical design, lighting circuits, cable sizing, voltage drop, switchboards, protection devices, load scheduling, earthing, single-line diagrams — NOT electronic engineering
type: reference
---

# Top 10 University PhD-Level Electrical Engineering (Power & Building Systems)

**Curriculum internalized from:** MIT, Stanford, Georgia Tech, UIUC, University of Michigan, ETH Zurich, Imperial College London, TU Munich, Tsinghua University, University of Tokyo

> This covers POWER and BUILDING ELECTRICAL systems. For electronics/PCB/semiconductors, see `skill_phd_electronics.md`.

---

## 1. Power Systems Fundamentals

### AC Power Theory
- **Real Power (P):** Watts (W) — actual work done. P = V × I × cos(phi)
- **Reactive Power (Q):** Volt-Amperes Reactive (VAR) — energy stored/released by inductors/capacitors. Q = V × I × sin(phi)
- **Apparent Power (S):** Volt-Amperes (VA) — total power delivered. S = V × I
- **Power Triangle:** S^2 = P^2 + Q^2, Power Factor (PF) = P/S = cos(phi)
- **Displacement PF:** Due to phase angle between V and I (inductive loads lag, capacitive loads lead)
- **Distortion PF:** Due to harmonic content. True PF = Displacement PF × Distortion PF
- **Leading vs Lagging:** Motors/transformers are lagging (inductive). Capacitors are leading. Most utility penalties apply to lagging PF < 0.9

### Three-Phase vs Single-Phase
- **Single-phase:** 2 wires (line + neutral). V_phase = V_line. Common: 100V (Japan), 220-240V (HK/EU/AU)
- **Three-phase (star/Y):** V_line = sqrt(3) × V_phase. E.g., 400V line-to-line = 230V phase-to-neutral (IEC)
- **Three-phase (delta):** No neutral. V_line = V_phase. Used for motor loads, transformers
- **Japan specifics:**
  - Residential: Single-phase 3-wire 100V/200V (centre-tapped transformer)
  - Commercial: Three-phase 200V (delta) or three-phase 4-wire 200V/100V
  - The 100V/200V split-phase system is unique to Japan — two 100V legs with 200V across them
- **Neutral current in balanced 3-phase:** Zero. In unbalanced: I_N = sqrt(I_a^2 + I_b^2 + I_c^2 - I_a×I_b - I_b×I_c - I_c×I_a)
- **With triplen harmonics (3rd, 9th, 15th):** Neutral current can EXCEED phase current (up to sqrt(3) × I_phase). Size neutral accordingly for LED/SMPS loads

### Transformer Theory and Sizing
- **Voltage ratio:** V1/V2 = N1/N2 (turns ratio)
- **kVA rating:** S = sqrt(3) × V_line × I_line / 1000 (three-phase)
- **Impedance voltage (Vz%):** Typically 4-6% for distribution transformers. Higher Vz = lower fault current but higher voltage drop
- **Losses:** No-load (iron/core) losses are constant. Load (copper) losses vary with I^2
- **Efficiency:** Max efficiency occurs when iron losses = copper losses (typically 50-75% loading)
- **Transformer sizing rule:** Total connected load × demand factor × diversity factor. Add 20-30% growth margin
- **Typical residential transformer:** 50-100 kVA for single dwelling, 500 kVA - 1 MVA for apartment building
- **Tap changers:** Off-load (OLTC) or on-load. Typically ±5% in 2.5% steps
- **K-factor transformers:** For harmonic-rich loads (K-4 for offices with PCs, K-13 for data centres)
- **Dyn11 vector group:** Most common for MV/LV distribution — 30 degree phase shift, allows unbalanced loads

### Power Quality
- **Harmonics:** Non-sinusoidal currents drawn by nonlinear loads (LED drivers, VFDs, SMPS, rectifiers)
  - **THD (Total Harmonic Distortion):** THD = sqrt(sum(I_h^2)) / I_1 × 100%. IEC 61000-3-2 limits for Class A/B/C/D equipment
  - **Dominant harmonics:** 3rd (150/180Hz), 5th (250/300Hz), 7th (350/420Hz)
  - **Effects:** Overheating transformers/neutrals, nuisance tripping, capacitor resonance, metering errors
  - **Mitigation:** Passive filters (LC tuned to specific harmonic), active harmonic filters, multi-pulse rectifiers (12/18/24 pulse)
- **Voltage sags:** Brief (0.5-30 cycles) reduction to 10-90% of nominal. Cause: motor starting, fault clearing. Fix: UPS, voltage regulators
- **Voltage swells:** Brief increase to 110-180% of nominal. Cause: load rejection, SLG fault on ungrounded system
- **Flicker:** Rapid voltage fluctuations causing visible light intensity changes. Cause: arc furnaces, large motor starts. Measured in Pst (short-term) and Plt (long-term)
- **Transients:** Sub-cycle high-voltage spikes. Cause: lightning, switching. Fix: SPDs

### Frequency: 50Hz vs 60Hz
- **50Hz regions:** Europe, UK, HK, mainland China, most of Asia, Africa, Australia
- **60Hz regions:** North America, Japan (eastern: 50Hz, western: 60Hz — unique split at Itoigawa-Shizuoka line)
- **Implications:**
  - Motor speed: RPM = 120f/p. A 2-pole motor: 3000 RPM at 50Hz, 3600 RPM at 60Hz
  - Transformer core: 50Hz transformers are ~20% larger (more iron needed for lower frequency)
  - 50Hz equipment on 60Hz: Generally works (slightly higher speed, better cooling). Reverse is problematic (overheating, saturation)
  - Capacitor reactive power: Qc = 2 × pi × f × C × V^2 — capacitor banks produce 20% more VAR at 60Hz
- **Japan frequency converter stations:** Frequency Conversion Stations at Sakuma (300MW), Shin-Shinano (600MW), Higashi-Shimizu (300MW) connect the 50/60Hz grids

---

## 2. Building Electrical Design

### Load Estimation and Demand Factors
- **Connected Load:** Sum of all equipment nameplate ratings
- **Demand Factor:** Ratio of maximum demand to connected load. Always ≤ 1.0
  - Residential lighting: 0.5-0.7
  - Residential small power: 0.3-0.5
  - Commercial office lighting: 0.7-0.9
  - Industrial motors: 0.6-0.8
- **Maximum Demand:** Connected load × demand factor

### Diversity Factors for Residential
- Diversity = maximum demand of combined loads / sum of individual maximum demands
- **Typical residential diversity factors:**
  - 2 apartments: 0.85
  - 5 apartments: 0.70
  - 10 apartments: 0.60
  - 20 apartments: 0.55
  - 50+ apartments: 0.45-0.50
- **After Diversity Maximum Demand (ADMD):** Per-unit demand used for bulk residential design
  - Small apartment (40-60m^2): 4-6 kVA ADMD
  - Medium apartment (80-120m^2): 6-10 kVA ADMD
  - Large house (150-250m^2): 10-18 kVA ADMD
  - Luxury smart home with EV charger: 15-25 kVA ADMD

### Load Scheduling (Spreadsheet Methodology)
A load schedule is the primary design document. For each circuit:

| Circuit | Description | Qty | Rating (W) | Total (W) | PF | VA | Demand Factor | Design (VA) | Phase |
|---------|------------|-----|-----------|-----------|----|----|--------------|------------|-------|
| C1 | Kitchen sockets | 6 | 200 | 1200 | 0.95 | 1263 | 0.5 | 632 | R |
| C2 | Oven | 1 | 6000 | 6000 | 1.0 | 6000 | 1.0 | 6000 | R |
| C3 | Lighting | 12 | 10 | 120 | 0.95 | 126 | 0.8 | 101 | S |
| C4 | AC outdoor unit | 1 | 3500 | 3500 | 0.85 | 4118 | 1.0 | 4118 | T |

**Steps:**
1. List every circuit with connected load
2. Apply power factor to get VA
3. Apply demand factor to get design VA
4. Balance across phases (for 3-phase supply)
5. Sum per phase to get phase maximum demand
6. Apply diversity to get ADMD for upstream sizing
7. Add future growth allowance (15-25%)

### Single-Line Diagram (SLD) Design
- Top-down representation: utility supply → meter → main switch → MSB → feeders → SDBs → final circuits
- Must show: breaker ratings, cable sizes, fault levels, earth connections
- Equipment symbology per IEC 60617
- Key information on SLD:
  - Incoming supply capacity (A) and fault level (kA)
  - Main switch/breaker rating and type
  - Bus bar rating
  - Each outgoing circuit: breaker type/rating, cable type/size/length, load description
  - Earth bar, neutral bar
  - Generator/UPS connection point (if applicable)

### Main Switchboard (MSB) Design
- **Incoming:** Main circuit breaker or switch-disconnector. Rating matches supply capacity
- **Bus bar rating:** ≥ maximum demand current. Standard ratings: 100A, 250A, 400A, 630A, 800A
- **Bus bar material:** Copper (most common) or aluminium. Copper: 1.2-1.5 A/mm^2 for enclosed bus bars
- **Form of separation (IEC 61439):**
  - Form 1: No separation — cheapest, residential
  - Form 2b: Separation of busbars from functional units — most commercial
  - Form 3b: Separation of busbars from functional units + separation between units — industrial
  - Form 4b: Full separation including outgoing terminals — data centres, critical
- **IP rating:** IP41 minimum for indoor, IP54+ for outdoor/plant rooms
- **Fault rating:** Bus bar and all devices must withstand prospective short circuit current (Isc). Typical residential: 6-10kA. Commercial: 25-50kA

### Sub-Distribution Board (SDB) Design
- Located close to loads to minimise cable runs
- Typical residential SDB: 12-24 ways (DIN rail modules)
- Each way = one breaker pole. A 3P breaker occupies 3 ways
- **Module width:** 17.5mm per IEC 60715 (DIN rail standard)
- Leave 20-30% spare ways for future circuits
- Label every circuit clearly. Circuit directory inside door cover

### Metering Arrangements
- **Direct metering:** CT-less, for loads ≤ 100A. Meter directly in series
- **CT metering:** Current transformers for loads > 100A. CT ratio (e.g., 200/5A, 400/5A)
- **Check metering:** Building owner's own meter to verify utility meter
- **Sub-metering:** Per-tenant or per-floor for cost allocation
- **Smart meters:** AMI with RS485/Modbus, pulse output, or Wi-Fi/cellular for remote reading
- **Japan specifics:** TEPCO/Hokkaido Electric supply meters. Smart meters (B-route) use Wi-SUN protocol for HEMS

### Emergency Power Systems
- **Generator sizing:**
  - kVA = (total essential load kW) / PF
  - Apply starting current multiplier for largest motor (typically 3-6× FLC)
  - Rule: generator kVA ≥ running load kVA + (largest motor starting kVA × 0.3)
  - **Fuel:** Diesel (most common for buildings), gas, dual-fuel
  - **Runtime:** Typically 8-24 hours fuel storage for commercial buildings
- **Automatic Transfer Switch (ATS):**
  - Transfer time: 10-15 seconds (standard), < 0.5 seconds (fast), 0ms (no-break with UPS)
  - Open transition (break before make) — standard for most buildings
  - Closed transition (make before break) — requires utility approval, synchronisation
  - Types: contactor-based (faster, less reliable), breaker-based (slower, more reliable)
- **Generator room requirements:** Ventilation (combustion air + cooling), exhaust system, fuel storage, fire suppression, vibration isolation, acoustic treatment

### UPS Sizing and Battery Calculations
- **UPS types:**
  - Offline/standby: Cheapest, 5-10ms transfer time. For PCs only
  - Line-interactive: Voltage regulation via autotransformer, 2-4ms transfer. For servers
  - Online double-conversion: Zero transfer time, best power quality. For data centres, critical loads
- **Sizing:** UPS kVA = total load W / (PF × efficiency). Add 20-25% headroom
- **Battery calculation:**
  - Capacity (Ah) = (Load W × Runtime hours) / (Battery V × DoD × Inverter efficiency)
  - DoD (Depth of Discharge): Lead-acid 50%, LFP 80%, NMC 80%
  - Temperature derating: Capacity drops ~1% per degree C below 25 degrees C
  - **Example:** 2000W load, 30 min runtime, 48V battery, LFP:
    Ah = (2000 × 0.5) / (48 × 0.8 × 0.92) = 28.3 Ah → select 30 Ah or higher
- **Battery types for UPS:**
  - VRLA (sealed lead-acid): 3-5 year life, cheapest. Standard for small UPS
  - Lithium (LFP): 10-15 year life, 50% lighter/smaller, higher cost. Increasingly standard
  - Wet cell (flooded lead-acid): 15-20 year life, requires maintenance room with ventilation

---

## 3. Cable Engineering

### Cable Types
- **PVC (Polyvinyl Chloride):** Max 70 degrees C. Cheapest, most common for building wiring. Emits toxic HCl smoke in fire
- **XLPE (Cross-linked Polyethylene):** Max 90 degrees C. Higher ampacity than PVC (~15-20% more). Better for high-load circuits
- **LSZH/LSOH (Low Smoke Zero Halogen):** Required in public buildings, tunnels, hospitals. More expensive but safer in fire
- **Armoured (SWA - Steel Wire Armoured):** XLPE/PVC with steel wire armour. For underground, outdoor, mechanical protection. Armour can serve as earth conductor (with supplementary CPC)
- **Flexible cables:** H05VV-F (light duty), H07RN-F (heavy duty rubber, outdoor)
- **Mineral Insulated (MI/MICC):** Copper sheath, magnesium oxide insulation. Inherently fire-rated (2+ hours). Expensive, difficult to terminate
- **Fire-rated cables:** Per IEC 60331 (circuit integrity). Maintain function during fire:
  - FP200 Gold (UK standard)
  - N2XH-FE180 (European)
  - Required for: emergency lighting, fire alarms, smoke extraction fans, firefighter lifts, sprinkler pumps

### Cable Sizing Methodology

**Step 1: Design Current (Ib)**
- Single-phase: Ib = P / (V × PF)
- Three-phase: Ib = P / (sqrt(3) × V × PF)

**Step 2: Protective Device Rating (In)**
- In ≥ Ib (select standard rating: 6, 10, 16, 20, 25, 32, 40, 50, 63, 80, 100A)

**Step 3: Current Carrying Capacity (Iz)**
- Iz ≥ In / (product of all derating factors)
- Select cable from ampacity tables (IEC 60364-5-52, Table B.52)

**Step 4: Derating Factors (correction factors):**
- **Ambient temperature (Ca):** Base = 30 degrees C. At 40C: Ca ≈ 0.87 (PVC), 0.91 (XLPE)
- **Grouping (Cg):** Multiple cables together reduce cooling:
  - 2 circuits: 0.80
  - 3 circuits: 0.70
  - 4 circuits: 0.65
  - 6 circuits: 0.57
  - 9 circuits: 0.50
  - 12 circuits: 0.45
- **Thermal insulation (Ci):** Completely surrounded: 0.5. One side touching: 0.75
- **Soil thermal resistivity (for buried cables):** Standard 2.5 K.m/W. Sandy soil may be 1.0, clay 1.2
- **Combined factor:** Cf = Ca × Cg × Ci
- **Required Iz:** Iz ≥ In / Cf

**Step 5: Voltage Drop Check**
- **Formula:** Vd = (mV/A/m × Ib × L) / 1000
- mV/A/m values from cable manufacturer tables (different for single-phase and three-phase)
- **Limits (IEC 60364):**
  - Lighting circuits: 3% of nominal voltage
  - Power circuits: 5% of nominal voltage
  - Total from transformer to final point: 4-5% recommended
- **For 230V single-phase, 3% limit = 6.9V, 5% limit = 11.5V**
- **Typical mV/A/m values (copper, PVC, single-phase):**
  - 1.5mm^2: 29 mV/A/m
  - 2.5mm^2: 18 mV/A/m
  - 4.0mm^2: 11 mV/A/m
  - 6.0mm^2: 7.3 mV/A/m
  - 10mm^2: 4.4 mV/A/m
  - 16mm^2: 2.8 mV/A/m
  - 25mm^2: 1.75 mV/A/m

**Example:** 32A oven circuit, 25m cable run, single-phase 230V
- Using 6mm^2 cable: Vd = (7.3 × 32 × 25) / 1000 = 5.84V = 2.5% — PASS (under 5%)
- Using 4mm^2 cable: Vd = (11 × 32 × 25) / 1000 = 8.8V = 3.8% — PASS but marginal

**Step 6: Short Circuit Rating**
- Cable must withstand fault current for duration of protective device clearing time
- Minimum size: A_min = I_fault × sqrt(t) / k
  - k = 115 for PVC/copper, 143 for XLPE/copper, 76 for PVC/aluminium
  - t = disconnection time of protective device (seconds)
- Example: 10kA fault, 0.1s clearing, PVC/copper: A_min = 10000 × sqrt(0.1) / 115 = 27.5mm^2

### Cable Tray and Conduit Sizing
- **Conduit fill ratio:** Maximum 40% of internal cross-section area (IEC standard)
- **Cable tray:** Cables in single layer: tray width = sum of cable diameters + 10% gap
- **Standard conduit sizes:** 20mm, 25mm, 32mm, 40mm, 50mm
  - 20mm conduit: 3× 2.5mm^2 T+E or 4× 1.5mm^2 singles
  - 25mm conduit: 3× 4mm^2 T+E or 6× 2.5mm^2 singles

### Cable Colour Codes

| Conductor | IEC 60446 (International) | Japan (JIS) | Old UK |
|-----------|--------------------------|-------------|--------|
| Line 1 (L1/R) | Brown | Red | Red |
| Line 2 (L2/S) | Black | White | Yellow |
| Line 3 (L3/T) | Grey | Blue | Blue |
| Neutral (N) | Blue | Black (or White) | Black |
| Earth (PE) | Green/Yellow | Green | Green/Yellow |

- **Japan residential:** Red and black are hot legs (100V each), white is neutral, green is earth
- **Single-phase IEC:** Brown (line), blue (neutral), green/yellow (earth)

### Fibre Optic for Building Infrastructure
- **Types:** Single-mode (OS2, yellow, long distance), Multi-mode (OM3/OM4, aqua, short distance)
- **Building backbone:** OS2 single-mode between floors/buildings. Minimum 12-core
- **Horizontal:** OM3/OM4 multi-mode to workstations if needed. Cat6A more common
- **Residential smart home:** Generally not needed — Cat6A sufficient. Consider 2× single-mode fibre to property boundary for future-proofing

---

## 4. Circuit Protection

### MCB (Miniature Circuit Breaker) — IEC 60898
- **Type B:** Trips at 3-5× In. For resistive loads (lighting, heaters, sockets). Standard residential
- **Type C:** Trips at 5-10× In. For moderate inductive loads (small motors, fluorescent, SMPS). Standard commercial
- **Type D:** Trips at 10-20× In. For high inrush loads (large motors, transformers, X-ray, welding)
- **Breaking capacity:** 6kA residential, 10kA commercial, 25-50kA industrial (or use MCCB)
- **Standard ratings (IEC):** 6, 10, 16, 20, 25, 32, 40, 50, 63A
- **Why Type B for LED lighting:** LED drivers have moderate inrush (~20-40× steady state for 0.5ms). Type B usually fine because the pulse is very short. If nuisance tripping occurs, use Type C or inrush current limiter

### MCCB (Moulded Case Circuit Breaker) — IEC 60947-2
- **Range:** 16A to 3200A
- **Adjustable thermal trip (Ir):** Typically 0.7-1.0× In
- **Adjustable magnetic trip (Im):** Typically 5-10× Ir
- **Higher breaking capacity:** 25-100+ kA
- **Used for:** Main incomers, large feeders, motor circuits, sub-main distribution
- **Electronic trip units:** Programmable L/S/I/G (long-time, short-time, instantaneous, ground fault)

### RCD/RCCB (Residual Current Device) — IEC 61008
- **30mA (Type AC or Type A):** Personal protection against electrocution. Trips when earth leakage current ≥ 30mA
  - Type AC: Detects sinusoidal AC fault currents only
  - Type A: Detects AC + pulsating DC fault currents. Required for circuits feeding rectifier loads (EV chargers, VFDs, washing machines, LED drivers)
  - Type B: Detects AC + pulsating DC + smooth DC. Required for EV chargers with on-board DC charging, some VFDs
  - Type F: Type A + frequency immunity. For VFD-fed motors
- **300mA:** Fire protection. Does NOT protect against electrocution
- **Nuisance tripping causes:** Long cable runs (natural leakage ~1mA per 100m), moisture, EMI filters in electronics, multiple circuits on one RCD
- **Best practice:** Maximum 6 circuits per 30mA RCD. Better: use RCBOs (one per circuit)

### RCBO (Combined RCD + MCB) — IEC 61009
- Combined overcurrent + earth leakage protection in one device
- One RCBO per circuit = best selectivity, fault on one circuit does not affect others
- More expensive but strongly recommended for residential
- Available in Type A and Type B
- Typical DB layout: Main switch (isolator or RCCB) → RCBOs for all final circuits

### Surge Protection Devices (SPD) — IEC 61643
- **Type 1 (Class I):** Lightning current arrester. 25-100kA (10/350 us waveform). Installed at building entry, after main switch
- **Type 2 (Class II):** Surge arrester. 20-40kA (8/20 us waveform). Installed at each distribution board
- **Type 3 (Class III):** Fine protection. 1.5-10kA. Installed at sensitive equipment (server rack, audio)
- **Cascading:** Type 1 + Type 2 + Type 3 provides layered protection. Coordination distance: ≥ 10m cable between stages (or use coordinated SPD sets)
- **Connection:** Line-to-neutral and neutral-to-earth (or line-to-earth in TT systems)
- **SPD mandatory** in many jurisdictions for new installations. Always install in areas with frequent lightning

### Discrimination/Selectivity
- **Goal:** Only the breaker closest to the fault should trip. Upstream breakers remain closed
- **Time grading:** Upstream breaker has intentional time delay. MCCB short-time delay setting
- **Current grading:** Upstream breaker has higher magnetic trip setting
- **Energy-based (let-through energy):** Downstream breaker limits I^2t to below upstream breaker's threshold
- **Full selectivity:** Discrimination maintained up to prospective fault current at that point
- **Partial selectivity:** Discrimination only up to a certain current (Isel). Above that, both trip
- **Manufacturer selectivity tables:** Always consult these — theoretical analysis alone is insufficient
- **Backup protection (cascading):** Lower-rated downstream breaker assisted by upstream breaker for faults above its solo breaking capacity. Must be tested/certified as a combination

### Arc Fault Detection Devices (AFDD) — IEC 62606
- Detects dangerous series and parallel arc faults in wiring
- Main cause of electrical fires: loose connections, damaged cables, rodent damage
- Mandatory in some jurisdictions for bedrooms (France, Germany)
- Recommended for: bedrooms, wooden structures, locations with combustible materials
- Typically combined with MCB or RCBO functionality
- Cost: ~3-5× a standard MCB. Worth it for timber-frame buildings (like Japan wood houses)

### Fuse Types
- **HRC (High Rupture Capacity):** For main incomers, transformer protection. Very fast at high fault currents
- **gG (general purpose):** Full-range protection — overload and short circuit
- **aM (motor):** Short circuit only, no overload protection (used with separate overload relay)
- **Cartridge fuses:** BS88, NH-type (blade), cylindrical
- **Advantage over breakers:** Higher breaking capacity (80-120kA), better discrimination characteristics, no mechanical wear
- **Disadvantage:** Must be replaced after operation, no remote indication (without accessory)

### Coordination Studies
- **Purpose:** Verify all protective devices operate selectively and within safe limits
- **Tools:** ETAP, SKM PowerTools, Ecodial (Schneider), xSpider (ABB/Siemens)
- **Plot:** Time-Current Curves (TCC) — log-log plot of trip time vs current for each device in series
- **Must verify:** No overlap of TCC curves between upstream and downstream devices across the full fault current range

---

## 5. Earthing & Bonding

### Earthing Systems (IEC 60364-1)
**Naming convention: [Supply side]-[Installation side]**
- **TN-S:** Separate neutral (N) and earth (PE) throughout. Cleanest earth. Standard for new installations
- **TN-C-S (PME):** Combined PEN conductor from supply, split to N and PE at building entry. Most common in UK/AU. Risk: broken PEN can make metalwork live
- **TN-C:** Combined PEN throughout. Only for fixed installations > 10mm^2. Not permitted in residential
- **TT:** No earth from supply. Installation has own earth electrode. Common in rural areas, France, Japan. Requires RCD on all circuits (earth fault loop impedance too high for overcurrent device to clear)
- **IT:** Supply isolated from earth (or high impedance connection). First fault = alarm only, second fault = trip. Used in hospitals (operating theatres), critical industrial processes

### Japan Earthing (JIS C 0364 / Electrical Installation Technical Standards)
- **Class A:** 10 Ohm or less. For high-voltage equipment (> 7kV)
- **Class B:** 150/Ig Ohm (Ig = ground fault current). For HV-LV transformer secondary
- **Class C:** 10 Ohm or less (or 500 Ohm if protected by 0.5s disconnection). For 300V+ LV metal enclosures
- **Class D:** 100 Ohm or less (or 500 Ohm if protected by 0.5s disconnection). For ≤ 300V LV metal enclosures. Most common for residential
- **Implementation:** Drive copper earth rod 1.5-2m into ground. Measure with earth resistance tester. If > 100 Ohm, add more rods or use chemical earthing

### Earth Electrode Types and Soil Resistivity
- **Rod electrodes:** Copper-bonded steel, 16mm diameter, 1.5-3m long. R ≈ rho / (2 × pi × L) × ln(4L/d)
- **Plate electrodes:** Buried copper plate. For low resistivity soil
- **Ring electrodes:** Bare copper conductor buried around building perimeter (common for lightning protection)
- **Foundation earth:** Conductor embedded in concrete foundation. Effective because concrete has low resistivity (~30-90 Ohm.m)
- **Soil resistivity (rho):**
  - Clay: 5-20 Ohm.m (excellent)
  - Loam/garden soil: 10-100 Ohm.m (good)
  - Sand: 50-1000 Ohm.m (poor)
  - Rock: 1000-10000 Ohm.m (very poor)
  - Volcanic soil (Japan): 100-500 Ohm.m (variable)
- **Improvement methods:** Bentonite filling, chemical rods, longer/multiple rods in parallel (spacing ≥ 2× rod length)

### Equipotential Bonding
- **Main bonding:** Connect all extraneous conductive parts to main earthing terminal:
  - Water pipes (within 600mm of entry)
  - Gas pipes (within 600mm of entry)
  - Structural steel
  - Oil pipes, HVAC ductwork
  - Main bonding conductor: ≥ 50% of main earth conductor, minimum 6mm^2 copper
- **Supplementary bonding:** Additional bonding in special locations:
  - Bathrooms: All metalwork within zones 0-3
  - Swimming pools: All metalwork
  - Medical locations: All metalwork in patient environment
  - Conductor: minimum 4mm^2 copper (or 2.5mm^2 if mechanically protected)

### Earth Fault Loop Impedance (Zs)
- **Zs = Ze + (R1 + R2)**
  - Ze: External earth fault loop impedance (supply side). Measured at origin. Typical TN-S: 0.35 Ohm. TN-C-S: 0.35 Ohm. TT: > 20 Ohm
  - R1: Resistance of line conductor from DB to fault point
  - R2: Resistance of CPC (circuit protective conductor) from fault point back to DB
- **Purpose:** Ensure fault current is high enough to trip breaker within required time
  - For 32A Type B MCB: Must trip in 0.4s (personal protection). Trip current = 5 × 32 = 160A. Max Zs = 230/160 = 1.44 Ohm
  - For TT system with 30mA RCD: Zs = 230/0.03 = 7667 Ohm max (easily achieved)
- **Tables of (R1+R2)/m** per cable combination available in standards and cable data sheets

### Touch Voltage and Step Voltage
- **Touch voltage (Ut):** Voltage between simultaneously accessible conductive parts during fault
  - Safe limit: 50V AC (dry conditions), 25V AC (wet/medical), 120V DC
  - Disconnection times: ≤ 50V → no time limit. > 50V → 0.4s (TN) or 0.2s (TT with RCD)
- **Step voltage (Us):** Voltage between feet 1m apart during ground fault or lightning strike
  - Relevant for: lightning protection, HV earth faults, outdoor substations
  - Mitigated by: ground mats, crushed rock surface layer, gradient control conductors

### Lightning Protection (IEC 62305)
- **Risk assessment:** Calculate R1-R4 risk components to determine if LPS required
- **LPS Classes:**
  - Class I: Highest protection (rolling sphere radius 20m, mesh 5×5m). For explosives, critical infrastructure
  - Class II: 30m sphere, 10×10m mesh. For hospitals, museums
  - Class III: 45m sphere, 15×15m mesh. For standard commercial
  - Class IV: 60m sphere, 20×20m mesh. For basic protection
- **Rolling sphere method:** Imagine a sphere of radius R rolling over the building. Anything the sphere touches is in the unprotected zone
- **Components:**
  - Air termination: Rods, wires, mesh on roof
  - Down conductors: Minimum 2, spaced per LPS class. Material: 50mm^2 copper or 8mm diameter copper rod
  - Earth termination: Ring earth electrode preferred, < 10 Ohm resistance
- **Surge protection (SPD Type 1)** always required when LPS is installed

---

## 6. Lighting Design

### Illuminance Levels (lux)

| Room Type | IEC/IES (lux) | JIS Z 9110 (lux) | Notes |
|-----------|--------------|-------------------|-------|
| Bedroom | 50-100 | 50-100 | Lower for sleep zones |
| Living room | 100-300 | 100-200 | Task lighting to 500 |
| Kitchen (general) | 150-300 | 200-500 | Countertop task: 500 |
| Kitchen (countertop) | 300-500 | 300-500 | Under-cabinet LED |
| Bathroom | 150-300 | 100-200 | Mirror task: 400 |
| Study/office | 300-500 | 300-750 | Desk task: 500 |
| Hallway/corridor | 50-100 | 50-100 | |
| Stairway | 100-150 | 100-150 | Safety lighting |
| Garage/workshop | 200-500 | 200-300 | Workbench: 500 |
| Exterior path | 5-20 | 5-10 | |
| Exterior entry | 50-100 | 50 | |

### Lighting Calculation
**Lumen Method (Room Index Method):**

**E = (N × F × UF × MF) / A**

- E = Required illuminance (lux)
- N = Number of luminaires
- F = Luminous flux per luminaire (lumens)
- UF = Utilization Factor (0.3-0.8, depends on Room Index and surface reflectances)
- MF = Maintenance Factor (0.7-0.9, accounts for dirt depreciation and lamp aging)
- A = Room area (m^2)

**Rearranged to find N:**
N = (E × A) / (F × UF × MF)

**Room Index (RI):** RI = (L × W) / (Hm × (L + W))
- L = room length, W = room width, Hm = mounting height above working plane (typically desk = 0.85m)
- RI determines the UF from manufacturer's CU tables

**Example:** Living room 6m × 4m, ceiling 2.7m, downlights at ceiling level
- Working plane 0m (floor level for living room), so Hm = 2.7m
- RI = (6 × 4) / (2.7 × (6 + 4)) = 24 / 27 = 0.89
- Assume UF = 0.45 (from CU table for RI 0.89 with 70/50/20 reflectances)
- MF = 0.8 (clean residential environment)
- Target E = 200 lux
- N = (200 × 24) / (F × 0.45 × 0.8) = 4800 / (0.36 × F)
- If each downlight is 800 lumens: N = 4800 / (0.36 × 800) = 16.7 → 16-18 downlights

### Coefficient of Utilization (CU)
- **Surface reflectances:** Ceiling (rho_c): 70-90% white, 50% light, 30% dark. Walls (rho_w): 50-70% light, 30-50% medium. Floor (rho_f): 20-30% typical
- **CU increases with:** Higher RI (bigger room), higher reflectances, more efficient luminaire distribution
- **Direct lighting (downlights):** CU 0.3-0.6. Higher uniformity ratio
- **Indirect lighting (uplight):** CU 0.15-0.35. Softer, fewer shadows
- **Direct/indirect (pendants):** CU 0.4-0.7. Best balance

### Luminaire Types
- **Recessed downlights:** Clean appearance, direct light. Standard residential choice. IC-rated for insulation contact
- **Surface-mounted panels:** Thin LED panels. Good for low ceilings. Even light distribution
- **Pendant/suspended:** Decorative, task or ambient. Height adjustable recommended
- **Track lighting:** Adjustable, flexible positioning. Good for display/accent
- **Cove/linear LED:** Indirect washing of walls/ceiling. Architectural quality. See LED strip section
- **Wall washers:** Even illumination of vertical surfaces. Gallery/retail
- **Bollards/ground recessed:** Outdoor path/landscape lighting. IP67 for ground recessed

### LED Driver Types
- **Constant Current (CC):** Fixed current (mA), variable voltage. For LED modules, COB LEDs. Typical: 350mA, 700mA, 1050mA. Most common for commercial luminaires
- **Constant Voltage (CV):** Fixed voltage (V), variable current. For LED strips. Typical: 12V, 24V, 48V. Current depends on strip length
- **Driver efficiency:** Good drivers > 90%. Check PF > 0.9 for commercial

### Dimming Methods
- **Phase-cut (leading edge/TRIAC):** Cheapest. Works with most existing wiring. Problems: minimum load requirement, flickering with some LED drivers, buzzing. For resistive and some LED loads
- **Phase-cut (trailing edge/ELV):** Smoother dimming for LED/ELV loads. Better compatibility. More expensive dimmers
- **0-10V (analog):** Separate 2-wire control cable from dimmer to driver. Simple, reliable. Industry standard for commercial. Linear dimming curve. No flicker
- **1-10V:** Similar to 0-10V but driver provides the voltage. At 1V = minimum brightness (not off). Separate switch needed for off
- **DALI (see below):** Digital protocol, most flexible, most expensive
- **PWM:** Digital pulse-width modulation. Direct to LED (not through mains driver). Used in WLED/smart controllers. Frequency > 1kHz to avoid visible flicker. 25kHz+ for video environments
- **Smart/wireless:** Zigbee, Z-Wave, Wi-Fi, Bluetooth. Through smart drivers/bulbs. No extra wiring

### DALI Protocol (IEC 62386)
- **Digital Addressable Lighting Interface:** Standardised lighting control protocol
- **Physical layer:** 2-wire bus (polarity-free), max 300m, up to 64 addresses per bus, 16 groups, 16 scenes
- **Communication:** Manchester encoding, 1200 baud, master-slave
- **Commands:** Direct arc power (0-254), group commands, scene recall, query status
- **DALI-2:** Extended commands, device types (input devices, sensors, buttons, not just luminaires), push buttons, sensors
- **D4i:** DALI-2 + power and data over a single cable inside luminaire. LED driver reports energy usage, operating hours, temperature
- **Advantages:** Individual luminaire control, scene setting, daylight harvesting, occupancy response, commissioning via software, feedback from luminaires (lamp failure, energy data)
- **Wiring:** Dedicated DALI bus cable (2-core, 1.5mm^2). NOT mains voltage. Can share cable tray with mains if rated cables used
- **Gateways:** DALI to KNX, DALI to BACnet, DALI to Wi-Fi/Zigbee. For integration with BMS or smart home

### Colour Temperature and CRI
- **CCT (Correlated Colour Temperature):**
  - 2700K: Warm white (cosy, residential, like incandescent)
  - 3000K: Warm white (standard residential/hospitality)
  - 4000K: Neutral white (office, commercial, kitchen task)
  - 5000K: Daylight (workshop, medical, colour-critical)
  - 6500K: Cool daylight (hospital, laboratory)
  - **Japan preference:** 5000K commonly used in residential (different cultural norm from Western preference for warm)
- **CRI (Colour Rendering Index):** 0-100 scale. How accurately colours appear under the light
  - CRI 80+: Minimum acceptable for residential
  - CRI 90+: Recommended for living spaces, retail, food display
  - CRI 95+: Premium for art, fashion, fine dining
  - R9 value: Red rendering specifically. Important for skin tones, food. Many "CRI 90" LEDs have poor R9
- **Tunable white (dim-to-warm):** CCT shifts warmer as dimmed (3000K→2200K). Mimics incandescent behaviour
- **Full colour tunable (RGBW/RGBWW):** Independent colour and white channels. For circadian, mood, feature lighting

### Circadian Lighting Design
- **Principle:** Align artificial light spectrum with natural daylight cycle to support human circadian rhythm
- **Morning/midday:** Higher CCT (4000-5000K), higher melanopic lux (blue-enriched), higher intensity
- **Evening:** Lower CCT (2700-2200K), low melanopic content, lower intensity
- **Melanopic lux:** Weighted illuminance relevant to circadian system. Different from photopic lux
- **Implementation:** Tunable white luminaires with automated scheduling. DALI or smart home integration
- **Standards:** WELL Building Standard v2 specifies melanopic lux targets

### Emergency Lighting (IEC 60598-2-22)
- **Maintained:** Emergency luminaire operates as normal lighting AND provides emergency lighting on mains failure. Always illuminated
- **Non-maintained:** Emergency luminaire only operates on mains failure. Contains battery, charges during normal operation
- **Sustained:** Luminaire with two lamps — one mains, one emergency. Emergency lamp activates on mains failure
- **Duration:** Minimum 1 hour (residential/small commercial), 3 hours (large commercial/public buildings), 8 hours (sleeping accommodation)
- **Illuminance:** Minimum 1 lux on escape routes (0.5 lux for anti-panic areas)
- **Placement:** At every change of direction, exit doors, stairways, intersections, near fire equipment, changes of level
- **Testing:** Monthly (flick test), annually (full duration test). Self-test luminaires with DALI reporting preferred
- **Wiring:** Fire-rated cable (FP200 or equivalent) from dedicated emergency lighting distribution board

### LED Strip Engineering
- **Popular LED ICs:**
  - WS2812B: 5V, RGB, 60mA/LED (20mA per colour), serial data (one broken LED kills chain)
  - WS2815: 12V, RGB, 50mA/LED, parallel data backup line (redundant), better for long runs
  - SK6812: 5V, RGBW variant available, similar to WS2812B with added white channel
  - COB LED strips: No visible dots, continuous light line. 24V, 10-15W/m
  - Constant-current strips: Built-in current regulation, less voltage drop sensitivity

- **Power Injection:**
  - 5V strips: Inject power every 1-2m (significant voltage drop)
  - 12V strips: Inject every 5m
  - 24V strips: Inject every 7-10m
  - 48V strips: Inject every 15-20m (best for long runs)
  - **Why:** Voltage drop causes colour shift (red dominates) and reduced brightness at far end
  - **Injection method:** Solder additional power wires at intervals, or use T-connectors

- **PSU Sizing:**
  - Total watts = Number of LEDs × watts per LED
  - Safety factor: Multiply by 1.2 (never run PSU at 100%)
  - Example: 300 LEDs × WS2812B × 0.06A × 5V = 90W. PSU: 90 × 1.2 = 108W → select 120W 5V PSU (24A)
  - Mean Well LRS/HLG series: Industry standard reliable PSUs. HLG series IP67 for outdoor

- **Voltage Drop in Long Runs:**
  - V_drop = I × R_cable × L (each direction)
  - For 5V: copper trace resistance on strip ~0.3 Ohm/m. At 3A: 0.3 × 3 = 0.9V/m — drops below operating voltage within 3m
  - **Solution:** Thicker gauge power injection wires (16-18 AWG), multiple injection points, use 12V/24V strips

- **Heat Dissipation:**
  - LED strips > 10W/m MUST use aluminium extrusion profiles
  - Extrusion provides: heat sinking, mechanical protection, diffuser for even light
  - Without heatsinking: LED junction temperature rises → reduced life, colour shift, eventual failure
  - Deep profiles for high-power strips (>15W/m), shallow profiles for accent (<10W/m)
  - Thermal paste/tape between strip and extrusion for best contact

- **WLED Controller:**
  - Open-source firmware for ESP32/ESP8266
  - Supports: WS2812B, WS2815, SK6812, APA102, and many more
  - Max LEDs: ~1500 per output (ESP32 with level shifter), multiple outputs for more
  - Features: 200+ effects, segments, presets, schedules, sync between controllers, MQTT, HTTP API, Home Assistant integration
  - **Limitations:** 5V logic level (ESP is 3.3V — use level shifter SN74HCT245), Wi-Fi range, no DALI integration
  - Power: Separate PSU for strips. ESP32 powered via USB or 5V regulator from strip PSU

---

## 7. Power Factor Correction

### Why PFC Matters
- **Utility penalties:** Most commercial tariffs penalise PF < 0.85 or 0.90. Surcharge 1-3% for each 0.01 below target
- **Cable sizing impact:** A load drawing 10kW at PF 0.7 draws 14.3kVA (62A at 230V). At PF 0.95: 10.5kVA (46A). The poor PF requires 35% larger cables
- **Transformer capacity:** Poor PF wastes transformer capacity. 1000kVA transformer at PF 0.7 delivers only 700kW
- **Voltage drop:** Higher current = more voltage drop in cables
- **System losses:** I^2R losses increase with higher current from poor PF

### Capacitor Bank Sizing
- **Required kVAR:** Q = P × (tan(phi_1) - tan(phi_2))
  - P = real power (kW)
  - phi_1 = angle for existing PF, phi_2 = angle for target PF
- **Example:** 200kW load, existing PF = 0.75, target PF = 0.95
  - tan(phi_1) = tan(acos(0.75)) = 0.882
  - tan(phi_2) = tan(acos(0.95)) = 0.329
  - Q = 200 × (0.882 - 0.329) = 110.6 kVAR → select 120 kVAR bank

### Automatic PFC Controllers
- **Steps:** Capacitor bank divided into steps (e.g., 6 steps of 20kVAR = 120kVAR total)
- **Controller:** Measures PF via CT on main incomer. Switches capacitor steps in/out to maintain target PF
- **Switching:** Contactors or thyristor-switched (faster response, no inrush). Thyristor for rapidly varying loads
- **Response time:** Contactor: 30-60 seconds. Thyristor: 20ms (1 cycle)
- **Anti-hunting:** Minimum switching interval to prevent rapid cycling (C/k setting)

### Harmonic Filters
- **Passive filters:** LC circuits tuned to specific harmonic frequency. Placed in parallel. Absorb harmonic current
  - 5th harmonic (250Hz at 50Hz): Most common target
  - Detuned reactors (7%): Added in series with PFC capacitors to prevent harmonic resonance. Standard practice
- **Active harmonic filters:** Electronic device that injects equal and opposite harmonic currents. Cancels harmonics in real-time
  - Expensive but effective across all harmonics
  - Typical for: data centres, hospitals, buildings with > 30% nonlinear loads

### LED Loads and PFC
- Most quality LED drivers include PFC circuit (PF > 0.9)
- Cheap LED drivers may have PF 0.5-0.7 — significant issue at scale
- A building with 200 LED luminaires at PF 0.6: effectively doubles the current drawn
- **Specify PF > 0.9** for all LED drivers in building specifications
- LED drivers are a source of harmonic currents (3rd, 5th) even with PFC. Size neutral conductors accordingly

---

## 8. Residential Electrical Design (Practical)

### Kitchen Circuits
- **Dedicated circuits (one appliance each):**
  - Oven: 32A RCBO (6mm^2 cable). Typically 6-8kW
  - Induction hob: 32A RCBO (6mm^2 cable). 7.2kW typical. Needs Type A RCD (pulsating DC)
  - Dishwasher: 16A RCBO (2.5mm^2 cable)
  - Washing machine: 16A RCBO (2.5mm^2 cable). Type A RCD
  - Tumble dryer: 16A RCBO (2.5mm^2 cable). Or 20A for larger units
  - Fridge/freezer: 16A RCBO (2.5mm^2 cable). Consider NOT on RCD if nuisance trip risk (food spoilage) — or use time-delayed RCD
- **General kitchen sockets:** 2× 20A ring circuits or radial circuits. Above worktop sockets for kettle, toaster, mixer
- **Island:** Floor socket or pendant from ceiling for island sockets. Plan conduit before slab pour

### Bathroom Zones (IEC 60364-7-701)
- **Zone 0 (inside bath/shower tray):** IPX7. Only SELV ≤ 12V AC permitted. No sockets, no switches
- **Zone 1 (above bath/shower to 2.25m height):** IPX4 (IPX5 if jets). SELV, fixed luminaires, water heaters, shower pumps
- **Zone 2 (0.6m outside Zone 1, to 2.25m height):** IPX4. As Zone 1 plus shaver sockets (isolation transformer), fixed appliances (Class II)
- **Outside zones (beyond Zone 2):** Standard installation rules apply. General sockets permitted
- **All circuits in bathroom:** 30mA RCD protection mandatory
- **Supplementary bonding:** Required unless ALL circuits have RCD protection AND main bonding is satisfactory (verified by Zs test)
- **Electric towel rails:** Fixed connection, not plug. In Zone 2 minimum, Class II (double insulated). IP44

### Outdoor Circuits
- **IP ratings for outdoor use:**
  - IP44: Splash-proof. Minimum for covered outdoor areas
  - IP55: Jet-proof. For exposed garden sockets
  - IP65: Dust-tight, jet-proof. For landscape lighting
  - IP67: Dust-tight, temporary immersion. For ground-recessed lights
  - IP68: Dust-tight, continuous immersion. For underwater lights (pond/pool)
- **Outdoor sockets:** Must be RCD protected (30mA). Weatherproof cover (IP44 when in use)
- **Garden lighting:** 12V or 24V SELV preferred (safe, no earth needed). If mains voltage: armoured cable or conduit, 0.5m minimum burial depth
- **Gate motors, irrigation:** Dedicated circuit, 16A RCBO, cable in conduit

### EV Charger Installation
- **Type 1 (J1772):** Single-phase, up to 7.4kW (32A at 230V). Mainly Japan/North America
- **Type 2 (Mennekes):** Single or three-phase, up to 22kW (32A 3-phase). Europe/HK/AU standard
- **Installation requirements:**
  - Dedicated circuit from DB (not shared)
  - 32A Type A or Type B RCD (Type B if charger has DC charging components — check manufacturer requirements)
  - 6mm^2 minimum cable (check voltage drop for long garage runs)
  - Earth rod may be required in TT systems
  - Load management: If supply limited, charger must reduce power when house demand is high (OCPP or smart charger feature)
- **Japan:** CHAdeMO (DC fast charge) for public. Residential typically 200V/30A dedicated circuit (Mode 2 or Mode 3)
- **Three-phase 22kW charger:** 32A 3-phase RCBO, 4mm^2 or 6mm^2 4-core + earth cable
- **Cable sizing example:** 32A charger, 15m from DB, single-phase 230V
  - 6mm^2: Vd = 7.3 × 32 × 15 / 1000 = 3.5V = 1.5% — PASS

### Smart Home Wiring Topology
- **Star topology (structured cabling):** ALL data cables home-run to central patch panel/server rack
  - Cat6A to every room (minimum 2 drops per room, 4 for office/living)
  - Cat6A to every AP location (ceiling mount, one per 40-50m^2)
  - Cat6A to every IP camera location
  - Cat6A to smart TV locations
  - Fibre to property boundary (future proof)
- **Power: Home run vs daisy chain:**
  - Lighting: Can daisy-chain on same circuit
  - Sockets: Ring (UK) or radial. Maximum 10 sockets per 20A circuit
  - Each smart home device zone should be on separately switchable circuit for easy isolation/restart
- **Dedicated circuits for server rack/NAS:**
  - 2× dedicated 16A circuits (redundancy)
  - UPS on one circuit, direct on other
  - Consider separate earth for electronics (clean earth) — but MUST be bonded to main earth at one point
- **Conduit everywhere:** Install conduit during build even if not all cables pulled. 25mm conduit for data, 20mm for power. Label every conduit at both ends

### PoE Power Budget Calculations
- **PoE standards:**
  - 802.3af: 15.4W per port (12.95W available at PD), Class 0-3
  - 802.3at (PoE+): 30W per port (25.5W at PD), Class 4
  - 802.3bt (PoE++): 60W Type 3 / 100W Type 4 per port
- **Power budget = Switch total PoE budget - sum of all PD power draws**
- **Example:** 24-port PoE+ switch with 370W budget
  - 8× IP cameras at 15W each = 120W
  - 6× WiFi APs at 25W each = 150W
  - 4× VoIP phones at 7W each = 28W
  - Total: 298W out of 370W budget — 72W remaining (19% headroom) — OK
- **Cable length:** Maximum 100m for all PoE standards. Power loss increases with distance (~4W loss over 100m for PoE+)
- **Cable quality:** Use Cat6A for PoE++ (Type 3/4). Thicker conductors (23AWG vs 24AWG) reduce heating
- **PoE for smart home:** WiFi APs, IP cameras, intercom panels, Zigbee/Z-Wave hubs, small displays, door stations

### Floor Heating Circuits
- **Power density:**
  - Primary heating: 120-200 W/m^2 (depending on insulation, climate, floor type)
  - Comfort heating (supplementary): 80-120 W/m^2
  - Bathroom: 150-200 W/m^2
- **Total power:** Heated area × power density. Not the full room area — exclude under fixed furniture
- **Circuit sizing:** Floor heating typically 150W/m^2, 10m^2 bathroom = 1500W = 6.5A at 230V → 10A MCB, 1.5mm^2 cable
- **Thermostat wiring:** Floor sensor (NTC thermistor) + room air sensor. Run 2-core cable to thermostat + sensor cable to floor
- **Japan-specific:** Hokkaido homes commonly use floor heating as primary heating. Often hydronic (hot water) rather than electric for whole-house. Electric mats for spot heating (washroom, kitchen, entrance)
- **Maximum floor surface temperature:** 29 degrees C for occupied spaces (IEC/JIS)
- **Under-floor heating and RCD:** Required if heating element below floor with moisture risk. 30mA RCBO

### Heat Pump Electrical Requirements
- **Air-source heat pump (residential):** 2-6kW electrical input for 6-18kW heat output (COP 3-4)
- **Circuit sizing:** Typically 20A or 32A dedicated circuit depending on compressor size
  - Small (2-3kW): 16A RCBO, 2.5mm^2
  - Medium (3-5kW): 20A RCBO, 4mm^2
  - Large (5-8kW): 32A RCBO, 6mm^2
- **Starting current:** Compressor inrush 6-8× FLC for direct-on-line. Inverter-driven units have soft start (1.5-2× FLC)
- **Type C MCB** recommended for compressor circuits (inrush tolerance)
- **Three-phase option:** For units > 5kW, three-phase more balanced and lower current per phase
- **Outdoor unit location:** Ensure cable route to outdoor unit planned. Weatherproof isolator at unit required

---

## 9. Energy Efficiency

### Building Energy Codes
- **Japan 省エネ基準 (Energy Conservation Standards):**
  - Building Energy Efficiency Act (2017, major revision 2025)
  - Primary energy consumption standard: UA value (average heat transmission coefficient) ≤ 0.46 W/m^2K for Hokkaido (Zone 1-2)
  - BELS rating system (Building Energy Labeling System): 5-star scale
  - ZEH (Net Zero Energy House): Target for new residential from 2030
  - Mandatory for buildings > 300m^2 (from April 2025: all new buildings)
- **General principles:**
  - LED lighting throughout (7-15W/m^2 general lighting vs 20-30W/m^2 for fluorescent)
  - High-efficiency heat pumps (COP > 4)
  - Solar PV + battery for self-consumption
  - Demand-controlled ventilation
  - Occupancy-based lighting control (DALI + PIR sensors)

### Solar PV System Design
- **Panel sizing:**
  - Annual energy target (kWh) / (peak sun hours × 365 × system loss factor)
  - Peak sun hours (PSH): Tokyo 3.5-4.5 kWh/m^2/day, Niseko 3.0-3.8 kWh/m^2/day
  - System loss factor: 0.75-0.85 (accounts for temperature, shading, inverter efficiency, soiling)
- **String sizing:**
  - Voc at minimum temperature must be < inverter max DC voltage
  - Vmp at maximum temperature must be within inverter MPPT range
  - Temperature coefficients: Voc ≈ -0.3%/degree C. At -20 degrees C (Niseko winter): Voc increases ~13.5%
  - Example: 400W panel, Voc = 49V, Vmp = 41V. At -20 degrees C: Voc = 49 × 1.135 = 55.6V
  - If inverter max = 600V DC: max string length = 600 / 55.6 = 10 panels
  - If MPPT range 100-500V: min string = 100 / 41 = 3 panels, max = 500 / 55.6 = 9 panels
- **Inverter selection:**
  - String inverter: One inverter for entire array. Cheapest, single point of failure
  - Micro-inverters: One per panel. Best for shading, individual monitoring, no DC high voltage, more expensive
  - Power optimizers + string inverter (SolarEdge): Panel-level MPPT with centralised inverter
  - **Sizing:** Inverter AC rating typically 0.8-1.0× total DC panel rating (DC/AC ratio)
- **Net metering (Japan):** Feed-in Tariff (FIT) has decreased over years. Self-consumption now more economical with battery storage

### Battery Storage
- **LFP (Lithium Iron Phosphate):**
  - Cycle life: 4000-6000 cycles at 80% DoD
  - Calendar life: 15-20 years
  - Operating temp: -20 to 55 degrees C
  - Safer: No thermal runaway risk under normal conditions
  - Lower energy density (heavier/larger) but best for stationary storage
  - Example: Tesla Powerwall (13.5kWh), BYD HVS/HVM
- **NMC (Nickel Manganese Cobalt):**
  - Cycle life: 2000-3000 cycles
  - Higher energy density (smaller/lighter)
  - Slightly higher thermal runaway risk
  - Example: LG RESU, some Tesla products
- **Inverter types:**
  - Hybrid inverter: Single unit handles PV + battery + grid. Most common for new installs
  - AC-coupled: Separate PV inverter + battery inverter. Better for retrofit. Less efficient (DC-AC-DC conversion)
  - DC-coupled: Battery connected on DC side of PV inverter. More efficient but less flexible
- **Sizing:**
  - Usable capacity: Battery kWh × DoD × round-trip efficiency (typically 0.90-0.95)
  - Daily consumption to cover: Typically evening/night load for self-consumption optimisation
  - Example: 15kWh daily usage, want to cover 6pm-6am (50% = 7.5kWh). At 90% efficiency and 90% DoD: battery = 7.5 / (0.9 × 0.9) = 9.3kWh → select 10kWh battery

### Energy Monitoring
- **CT clamps (Current Transformer):** Non-invasive current measurement. Clip around cable
  - Split-core CT: Easy installation, lower accuracy. Typical 100A:50mA
  - Solid-core CT: Better accuracy, must disconnect cable to install
- **Smart energy monitors:** Sense, Emporia Vue, Shelly EM, IoTaWatt
  - IoTaWatt: Open-source, 14 CT inputs, local logging, HTTP API. Excellent for smart home integration
- **Modbus energy meters:** DIN-rail mounted, pulse or RS485 output. Integrate with Home Assistant, Grafana
  - Eastron SDM120/SDM630: Popular, affordable, Modbus RTU
- **Monitoring integration:** MQTT → Home Assistant → Grafana dashboards for historical analysis

### Demand Response and Load Shedding
- **Principle:** Reduce non-essential loads during peak demand or high tariff periods
- **Smart home implementation:**
  - EV charger: Shift to off-peak (timer or grid-signal based)
  - Battery discharge during peak, charge during off-peak
  - Hot water cylinder: Heat during solar generation or off-peak
  - Pool pump, floor heating: Schedulable loads
- **HEMS (Home Energy Management System):** Japan standard for coordinating solar, battery, EV, appliances
  - ECHONET Lite: Japanese smart home protocol for HEMS appliance communication

---

## 10. Design Documentation

### Electrical Design Package Contents

1. **Single-Line Diagrams (SLD):**
   - System-level: Utility supply → transformer → MSB → SDBs
   - Detail-level: Each distribution board showing every circuit
   - Include: cable sizes, breaker types/ratings, fault levels, earth connections

2. **Floor Plan Layouts:**
   - Socket positions (single/double/USB, height AFF)
   - Switch positions (with switch-light relationship noted)
   - Light fitting positions (with type designation)
   - Distribution board locations
   - Cable routes (if specified)
   - Symbols per IEC 60617
   - **Heights (typical):**
     - Sockets: 300mm AFF (standard), 450mm (accessible), 1050-1200mm (kitchen worktop)
     - Switches: 1000-1200mm AFF (standard), 900mm (accessible/Japan standard)
     - Data sockets: Same height as power sockets, or 300mm in general areas

3. **Cable Schedule:**
   - Circuit reference, cable type, size, number of cores, length, route, containment type

4. **Load Schedule:**
   - Per distribution board. See Section 2 format
   - Phase allocation and balance

5. **Panel Schedule (DB Schedule):**
   - Way number, circuit description, breaker type/rating, cable size, load
   - Spare ways clearly shown
   - Phase allocation (for 3-phase boards)

6. **Lighting Schedule:**
   - Luminaire tag, type, manufacturer, wattage, lumen output, CCT, CRI, IP rating, mounting, dimming type, quantity per room

7. **Equipment Schedule:**
   - All electrical equipment: ACs, water heaters, pumps, motors, etc.
   - Rating, supply requirement, control requirement

### Software Tools
- **AutoCAD Electrical:** Industry standard for electrical drawings. Schematic + panel layout
- **Revit MEP:** BIM-based. 3D model with clash detection. Standard for large buildings
- **DIALux / DIALux Evo:** Free lighting design software. Calculates illuminance from luminaire photometric data (IES/LDT files). 3D visualisation. Standard in lighting industry
- **Ecodial (Schneider) / xSpider (ABB):** Free switchgear sizing and coordination tools
- **ETAP / SKM:** Power system analysis — load flow, short circuit, coordination, arc flash
- **RELUX:** Alternative to DIALux for lighting design

### As-Built Documentation
- Updated drawings reflecting what was actually installed (not just designed)
- Red-line markups during construction, then formally updated post-completion
- Include: test certificates (insulation resistance, earth fault loop, RCD trip times, continuity)
- Operation and maintenance manuals for all equipment
- **Critical for smart homes:** Wiring topology diagram showing all network infrastructure, controller locations, integration points

---

## 11. Standards Reference

### IEC Standards
| Standard | Title | Key Content |
|----------|-------|-------------|
| IEC 60364 | Low voltage electrical installations | The master standard. 7 parts covering design, selection, inspection |
| IEC 60364-4-41 | Protection against electric shock | ADS (automatic disconnection of supply), SELV, PELV |
| IEC 60364-4-43 | Protection against overcurrent | Cable protection, overload, short circuit |
| IEC 60364-5-52 | Wiring systems | Cable sizing, installation methods, ampacity tables |
| IEC 60364-5-54 | Earthing arrangements | Earthing, bonding, protective conductors |
| IEC 60364-7-701 | Bathrooms | Zone definitions, IP requirements |
| IEC 60364-7-722 | EV charging | Specific requirements for EVSE installations |
| IEC 61439 | Switchgear assemblies | Design verification, type testing, forms of separation |
| IEC 60529 | IP ratings | Ingress Protection classification |
| IEC 60898 | MCBs | Type B/C/D characteristics, breaking capacity |
| IEC 60947-2 | MCCBs | Industrial circuit breakers |
| IEC 61008 | RCCBs | Residual current devices |
| IEC 61009 | RCBOs | Combined RCD + MCB |
| IEC 62305 | Lightning protection | Risk assessment, LPS design |
| IEC 62386 | DALI | Digital lighting control protocol |
| IEC 62606 | AFDDs | Arc fault detection devices |
| IEC 61643 | SPDs | Surge protection devices |

### Japanese Standards (JIS)
| Standard | Title | Key Content |
|----------|-------|-------------|
| JIS C 3307 | 600V vinyl insulated wire (IV) | Standard building wire |
| JIS C 3312 | 600V vinyl insulated cables (VVF) | Flat cable, most common in residential |
| JIS C 3605 | 600V XLPE insulated cables (CV) | Higher current capacity |
| JIS C 8201 | Low-voltage switchgear | Circuit breakers, contactors |
| JIS C 0364 | Electrical installations of buildings | Based on IEC 60364, with Japanese modifications |
| JIS Z 9110 | Illuminance standards | Recommended lighting levels |

### Japanese Electrical Installation Technical Standards (電気設備技術基準)
- Separate from JIS. Set by METI (Ministry of Economy, Trade and Industry)
- Covers: safety, earthing classes (A/B/C/D), insulation resistance requirements, wiring methods
- **Insulation resistance (at DB):**
  - 300V or less to ground: ≥ 0.1 MOhm (when measured with 125V insulation tester) — for SELV/PELV
  - 300V or less: ≥ 0.2 MOhm (150V or less to ground circuits) or ≥ 0.4 MOhm (150-300V to ground)
  - 300V+: ≥ 0.4 MOhm
- **Licensed electrician required:** First-class (第一種電気工事士) for 500V+ or large buildings, Second-class (第二種電気工事士) for general LV residential

### AS/NZS 3000 (Wiring Rules — for comparison)
- Australian/New Zealand standard. Often referenced alongside IEC
- Notable differences from IEC: RCD on all socket outlets mandatory, different cable sizing tables, specific earthing requirements for PME (TN-C-S) systems
- Cable sizing method similar to IEC but with Australian-specific installation method tables and derating factors

---

## 12. Practical Formulas Quick Reference

### Power Calculations
```
Single-phase:
  P (W) = V × I × cos(phi)
  S (VA) = V × I
  Q (VAR) = V × I × sin(phi)
  I = P / (V × cos(phi))

Three-phase:
  P (W) = sqrt(3) × V_line × I_line × cos(phi)
  S (VA) = sqrt(3) × V_line × I_line
  I_line = P / (sqrt(3) × V_line × cos(phi))

Power Factor:
  PF = cos(phi) = P / S
  Q_compensation (kVAR) = P × (tan(phi_1) - tan(phi_2))
```

### Cable Sizing
```
Design current:
  Ib = P / (V × PF)                          [single-phase]
  Ib = P / (sqrt(3) × V × PF)                [three-phase]

Required cable capacity:
  Iz ≥ In / (Ca × Cg × Ci)

Voltage drop:
  Vd = (mV/A/m × Ib × L) / 1000             [volts]
  Vd% = Vd / V_nominal × 100                  [percent]

Short circuit minimum cable size:
  A_min (mm^2) = I_fault × sqrt(t) / k
  k = 115 (PVC/Cu), 143 (XLPE/Cu), 76 (PVC/Al)
```

### Earth Fault Loop
```
Zs = Ze + (R1 + R2)
Maximum Zs = V_nominal / I_trip_of_device
  For 32A Type B MCB: Zs_max = 230 / (5 × 32) = 1.44 Ohm
  For 30mA RCD: Zs_max = 230 / 0.03 = 7667 Ohm
```

### Lighting Calculation
```
Lumen method:
  N = (E × A) / (F × UF × MF)
  E = illuminance (lux)
  A = area (m^2)
  F = lumens per luminaire
  UF = utilisation factor (from CU tables, 0.3-0.8)
  MF = maintenance factor (0.7-0.9)

Room Index:
  RI = (L × W) / (Hm × (L + W))
  Hm = luminaire height - working plane height
```

### LED Strip Power
```
Total power (W) = Number of LEDs × power per LED (W)
PSU size (W) = Total power × 1.2 (safety factor)

WS2812B: 0.3W per LED (5V × 0.06A), 18W/m at 60 LEDs/m
WS2815:  0.6W per LED (12V × 0.05A), 36W/m at 60 LEDs/m
COB strip: 8-20W per metre depending on density

Voltage drop per metre ≈ I_total × R_trace/m
  Typical strip trace: 0.2-0.5 Ohm/m
```

### PoE Power Budget
```
Available PoE budget = Switch total PoE watts
Required budget = sum(each PD watts × 1.1 safety)
Remaining = Available - Required (keep > 15% headroom)

Max cable power loss ≈ I^2 × R × 2 (both conductors)
  Cat6A 100m: ~6.6 Ohm per pair. At 600mA: 0.6^2 × 6.6 × 2 = 4.75W loss
```

### Generator Sizing
```
kVA = Total essential load (kW) / PF
Starting surge allowance:
  kVA_gen ≥ Running kVA + (Largest motor kVA × starting multiplier × 0.3)
  Starting multiplier: DOL = 6×, Star-Delta = 2×, VFD = 1.5×

Fuel consumption (diesel): ~0.25 L/kWh at 75% load
Tank size (L) = kW × 0.25 × runtime hours × 1.1
```

### Battery / UPS
```
Battery capacity (Ah):
  Ah = (Load_W × Runtime_hours) / (V_battery × DoD × efficiency)
  DoD: Lead-acid 0.5, LFP 0.8, NMC 0.8
  Efficiency: 0.90-0.95 (inverter)

UPS kVA rating:
  kVA = Total load (W) / (PF × efficiency)
  Add 20-25% headroom

Runtime at partial load:
  Runtime ≈ Rated_runtime × (Rated_load / Actual_load) × 0.85
  (0.85 factor for Peukert effect on lead-acid; ~0.95 for lithium)
```

### Transformer Sizing
```
kVA = Total connected load (kW) × Demand Factor / PF
Add growth margin: kVA_selected ≥ kVA_calculated × 1.2

Voltage regulation:
  Vr% = (Vz% × cos(phi)) for resistive loads (approx.)
  Full formula: Vr% = Vz_r% × cos(phi) + Vz_x% × sin(phi)
  where Vz_r = resistive component, Vz_x = reactive component

Transformer losses:
  Total loss = No-load loss + (Load factor^2 × Full-load copper loss)
  Max efficiency at load factor = sqrt(P_iron / P_copper)
```

### Earth Electrode Resistance
```
Single rod:
  R = (rho / (2 × pi × L)) × ln(4L / d)
  rho = soil resistivity (Ohm.m)
  L = rod length (m)
  d = rod diameter (m)

Two rods in parallel (spacing ≥ 2L):
  R_total ≈ R_single / 2

Ring electrode (radius r, depth h):
  R = (rho / (2 × pi^2 × r)) × ln(2 × pi × r / sqrt(A_conductor × h))
```

### Quick Mental Estimates
```
Rule of thumb — cable size for copper at 230V single-phase:
  1.5mm^2: up to 16A, max 20m for 3% Vd
  2.5mm^2: up to 20A, max 25m for 3% Vd
  4.0mm^2: up to 25A, max 30m for 3% Vd
  6.0mm^2: up to 32A, max 35m for 3% Vd
  10mm^2:  up to 40A, max 45m for 3% Vd
  16mm^2:  up to 63A, max 50m for 3% Vd
  25mm^2:  up to 80A, max 55m for 3% Vd

Watts per m^2 (rough building loads):
  Residential: 30-60 W/m^2
  Office: 50-80 W/m^2
  Retail: 40-80 W/m^2
  Data centre: 500-2000 W/m^2

1 kVA ≈ 4.2A at 240V single-phase
1 kVA ≈ 1.4A at 415V three-phase
```

---

## Cross-References
- For electronics/PCB/semiconductors: `skill_phd_electronics.md`
- For IoT/smart home protocols: `skill_phd_iot_smarthome.md`
- For networking/PoE infrastructure: `skill_phd_networking.md`
- For embedded controllers (ESP32/WLED): `skill_phd_embedded.md`
- For mechanical (HVAC, heat transfer): `skill_phd_mechanical.md`
- For Griffin House smart home project: `griffin_house.md`, `smarthome_app.md`
- For real estate (Japan building context): `skill_phd_real_estate.md`
