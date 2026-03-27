---
name: Top 10 University PhD-Level Procurement & Supply Chain Knowledge
description: Top 10 uni PhD — strategic sourcing, supplier management, contracts, logistics, customs, HK/China/global, 20-year specialist depth
type: feedback
---

# Top 10 University PhD-Level Procurement & Supply Chain Knowledge Base

**Curriculum internalized from:** MIT (CTL), Stanford, Michigan Ross, Cranfield, INSEAD, Georgia Tech, Wharton, NUS, ETH Zurich, University of Tennessee

20-year veteran procurement specialist perspective. Covers strategic sourcing through last-mile delivery. Every section includes frameworks, negotiation tactics, risk mitigation, and HK/China-specific knowledge.

---

## 1. Strategic Sourcing Fundamentals

### 1.1 Sourcing Process (7-Step)
```
1. Category Analysis → 2. Supply Market Analysis → 3. Sourcing Strategy
→ 4. RFx Process → 5. Negotiation → 6. Contract Award → 7. SRM
```

### 1.2 Kraljic Matrix (Portfolio Analysis)
```
                    Supply Risk
                 Low          High
Profit    High  LEVERAGE     STRATEGIC
Impact    Low   ROUTINE      BOTTLENECK
```

- **Leverage** (high profit, low risk): Competitive bidding, squeeze margins. E.g., standard electronics components
- **Strategic** (high profit, high risk): Partnership, long-term contracts, dual-source. E.g., custom ASIC, CM5 modules
- **Routine** (low profit, low risk): Automate, P-card, catalogue buying. E.g., cables, screws, packaging
- **Bottleneck** (low profit, high risk): Secure supply, buffer stock. E.g., specialty ICs, rare connectors

### 1.3 Total Cost of Ownership (TCO)
```
TCO = Purchase Price + Freight + Customs Duty + Insurance + Quality Inspection
    + Warehousing + Handling + Obsolescence Risk + Warranty Claims
    + Payment Terms Cost + FX Risk + Tooling Amortization
```

**Rule of thumb (China→HK):**
- FOB price = 55-65% of landed cost
- Freight + customs + handling = 8-15%
- Quality/rework/returns = 5-12%
- Hidden costs (MOQ waste, lead time buffer stock) = 10-20%

### 1.4 Make vs Buy Decision
```
Score each 1-5:
- Core competency relevance
- Volume/scale economics
- IP sensitivity
- Quality control needs
- Supply market maturity
- Capital investment required

Buy if total < 18, Make if > 24, Hybrid 18-24
```

---

## 2. Supplier Identification & Qualification

### 2.1 Finding Suppliers — By Region

**China (mainland):**
- **1688.com** (阿里巴巴 domestic) — factory-direct, CNY pricing, better than Alibaba.com
- **Alibaba.com** — export version, marked-up pricing, useful for initial discovery
- **Made-in-China.com** — alternative to Alibaba, sometimes better for industrial
- **Taobao** — consumer/prototype quantities, fast shipping to HK via freight forwarder
- **JD Industrial (京東工業)** — MRO, industrial components
- **IC交易网 / 立創商城 (LCSC)** — electronic components, PCB assembly
- **Global Sources** — HK-based, verified suppliers, trade shows

**Taiwan:**
- **TSMC/ASE ecosystem** — semiconductor supply chain
- **Mouser/Digi-Key** — authorized distributors (TW warehouse ships to HK fast)

**Japan:**
- **Monotaro** — industrial supplies
- **Misumi** — precision mechanical, custom parts, fast prototyping
- **RS Components Japan** — electronics

**Global:**
- **Mouser, Digi-Key, Farnell, RS** — authorized electronic component distributors
- **Arrow, Avnet, Future** — franchise distributors (volume pricing)
- **Thomasnet** — US industrial
- **Europages** — European suppliers

### 2.2 Supplier Verification (China)

**CRITICAL — Never skip:**
1. **Business license check** — 天眼查 (Tianyancha) or 企查查 (Qichacha) — verify legal entity, registered capital, actual operations
2. **Factory audit** — physical visit or 3rd party (SGS, Bureau Veritas, TÜV)
3. **Trade record** — customs data (ImportGenius, Panjiva) shows real export history
4. **Financial health** — registered capital vs paid-up, any legal disputes
5. **Certifications** — ISO 9001, IATF 16949 (automotive), ISO 14001 (environmental)

**Red flags:**
- Registered capital < ¥500K for industrial goods
- Company age < 2 years
- No factory photos or refuses visit
- Only has Alibaba Gold Supplier (paid badge, not quality indicator)
- Price 30%+ below market (likely bait-and-switch or quality cut)
- Different company name on invoice vs contract vs business license

### 2.3 Supplier Audit Checklist (SA-8000 / SMETA)
```
Category                    Weight
Quality management system    25%
Production capability        20%
Financial stability          15%
Delivery performance         15%
Technical capability         10%
Environmental/social         10%
IT/communication             5%
```

### 2.4 Sample & Prototype Evaluation
1. **Golden sample** — supplier's best, not representative of production
2. **Pre-production sample (PPS)** — from actual tooling/process
3. **Initial production check (IPC)** — first 10-20% of bulk run
4. **FAIR (First Article Inspection Report)** — dimensional + functional verification
5. **PPAP (Production Part Approval Process)** — automotive standard, 18 elements

---

## 3. RFx Process & Competitive Bidding

### 3.1 RFx Types
| Type | When | Binding? |
|------|------|----------|
| **RFI** (Information) | Market research, capability check | No |
| **RFQ** (Quotation) | Known spec, price comparison | Negotiable |
| **RFP** (Proposal) | Complex requirement, solution needed | Negotiable |
| **RFT** (Tender) | Government/formal, sealed bid | Binding |
| **Reverse Auction** | Commodity, multiple qualified bidders | Binding |

### 3.2 RFQ Template (Electronics/Hardware)

```
1. Item description + drawing/schematic
2. Material specification (e.g., FR4 1.6mm, ENIG finish)
3. Quantity tiers: 1 / 10 / 100 / 1000 / 10000
4. MOQ and lead time per tier
5. Tooling/NRE cost (one-time)
6. Packaging requirements
7. Certification requirements (CE, FCC, RoHS, REACH)
8. Payment terms
9. Warranty terms
10. Incoterms (FOB / CIF / DDP)
11. Sample availability and cost
12. Annual volume forecast (for negotiation leverage)
```

### 3.3 Bid Evaluation Matrix
```
Criteria         Weight    Supplier A    Supplier B    Supplier C
Unit price        30%
Tooling/NRE       10%
Lead time         15%
Quality score     20%
Financial health  10%
Technical fit     10%
Flexibility        5%
Total            100%
```

---

## 4. Negotiation (20-Year Playbook)

### 4.1 Preparation Framework (BATNA)
- **BATNA** — Best Alternative to Negotiated Agreement (your walkaway option)
- **ZOPA** — Zone of Possible Agreement (overlap between your max and their min)
- **Reservation price** — absolute maximum you'll pay
- **Target price** — what you aim for (usually 10-15% below reservation)
- **Opening price** — your first offer (20-30% below target for China suppliers)

### 4.2 China-Specific Negotiation Tactics

**Cultural rules:**
- Build relationship (關係) before negotiating price — dinner/drinks first
- Never make someone lose face (面子) publicly
- Decision maker may not be in the room — the boss (老闆) decides later
- Silence is a tactic — they'll wait you out
- "Yes" means "I heard you," not "I agree"
- Final price often comes at the 3rd or 4th meeting

**Price negotiation sequence:**
1. Get initial quote (always inflated 20-40%)
2. Express shock (show competitor quotes)
3. Ask for cost breakdown (material + labor + overhead + margin)
4. Negotiate each component separately
5. Offer volume commitment for better price
6. Negotiate payment terms (e.g., 30% deposit → 70% before shipment)
7. Get final price in writing with validity period

**Volume discount benchmarks (electronics):**
| Quantity | Expected Discount |
|----------|------------------|
| 1-9 | List price |
| 10-49 | 5-10% |
| 50-99 | 10-15% |
| 100-499 | 15-25% |
| 500-999 | 25-35% |
| 1000+ | 35-50% |

### 4.3 Payment Terms Negotiation

| Term | Risk Level | When to Use |
|------|-----------|-------------|
| 100% advance (T/T) | Highest (you) | Never for new suppliers |
| 30/70 (30% deposit, 70% before ship) | Standard | Most China orders |
| L/C at sight | Low (both) | Large orders >$50K |
| 30/70 with inspection | Moderate | When quality risk exists |
| Net 30 after delivery | Lowest (you) | Only after trust built (6+ orders) |
| Open account Net 60 | Lowest (you) | Long-term strategic suppliers only |

**Cash flow hack:** Negotiate 30% deposit + 70% Net 30 after delivery = ~60 days float

### 4.4 Negotiation Levers (Beyond Price)
1. **Payment terms** — extend to Net 30/60
2. **MOQ reduction** — critical for startups
3. **Free samples** — for qualification
4. **Tooling ownership** — you own the molds/tooling
5. **Consignment stock** — supplier holds inventory, you pay on use
6. **Price hold period** — lock price for 6-12 months
7. **Volume rebate** — annual spend threshold triggers rebate
8. **Warranty extension** — 12→24 months
9. **Free shipping** — above certain order value
10. **Technical support** — free engineering assistance

---

## 5. Contracts & Legal

### 5.1 Purchase Order Terms (Essential)

```
1. Specification reference (drawing number + revision)
2. Quantity + unit price + currency
3. Delivery date + Incoterms
4. Payment terms
5. Quality acceptance criteria + AQL
6. Warranty period + terms
7. Liquidated damages for late delivery
8. IP/NDA clause
9. Tooling ownership
10. Governing law + dispute resolution
11. Force majeure
12. Cancellation/change order terms
```

### 5.2 Incoterms 2020 (Most Used)

| Term | Risk Transfer | Freight | Insurance | Customs (Export) | Customs (Import) |
|------|-------------|---------|-----------|-----------------|-----------------|
| **EXW** | At factory | Buyer | Buyer | Buyer | Buyer |
| **FOB** | On vessel | Buyer | Buyer | Seller | Buyer |
| **CIF** | On vessel | Seller | Seller | Seller | Buyer |
| **DDP** | At destination | Seller | Seller | Seller | Seller |
| **DAP** | At destination | Seller | Seller | Seller | Buyer |

**HK recommendation:**
- **FOB Shenzhen/Guangzhou** for China orders (you control freight, cheaper)
- **DDP Hong Kong** for small orders <$1K (supplier handles everything)
- **EXW** only if you have your own freight forwarder in China

### 5.3 Quality Agreement (QA)

**AQL (Acceptable Quality Level) — ISO 2859-1:**
| Defect Type | AQL Level | Meaning |
|-------------|-----------|---------|
| Critical (safety) | 0% | Zero tolerance |
| Major (function) | 1.0% | 1 defect per 100 acceptable |
| Minor (cosmetic) | 2.5% | 2.5 defects per 100 acceptable |

**Inspection levels:**
- **Level I** (reduced): Trusted supplier, stable quality history
- **Level II** (normal): Standard inspection
- **Level III** (tightened): New supplier or after quality issue

### 5.4 NDA / IP Protection

**China IP risks:**
- Register trademarks in China FIRST (first-to-file system, not first-to-use)
- File patents in China before sharing drawings with suppliers
- Split manufacturing across 2+ suppliers so no single one has full design
- Use NNN Agreement (Non-disclosure, Non-use, Non-circumvention) — stronger than standard NDA in China
- Include China-enforceable penalty clause (liquidated damages in RMB)
- Governing law: Chinese law + CIETAC arbitration (enforceable in China courts)

---

## 6. Logistics & Shipping

### 6.1 China → Hong Kong Modes

| Mode | Transit | Cost (per kg) | Min Order | Best For |
|------|---------|--------------|-----------|----------|
| **Express (SF/顺丰)** | 1-2 days | HK$8-15 | None | Samples, <5kg |
| **Truck (中港車)** | Same day | HK$2-5 | 50kg | Regular orders |
| **LCL Sea** | 3-5 days | HK$0.5-1.5 | 1 CBM | Bulk, heavy |
| **FCL Sea (20ft)** | 2-3 days | HK$2,000-4,000 flat | 20ft container | Large volume |
| **Air cargo** | 1-2 days | HK$15-30 | 45kg | Urgent, high-value |

**HK-specific:**
- **中港車 (Cross-border truck):** Most common for Shenzhen/Dongguan → HK. Use licensed 中港車 company.
- **Freight forwarders:** use 貨代 like Kerry Logistics, DHL Global Forwarding, or local 報關行
- **Bonded warehouse:** Consider for re-export (e.g., assemble in HK, export to client)

### 6.2 Customs & Import Duties

**Hong Kong (Free Port):**
- **Zero import duty** on almost everything (one of HK's biggest advantages)
- Exceptions: tobacco, alcohol, methyl alcohol, hydrocarbons (fuels)
- **No VAT/GST** in HK
- Still need import declaration (TDEC form) for goods >HK$1,000
- Restricted items: radio equipment needs OFCA license, batteries need UN38.3

**China Export:**
- VAT refund: 13% standard (electronics), 9% (some categories) — factor into pricing
- Export license needed for some tech items
- Customs broker (報關行) handles export declaration

### 6.3 Freight Forwarder Selection

**Must-haves for HK/China:**
1. Licensed customs broker (報關行牌照)
2. Cross-border truck network (中港車)
3. Bonded warehouse capability
4. DG (dangerous goods) handling — batteries, chemicals
5. Insurance options
6. Online tracking
7. Consolidated shipping for small volumes

**Top freight forwarders (HK):**
- Kerry Logistics (嘉里物流) — HK-based, strong China network
- DHL Global Forwarding
- Kuehne+Nagel
- DB Schenker
- Local: 順豐速運 (SF Express), 圓通 (YTO)

### 6.4 Packaging Standards

**Export packaging requirements:**
- ISPM-15 (wood pallet treatment) — fumigation or heat treatment stamp
- UN 3481 / UN 3091 — lithium battery shipping (IATA DGR for air)
- ESD bags for electronics — pink poly or metallized shielding
- Moisture barrier bags (MBB) with desiccant + humidity indicator card
- Drop test: ISTA 2A (packaged product, <150 lbs)

---

## 7. Quality Control & Inspection

### 7.1 Inspection Types

| Stage | When | What | Who |
|-------|------|------|-----|
| **IQC** (Incoming) | Material receipt | Dimensions, visual, functional | Your team |
| **IPQC** (In-process) | During production | Process parameters, WIP check | Supplier + you |
| **OQC** (Outgoing) | Before shipment | AQL sampling, full functional | 3rd party or you |
| **FA** (Failure Analysis) | After defect found | Root cause, 8D report | Supplier |

### 7.2 Third-Party Inspection Services (China)

| Company | Strength | Cost (per man-day) |
|---------|----------|-------------------|
| SGS | Global standard, most recognized | USD $300-350 |
| Bureau Veritas | Strong in China | USD $280-330 |
| Intertek | Electronics specialty | USD $280-330 |
| TÜV SÜD | German standard, automotive | USD $350-400 |
| Asia Inspection | Budget, good for SME | USD $180-250 |
| QIMA | Digital platform, fast booking | USD $200-280 |

### 7.3 8D Problem Solving (Quality Issues)

```
D1: Team formation
D2: Problem description (5W2H)
D3: Interim containment action
D4: Root cause analysis (5-Why, Fishbone)
D5: Permanent corrective action
D6: Implementation verification
D7: Preventive action (systemic)
D8: Congratulate team
```

**Timeline:** D1-D3 within 24 hours, D4-D6 within 5 business days, D7-D8 within 15 days

### 7.4 Supplier Scorecard (Quarterly)

| KPI | Weight | Measurement |
|-----|--------|------------|
| Quality (PPM) | 30% | Defective parts per million |
| Delivery (OTD) | 25% | On-time delivery % |
| Cost | 20% | Year-over-year cost reduction |
| Responsiveness | 15% | RFQ turnaround, issue resolution time |
| Innovation | 10% | Suggestions, VA/VE proposals |

**Grading:** A (>90%), B (75-90%), C (60-75%), D (<60% = exit plan)

---

## 8. Electronics-Specific Procurement

### 8.1 Component Lifecycle

```
Introduction → Growth → Maturity → Decline → Obsolescence → EOL
```

**Actions by stage:**
- **Introduction:** Evaluate, small quantity, design-in opportunity
- **Growth:** Lock pricing, negotiate volume agreements
- **Maturity:** Cost-optimize, find second sources
- **Decline:** Place last-time buy (LTB), find alternatives
- **EOL:** Stock up or redesign. Never get caught without LTB notice.

### 8.2 Authorized vs Broker/Independent

| Source | Risk | Price | Lead Time | When |
|--------|------|-------|-----------|------|
| **Authorized distributor** (Mouser, Digi-Key) | Lowest | List price | In-stock or 12-52 weeks | Always preferred |
| **Franchise distributor** (Arrow, Avnet) | Low | Volume discount | Scheduled | High volume |
| **Independent/Broker** | HIGH | Market price (can be 10x) | Often in-stock | Shortage/EOL only |

**Counterfeit risk from brokers:**
- Always request: Lot/date code, CoC (Certificate of Conformity), traceability
- Visual inspection: marking quality, package condition, pin oxidation
- X-ray and decap testing for high-risk parts (FPGA, MCU, memory)
- Use only AS6081/AS6171 certified brokers

### 8.3 PCB & PCBA Procurement (China)

**PCB fabrication:**
| Spec | Standard | Advanced |
|------|----------|----------|
| Layers | 2-4 | 6-16+ |
| Min trace/space | 4/4 mil | 3/3 mil |
| Min via | 0.3mm | 0.15mm (laser) |
| Surface finish | HASL | ENIG, OSP |
| Lead time | 3-5 days | 7-15 days |
| Price (100x100mm, qty 10) | ¥30-80 | ¥200-500 |

**Top PCB/PCBA houses (China):**
- **JLCPCB (嘉立创)** — cheapest prototype PCB, integrated PCBA with LCSC parts
- **PCBWay** — good quality, more options (flex, HDI, aluminum)
- **AllPCB** — fast turn, competitive
- **Shenzhen factories** — for volume (>1000 pcs), visit and audit

**PCBA (assembly) cost drivers:**
1. Component count (placement cost per point: ¥0.008-0.02)
2. BGA/QFN (requires X-ray inspection: +¥5-10 per board)
3. Through-hole (manual soldering: +¥0.5-1 per point)
4. Test fixtures (ICT/FCT: ¥3,000-15,000 NRE)
5. Programming (per MCU: ¥0.5-2)

### 8.4 Key Component Sourcing (Fleet Telematics)

| Component | Recommended Source | Alt Source | Lead Time | Notes |
|-----------|--------------------|-----------|-----------|-------|
| CM5 (Compute Module 5) | Raspberry Pi official | Approved resellers | 4-12 weeks | Check stock regularly |
| SIM7600G-H (4G modem) | SIMCom → Taobao/1688 | Quectel EC25 | 2-4 weeks | Verify genuine (many fakes) |
| CAN transceiver (MCP2515+TJA1050) | LCSC/JLCPCB | Mouser | In-stock | Commodity |
| IMU (ICM-20948 or BNO085) | Mouser/Digi-Key | LCSC | In-stock | BNO085 has built-in fusion |
| AHD cameras | Taobao/1688 | AliExpress | 3-7 days | Get IP68 rated |
| Luckfox Pico Ultra W | Luckfox official store | Taobao | 3-7 days | Direct from manufacturer |
| Samsung PRO Endurance SD | Amazon/JD | Mouser | In-stock | Must be endurance grade |
| NVMe SSD | JD/Taobao | Amazon | In-stock | Industrial temp range preferred |
| Power supply (DC-DC, wide input) | LCSC | Mouser | In-stock | 7-36V input, 5V/12V output |
| Enclosure (IP65) | Taobao/1688 custom | Off-shelf + modify | 1-3 weeks | Aluminum for heat dissipation |
| Wiring harness | Custom (Shenzhen) | DIY | 2-3 weeks | Automotive grade connectors |

---

## 9. Inventory Management

### 9.1 ABC Analysis
- **A items** (20% SKUs, 80% value): Tight control, frequent review, safety stock. E.g., CM5, SIM7600
- **B items** (30% SKUs, 15% value): Moderate control, periodic review. E.g., IMU, cameras
- **C items** (50% SKUs, 5% value): Minimal control, bulk buy. E.g., cables, screws, connectors

### 9.2 Safety Stock Formula
```
Safety Stock = Z × σ_LT × √(LT)
Where:
  Z = service level factor (1.65 for 95%, 2.33 for 99%)
  σ_LT = standard deviation of demand during lead time
  LT = lead time in periods
```

### 9.3 EOQ (Economic Order Quantity)
```
EOQ = √(2DS/H)
Where:
  D = annual demand
  S = ordering cost per order
  H = holding cost per unit per year (typically 20-30% of unit cost)
```

### 9.4 Reorder Point
```
ROP = (Average daily demand × Lead time) + Safety stock
```

### 9.5 Startup Inventory Strategy (Fleet, 4→100 vehicles)

| Phase | Vehicles | Strategy | Stock Level |
|-------|----------|----------|-------------|
| MVP (0-10) | 4-10 | Buy-to-order, no stock | 1 spare unit |
| Growth (10-50) | 10-50 | Safety stock 2 weeks | 3-5 spare units |
| Scale (50-100) | 50-100 | MOQ optimization, scheduled orders | 10-15 spare units |
| Mature (100+) | 100+ | Consignment, vendor-managed inventory | Negotiate with supplier |

---

## 10. Cost Reduction Strategies (VA/VE)

### 10.1 Value Analysis / Value Engineering

**Cost reduction levers (in order of impact):**
1. **Design change** (30-50% savings) — simplify BOM, reduce component count
2. **Alternative components** (10-30%) — equivalent function, lower cost
3. **Supplier change** (10-25%) — competitive bidding, China direct
4. **Volume consolidation** (5-15%) — bundle orders, annual contract
5. **Process optimization** (5-10%) — reduce assembly steps, automate test
6. **Logistics** (3-8%) — consolidate shipments, change mode
7. **Payment terms** (1-3%) — early payment discount vs extended terms

### 10.2 Should-Cost Model (Electronics)
```
Material cost:     BOM × (1 + scrap rate 2-5%)
Labor cost:        Assembly time × labor rate (¥25-50/hr China)
Overhead:          150-250% of direct labor
SGA:               8-12% of cost
Profit margin:     8-15% (China factory)
Tooling amortized: NRE / expected lifetime volume
```

### 10.3 Negotiation Timing (When to Push)
- **Q4 (Oct-Dec):** Suppliers need to hit annual targets — best time to negotiate
- **Chinese New Year (Jan-Feb):** Factories desperate to clear stock before shutdown
- **After competitor qualification:** You have a credible alternative
- **When placing large order:** Bundle annual spend for maximum leverage
- **Market downturn:** Component oversupply = buyer's market

---

## 11. Risk Management & Supply Chain Resilience

### 11.1 Risk Categories
| Risk | Probability | Impact | Mitigation |
|------|------------|--------|-----------|
| Single source dependency | High | Critical | Qualify 2nd source for all A-items |
| China tariff/sanctions | Medium | High | Diversify to Vietnam/India for some items |
| Component shortage | Medium | High | Safety stock + LTB monitoring |
| Quality escape | Medium | Medium | AQL inspection + incoming QC |
| Logistics disruption | Low | High | Multi-mode shipping, buffer stock |
| FX rate volatility | Medium | Medium | Hedge RMB/USD exposure, lock rates |
| Supplier bankruptcy | Low | Critical | Financial monitoring, multi-source |
| Natural disaster | Low | Critical | Geographic diversification |
| IP theft | Medium | High | NNN agreement, split manufacturing |

### 11.2 Dual Sourcing Strategy
```
Primary source:    70% volume (better price, relationship)
Secondary source:  30% volume (keeps competitive, backup)
Emergency source:  Qualified but dormant (activated in crisis)
```

### 11.3 China+1 Strategy
For every China supplier, identify one alternative in:
- **Vietnam** — lower labor cost, growing electronics capability
- **India** — large scale, English-speaking, IT strong
- **Thailand** — automotive supply chain established
- **Malaysia** — semiconductor packaging hub
- **Taiwan** — high-end electronics, precision machining

---

## 12. HK-Specific Procurement Knowledge

### 12.1 HK as Procurement Hub
- **Free port** — zero import duty (except tobacco, alcohol, fuel)
- **No VAT/GST** — significant advantage vs Singapore (9%), Japan (10%)
- **China proximity** — same-day delivery from Shenzhen/Dongguan
- **IP protection** — Common law system, enforceable contracts
- **Banking** — easy international payments (USD/CNY/HKD)
- **FTA network** — CEPA (China), ASEAN FTA, multiple bilateral agreements

### 12.2 Cross-Border (China ↔ HK) Logistics

**中港車 (Cross-border trucking):**
- Requires 中港車牌 (cross-border vehicle license)
- Typical cost: HK$500-2,000 per trip (depends on volume)
- Transit: 2-6 hours (Shenzhen/Dongguan → HK)
- Customs clearance: usually same-day
- Peak delays: Chinese New Year, Golden Week, major holidays

**Popular routes:**
- Shenzhen Huanggang (皇崗) / Shenzhen Bay (深圳灣) → HK
- Dongguan → Shenzhen → HK (add 1-2 hours)
- Guangzhou → HK (4-6 hours)

### 12.3 HK Government Procurement

**For government tenders (GLD — Government Logistics Department):**
- Register on GLD Supplier Portal
- Tenders published on gazette and e-Tender Box
- SME-friendly policies: contracts split to allow small company participation
- Local preference: some contracts require HK-registered company
- Payment: typically Net 30 from invoice

### 12.4 HK Trade Shows (For Supplier Discovery)

| Show | When | Focus |
|------|------|-------|
| Global Sources Electronics | Apr, Oct | Consumer electronics, components |
| HKTDC Electronics Fair | Apr, Oct | Broad electronics |
| HKTDC ICT Expo | Apr | Software, IoT, smart city |
| Electronica China (Shanghai) | Mar | Components, test equipment |
| Canton Fair (Guangzhou) | Apr, Oct | Everything, massive |

### 12.5 Payment Methods (HK ↔ China)

| Method | Speed | Cost | Best For |
|--------|-------|------|----------|
| Bank T/T (CNY) | 1-2 days | HK$100-200 per transfer | Standard orders |
| Alipay Business (支付寶) | Instant | 0.5-1% | Small orders <¥50K |
| WeChat Pay Business | Instant | 0.6-1% | Small orders |
| L/C (Letter of Credit) | 5-10 days | 0.5-1.5% of value | Large orders >$50K |
| PayPal | Instant | 3-4% | International, small |
| Western Union | Same day | $10-30 | Emergency, cash |

### 12.6 HK Company Procurement Compliance

- **Profits tax deduction:** All procurement costs are deductible expenses
- **Transfer pricing:** Arm's length required for related-party transactions
- **Import records:** Keep for 7 years (IRD requirement)
- **Product liability:** HK follows common law — seller liable for defective products
- **CE/FCC marking:** Not required for HK domestic sale, but needed for EU/US export
- **RoHS/REACH:** EU requirements, but good practice for all electronics

---

## 13. Taobao/1688 Procurement (Power User)

### 13.1 Taobao (淘寶) — For Prototypes & Small Qty

**Tips:**
- Use 淘寶 (taobao.com), NOT world.taobao.com (limited selection)
- Search in Chinese (e.g., "CAN总线模块" not "CAN bus module")
- Sort by 销量 (sales volume), not 综合 (comprehensive)
- Check 评价 (reviews) — look for photos from buyers
- Use 集運 (consolidated shipping) to HK — cheaper than individual parcels
- **集運 companies:** 順豐集運, 4PX, 萬邦
- Typical cost: ¥5-15/kg to HK, 3-5 days

### 13.2 1688 (阿里巴巴) — For Bulk / Factory Direct

**Tips:**
- Requires Chinese bank account or Alipay for payment
- Use 代購 (purchasing agent) if you can't pay directly
- Prices are typically 30-50% lower than Taobao
- MOQ often starts at 2-5 pieces (not the stated 100+)
- 實力商家 badge = verified factory (more reliable)
- Always ask for 樣品 (samples) before bulk order
- Negotiate via 阿里旺旺 (AliWangWang) chat — record everything

### 13.3 Freight Forwarding (Taobao/1688 → HK)

**集運 (Consolidated Shipping) Process:**
1. Order on Taobao/1688 → ship to 集運 warehouse in China
2. 集運 company consolidates all packages
3. Ships to HK (truck or air)
4. Deliver to your address or pickup point

**Cost comparison:**
| Service | Weight | Cost to HK | Speed |
|---------|--------|-----------|-------|
| SF Express Direct | 1kg | ¥25-35 | 1-2 days |
| 集運 (consolidated) | 1kg | ¥8-15 | 3-5 days |
| 集運 (sea) | 1kg | ¥3-5 | 7-14 days |

### 13.4 Restricted Items (Taobao → HK)
- Batteries (lithium) — air shipping restricted, must use ground
- Magnets — restricted air cargo
- Liquids — limited quantity
- Radio equipment (WiFi/BT/4G modules) — may need OFCA declaration
- Drones — restricted

---

## 14. Sustainable & Ethical Procurement

### 14.1 ESG in Procurement
- **Environmental:** RoHS, REACH, conflict minerals (Dodd-Frank Section 1502)
- **Social:** SA-8000, no child labor, fair wages, working hours
- **Governance:** Anti-bribery (FCPA, UK Bribery Act), transparent bidding

### 14.2 Conflict Minerals
- Tin, Tantalum, Tungsten, Gold (3TG)
- Must trace origin — not from DRC conflict zones
- CMRT (Conflict Minerals Reporting Template) from suppliers
- Applies to: capacitors (tantalum), solder (tin), connectors (gold plating)

### 14.3 Carbon Footprint
```
Procurement carbon = Σ(material weight × emission factor) + transport emissions
Transport: Sea (10g CO2/ton-km) < Rail (30g) < Truck (60g) < Air (600g)
```

---

## 15. Digital Procurement Tools

### 15.1 For Startups/SME

| Tool | Purpose | Cost |
|------|---------|------|
| **Google Sheets** | PO tracking, supplier database | Free |
| **Notion** | Supplier wiki, process docs | Free-$10/mo |
| **Airtable** | Inventory tracking, BOM management | Free-$20/mo |
| **Precoro** | Purchase order automation | $35/user/mo |
| **Tradegecko/QuickBooks Commerce** | Inventory + procurement | $39/mo |

### 15.2 BOM Management

**Best practice:**
- Single source of truth (master BOM in spreadsheet or PLM)
- Include: MPN, description, quantity, unit cost, supplier, lead time, alt part
- Version control (BOM v1.0, v1.1, etc.)
- Cost rollup: sum of all components + assembly + test + packaging
- Regular review: quarterly price updates, obsolescence check

---

## 16. Fleet Telematics Unit — Procurement Plan

### 16.1 BOM Procurement Strategy (4 vehicles → 100 vehicles)

**Phase 1: MVP (4 units)**
| Item | Source | Qty | Unit Cost | Total | Lead Time |
|------|--------|-----|-----------|-------|-----------|
| IPCBOX-CM5 | Waveshare official | 4 | ¥1,200 | ¥4,800 | 5-7 days |
| CM5 Lite 4GB | RPi authorized | 4 | ¥380 | ¥1,520 | In-stock or 4 weeks |
| SIM7600G-H M.2 | 1688 (verified) | 4 | ¥180 | ¥720 | 3-5 days |
| Samsung PRO Endurance 32GB | JD.com | 4 | ¥65 | ¥260 | 1-2 days |
| NVMe 256GB SSD | JD.com | 4 | ¥180 | ¥720 | 1-2 days |
| IMU (ROS premium) | Taobao | 4 | ¥167 | ¥668 | 3-5 days |
| AHD cameras (×4 per unit) | 1688 | 16 | ¥45 | ¥720 | 3-5 days |
| Luckfox Pico Ultra W (×2) | Official store | 8 | ¥89 | ¥712 | 3-5 days |
| AHD USB capture card | Taobao | 4 | ¥120 | ¥480 | 3-5 days |
| Wiring harness + connectors | 1688 custom | 4 | ¥150 | ¥600 | 7-10 days |
| Enclosure (IP55 aluminum) | 1688 | 4 | ¥200 | ¥800 | 7-14 days |
| SIM cards (CMHK IoT) | CMHK | 4 | ¥0 (with plan) | ¥0 | 3-5 days |
| Misc (cables, thermal, mounting) | Taobao | 4 | ¥100 | ¥400 | 3-5 days |
| **Total BOM (4 units)** | | | | **¥12,400** | |
| **Per unit** | | | | **¥3,100 (~HK$3,400)** | |

**Phase 2: Growth (10-50 units)**
- Move to 1688 bulk pricing — expect 15-25% BOM reduction
- Negotiate MOQ breaks with Waveshare (10+ units)
- Custom wiring harness from Shenzhen factory
- Custom enclosure with your logo (MOQ usually 50-100)
- **Target BOM: ¥2,400-2,600/unit (~HK$2,640-2,860)**

**Phase 3: Scale (100+ units)**
- Direct factory relationships for all components
- Custom PCBA (integrate CAN + power + IMU on single board)
- Tooling for custom enclosure (¥8,000-15,000 one-time)
- Volume pricing on CM5 from authorized distributor
- **Target BOM: ¥1,800-2,000/unit (~HK$1,980-2,200)**

### 16.2 Supplier Risk Assessment

| Component | Risk Level | Mitigation |
|-----------|-----------|-----------|
| CM5 module | HIGH (single source RPi) | Pre-order, monitor stock, evaluate RK3588 alternative |
| SIM7600G-H | MEDIUM (fakes exist) | Buy from verified 1688 store, test IMEI |
| Luckfox Pico | MEDIUM (small company) | Stock 2-3 spares, evaluate alternatives (ESP32-S3 + camera) |
| AHD cameras | LOW (commodity) | Multiple 1688 suppliers, interchangeable |
| Enclosure | LOW (commodity) | Multiple sources, standard dimensions |

### 16.3 Lead Time Calendar (Order → Install)

```
Week 0: Place all orders
Week 1: Components arrive (China→HK)
Week 2: Assembly + firmware flash + testing (per unit: 4-6 hours)
Week 3: Vehicle installation (per vehicle: 5-8 hours)
Week 4: Commissioning + customer training (2 hours)
```

**Total: 4 weeks from order to live system**

---

## 17. Key Textbooks & References

1. **Lysons & Farrington** — "Purchasing and Supply Chain Management" (the bible)
2. **Monczka et al.** — "Purchasing and Supply Management" (academic standard)
3. **Christopher** — "Logistics & Supply Chain Management" (strategy)
4. **Chopra & Meindl** — "Supply Chain Management" (quantitative)
5. **Burt, Petcavage, Pinkerton** — "Supply Management" (practical)
6. **CIPS (Chartered Institute of Procurement & Supply)** — Professional body, certification
7. **ISM (Institute for Supply Management)** — US-based, CPM certification
8. **APICS/ASCM** — CPIM, CSCP certifications (supply chain)

---

*20-year procurement specialist knowledge — applied to Emperor Fleet Management*
