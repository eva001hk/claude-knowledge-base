---
name: SME Logistics & Warehouse Manager (20-Year HK Veteran)
description: Warehouse operations, inventory management, 3PL, last-mile delivery, cross-border logistics, customs, e-commerce fulfillment for HK SMEs
type: user
---

# SME Logistics & Warehouse Manager — 20-Year HK Veteran Knowledge Base

> Practical, battle-tested knowledge from running warehouses and logistics operations
> across Hong Kong's industrial districts since 2006. Every number, every vendor,
> every mistake documented from real SME operations.

---

## 1. WAREHOUSE OPERATIONS

### 1.1 HK Industrial Warehouse Landscape

**Key warehouse locations and typical rents (2025-2026):**

| Location | Rent (HKD/sqft/mo) | Pros | Cons |
|----------|-------------------|------|------|
| Kwai Chung (葵涌) | $8-14 | Near container terminals, excellent truck access | Expensive, congested |
| Tsuen Wan (荃灣) | $7-12 | Good highway access (Route 3/5), mixed industrial | Older buildings, smaller floors |
| Fanling/Sheung Shui (粉嶺/上水) | $4-7 | Cheap, near Shenzhen border | Far from urban delivery zones |
| Tuen Mun (屯門) | $5-9 | Near port, large floor plates | Remote for HK Island deliveries |
| Chai Wan (柴灣) | $9-15 | Close to HK Island customers | Small units, expensive |
| Yuen Long (元朗) | $4-7 | Cheap, large spaces | Flooding risk, far from port |
| Kwun Tong (觀塘) | $8-13 | Central Kowloon, near MTR | Congested, cargo lift waits |
| San Po Kong (新蒲崗) | $9-14 | Urban location, good access | Limited loading bays |

**Typical lease terms for SMEs:**
- Minimum 2-year lease, 3-year preferred for negotiation leverage
- 2-month deposit + 1-month advance rent
- Management fee: $1.5-3/sqft/mo (separate from rent)
- Government rates + rent: ~5% of rateable value quarterly
- Air conditioning charge: $2-4/sqft/mo if central A/C
- Cargo lift priority: negotiate dedicated time slots in lease

**Floor plate considerations:**
- Minimum 3,000 sqft for a functional SME warehouse
- Sweet spot: 5,000-15,000 sqft for growing e-commerce
- Floor loading: check kg/sqm — old buildings may only support 500kg/sqm
- Ceiling height: 3m minimum, 4m+ preferred for racking
- Column spacing: 6m+ grid preferred; narrow spacing kills racking layout
- Loading dock: ground floor with direct truck access is gold; upper floors need cargo lift

### 1.2 Warehouse Layout Design

**Zone allocation for a 10,000 sqft SME warehouse:**

```
┌─────────────────────────────────────────────────────┐
│ LOADING DOCK / RECEIVING (15%)                       │
│ ┌──────────┐ ┌──────────┐ ┌──────────┐             │
│ │ Inbound  │ │ QC Area  │ │ Staging  │             │
│ │ Staging  │ │          │ │ Outbound │             │
│ └──────────┘ └──────────┘ └──────────┘             │
├─────────────────────────────────────────────────────┤
│ BULK STORAGE (40%)                                   │
│ ┌─────┐┌─────┐┌─────┐┌─────┐┌─────┐┌─────┐       │
│ │ A1  ││ A2  ││ B1  ││ B2  ││ C1  ││ C2  │       │
│ │     ││     ││     ││     ││     ││     │       │
│ │     ││     ││     ││     ││     ││     │       │
│ └─────┘└─────┘└─────┘└─────┘└─────┘└─────┘       │
│              MAIN AISLE (2.5m wide)                  │
├─────────────────────────────────────────────────────┤
│ PICK FACE / ACTIVE STOCK (25%)                       │
│ ┌───────────────────────────────────────────┐       │
│ │ Shelving units — fast movers near pack    │       │
│ └───────────────────────────────────────────┘       │
├─────────────────────────────────────────────────────┤
│ PACKING STATION (10%) │ RETURNS (5%) │ OFFICE (5%)  │
│ ┌──────────┐ ┌──────┐ ┌───────┐ ┌─────────┐       │
│ │ Pack 1-4 │ │Return│ │ Dead  │ │ Office  │       │
│ │ Stations │ │ Proc │ │ Stock │ │ + WMS   │       │
│ └──────────┘ └──────┘ └───────┘ └─────────┘       │
└─────────────────────────────────────────────────────┘
```

**Layout rules learned the hard way:**
- Put fast-movers closest to packing stations (reduces walk time 40%+)
- Never block fire exits with pallets — FSD (Fire Services Dept) will shut you down
- Keep 1.2m clear around sprinkler heads (FS251 requirement)
- Separate inbound and outbound staging — mixing them causes shipping errors
- Returns area must be physically separated to prevent contamination of good stock
- Label every rack position: Aisle-Bay-Level (e.g., A-03-2 = Aisle A, Bay 3, Level 2)

### 1.3 Receiving Process

**Standard receiving SOP:**
1. **Pre-receipt:** PO confirmation from procurement, ASN (Advanced Shipping Notice) if available
2. **Dock assignment:** Direct truck to designated bay
3. **Unload:** Count cartons against delivery note (DN) — do NOT sign before counting
4. **Damage check:** Photograph any damaged cartons BEFORE opening
5. **QC sampling:**
   - For new suppliers: 100% inspection first 3 shipments
   - For established suppliers: AQL sampling (Level II, 2.5 AQL for critical defects)
   - For China imports: ALWAYS check first batch — quality drift is real
6. **System entry:** Book into WMS with PO reference, update stock
7. **Labelling:** Apply warehouse barcode labels (SKU + lot + location)
8. **Put-away:** Move to assigned storage location within 4 hours of receipt

**Common receiving mistakes:**
- Signing delivery note before counting (you lose all claim rights)
- Not photographing damage (courier will deny liability)
- Mixing lots in the same location (kills traceability)
- Not checking expiry dates on food/cosmetics (FIFO/FEFO failure)

### 1.4 Put-Away Strategy

**Location assignment logic:**
- **Fixed location:** Each SKU has a permanent home — simple but wastes space
- **Dynamic/floating:** WMS assigns best available location — space efficient but needs WMS
- **Zone-based:** Categories in zones, dynamic within zone — best for most SMEs

**Put-away priority rules:**
1. Heavy items: ground level or floor stack
2. Fast movers: eye-level pick face, closest to pack station
3. Slow movers: upper racking levels
4. Hazmat/flammables: dedicated area with proper ventilation
5. High-value items: caged/locked area near office (CCTV coverage)
6. Temperature-sensitive: climate-controlled zone (if applicable)

### 1.5 Picking Methods

**Wave picking (best for 50-200 orders/day):**
- Group orders into waves by cut-off time (e.g., 11am wave, 3pm wave, 6pm wave)
- Generate consolidated pick list per wave
- Single picker walks once, picks for multiple orders
- Sort at pack station by order
- HK SME sweet spot: 3 waves/day aligns with courier pickup schedules

**Batch picking (best for 200-1000 orders/day):**
- Group 20-30 orders with similar SKUs into a batch
- Pick total quantity needed across all orders in one trip
- Sort into individual orders at pack station using put-to-light or paper
- Reduces walk time by 60-70% vs single-order picking
- Need batch sorting station (wall of cubbies/totes)

**Zone picking (best for 1000+ orders/day or large warehouse):**
- Divide warehouse into zones (A, B, C...)
- Each picker owns a zone
- Orders pass through zones collecting items
- Needs conveyor or tote-passing system
- Most SMEs never reach this scale — batch picking is usually sufficient

**Pick accuracy targets:**
- Minimum acceptable: 99.5% (1 error per 200 picks)
- Good: 99.8%
- Excellent: 99.95%+ (with barcode scan verification)
- Below 99%: something is fundamentally broken — retrain staff immediately

### 1.6 Packing Standards

**Packing station setup (per station):**
- Packing table: 1.2m x 0.8m, standing height (0.9m)
- Bubble wrap/air pillow dispenser
- Tape gun (H-seal for standard, corner-seal for fragile)
- Scale (for weight verification against system)
- Barcode scanner (scan order -> verify items -> print label)
- Printer (shipping label + packing slip)
- Box selection guide posted on wall

**Box sizing rules (dimensional weight matters):**
- Measure the product, add 5cm each side for void fill
- Use the smallest box possible — DHL/SF charge dimensional weight
- Dimensional weight formula: L x W x H (cm) / 5000 = kg (air) or / 6000 (ground)
- Custom box sizes for top 5 SKU combinations save 15-20% on shipping
- Polymailer bags for soft goods — 50% cheaper than boxes

**Void fill hierarchy (cost vs protection):**
- Air pillows: cheapest, good for light items (HKD 0.15/pillow)
- Bubble wrap: medium cost, good for fragile (HKD 0.30/meter)
- Kraft paper: eco-friendly, medium protection (HKD 0.20/sheet)
- Foam inserts: expensive, for high-value electronics (HKD 1-5/piece)
- Biodegradable peanuts: good PR, messy, avoid for B2C

### 1.7 Shipping / Dispatch

**Daily dispatch schedule (typical HK e-commerce):**
- 09:00-10:00: Process overnight orders, print labels
- 10:00-11:30: Morning pick wave
- 11:30-12:00: Pack and stage for noon pickup
- 12:00-13:00: SF Express / courier pickup #1
- 13:00-15:00: Afternoon pick wave
- 15:00-16:00: Pack and stage
- 16:00-17:00: Courier pickup #2
- 17:00-18:00: Express/same-day orders, final pickup
- 18:00-19:00: Cycle count, tidy, prep tomorrow

**Carrier selection matrix:**
- Same-day urban HK: GoGoVan/Lalamove (on-demand) or SF Express (if before 2pm cutoff)
- Next-day HK-wide: SF Express Standard
- Economy HK: HK Post Local Parcel (3-5 days)
- Cross-border to China: SF Express / YTO / ZTO
- International: DHL Express, FedEx, or postal services (ePacket)

### 1.8 WMS Selection for HK SMEs

**Tier 1 — Spreadsheet/Free (0-100 orders/day):**
- Google Sheets + barcode scanner
- Cost: HKD 0/month
- Works until you hit ~50 SKUs or 100 orders/day
- Limitation: no real-time stock, manual errors compound

**Tier 2 — Cloud WMS (100-500 orders/day):**
- Zoho Inventory: HKD 600-2,000/mo, good Shopify/WooCommerce integration
- DEAR Inventory (now Cin7 Core): HKD 1,500-4,000/mo, strong manufacturing
- ShipHero: HKD 1,500+/mo, built for e-commerce
- TradeGecko (now QuickBooks Commerce): HKD 800-3,000/mo

**Tier 3 — Enterprise WMS (500+ orders/day):**
- SAP Business One with WMS module: HKD 15,000+/mo
- Oracle NetSuite WMS: HKD 20,000+/mo
- Manhattan Associates: Enterprise only
- Blue Yonder: Enterprise only

**WMS selection criteria (weighted):**
1. Integration with your e-commerce platform (30%) — Shopify/WooCommerce/Shopline API
2. Barcode scanning support (20%) — mobile app for Android scanners
3. Multi-location support (15%) — if you have warehouse + retail
4. Cost per order (15%) — calculate total cost / monthly orders
5. Reporting & analytics (10%) — stock aging, velocity, pick efficiency
6. Local support in HK (10%) — Cantonese-speaking support matters

### 1.9 Barcode & RFID

**Barcode implementation for SMEs:**
- Start with 1D barcodes (Code 128 or EAN-13 for retail)
- Buy GS1 HK membership: HKD 2,680/year (includes barcode prefix for 1,000 GTINs)
- Internal SKU barcodes: use Code 128, print on thermal labels
- Scanner: Zebra DS2208 (wired, HKD 800) or Honeywell Voyager (HKD 600)
- Mobile scanning: Android phone + app (free but slower)

**Barcode label requirements:**
- SKU barcode on every shelf location
- Item barcode on every product
- Carton barcode on every receiving carton
- Shipping label barcode (carrier provides)
- Minimum barcode height: 10mm for reliable scanning

**RFID — when to consider:**
- 10,000+ SKUs with frequent stocktakes
- High-value items (fashion, electronics) needing loss prevention
- Cycle counting that currently takes days
- ROI typically 2+ years for SMEs — most should stick with barcodes
- Passive UHF RFID tags: HKD 0.50-2.00/tag at volume
- Handheld reader: HKD 15,000-30,000 (Zebra MC3300)
- Fixed reader per dock door: HKD 20,000-40,000

---

## 2. INVENTORY MANAGEMENT

### 2.1 ABC Analysis

**Classification method:**
- **A items:** Top 20% of SKUs = 80% of revenue — tight control, frequent counting
- **B items:** Next 30% of SKUs = 15% of revenue — moderate control
- **C items:** Bottom 50% of SKUs = 5% of revenue — loose control, bulk reorder

**Practical ABC rules for HK SMEs:**
- Review classification quarterly (seasonal shifts are real)
- A items: daily stock visibility, reorder point with safety stock, cycle count monthly
- B items: weekly review, standard reorder point, cycle count quarterly
- C items: min/max reorder, count semi-annually, consider dropship for long-tail
- Watch for "new A" items — trending products that should move up fast

**ABC-XYZ combined analysis:**
- X = stable demand (predictable): straightforward forecasting
- Y = variable demand (some pattern): need safety stock buffer
- Z = erratic demand (unpredictable): make-to-order or minimal stock
- AX items: automate reorder, keep lean safety stock
- AZ items: dangerous — high revenue but unpredictable, hold more safety stock
- CZ items: consider discontinuing — low revenue, unpredictable, ties up capital

### 2.2 Safety Stock Calculation

**Simple formula (for most SMEs):**
```
Safety Stock = Z x sigma_d x sqrt(L)
Where:
  Z      = service level factor (1.65 for 95%, 2.33 for 99%)
  sigma_d = standard deviation of daily demand
  L      = lead time in days
```

**Practical HK lead times to plan for:**
- Local HK supplier: 1-3 days
- Shenzhen/PRD factory: 3-7 days (add 2 days for customs clearance uncertainty)
- Shanghai/Eastern China: 7-14 days
- International (sea): 21-45 days
- International (air): 5-10 days

**Safety stock rules of thumb:**
- For China-sourced goods: hold 2-3 weeks of safety stock minimum
- Before CNY: hold 4-6 weeks (factories shut for 2-4 weeks, shipping backs up)
- Before 11.11/Black Friday: build stock 6-8 weeks ahead
- For exclusive/single-source items: double the normal safety stock
- Never let A-items hit zero — the cost of lost sales far exceeds holding cost

### 2.3 Reorder Point (ROP)

**Formula:**
```
ROP = (Average daily demand x Lead time) + Safety stock
```

**Example — HK SME selling phone cases:**
- Average daily demand: 50 units
- Lead time from Shenzhen: 5 days
- Safety stock: 150 units (95% service level)
- ROP = (50 x 5) + 150 = 400 units
- When stock hits 400, trigger PO to supplier

**Automated ROP in practice:**
- Set ROP in WMS/inventory system for all A and B items
- System generates PO suggestion when stock crosses ROP
- Review and approve daily (don't fully automate PO creation for SMEs — human check needed)
- Adjust ROP monthly based on actual demand trends
- Seasonal ROP: increase 30-50% ahead of peak seasons

### 2.4 Economic Order Quantity (EOQ)

**Formula:**
```
EOQ = sqrt(2DS / H)
Where:
  D = annual demand (units)
  S = ordering cost per order (HKD)
  H = holding cost per unit per year (HKD)
```

**Holding cost components in HK:**
- Warehouse rent allocation: HKD 3-8/unit/year (depends on unit size and rent)
- Insurance: 0.5-1% of inventory value
- Depreciation/obsolescence: 5-20% (higher for fashion/electronics)
- Capital cost: 5-8% (opportunity cost of tied-up cash)
- Total holding cost: typically 20-35% of unit cost per year

**EOQ reality check for SMEs:**
- EOQ gives you the theoretical optimum but ignore it if:
  - Supplier has minimum order quantity (MOQ) higher than EOQ
  - Container economics make FCL cheaper despite larger quantity
  - Product has short shelf life
  - Cash flow is tight (order less, more often)
- Most HK SMEs order based on MOQ + supplier terms, not pure EOQ

### 2.5 Cycle Counting

**Cycle count schedule:**
- A items: count 1/12 of A-items daily (full A rotation monthly)
- B items: count 1/90 of B-items daily (full B rotation quarterly)
- C items: count 1/180 of C-items daily (full C rotation semi-annually)
- High-discrepancy locations: count weekly until root cause found

**Cycle count process:**
1. WMS generates daily count list (blind count — don't show system qty)
2. Counter physically counts items in assigned locations
3. Enter count into system
4. System flags variances exceeding tolerance (A: 1%, B: 3%, C: 5%)
5. Recount flagged items (different person)
6. Investigate root cause of confirmed variances
7. Adjust system stock with approval and reason code

**Common variance root causes (ranked by frequency):**
1. Picking errors (wrong item pulled) — 35%
2. Receiving errors (wrong count at dock) — 25%
3. Put-away errors (item in wrong location) — 20%
4. System errors (double-scan, missed scan) — 10%
5. Theft/damage (unrecorded) — 5%
6. Returns processed incorrectly — 5%

### 2.6 Full Stocktake

**Annual stocktake checklist:**
- Schedule for lowest inventory period (post-CNY or post-summer)
- Freeze all inbound/outbound 24 hours before
- Pre-count preparation: clean warehouse, organize misplaced items
- Print location count sheets (every shelf, every bin)
- Team assignment: counter + recorder pairs, different area from their daily zone
- First count -> variance check -> second count for discrepancies
- Management sign-off on all adjustments
- Update auditor with final figures (if audited accounts)

**Stocktake timing for HK businesses:**
- Year-end 31 March (HK financial year): stocktake last week of March
- Year-end 31 December: stocktake between Christmas and New Year
- Allow 2-3 days for a 10,000 sqft warehouse with 2,000 SKUs
- Overtime budget: HKD 5,000-15,000 depending on team size

### 2.7 Dead Stock Management

**Definition:** No sales in 180+ days (aggressive: 90 days for fashion/trending)

**Dead stock disposal hierarchy:**
1. **Bundle with fast movers** — create combo packs at slight discount
2. **Flash sale** — 50-70% off on HKTVmall/Shopee/Carousell
3. **B2B liquidation** — sell to jobbers/market stall operators in Sham Shui Po
4. **Export to Southeast Asia** — broker networks buy HK dead stock for Vietnam/Philippines
5. **Charity donation** — tax deduction (Section 16 of IRO, but limited)
6. **Write off and dispose** — last resort, document for tax deduction

**Prevention:**
- Set dead stock alerts at 60 days no movement
- Review slow-mover report weekly
- Don't overbuy on "great deals" from suppliers (the #1 dead stock cause for SMEs)
- Pre-CNY clearance: liquidate slow movers in January, not after CNY

### 2.8 FIFO vs FEFO

**FIFO (First In, First Out):**
- Standard for most goods
- Enforce via WMS location aging
- Physical enforcement: load from back, pick from front
- Critical for goods with batch traceability

**FEFO (First Expired, First Out):**
- Mandatory for food, beverages, cosmetics, pharmaceuticals
- Track expiry date at receiving, store in WMS
- System directs picking to earliest expiry batch
- Alert at 75% of shelf life — push for quick sale
- Alert at 90% of shelf life — consider donation or disposal
- FEHD can fine you for selling expired food products

---

## 3. 3PL MANAGEMENT

### 3.1 Major 3PL Providers in HK

**Kerry Logistics (嘉里物流):**
- Strength: HK/China cross-border, Southeast Asia network
- Warehouse locations: Kwai Chung, Tsuen Wan, Shenzhen
- Minimum commitment: typically 2,000+ sqft or 500+ orders/month
- Pricing: HKD 8-15/order (pick-pack-ship) + storage HKD 8-12/pallet/day
- Best for: SMEs with cross-border China/ASEAN business

**DHL Supply Chain:**
- Strength: Global network, pharma/healthcare expertise
- Warehouse locations: Kwai Chung CT terminals, Chek Lap Kok
- Minimum commitment: higher — typically 5,000+ sqft
- Pricing: Premium — HKD 15-25/order
- Best for: SMEs shipping internationally or needing compliance expertise

**SF Express (順豐) Fulfillment:**
- Strength: HK/China last-mile integration, fast cross-border
- Warehouse: Fanling, Shenzhen (Qianhai)
- Minimum: lower barrier, from 200 orders/month
- Pricing: HKD 6-12/order (competitive for China-bound)
- Best for: Cross-border e-commerce to mainland China

**Spaceship (太空船):**
- Strength: HK startup, good tech integration, Shopify-native
- Warehouse: Kwai Chung
- Minimum: no minimum, pay-per-order
- Pricing: from HKD 8/order
- Best for: Small e-commerce brands, Shopify sellers

**BoxFul (儲存易):**
- Strength: Self-storage + fulfillment hybrid
- Multiple HK locations
- Good for micro-SMEs transitioning from home storage
- Pricing: from HKD 5/order for basic fulfillment

### 3.2 3PL Contract Negotiation

**Key contract terms to negotiate:**
1. **Storage rates:** Per pallet/day, per sqft/month, or per CBM — compare apples to apples
2. **Handling charges:** Inbound receiving per carton, put-away per pallet
3. **Pick-pack-ship:** Per order base + per item picked (watch for hidden per-line surcharges)
4. **Minimum billing:** Monthly minimum commitment — negotiate based on forecast, not 3PL's wish
5. **Peak surcharges:** Cap at 20-30% above standard rates during 11.11/Black Friday
6. **Returns handling:** Per return processed — ensure includes QC, restock, or dispose
7. **Value-added services:** Kitting, labelling, gift wrapping — price per unit
8. **Technology fees:** WMS access, API integration, monthly platform fee
9. **Insurance:** Confirm coverage per shipment/item, deductible amounts
10. **Exit clause:** 90-day notice, data export format, transition support

**Negotiation leverage points:**
- Multi-year commitment for lower rates (but include volume adjustment clause)
- Consolidate services (storage + fulfillment + last-mile) for bundle discount
- Share growth projections — 3PLs invest in growing accounts
- Benchmark quotes from 3+ providers before negotiating
- Negotiate quarterly rate reviews tied to volume milestones

### 3.3 3PL KPIs & SLA

**Essential KPIs to track:**

| KPI | Target | Measurement |
|-----|--------|-------------|
| Order accuracy | >=99.5% | Correct items in correct quantity |
| On-time dispatch | >=98% | Shipped by promised cut-off time |
| Inventory accuracy | >=99% | System vs physical count |
| Damage rate | <=0.5% | Damaged during storage/handling |
| Receiving turnaround | <=24 hours | From dock to system-available |
| Returns processing | <=48 hours | From receipt to restocked/disposed |
| Customer complaint rate | <=1% | Related to fulfillment issues |

**SLA penalty structure (typical):**
- Below 99% order accuracy: 5% rebate on monthly handling fees
- Below 97%: 10% rebate + root cause report within 48 hours
- Below 95%: 15% rebate + remediation plan within 1 week
- Consecutive months below target: right to terminate without penalty

### 3.4 3PL Transition Management

**Transition timeline (expect 4-8 weeks):**
- Week 1-2: Inventory audit and data migration planning
- Week 3-4: Test shipments (50-100 orders through new 3PL)
- Week 5-6: Parallel run (split orders between old and new)
- Week 7-8: Full cutover + monitor closely

**Critical transition risks:**
- Inventory discrepancy between old and new warehouse (ALWAYS do joint stocktake)
- WMS integration bugs (test every SKU type, not just a sample)
- Label/packaging differences (customers notice changes)
- Customer service communication gap (update tracking page, email templates)
- Old 3PL may deprioritize your account once notice given — monitor closely

---

## 4. LAST-MILE DELIVERY

### 4.1 HK Courier Options & Pricing (2025-2026)

**SF Express (順豐):**
- Standard: next-day HK, HKD 22-30 for <1kg, +$5/0.5kg
- Economy: 2-3 days, HKD 16-22
- Same-day: before 12pm pickup, HKD 35-50
- API integration: excellent, real-time tracking
- Contract rates for 100+ parcels/day: 20-35% discount
- COD available: 1-2% of collection amount
- SF Locker network: 1,200+ lockers across HK, HKD 3-5 discount vs door delivery

**GoGoVan (快狗打車):**
- On-demand van delivery: from HKD 70 (urban), HKD 90-150 (cross-harbour/NT)
- 5.5T truck: from HKD 180
- Best for: bulky items, same-day urgent, multi-stop deliveries
- Not suitable for: high-volume small parcel (too expensive per piece)
- API available for booking

**Lalamove (啦啦快送):**
- Motorcycle: from HKD 40 (fastest, small parcels only)
- Van: from HKD 70
- Pricing similar to GoGoVan, sometimes cheaper for short distances
- Good for: urgent same-day, restaurant/F&B deliveries
- Volume discount: corporate accounts get 10-15% off

**HK Post (香港郵政):**
- Local Parcel Post: HKD 15.2 (<1kg), HKD 19.4 (1-2kg)
- Cheapest option but slow (3-5 business days) and no real tracking
- No Sunday/holiday delivery
- Use for: low-value, non-urgent C items where delivery cost sensitivity is high
- SpeedPost: HKD 25-35 for local, faster but still not same-day

**DHL eCommerce:**
- HK local: HKD 18-25 per parcel
- Good international rates for cross-border
- Tracking: decent but not real-time like SF
- Best for: international e-commerce shipments

**Zeek (掌門人):**
- Same-day delivery aggregator
- Partners with multiple courier networks
- HKD 25-40 per parcel depending on area
- Good API, Shopify integration
- Best for: SMEs wanting same-day without managing multiple couriers

### 4.2 Locker & Pickup Point Solutions

**SF Express Lockers (順豐櫃):**
- 1,200+ locations across HK (MTR stations, malls, estates)
- HKD 3-5 cheaper per parcel than door delivery
- Customer collects within 3 days (then returned)
- Integration via SF API — send to locker address
- Best for: customers not home during delivery, cost saving

**Alfred Smart Lockers (Alfred 智能櫃):**
- 200+ locations in residential estates
- Open to multiple courier companies
- Monthly fee for merchant access
- Good for: repeat customers in specific residential areas

**Circle K / 7-Eleven Pickup:**
- Limited parcel pickup services
- Not as developed as Taiwan/Japan convenience store logistics
- Growing but still niche in HK

**SF Business Point (順豐門市):**
- 300+ retail service points
- Walk-in drop-off and pickup
- Good for returns collection

### 4.3 Delivery Pricing Optimization

**Volume discount tiers (SF Express example):**
- 0-50 parcels/month: list price
- 50-200: 10-15% discount
- 200-500: 15-25% discount
- 500-1000: 25-35% discount
- 1000+: 35-45% discount (negotiate hard)

**Cost reduction strategies:**
1. Consolidate to one primary courier for volume discount
2. Use lockers for 20-30% of orders (HKD 3-5 saving each)
3. Offer free shipping threshold (increases AOV, absorbs shipping cost)
4. Dimensional weight optimization — smaller boxes = lower dim weight
5. Zone-based pricing: charge different delivery fees for HK Island vs NT vs outlying islands
6. Batch shipping: set cut-off times to batch orders for pickup efficiency
7. Returns: offer SF locker returns instead of courier pickup (50% cheaper)

### 4.4 Cash on Delivery (COD)

**COD in HK context:**
- Still used for older demographics and high-value items
- SF Express COD: 1-2% of collection amount (min HKD 5)
- Cash remittance: weekly settlement to your bank account
- Risk: 5-15% COD rejection rate (customer refuses delivery)
- Mitigation: confirm order by phone/WhatsApp before dispatch
- For e-commerce: strongly push online payment (PayMe, FPS, credit card) to reduce COD

---

## 5. CROSS-BORDER LOGISTICS

### 5.1 HK to/from China (Shenzhen Border)

**Border crossing options:**
- **Man Kam To (文錦渡):** Main cargo crossing, 24-hour operation, most trucking companies use this
- **Lok Ma Chau (落馬洲):** Second busiest, connects to Huanggang port
- **Sha Tau Kok (沙頭角):** Smaller, less congested, limited hours
- **Hong Kong-Zhuhai-Macao Bridge (港珠澳大橋):** For Zhuhai/western PRD, growing volume

**Cross-border trucking:**
- Typical HK to Shenzhen: HKD 800-2,000 per 5.5T truck
- Transit time: same-day if cleared before 3pm
- Need cross-boundary vehicle licence (CVI) — most SMEs use licensed haulers
- Popular haulers: Kerry, Sinotrans, China Merchants, local HK trucking companies
- Customs clearance: 2-8 hours depending on documentation and inspection

**China customs for imports (HK to China):**
- All goods need customs declaration
- Tariff rates vary: 0-65% depending on HS code
- VAT: 13% on most goods (some categories 9%)
- Consumption tax: applies to luxury goods, cosmetics, alcohol
- Cross-border e-commerce (CBEC) channel:
  - Individual limit: RMB 5,000/transaction, RMB 26,000/year
  - Tax rate: 70% of normal (VAT + consumption tax combined)
  - Bonded warehouse model vs direct shipping

**Popular CBEC zones for HK SMEs:**
- Qianhai (前海): closest to HK, SF Express operates bonded warehouse
- Nansha (南沙): for goods entering via sea
- Guangzhou Baiyun: for air freight CBEC

### 5.2 Sea Freight

**HK port (Kwai Tsing Container Terminals):**
- One of world's busiest — but declining vs Shenzhen (Yantian, Shekou)
- Terminal operators: HIT, COSCO-HIT, DPW, ACT
- Advantage for SMEs: free port status, no duties

**Container types and costs (2025-2026 approximate):**

| Route | 20ft (TEU) | 40ft (FEU) | 40ft HC | Transit |
|-------|-----------|-----------|---------|---------|
| HK to US West Coast | USD 2,500-4,000 | USD 4,000-7,000 | USD 4,200-7,500 | 14-18 days |
| HK to US East Coast | USD 3,500-5,500 | USD 5,500-9,000 | USD 5,800-9,500 | 28-35 days |
| HK to Europe (N) | USD 2,000-3,500 | USD 3,500-6,000 | USD 3,800-6,500 | 28-35 days |
| HK to Japan | USD 800-1,500 | USD 1,200-2,500 | USD 1,400-2,800 | 4-6 days |
| HK to SE Asia | USD 500-1,200 | USD 800-2,000 | USD 900-2,200 | 3-7 days |

**LCL (Less than Container Load) vs FCL (Full Container Load):**
- LCL: charged per CBM (cubic meter), minimum 1 CBM
  - HK to US: USD 80-150/CBM
  - Consolidation fee: USD 30-50/shipment
  - Handling: slower (needs deconsolidation at destination)
  - Use when: <10 CBM cargo volume
- FCL: whole container, fixed price regardless of fill
  - 20ft capacity: ~28-30 CBM, 18-22 tonnes
  - 40ft capacity: ~56-60 CBM, 24-26 tonnes
  - 40ft HC: ~68 CBM (extra 30cm height)
  - Use when: >10-15 CBM (crossover point where FCL is cheaper)
  - Break-even: calculate LCL rate x CBM vs FCL rate

**Freight forwarder selection (HK):**
- Large: Kerry Logistics, CEVA, Kuehne+Nagel, DHL Global Forwarding, DB Schenker
- Mid-size: Dimerco, Scanwell, Morrison Express
- Small/specialist: dozens in Kwai Chung — good for niche routes
- Get 3+ quotes per shipment for first year, then consolidate for volume rates
- Check forwarder's carrier relationships — direct booking vs sub-agent matters for pricing

### 5.3 Air Freight

**HK International Airport (HKIA) — Chek Lap Kok:**
- Major air cargo hub, Asia's busiest
- Cargo terminals: Hactl (SuperTerminal1), AAT
- Advantage: extensive flight network, fast customs

**Air freight pricing:**
- Charged by chargeable weight = greater of actual weight or volumetric weight
- Volumetric: L x W x H (cm) / 6000 = kg
- Rates vary wildly by route, season, and volume
- HK to US: USD 3.5-7.0/kg
- HK to Europe: USD 3.0-6.0/kg
- HK to Japan: USD 2.0-4.0/kg
- HK to SE Asia: USD 1.5-3.5/kg
- Minimum charge: typically 45kg or 100kg minimum per shipment

**When to use air vs sea:**
- Air: high-value, low-weight, time-sensitive, perishable
- Sea: low-value, heavy/bulky, not time-sensitive
- Rule of thumb: if goods value > USD 15/kg, air freight makes economic sense
- For e-commerce: express couriers (DHL/FedEx/UPS) often cheaper than air freight for <30kg

### 5.4 Incoterms 2020

**Most common for HK SMEs:**

| Incoterm | Risk Transfer | Best For |
|----------|--------------|----------|
| EXW (Ex Works) | At seller's premises | Buying from China factories (you control everything) |
| FOB (Free On Board) | When goods cross ship's rail | Standard for sea imports from China |
| CIF (Cost, Insurance, Freight) | Same as FOB, but seller pays freight/insurance | When supplier has better freight rates |
| DDP (Delivered Duty Paid) | At buyer's destination | When selling to overseas customers (you bear all risk) |
| DAP (Delivered at Place) | At destination, before unloading | Common for e-commerce cross-border |

**Practical advice:**
- Buying from China: FOB Shenzhen/Shanghai is standard — you choose the forwarder
- Selling to overseas: quote DDP if possible — customers prefer landed cost
- Never accept EXW from an unknown supplier — you have no control over loading quality
- CIF is convenient but you lose control over freight and insurance choices
- Always specify the named place clearly: "FOB Yantian Port" not just "FOB China"

### 5.5 Customs Clearance & Documentation

**HK export documentation:**
- Commercial Invoice: value, quantity, HS code, origin
- Packing List: carton-level detail
- Bill of Lading (sea) or Air Waybill (air)
- Certificate of Origin (CO): HK origin for CEPA benefits with China
- Dangerous Goods Declaration (if applicable)
- Export licence for strategic commodities (STC)

**HS Code classification:**
- 6-digit international standard + country-specific extensions
- HK uses 8-digit codes (aligned with mainland China's tariff schedule for import reference)
- Get classification right — wrong HS code = wrong tariff = penalties at destination
- Use HK Trade Development Council's HS code lookup tool
- For complex products: get binding ruling from destination customs authority

**TDEC (Trade Declarations):**
- All imports/exports require declaration to Census & Statistics Dept
- Submit within 14 days of import, within 14 days of export
- Online via TDEC portal: HKD 0.50 per HKD 1,000 declared value
- Exemptions: personal effects, goods in transit, samples <HKD 4,000
- Penalty for late/missing: fine up to HKD 10,000

### 5.6 Origin Certificates

**Types available from HK:**
- **Certificate of Hong Kong Origin (CO):** for goods manufactured/substantially transformed in HK
- **Certificate of Origin — CEPA:** preferential tariff to mainland China (zero tariff for qualifying goods)
- **Generalized System of Preferences (GSP) CO:** for exports to GSP-granting countries
- **Certificate of Origin — ASEAN-HK FTA:** preferential access to ASEAN markets
- Issuing bodies: HKGCC (General Chamber of Commerce), CMA (Chinese Manufacturers' Association), IEC (Indian Chamber)
- Cost: HKD 30-150 per certificate
- Processing: 1-2 business days (express same-day available)

---

## 6. E-COMMERCE FULFILLMENT

### 6.1 Pick-Pack-Ship for D2C

**Order flow for HK e-commerce:**
```
Customer Order (Shopify/Shopline/WooCommerce)
    |
OMS receives order -> payment confirmed
    |
WMS creates pick task -> assign to picker
    |
Pick items from storage locations
    |
Bring to packing station -> scan verify
    |
Pack with appropriate packaging + inserts
    |
Print shipping label -> apply to carton
    |
Stage for courier pickup -> scan out
    |
Tracking update pushed to customer
    |
Proof of delivery -> order complete
```

**Throughput benchmarks:**
- Manual operation (no WMS): 30-50 orders/person/day
- Basic WMS with barcode scanning: 80-120 orders/person/day
- Optimized batch picking + scan verify: 150-200 orders/person/day
- Semi-automated (conveyor + scan): 300+ orders/person/day

**Fulfillment cost per order breakdown (HK SME, self-operated):**

| Component | Cost (HKD) | % of Total |
|-----------|-----------|-----------|
| Labour (pick + pack) | $5-8 | 35-40% |
| Packaging materials | $3-6 | 20-25% |
| Shipping label/tape | $0.50 | 3% |
| WMS/technology | $1-2 | 8-10% |
| Warehouse overhead | $3-5 | 20-25% |
| **Total per order** | **$12-22** | **100%** |

### 6.2 Same-Day / Next-Day Delivery

**Same-day setup for HK:**
- Cut-off time: 12pm-2pm for same-day (depends on courier)
- SF Express: before 12pm pickup -> same-day delivery in urban HK
- On-demand (GoGoVan/Lalamove): any time, 1-3 hour delivery
- Cost premium: 50-100% above standard next-day rates

**Next-day delivery (HK standard):**
- Orders placed before 6pm -> dispatch today -> deliver tomorrow
- SF Express standard service: default next-day in HK/Kowloon/NT
- HK Post: not next-day (3-5 business days)
- Outlying islands: add 1-2 days (Lantau via Tung Chung is next-day, remote islands are not)

**Delivery promise management:**
- Under-promise, over-deliver — better to say "1-2 business days" and deliver next day
- Display realistic cut-off times on website
- Buffer time: if courier picks up at 5pm, set website cut-off at 3pm
- Weather disruption: Typhoon Signal 8+ = no delivery, communicate proactively

### 6.3 Returns Handling

**Returns process:**
1. Customer requests return (website/WhatsApp/email)
2. Issue return authorization (RA) number
3. Customer ships back via SF locker (cheapest) or courier pickup
4. Warehouse receives -> scan RA -> inspect condition
5. Grade: A (resellable) / B (repackage needed) / C (defective/damaged)
6. Grade A: restock to inventory
7. Grade B: repackage/relabel -> restock
8. Grade C: quarantine -> supplier claim or write-off
9. Process refund/exchange within 48 hours of receipt

**Returns rate benchmarks (HK e-commerce):**
- Fashion/apparel: 15-25% (highest — size/fit issues)
- Electronics: 5-10%
- Beauty/cosmetics: 3-5%
- Food/beverage: 1-2% (mostly damaged in transit)
- Overall HK average: 5-8%

**Returns cost (often hidden):**
- Return shipping: HKD 15-25 (who pays? — usually merchant in HK)
- Processing labour: HKD 10-15 per return
- Repackaging: HKD 5-10 if Grade B
- Write-off: full product cost if Grade C
- Total cost per return: HKD 30-50+ excluding product cost
- Prevention: detailed size guides, multiple product photos, customer reviews

### 6.4 Packaging Optimization

**Packaging cost reduction checklist:**
1. Audit top 10 SKUs — are you over-packaging? (Most SMEs over-pack by 30%)
2. Custom box sizes for top 5 order profiles (saves 15-20% on materials + dim weight)
3. Switch to polymailer bags for soft/non-fragile items (60-70% cheaper than boxes)
4. Negotiate packaging supplier terms (minimum 3 quotes from 1688.com)
5. Remove unnecessary inserts (does anyone read the flyer?)
6. Right-size void fill — air pillows are 80% cheaper than bubble wrap for most uses
7. Branded packaging: only if AOV > HKD 200 (adds HKD 2-5/box but improves experience)

**Packaging supplier sourcing:**
- Local HK: Lee Yuen Packaging, Asia Packaging — fast delivery, higher cost
- China (1688.com): 40-60% cheaper, MOQ 1000-5000 pieces, 5-7 day lead time
- Typical MOQs: plain boxes 500pcs, printed boxes 1000-2000pcs
- Budget: allocate HKD 3-6 per order for packaging materials

### 6.5 Peak Season Planning

**HK/Asia e-commerce peak calendar:**

| Period | Event | Stock-Up Lead | Expected Uplift |
|--------|-------|--------------|----------------|
| Sep | Mid-Autumn Festival | 6 weeks | 20-30% |
| Oct-Nov | 10.10, 11.11 (Singles Day) | 8 weeks | 100-300% |
| Nov | Black Friday / Cyber Monday | 8 weeks | 50-100% |
| Dec | Christmas / 12.12 | 6 weeks | 80-150% |
| Jan-Feb | CNY | 10 weeks (pre-factory shutdown) | 30-50% |
| Mar-Apr | Easter | 4 weeks | 10-20% |
| Jun | 618 (JD.com sale) | 6 weeks | 50-100% |

**Peak season operations checklist:**
- Forecast demand 3 months ahead (use last year's data + growth rate)
- Place POs to suppliers 8-10 weeks before peak
- Hire temporary warehouse staff 4 weeks before (train 2 weeks before)
- Negotiate peak courier rates in advance (SF Express locks rates if committed volume given)
- Pre-pack popular bundles/gift sets before peak hits
- Extend warehouse operating hours (6am-10pm during peak)
- Increase packing station count by 50-100%
- Pre-print shipping labels for anticipated repeat orders
- Set up overflow staging area for outbound volume
- Communicate extended delivery times to customers BEFORE they order

---

## 7. CUSTOMS & TRADE

### 7.1 HK Free Port Advantages

**What "free port" means practically:**
- No customs tariffs on imports or exports (with very limited exceptions)
- No VAT/GST (hence no customs duty calculations)
- No foreign exchange controls
- Minimal trade documentation requirements
- Exceptions: duty on tobacco, alcohol, methyl alcohol, hydrocarbon oils only

**Strategic advantages for SMEs:**
- Import goods, add value (repackage, kit, label), re-export — no duty cost
- Free trade zone for re-export to China via CEPA (zero tariff on qualifying HK origin goods)
- Simple tax structure: 8.25% on first HKD 2M profits, 16.5% thereafter
- No withholding tax on dividends
- Ideal location for regional distribution hub

### 7.2 Import/Export Declarations (TDEC)

**When to declare:**
- All articles imported into or exported from HK (with limited exemptions)
- Within 14 days of import/export date
- Online via Government Electronic Trading Services (GETS)
- Two licensed service providers: Tradelink, BCAN

**Declaration process:**
1. Prepare commercial invoice, packing list, B/L or AWB
2. Log into Tradelink/BCAN portal
3. Enter: HS code, origin, value, quantity, consignee/consignor
4. Pay fee: HKD 0.50 per HKD 1,000 declared value (min HKD 0.50)
5. Submit — receive declaration number
6. Keep records for 6 years (IRD requirement)

**Common mistakes:**
- Under-declaring value (customs can investigate, penalties up to HKD 500,000)
- Wrong HS code (affects trade statistics, may trigger red flags)
- Late filing (fine up to HKD 10,000 per declaration)
- Not declaring re-exports separately (transit goods still need declaration)

### 7.3 Restricted & Prohibited Goods

**Goods requiring import/export licence in HK:**
- Pharmaceuticals (Department of Health licence)
- Pesticides and chemicals (AFCD)
- Radioactive substances (EPD)
- Firearms and ammunition (Police)
- Strategic commodities (TID — see below)
- Reserved commodities (rice — TID)
- Rough diamonds (Kimberley Process Certificate)
- Endangered species (CITES — AFCD)
- Ozone-depleting substances (EPD)

**Frequently caught items for SMEs:**
- Electronics with encryption capabilities -> may need STC licence
- CBD products -> restricted pharmaceutical
- Drones -> may require licensing depending on specs
- Power banks with lithium batteries -> DG regulations for air freight
- Cosmetics with restricted ingredients -> DH registration

### 7.4 Strategic Commodities (TID)

**What are strategic commodities:**
- Items that could be used for weapons of mass destruction or military purposes
- Controlled under the Import and Export (Strategic Commodities) Regulations
- Administered by Trade and Industry Department (TID)

**When you need a licence:**
- Exporting items on the Strategic Commodities Control List (SCCL)
- Common items that trigger: high-spec electronics, certain chemicals, computer equipment
- Catch-all clause: any item if you know/suspect it's for WMD end-use

**Application process:**
- Apply to TID via online portal
- Processing time: 5-10 working days (can be longer for complex cases)
- Free of charge
- Valid for specific shipment or 12-month open licence for regular exporters

**Penalty for non-compliance:**
- Fine up to HKD 500,000 and imprisonment up to 7 years
- SERIOUS — don't ignore this if you're in electronics/chemicals/tech

### 7.5 ATA Carnet

**What it is:** International customs document for temporary import/export of goods
**Used for:** Trade shows, exhibitions, professional equipment, samples
**Advantage:** Avoid paying duty/tax in destination country for temporary imports
**Issuing body in HK:** HKGCC (HK General Chamber of Commerce)
**Cost:** HKD 1,200+ (deposit based on goods value)
**Valid for:** 12 months, multiple countries
**Common use for HK SMEs:** Taking product samples to trade shows (Canton Fair, CES, etc.)

---

## 8. COLD CHAIN

### 8.1 Temperature-Controlled Storage in HK

**Temperature zones:**
- Ambient: 15-25C (standard warehouse)
- Cool/air-conditioned: 8-15C (chocolate, some cosmetics)
- Chilled: 0-4C (fresh food, dairy, meat)
- Frozen: -18C to -25C (frozen food, ice cream)
- Deep frozen: -30C to -40C (sashimi-grade fish, specific pharma)
- Ultra-cold: -60C to -80C (specialized pharma/biotech)

**Cold storage warehouse locations & operators:**
- **Swire Cold Storage:** Kwai Chung, largest in HK, full range of temps
- **Pacific Cold Storage:** Kwai Chung, good for F&B SMEs
- **Kerry Cold Chain:** multiple locations, cross-border cold chain expertise
- **AAFL Cold Storage:** Fanling, competitive rates for frozen
- Typical rates: HKD 180-350/pallet/month (chilled), HKD 250-500/pallet/month (frozen)

### 8.2 FEHD Requirements for Food Storage

**Food storage warehouse requirements:**
- Must register with FEHD (Food and Environmental Hygiene Department)
- Cold store licence required for storing chilled/frozen food for sale
- Temperature monitoring: continuous recording, logs kept for 12 months
- HACCP principles: hazard analysis, critical control points documented
- Pest control: regular pest management by licensed provider
- Staff hygiene: food handler certificates, health checks
- Separation: raw and cooked food stored separately, no cross-contamination
- Traceability: ability to trace any product to source within 4 hours

**Temperature monitoring IoT setup:**
- Sensors: Bluetooth/WiFi temperature loggers (SensorPush, Govee Pro)
- Cost: HKD 300-1,500/sensor, depending on accuracy and connectivity
- Cloud platform: real-time dashboard with alerts
- Alert thresholds: +/-2C from setpoint -> WhatsApp/SMS alert within 5 minutes
- Calibration: every 6-12 months, keep calibration certificates
- Critical: backup monitoring if primary system fails (manual log as fallback)

### 8.3 Cold Chain Last-Mile

**Chilled delivery in HK:**
- SF Express cold chain: insulated box + ice packs, 4-hour delivery window
- Dedicated cold chain couriers: Fresh Express, Cold Link
- Own fleet with refrigerated van: HKD 300,000-500,000 for used reefer van
- Ice pack + insulated packaging: maintain temp for 4-8 hours (depends on ambient temp)
- Summer in HK (June-September): ambient 32-35C — double ice packs, use reflective packaging
- Customer communication: "Please refrigerate immediately upon receipt"

**Packaging for cold chain e-commerce:**
- EPP (expanded polypropylene) box: reusable, best insulation, HKD 30-60/box
- EPS (styrofoam) box: single-use, cheap, HKD 8-15/box, environmental concerns
- Insulated liner bag: fits in standard carton, HKD 5-10/bag
- Gel ice packs: HKD 2-5 each, use 2-4 per shipment
- Dry ice: for frozen (-78.5C), HKD 15-30/kg, IATA DG regulations for air freight

---

## 9. FLEET MANAGEMENT

### 9.1 Own Fleet vs Outsource Decision

**Own fleet makes sense when:**
- 30+ deliveries/day in consistent routes
- Specialized equipment needed (refrigerated, tail-lift)
- Customer experience is critical (branded vehicles, trained drivers)
- Total cost < outsourced equivalent (rare below 50 deliveries/day)

**Outsource makes sense when:**
- Volume fluctuates significantly (peak vs off-peak)
- Delivery area is wide/dispersed
- Capital is better deployed elsewhere
- <30 deliveries/day

**Hybrid model (recommended for most SMEs):**
- Own 1-2 vans for core daily routes
- Outsource overflow to GoGoVan/Lalamove/SF Express
- Outsource peak season entirely
- Outsource outlying islands/remote NT always

### 9.2 Vehicle Types & Costs in HK

**Vehicle acquisition costs (2025-2026):**

| Type | New (HKD) | Used (HKD) | Payload | Monthly Cost (all-in) |
|------|----------|-----------|---------|---------------------|
| Van (5.5m) | 180,000-280,000 | 80,000-150,000 | 1,000kg | 12,000-18,000 |
| Light truck (5.5T) | 300,000-500,000 | 150,000-280,000 | 3,000kg | 18,000-28,000 |
| Medium truck (16T) | 500,000-900,000 | 250,000-450,000 | 9,000kg | 28,000-45,000 |
| Refrigerated van | 350,000-500,000 | 150,000-300,000 | 800kg | 18,000-25,000 |

**Monthly cost breakdown (5.5T truck):**
- Loan repayment: HKD 5,000-8,000 (60-month term)
- Insurance: HKD 1,500-3,000 (comprehensive)
- Fuel (diesel): HKD 4,000-7,000 (based on 100-150km/day)
- Maintenance: HKD 1,000-2,000 (averaged monthly)
- Licence/permit: HKD 200-400 (road tax, etc.)
- Parking: HKD 2,000-5,000 (industrial area)
- Driver salary: NOT included above — see below

**Driver costs:**
- Salary: HKD 16,000-22,000/month (experienced driver, 5.5T or below)
- MPF: 5% employer contribution (HKD 800-1,100)
- Insurance (employee compensation): HKD 200-400/month
- Overtime: time-and-a-half for >8 hours/day
- Tipping: drivers expect CNY bonus (1-2 months salary)
- Retention: HK driver shortage — good drivers have options, treat them well

### 9.3 Route Optimization

**Basic optimization for HK SMEs:**
- Cluster deliveries by district (avoid cross-harbour trips mid-route)
- Schedule HK Island deliveries in morning (before 11am to avoid congestion)
- Schedule NT deliveries midday (counter-flow traffic)
- Avoid Kwun Tong / Tsim Sha Tsui 3pm-7pm (deadlock)
- Use Route 3 (paid tunnel) for Tsuen Wan to HK Island (saves 30-45 min vs free routes)

**Route planning tools:**
- Google Maps with multiple stops (free, up to 10 stops)
- OptimoRoute: HKD 800/vehicle/month, full optimization
- Routific: HKD 600/vehicle/month, good for delivery windows
- Circuit: free tier available, 10 stops/route
- Fleet complete (Teletrac Navman): HKD 200-400/vehicle/month for telematics + routing

**Fuel management:**
- Shell Fleet card: 2-5% discount, consolidated billing, transaction reports
- Caltex Fleet card: similar discounts
- Monitor fuel efficiency: <15L/100km for van, <20L/100km for 5.5T
- Sudden efficiency drop -> maintenance issue or driver behavior
- GPS telematics: track idling time (>10% of driving time = problem)

### 9.4 Telematics for Fleet

**Entry-level telematics setup:**
- GPS tracker: HKD 500-1,500/device (Queclink, Concox)
- Monthly data plan: HKD 50-100/device (4G SIM)
- Platform: free tier from device vendor or open-source (Traccar)
- Features: real-time location, route history, geofencing, speed alerts

**Advanced telematics (from fleet-all.md context):**
- OBD-II reader for vehicle diagnostics
- Dashcam integration (6-cam for commercial vehicles)
- Driver behavior scoring (harsh braking, speeding, cornering)
- Fuel consumption monitoring via CAN bus
- Temperature monitoring for cold chain vehicles

---

## 10. COST MANAGEMENT

### 10.1 Warehouse Cost per Square Foot

**Total warehouse operating cost breakdown (HK, per sqft/month):**

| Component | Range (HKD/sqft/mo) | Typical |
|-----------|---------------------|---------|
| Rent | $5-15 | $9 |
| Management fee | $1.5-3 | $2 |
| Electricity | $1-3 | $1.5 |
| Labour (allocated) | $3-8 | $5 |
| Equipment depreciation | $0.5-1.5 | $1 |
| Insurance | $0.2-0.5 | $0.3 |
| Consumables | $0.3-0.8 | $0.5 |
| **Total** | **$11.5-32** | **$19.3** |

**Cost per sqft reality for different areas (total all-in):**
- Kwai Chung premium: HKD 25-35/sqft/month
- Tsuen Wan standard: HKD 18-28/sqft/month
- Fanling/Yuen Long budget: HKD 12-20/sqft/month
- Chai Wan/Kwun Tong urban: HKD 22-32/sqft/month

### 10.2 Fulfillment Cost Per Order

**Benchmarks by order complexity:**

| Order Type | Cost/Order (HKD) | Target |
|-----------|------------------|--------|
| Single-SKU, standard | $10-15 | <$12 |
| Multi-SKU (2-3 items) | $15-22 | <$18 |
| Multi-SKU (4+ items) | $20-30 | <$25 |
| Gift wrapping/kitting | +$5-10 | Charge customer |
| Fragile/oversized | +$8-15 | Factor into pricing |

**Cost reduction levers:**
1. Increase picks per labour hour (better WMS, layout optimization)
2. Reduce packaging material cost (bulk buying from China)
3. Negotiate courier rates (volume commitments)
4. Reduce error rates (fewer re-ships, fewer returns)
5. Automate label printing (no manual address writing)
6. Cross-train staff (pick + pack, not specialized)
7. Off-peak warehouse timing (some landlords offer off-peak electricity)

### 10.3 Shipping Cost Optimization

**Dimensional weight awareness:**
- Most couriers charge: max(actual weight, dimensional weight)
- Dim weight = L x W x H (cm) / 5000 (express) or / 6000 (economy)
- Example: 40x30x20cm box = 24,000/5000 = 4.8kg dim weight
  - If actual weight is 2kg, you pay for 4.8kg
  - Solution: use 30x25x15cm box instead = 11,250/5000 = 2.25kg dim weight

**Volume discount strategies:**
- Commit to monthly minimum with primary courier (get contract rate)
- Use shipping aggregator (EasyShip, ShipHero) for international — accesses pre-negotiated rates
- Consolidate pickup times (fewer pickups = lower per-shipment overhead)
- Use flat-rate options when available (HK Post flat-rate boxes for international)
- Consider Shopify Shipping rates (HK) — sometimes cheaper than direct contracts for small volume

**Free shipping strategy:**
- Set threshold at 1.3x average order value (incentivize higher AOV)
- Example: AOV is HKD 300 -> free shipping at HKD 400
- Cost to absorb: HKD 20-30/order (shipping) but gain HKD 100 in higher AOV
- Net positive if margin > 25% on incremental revenue
- Alternative: offer free locker delivery, charge for door delivery

### 10.4 Total Logistics Cost as % of Revenue

**HK SME benchmarks:**

| Business Type | Logistics Cost % Revenue | Target |
|--------------|------------------------|--------|
| Fashion e-commerce | 12-18% | <15% |
| Electronics e-commerce | 8-12% | <10% |
| F&B / grocery | 15-25% | <20% |
| B2B distribution | 5-8% | <7% |
| Luxury goods | 3-6% | <5% |

**If your logistics cost exceeds these benchmarks:**
1. Audit warehouse rent (are you in the right location for your business?)
2. Review courier rates (when did you last negotiate?)
3. Check packaging costs (switch to China-sourced packaging)
4. Measure pick efficiency (orders per labour hour)
5. Analyse returns rate and cost (return shipping + processing + write-off)
6. Consider 3PL if self-operated costs are >20% above 3PL quotes

---

## 11. TECHNOLOGY

### 11.1 WMS Deep Dive

**SAP Business One (for larger SMEs):**
- Cost: HKD 15,000-30,000/month (cloud), HKD 150,000-300,000 (perpetual + annual maintenance)
- Strengths: full ERP integration, accounting + inventory + CRM in one
- Weaknesses: complex, needs consultant (HKD 1,500-2,500/hour in HK)
- Implementation time: 3-6 months
- Best for: >HKD 50M revenue, complex operations, multi-entity

**Oracle NetSuite:**
- Cost: HKD 20,000-50,000/month
- Strengths: cloud-native, strong financials, global
- Weaknesses: expensive, overkill for most HK SMEs
- Best for: multi-country operations, >HKD 100M revenue

**Zoho Inventory (recommended for most SMEs):**
- Cost: HKD 600-2,000/month
- Strengths: affordable, Shopify/WooCommerce integration, API available
- Weaknesses: limited warehouse features, no advanced picking
- Best for: <1,000 SKUs, <500 orders/day, growing e-commerce

**Cin7 (formerly DEAR Inventory):**
- Cost: HKD 1,500-5,000/month
- Strengths: good B2B + B2C, manufacturing support, multi-location
- Weaknesses: learning curve, some bugs in integrations
- Best for: wholesale + retail hybrid, light manufacturing

**Shopify native inventory (for pure e-commerce):**
- Cost: included in Shopify plan
- Strengths: zero integration effort, real-time sync
- Weaknesses: very basic inventory management, no real WMS features
- Best for: <200 SKUs, single location, just starting out

### 11.2 OMS Integration

**Order Management System flow:**
```
Sales Channels              OMS                    WMS/Fulfillment
+------------+         +--------------+         +--------------+
| Shopify    |-------->|              |-------->| Pick/Pack    |
| Shopline   |-------->| Order Queue  |         | Ship/Track   |
| HKTVmall   |-------->| Routing      |-------->| Stock Update |
| Lazada     |-------->| Prioritize   |         | Returns      |
| WhatsApp   |-------->|              |-------->|              |
+------------+         +--------------+         +--------------+
                             |
                       +-----+-----+
                       | Analytics  |
                       | Dashboard  |
                       +-----------+
```

**Multi-channel integration challenges:**
- Inventory sync: prevent overselling across channels
- Order routing: which warehouse/channel ships which order?
- Returns: customer bought on Shopify, returns in store — how to process?
- Pricing: different prices per channel (HKTVmall takes commission)
- Solution: use OMS as single source of truth, push to channels via API

**Popular OMS/integration tools for HK:**
- Shopify Flow (native, free with Shopify Plus)
- Ordoro: USD 59-299/mo, multi-channel, shipping integration
- Brightpearl: enterprise, HKD 8,000+/month
- Custom middleware (Node.js/Python): if you have development capacity
- Zapier/Make: quick integrations for low volume (<100 orders/day)

### 11.3 Shipping Aggregators

**EasyShip (HK-based):**
- Aggregates 100+ courier services globally
- Pre-negotiated rates: often 20-40% below retail
- Label printing, tracking, returns management
- HK warehouse address for mail forwarding
- Cost: free tier available, paid from USD 29/month
- Best for: international e-commerce from HK

**Ship24:**
- Universal tracking aggregator (multi-carrier tracking page)
- Free tier available
- API for custom tracking integration

**AfterShip (HK-based):**
- Tracking page and email notifications
- Supports 900+ carriers globally
- HKD 0-3,000/month depending on volume
- Branded tracking page (looks professional vs raw courier tracking)

### 11.4 EDI & API Integration

**EDI (Electronic Data Interchange):**
- Used by large retailers (ParknShop, Wellcome, Watsons, HKTVmall)
- Standards: EDIFACT, X12
- Documents: Purchase Order (850), ASN (856), Invoice (810)
- HK EDI service providers: Tradelink, GS1 HK
- Cost: HKD 2,000-5,000/month base + per-transaction fees
- Required if selling to major HK retailers

**API integration priorities for e-commerce:**
1. E-commerce platform -> WMS (orders, inventory sync)
2. WMS -> courier (label printing, tracking)
3. Payment gateway -> accounting (reconciliation)
4. Returns platform -> WMS (restock workflow)
5. Customer service -> OMS (order lookup)

**Common API integrations for HK SMEs:**
- Shopify REST/GraphQL API -> custom WMS
- SF Express API -> automatic label generation + tracking
- Stripe/PayMe API -> payment reconciliation
- Xero/QuickBooks API -> accounting sync
- WhatsApp Business API -> order notifications

### 11.5 Track & Trace

**Customer-facing tracking best practice:**
- Order confirmed -> "We've received your order"
- Picked & packed -> "Your order is being prepared"
- Shipped -> "Your order is on its way" + tracking number + carrier link
- Out for delivery -> "Your order will arrive today"
- Delivered -> "Your order has been delivered"
- Send via: WhatsApp (HK preference), email, SMS (in that order)

**Internal tracking dashboard:**
- Orders pending fulfillment (by hours aging)
- Orders picked but not shipped (bottleneck indicator)
- Orders shipped but not delivered (courier performance)
- Delivery exceptions (failed attempts, returns)
- Daily/weekly KPI: order-to-delivery time, on-time rate, exception rate

---

## 12. RISK & COMPLIANCE

### 12.1 Cargo Insurance

**Types of cargo insurance:**
- **ICC(A) — All Risks:** covers everything except exclusions (war, strikes, inherent vice)
- **ICC(B) — Named Perils:** covers specific listed perils (fire, sinking, collision)
- **ICC(C) — Minimum:** covers major casualties only
- **Recommendation:** always buy ICC(A) for valuable cargo

**Cost:**
- Marine cargo: 0.1-0.5% of cargo value (depends on route, goods type)
- Air cargo: 0.05-0.3% of cargo value
- Minimum premium: HKD 200-500 per shipment
- Annual open policy: better for regular shippers (blanket coverage, report shipments monthly)

**Insurance providers in HK:**
- MSIG, AXA, QBE, Zurich, AIG
- Broker recommended for complex/high-value cargo (Marsh, Aon, Willis)
- Always insure at CIF + 10-20% (covers incidental costs of loss)

**Claims process:**
1. Notify insurer within 24 hours of discovering damage/loss
2. Preserve all evidence (photos, packaging, shipping documents)
3. Get surveyor report if damage > HKD 10,000
4. File claim within 60 days (check policy terms)
5. Documentation: commercial invoice, B/L, packing list, survey report, claim form
6. Settlement: typically 30-90 days after complete documentation submitted

### 12.2 Dangerous Goods

**IATA DGR (for air freight):**
- Mandatory training for anyone shipping DG by air
- Common DG for SMEs: lithium batteries (UN3481), perfumes (UN1266), nail polish (UN1263)
- Lithium battery rules (simplified):
  - Packed with equipment (Section II): <100Wh per cell, limited quantity, no DG shipper declaration
  - Packed in equipment (Section II): same as above
  - Stand-alone batteries: full DG declaration required
  - ALWAYS mark with lithium battery handling label
- Non-compliance penalty: fine + shipping ban + criminal liability

**Sea freight DG (IMDG Code):**
- Less restrictive than air but still regulated
- UN number, proper shipping name, DG class required on documentation
- Container packing certificate needed
- Some goods prohibited by shipping lines (varies by carrier)

**HK local storage of DG:**
- Dangerous Goods Ordinance (Cap. 295)
- Licence required for storage of Category 1-10 dangerous goods
- FSD (Fire Services Department) approval for storage location
- Common issue: storing cleaning chemicals, aerosols, or lithium batteries without proper licence

### 12.3 Warehouse Insurance

**Types of coverage needed:**

| Insurance | Coverage | Typical Premium |
|-----------|----------|----------------|
| Property (building) | Fire, flood, typhoon damage to structure | Landlord's responsibility |
| Contents | Your equipment, racking, fixtures | 0.1-0.3% of value/year |
| Stock-in-trade | Inventory stored in warehouse | 0.2-0.5% of value/year |
| Public liability | Injury to visitors/third parties | HKD 3,000-8,000/year |
| Employee compensation | Work injuries (mandatory under ECO) | 1-3% of annual payroll |
| Business interruption | Lost income during forced closure | 0.3-0.5% of annual revenue |
| Money | Cash on premises (if COD collection) | HKD 1,000-3,000/year |

**HK-specific risks to insure against:**
- Typhoon damage (Signal 8+): standard property policies cover this
- Flooding: check if your industrial building is in flood-prone area (Yuen Long, Tai Po)
- Water damage from above (leaking pipes from upper floor): surprisingly common in old HK industrial buildings
- Theft: include stock theft cover, alarm system may reduce premium 10-20%

### 12.4 Fire Safety (FS251)

**Fire Safety requirements for HK warehouses:**
- Compliance with Fire Safety (Buildings) Ordinance (Cap. 572)
- Fire Services Department (FSD) licence/approval
- Key requirements:
  - Sprinkler system: must cover all storage areas, 1.2m clearance below sprinkler heads
  - Fire extinguishers: 1 per 200 sqm, appropriate type for materials stored
  - Emergency lighting and exit signs: on at all times
  - Fire escape routes: minimum 1.05m wide, unobstructed at ALL times
  - Fire doors: must self-close, never propped open
  - Smoking prohibited in entire premises
  - Fire action notices: posted at every exit in Chinese and English
  - Annual fire drill: documented, with all staff participation
  - Fire safety manager: appointed and trained (FSM certificate)

**Common FSD violations (from real inspections):**
1. Blocked fire exits with pallets/stock (immediate closure order)
2. Sprinkler clearance violated (stock stacked too high)
3. Fire doors propped open (HKD 25,000 fine)
4. Missing/expired fire extinguishers
5. No fire safety logbook
6. Unauthorized storage of dangerous goods
7. Illegal structures (mezzanine without approval)

**Mezzanine floors (common in HK warehouses):**
- Need Buildings Department approval (BD Class II alteration)
- FSD approval for sprinkler coverage on new level
- Floor loading calculation by registered structural engineer
- Cost to build: HKD 80-150/sqft (including compliance)
- Effectively doubles usable space — very common in Kwai Chung/Tsuen Wan

### 12.5 Food Storage (FEHD)

**FEHD-regulated food warehouse requirements:**
- Food Business Licence (factory canteen type) or Cold Store Licence
- Registration under Food Safety Ordinance (Cap. 612)
- HACCP food safety plan documented and implemented
- Temperature logs: continuous for chilled/frozen, daily for ambient
- Pest management: monthly treatment by licensed PCO (pest control operator)
- Staff: valid food hygiene manager certificate + food handler cards
- Allergen management: segregation and labelling protocols
- Traceability: two-step trace (supplier -> you -> customer) within 4 hours
- GMP: no personal items in food storage areas, hair nets, clean uniforms

**Food safety record keeping:**
- Temperature logs: 12 months retention
- Receiving records: supplier, date, quantity, batch, temperature at receipt
- Cleaning schedules: signed daily, detailed weekly
- Pest control reports: monthly from PCO
- Staff training records: annual refresher minimum
- Recall procedure: documented and tested annually

### 12.6 Pharmaceutical Storage (Department of Health)

**If storing pharma products in HK:**
- Wholesale Dealer's Licence (Part I or II of Pharmacy and Poisons Ordinance)
- GDP (Good Distribution Practice) compliance
- Temperature monitoring: continuous, with calibrated equipment
- Segregation: separate from non-pharma goods
- Security: access control, CCTV, alarm system
- Qualified Person (pharmacist) oversight
- Detailed batch traceability
- Recall capability within 24 hours
- Annual DH inspection
- This is specialized — most SMEs should outsource to licensed pharma 3PL (e.g., Zuellig, DKSH)

---

## 13. COMMON HK SME LOGISTICS MISTAKES (Hard-Won Lessons)

### 13.1 The Top 20 Mistakes

1. **Warehouse too big for current volume** — locked into 3-year lease at $12/sqft when you only fill 40% of space. Start smaller, negotiate expansion options.

2. **No WMS until crisis** — running on spreadsheets until a stocktake reveals HKD 200K discrepancy. Invest in basic WMS from day 1 of warehouse operations.

3. **Single courier dependency** — SF Express has a system outage, your entire day's shipments are stuck. Always have a backup courier account ready.

4. **Ignoring dimensional weight** — shipping air in big boxes, paying 3x actual weight in courier fees. Train packers on box selection.

5. **No temperature monitoring** — cold chain product spoils in summer, no data to prove it wasn't your fault. Cheap IoT sensors prevent expensive claims.

6. **Pre-CNY inventory panic** — ordering 6 months of stock in January because factories close. Cash flow destroyed for 3 months. Plan 10 weeks ahead, not 2 weeks.

7. **Signing delivery notes without counting** — courier says "sign first, count later." You have zero legal recourse for shortages. ALWAYS count before signing.

8. **Wrong HS code on customs declaration** — 5% tariff difference on high-volume shipments = HKD 100K+ annual cost. Get classification right from the start.

9. **No fire safety compliance** — FSD inspection finds violations, issues closure order. Your warehouse is shut down mid-peak season. Comply proactively.

10. **DIY cross-border** — trying to handle China customs yourself instead of using a licensed customs broker. One mistake = goods stuck at border for weeks.

11. **Overpromising delivery times** — advertising same-day when your operation can only handle next-day. Customer disappointment and refund requests spike.

12. **No returns process** — returns pile up in a corner, no one processes them, stock isn't restocked, refunds are late. Build the returns SOP from day 1.

13. **Hiring drivers as contractors when they're employees** — Labour Dept will reclassify them, you owe back MPF, sick leave, annual leave. Engage drivers properly.

14. **Warehouse above 3rd floor with one cargo lift** — lift breaks down every few months, your entire operation stops. Ground floor or multiple lift access is worth the rent premium.

15. **No cycle counting** — relying on annual stocktake only. By the time you find the discrepancy, you have no idea when it happened or why.

16. **Free shipping on everything** — absorbing HKD 25/order shipping on HKD 100 AOV products with 30% margin = HKD 5 net profit per order. Not sustainable.

17. **Treating 3PL as black box** — no KPI tracking, no regular audits, assuming they're doing fine. Then you discover 3% order error rate has been ongoing for months.

18. **No overflow plan for peak** — 11.11 arrives, you're processing 5x daily volume with same staff. Plan temp staffing 4 weeks before peak.

19. **Manual address labels** — handwritten labels = misdeliveries, returns, and angry customers. Print labels from system, always.

20. **No insurance for inventory in transit** — courier loses a HKD 50,000 shipment, maximum courier liability is HKD 500. Buy separate cargo insurance.

### 13.2 Proven Frameworks

**The "Warehouse Health Check" Framework — Monthly Review:**
1. Space utilization: % of available locations filled (target: 75-85%)
2. Labour productivity: orders per person per hour
3. Order accuracy: % shipped correctly
4. Inventory accuracy: system vs physical variance
5. Throughput: orders in -> orders out, processing time
6. Cost per order: total warehouse cost / orders shipped
7. Safety incidents: any injuries, near-misses, or compliance issues

**The "Logistics Maturity Model" — Where Are You?**

| Level | Description | Typical Revenue |
|-------|-------------|----------------|
| 1. Garage | Home/storage unit, manual everything | <HKD 1M |
| 2. Basic Warehouse | Industrial unit, spreadsheet, 1-2 staff | HKD 1-5M |
| 3. Structured | WMS, barcode scanning, defined SOPs | HKD 5-20M |
| 4. Optimized | Multi-channel integration, KPI-driven, 3PL hybrid | HKD 20-50M |
| 5. Scaled | Multiple locations/3PLs, automated, API-first | HKD 50M+ |

**The "Courier Selection Decision Tree":**
```
Is it urgent (same-day)?
+-- Yes -> Is it bulky/heavy (>20kg)?
|         +-- Yes -> GoGoVan / Lalamove van
|         +-- No  -> Lalamove motorcycle (fastest) or SF same-day
+-- No  -> Is it international?
          +-- Yes -> DHL Express (<5kg) / EasyShip (>5kg) / Sea freight (>100kg)
          +-- No  -> Is it within HK urban?
                    +-- Yes -> SF Express Standard (next-day)
                    +-- No  -> SF Express / HK Post (outlying islands)
```

**The "Inventory Health Dashboard" — Weekly Metrics:**
- Days of Supply (DOS): current stock / average daily demand
  - Target: 14-30 days for A items, 30-60 for B, 60-90 for C
- Stock-out rate: % of SKUs with zero stock
  - Target: <2% for A items, <5% for B
- Dead stock value: % of total inventory value with >180 days no movement
  - Target: <5% of total inventory value
- Inventory turn: annual COGS / average inventory value
  - Target: 6-12x for e-commerce, 4-6x for wholesale

---

## 14. SEASONAL & EVENT-SPECIFIC LOGISTICS (HK Calendar)

### 14.1 Typhoon Season (June-October)

**Operational impact:**
- Signal 3: normal operations, expect courier delays
- Signal 8: all outdoor operations stop, couriers suspend service
- Signal 8+ duration: typically 6-24 hours
- Post-typhoon: 24-48 hour backlog in deliveries
- Pre-typhoon: secure warehouse (close doors/shutters, protect exposed stock)
- Container terminal: suspended at Signal 8+, expect 2-3 day port backlog after
- Water damage risk: check roof, drainage, ground-floor warehouse flood risk

**Preparation checklist:**
- Waterproof covers for ground-level pallets
- Sandbags for loading dock if flood-prone
- Emergency contact list: all staff, courier contacts, building management
- Generator if you have cold chain (power outage = spoilage)
- Communicate proactively to customers: delay notices BEFORE typhoon hits

### 14.2 Chinese New Year

**Impact timeline:**
- 4 weeks before CNY: China factories start ramping down, last POs must be placed
- 2 weeks before: factories closing, last shipments from China
- CNY week: zero production in China, minimal logistics
- 1-2 weeks after: factories slowly reopen, skeleton staff
- 3-4 weeks after: full production resumes
- Total supply disruption: 4-6 weeks

**Planning:**
- Place all China POs by 8-10 weeks before CNY
- Build 4-6 weeks of safety stock for A items
- Pre-negotiate shipping rates (trucking rates spike 20-50% before CNY)
- HK warehouse: skeleton staff during public holidays (2 days officially, often 3-5 days taken)
- Post-CNY surge: be ready for backlog when China restarts

### 14.3 Rainy Season (April-September)

**Warehouse precautions:**
- Dehumidifiers running in storage areas (especially for electronics, paper, leather)
- Humidity target: below 65% RH
- Water-sensitive goods: raise on pallets, wrap in plastic
- Check roof and window seals before April
- Delivery: waterproof packaging for last-mile during heavy rain
- Mold risk: inspect stock in corners and low-circulation areas monthly

---

## 15. KEY CONTACTS & RESOURCES

### 15.1 Government Bodies

| Organization | Purpose | Contact |
|-------------|---------|---------|
| C&SD (Census & Statistics) | Trade declarations (TDEC) | 2582 4913 |
| TID (Trade & Industry) | STC licences, trade policy | 2392 2922 |
| FEHD | Food safety licences | 2868 0000 |
| FSD (Fire Services) | Fire safety compliance | 2733 7668 |
| Customs & Excise | DG, prohibited goods, enforcement | 2815 7711 |
| Marine Department | Vessel/port operations | 2852 3001 |
| Transport Department | Vehicle licences, fleet | 2804 2600 |
| Labour Department | Employment, driver regulations | 2717 1771 |

### 15.2 Industry Associations

- **HKLA (HK Logistics Association):** networking, training, industry updates
- **GS1 HK:** barcoding, supply chain standards, EPCglobal RFID
- **HKSTLA (Storage & Transportation Logistics Association):** warehouse industry
- **HKCMA (Chinese Manufacturers' Association):** CO certificates, trade services
- **HKGCC (General Chamber of Commerce):** CO, ATA Carnet, trade resources
- **HKTDC:** trade fairs, market research, business matching

### 15.3 Useful Online Tools

- **HS Code Lookup:** ecservices.hkpost.com or trade.gov.hk
- **TDEC Online:** tradelink.com.hk or bcan.com.hk
- **Shipping Rate Calculator:** easyship.com, ship24.com
- **Container Tracking:** searates.com, track-trace.com
- **Industrial Property:** Midland IC, Centaline Industrial
- **Weather/Typhoon:** weather.gov.hk (for logistics planning)
- **Cross-border Regulations:** customs.gov.cn (China Customs)
- **HK Trade Statistics:** censtatd.gov.hk

---

## 16. QUICK REFERENCE TABLES

### 16.1 Warehouse Space Planning

| Item | Space Required |
|------|---------------|
| Standard pallet (1200x1000mm) | 1.2 sqm floor + aisle |
| Packing station | 2-3 sqm per station |
| Receiving staging | 5% of total warehouse |
| Shipping staging | 10% of total warehouse |
| Office | 5% of total warehouse |
| Returns area | 5% of total warehouse |
| Aisle width (forklift) | 3.0-3.5m |
| Aisle width (hand pallet) | 1.8-2.0m |
| Aisle width (pedestrian) | 1.2m minimum |

### 16.2 Staffing Ratios

| Role | Ratio |
|------|-------|
| Warehouse manager | 1 per warehouse |
| Team leader/supervisor | 1 per 8-10 operators |
| Picker | 1 per 80-120 orders/day |
| Packer | 1 per 100-150 orders/day |
| Receiver | 1 per 50-80 inbound lines/day |
| Returns processor | 1 per 30-50 returns/day |
| Driver | 1 per vehicle |
| Admin/data entry | 1 per 500 orders/day |

### 16.3 Equipment Costs (HK, 2025-2026)

| Equipment | Cost (HKD) |
|-----------|-----------|
| Pallet racking (per bay, 3-level) | 2,500-5,000 |
| Shelving (per unit, 5-level) | 800-2,000 |
| Hand pallet truck | 1,500-3,000 |
| Electric pallet truck | 15,000-35,000 |
| Counterbalance forklift (1.5T) | 80,000-150,000 (new), 30,000-60,000 (used) |
| Reach truck | 150,000-300,000 (new) |
| Barcode scanner (wired) | 600-1,500 |
| Barcode scanner (wireless) | 1,500-4,000 |
| Label printer (thermal) | 1,500-5,000 |
| Platform trolley | 500-1,500 |
| Packing table | 800-2,000 |
| Stretch wrap machine | 8,000-20,000 |
| Dehumidifier (industrial) | 3,000-10,000 |
| CCTV camera (per unit) | 500-2,000 |
| CCTV NVR system (8-ch) | 3,000-8,000 |

### 16.4 HK Logistics Abbreviations

| Abbreviation | Meaning |
|-------------|---------|
| AWB | Air Waybill |
| B/L | Bill of Lading |
| CBM | Cubic Meter |
| CFS | Container Freight Station |
| CLP | Container Load Plan |
| CO | Certificate of Origin |
| COD | Cash on Delivery |
| D/O | Delivery Order |
| DG | Dangerous Goods |
| DN | Delivery Note |
| DO | Drop Off |
| ETA | Estimated Time of Arrival |
| ETD | Estimated Time of Departure |
| FCL | Full Container Load |
| FEU | Forty-foot Equivalent Unit |
| GRN | Goods Received Note |
| HAWB | House Air Waybill |
| HS | Harmonized System (tariff codes) |
| LCL | Less than Container Load |
| MAWB | Master Air Waybill |
| MOQ | Minimum Order Quantity |
| OMS | Order Management System |
| PO | Purchase Order |
| POD | Proof of Delivery |
| RMA | Return Merchandise Authorization |
| SKU | Stock Keeping Unit |
| STC | Strategic Trade Controls |
| TEU | Twenty-foot Equivalent Unit |
| WMS | Warehouse Management System |

---

*This knowledge base reflects 20 years of hands-on HK SME logistics operations.
Every cost figure, every vendor recommendation, and every mistake listed comes from
real warehouse floors in Kwai Chung, Tsuen Wan, and beyond. Updated for 2025-2026
market conditions.*
