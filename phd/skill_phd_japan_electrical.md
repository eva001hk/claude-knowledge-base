---
name: Top 10 University PhD-Level Japanese Electrical Engineering & Building Codes
description: Top 10 uni PhD — Japanese electrical standards (PSE/JIS/JEAC), building codes, 100V/50Hz Hokkaido specifics, smart home regs, LED/WLED compliance for residential construction
type: reference
---

# Top 10 University PhD-Level Japanese Electrical Engineering Standards, Building Codes & Smart Home Compliance

**Curriculum internalized from:** University of Tokyo, Tokyo Institute of Technology, Kyoto University, Osaka University, Tohoku University, Waseda University, Keio University, Hokkaido University, ETH Zurich, MIT

Comprehensive reference for residential smart home installations in Japan, with emphasis on Hokkaido (Niseko area). All regulation numbers and standards current as of 2026.

---

## 1. Japanese Electrical Standards & Codes

### 1.1 Electrical Appliance and Material Safety Law (電気用品安全法 / PSE)

The PSE (Product Safety Electrical Appliance & Materials) mark is **mandatory** for all electrical products sold/used in Japan, governed by METI (Ministry of Economy, Trade and Industry).

**Two categories:**
- **◇PSE (Diamond PSE)** — "Specified Electrical Appliances" (特定電気用品): high-risk items requiring third-party testing by a Registered Conformity Assessment Body (登録検査機関). Includes:
  - Power cables, cords, plugs
  - Circuit breakers (配線用遮断器)
  - Fuses
  - Transformers (certain types)
  - LED lamps with integrated ballast (certain wattages)
  - Switches rated >30V

- **◯PSE (Circle PSE)** — "Non-Specified Electrical Appliances" (特定電気用品以外の電気用品): self-declaration by manufacturer. Includes:
  - LED luminaires (some categories)
  - Power supplies/adapters
  - Extension cords
  - Most consumer electronics

**Critical for smart home imports:**
- Any device plugged into a Japanese outlet MUST have PSE mark
- Foreign-sourced LED drivers, power supplies, and smart devices without PSE are **illegal to sell** and technically non-compliant for commercial installations
- **Workaround for custom installs:** Extra-low voltage equipment (under 30V DC) downstream of a PSE-certified power supply does not itself require PSE. This means:
  - PSE-certified 100VAC→12/24VDC power supply: **required**
  - WLED controllers operating at 12/24VDC: **no PSE needed** (they never touch mains)
  - WS2815 LED strips at 12VDC: **no PSE needed**
  - ESP32 boards powered via USB or PoE: **no PSE needed** (PoE injector/switch needs PSE)

**Enforcement:** METI can inspect, issue recall orders, and impose penalties (up to 1 year imprisonment or 1M JPY fine) for non-compliant products.

### 1.2 Japan Electrotechnical Standards & Codes

**Hierarchy of standards bodies:**
- **JIS (Japanese Industrial Standards)** — administered by JISC under METI. Covers product specs.
- **JEC (Japan Electrotechnical Committee)** — technical standards for power equipment.
- **JEAC (Japan Electric Association Code)** — codes of practice for installation/wiring.
- **IEC adoption:** Japan increasingly harmonizes with IEC standards; many JIS C standards are direct adoptions of IEC equivalents (e.g., JIS C 60364 series ≈ IEC 60364).

**Key standards for residential electrical:**

| Standard | Scope |
|----------|-------|
| JIS C 60364 | Low-voltage electrical installations (IEC 60364 adoption) |
| JEAC 8001 | Interior Wiring Regulations (内線規程) — the "bible" for wiring |
| JIS C 8201 | Low-voltage switchgear and controlgear (breakers, switches) |
| JIS C 8303 | Plugs and outlets (receptacles) |
| JIS C 3307 | IV cables (indoor vinyl insulated) |
| JIS C 3342 | VVF cables (vinyl-vinyl flat) — standard residential cable |
| JIS C 3605 | CVV cables (control cables) |
| JIS C 3662 | EM-EEF cables (eco-friendly, halogen-free) |
| JIS C 8105 | Luminaires (general requirements) |
| JIS C 8154 | LED modules for general lighting |
| JIS C 8156 | LED lamps with integrated control gear |
| JIS C 8147 | Lamp controlgear (LED drivers) |

### 1.3 Interior Wiring Regulations (内線規程 JEAC 8001)

JEAC 8001 is the primary code governing how electrical wiring is installed in buildings. Published by the Japan Electric Association (JEA). Updated periodically (latest edition check with JEA).

**Key provisions:**

#### Voltage
- **Standard residential:** 100V single-phase, 2-wire (単相2線式 100V)
- **Higher capacity circuits:** 200V single-phase, 2-wire (単相2線式 200V) — used for:
  - Air conditioning (エアコン)
  - IH cooking heaters
  - Large water heaters
  - EV charging
- **Supply:** Single-phase 3-wire (単相3線式) 100V/200V from utility transformer

#### Frequency
- **Hokkaido: 50Hz** (東日本 = East Japan)
- West Japan (Osaka, Kyushu): 60Hz
- The 50/60Hz boundary runs through central Honshu (Shizuoka/Niigata area)
- **Practical impact:** Most modern switching power supplies and LED drivers are 50/60Hz universal. Old magnetic transformers may not be. ALWAYS verify "50/60Hz" or "50-60Hz" on any imported equipment.

#### Cable Standards
- **VVF (ビニル絶縁ビニルシースケーブル平形):** Most common residential cable. JIS C 3342.
  - VVF 1.6mm 2-core: standard lighting/outlet circuits (15A)
  - VVF 2.0mm 2-core: 20A circuits (kitchen, high-load)
  - VVF 2.0mm 3-core: 200V circuits, 3-way switch circuits
- **EM-EEF (エコケーブル):** Eco-friendly replacement for VVF. Halogen-free, low-smoke. JIS C 3662. Increasingly specified for new construction, especially in Hokkaido where building codes may encourage/require them.
- **IV (ビニル絶縁電線):** Single conductor, used inside conduit. JIS C 3307.
- **CVV (制御用ビニル絶縁ビニルシースケーブル):** Multi-core control cable. For signal/control wiring.
- **Cat6 UTP/STP:** Not covered by JIS C electrical standards but follows TIA-568 / ISO 11801. For structured cabling, follow JIS X 5150 (generic cabling for premises).

#### Circuit Design
- **Branch circuits (分岐回路):**
  - 15A circuits: VVF 1.6mm, 15A breaker, standard outlets
  - 20A circuits: VVF 2.0mm, 20A breaker, dedicated outlets (kitchen, laundry)
  - 200V dedicated circuits: individual breakers, specific outlet types
- **Maximum outlets per circuit:** JEAC 8001 recommends max 10-12 outlets per 15A circuit
- **Dedicated circuits required for:** AC, kitchen appliances >1kW, bathroom heater, washing machine
- **Arc fault protection (AFCI/AFDD):** Not yet mandated in Japan residential (unlike US NEC 2020), but available and recommended

#### Grounding (接地)
Japan uses a lettered grounding classification system:

| Class | Resistance | Application |
|-------|-----------|-------------|
| A種接地 (Class A) | ≤10Ω | High-voltage equipment |
| B種接地 (Class B) | Calculated | Transformer secondary neutral |
| C種接地 (Class C) | ≤10Ω | 300V+ low-voltage metal enclosures |
| **D種接地 (Class D)** | **≤100Ω** | **Standard for 300V and below — residential** |

- **D-Class grounding** is the standard for residential installations
- Ground wire: typically 1.6mm green/green-yellow IV wire
- Modern Japanese outlets increasingly include ground terminals (アース端子), but many older buildings lack them
- **For a new-build in Niseko:** Install grounding throughout. Ground rods in Hokkaido soil may need special attention due to frost depth (1.0-1.2m in Niseko area). Drive ground rods below frost line or use chemical ground enhancement.
- **ELB (Earth Leakage Breaker / 漏電遮断器):** Mandatory on wet-area circuits (bathroom, outdoor, kitchen near water). Sensitivity: 30mA, 0.1s trip time. Recommended on all circuits.

### 1.4 Licensed Electrician Requirements

**Electrical work in Japan MUST be performed by a licensed electrician.** This is non-negotiable and legally enforced under the Electrical Construction Technician Law (電気工事士法).

**License types:**
- **第二種電気工事士 (Class 2 Electrician):**
  - Can work on: Residential and small commercial (受電 600V以下 — receiving voltage ≤600V on general-use installations)
  - Sufficient for: All standard residential wiring, outlet/switch installation, breaker panel work
  - Exam: Written + practical, held twice/year by ECEE (電気技術者試験センター)

- **第一種電気工事士 (Class 1 Electrician):**
  - Can work on: All Class 2 scope PLUS large-scale facilities (受電 500kW未満)
  - Required for: Large apartment buildings, commercial, industrial
  - Requires: 3+ years experience after passing exam

**What requires a license:**
- Any work involving 100V/200V wiring
- Installing/modifying outlets, switches, breakers
- Running VVF/EM-EEF cable
- Connecting to the distribution panel

**What does NOT require a license:**
- Extra-low voltage work (under 30V DC): LED strip installation, WLED controller wiring, Cat6 cabling, PoE device installation, sensor wiring
- Plugging devices into existing outlets
- Battery-powered device installation

**Practical implication for Griffin House:**
- A Japanese-licensed 第二種電気工事士 MUST do all mains wiring
- HOMELABS team can handle all low-voltage smart home work (WLED, sensors, networking) without a Japanese electrical license
- Coordinate with local Niseko electrician for mains work; HOMELABS specifies the design, electrician executes mains runs

### 1.5 Circuit Breaker Standards

**JIS C 8201 series** (harmonized with IEC 60947 and IEC 60898):
- **MCCB (配線用遮断器):** Molded Case Circuit Breaker. Main panel breakers.
- **MCB (小形遮断器 / ミニチュアブレーカ):** Miniature breakers for branch circuits. JIS C 8211 (≈IEC 60898).
- **ELB / ELCB (漏電遮断器):** Earth Leakage Circuit Breaker. JIS C 8221 (≈IEC 61008/61009).

**Common residential panel configuration:**
```
Main breaker (50-60A service typical for residential)
├── ELB 30mA (main or per-group)
│   ├── MCB 15A — Lighting L1
│   ├── MCB 15A — Lighting L2
│   ├── MCB 15A — Outlets bedroom/living
│   ├── MCB 20A — Kitchen outlets
│   ├── MCB 20A — Laundry
│   ├── MCB 20A — Bathroom heater
│   ├── MCB 20A/200V — AC unit 1
│   ├── MCB 20A/200V — AC unit 2
│   ├── MCB 20A/200V — IH cooktop
│   └── MCB 15A — Outdoor/garage
└── (Non-ELB circuits if any, e.g., fire alarm)
```

**For smart home LED lighting:**
- Dedicate breakers per zone (one per floor or area)
- Calculate total LED PSU load per circuit (e.g., 10x MeanWell LPV-100-24 = 10x100W = 1000W = 10A on 100V circuit → fine on 15A breaker with margin)
- Add 20% headroom for inrush current of switching PSUs

**Major Japanese breaker manufacturers:** Panasonic (パナソニック), Mitsubishi (三菱), Fuji Electric (富士電機), Tempearl (テンパール)

---

## 2. Japanese Building Codes for Residential

### 2.1 Building Standards Act (建築基準法)

The primary building law in Japan, administered by MLIT (Ministry of Land, Infrastructure, Transport and Tourism / 国土交通省).

**Key provisions for residential:**
- **Building confirmation (建築確認):** Required before construction. Submitted to local building authority or designated confirmation body.
- **Completion inspection (完了検査):** Required before occupancy. Inspector verifies compliance.
- **Use classification:** Residential (住宅) has specific requirements for room sizes, ventilation, lighting, fire safety.

### 2.2 Fire Safety

**Building Standards Act Chapter 3 + Fire Service Act (消防法):**

- **Fire-resistant construction (耐火構造 / 準耐火構造):**
  - Detached houses in low-density residential zones: generally 準耐火 (quasi-fire-resistant) or less stringent
  - In Niseko: check local building agreement (建築協定) — resort areas may have stricter requirements

- **Interior finish restrictions (内装制限):**
  - Kitchen: non-combustible or quasi-non-combustible ceiling/wall within fire source proximity
  - Stairways: flame-retardant or better
  - LED strip aluminum extrusions on walls/ceilings: aluminum is non-combustible (不燃材料) — **compliant**

- **Fire alarms (住宅用火災警報器):**
  - **Mandatory in all residences** since 2006 (全国義務化)
  - Required in: bedrooms, stairways (landing at top), kitchen (varies by municipality)
  - Hokkaido municipalities typically require smoke detectors in all bedrooms + stairway + kitchen
  - Smart smoke detectors: must meet Japanese fire alarm standards. Thread/Matter smoke detectors from international brands may need PSE + Japanese fire certification
  - **Recommendation:** Use Japanese-certified smoke detectors (Panasonic SHK series, Hochiki) rather than importing uncertified smart ones. Integrate via dry contact or relay to Home Assistant if needed.

- **Cable fire ratings:**
  - EM-EEF (eco cable): low-smoke, halogen-free — preferred in enclosed spaces
  - Cable penetrations through fire-rated walls/floors must be fire-stopped (防火区画貫通処理)

### 2.3 Energy Efficiency Standards (省エネルギー基準)

Japan divides the country into **8 climate zones** for energy efficiency:

| Zone | Region | Representative City | Heating Degree Days |
|------|--------|-------------------|-------------------|
| **1** | **Northern Hokkaido** | Asahikawa | Very high |
| **2** | **Southern Hokkaido / Tohoku mountains** | **Sapporo / Niseko area** | High |
| 3 | Tohoku, northern Kanto highlands | Morioka | Moderate-high |
| 4 | Central Honshu | Sendai | Moderate |
| 5 | Tokyo, Osaka | Tokyo | Moderate-low |
| 6 | Western Japan | Fukuoka | Low |
| 7 | Southern Kyushu | Miyazaki | Very low |
| 8 | Okinawa | Naha | Cooling-dominant |

**Niseko (Kutchan-cho, Abuta-gun) is Zone 2.**

**Zone 2 insulation requirements (2025 standards, 等級4以上):**

| Building Element | U-value (W/m²K) | Typical Solution |
|-----------------|-----------------|-----------------|
| Roof/Ceiling | ≤0.17 | 300mm+ blown cellulose or 200mm rigid foam |
| External walls | ≤0.35 | 150mm+ high-performance GW or rigid foam |
| Floor/Foundation | ≤0.34 | 100mm+ XPS under slab / perimeter insulation |
| Windows | ≤1.90 | Triple-glazed, argon-filled, thermal break frames |

**Practical notes:**
- Niseko gets 15m+ annual snowfall. Insulation is not optional — it is survival.
- 2025 onwards: Energy efficiency standards are **mandatory** for new residential (previously voluntary targets). The 省エネ基準適合義務化 requires compliance.
- **ZEH (Net Zero Energy House):** Government promotes ZEH standard. Zone 2 ZEH requires UA値 (外皮平均熱貫流率) ≤0.40 W/m²K and primary energy consumption reduction ≥20% + renewable energy.
- **Smart home benefit:** Automated heating/cooling, occupancy-based HVAC, smart blinds for solar gain management all contribute to energy efficiency compliance and potential ZEH certification.

### 2.4 Snow Load Requirements

**Building Standards Act Enforcement Order (建築基準法施行令) Article 86:**

- Snow load = snow depth × unit weight
- **Niseko area (Kutchan):**
  - Designated heavy snow area (多雪区域)
  - Ground snow depth: **2.0-2.5m** (varies by exact location; check with Kutchan town 建築指導課)
  - Unit weight: 20-30 N/m²/cm (30 N for wet/compacted Niseko snow is conservative)
  - **Design snow load: ~4.0-7.5 kN/m²** (400-750 kg/m² on roof)

- **Practical implications for smart home:**
  - Outdoor cameras must be mounted where snow/ice accumulation won't damage them
  - Outdoor LED lighting must survive snow load and freeze-thaw cycles
  - Cable conduit entries must be above expected snow line or properly sealed against melt-water intrusion
  - Roof-mounted solar panels need snow-load-rated mounting systems
  - Outdoor WLED strips: use IP67+ rated strips in silicone tube enclosures. Aluminum extrusions must be oriented to shed snow, not accumulate it.
  - Heated entry/driveway sensors: ground-embedded sensors need freeze-rated enclosures

### 2.5 Seismic Requirements (耐震基準)

**Building Standards Act seismic provisions:**

- **新耐震基準 (New Seismic Standard, 1981):** All buildings must survive:
  - Moderate earthquake (震度5強): no damage
  - Severe earthquake (震度6強-7): no collapse (damage acceptable)

- **耐震等級 (Seismic Grade) under Housing Performance Indication System (住宅性能表示制度):**
  - 等級1: Meets building code minimum (新耐震基準)
  - 等級2: 1.25× building code (recommended for residential)
  - **等級3: 1.5× building code** (recommended for Hokkaido — active seismic zone, 2018 Hokkaido Eastern Iburi earthquake was M6.7)

- **Smart home seismic considerations:**
  - Server rack: bolt to floor or wall, use seismic rack (19" racks with seismic bracing available from Japanese manufacturers)
  - NAS/servers: secure with anti-vibration mounts
  - Ceiling-mounted projectors, heavy luminaires: seismic wire (落下防止ワイヤー) required
  - Cable trays: seismic bracing at intervals per JEAC 8001
  - Touch panels and wall-mounted displays: use seismic-rated mounts
  - Emergency automation: Home Assistant can integrate with Japan's earthquake early warning (緊急地震速報) system to automatically shut off gas, unlock doors, activate emergency lighting

---

## 3. Smart Home Specifics in Japan

### 3.1 Thread/Matter Device Availability

**Status in Japan (2026):**
- Thread/Matter is gaining traction but the ecosystem is **smaller** than in the US/EU
- **Available in Japan:**
  - Apple HomePod Mini (Thread border router) — sold at Apple Store Japan
  - Apple TV 4K (Thread border router) — sold at Apple Store Japan
  - Google Nest Hub (2nd gen+) — Matter controller
  - Eve brand Thread devices — available via Amazon.co.jp (import)
  - Nanoleaf Thread bulbs/strips — available via Amazon.co.jp
  - Aqara has Thread-enabled devices but availability in Japan varies

- **Challenges:**
  - Many Matter/Thread devices are designed for 110-120V/60Hz (US market)
  - **Verify 100V/50Hz compatibility** for every device before purchase
  - Japanese smart home market is dominated by: Panasonic (AiSEG2), Sony (MANOMA), ECHONET Lite ecosystem
  - ECHONET Lite is Japan's dominant smart home protocol (not Thread/Matter), backed by major manufacturers

- **Recommendation for Griffin House:**
  - Use Thread/Matter where devices are 100V compatible
  - For 100V-only needs (curtain motors, switches), consider Zigbee 3.0 devices from Japanese manufacturers (Panasonic, SwitchBot Japan)
  - Home Assistant as the central hub bridges all protocols

### 3.2 100V Compatibility Issues

**This is the #1 technical challenge for smart home installations in Japan.**

| Device Category | Voltage Issue | Solution |
|----------------|--------------|---------|
| Smart switches (wall) | Most international: 110-120V | Use Japanese market versions (Panasonic, SwitchBot) or verify 100V rating |
| Smart outlets/plugs | Most international: 110-120V | Use TP-Link Japan / Meross Japan versions (100V rated) |
| LED drivers/PSUs | Many international: 100-240V | **Usually fine** — verify "100-240V" on spec sheet |
| Curtain motors | International: 110V+ | Source 100V-rated motors (Aqara Japan, Dooya 100V) |
| PoE switches/APs | PoE standard: voltage-agnostic | **No issue** — PoE devices receive 48VDC via Ethernet |
| WLED controllers | 5/12/24VDC input | **No issue** — powered by DC PSU |
| ESP32 boards | 5V USB / 3.3V | **No issue** — powered by USB adapter or PoE |
| Cameras (PoE) | 48VDC via PoE | **No issue** |
| Smart locks | Battery-powered | **No issue** |

**Critical rule:** NEVER assume a device rated "110V" will work at 100V. A 10% voltage drop can cause:
- LED drivers: flickering, reduced output, failure to start
- Motors: reduced torque, overheating, failure
- Smart switches: boot loops, Wi-Fi instability
- Transformers: reduced output voltage (proportional)

**MeanWell LED drivers** (recommended for WLED): Most models are rated **90-264VAC** or **90-305VAC**. These work perfectly at 100V/50Hz. Verify the specific model.

### 3.3 Japanese Electrical Outlets (JIS C 8303)

**Standard residential outlet: JIS C 8303 Type A (similar to NEMA 1-15)**

- **Configuration:** 2 flat parallel pins, unpolarized (both pins same width — unlike US NEMA 1-15 which has one wide pin)
- **Rating:** 15A/125V
- **Grounding:** Separate ground terminal (アース端子) — NOT integrated into the outlet like US NEMA 5-15
- **200V outlets:** Use different pin configurations to prevent misconnection:
  - IL type (タンデム形): Two parallel horizontal pins
  - Varies by amperage; dedicated air-con outlets common

**For smart home:**
- Most US/international plugs physically fit Japanese outlets (Type A is compatible with NEMA 1-15)
- But **electrical compatibility (100V/50Hz) must be verified separately** — physical fit ≠ electrical compatibility
- Consider specifying outlets with USB-C PD in key locations (available from Panasonic Cosmo Series, etc.)
- Outdoor outlets: use waterproof cover plates (防雨型コンセント) rated IP44+

### 3.4 PoE and Structured Cabling

**Standards used in Japan:**
- **Cat6/Cat6a:** Follow TIA-568 / ISO 11801. Japanese buildings use the same RJ45/Cat6 standards as international.
- **JIS X 5150:** Generic cabling standard for customer premises (aligned with ISO/IEC 11801).
- **PoE:** IEEE 802.3af/at/bt — universal standard. No Japan-specific issues.

**Practical notes:**
- Japanese home builders are accustomed to running **telephone wire (Cat3)** and coax (TV). They may NOT be familiar with Cat6 structured cabling. Specify clearly.
- Cable conduit (CD管 / PF管): Japanese construction uses orange CD conduit (コンクリート埋設) or grey PF conduit (exposed/accessible). Specify **PF-22 or PF-28** for Cat6 runs (22mm ID is tight for multiple Cat6, use PF-28 for bundles).
- **Label everything.** Japanese construction practice uses detailed labeling (端子盤表示). Create a patch panel schedule.

### 3.5 Radio Regulations (技適 Giteki Mark / 電波法)

**Radio Law (電波法) compliance is MANDATORY for any radio-transmitting device used in Japan.**

The **技適マーク (Giteki mark)** is Japan's radio equipment type approval, administered by MIC (Ministry of Internal Affairs and Communications / 総務省).

**Requirements:**
- **Every Wi-Fi, Bluetooth, Zigbee, Thread, Z-Wave, and cellular device** used in Japan must have Giteki certification
- Using non-Giteki devices is **illegal** (up to 1 year imprisonment or 1M JPY fine under Radio Law Article 110)
- **Enforcement is rare for personal use** but technically strict

**Frequency allocations relevant to smart home:**

| Protocol | Frequency | Japan Status |
|----------|-----------|-------------|
| Wi-Fi 2.4GHz | 2.4-2.4835 GHz | ✅ Same as international. Channels 1-13 allowed (not just 1-11 like US) |
| Wi-Fi 5GHz | 5.15-5.725 GHz | ✅ Available but DFS channels differ from US/EU. W52/W53/W56 bands |
| Wi-Fi 6E (6GHz) | 5.925-6.425 GHz | ✅ Approved 2022. 500MHz bandwidth (less than US 1200MHz) |
| Bluetooth/BLE | 2.4 GHz | ✅ Same as international |
| **Thread/Zigbee** | **2.4 GHz (802.15.4)** | **✅ Same 2.4GHz band globally — no frequency issue** |
| Z-Wave | **922.5-928 MHz (Japan)** | ⚠️ Different from US (908.42MHz) and EU (868.42MHz). **Japan-specific Z-Wave devices required** |
| Sub-GHz IoT | 920-928 MHz | Japan Wi-SUN / ECHONET Lite band |
| LoRa | 920-928 MHz | ✅ Available (AS923 plan) |
| Cellular (4G/5G) | Various | ✅ Standard bands, check carrier compatibility |

**Critical takeaways:**
- **Thread and Zigbee operate at 2.4GHz globally — no Japan frequency issue.** This is a major advantage over Z-Wave.
- Z-Wave devices from US/EU will NOT work in Japan (different frequency). Avoid Z-Wave for Japan projects.
- Wi-Fi devices must have Giteki mark. Most major brand devices (Apple, Google, TP-Link, Ubiquiti) sold in Japan already have it.
- **ESP32 boards:** The ESP32 modules used in Japan should have Giteki certification. Espressif has obtained Giteki for certain modules (ESP32-WROOM-32 etc.). Verify the specific module. For commercial installations, use Giteki-certified modules only.
- **Practical approach:** Buy networking equipment from Amazon.co.jp or authorized Japanese distributors. If the product is sold in Japan by a legitimate vendor, it almost certainly has Giteki approval.

### 3.6 ECHONET Lite (Japan's Smart Home Protocol)

- **ECHONET Lite** is Japan's government-backed smart home protocol, standardized as JIS C 61970-301
- Used by all major Japanese appliance manufacturers (Panasonic, Daikin, Mitsubishi Electric, etc.)
- Runs over Wi-Fi, Ethernet, or 920MHz sub-GHz
- **HEMS (Home Energy Management System):** ECHONET Lite is the standard protocol for HEMS devices
- Japanese solar inverters, heat pump water heaters (エコキュート), and AC units typically support ECHONET Lite
- **Home Assistant** has ECHONET Lite integration — can bridge Japanese appliances into Matter/Thread ecosystem
- **Recommendation:** For major appliances (AC, hot water, floor heating), use Japanese brands with ECHONET Lite and integrate via Home Assistant rather than trying to find Thread/Matter alternatives

---

## 4. Japanese Construction Practices

### 4.1 Construction Seasons and Scheduling (Hokkaido)

**Hokkaido construction calendar:**

| Period | Conditions | Suitability |
|--------|-----------|-------------|
| **Dec-Mar** | Heavy snow, -10 to -20°C, ground frozen | ❌ Outdoor work impossible. Indoor finish work possible if heated. |
| **Apr-May** | Snow melt, 5-15°C, ground thawing | ⚠️ Muddy conditions. Electrical rough-in can begin indoors. |
| **Jun-Aug** | Warm, 15-25°C, dry | ✅ **Prime construction season.** All work types. |
| **Sep-Oct** | Cooling, 5-15°C, autumn | ✅ Good for finishing, commissioning, testing. |
| **Nov** | First snow, 0-5°C | ⚠️ Wrap up outdoor work. Indoor commissioning. |

**For Griffin House (target move-in September 2026):**
- Plumbing/electrical rough-in: April-June 2026
- Smart home first fix (conduit, cabling, back boxes): coordinate with electrician during rough-in
- Smart home second fix (devices, controllers, commissioning): July-August 2026
- Testing and handover: September 2026
- **Critical:** Miss the summer window and you lose a full year in Niseko

### 4.2 Working with Japanese Contractors

**Cultural and practical considerations:**

1. **Hierarchy and communication:**
   - Primary contact is usually the 現場監督 (site supervisor/foreman)
   - Decisions flow through the 設計事務所 (design office) → 工務店 (construction company) → 下請け (subcontractors)
   - Direct communication with subcontractors (electricians etc.) without going through the chain can cause friction
   - Have the designer/architect act as liaison

2. **Documentation standards:**
   - Japanese contractors expect **detailed drawings** (施工図). CAD preferred.
   - Electrical plans should show: outlet positions, switch positions, cable routes, breaker schedule, conduit sizes
   - Smart home overlay plan should show: Cat6 runs, PoE device locations, WLED controller locations, sensor positions
   - Provide bilingual documentation (English + Japanese) since the design team is HK-based

3. **Quality and precision:**
   - Japanese construction quality is generally very high
   - Workmanship standards (仕上がり) are strict — clean cable runs, neat terminations
   - This works in favor of smart home installs — expect quality execution if properly specified

4. **Scheduling:**
   - Japanese contractors adhere strictly to schedules (工程表)
   - Provide smart home cable/conduit requirements EARLY — before drywall/insulation goes up
   - Late changes (追加工事) are possible but expensive and may delay schedule
   - **Golden rule:** All conduit and cable rough-in must be specified before wall close-up

5. **Language:**
   - Technical English is limited among most contractors
   - Have critical specifications translated to Japanese
   - On-site communication may require a bilingual liaison (Kobee Ko or designer)

### 4.3 Inspection and Approval Process

**Building process in Japan:**

1. **建築確認申請 (Building Confirmation Application)** → approval before construction
2. **中間検査 (Intermediate Inspection)** → structural stage (varies by municipality; Kutchan may require)
3. **完了検査 (Completion Inspection)** → before occupancy
4. **検査済証 (Inspection Certificate)** → issued upon passing completion inspection

**Electrical-specific:**
- Utility connection application (電力申込) to Hokkaido Electric Power (北海道電力 / HEPCO)
- HEPCO inspects the meter and main breaker panel connection
- Interior wiring inspection is part of the completion inspection (building inspector checks for code compliance)
- **Smart home low-voltage systems** are NOT subject to electrical inspection (only mains wiring is inspected)

### 4.4 Import and Customs for Foreign Equipment

**Importing smart home equipment to Japan:**

1. **Customs duty:** Generally 0% for most electronic equipment under Japan's tariff schedule (関税率表 Chapter 85)
2. **Consumption tax (消費税):** 10% on CIF value (import value + freight + insurance)
3. **PSE compliance:** Customs does NOT check PSE at border. PSE enforcement is post-market by METI. However, commercial importers must register.
4. **Giteki compliance:** Similarly post-market enforcement. Not checked at customs for personal imports.
5. **Shipping to Niseko:**
   - Ship to a Japan address (Tokyo forwarding service or directly to site)
   - Hokkaido delivery adds 1-3 days from Tokyo
   - During winter, deliveries to Niseko can be delayed by snow
6. **Recommended approach:**
   - Buy commodity items (cables, connectors, basic hardware) from Amazon.co.jp / MonotaRO.com (Japanese industrial supplier)
   - Import specialty items (WLED controllers, specific LED strips, Ubiquiti networking) from HK/international
   - Ship LED aluminum extrusions separately (bulky, better to source from AliExpress/Alibaba with direct Japan shipping)

---

## 5. LED Lighting in Japan

### 5.1 PSE Requirements for LED Drivers / Power Supplies

**LED drivers/power supplies that plug into 100V mains require PSE certification.**

- **MeanWell:** Most popular LED driver brand globally. Many models have PSE certification (check MeanWell's Japan compliance documents). Look for PSE mark on the product label.
  - **LPV series (plastic case, IP67):** PSE certified for most models. Good for WLED strip power.
  - **HLG series (metal case, IP67):** PSE certified. Higher power, dimmable variants available.
  - **LRS series (open frame):** PSE certified. For enclosed installations (inside rack/enclosure).

- **Important:** Even if a PSU is "100-240V compatible," it needs PSE specifically for legal Japan use. MeanWell, being a major manufacturer, obtains PSE for their Japan-market products. Verify PSE mark presence on the specific model/batch.

- **Practical tip:** Order MeanWell from their Japan distributor or a Japanese electronics supplier (e.g., RSコンポーネンツ / RS Components Japan, Chip1Stop, DigiKey Japan) to ensure you get PSE-marked units.

### 5.2 JIS Standards for LED Lighting

| Standard | Scope | Relevance |
|----------|-------|-----------|
| **JIS C 8154** | LED modules for general lighting | Defines safety, performance, and testing for LED modules (strips, COBs). WS2815 LED strips should comply. |
| **JIS C 8105** | Luminaires — general requirements | Safety requirements for complete light fixtures. Aluminum extrusion + LED strip assemblies may be classified as luminaires. |
| **JIS C 8156** | Self-ballasted LED lamps | For screw-in / integrated LED bulbs (downlights with integrated drivers). RCD downlights fall here. |
| **JIS C 8147** | Lamp controlgear (LED drivers) | Safety requirements for LED drivers. Aligned with IEC 61347. |
| **JIS Z 9110** | Recommended illuminance levels | Office: 500 lux, Living room: 100-200 lux, Kitchen: 200-500 lux, Bedroom: 50-100 lux. Design WLED zones to meet these. |
| **JIS Z 9112** | LED light source color classification | Defines color temperature categories: 電球色 (2700-3000K), 温白色 (3500K), 白色 (4000K), 昼白色 (5000K), 昼光色 (6500K) |

### 5.3 Common LED Driver Voltages and WLED Design

**Standard DC voltages for LED systems:**
- **5V:** WS2812B (data + power on 3 wires). High current, short runs only. NOT recommended for architectural lighting.
- **12V:** WS2815, WS2811. Good for runs up to 5m per injection point. Common in Japan.
- **24V:** Preferred for longer runs. SK6812 24V, WS2814. Lower current = thinner wires, longer runs. **Recommended for Griffin House.**

**100VAC to 12/24VDC conversion:**
```
100V/50Hz (mains) → PSE-certified MeanWell PSU → 12V or 24V DC → WLED Controller → LED Strip
                     ^^^^^^^^^^^^^^^^^^^                           ^^^^^^^^^^^^^^^^
                     Licensed electrician                          HOMELABS team
                     connects to mains                             (no license needed)
```

**Power calculation (critical for PSU sizing):**
- WS2815 12V: ~12W/m at full white
- SK6812 RGBW 24V: ~14W/m at full white
- **Rule of thumb:** 1 PSU per 5-10m of LED strip (depends on wattage and PSU capacity)
- **Always add 20% headroom** to PSU rating
- Example: 8m of WS2815 @ 12W/m = 96W → use MeanWell LPV-150-12 (150W, 12V, PSE) ✅

### 5.4 WLED Controller Considerations for 100V Input

**WLED controllers (ESP32-based) do NOT connect to mains. They receive low-voltage DC power.**

- **Power input:** 5V USB or direct 5V/3.3V pin
- **Data output:** GPIO → LED strip data line
- **No 100V involvement at the controller level**

**Recommended setup for Japan:**
1. MeanWell LPV/HLG PSU (PSE certified, 100-240VAC input) → provides 12V/24V DC
2. 12V/24V DC powers the LED strip directly
3. ESP32 WLED controller powered via USB adapter (also PSE certified) or buck converter from the 12V/24V rail
4. ESP32 sends data signal to LED strip
5. All mains connections (PSU input) done by licensed electrician
6. All DC wiring (PSU output → strip, controller → strip data) done by HOMELABS team

**Controller placement:**
- Near the LED strip run to minimize data signal cable length (max ~10m for WS2815 data line without signal booster)
- In accessible location for maintenance (not buried in wall)
- Ventilated space (ESP32 + PSU generate heat)
- Consider DIN rail mounting in a small distribution cabinet per floor

### 5.5 Downlight (RCD) Specifications

**Recessed ceiling downlights for Japan:**
- Input: **100V/50Hz** — MUST be Japan-market models
- Look for: PSE mark, adjustable color temperature (2700K-5000K), dimmable
- **Japanese brands recommended:**
  - Panasonic (パナソニック) — extensive lineup, guaranteed 100V, PSE, easy to source in Japan
  - ODELIC (オーデリック) — major Japanese lighting manufacturer
  - KOIZUMI (コイズミ) — popular in residential
  - Daiko (大光電機) — professional lighting
- **International brands in Japan:** Philips, LEDVANCE — verify Japan-specific models
- **Dimming protocol:** Many Japanese dimmable downlights use:
  - Leading-edge (前縁位相制御) or trailing-edge (後縁位相制御) phase dimming
  - Some support PWM dimming
  - DALI is available in commercial products but rare in residential Japan
  - **For Home Assistant integration:** Consider using a smart relay/dimmer (e.g., Shelly Dimmer 2 at 100V — verify compatibility) behind a standard dimmable downlight, or use Zigbee/Thread smart switches

---

## 6. Practical Compliance Checklist for Griffin House

### 6.1 Pre-Construction (Before Wall Close-Up)

- [ ] Confirm all mains electrical work performed by licensed 第二種電気工事士
- [ ] Specify conduit runs for: Cat6 (PF-28), speaker wire, sensor cables, WLED power/data
- [ ] Specify outlet locations for LED PSUs (one 100V outlet per PSU location, on dedicated lighting circuits)
- [ ] Specify 200V dedicated circuits for AC units, IH cooktop, water heater
- [ ] Install grounding system — D-Class (≤100Ω), ground rods below frost line (1.2m+ in Niseko)
- [ ] Verify all conduit/cable penetrations through fire-rated assemblies are properly fire-stopped
- [ ] Install back boxes for: PoE touch panels, smart switches, wall sensors

### 6.2 Equipment Procurement

- [ ] All 100VAC-connected equipment: verify PSE mark
- [ ] All wireless equipment: verify Giteki mark (or purchase from Amazon.co.jp/authorized Japan dealer)
- [ ] LED PSUs: MeanWell with PSE certification, verify 100V/50Hz in operating range
- [ ] Smart switches: Japanese-market 100V versions only
- [ ] Cameras (PoE): Giteki certified if Wi-Fi capable; PoE-only models need no radio certification
- [ ] Thread/Zigbee devices: 2.4GHz — no Japan frequency issue, but verify Giteki on each device
- [ ] NO Z-Wave devices (wrong frequency band for Japan)
- [ ] Fire alarms: Japanese-certified models (don't import uncertified smart smoke detectors)

### 6.3 Installation

- [ ] Mains wiring: VVF 1.6/2.0 or EM-EEF per JEAC 8001, by licensed electrician
- [ ] Breaker panel: ELB on all circuits, dedicated breakers for LED lighting zones
- [ ] Structured cabling: Cat6 to all PoE device locations, patch panel in server cabinet
- [ ] WLED installation: all DC wiring by HOMELABS team (no license required)
- [ ] Server rack: seismic-rated mounting, bolt to structure
- [ ] Outdoor installations: IP67+ rating, above snow line, freeze-rated enclosures

### 6.4 Commissioning and Handover

- [ ] Verify ELB trip testing on all circuits (30mA, 0.1s)
- [ ] Verify grounding continuity
- [ ] Verify all smart home devices operational at 100V/50Hz (no flickering, no overheating)
- [ ] Test Home Assistant automations including ECHONET Lite integration for Japanese appliances
- [ ] Test earthquake early warning integration
- [ ] Document all: IP addresses, circuit assignments, device locations, credentials
- [ ] Coordinate with HEPCO for final utility connection and meter installation
- [ ] Completion inspection (完了検査) — ensure all electrical work passes

---

## 7. Key Contacts and Resources

### Standards Bodies
- **JISC (Japanese Industrial Standards Committee):** www.jisc.go.jp — JIS standards lookup
- **JEA (Japan Electric Association):** www.denki.or.jp — JEAC standards
- **METI PSE:** www.meti.go.jp — PSE product safety
- **MIC Giteki:** www.tele.soumu.go.jp — Radio equipment certification database (技適マーク検索)

### Hokkaido-Specific
- **HEPCO (北海道電力):** www.hepco.co.jp — Utility connection, service application
- **Kutchan Town Building Division (倶知安町建設課):** For local building regulations, snow load requirements, building confirmation
- **Hokkaido Development Bureau (北海道開発局):** Regional building administration

### Suppliers (Japan)
- **MonotaRO (モノタロウ):** monotaro.com — Industrial/electrical supplies, competitive pricing
- **RS Components Japan:** jp.rs-online.com — Electronic components, MeanWell PSUs
- **Amazon.co.jp:** Smart home devices, networking equipment (Giteki-certified)
- **Yodobashi Camera / BIC Camera:** Consumer electronics, smart home devices
- **Panasonic Denko (パナソニック電工):** Wiring devices, outlets, switches, breakers, downlights

---

## 8. Glossary of Key Japanese Terms

| Japanese | Romaji | English |
|----------|--------|---------|
| 電気用品安全法 | Denki Youhin Anzen Hou | Electrical Appliance Safety Law (PSE) |
| 電波法 | Denpa Hou | Radio Law |
| 技適マーク | Giteki Mark | Radio Equipment Type Approval Mark |
| 建築基準法 | Kenchiku Kijun Hou | Building Standards Act |
| 内線規程 | Naisen Kitei | Interior Wiring Regulations |
| 電気工事士 | Denki Kouji Shi | Licensed Electrician |
| 漏電遮断器 | Rouden Shadan Ki | Earth Leakage Breaker (ELB) |
| 接地 | Setchi | Grounding/Earthing |
| 省エネ基準 | Shou-Ene Kijun | Energy Efficiency Standard |
| 耐震等級 | Taishin Toukyuu | Seismic Grade |
| 多雪区域 | Tasetsu Kuiki | Heavy Snow Area |
| 建築確認 | Kenchiku Kakunin | Building Confirmation (permit) |
| 完了検査 | Kanryou Kensa | Completion Inspection |
| 検査済証 | Kensa Zumi Shou | Inspection Certificate |
| 防火区画 | Bouka Kukaku | Fire Compartment |
| 分岐回路 | Bunki Kairo | Branch Circuit |
| 配線用遮断器 | Haisen You Shadan Ki | Molded Case Circuit Breaker (MCCB) |
| 緊急地震速報 | Kinkyuu Jishin Sokuhou | Earthquake Early Warning |
| 施工図 | Sekou Zu | Construction/Shop Drawing |
| 工程表 | Koutei Hyou | Construction Schedule |
| 現場監督 | Genba Kantoku | Site Supervisor/Foreman |
