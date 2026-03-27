---
name: Top 10 University PhD-Level Automotive & Vehicle Telematics Knowledge
description: Top 10 uni PhD — CAN bus, OBD-II, J1939, telematics, UBI insurance, ADAS, V2X, fleet tracking, driver behavior, vehicle diagnostics, edge computing
type: feedback
---

# Top 10 University PhD-Level Automotive & Vehicle Telematics Knowledge Base

**Curriculum internalized from:** MIT, Stanford, University of Michigan, TU Munich, RWTH Aachen, KTH Royal Institute, University of Toronto, Clemson University (CU-ICAR), ETH Zurich, Cranfield University

---

## 1. CAN Bus Protocol — Controller Area Network

### 1.1 History & Standards
- Developed by Robert Bosch GmbH (1986), standardized as ISO 11898
- ISO 11898-1: Data link layer and physical signaling
- ISO 11898-2: High-speed CAN (up to 1 Mbit/s), dominant physical layer
- ISO 11898-3: Low-speed fault-tolerant CAN (up to 125 kbit/s)
- ISO 11898-5: High-speed CAN with low-power mode
- ISO 11898-6: High-speed CAN with selective wake-up

### 1.2 CAN 2.0A Standard Frame Format (11-bit ID)

```
┌───┬──────────────┬───┬───┬────┬──────────────────┬──────────┬───┬───┬────────┬───┐
│SOF│ Arbitration  │RTR│IDE│ r0 │       DLC        │   Data   │  CRC   │ACK│  EOF  │IFS│
│ 1 │   ID (11)    │ 1 │ 1 │ 1  │      (4)         │ (0-64)   │ (15+1) │1+1│  (7)  │(3)│
└───┴──────────────┴───┴───┴────┴──────────────────┴──────────┴────────┴───┴───────┴───┘
```

- **SOF** (Start of Frame): 1 dominant bit (logical 0), synchronizes all nodes
- **Arbitration Field**: 11-bit identifier (CAN 2.0A) — lower ID = higher priority
- **RTR** (Remote Transmission Request): dominant (0) = data frame, recessive (1) = remote frame
- **IDE** (Identifier Extension): dominant (0) = standard frame, recessive (1) = extended frame
- **r0**: Reserved bit, must be dominant
- **DLC** (Data Length Code): 4 bits, values 0-8 (number of data bytes)
- **Data Field**: 0 to 8 bytes (64 bits maximum in CAN 2.0)
- **CRC Field**: 15-bit CRC + 1 delimiter bit (recessive)
- **ACK Field**: 1 ACK slot + 1 ACK delimiter — transmitter sends recessive, receivers drive dominant to acknowledge
- **EOF** (End of Frame): 7 recessive bits
- **IFS** (Intermission Frame Space): 3 recessive bits minimum between frames

### 1.3 CAN 2.0B Extended Frame Format (29-bit ID)

```
┌───┬───────────┬───┬───┬───────────────────┬───┬────┬────┬──────────────────┬──────────┬────────┬───┬───────┬───┐
│SOF│ Base ID   │SRR│IDE│   Extended ID     │RTR│ r1 │ r0 │       DLC        │   Data   │  CRC   │ACK│  EOF  │IFS│
│ 1 │   (11)    │ 1 │ 1 │      (18)         │ 1 │ 1  │ 1  │      (4)         │ (0-64)   │ (15+1) │1+1│  (7)  │(3)│
└───┴───────────┴───┴───┴───────────────────┴───┴────┴────┴──────────────────┴──────────┴────────┴───┴───────┴───┘
```

- **SRR** (Substitute Remote Request): recessive bit in place of RTR in standard frame position
- **Extended ID**: 18 additional bits → total 29-bit identifier (536 million unique IDs)
- Standard frame wins arbitration over extended frame with same base ID (IDE bit: dominant vs recessive)

### 1.4 Bus Arbitration — CSMA/CD+AMP

CAN uses **Carrier Sense Multiple Access with Collision Detection and Arbitration on Message Priority**:

1. Node waits for bus idle (IFS)
2. Begins transmitting SOF + arbitration field
3. Simultaneously monitors bus — compares transmitted bit with bus state
4. If node sends recessive (1) but reads dominant (0): another node with higher priority is transmitting
5. Losing node immediately stops transmitting and becomes a receiver
6. Winner continues uninterrupted — **non-destructive arbitration**
7. Message with lowest numerical ID wins (dominant = 0)

**Priority scheme**: ID 0x000 = highest priority, ID 0x7FF = lowest (11-bit)

### 1.5 Bit Timing & Synchronization

Each bit period is divided into time quanta (Tq):

```
┌────────────┬──────────────┬──────────────┬──────────────┐
│  SYNC_SEG  │  PROP_SEG    │ PHASE_SEG1   │ PHASE_SEG2   │
│   (1 Tq)   │ (1-8 Tq)    │  (1-8 Tq)    │  (1-8 Tq)    │
└────────────┴──────────────┴──────────────┴──────────────┘
                                    ▲
                              Sample Point
```

- **SYNC_SEG**: 1 Tq, edge expected here for synchronization
- **PROP_SEG**: Compensates for physical delay (propagation through bus + transceiver)
- **PHASE_SEG1/2**: Compensate for edge phase errors, adjustable by resynchronization
- **SJW** (Synchronization Jump Width): 1-4 Tq, maximum adjustment per resync
- **Sample Point**: Typically 75-87.5% of bit time (industry standard: 87.5% for 500kbps)

**Baud Rate Calculation:**
```
Baud Rate = f_clock / (BRP × (SYNC + PROP + PS1 + PS2))

Where:
  f_clock = oscillator frequency (e.g., 80 MHz)
  BRP = baud rate prescaler
  Total Tq per bit = SYNC + PROP + PS1 + PS2
```

Common baud rates: 125 kbit/s (body electronics), 250 kbit/s (J1939/diagnostics), 500 kbit/s (powertrain), 1 Mbit/s (high-speed sensors)

### 1.6 Bit Stuffing

After 5 consecutive bits of the same polarity, transmitter inserts one complementary bit:
- Maintains synchronization (edges guarantee resync opportunities)
- Applied from SOF through CRC (not to CRC delimiter, ACK, EOF)
- Receiver removes stuff bits transparently
- Maximum frame length with stuffing: standard data frame with 8 bytes ≈ 130 bits

### 1.7 Error Detection Mechanisms

CAN provides 5 error detection mechanisms:

| Mechanism | Description | Detection Probability |
|-----------|-------------|----------------------|
| CRC Error | 15-bit CRC (polynomial: x^15+x^14+x^10+x^8+x^7+x^4+x^3+1) | Hamming distance 6 for ≤112 bits |
| ACK Error | Transmitter checks ACK slot is dominant | Missing receiver detection |
| Bit Error | Transmitter compares sent vs received (except arbitration) | Immediate bit-level |
| Stuff Error | 6+ consecutive same bits detected | Synchronization loss |
| Form Error | Fixed-form fields (EOF, delimiters) violated | Frame format corruption |

**Residual error probability**: < 4.7 × 10^-11 (message error rate)

### 1.8 Error Confinement — Fault Confinement Entity (FCE)

Each node maintains two counters: TEC (Transmit Error Counter) and REC (Receive Error Counter).

```
                   ┌──────────────────┐
        TEC<128    │   Error Active   │    TEC<128
        REC<128    │  (full bus       │    REC<128
         ┌────────►│   participation) │◄────────┐
         │         └────────┬─────────┘         │
         │                  │ TEC≥128            │
         │                  │ or REC≥128         │
         │                  ▼                    │
         │         ┌──────────────────┐         │
         │         │  Error Passive   │         │
         │         │ (restricted      │         │
         └─────────│  error signaling)│─────────┘
                   └────────┬─────────┘
                            │ TEC≥256
                            ▼
                   ┌──────────────────┐
                   │    Bus Off       │
                   │ (disconnected    │
                   │  from bus)       │
                   └────────┬─────────┘
                            │ 128×11 recessive
                            │ bits detected
                            ▼
                   Recovery → Error Active
```

- **Error Active**: Sends active error flags (6 dominant bits), full participation
- **Error Passive**: Sends passive error flags (6 recessive bits), must wait 8 bits extra after transmission
- **Bus Off**: Node disconnected, requires 128 occurrences of 11 consecutive recessive bits to recover

### 1.9 CAN FD (Flexible Data Rate) — ISO 11898-1:2015

Key differences from Classical CAN:
- **BRS** (Bit Rate Switch): switches to higher data-phase bit rate after arbitration
- **ESI** (Error State Indicator): dominant = error active, recessive = error passive
- **Data field**: up to 64 bytes (DLC encoding: 0-8 linear, then 12/16/20/24/32/48/64)
- **CRC**: 17-bit CRC (≤16 bytes) or 21-bit CRC (>16 bytes) with stuff bit count field
- Arbitration phase: up to 1 Mbit/s (compatible with CAN 2.0)
- Data phase: up to 8 Mbit/s (typically 2 or 5 Mbit/s)

```
CAN FD Frame:
┌───┬─────┬───┬───┬────┬───┬───┬───┬────┬──────┬───────────┬───┬───────┬───┐
│SOF│ ID  │RRS│IDE│ FDF│BRS│ESI│DLC│Data│Stuff │    CRC    │ACK│  EOF  │IFS│
│   │(11) │   │   │    │   │   │   │0-64│Count │ (17/21+1) │   │       │   │
└───┴─────┴───┴───┴────┴───┴───┴───┴────┴──────┴───────────┴───┴───────┴───┘
                        ▲   ▲
                   FDF=1│   │Switch to data-phase bit rate
                (FD frame)  │then switch back after CRC
```

### 1.10 CAN XL

Next-generation CAN (ISO 11898-1:2024 amendment):
- Data payloads up to 2048 bytes
- Data-phase bit rates up to 20 Mbit/s
- Frame format distinguished from CAN FD by priority field encoding
- Native Ethernet/IP tunneling capability (maps CAN XL → Ethernet frames)
- Backward compatible with CAN FD transceivers on same bus (with gateway)

### 1.11 Physical Layer — ISO 11898-2

- **Differential signaling**: CAN_H and CAN_L
- Dominant: CAN_H ≈ 3.5V, CAN_L ≈ 1.5V (differential ≈ 2.0V)
- Recessive: CAN_H ≈ CAN_L ≈ 2.5V (differential ≈ 0V)
- Termination: 120Ω resistors at each end of bus (total 60Ω between CAN_H and CAN_L)
- Maximum bus length depends on bit rate: 40m@1Mbit/s, 100m@500kbit/s, 500m@125kbit/s, 1km@50kbit/s
- Maximum nodes: 32 (standard), 110+ (with high-drive transceivers)
- Transceiver ICs: MCP2551, TJA1050, SN65HVD230

---

## 2. OBD-II — On-Board Diagnostics

### 2.1 Regulatory Background
- **OBD-I**: Manufacturer-specific (pre-1996), inconsistent connectors and protocols
- **OBD-II**: Mandated in US (1996), EU (EOBD, 2001 gasoline/2003 diesel), standardized connector and protocols
- **EOBD** (European OBD): EN-ISO 15031, includes additional readiness monitors
- **JOBD** (Japan OBD): Based on SAE standards with Japan-specific extensions
- **China OBD**: GB 18352 series, similar to EOBD

### 2.2 DLC (Diagnostic Link Connector) — SAE J1962

16-pin Type A (12V) or Type B (24V) connector, typically under dashboard driver side:

```
Pin Layout (Type A — 12V):
    ┌───────────────────────┐
    │ 1  2  3  4  5  6  7  8│
    │  9 10 11 12 13 14 15 16│
    └───────────────────────┘

Pin  Function                    Protocol
 1   Manufacturer discretionary
 2   SAE J1850 Bus+              J1850 PWM/VPW
 3   Manufacturer discretionary
 4   Chassis Ground
 5   Signal Ground
 6   CAN High                    ISO 15765 CAN
 7   K-Line                      ISO 9141-2 / ISO 14230 KWP
 8   Manufacturer discretionary
 9   Manufacturer discretionary
10   SAE J1850 Bus-              J1850 PWM only
11   Manufacturer discretionary
12   Manufacturer discretionary
13   Manufacturer discretionary
14   CAN Low                     ISO 15765 CAN
15   L-Line                      ISO 9141-2
16   Battery Power (+12V/+24V)
```

### 2.3 Communication Protocols

| Protocol | Standard | Physical | Speed | Used By |
|----------|----------|----------|-------|---------|
| CAN | ISO 15765-4 | Pins 6,14 | 250/500 kbps | Most post-2008, all post-2016 |
| KWP2000 | ISO 14230-4 | Pin 7 (K-line) | 10.4 kbps | European pre-2008 |
| ISO 9141-2 | ISO 9141-2 | Pin 7,15 | 10.4 kbps | Asian/European pre-2004 |
| J1850 PWM | SAE J1850 | Pins 2,10 | 41.6 kbps | Ford |
| J1850 VPW | SAE J1850 | Pin 2 | 10.4 kbps | GM |

**ISO 15765-4 CAN variants** (most common today):
- 11-bit ID, 500 kbps (most common)
- 11-bit ID, 250 kbps
- 29-bit ID, 500 kbps
- 29-bit ID, 250 kbps

CAN OBD-II addressing:
- **Functional addressing**: Request to 0x7DF (11-bit) or 0x18DB33F1 (29-bit) — all ECUs respond
- **Physical addressing**: Request to 0x7E0-0x7E7 (11-bit) — specific ECU
- Response from 0x7E8-0x7EF (ECU_ID + 0x08)

### 2.4 OBD-II Service Modes (PIDs)

| Mode | Name | Description |
|------|------|-------------|
| 01 | Show current data | Live sensor readings (RPM, speed, temps, O2, fuel) |
| 02 | Show freeze frame data | Snapshot at time of DTC storage |
| 03 | Show stored DTCs | Read confirmed diagnostic trouble codes |
| 04 | Clear DTCs and stored values | Clear codes + freeze frame + readiness monitors |
| 05 | Test results, O2 monitoring | O2 sensor test data (non-CAN only) |
| 06 | Test results, non-continuous | Component/system monitoring results |
| 07 | Show pending DTCs | DTCs from current drive cycle |
| 08 | Control on-board systems | Bidirectional control (manufacturer-specific) |
| 09 | Vehicle information | VIN, calibration IDs, CVN |
| 0A | Permanent DTCs | Cannot be cleared by scan tool (emission-related) |

### 2.5 Key Mode 01 PIDs

```
Request format: [Length] [Mode] [PID]
Response format: [Length] [Mode+0x40] [PID] [Data bytes...]

Example — Engine RPM (PID 0x0C):
  Request:  7DF#02 01 0C 00 00 00 00 00
  Response: 7E8#04 41 0C 1A F8 00 00 00
  RPM = ((A × 256) + B) / 4 = ((0x1A × 256) + 0xF8) / 4 = 1726 RPM
```

| PID | Description | Formula | Unit |
|-----|-------------|---------|------|
| 0x04 | Engine load | A × 100/255 | % |
| 0x05 | Coolant temp | A - 40 | °C |
| 0x06-09 | Short/long term fuel trim | (A - 128) × 100/128 | % |
| 0x0C | Engine RPM | ((A×256)+B)/4 | RPM |
| 0x0D | Vehicle speed | A | km/h |
| 0x0F | Intake air temp | A - 40 | °C |
| 0x10 | MAF air flow | ((A×256)+B)/100 | g/s |
| 0x11 | Throttle position | A × 100/255 | % |
| 0x1F | Run time since start | (A×256)+B | seconds |
| 0x2F | Fuel tank level | A × 100/255 | % |
| 0x31 | Distance since codes cleared | (A×256)+B | km |
| 0x42 | Control module voltage | ((A×256)+B)/1000 | V |
| 0x46 | Ambient air temp | A - 40 | °C |
| 0x5C | Engine oil temp | A - 40 | °C |
| 0x5E | Fuel rate | ((A×256)+B)/20 | L/h |

### 2.6 DTC Format

```
DTC = 5 characters: X0000

First character (2 MSB of first byte):
  P = Powertrain (00)    C = Chassis (01)
  B = Body (10)          U = Network (11)

Second character:
  0 = SAE standard       1 = Manufacturer specific
  2 = SAE standard       3 = Manufacturer specific (jointly defined)

Characters 3-5: Specific fault identification (000-999)

Example: P0301 = Powertrain, SAE standard, Cylinder 1 Misfire Detected
```

### 2.7 Readiness Monitors (I/M)

Continuous monitors (always running):
- Misfire detection
- Fuel system
- Comprehensive components

Non-continuous monitors (run when conditions met):
- Catalyst, Heated catalyst
- Evaporative system
- Secondary air system
- A/C refrigerant
- O2 sensor, O2 sensor heater
- EGR/VVT system

PID 0x01 returns monitor readiness status as bit flags.

### 2.8 ELM327 AT Commands

| Command | Description |
|---------|-------------|
| ATZ | Reset device |
| ATE0/ATE1 | Echo off/on |
| ATL0/ATL1 | Linefeeds off/on |
| ATH0/ATH1 | Headers off/on |
| ATSP 0-C | Set protocol (0=auto, 6=CAN 11-bit 500k, 7=CAN 29-bit 500k) |
| AT RV | Read voltage |
| AT DPN | Describe protocol by number |
| AT SH xxx | Set header (CAN ID) |
| AT CF/CM | CAN filter/mask |
| AT ST xx | Set timeout (hex × 4ms) |
| AT MA | Monitor all |
| AT D | Set defaults |

### 2.9 ISO-TP (ISO 15765-2) — Transport Protocol for CAN

Multi-frame messages when data exceeds 7 bytes (single CAN frame):

```
Single Frame:    [0x0L] [Data 1-7]         L = length (1-7)
First Frame:     [0x1L] [LL] [Data 1-6]    LLL = total length (8-4095)
Consecutive:     [0x2N] [Data 1-7]         N = sequence (0-F, wraps)
Flow Control:    [0x30] [BS] [STmin]       BS=block size, STmin=separation time
```

---

## 3. SAE J1939 — Heavy-Duty Vehicle Network

### 3.1 Overview

J1939 is the CAN-based protocol standard for heavy-duty trucks, buses, and off-highway vehicles:
- Built on CAN 2.0B (29-bit extended ID)
- Fixed 250 kbit/s baud rate
- Broadcast-oriented (vs OBD-II query-response)
- Defined by SAE International (Society of Automotive Engineers)
- J1939/71: Vehicle application layer, J1939/73: Diagnostics, J1939/81: Address claiming

### 3.2 29-bit CAN ID Structure (J1939)

```
29-bit Extended CAN ID breakdown:

Bits: 28-26  25    24-16          15-8           7-0
      ┌───┬───┬──────────────┬──────────────┬──────────────┐
      │Pri│ R │   PGN (MSB)  │  PGN (LSB)   │ Source Addr  │
      │(3)│(1)│   PF (8)     │  PS (8)      │    SA (8)    │
      └───┴───┴──────────────┴──────────────┴──────────────┘

Priority: 0 (highest) to 7 (lowest), default 3 for most engine data
R: Reserved/Extended Data Page
PF (PDU Format): 0-239 = PDU1 (peer-to-peer, PS=destination), 240-255 = PDU2 (broadcast, PS=group extension)
PS (PDU Specific): Destination address (PDU1) or Group Extension (PDU2)
SA (Source Address): 0-253 (254=null, 255=global)

PGN (Parameter Group Number):
  PDU1 (PF < 240): PGN = R × 65536 + PF × 256 + 0x00 (PS not part of PGN)
  PDU2 (PF ≥ 240): PGN = R × 65536 + PF × 256 + PS
```

### 3.3 Key PGNs and SPNs

| PGN | Name | Rate | Key SPNs |
|------|------|------|----------|
| 61444 (0xF004) | Electronic Engine Controller 1 (EEC1) | 10-100ms | SPN 190: Engine Speed, SPN 513: Actual Engine % Torque |
| 61443 (0xF003) | Electronic Engine Controller 2 (EEC2) | 50ms | SPN 91: Accelerator Pedal Position, SPN 92: Engine Load |
| 65265 (0xFEF1) | Cruise Control/Vehicle Speed (CCVS) | 100ms | SPN 84: Wheel-Based Vehicle Speed |
| 65262 (0xFEEE) | Engine Temperature 1 (ET1) | 1000ms | SPN 110: Engine Coolant Temp, SPN 175: Engine Oil Temp |
| 65263 (0xFEEF) | Engine Fluid Level/Pressure 1 | 500ms | SPN 94: Fuel Delivery Pressure, SPN 100: Engine Oil Pressure |
| 65266 (0xFEF2) | Fuel Economy (LFE) | 100ms | SPN 183: Fuel Rate, SPN 184: Instantaneous Fuel Economy |
| 65269 (0xFEF5) | Ambient Conditions | 1000ms | SPN 171: Ambient Air Temp, SPN 108: Barometric Pressure |
| 65271 (0xFEF7) | Vehicle Electrical Power (VEP) | 1000ms | SPN 168: Battery Potential (Voltage) |
| 65256 (0xFEE8) | Vehicle Distance | 10000ms | SPN 245: Total Vehicle Distance |
| 65253 (0xFEE5) | Engine Hours/Revolutions | 10000ms | SPN 247: Total Engine Hours |
| 65259 (0xFEEB) | Component Identification | On request | SPN 586: Make, SPN 587: Model |
| 65260 (0xFEEC) | Vehicle Identification | On request | SPN 237: VIN |

### 3.4 SPN Data Resolution Examples

```
SPN 190 (Engine Speed):
  Bytes 4-5 of PGN 61444 (EEC1)
  Resolution: 0.125 RPM/bit
  Range: 0-8031.875 RPM
  RPM = (byte5 × 256 + byte4) × 0.125

SPN 84 (Wheel-Based Vehicle Speed):
  Bytes 2-3 of PGN 65265 (CCVS)
  Resolution: 1/256 km/h per bit
  Speed = (byte3 × 256 + byte2) / 256 km/h

SPN 110 (Engine Coolant Temperature):
  Byte 1 of PGN 65262 (ET1)
  Resolution: 1°C/bit, Offset: -40°C
  Temperature = byte1 - 40 °C

SPN 183 (Fuel Rate):
  Bytes 1-2 of PGN 65266 (LFE)
  Resolution: 0.05 L/h per bit
  Fuel Rate = (byte2 × 256 + byte1) × 0.05 L/h
```

### 3.5 Address Claiming Protocol (J1939/81)

Dynamic address assignment using NAME (64-bit unique identifier):

```
NAME field (8 bytes, 64 bits):
  Bit 63:     Arbitrary Address Capable (1 = can negotiate)
  Bits 62-59: Industry Group (0=Global, 1=On-Highway, 2=Agriculture, 3=Construction...)
  Bits 58-55: Vehicle System Instance
  Bits 54-48: Vehicle System
  Bits 47-40: Reserved (Function Instance)
  Bits 39-32: Function
  Bits 31-21: ECU Instance
  Bits 20-16: Manufacturer Code (upper 5 bits)
  Bits 15-0:  Identity Number (unique per manufacturer)

Address Claim Process (PGN 60928, 0xEE00):
1. Node sends Address Claimed message with its NAME and desired address
2. If conflict → node with lower NAME value wins (lower = higher priority)
3. Losing node must claim different address or go to Cannot Claim state (SA=254)
```

### 3.6 Transport Protocol — Multi-Packet Messaging

**BAM (Broadcast Announce Message)** — for broadcast PGNs > 8 bytes:
```
1. Sender broadcasts TP.CM_BAM (PGN 65260):
   [32] [total_bytes_L] [total_bytes_H] [num_packets] [0xFF] [PGN_L] [PGN_M] [PGN_H]
2. Sender transmits TP.DT packets (PGN 60416) with 50-200ms spacing:
   [seq_num] [data_1] ... [data_7]
   Sequence number: 1 to num_packets
```

**CMDT (Connection Mode Data Transfer)** — for peer-to-peer PGNs > 8 bytes:
```
1. Sender → TP.CM_RTS (Request To Send):
   [16] [total_bytes_L] [total_bytes_H] [num_packets] [max_packets_per_CTS] [PGN]
2. Receiver → TP.CM_CTS (Clear To Send):
   [17] [num_packets_can_send] [next_seq_number] [0xFF] [0xFF] [PGN]
3. Sender → TP.DT data packets
4. Receiver → TP.CM_EndOfMsgAck:
   [19] [total_bytes_L] [total_bytes_H] [num_packets] [0xFF] [PGN]
```

### 3.7 Diagnostic Messages (DM)

| Message | PGN | Description |
|---------|-----|-------------|
| DM1 | 65226 | Active Diagnostic Trouble Codes |
| DM2 | 65227 | Previously Active DTCs |
| DM3 | 65228 | Diagnostic Data Clear/Reset |
| DM4 | 65229 | Freeze Frame Parameters |
| DM5 | 65230 | Diagnostic Readiness 1 |
| DM11 | 65235 | Diagnostic Data Clear/Reset for Active DTCs |
| DM12 | 65236 | Emissions-Related Active DTCs |
| DM13 | 57088 | Stop/Start Broadcast |

**DM1 DTC format** (4 bytes per DTC):
```
Bytes 1-2: SPN (19 bits: byte1[7:0] + byte2[7:0] + byte3[7:5])
Byte 3 bits 4-0: FMI (Failure Mode Identifier, 0-31)
Byte 4 bit 7: SPN Conversion Method
Byte 4 bits 6-0: Occurrence Count (0-126, 127=not available)

FMI values:
  0 = Data valid but above normal range (most severe)
  1 = Data valid but below normal range (most severe)
  2 = Data erratic, intermittent, or incorrect
  3 = Voltage above normal / shorted high
  4 = Voltage below normal / shorted low
  5 = Current below normal / open circuit
  ...
  12 = Bad intelligent device or component
  31 = Condition exists
```

### 3.8 Manufacturer-Specific PGNs

Major manufacturers use proprietary PGN ranges (0xFF00-0xFFFF):
- **Cummins**: PGN 65280-65535 for engine-specific diagnostics
- **Caterpillar**: CDL (Cat Data Link) proprietary extensions
- **Isuzu**: Extended engine parameters for NHR/NPR series (relevant to user's fleet)
- **Hino/Toyota**: Additional emissions and SCR parameters
- Reverse-engineering tools: `can-utils` (candump, cansniffer), SavvyCAN, Vehicle Spy

---

## 4. Telematics Hardware Architecture

### 4.1 System Block Diagram

```
                              ┌──────────────────────────────────────────┐
                              │          Telematics Control Unit          │
                              │                                          │
┌──────────┐   OBD-II/J1939  │  ┌──────────┐    ┌──────────────────┐   │
│ Vehicle   │◄──────────────►│  │   CAN     │    │    Main MCU/SoC  │   │
│ CAN Bus   │  CAN_H/CAN_L   │  │Transceiver│◄──►│  (ARM Cortex-A/  │   │
└──────────┘                  │  │MCP2515/   │    │   RISC-V / x86)  │   │
                              │  │SJA1000    │    │                  │   │
┌──────────┐   L1/L5/B1/E1   │  └──────────┘    │  ┌────────────┐  │   │
│  GNSS    │◄─────────────────│──────────────────│  │  Linux OS   │  │   │
│Satellites│   Multi-GNSS     │  ┌──────────┐    │  │  + Apps     │  │   │
└──────────┘                  │  │   GNSS   │◄──►│  └────────────┘  │   │
                              │  │ Module   │    │                  │   │
┌──────────┐   LTE/5G        │  │u-blox/   │    │  ┌────────────┐  │   │
│ Cellular │◄─────────────────│  │Quectel   │    │  │ Accel/Gyro │  │   │
│ Tower    │                  │  └──────────┘    │  │  IMU 6/9DOF│  │   │
└──────────┘                  │  ┌──────────┐    │  └────────────┘  │   │
                              │  │ Cellular │◄──►│                  │   │
                              │  │ Modem    │    │  ┌────────────┐  │   │
                              │  │Quectel/  │    │  │   Power    │  │   │
                              │  │SIMCom    │    │  │ Management │  │   │
                              │  └──────────┘    │  │  PMIC/LDO  │  │   │
                              │                  │  └────────────┘  │   │
                              │                  └──────────────────┘   │
                              └──────────────────────────────────────────┘
```

### 4.2 Key Component Selection

**Main Processor Options:**
| Processor | Architecture | Use Case | Power |
|-----------|-------------|----------|-------|
| STM32H7 | Cortex-M7, 480MHz | Low-power, basic telematics | ~0.5W |
| NXP i.MX8M Mini | Cortex-A53 quad, 1.8GHz | Linux gateway, moderate compute | ~2W |
| Qualcomm SA8155P | Kryo 585, 2.84GHz | ADAS, cockpit, heavy ML | ~8W |
| NVIDIA Jetson Orin Nano | Cortex-A78AE + GPU | Edge AI, video analytics | 7-15W |
| Rockchip RK3588 / CM5 | Cortex-A76+A55, 6 TOPS NPU | Cost-effective Linux + AI | ~5W |
| RV1106 (Luckfox) | Cortex-A7 + RISC-V, 1 TOP NPU | Smart camera, edge inference | ~1W |

**CAN Transceiver + Controller:**
- **MCP2515** (SPI CAN controller) + **TJA1050** (transceiver) — classic combo for SBC
- **MCP2518FD** — CAN FD controller via SPI
- **Waveshare IPCBOX-CM5** — built-in CAN terminal (uses MCP251xFD + transceiver)
- `socketcan` Linux interface: `ip link set can0 type can bitrate 500000`

**Cellular Modem Options:**
| Module | Category | DL Speed | GNSS | Price Range |
|--------|----------|----------|------|-------------|
| SIM7600G-H | Cat-4 | 150 Mbps | GPS/GLONASS/BeiDou/Galileo | ~$25 |
| Quectel EC25 | Cat-4 | 150 Mbps | GPS/GLONASS | ~$20 |
| Quectel BG96 | Cat-M1/NB-IoT | 375 kbps | GPS/GLONASS/BeiDou/Galileo | ~$15 |
| Quectel RM500Q | 5G Sub-6 | 2.5 Gbps | GPS/GLONASS/BeiDou/Galileo | ~$80 |
| Sierra Wireless HL7800 | Cat-M1/NB-IoT | 375 kbps | GPS | ~$18 |

**For user's fleet**: SIM7600G-H is optimal — Cat-4 sufficient, built-in multi-GNSS, all HK LTE bands, ~HKD $195.

### 4.3 GNSS — Global Navigation Satellite Systems

**Multi-Constellation:**
- GPS (US): L1 1575.42 MHz, L5 1176.45 MHz — 31 satellites
- GLONASS (Russia): L1 1602 MHz, L2 1246 MHz — 24 satellites
- Galileo (EU): E1 1575.42 MHz, E5a 1176.45 MHz — 30 satellites
- BeiDou (China): B1 1561.098 MHz, B2 1207.14 MHz — 45 satellites (excellent coverage in Asia/HK)

**Accuracy levels:**
| Method | Accuracy | Latency | Use Case |
|--------|----------|---------|----------|
| Standard GNSS | 2-5m CEP | Real-time | Fleet tracking |
| SBAS (WAAS/EGNOS/MSAS) | 1-3m | Real-time | Enhanced tracking |
| DGNSS | 0.5-1m | Real-time | Lane-level |
| RTK (Real-Time Kinematic) | 1-2cm | Real-time | Precision agriculture, survey |
| PPP (Precise Point Positioning) | 5-10cm | 20-30min convergence | Post-processing |

**Dead Reckoning (DR)** — for GPS-denied environments (tunnels, underground parking):
```
Position update equation:
  x(t+Δt) = x(t) + v(t) × cos(θ(t)) × Δt
  y(t+Δt) = y(t) + v(t) × sin(θ(t)) × Δt

Where:
  v(t) = vehicle speed (from CAN bus SPN 84 or OBD PID 0x0D)
  θ(t) = heading (from gyroscope integration or magnetometer)
  Δt = time step

Drift correction:
  IMU gyroscope drift: ~0.5-5°/hour (MEMS grade)
  CAN wheel speed: eliminates velocity drift
  Combined DR accuracy: ~2% of distance traveled
```

**NMEA 0183 sentences** from GNSS modules:
```
$GPRMC,123519,A,2217.123,N,11400.456,E,022.4,084.4,230326,003.1,W*6A
  │      │    │    │        │          │     │      │       │     │
  │      │    │    Lat      Lon        Speed Course Date    MagVar│
  │      UTC  │    22°17.123'N         Knots True           Checksum
  Sentence  Valid                      114°00.456'E
```

### 4.4 Power Management

**Vehicle power integration:**
```
                    ┌─────────────────────────────────────┐
  Vehicle Battery   │      Power Management Circuit       │
  (12V or 24V)      │                                     │
  ───────────────►  │  TVS Diode → Input Filter → Buck   │
  via OBD Pin 16    │  (transient    (EMI)     Converter  │
                    │   protection)           (to 5V/3.3V)│
  Ignition Signal   │                                     │
  ───────────────►  │  GPIO Detect → MCU Wake/Sleep Logic │
  via OBD or GPIO   │                                     │
                    │  SuperCap/LiPo → Safe Shutdown      │
                    │  (30-60s backup for graceful stop)   │
                    └─────────────────────────────────────┘
```

**Power states:**
| State | Current Draw | Activity |
|-------|-------------|----------|
| Active (tracking) | 200-500 mA | Full operation, GPS, cellular, CAN |
| Low-power (parked) | 5-20 mA | Periodic GPS fix, motion wake-up |
| Deep sleep | 50-200 µA | Accelerometer wake-up only |
| Off | <10 µA | Hard power switch only |

**Wide voltage input design:**
- Input range: 7-36V DC (covers 12V and 24V systems with cranking dips)
- Load dump protection: up to 80V transient (ISO 7637-2)
- Reverse polarity protection: P-channel MOSFET or series diode
- Cranking dip: 12V systems can drop to 6V, 24V systems to 16V during starter engagement

### 4.5 Environmental & Certification

| Standard | Requirement |
|----------|-------------|
| IP67 | Dust-tight, immersion to 1m/30min |
| Operating temp | -40°C to +85°C (automotive grade) |
| Storage temp | -40°C to +105°C |
| Vibration | ISO 16750-3 (5-2000 Hz, up to 30g) |
| EMC | ISO 11452 (immunity), CISPR 25 (emissions) |
| e-mark | ECE R10 (electromagnetic compatibility for vehicles) |
| FCC Part 15 | US radio emissions |
| CE RED | EU Radio Equipment Directive |
| RoHS | Lead-free, hazardous substance restriction |

---

## 5. Vehicle Diagnostics — UDS (ISO 14229)

### 5.1 Unified Diagnostic Services Architecture

UDS provides a standardized diagnostic communication layer across manufacturers:

```
Application Layer:    UDS (ISO 14229)
                           │
Transport Layer:      DoIP (ISO 13400)  │  ISO-TP (ISO 15765-2)
                           │                      │
Network Layer:        TCP/IP (Ethernet)  │  CAN (ISO 11898)
                           │                      │
Physical Layer:       100BASE-T1         │  CAN PHY (ISO 11898-2)
```

### 5.2 UDS Services (SIDs)

| SID | Service Name | Description |
|-----|-------------|-------------|
| 0x10 | DiagnosticSessionControl | Switch between default/extended/programming sessions |
| 0x11 | ECUReset | Hard reset, key-off-on reset, soft reset |
| 0x14 | ClearDiagnosticInformation | Clear DTCs and associated data |
| 0x19 | ReadDTCInformation | Read DTC status, snapshot, extended data |
| 0x22 | ReadDataByIdentifier | Read specific data by 2-byte DID |
| 0x23 | ReadMemoryByAddress | Raw memory read (address + length) |
| 0x27 | SecurityAccess | Seed-key authentication for protected services |
| 0x28 | CommunicationControl | Enable/disable Tx/Rx of normal messages |
| 0x2E | WriteDataByIdentifier | Write data to specific DID |
| 0x2F | InputOutputControlByIdentifier | Control actuators (lamps, solenoids, motors) |
| 0x31 | RoutineControl | Start/stop/request results of diagnostic routines |
| 0x34 | RequestDownload | Initiate firmware download to ECU |
| 0x35 | RequestUpload | Initiate data upload from ECU |
| 0x36 | TransferData | Transfer data blocks during download/upload |
| 0x37 | RequestTransferExit | Complete transfer operation |
| 0x3E | TesterPresent | Keep diagnostic session alive |
| 0x85 | ControlDTCSetting | Enable/disable DTC storage |

### 5.3 Diagnostic Sessions

```
Session transitions:
  ┌─────────────┐     0x10 01      ┌─────────────┐
  │   Default    │◄────────────────│  Extended    │
  │  Session     │────────────────►│  Diagnostic  │
  │  (0x01)      │     0x10 03     │  (0x03)      │
  └──────┬───────┘                 └──────┬───────┘
         │                                │
         │        0x10 02                 │ 0x10 02
         └──────────┬─────────────────────┘
                    ▼
            ┌─────────────┐
            │ Programming  │     Requires SecurityAccess (0x27)
            │  Session     │     for flash programming
            │  (0x02)      │
            └─────────────┘
```

### 5.4 SecurityAccess — Seed-Key Protocol

```
Client                              ECU
  │                                  │
  │──── SecurityAccess(seed_req) ───►│
  │                                  │
  │◄─── SecurityAccess(seed) ───────│  ECU generates random seed
  │                                  │
  │  Client computes:                │
  │  key = f(seed, secret_algo)      │
  │                                  │
  │──── SecurityAccess(key) ────────►│
  │                                  │  ECU verifies key
  │◄─── Positive Response ──────────│  Access granted
  │                                  │

Common algorithms: XOR-based, AES-128, manufacturer-specific
Security levels: odd=seed request, even=key response (0x01/0x02, 0x03/0x04, etc.)
Lockout: 10-second delay after 3 failed attempts (configurable)
```

### 5.5 DoIP — Diagnostics over IP (ISO 13400)

Replaces CAN-based diagnostics with Ethernet for modern vehicles:

```
DoIP Header (8 bytes):
┌──────────┬──────────┬──────────────┬──────────────┐
│ Version  │ Inv Ver  │ Payload Type │ Payload Len  │
│  (1)     │  (1)     │    (2)       │    (4)       │
└──────────┴──────────┴──────────────┴──────────────┘

Key payload types:
  0x0001: Vehicle identification request
  0x0004: Vehicle announcement
  0x0005: Routing activation request
  0x0006: Routing activation response
  0x8001: Diagnostic message
  0x8003: Diagnostic message negative ACK

Transport: TCP port 13400 (diagnostic), UDP port 13400 (discovery)
Bandwidth: 100 Mbit/s (100BASE-T1) vs 500 kbit/s (CAN) = 200x improvement
```

### 5.6 Flashing/Calibration Workflow

```
1. DiagnosticSessionControl → Programming Session (0x10 02)
2. SecurityAccess → Authenticate (0x27 seed/key)
3. ControlDTCSetting → Disable DTC storage (0x85 02)
4. CommunicationControl → Disable normal communication (0x28 03)
5. RequestDownload → Specify memory address + size (0x34)
6. TransferData → Send firmware blocks (0x36), with CRC per block
7. RequestTransferExit → Complete transfer (0x37)
8. RoutineControl → Verify programming integrity (0x31 checksum)
9. ECUReset → Restart ECU with new firmware (0x11)
10. Re-enable DTCs and communication
```

### 5.7 DTC Lifecycle & Status Byte

```
DTC Status Byte (8 bits):
  Bit 0: testFailed — DTC test currently failing
  Bit 1: testFailedThisOperationCycle — Failed in current key cycle
  Bit 2: pendingDTC — Conditions met but not confirmed yet
  Bit 3: confirmedDTC — Maturity counter reached threshold
  Bit 4: testNotCompletedSinceLastClear — Test not run since clear
  Bit 5: testFailedSinceLastClear — Has failed since last clear
  Bit 6: testNotCompletedThisOperationCycle — Test not yet run this cycle
  Bit 7: warningIndicatorRequested — MIL (Malfunction Indicator Lamp) on

DTC Lifecycle:
  Fault occurs → pendingDTC (bit 2) → 2+ drive cycles → confirmedDTC (bit 3)
  Fault disappears → 3+ drive cycles → self-healing → bit 3 clears
  Manual clear (SID 0x14) → all status bits reset
```

---

## 6. Driver Behavior Analysis

### 6.1 Harsh Event Detection — IMU-Based

**Acceleration thresholds** (typical calibration):
| Event | Longitudinal (g) | Lateral (g) | Vertical (g) | Duration |
|-------|------------------|-------------|--------------|----------|
| Harsh braking (mild) | > 0.3g | — | — | > 0.5s |
| Harsh braking (severe) | > 0.5g | — | — | > 0.3s |
| Harsh acceleration | > 0.3g | — | — | > 0.5s |
| Harsh cornering (mild) | — | > 0.3g | — | > 0.5s |
| Harsh cornering (severe) | — | > 0.5g | — | > 0.3s |
| Pothole/bump | — | — | > 1.5g | > 50ms |
| Collision candidate | > 4.0g | any | any | > 20ms |

**Accelerometer coordinate system** (SAE J670):
```
Vehicle body frame:
        +Z (up)
         │
         │    +X (forward/longitudinal)
         │   /
         │  /
         │ /
         └─────────── +Y (right/lateral)

Braking = -X, Acceleration = +X
Left turn = -Y, Right turn = +Y
Bump = +Z spike
```

### 6.2 Sensor Fusion — Complementary & Kalman Filter

**Complementary filter** (simple fusion of accelerometer + gyroscope):
```
θ_fused(t) = α × (θ_fused(t-1) + ω_gyro × Δt) + (1-α) × θ_accel

Where:
  α = 0.96-0.98 (high-pass weight for gyroscope)
  ω_gyro = gyroscope angular rate (°/s)
  θ_accel = angle derived from accelerometer (atan2)
  Time constant τ = Δt × α / (1 - α)
```

**Extended Kalman Filter (EKF)** for full 6DOF IMU fusion:

State vector: x = [φ, θ, ψ, b_gx, b_gy, b_gz]ᵀ (roll, pitch, yaw, gyro biases)

Prediction step:
```
x̂(k|k-1) = f(x̂(k-1|k-1), u(k))
P(k|k-1) = F(k) × P(k-1|k-1) × F(k)ᵀ + Q

Where:
  u(k) = [ω_x, ω_y, ω_z]ᵀ (gyroscope measurements)
  f() = state transition using quaternion/Euler rate equations
  F = Jacobian of f()
  Q = process noise covariance (gyroscope noise + bias random walk)
```

Update step:
```
K(k) = P(k|k-1) × H(k)ᵀ × (H(k) × P(k|k-1) × H(k)ᵀ + R)⁻¹
x̂(k|k) = x̂(k|k-1) + K(k) × (z(k) - h(x̂(k|k-1)))
P(k|k) = (I - K(k) × H(k)) × P(k|k-1)

Where:
  z(k) = [a_x, a_y, a_z, m_x, m_y, m_z]ᵀ (accelerometer + magnetometer)
  h() = measurement model (gravity + magnetic field in body frame)
  H = Jacobian of h()
  R = measurement noise covariance
  K = Kalman gain
```

### 6.3 Driver Scoring Models

**Composite score calculation:**
```
Score = w₁ × S_harsh + w₂ × S_speed + w₃ × S_fatigue + w₄ × S_distraction + w₅ × S_context

Where:
  S_harsh = max(0, 100 - Σᵢ(severity_i × penalty_i))
  S_speed = f(time_over_limit / total_drive_time)
  S_fatigue = f(continuous_drive_time, time_of_day, variance_in_lane_position)
  S_distraction = f(phone_usage_events, gaze_deviation_time)
  S_context = contextual adjustment (road type, weather, traffic)

Typical weights: w₁=0.35, w₂=0.25, w₃=0.15, w₄=0.15, w₅=0.10
```

**Exponential decay model** for event penalty:
```
Penalty(t) = P₀ × e^(-λt)

Where:
  P₀ = initial penalty for event type
  λ = decay rate (e.g., 0.1/day — events fade over ~30 days)
  t = time since event (days)

This rewards improvement: old harsh events gradually stop affecting score
```

### 6.4 Advanced Detection Algorithms

**Distracted driving detection** (camera-based):
```
Pipeline:
  1. Face detection (RetinaFace / MTCNN)
  2. Facial landmark extraction (68/98-point model)
  3. Head pose estimation (PnP solver from landmarks)
     - Yaw > ±30° for > 2s → looking away
     - Pitch < -15° for > 3s → looking at phone/lap
  4. Eye aspect ratio (EAR) for drowsiness:
     EAR = (‖p2-p6‖ + ‖p3-p5‖) / (2 × ‖p1-p4‖)
     EAR < 0.25 for > 1s → microsleep warning
     EAR < 0.20 for > 2s → drowsiness alert
  5. PERCLOS: % of time eyes closed in 1-min window
     PERCLOS > 0.15 → fatigue warning
     PERCLOS > 0.30 → severe drowsiness
```

**Phone use detection:**
```
Multi-modal fusion:
  1. Camera: hand position near ear/face, phone-shaped object detection
  2. Accelerometer: characteristic micro-movements of phone pickup
  3. Bluetooth: phone disconnect from hands-free → manual use likely
  4. CAN bus: no turn signal + lane departure → distraction indicator
```

### 6.5 Contextual Analysis

Road type classification (GPS + map matching):
```
Context factors affecting threshold calibration:
  Highway: relax lateral thresholds (±0.4g for curves)
  Urban: tighten braking thresholds (more expected stops)
  Mountain: relax braking on descents, adjust for grade
  School zone: stricter speed compliance
  Construction: adjusted speed limits via V2I

Grade-adjusted acceleration:
  a_corrected = a_measured - g × sin(θ_road)
  where θ_road from SRTM elevation data or barometer
```

---

## 7. Fleet Tracking & Management

### 7.1 System Architecture

```
┌─────────────┐     ┌─────────────┐     ┌─────────────────────────────────────┐
│   Vehicle    │     │   Vehicle    │     │              Cloud Platform          │
│ Telematics   │     │ Telematics   │     │                                     │
│    Unit      │     │    Unit      │     │  ┌─────────┐   ┌───────────────┐   │
│  ┌────────┐  │     │  ┌────────┐  │     │  │  MQTT   │   │  Stream       │   │
│  │CAN+GPS │  │     │  │CAN+GPS │  │     │  │ Broker  │──►│  Processing   │   │
│  │+IMU    │  │     │  │+IMU    │  │     │  │(EMQX/   │   │ (Kafka/Flink) │   │
│  │+4G     │──┼─4G──┼──│+4G     │──┼─4G──┼─►│ Mosquit)│   └───────┬───────┘   │
│  └────────┘  │     │  └────────┘  │     │  └─────────┘           │           │
└─────────────┘     └─────────────┘     │                    ┌─────▼─────┐     │
                                         │                    │Time-Series│     │
┌────────────────────────────────────────┤                    │    DB     │     │
│           Dashboard / API              │                    │(InfluxDB/ │     │
│  ┌────────┐  ┌────────┐  ┌────────┐   │                    │TimescaleDB│     │
│  │ Real-  │  │ Report │  │ Alert  │   │                    └─────┬─────┘     │
│  │ time   │  │ Engine │  │ Engine │   │                          │           │
│  │  Map   │  │        │  │        │   │                    ┌─────▼─────┐     │
│  └────────┘  └────────┘  └────────┘   │                    │ Analytics │     │
└────────────────────────────────────────┤                    │   & ML    │     │
                                         │                    └───────────┘     │
                                         └─────────────────────────────────────┘
```

### 7.2 Data Transmission Protocol — MQTT

```
MQTT topic hierarchy for fleet:
  fleet/{fleet_id}/vehicle/{vehicle_id}/gps        — Position updates
  fleet/{fleet_id}/vehicle/{vehicle_id}/can        — CAN bus data
  fleet/{fleet_id}/vehicle/{vehicle_id}/event       — Harsh events, DTCs
  fleet/{fleet_id}/vehicle/{vehicle_id}/status      — Online/offline, battery
  fleet/{fleet_id}/vehicle/{vehicle_id}/video/event — Video clip triggers
  fleet/{fleet_id}/command/{vehicle_id}             — Server → device commands

Payload format (JSON example):
{
  "ts": 1711526400,
  "lat": 22.3193,
  "lon": 114.1694,
  "alt": 45.2,
  "speed": 62.5,
  "heading": 135,
  "hdop": 1.2,
  "sats": 12,
  "fix": 3,
  "ign": true,
  "odom": 45230,
  "fuel": 67.5
}

QoS levels:
  QoS 0: At most once (GPS updates — acceptable loss)
  QoS 1: At least once (events, DTCs — must deliver)
  QoS 2: Exactly once (commands — no duplicates)
```

### 7.3 Geofencing

**Point-in-polygon algorithm** (Ray Casting):
```python
def point_in_polygon(lat, lon, polygon_vertices):
    """Ray casting algorithm — O(n) per point"""
    n = len(polygon_vertices)
    inside = False
    j = n - 1
    for i in range(n):
        yi, xi = polygon_vertices[i]
        yj, xj = polygon_vertices[j]
        if ((yi > lon) != (yj > lon)) and \
           (lat < (xj - xi) * (lon - yi) / (yj - yi) + xi):
            inside = not inside
        j = i
    return inside
```

**Circular geofence** (Haversine):
```
a = sin²(Δφ/2) + cos(φ₁) × cos(φ₂) × sin²(Δλ/2)
c = 2 × atan2(√a, √(1-a))
d = R × c    (R = 6371 km)

If d < radius → inside fence
```

**Route corridor geofence:**
```
For each GPS point, calculate perpendicular distance to route polyline:
  d_perp = min(distance_to_segment(point, segment_i)) for all segments
  If d_perp > corridor_width → deviation alert
```

### 7.4 Trip Detection

**Ignition-based** (most reliable):
```
Trip Start: IGN signal transitions LOW→HIGH (GPIO or CAN)
  + Wait 30s for GPS fix
  + Confirm vehicle speed > 5 km/h within 2 min
Trip End: IGN signal transitions HIGH→LOW
  + Wait 120s (driver may restart)
  + If no restart → finalize trip
```

**Motion-based** (for vehicles without ignition signal):
```
Trip Start:
  Accelerometer variance > threshold for > 10s
  + GPS speed > 5 km/h for > 30s
  + Not a false positive (vibration from adjacent vehicle, wind)
Trip End:
  GPS speed < 3 km/h for > 300s
  + Accelerometer variance < threshold for > 300s
```

### 7.5 Fuel Monitoring

| Method | Accuracy | Source | Pros/Cons |
|--------|----------|--------|-----------|
| CAN fuel level | ±5-10% | PID 0x2F / SPN 96 | Easy, inaccurate (tank shape, slosh) |
| CAN fuel rate | ±2-5% | PID 0x5E / SPN 183 | Good for consumption, not theft |
| Flow meter | ±0.5-1% | Inline fuel sensor | Accurate, invasive install |
| Ultrasonic tank | ±1-2% | External sensor on tank | Non-invasive, calibration needed |
| Capacitive probe | ±1% | In-tank probe | Accurate, requires tank access |

**Fuel theft detection algorithm:**
```
fuel_drop = fuel_level(t) - fuel_level(t + Δt)
engine_consumption = fuel_rate_avg × Δt

If fuel_drop > engine_consumption × 1.5 AND engine_off AND Δt < 30min:
    → Possible fuel theft event
    → Trigger alert + record GPS + timestamp + video clip
```

### 7.6 Maintenance Scheduling

```
Maintenance triggers (multi-factor):
  1. Odometer-based: Oil change every 10,000 km
  2. Time-based: Brake inspection every 6 months
  3. Engine hours: Filter change every 500 hours (J1939 SPN 247)
  4. DTC-triggered: P0420 → catalytic converter inspection
  5. Condition-based: Oil life monitor (CAN PID), tire pressure trend
  6. Predictive: ML model on vibration signature → bearing failure prediction

Algorithm:
  next_service = min(
    odometer_trigger - current_odometer,
    time_trigger - days_since_last,
    hours_trigger - current_engine_hours,
    predicted_failure_date - today
  )
  if next_service < warning_threshold → schedule alert
```

### 7.7 Asset Utilization Metrics

```
Key KPIs:
  Utilization Rate = Σ(active_hours) / total_available_hours × 100%
  Dead Mileage = Σ(km_without_load) / Σ(total_km) × 100%
  Idle Time Ratio = Σ(engine_on + speed=0) / Σ(engine_on_time) × 100%
  Fuel Efficiency = Σ(distance) / Σ(fuel_consumed) [km/L]
  Cost per km = (fuel + maintenance + insurance + depreciation) / total_km
  Revenue per km = Σ(job_revenue) / Σ(loaded_km)
```

---

## 8. UBI — Usage-Based Insurance

### 8.1 Telematics Data for Insurance Pricing

**Data points collected:**
- Distance driven (PAYD primary factor)
- Time of day / day of week
- Road types (highway vs urban vs rural)
- Speed profiles (relative to speed limits)
- Harsh events (frequency and severity)
- Continuous driving duration (fatigue risk)
- Geographic risk zones (crime, accident frequency)
- Phone usage while driving

### 8.2 Actuarial Modeling — GLM for Claim Frequency

**Generalized Linear Model (Poisson regression):**
```
log(E[N]) = β₀ + β₁×mileage + β₂×night_pct + β₃×harsh_rate + β₄×speed_score + ...

Where:
  N = number of claims (Poisson distributed)
  E[N] = expected claim frequency
  Link function: log (canonical for Poisson)

Premium adjustment:
  Relative_Risk = exp(Σ βᵢ × xᵢ)
  Premium_UBI = Premium_base × Relative_Risk

Example risk factors:
  Night driving (10pm-4am): RR = 1.45 (45% more risk)
  Harsh braking > 5/100km: RR = 1.32
  Speeding > 10% of time: RR = 1.28
  Annual mileage > 25000km: RR = 1.15
```

### 8.3 Gradient Boosting for Claim Severity

```
Loss severity model (Gamma GLM or GBM):
  E[Y|claim] = f(driver_score, vehicle_age, road_type, impact_severity, ...)

GBM advantages over GLM:
  - Captures non-linear relationships automatically
  - Handles interactions between features
  - Feature importance ranking for interpretability
  - Partial dependence plots for regulatory explanation

Feature importance (typical ranking):
  1. Historical claim history (0.25)
  2. Harsh event frequency (0.18)
  3. Night driving percentage (0.12)
  4. Annual mileage (0.11)
  5. Speeding frequency (0.10)
  6. Phone use events (0.08)
  7. Vehicle type/age (0.07)
  8. Geographic zone (0.05)
  9. Continuous driving duration (0.04)
```

### 8.4 PAYD vs PHYD

| Model | Basis | Data Needed | Privacy | Discount Range |
|-------|-------|-------------|---------|----------------|
| PAYD (Pay-As-You-Drive) | Mileage only | Odometer/GPS distance | Low intrusion | 5-30% |
| PHYD (Pay-How-You-Drive) | Driving behavior | Full telematics | High intrusion | 10-50% |
| MHYD (Manage-How-You-Drive) | Real-time coaching | Full + feedback | Highest | 15-60% |

### 8.5 Fraud Detection

```
Telematics fraud indicators:
  1. Staged accident: sudden deceleration without preceding traffic context
  2. Ghost trip: GPS track with no IMU correlation
  3. Odometer rollback: GPS distance >> reported odometer
  4. Device tampering: sudden loss of CAN data with device still online
  5. Identity fraud: driving pattern inconsistent with policyholder profile

Detection model:
  Anomaly score = isolation_forest(features) + rules_engine(hard_constraints)
  If anomaly_score > threshold → flag for SIU investigation
```

### 8.6 Privacy & Regulatory

- **GDPR** (EU): Consent required, data minimization, right to erasure, DPIA mandatory
- **CCPA** (California): Opt-out right, disclosure requirements
- **PDPO** (Hong Kong): Personal Data Privacy Ordinance — relevant to user's fleet
- **Data retention**: Typically 3-5 years for insurance, immediate anonymization for aggregate analytics
- **Edge processing**: Compute scores on-device, transmit only scores (not raw GPS) for privacy-preserving UBI

---

## 9. ADAS — Advanced Driver-Assistance Systems

### 9.1 Sensor Suite

```
                        ┌─────────────────┐
                        │   Front Camera   │ (Mono/Stereo, 2-8MP)
                        │  120° FOV, 150m  │
                        └────────┬────────┘
                                 │
    ┌──────────┐    ┌────────────┼────────────┐    ┌──────────┐
    │ Side      │    │                         │    │ Side      │
    │ Radar     │    │       Vehicle Top       │    │ Radar     │
    │ 77GHz     │    │         View            │    │ 77GHz     │
    │ 150° 80m  │    │                         │    │ 150° 80m  │
    └──────────┘    │    ┌──────────────┐     │    └──────────┘
                     │    │  Processing  │     │
    ┌──────────┐    │    │  Unit (ECU)  │     │    ┌──────────┐
    │ Corner    │    │    │  NVIDIA/     │     │    │ Corner    │
    │ Radar     │    │    │  Mobileye/   │     │    │ Radar     │
    │ 77GHz     │    │    │  TI          │     │    │ 77GHz     │
    └──────────┘    │    └──────────────┘     │    └──────────┘
                     │                         │
                     └────────────┬────────────┘
                                 │
                        ┌────────┴────────┐
                        │   Rear Camera    │
                        │  180° FOV, 50m   │
                        └─────────────────┘
                   ┌─────────────────────────────┐
                   │     Ultrasonic (×12)         │
                   │   0.2-5m, parking assist     │
                   └─────────────────────────────┘
```

### 9.2 Sensor Comparison

| Sensor | Range | Resolution | Weather | Cost | Data Rate |
|--------|-------|------------|---------|------|-----------|
| Camera | 10-250m | High (texture, color) | Poor (rain, fog, glare) | Low | 20-60 fps, ~1 Gbps raw |
| Radar 77GHz | 1-250m | Low (range/velocity) | Excellent | Medium | ~100 Mbps |
| LiDAR | 1-200m | High (3D point cloud) | Moderate | High | 100M+ pts/s, ~2 Gbps |
| Ultrasonic | 0.2-5m | Low | Good | Very low | ~1 kbps |

### 9.3 Sensor Fusion Approaches

**Early fusion** (raw data level):
```
Concatenate raw sensor data → single neural network → detection output
  Pros: Maximum information preservation
  Cons: Huge computational cost, synchronization critical
  Example: PointPainting (project LiDAR points onto camera image)
```

**Late fusion** (decision level):
```
Camera → CNN → detections_cam
Radar  → CFAR → detections_radar   → Association → Fused detections
LiDAR  → PointPillars → detections_lidar

Association algorithm (Hungarian/GNN):
  Cost matrix C[i,j] = distance(detection_i, detection_j) in 3D space
  Solve minimum-cost bipartite matching
  Fuse matched detections: weighted average of position, union of attributes
```

**Deep fusion** (feature level):
```
Camera features + LiDAR features → cross-attention/concatenation → joint network → output
  Example: BEVFusion, TransFusion
  Best accuracy, moderate computational cost
```

### 9.4 AEB — Autonomous Emergency Braking

```
AEB decision pipeline:
  1. Object detection: identify vehicles, pedestrians, cyclists
  2. Tracking: multi-object tracking (Kalman filter, Hungarian matching)
  3. TTC calculation:
     TTC = -R / Ṙ (Time-To-Collision)
     Where R = range to object, Ṙ = range rate (closing velocity)

  4. Decision thresholds:
     TTC < 2.5s → Visual warning (HMI)
     TTC < 1.5s → Audible warning + brake pre-fill
     TTC < 0.8s → Partial braking (0.4g)
     TTC < 0.4s → Full emergency braking (1.0g)

  5. Brake request → ESC/ABS ECU via CAN (proprietary brake PGN)

Euro NCAP test scenarios:
  - Car-to-Car Rear stationary (CCRs): 10-80 km/h
  - Car-to-Car Rear moving (CCRm): 30-80 km/h, target at 20 km/h
  - Car-to-Car Rear braking (CCRb): 50 km/h, target brakes to stop
  - Car-to-VRU (Vulnerable Road User): pedestrian, cyclist
```

### 9.5 Lane Detection & Keep Assist

```
Lane detection pipeline:
  1. ROI extraction (lower 60% of image, perspective transform)
  2. Edge detection (Canny) or semantic segmentation (ERFNet, SCNN)
  3. Hough transform or polynomial fitting:
     Lane line model: y = ax³ + bx² + cx + d (3rd-order polynomial)
  4. Lane tracking: Kalman filter on polynomial coefficients
  5. Ego-lane determination: identify left and right boundaries

LDW trigger:
  Lateral offset = distance from vehicle center to lane boundary
  If lateral_offset < 0.3m AND no turn signal → warning

LKA (Lane Keep Assist):
  Steering torque = K_p × lateral_error + K_d × heading_error
  Applied via EPS (Electric Power Steering) CAN message
  Driver override: if driver torque > 3 Nm → system disengages
```

### 9.6 SAE Automation Levels

| Level | Name | Steering | Accel/Brake | Monitoring | Fallback |
|-------|------|----------|-------------|------------|----------|
| 0 | No Automation | Human | Human | Human | Human |
| 1 | Driver Assistance | Human OR System | Human OR System | Human | Human |
| 2 | Partial Automation | System | System | **Human** | Human |
| 3 | Conditional Automation | System | System | System | **Human** (fallback) |
| 4 | High Automation | System | System | System | System (ODD-limited) |
| 5 | Full Automation | System | System | System | System (all conditions) |

### 9.7 Functional Safety — ISO 26262

```
ASIL (Automotive Safety Integrity Level) determination:
  ASIL = f(Severity, Exposure, Controllability)

  Severity (S0-S3):
    S0: No injuries
    S1: Light/moderate injuries
    S2: Severe/survival-probable injuries
    S3: Life-threatening/fatal injuries

  Exposure (E0-E4):
    E0: Incredible
    E1: Very low probability
    E2: Low probability
    E3: Medium probability
    E4: High probability

  Controllability (C0-C3):
    C0: Controllable in general
    C1: Simply controllable
    C2: Normally controllable
    C3: Difficult to control or uncontrollable

ASIL levels (increasing rigor):
  QM < ASIL A < ASIL B < ASIL C < ASIL D

  ASIL D requirements:
    - Single-point fault metric ≥ 99%
    - Latent fault metric ≥ 90%
    - Hardware failure rate < 10⁻⁸/hour (10 FIT)
    - Dual-channel architecture with comparison
    - Formal methods for software verification
    - Tool confidence level TCL3
```

### 9.8 Functional Safety Decomposition

```
ASIL decomposition example (AEB system):
  ASIL D requirement: "Vehicle shall brake when collision imminent"

  Decomposition:
    Camera subsystem: ASIL B(D) — detect objects
    Radar subsystem: ASIL B(D) — detect objects (independent)
    Fusion ECU: ASIL D — decision making
    Brake actuator: ASIL D — execute braking

  ASIL B(D) + ASIL B(D) = ASIL D (through redundancy)
  Each channel independently sufficient for safety function
```

---

## 10. V2X Communication

### 10.1 Technology Comparison

| Feature | DSRC (802.11p) | C-V2X (PC5) | C-V2X (Uu) |
|---------|----------------|-------------|-------------|
| Standard | IEEE 802.11p/ETSI ITS-G5 | 3GPP Rel-14+ | 3GPP LTE/5G |
| Frequency | 5.9 GHz (5.850-5.925 GHz) | 5.9 GHz | Licensed cellular |
| Range | 300-1000m | 300-1500m | Network coverage |
| Latency | <10ms | <10ms | 20-100ms |
| Infrastructure | RSU (Roadside Unit) | RSU or direct | Base station |
| Network needed | No (ad-hoc) | No (direct) | Yes |
| Deployment | US (legacy), EU | China, US (growing) | Global |

### 10.2 DSRC — IEEE 802.11p / WAVE

```
WAVE Protocol Stack:
  ┌──────────────────────────────────────────┐
  │  SAE J2735 (Message Sets: BSM, MAP, SPAT)│  Application
  ├──────────────────────────────────────────┤
  │  SAE J2945 (Communication Requirements)  │
  ├──────────────────────────────────────────┤
  │  IEEE 1609.3 (WAVE Short Message Protocol)│  Network/Transport
  │  WSMP / IPv6                              │
  ├──────────────────────────────────────────┤
  │  IEEE 1609.4 (Multi-Channel Operation)    │  LLC
  ├──────────────────────────────────────────┤
  │  IEEE 802.11p (MAC + PHY)                 │  MAC/PHY
  │  OFDM, 10 MHz channels, 3-27 Mbps        │
  └──────────────────────────────────────────┘

802.11p PHY:
  - OFDM with 52 subcarriers (48 data + 4 pilot)
  - 10 MHz bandwidth (half of 802.11a's 20 MHz for better multipath tolerance)
  - Modulation: BPSK, QPSK, 16-QAM, 64-QAM
  - Data rates: 3, 4.5, 6, 9, 12, 18, 24, 27 Mbps
  - No association needed (OCB — Outside Context of BSS)
```

### 10.3 BSM — Basic Safety Message (SAE J2735)

```
BSM Part I (core, broadcast 10 Hz):
{
  "msgCnt": 127,          // Message counter (0-127)
  "id": "ABCD1234",       // Temporary ID (rotated for privacy)
  "secMark": 36799,       // Time within minute (ms)
  "lat": 222893000,       // Latitude (1/10 micro-degree)
  "long": 1141694000,     // Longitude
  "elev": 452,            // Elevation (0.1m)
  "accuracy": {
    "semiMajor": 50,      // 95% confidence semi-major (cm)
    "semiMinor": 50,
    "orientation": 0
  },
  "speed": 1735,          // Speed (0.02 m/s units) = 34.7 m/s
  "heading": 13500,       // Heading (0.0125° units) = 168.75°
  "accelSet": {
    "long": -150,         // Longitudinal accel (0.01 m/s²)
    "lat": 20,            // Lateral accel
    "vert": 0,
    "yaw": 100            // Yaw rate (0.01°/s)
  },
  "brakes": {
    "wheelBrakes": "0000",
    "traction": "off",
    "abs": "off",
    "scs": "off",
    "brakeBoost": "off",
    "auxBrakes": "off"
  },
  "size": {
    "width": 180,         // Vehicle width (cm)
    "length": 450          // Vehicle length (cm)
  }
}

BSM Part II (optional, event-triggered):
  - Vehicle safety extensions (path history, path prediction)
  - Special vehicle extensions (emergency vehicle, transit)
  - Supplemental vehicle extensions (weather, tire pressure)
```

### 10.4 V2V Collision Avoidance

```
Collision detection algorithm:
  For each received BSM:
    1. Predict ego vehicle trajectory (next 5s):
       ego_pos(t) = ego_pos(0) + ego_vel × t + 0.5 × ego_accel × t²
       Apply yaw rate for curved path prediction

    2. Predict remote vehicle trajectory:
       rem_pos(t) = rem_pos(0) + rem_vel × t + 0.5 × rem_accel × t²

    3. Calculate TTC at each time step:
       For t = 0, 0.1, 0.2, ..., 5.0:
         distance(t) = ‖ego_pos(t) - rem_pos(t)‖
         If distance(t) < safety_margin:
           TTC = t
           Break

    4. Alert classification:
       TTC > 4.0s → No alert
       3.0s < TTC ≤ 4.0s → Informational (HMI icon)
       2.0s < TTC ≤ 3.0s → Advisory (audible alert)
       TTC ≤ 2.0s → Imminent (audible + visual + haptic + prepare brakes)

Use cases:
  - Intersection Movement Assist (IMA): cross-traffic alerts
  - Left Turn Assist (LTA): oncoming traffic during left turn
  - Emergency Electronic Brake Light (EEBL): cascade braking warning
  - Blind Spot Warning (BSW): V2V-enhanced, works beyond sensor range
  - Do Not Pass Warning (DNPW): oncoming vehicle in passing lane
```

### 10.5 V2I — Infrastructure Communication

```
MAP message: Intersection geometry (lane topology, connections)
SPAT message: Signal Phase and Timing (current phase, time-to-change)

Speed advisory calculation (GLOSA — Green Light Optimal Speed Advisory):
  distance_to_intersection = D
  time_to_green = T_green (from SPAT)
  time_to_red = T_red

  v_advisory = D / T_green    (speed to arrive at green)

  If v_advisory < v_min → recommend stop
  If v_advisory > v_max → cannot make green, prepare to stop
  If v_min ≤ v_advisory ≤ v_max → display recommended speed

  Fuel savings: 10-15% reduction in stops, 5-8% fuel improvement
```

### 10.6 Security — PKI & SCMS

```
Security Credential Management System (SCMS):

  ┌──────────┐     ┌──────────┐     ┌──────────┐
  │  Root CA  │────►│ Elector  │────►│Policy Gen│
  └──────────┘     └──────────┘     └──────────┘
       │                                  │
       ▼                                  ▼
  ┌──────────┐     ┌──────────┐     ┌──────────┐
  │Enrollment│────►│Pseudonym │────►│   CRL    │
  │    CA    │     │    CA    │     │Generator │
  └──────────┘     └──────────┘     └──────────┘
       │                │
       ▼                ▼
  ┌──────────────────────────────┐
  │      On-Board Equipment      │
  │  - Enrollment cert (long-term)│
  │  - Pseudonym certs (rotating) │
  │  - 20 certs/week, 3-year pool │
  └──────────────────────────────┘

BSM signing:
  1. Sign each BSM with current pseudonym certificate (ECDSA P-256)
  2. Rotate pseudonym every 5 minutes (unlinkability)
  3. Attach certificate or certificate digest
  4. Verification: ~3000 signatures/second per vehicle (all received BSMs)

Misbehavior detection:
  - Impossible position jumps (>50m between consecutive BSMs)
  - Speed inconsistent with acceleration
  - Position outside road network
  - Beacon frequency anomaly
  - Sybil attack detection (multiple fake identities)
```

---

## 11. Edge Computing for Vehicles

### 11.1 In-Vehicle Compute Platforms

| Platform | CPU | GPU/NPU | AI Performance | Power | Use Case |
|----------|-----|---------|---------------|-------|----------|
| NVIDIA Jetson Orin NX | 8-core A78AE | 1024 CUDA + 32 Tensor | 100 TOPS | 10-25W | Full ADAS, L2+ |
| Qualcomm SA8155P | 8-core Kryo 585 | Adreno 640 + Hexagon 698 | 8 TOPS | 8W | Cockpit + basic ADAS |
| NXP S32G274A | 4× A53 + 3× M7 | — | — | 5W | Vehicle gateway, service-oriented |
| Rockchip RK3588 | 4×A76 + 4×A55 | Mali G610 + 6 TOPS NPU | 6 TOPS | 5-8W | Cost-effective AI |
| RV1106 (Luckfox) | A7 + RISC-V | 1 TOP NPU | 1 TOPS | <1W | Smart camera edge |
| TI TDA4VM | 2×A72 + 6×C7x DSP | MMA + 8 TOPS | 8 TOPS | 5-20W | Vision analytics |

### 11.2 ML Inference Optimization at Edge

```
Model optimization pipeline:
  1. Train (cloud): PyTorch/TensorFlow full-precision (FP32)
  2. Prune: Remove <5% magnitude weights (30-50% sparsity)
  3. Quantize: FP32 → INT8 (4x smaller, 2-4x faster)
     - Post-training quantization (PTQ): calibrate with representative dataset
     - Quantization-aware training (QAT): fine-tune with fake quantization nodes
  4. Convert to runtime format:
     - NVIDIA: ONNX → TensorRT engine
     - Rockchip: ONNX → RKNN (rknn-toolkit2, mandatory INT8 for RV1106)
     - Qualcomm: ONNX → SNPE/QNN DLC
  5. Deploy with batching and multi-stream pipeline

YOLOv5s benchmark on RV1106 (1 TOP NPU):
  Input: 640×640 INT8
  Inference: ~25ms (40 FPS)
  Power: ~0.5W during inference
  Detectable classes: vehicle, pedestrian, cyclist, traffic sign

Accuracy impact of quantization:
  FP32 → INT8: typically <1% mAP loss with proper calibration
  FP32 → INT4: 2-5% mAP loss, acceptable for detection tasks
```

### 11.3 Video Analytics Pipeline

```
Multi-Camera Video Pipeline (CM5 + Luckfox architecture):

  Luckfox Pico Ultra (per camera):
    ┌──────────┐   ┌──────────┐   ┌──────────┐   ┌──────────┐
    │  MIPI    │──►│  ISP     │──►│ H.264/265│──►│  RTSP    │
    │  Sensor  │   │ (WDR,   │   │ Encoder  │   │  Server  │
    │ MIS5001  │   │  AWB,   │   │ (rkipc)  │   │  (rkipc) │
    │  5MP     │   │  3A)    │   │ 2Mbps    │   │          │
    └──────────┘   └──────────┘   └──────────┘   └──────────┘
                                        │              │
                          NPU inference │              │ RTSP stream
                          (motion/face) │              │
                                        ▼              ▼
  CM5 Central Controller:
    ┌──────────────────────────────────────────────────────────┐
    │                                                          │
    │  RTSP Pull ──► Decode ──► AI Inference ──► Event Logic  │
    │  (ffmpeg)      (hw)       (YOLOv5/RKNN)    (triggers)   │
    │                                                │         │
    │  Loop Record ◄──────────────────────────────── │         │
    │  (NVMe SSD, 2min segments, 7-day retention)    │         │
    │                                                │         │
    │  Event Clip ──► H.264 Encode ──► 4G Upload ◄──┘         │
    │  (±30s around event, ~5MB per clip)                      │
    │                                                          │
    └──────────────────────────────────────────────────────────┘
```

### 11.4 Bandwidth Optimization

```
Data budget per vehicle per day (4G, typical fleet):

  Continuous GPS (1 Hz): 86,400 points × ~100 bytes = 8.6 MB/day
  CAN data (10 Hz): 864,000 samples × ~50 bytes = 43 MB/day
  Events (~50/day): 50 × ~1 KB = 50 KB/day
  Video clips (10 events × 60s × 2Mbps): 150 MB/day
  Status/heartbeat: ~1 MB/day

  Total: ~200 MB/day (before optimization)

Optimization strategies:
  1. GPS decimation: 1 Hz → 0.1 Hz when parked, 0.2 Hz on straight road
     → 8.6 MB → 2 MB/day
  2. CAN data: only transmit changes (delta encoding) + batch compress
     → 43 MB → 5 MB/day (gzip ~90% compression on repetitive CAN data)
  3. Video: event-only upload (no continuous streaming)
     → 150 MB → only events actually requested for review
  4. Store-and-forward: buffer on local SSD, sync on WiFi when at depot
     → Cellular data: ~10 MB/day (only critical alerts over cellular)
```

### 11.5 OTA (Over-The-Air) Updates

```
A/B Partition Scheme:
  ┌───────────────────────────────────┐
  │          Boot Partition           │
  │  ┌──────────┐  ┌──────────┐      │
  │  │ Slot A   │  │ Slot B   │      │
  │  │(active)  │  │(standby) │      │
  │  │ bootldr  │  │ bootldr  │      │
  │  │ kernel   │  │ kernel   │      │
  │  │ rootfs   │  │ rootfs   │      │
  │  └──────────┘  └──────────┘      │
  │  ┌───────────────────────┐       │
  │  │   Data Partition      │       │
  │  │   (preserved across   │       │
  │  │    updates)           │       │
  │  └───────────────────────┘       │
  └───────────────────────────────────┘

Update process:
  1. Server → device: new firmware manifest (version, checksum, size)
  2. Device downloads update to inactive slot (background, resumable)
  3. Verify integrity: SHA-256 hash + signature verification (RSA-2048/ECDSA)
  4. Atomic switch: update boot flag to new slot
  5. Reboot into new slot
  6. Health check: if boot fails 3x → automatic rollback to previous slot
  7. Report status to server

Delta updates (reduce bandwidth):
  bsdiff/bspatch or Google Archive Patcher
  Full image: 500 MB → Delta: 20-50 MB (90-96% reduction)
```

---

## 12. Data Pipeline — Device to Cloud

### 12.1 Architecture

```
┌────────────┐   MQTT/CoAP   ┌────────────┐   ┌────────────┐   ┌────────────┐
│  Vehicle    │──────────────►│  Message    │──►│  Stream    │──►│ Time-Series│
│  Device     │    4G/WiFi    │  Broker     │   │ Processing │   │    DB      │
│  (CM5)      │               │  (EMQX/    │   │ (Kafka/   │   │(InfluxDB/  │
│             │               │  Mosquitto)│   │  Flink)   │   │TimescaleDB)│
└────────────┘               └────────────┘   └─────┬──────┘   └─────┬──────┘
                                                      │               │
                                                      ▼               ▼
                                               ┌────────────┐  ┌────────────┐
                                               │   Rules    │  │  REST API  │
                                               │   Engine   │  │ + WebSocket│
                                               │  (alerts)  │  │ (dashboard)│
                                               └────────────┘  └────────────┘

Protocol comparison:
  MQTT: TCP-based, pub/sub, QoS 0/1/2, persistent sessions, LWT
    - Best for: reliable telemetry, bidirectional commands
    - Overhead: 2-byte minimum header
    - Port: 1883 (plain), 8883 (TLS)

  CoAP: UDP-based, request/response, observe pattern
    - Best for: constrained devices, NB-IoT
    - Overhead: 4-byte header
    - Port: 5683 (plain), 5684 (DTLS)
```

### 12.2 Data Volume Estimation

```
Per vehicle per day:
  GPS (1 Hz, 8h driving): 28,800 records × 80 bytes = 2.3 MB
  CAN (10 Hz, 8h): 288,000 records × 32 bytes = 9.2 MB
  IMU (50 Hz, 8h): 1,440,000 records × 24 bytes = 34.6 MB
  Events: ~50 records × 1 KB = 50 KB
  Video metadata: ~500 KB

  Raw total: ~47 MB/day/vehicle

For a 10-vehicle fleet:
  Daily: 470 MB
  Monthly: ~14 GB
  Annually: ~170 GB

With compression (gzip ~80% on structured data):
  Daily per vehicle: ~10 MB
  Monthly 10 vehicles: ~3 GB
```

### 12.3 Time-Series Database Selection

| Database | Compression | Write Speed | Query | Best For |
|----------|-------------|-------------|-------|----------|
| InfluxDB | 3-10x | 300K pts/s | InfluxQL/Flux | Small-medium fleets |
| TimescaleDB | 10-20x | 100K pts/s | SQL (PostgreSQL) | Complex queries, joins |
| QuestDB | 5-15x | 1M+ pts/s | SQL | High ingestion rate |
| Apache IoTDB | 10-30x | 500K pts/s | SQL-like | IoT-specific, tree schema |

### 12.4 Data Normalization

```
Challenge: Different vehicles send different data formats

Kia K2500 (OBD-II PID 0x0C):
  RPM = ((A × 256) + B) / 4

Isuzu NPR (J1939 SPN 190):
  RPM = (byte5 × 256 + byte4) × 0.125

Normalized schema:
{
  "vehicle_id": "KIA-K2500-2020",
  "timestamp": "2026-03-27T14:30:00.000Z",
  "engine": {
    "rpm": 1726,           // Always in RPM (float)
    "coolant_temp": 92,    // Always in °C
    "oil_pressure": 350,   // Always in kPa
    "load": 45.2,          // Always in %
    "fuel_rate": 12.5      // Always in L/h
  },
  "vehicle": {
    "speed": 62.5,         // Always in km/h
    "odometer": 45230,     // Always in km
    "fuel_level": 67.5     // Always in %
  },
  "source_protocol": "obd2",  // or "j1939"
  "raw": "410C1AF8"           // Original hex for audit
}
```

### 12.5 Store-and-Forward

```
Local buffer architecture (on NVMe SSD):

  ┌─────────────────────────────────────────┐
  │  SQLite Ring Buffer (on NVMe)           │
  │                                         │
  │  ┌──────────────────────────────────┐   │
  │  │ telemetry table:                 │   │
  │  │   id (auto), timestamp, topic,   │   │
  │  │   payload (BLOB), sent (BOOL)    │   │
  │  │   Index on (sent, timestamp)     │   │
  │  └──────────────────────────────────┘   │
  │                                         │
  │  Max size: 1 GB → ~10 days buffer       │
  │  Cleanup: DELETE WHERE sent=1           │
  │           AND timestamp < now()-7days   │
  └─────────────────────────────────────────┘

Sync logic:
  while True:
    if cellular_connected:
      batch = SELECT * FROM telemetry
              WHERE sent=0
              ORDER BY timestamp
              LIMIT 1000
      if mqtt_publish_batch(batch):
        UPDATE telemetry SET sent=1
               WHERE id IN (batch_ids)
    sleep(1)
```

---

## 13. Dashcam Systems

### 13.1 Multi-Camera Architecture

```
6-Camera System (User's Fleet Design):

  ┌─────────────────────────────────────────────────────┐
  │                    Vehicle Top View                  │
  │                                                     │
  │           ┌─────────┐                               │
  │           │ Front   │  Luckfox Pico Ultra (RTSP)   │
  │           │ (AI cam)│  5MP, WDR, NPU               │
  │           └────┬────┘                               │
  │                │                                    │
  │  ┌──────┐     │     ┌──────┐                       │
  │  │Left  │     │     │Right │  AHD 1080P IP68       │
  │  │Side  │     │     │Side  │  IR night vision      │
  │  └──┬───┘     │     └──┬───┘                       │
  │     │         │        │                            │
  │     │    ┌────┴────┐   │                            │
  │     │    │ Cabin   │   │   AHD 1080P (driver-facing)│
  │     │    │(driver) │   │   IR illumination          │
  │     │    └────┬────┘   │                            │
  │     │         │        │                            │
  │  ┌──┴───┐     │     ┌──┴───┐                       │
  │  │Left  │     │     │Right │  AHD 1080P IP68       │
  │  │Rear  │     │     │Rear  │                       │
  │  └──────┘     │     └──────┘                       │
  │               │                                    │
  │           ┌───┴─────┐                              │
  │           │ Rear    │  Luckfox Pico Ultra (RTSP)   │
  │           │ (AI cam)│  5MP, WDR, NPU               │
  │           └─────────┘                              │
  │                                                     │
  │  CM5 Central: USB AHD capture (4ch) + 2× RTSP pull │
  └─────────────────────────────────────────────────────┘
```

### 13.2 Video Encoding Optimization

```
H.264 vs H.265 comparison:
  ┌─────────────────┬──────────┬──────────┐
  │ Feature         │  H.264   │  H.265   │
  ├─────────────────┼──────────┼──────────┤
  │ Block size      │ 16×16    │ 64×64    │
  │ Intra modes     │ 9        │ 35       │
  │ Motion comp     │ 1/4 pel  │ 1/4 pel  │
  │ Transform       │ 4×4, 8×8 │ 4-32     │
  │ Deblocking      │ Yes      │ Yes+SAO  │
  │ Encode complex  │ 1×       │ 2-10×    │
  │ Bitrate savings │ Baseline │ 30-50%   │
  └─────────────────┴──────────┴──────────┘

Recommended settings for dashcam:
  Codec: H.265 (hardware encoder on RK3588/RV1106)
  Resolution: 1920×1080 (front/rear), 1280×720 (side/cabin)
  Frame rate: 30 fps (front/rear), 15 fps (side/cabin)
  Bitrate: 2-4 Mbps CBR (front/rear), 1-2 Mbps (side/cabin)
  GOP: 2 seconds (60 frames at 30fps) — fast seek for event clips
  Profile: Main (H.265)

Storage calculation (6 cameras):
  Total bitrate: 2×3 + 4×1.5 = 12 Mbps
  Per hour: 12 × 3600 / 8 = 5.4 GB/hour
  Per 8h shift: 43.2 GB
  256 GB NVMe: ~47 hours = ~5.8 working days
  Loop recording: oldest segments overwritten (FIFO)
```

### 13.3 Event-Triggered Recording

```
Event trigger sources:
  1. IMU: harsh braking/acceleration/cornering (Section 6.1 thresholds)
  2. CAN: DTC stored, ABS activation, airbag deployment
  3. NPU: object detection (near-miss with pedestrian/vehicle)
  4. Driver: panic button press
  5. Remote: server-triggered (fleet manager request)
  6. Geofence: entering/leaving designated zone

Event clip format:
  Pre-event buffer: 30 seconds (in RAM ring buffer)
  Post-event recording: 30 seconds
  Total clip: 60 seconds, all cameras
  Metadata: timestamp, GPS, speed, G-forces, trigger type
  File format: MP4 container, H.265 video, metadata track
  Protected from loop overwrite until uploaded or manually deleted
```

### 13.4 Night Vision & Image Quality

```
Sony STARVIS sensor technology:
  - Back-illuminated (BSI) CMOS
  - Sensitivity: 2000 mV or more (per 1 µm² at 706 cd/m²)
  - SNR1s: 0.005 lux (B/W), 0.01 lux (color)
  - Used in: IMX291, IMX307, IMX327, IMX462 (STARVIS 2)

WDR (Wide Dynamic Range) implementation:
  Method 1 — DOL (Digital Overlap):
    - Capture long + short exposure frames
    - Combine: output = f(long_exp, short_exp)
    - HDR ratio: typically 100-120 dB (vs 60-70 dB SDR)

  Method 2 — ISP-based (RV1106 rkipc):
    - Single exposure + ISP tone mapping
    - Local contrast enhancement
    - Less effective but lower latency/power

IR illumination (for cabin camera):
  - 850nm LEDs: visible faint red glow, better sensor response
  - 940nm LEDs: invisible to human eye, slightly lower sensitivity
  - Power: 2-4W typical for cabin illumination
  - Coverage: 1-2m range sufficient for cabin
  - Day/night switch: photoresistor triggers IR cut filter removal
```

### 13.5 Evidence-Grade Recording

```
Chain of custody requirements:
  1. Tamper detection:
     - File hash (SHA-256) computed at write time
     - Hash stored in separate, signed metadata file
     - Any modification detectable by hash mismatch

  2. Timestamp authentication:
     - GPS-synchronized time (UTC, ±1ms accuracy)
     - Embedded in video metadata track and filename
     - NTP fallback when GPS unavailable

  3. Watermarking:
     - Vehicle ID + timestamp overlay burned into video
     - Semi-transparent, corner-positioned
     - Cannot be removed without visible artifacts

  4. Integrity chain:
     - Sequential segment numbering (gaps indicate tampering)
     - Cross-reference CAN data timestamps with video timestamps
     - Export in read-only format with verification tool

  5. Storage:
     - Original files: never modified after write
     - Write-once filesystem or append-only log
     - Encryption at rest: AES-256-GCM with device-specific key
```

---

## 14. Applied to User's Fleet

### 14.1 IPCBOX-CM5 Architecture — User's Build

```
┌──────────────────────────────────────────────────────────────┐
│                    IPCBOX-CM5 Telematics Unit                 │
│                                                              │
│  ┌─────────────┐   ┌──────────────┐   ┌──────────────────┐  │
│  │ CM5 Lite    │   │ SIM7600G-H   │   │  CAN Terminal    │  │
│  │ 4GB RAM     │   │ M.2 B-Key    │   │  (built-in)      │  │
│  │ RK3588S     │   │              │   │  MCP251xFD +     │  │
│  │ 4×A76+4×A55 │   │ 4G Cat-4:    │   │  transceiver     │  │
│  │ 6 TOPS NPU  │   │  DL 150Mbps  │   │                  │  │
│  │             │   │  UL 50Mbps   │   │  500kbps (Kia)   │  │
│  │ Boot: 32GB  │   │              │   │  250kbps (Isuzu) │  │
│  │  SD PRO End │   │ GNSS:        │   │                  │  │
│  │             │   │  GPS/GLONASS │   │  OBD-II DLC      │  │
│  │ Data: 256GB │   │  BeiDou/     │   │  ──► CAN_H/CAN_L │  │
│  │  NVMe SSD   │   │  Galileo     │   │                  │  │
│  └──────┬──────┘   └──────┬───────┘   └────────┬─────────┘  │
│         │                 │                      │            │
│  ┌──────┴─────────────────┴──────────────────────┴─────────┐ │
│  │                    Linux (RPi OS)                        │ │
│  │  ┌──────────┐ ┌──────────┐ ┌──────────┐ ┌────────────┐ │ │
│  │  │python-can│ │  gpsd    │ │  ffmpeg  │ │   MQTT     │ │ │
│  │  │can-j1939 │ │+ DR fuse│ │ recorder │ │  client    │ │ │
│  │  │auto-     │ │  IMU     │ │ 6-ch     │ │  + local   │ │ │
│  │  │detect    │ │  Kalman  │ │ segment  │ │  SQLite    │ │ │
│  │  └──────────┘ └──────────┘ └──────────┘ └────────────┘ │ │
│  │  ┌──────────┐ ┌──────────┐ ┌──────────┐ ┌────────────┐ │ │
│  │  │Watchdog  │ │ Power    │ │Tailscale │ │ mediamtx   │ │ │
│  │  │systemd   │ │ monitor  │ │  VPN     │ │ RTSP relay │ │ │
│  │  │auto-heal │ │ shutdown │ │ remote   │ │ Luckfox→CM5│ │ │
│  │  └──────────┘ └──────────┘ └──────────┘ └────────────┘ │ │
│  └─────────────────────────────────────────────────────────┘ │
│                                                              │
│  Power: 7-36V DC (works 12V Kia + 24V Isuzu)               │
│  IMU: ROS 10DOF (ICM20948) or Waveshare budget             │
└──────────────────────────────────────────────────────────────┘
```

### 14.2 Vehicle-Specific CAN Configuration

```python
# Auto-detect vehicle and configure CAN
import can
import j1939

VEHICLE_PROFILES = {
    'kia_k2500': {
        'protocol': 'obd2',
        'can_id_bits': 11,
        'bitrate': 500000,
        'tx_id': 0x7DF,           # Functional request (broadcast)
        'rx_id_range': (0x7E8, 0x7EF),
        'pids': {
            'rpm':        {'mode': 0x01, 'pid': 0x0C, 'formula': lambda a,b: ((a*256)+b)/4},
            'speed':      {'mode': 0x01, 'pid': 0x0D, 'formula': lambda a: a},
            'coolant':    {'mode': 0x01, 'pid': 0x05, 'formula': lambda a: a-40},
            'fuel_level': {'mode': 0x01, 'pid': 0x2F, 'formula': lambda a: a*100/255},
            'fuel_rate':  {'mode': 0x01, 'pid': 0x5E, 'formula': lambda a,b: ((a*256)+b)/20},
            'load':       {'mode': 0x01, 'pid': 0x04, 'formula': lambda a: a*100/255},
            'throttle':   {'mode': 0x01, 'pid': 0x11, 'formula': lambda a: a*100/255},
            'voltage':    {'mode': 0x01, 'pid': 0x42, 'formula': lambda a,b: ((a*256)+b)/1000},
        },
        'gateway_bypass': True,  # 2018/2020 models may need ICU bypass
    },
    'isuzu_nhr_npr': {
        'protocol': 'j1939',
        'can_id_bits': 29,
        'bitrate': 250000,
        'listen_pgns': {
            61444: {'name': 'EEC1',  'spns': {190: 'rpm'}},       # Engine Speed
            65265: {'name': 'CCVS',  'spns': {84: 'speed'}},      # Vehicle Speed
            65262: {'name': 'ET1',   'spns': {110: 'coolant'}},    # Coolant Temp
            65266: {'name': 'LFE',   'spns': {183: 'fuel_rate'}},  # Fuel Rate
            65263: {'name': 'EFL/P', 'spns': {100: 'oil_press'}},  # Oil Pressure
            65271: {'name': 'VEP',   'spns': {168: 'voltage'}},    # Battery Voltage
            65256: {'name': 'VD',    'spns': {245: 'odometer'}},   # Total Distance
            65253: {'name': 'EH',    'spns': {247: 'eng_hours'}},  # Engine Hours
        },
        'connector': '16pin_to_9pin_deutsch',  # Adapter required
    }
}

def auto_detect_vehicle(bus):
    """Try OBD-II first, fall back to J1939"""
    # Try 500kbps 11-bit OBD-II query
    bus.set_bitrate(500000)
    msg = can.Message(arbitration_id=0x7DF,
                      data=[0x02, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00])
    bus.send(msg)
    response = bus.recv(timeout=2.0)
    if response and 0x7E8 <= response.arbitration_id <= 0x7EF:
        return 'kia_k2500'

    # Try 250kbps 29-bit J1939 listen
    bus.set_bitrate(250000)
    for _ in range(100):
        msg = bus.recv(timeout=0.1)
        if msg and msg.is_extended_id:
            pgn = (msg.arbitration_id >> 8) & 0x3FFFF
            if pgn in [61444, 65265]:  # EEC1 or CCVS
                return 'isuzu_nhr_npr'

    return None
```

### 14.3 RV1106 Luckfox Camera Integration

```
Current working setup:
  - RTSP: rtsp://192.168.1.200/live/0 (via rkipc)
  - Resolution: 2592×1944 @30fps (5MP MIS5001)
  - Encoding: H.264 Main Profile, ~2-4 Mbps
  - ISP: WDR enabled, AWB auto, 3A (AE/AF/AWB)
  - NPU: 1 TOP, int8 quantization mandatory (RKNN)

Integration with CM5:
  1. CM5 pulls RTSP via ffmpeg/mediamtx
  2. Loop recording: ffmpeg -i rtsp://... -c copy -f segment -segment_time 120 /nvme/cam1/%d.mp4
  3. Event: extract ±30s clip from segments
  4. AI: decode keyframes → NPU inference → event detection
  5. Upload: event clips → dashcam.dimjack.com via 4G

Boot script critical notes (/oem/usr/bin/RkLunch.sh):
  - MUST preserve rcS() function and SSH initialization
  - Network config (static IP) goes BEFORE rkipc launch
  - rkipc needs LD_LIBRARY_PATH=/oem/usr/lib
  - Modifying boot.sh incorrectly → device bricks (no serial recovery if SSH lost)
```

### 14.4 Power Management for Fleet

```
12V System (Kia K2500):
  OBD Pin 16: +12V battery (always on)
  IPCBOX: 7-36V input, built-in buck converter
  Ignition detect: GPIO or CAN (engine RPM > 0)

  Power states:
    Driving: Full power (~5W CM5 + 2W cameras + 2W modem = ~9W)
    Parked (engine off):
      - 30s: finalize current recording segment
      - 60s: sync critical data over 4G
      - 120s: if no restart → enter low-power
    Low-power: CM5 suspend, modem periodic wake (every 5min for GPS + status)
    Deep sleep: accelerometer wake only (vibration/tilt = theft attempt)

24V System (Isuzu NHR/NPR):
  Same logic, IPCBOX handles 24V natively
  Note: cranking dip less severe on 24V systems (rarely below 18V)

Safe shutdown sequence:
  1. IGN OFF detected
  2. Flush all buffers to NVMe
  3. Close CAN interface cleanly
  4. Send final MQTT status message
  5. Sync filesystem (fsync)
  6. Initiate CM5 shutdown
  7. Supercap/battery backup maintains power for 30-60s
```

### 14.5 HK Fleet Regulations

```
Hong Kong Transport Department requirements:
  - Vehicle tracking: not mandatory for private fleet, but recommended
  - Dashcam: no specific regulation, admissible as evidence in court
  - GPS tracking of employees: PDPO compliance required
    → Inform drivers of tracking
    → Data used only for stated purpose
    → Reasonable retention period (recommend 90 days)
  - Commercial vehicle inspection: Annual for goods vehicles
  - Speed limits: 50 km/h urban, 70 km/h expressway (configurable geofence alerts)
  - Tachograph: not required for light goods vehicles (Kia K2500)
  - Heavy goods (Isuzu NPR): may require rest period monitoring

SIM card for IoT (HK):
  - CMHK IoT plan: ~HKD $30-50/month, 1-3GB data
  - 3HK M2M: similar pricing
  - CSL IoT: enterprise plans available
  - Recommend: CMHK for best mainland roaming (cross-border deliveries)

Insurance considerations:
  - Dashcam footage: speeds up claims processing
  - Telematics data: potential discount with progressive insurers
  - Driver scoring: internal use for fleet safety KPIs
  - No mandatory UBI in HK currently, but market moving toward it
```

### 14.6 IMU Sensor Fusion for Dead Reckoning

```
User's IMU options:
  Budget: Waveshare 10DOF ICM20948 (~¥35)
    - 9-axis: 3-axis accel + 3-axis gyro + 3-axis magnetometer
    - Accel: ±16g, 16-bit, 4.5 kHz ODR
    - Gyro: ±2000°/s, 16-bit, 9 kHz ODR
    - Mag: AK09916 ±4900µT
    - Interface: I2C/SPI

  Premium: ROS IMU with built-in Kalman filter (~¥167)
    - Built-in EKF, anti-drift
    - Euler angles output directly (no raw sensor fusion needed)
    - UART output at 100Hz
    - Better for tunnel dead reckoning

Dead reckoning implementation:
  Input: IMU (heading rate) + CAN (vehicle speed SPN 84 or PID 0x0D)

  Prediction (50Hz):
    heading(t) = heading(t-1) + gyro_z × Δt    # Integrate yaw rate
    dx = speed × cos(heading) × Δt
    dy = speed × sin(heading) × Δt
    lat += dy / 111320                           # meters to degrees
    lon += dx / (111320 × cos(lat))

  GPS available → reset DR, update Kalman state
  GPS lost (tunnel) → pure DR for up to 2-3 km (~2% drift)
  GPS recovered → smooth transition back (weighted average over 5s)

  Drift sources and mitigation:
    Gyro bias: ±0.5°/s → calibrate at rest (10s average)
    Scale factor: 1-2% → calibrate against GPS on straight road
    Temperature: significant → ICM20948 has built-in temp sensor for compensation
    Vibration: high in trucks → low-pass filter < 5Hz for navigation
```

---

## Appendix A: Protocol Quick Reference

```
CAN 2.0A Frame: SOF(1) + ID(11) + RTR(1) + IDE(1) + r0(1) + DLC(4) + Data(0-64) + CRC(16) + ACK(2) + EOF(7) + IFS(3)
CAN 2.0B Frame: SOF(1) + ID(11) + SRR(1) + IDE(1) + ID_ext(18) + RTR(1) + r1(1) + r0(1) + DLC(4) + Data(0-64) + CRC(16) + ACK(2) + EOF(7) + IFS(3)
CAN FD Frame: SOF(1) + ID(11) + RRS(1) + IDE(1) + FDF(1) + BRS(1) + ESI(1) + DLC(4) + Data(0-512) + StuffCnt(4) + CRC(17/21+1) + ACK(2) + EOF(7) + IFS(3)

OBD-II CAN Request:  [7DF]#[02][01][PID][00][00][00][00][00]
OBD-II CAN Response: [7E8]#[04][41][PID][A][B][00][00][00]

J1939 CAN ID: [PPP][R][PF][PS][SA] (29-bit: 3+1+8+8+8+1=29)
```

## Appendix B: Common Formulas

```
Haversine Distance:
  a = sin²(Δφ/2) + cos(φ₁)cos(φ₂)sin²(Δλ/2)
  d = 2R × atan2(√a, √(1-a))

CAN Baud Rate:
  BR = f_osc / (BRP × (1 + PROP + PS1 + PS2))

OBD RPM:
  RPM = (256A + B) / 4

J1939 RPM:
  RPM = (256×byte5 + byte4) × 0.125

Fuel Consumption (trip):
  L/100km = (fuel_rate_avg × drive_time_hours) / (distance_km / 100)

Driver Score (exponential decay):
  S(t) = 100 - Σᵢ P₀ᵢ × e^(-λ×tᵢ)

TTC (Time To Collision):
  TTC = -Range / RangeRate = -R / Ṙ

PERCLOS (drowsiness):
  PERCLOS = time_eyes_closed / window_duration

EAR (Eye Aspect Ratio):
  EAR = (‖p2-p6‖ + ‖p3-p5‖) / (2×‖p1-p4‖)

ASIL = f(Severity, Exposure, Controllability)

GLM Premium:
  Premium = Base × exp(Σ βᵢxᵢ)

Dead Reckoning:
  lat += (speed × cos(heading) × Δt) / 111320
  lon += (speed × sin(heading) × Δt) / (111320 × cos(lat))
```

## Appendix C: Tool & Library Reference

```
CAN Tools:
  python-can: pip install python-can (SocketCAN, PCAN, ELM327)
  can-j1939: pip install can-j1939 (J1939 transport + address claiming)
  can-isotp: pip install can-isotp (ISO-TP for multi-frame OBD)
  can-utils: candump, cansend, cansniffer, canplayer (Linux)
  SavvyCAN: GUI CAN analyzer (reverse engineering)

GNSS:
  gpsd: GPS daemon (NMEA → JSON API)
  pyproj: coordinate transformations
  geopy: geocoding + distance calculations

Video:
  ffmpeg: recording, transcoding, segmenting
  mediamtx: RTSP/RTMP/HLS relay server
  rkipc: Rockchip ISP camera daemon (Luckfox)
  GStreamer: pipeline-based multimedia framework

ML/AI:
  rknn-toolkit2: ONNX → RKNN model conversion (Rockchip NPU)
  TensorRT: NVIDIA inference optimization
  ONNX Runtime: cross-platform inference
  OpenCV: image processing + DNN module

IoT/Cloud:
  paho-mqtt: MQTT client (Python)
  EMQX: MQTT broker (handles millions of connections)
  InfluxDB: time-series database
  Grafana: dashboarding + alerting
```
