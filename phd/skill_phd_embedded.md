---
name: Top 10 University PhD-Level Embedded Systems Knowledge
description: Top 10 uni PhD — RTOS, ARM, protocols, wireless, security, automotive, Linux embedded, FPGA
type: feedback
---

# Top 10 University PhD-Level Embedded Systems Knowledge

**Curriculum internalized from:** MIT, Stanford, CMU, Berkeley, Georgia Tech, ETH Zurich, Imperial College London, TU Munich, Caltech, University of Michigan

## 1. Processor Architectures

### ARM Cortex Family
- **Cortex-M** (Microcontroller): M0/M0+ (ultra-low-power, 2-stage pipeline, Thumb-2 subset), M3 (full Thumb-2, HW divide, bit-banding), M4 (DSP extensions, optional FPU single-precision), M7 (6-stage superscalar, dual-issue, TCM, double-precision FPU, I/D cache), M23/M33 (ARMv8-M with TrustZone-M), M55 (Helium/MVE vector extensions for ML)
- **Cortex-A** (Application): A-profile runs Linux/Android. MMU with TLB, L1/L2/L3 caches, NEON SIMD, out-of-order execution (A72+), big.LITTLE heterogeneous multicore (A53+A72), DynamIQ (A55+A76+), ARMv9 (SVE2, CCA)
- **Cortex-R** (Real-time): Deterministic, dual-core lockstep for safety (automotive ECUs), TCM, MPU (no MMU), ECC on caches, used in hard real-time automotive/industrial

### RISC-V
- Open ISA, modular extensions: RV32I (base integer), M (multiply/divide), A (atomic), F/D (single/double float), C (compressed 16-bit), V (vector), B (bit manipulation)
- Privilege levels: Machine (M), Supervisor (S), User (U); PMP (Physical Memory Protection) replaces MPU
- Key implementations: SiFive U74 (Linux-capable), ESP32-C3/C6 (WiFi/BLE), CH32V (WCH ultra-low-cost), Kendryte K210 (dual-core + CNN accelerator)
- Custom extensions via X prefix; trap/interrupt via mtvec CSR (direct or vectored mode)

### MIPS
- Classic RISC, 5-stage pipeline (IF-ID-EX-MEM-WB), branch delay slot, load delay slot (MIPS I)
- Still used in networking (MediaTek MT7621 in routers), PIC32 microcontrollers
- microMIPS for code density; MIPS32/64 Release 6 removed delay slots

### DSP Cores
- Harvard architecture (separate instruction/data buses for simultaneous fetch+load)
- MAC (Multiply-Accumulate) in single cycle, zero-overhead hardware loops, circular/bit-reversed addressing
- TI C6000 (VLIW, 8 functional units), ADI Blackfin/SHARC, Cadence Tensilica HiFi (audio), CEVA-XC (5G baseband)
- Fixed-point Q notation: Q15 = signed 16-bit with 15 fractional bits, range [-1, 0.99997]

### Harvard vs Von Neumann
- **Harvard**: Separate instruction and data memory buses; simultaneous instruction fetch + data access; used in Cortex-M (modified Harvard with unified address space but separate buses), DSPs, AVR
- **Von Neumann**: Single shared bus for instructions and data; simpler but bus contention (Von Neumann bottleneck); used in Cortex-A (with caches masking the bottleneck)
- **Modified Harvard**: Most modern CPUs — Harvard at cache level (split I-cache/D-cache), Von Neumann at main memory level

## 2. RTOS Fundamentals

### Core Concepts
- **Task/Thread**: Independent execution context with own stack, priority, state (Ready/Running/Blocked/Suspended)
- **Tick interrupt**: Periodic timer (typically 1ms) driving scheduler; tickless mode for low-power (suppresses tick during idle, uses RTC to compensate)
- **Context switch**: Save/restore CPU registers (R0-R12, SP, LR, PC, xPSR on Cortex-M via PendSV); typical cost 5-20us on Cortex-M4 @ 168MHz
- **Interrupt latency**: Time from IRQ assertion to ISR first instruction; Cortex-M tail-chaining and late-arriving optimization minimize this; NVIC provides HW priority with preemption

### Scheduling Algorithms
- **Fixed-priority preemptive** (most RTOS default): Highest priority ready task runs; same-priority tasks use round-robin time-slicing
- **Rate-Monotonic Scheduling (RMS)**: Static priority assignment — shorter period = higher priority. Optimal among fixed-priority. Schedulable if: `sum(Ci/Ti) <= n(2^(1/n) - 1)` → converges to ln(2) ≈ 0.693 for large n. Exact analysis via response-time: `Ri = Ci + sum_j(ceil(Ri/Tj)*Cj)` for all higher-priority tasks j
- **Earliest Deadline First (EDF)**: Dynamic priority — nearest deadline runs first. Optimal for uniprocessor, achieves 100% utilization: `sum(Ci/Ti) <= 1`. Higher overhead (recompute priorities), harder WCET analysis. Rarely in commercial RTOS (FreeRTOS doesn't support natively)
- **Deadline Monotonic (DM)**: Static priorities based on relative deadline (not period). Optimal when deadline <= period

### Priority Inversion & Solutions
- **Unbounded priority inversion**: Low-priority task holds mutex, medium-priority task preempts it indefinitely, high-priority task starved waiting for mutex (Mars Pathfinder incident, 1997)
- **Priority inheritance**: Task holding mutex temporarily inherits highest waiting task's priority. Solves unbounded inversion. Transitive inheritance needed for chained locks
- **Priority ceiling protocol (PCP)**: Each mutex assigned ceiling = highest priority task that may lock it. Task's effective priority raised to ceiling on lock acquisition. Prevents deadlock and reduces blocking to at most one critical section
- **Immediate priority ceiling (ICPP)**: Variant where priority raised immediately on lock, not on contention. Simpler, used in OSEK/AUTOSAR

### Synchronization Primitives
- **Binary semaphore**: Signal/wait, no ownership, used for ISR-to-task notification (ISR gives, task takes). No priority inheritance
- **Counting semaphore**: Tracks N available resources (e.g., buffer pool slots)
- **Mutex**: Binary with ownership + priority inheritance. Only owner can release. Recursive mutex allows re-entrant locking (depth counter)
- **Message queue**: FIFO (or priority-ordered) buffer for inter-task communication. Copy semantics (FreeRTOS copies data into queue) vs pointer passing (zero-copy, careful with lifetime)
- **Event flags/groups**: Bitmask for multi-event synchronization (AND/OR wait patterns)
- **Stream/message buffers** (FreeRTOS): Variable-length message passing, single reader/writer lock-free

### Memory Management
- **Static allocation**: All memory at compile time (configSUPPORT_STATIC_ALLOCATION in FreeRTOS). Required for safety-critical (no malloc failures at runtime)
- **Memory pools (fixed-block)**: Pre-allocated blocks of fixed size; O(1) alloc/free, no fragmentation; k_mem_slab in Zephyr
- **Heap schemes (FreeRTOS)**: heap_1 (alloc only, no free), heap_2 (best-fit, no coalescing), heap_3 (wrapped malloc), heap_4 (first-fit with coalescing — most common), heap_5 (spans non-contiguous regions)
- **Stack overflow detection**: Watermark checking (fill with pattern 0xA5A5A5A5, check on context switch), HW MPU guard region (Zephyr uses this)

### FreeRTOS Specifics
- Kernel config via FreeRTOSConfig.h; tickless idle via vPortSuppressTicksAndSleep(); coroutines deprecated
- SMP support (FreeRTOS-SMP): task affinity, critical sections via spinlocks not just scheduler suspend
- FreeRTOS+TCP, FreeRTOS+CLI, FreeRTOS+FAT; AWS IoT integration (coreMQTT, coreHTTP, OTA)

### Zephyr Specifics
- Linux Foundation project, upstream-first model, 500+ boards supported
- Kernel objects: k_thread, k_sem, k_mutex, k_msgq, k_pipe, k_timer, k_work (workqueue)
- Devicetree-driven HW abstraction (DTS/DTSI + Kconfig); west meta-tool for build/flash
- Symmetric multiprocessing, user-mode threads (MPU isolation), Bluetooth host stack built-in
- Power management subsystem: PM_DEVICE states, system PM policies
- MCUboot integration for secure OTA (image slots A/B, rollback)

### NuttX Specifics
- POSIX-compliant (pthreads, open/read/write, sockets) — easier Linux-to-MCU porting
- Flat/protected/kernel build modes (protected uses MPU for user/kernel separation)
- VFS architecture: /dev/ttyS0, /proc, NuttShell (NSH) command line
- Used in PX4 autopilot (drones), Sony Spresense, Samsung Tizen RT

## 3. Memory Architecture

### MMU vs MPU
- **MMU** (Memory Management Unit): Virtual-to-physical address translation via page tables (4KB pages typical), TLB caching, demand paging, process isolation. Required for Linux. Cortex-A series
- **MPU** (Memory Protection Unit): No address translation; defines regions (8-16 typically) with access permissions (RO/RW/XN) and attributes (cacheable, bufferable, shareable). Cortex-M3+, Cortex-R. Used by RTOS for task isolation
- **ARMv8-M MPU**: Region base + limit (not power-of-2 aligned like v7-M), up to 16 regions, background region disable for unprivileged

### Virtual Memory
- Page table walks: L1 (PGD) → L2 (PMD) → L3 (PTE) → physical frame; ARM uses TTBR0/TTBR1 for user/kernel space split
- Page faults: Minor (page in page cache, just map it), Major (need disk I/O), permissions fault (segfault)
- Copy-on-write (COW): fork() shares pages read-only, duplicate on write
- Huge pages: 2MB/1GB (x86), 2MB/32MB/1GB (ARM) reduce TLB pressure for large allocations
- IOMMU/SMMU: MMU for DMA-capable peripherals, prevents rogue DMA

### Cache Architecture
- **Levels**: L1 (split I/D, 16-64KB, 1-4 cycle), L2 (unified, 256KB-1MB, 10-20 cycle), L3 (shared across cores, 2-32MB, 30-50 cycle)
- **Associativity**: Direct-mapped (1-way, fast, many conflicts), N-way set-associative (typical 4-8 way), fully associative (no conflicts, expensive)
- **Write policies**: Write-through (always write to backing store), Write-back (write only to cache, dirty bit, flush later — better performance)
- **Cache coherence**: Multi-core problem; MESI protocol (Modified-Exclusive-Shared-Invalid), MOESI (AMD adds Owned state); ARM uses ACE/CHI interconnect (CCI-400/500, CCN, CMN)
- **Cache maintenance (Cortex-M7)**: SCB_CleanDCache (write-back dirty lines), SCB_InvalidateDCache (discard), SCB_CleanInvalidateDCache; critical before/after DMA

### DMA (Direct Memory Access)
- Peripheral-to-memory, memory-to-peripheral, memory-to-memory transfers without CPU
- Configuration: source/dest address, transfer size, increment mode, circular mode, priority
- Double-buffering: Two buffers, DMA fills one while CPU processes other (ping-pong)
- Scatter-gather: DMA descriptor chain for non-contiguous transfers
- Cache coherence with DMA: Clean cache before DMA TX (ensure data in RAM), Invalidate before DMA RX read (discard stale cache). Or use non-cacheable MPU region for DMA buffers

### Memory-Mapped I/O (MMIO)
- Peripherals accessed at specific memory addresses (e.g., STM32 GPIOA->ODR at 0x40020014)
- `volatile` keyword mandatory in C to prevent compiler optimization of register reads/writes
- Memory barriers: `__DMB()` (data memory barrier), `__DSB()` (data synchronization barrier), `__ISB()` (instruction synchronization barrier) — critical for peripheral register ordering on Cortex-M

### Linker Scripts
```
MEMORY {
    FLASH (rx)  : ORIGIN = 0x08000000, LENGTH = 1024K
    SRAM  (rwx) : ORIGIN = 0x20000000, LENGTH = 320K
    CCMRAM(rwx) : ORIGIN = 0x10000000, LENGTH = 64K   /* Cortex-M4/M7 CCM */
}
SECTIONS {
    .isr_vector : { KEEP(*(.isr_vector)) } > FLASH
    .text       : { *(.text*) } > FLASH
    .rodata     : { *(.rodata*) } > FLASH
    .data       : { *(.data*) } > SRAM AT > FLASH  /* LMA in FLASH, VMA in SRAM */
    .bss        : { *(.bss*) *(COMMON) } > SRAM
    ._user_heap_stack : {
        . = ALIGN(8);
        PROVIDE(end = .);       /* used by _sbrk */
        . = . + _Min_Heap_Size;
        . = . + _Min_Stack_Size;
        PROVIDE(_estack = .);
    } > SRAM
}
```
- `.data` initialization: startup code copies from FLASH (LMA) to SRAM (VMA); `.bss` zeroed
- `KEEP()` prevents linker garbage collection of ISR vector table
- `__attribute__((section(".ccmram")))` to place performance-critical data in CCM (no DMA access on STM32F4)

### Stack & Heap
- Stack grows downward (high→low on ARM); heap grows upward
- `_sbrk()` implementation for newlib: extends heap by incrementing `end` symbol; returns -1 if collides with stack
- Stack usage analysis: GCC `-fstack-usage` generates .su files; worst-case call depth analysis for WCET
- Guard pages/patterns: RTOS fills stack with 0xA5, checks sentinel on context switch; MPU region below stack triggers fault on overflow

## 4. Communication Peripherals

### UART (Universal Asynchronous Receiver/Transmitter)
- Asynchronous, start bit (low) + 8 data bits + optional parity + stop bit(s)
- Baud rate: both sides must agree (e.g., 115200). Max practical ~3-5 Mbps
- Flow control: HW (RTS/CTS) or SW (XON/XOFF). HW preferred for high throughput
- DMA + idle line detection: STM32 USART IDLE interrupt triggers DMA half/complete for efficient variable-length reception
- RS-232 (±12V, point-to-point), RS-422 (differential, 1 TX/10 RX, 1200m), RS-485 (differential, multi-drop, half-duplex, DE pin control)

### SPI (Serial Peripheral Interface)
- Synchronous, full-duplex, master/slave, 4 wires: SCLK, MOSI, MISO, CS (active low, one per slave)
- Clock modes: CPOL (idle polarity) + CPHA (sampling edge) → Mode 0 (0,0) most common
- Speeds: 1-100+ MHz typical; QSPI/OSPI for flash (4/8 data lines, 100+ MHz, memory-mapped mode)
- No flow control, no addressing, no ACK — simplest but most pins for multi-slave

### I2C (Inter-Integrated Circuit)
- Synchronous, half-duplex, 2 wires: SDA (data) + SCL (clock), open-drain with pull-ups
- Addressing: 7-bit (127 devices, minus reserved) or 10-bit; R/W bit in address byte
- Speeds: Standard 100kHz, Fast 400kHz, Fast+ 1MHz, High-speed 3.4MHz
- ACK/NACK after each byte; clock stretching (slave holds SCL low); multi-master arbitration on SDA
- SMBus: I2C subset with stricter timing, packet error checking (PEC), alert line; used for battery/PSU management

### CAN (Controller Area Network)
- **CAN 2.0A** (Standard): 11-bit ID, up to 8-byte payload, 1 Mbps max
- **CAN 2.0B** (Extended): 29-bit ID, 8-byte payload
- **CAN FD** (Flexible Data-rate): Up to 64-byte payload, data phase at higher bitrate (up to 8 Mbps), CRC improvement
- Differential bus (CANH/CANL), 120Ω termination at each end; dominant (0) wins arbitration
- Message-based (not address-based): ID = priority (lower wins arbitration); bitwise arbitration is non-destructive
- Error handling: Bit error, stuff error, CRC error, form error, ACK error → error counters (TEC/REC) → Error Active/Passive/Bus-Off states
- Bit timing: Sync_Seg + Prop_Seg + Phase_Seg1 + Phase_Seg2; sample point typically 75-87.5%
- Transceiver: TJA1050 (classic), MCP2551, TJA1462 (CAN FD); controller: built into STM32 (bxCAN/FDCAN), MCP2515 (SPI external)

### LIN (Local Interconnect Network)
- Single-wire, master-slave, up to 20 kbps, up to 16 slaves
- Master sends header (sync break + sync field + PID), slave responds with data (1-8 bytes + checksum)
- Schedule table driven; used for non-critical automotive (mirrors, seats, rain sensors)
- Much cheaper than CAN (no transceiver IC needed per node in some cases, UART-based)

### Ethernet (MAC/PHY)
- **MAC** (Media Access Control): Frame construction/parsing, CRC32, flow control; usually in MCU (STM32 has built-in MAC)
- **PHY** (Physical Layer): Analog front-end, 4B5B/8B10B encoding, auto-negotiation; external chip (LAN8742, DP83848, KSZ8081)
- MAC↔PHY interface: MII (4-bit, 25MHz), RMII (2-bit, 50MHz, fewer pins — preferred), RGMII (4-bit, 125MHz for Gigabit)
- PHY management: MDIO/MDC (like I2C) for register read/write, PHY address set by strapping pins
- IEEE 1588 PTP (Precision Time Protocol): Hardware timestamping for sub-microsecond sync; used in industrial automation, audio
- EtherCAT: Industrial Ethernet, each node processes frame on-the-fly (processing-on-the-fly), sub-microsecond cycle times

### USB (Universal Serial Bus)
- **Speeds**: Low (1.5 Mbps), Full (12 Mbps), High (480 Mbps/USB 2.0), SuperSpeed (5/10/20 Gbps/USB 3.x)
- **Roles**: Device (peripheral), Host (initiates all transfers), OTG (can be either, HNP/SRP negotiation)
- **Transfer types**: Control (enumeration, setup packets), Bulk (mass storage, reliable), Interrupt (HID, guaranteed latency), Isochronous (audio/video, guaranteed bandwidth, no retry)
- **Descriptors**: Device → Configuration → Interface → Endpoint; class-specific descriptors (HID report descriptor, CDC ACM for virtual COM)
- **USB CDC-ACM**: Virtual serial port, most common for MCU debug; two interfaces (comm + data), AT command heritage
- **USB MSC**: Mass storage class, SCSI command set (READ_10/WRITE_10), used for firmware update via drag-and-drop (UF2 bootloader)
- **USB DFU**: Device Firmware Upgrade standard; STM32 built-in bootloader supports this
- TinyUSB: Modern open-source USB stack for MCUs (device + host), supports RP2040, STM32, ESP32-S2/S3, nRF

### PCIe (PCI Express)
- Serial point-to-point, lane-based (x1, x2, x4, x8, x16); Gen3 ~1GB/s per lane, Gen5 ~4GB/s per lane
- TLP (Transaction Layer Packet) / DLLP / Physical layer — layered protocol
- Memory-mapped BAR (Base Address Register) for device register access
- MSI/MSI-X interrupts (message-based, no shared IRQ lines)
- NVMe: PCIe-attached storage protocol, submission/completion queue pairs, much lower latency than AHCI/SATA
- Relevant for embedded Linux SoCs (Rockchip, i.MX8, Raspberry Pi CM4)

## 5. Wireless Protocols

### BLE 5.x (Bluetooth Low Energy)
- **PHY options**: 1M (standard), 2M (double speed, halved range), Coded (125kbps/500kbps, 4x range via FEC)
- **GAP** (Generic Access Profile): Advertising (ADV_IND, ADV_NONCONN_IND, ADV_SCAN_IND), scanning, connection establishment; roles: Broadcaster, Observer, Peripheral, Central
- **Extended advertising** (BLE 5.0): Up to 255 bytes per ADV packet (vs 31 legacy), secondary advertising channels, advertising sets
- **GATT** (Generic Attribute Profile): Client-server model; Server has Services → Characteristics → Descriptors; Client discovers and reads/writes/subscribes
- **L2CAP** (Logical Link Control and Adaptation): Channel multiplexing, segmentation/reassembly; LE CoC (Connection-oriented Channels) for streaming data (higher throughput than GATT)
- **Connection parameters**: Interval (7.5ms-4s), slave latency (skip N intervals), supervision timeout; negotiate via connection parameter update request
- **Pairing/bonding**: Just Works (no MITM protection), Passkey, Numeric Comparison, OOB; LE Secure Connections (ECDH P-256); bonding stores LTK/IRK for reconnection
- **Direction Finding** (BLE 5.1): AoA (Angle of Arrival) / AoD (Angle of Departure) using IQ samples from antenna array; cm-level positioning
- **Periodic advertising + PAST** (BLE 5.1/5.2): Synchronized broadcasting, transfer sync info over connection
- **LE Audio** (BLE 5.2+): LC3 codec, Isochronous Channels (CIS/BIS), Broadcast Audio (Auracast); replaces Classic Audio
- Stacks: NimBLE (open-source, used in ESP-IDF/Zephyr/NuttX), SoftDevice (Nordic proprietary), Bluedroid (Android)

### WiFi (802.11)
- **802.11ax (WiFi 6/6E)**: OFDMA (multi-user frequency division in both UL/DL), 1024-QAM, BSS coloring (reduce co-channel interference), Target Wake Time (TWT for IoT power saving), MU-MIMO (8 spatial streams)
- **802.11ah (HaLow)**: Sub-GHz (900MHz), long range (1km+), low power; designed for IoT; limited adoption
- **ESP32 implementation**: WiFi + BLE combo; station + AP modes; WPA3-SAE support; espnow for peer-to-peer without AP
- **Power management**: Active, Modem Sleep (CPU on, radio off between beacons/DTIM), Light Sleep (CPU gated), Deep Sleep (RTC only); DTIM interval affects wake frequency
- **Provisioning**: SmartConfig (encode credentials in packet lengths), BLE provisioning (preferred — more reliable), SoftAP (device acts as AP with captive portal)

### Thread / Matter
- **Thread**: IPv6 mesh networking (6LoWPAN over 802.15.4); no single point of failure; Border Router connects to IP network; sleepy end devices for battery nodes; RLOC16 + ML-EID addressing
- **Matter** (formerly CHIP): Application layer over Thread, WiFi, or Ethernet; unified smart home protocol (Apple/Google/Amazon/Samsung); device types standardized (light, lock, thermostat); commissioning via QR code + BLE; runs on ESP32, nRF, Silicon Labs
- **OpenThread**: Google's open-source Thread stack; integrates with Zephyr, NuttX, FreeRTOS

### Zigbee 3.0
- IEEE 802.15.4 PHY/MAC (2.4GHz, 250kbps); mesh topology with coordinator, routers, end devices
- Application profiles unified in 3.0 (ZLL + ZHA + ZSE merged); Zigbee Cluster Library (ZCL) defines standard clusters
- Green Power: Energy-harvesting devices (no battery), limited functionality
- Touchlink commissioning for easy pairing
- Competing with Thread/Matter; strong installed base but fragmented (vendor-specific profiles historically)

### LoRa / LoRaWAN
- **LoRa**: Physical layer, CSS modulation (Chirp Spread Spectrum), Semtech SX1276/SX1262; SF7-SF12 (higher SF = longer range, lower data rate); 15km+ LOS range
- **LoRaWAN**: Network protocol; Class A (always listening after TX, lowest power), Class B (scheduled receive windows, beacons), Class C (always listening, highest power, lowest latency)
- ADR (Adaptive Data Rate): Network server adjusts SF/power per device based on link quality
- OTAA (Over-the-Air Activation): DevEUI + AppEUI + AppKey → derive session keys; preferred over ABP (pre-provisioned keys, replay risk)
- Duty cycle limits: EU 868MHz ≤ 1% (36s/hour per sub-band); US 915MHz uses frequency hopping
- Payload: Typ. 11-242 bytes depending on SF and region; not for streaming, best for periodic telemetry

### NB-IoT (Narrowband IoT)
- 3GPP Release 13+; uses licensed LTE spectrum (in-band, guard-band, or standalone deployment)
- 200kHz bandwidth; ~250kbps DL, ~20kbps UL (single-tone); massive coverage (164dB MCL, ~10km urban, basement penetration)
- PSM (Power Saving Mode) + eDRX (extended DRX): Device sleeps for hours/days, wakes only to transmit; 10+ year battery on AA cells for daily report
- AT command interface (Quectel BC66/BC95, u-blox SARA-R4): `AT+CEREG?` (registration), `AT+NSOST` (UDP send), `AT+CSCON?` (connection status)
- CoAP/LwM2M preferred over HTTP (less overhead); IP-based so works with cloud platforms natively

### 4G/5G AT Commands (Cellular Modems)
- Common modules: Quectel EC25/EG25 (4G LTE Cat 4), SIMCom SIM7600 (Cat 4), Quectel RM500Q (5G)
- Key AT commands:
  ```
  AT+CPIN?         # SIM status
  AT+CREG?/+CEREG? # Network registration (CS/EPS domain)
  AT+CSQ           # Signal quality (RSSI, BER)
  AT+CGDCONT=1,"IP","apn.name"  # Define PDP context
  AT+CGACT=1,1     # Activate PDP context
  AT+QIOPEN=1,0,"TCP","host",port,0,1  # Open socket (Quectel)
  AT+QISEND=0,len  # Send data
  AT+QIRD=0,1024   # Read received data
  AT+QGPS=1        # Enable GNSS (combo modules)
  AT+QGPSLOC=2     # Get position fix
  AT+CFUN=0/1/4    # Minimum/Full/Flight mode
  ```
- PPP or QMI/RMNET for data pipe to Linux; MQTT AT extensions on some modules (AT+QMTCFG)
- GNSS combo: Shared antenna (MIMO + GNSS), AT+QGPS for control, NMEA output on aux UART

## 6. Signal Processing

### ADC / DAC Fundamentals
- **ADC types**: SAR (successive approximation, 12-16 bit, 1-5 MSPS typical, most MCU built-in), Sigma-Delta (24-bit, high precision, low speed, used in load cells/thermocouples), Pipeline (high speed 100+ MSPS, lower resolution), Flash (fastest, exponential area, rare in embedded)
- **DAC types**: R-2R ladder, resistor string, current steering (high speed); MCU built-in typically 12-bit (STM32)
- **Key specs**: Resolution (bits), ENOB (Effective Number of Bits, accounts for noise), INL/DNL (linearity), SNR, SFDR, THD

### Sampling Theory
- **Nyquist-Shannon theorem**: Sample at ≥ 2× highest frequency component to perfectly reconstruct signal
- **Aliasing**: Frequencies above Nyquist fold back into baseband; appears as phantom low-frequency signals
- **Anti-aliasing filter**: Analog low-pass filter BEFORE ADC; must attenuate signals above Nyquist/2; typically 2nd-4th order active RC or Sallen-Key; cutoff at 0.4-0.45 × sample rate
- **Oversampling**: Sample at N× Nyquist, then digitally filter + decimate; each 4× oversampling gains ~1 ENOB (6dB SNR). STM32 hardware oversampler can do 2-256× with right shift
- **Reconstruction**: DAC output is zero-order hold (staircase); post-DAC analog low-pass filter smooths it

### Digital Filters
- **FIR (Finite Impulse Response)**: `y[n] = sum(b[k]*x[n-k])` for k=0..N-1; always stable; linear phase possible (symmetric coefficients); higher order needed for sharp cutoff; designed via windowing (Hamming, Blackman) or Parks-McClellan (optimal equiripple)
- **IIR (Infinite Impulse Response)**: `y[n] = sum(b[k]*x[n-k]) - sum(a[k]*y[n-k])`; feedback makes it efficient (lower order for same cutoff sharpness); can be unstable; phase distortion; designed by analog prototype (Butterworth/Chebyshev/Elliptic) + bilinear transform
- **Biquad**: 2nd-order IIR section; cascade biquads for higher order (numerically stable); Direct Form I vs Direct Form II Transposed (better for floating-point)
- **Moving average**: Simplest FIR, all coefficients = 1/N; good for smoothing time-domain, poor frequency selectivity; O(1) implementation with circular buffer
- **Fixed-point filter implementation**: Scale coefficients to Q15/Q31; accumulate in 64-bit; CMSIS-DSP library provides optimized ARM implementations

### FFT (Fast Fourier Transform)
- Computes DFT in O(N log N) vs O(N^2); radix-2 (N = power of 2) most common; radix-4 more efficient on ARM (fewer multiplications)
- `X[k] = sum(x[n]*e^(-j2pi*kn/N))` — complex input/output; real-input FFT uses symmetry for 2x efficiency
- Frequency resolution: Δf = fs/N; increase N for finer bins (more samples needed)
- **Windowing**: Apply window function (Hann, Hamming, Blackman, flat-top) before FFT to reduce spectral leakage from non-periodic signals; trade-off: main lobe width vs side lobe attenuation
- CMSIS-DSP: `arm_rfft_fast_f32()` for real FFT; `arm_cfft_f32()` for complex; radix-4/radix-2 auto-selected
- Applications: Vibration analysis (accelerometer FFT), audio spectrum, power quality monitoring

### Sensor Fusion
- **Complementary filter**: Simple high-pass + low-pass combination. For IMU: `angle = alpha*(angle + gyro*dt) + (1-alpha)*accel_angle`; alpha ≈ 0.98; gyro trusted short-term (no drift correction), accelerometer trusted long-term (noisy but absolute reference)
- **Kalman filter**: Optimal linear estimator for Gaussian noise. Predict step: `x̂ = F*x + B*u`, `P = F*P*F' + Q`. Update step: `K = P*H'/(H*P*H' + R)`, `x = x̂ + K*(z - H*x̂)`, `P = (I-K*H)*P`. Tuning: Q (process noise covariance) and R (measurement noise covariance)
- **Extended Kalman Filter (EKF)**: Linearize nonlinear models via Jacobian; standard for GPS/INS fusion (9-state: position, velocity, attitude; or 15-state adding biases)
- **Unscented Kalman Filter (UKF)**: Sigma-point propagation through nonlinear model without Jacobian; better accuracy for highly nonlinear systems; slightly more expensive
- **Madgwick filter**: Gradient descent orientation filter; computationally efficient (no matrix inversion); quaternion representation avoids gimbal lock; β parameter trades convergence speed vs noise; widely used in IMU/AHRS (ESP32, Arduino)
- **Mahony filter**: Proportional-integral complementary filter on SO(3); explicit gyro bias estimation; lighter than Madgwick; popular in drone flight controllers

## 7. Power Management

### Low-Power Modes (Cortex-M Example: STM32)
- **Run**: All clocks active; use lowest sufficient clock speed, gate unused peripheral clocks (RCC->AHBxENR)
- **Sleep** (WFI/WFE): CPU clock stopped, peripherals running; wake on any interrupt; ~2ms wake time; use for idle loops
- **Stop** (Deep Sleep): HSI/HSE/PLL off, SRAM/registers retained, 1.2V regulator in low-power mode; wake via EXTI (GPIO, RTC alarm, UART); ~5-50µs wake time; µA-level consumption
- **Standby**: 1.8V domain powered off, only backup domain (RTC, backup SRAM) + WKUP pins active; ~2µA; full reboot on wake (re-run startup code); use backup registers to store state across standby
- **Shutdown** (STM32L4+): Even RTC off, only WKUP pins; nA-level; full cold boot

### Dynamic Voltage and Frequency Scaling (DVFS)
- Principle: P ∝ C*V²*f; reducing voltage quadratically reduces dynamic power; frequency must decrease with voltage
- **CPUFreq governors** (Linux): performance, powersave, ondemand, schedutil (scheduler-driven, preferred)
- **Operating Performance Points (OPP)**: Defined V/F pairs in device tree; thermal throttling reduces OPP
- ARM DFS in bare-metal: Switch clock source (HSI→MSI), adjust flash wait states, change voltage regulator range; STM32L4 example: Run at 80MHz for compute bursts, drop to 2MHz MSI for idle processing

### Energy Harvesting
- **Solar**: Typical indoor ~10-100µW/cm², outdoor ~10-100mW/cm²; MPPT tracking (fractional open-circuit voltage or perturb-and-observe); BQ25570 (TI) ultra-low-power harvester IC
- **Thermoelectric (TEG)**: Seebeck effect; ~30µW/cm² at ΔT=5°C; LTC3108 (ADI) boost converter from 20mV input
- **RF harvesting**: Ambient WiFi/cellular; very low power (<1µW typical); Powercast/Wiliot for tags
- **Piezoelectric**: Vibration energy; LTC3588 energy harvester with rectifier + buck
- Architecture: Harvester → boost/buck converter → supercapacitor buffer → LDO → MCU; duty cycle operation essential

### Battery Management (BMS)
- **Cell chemistry**: LiPo (3.7V nom, 4.2V max, 3.0V cutoff), LiFePO4 (3.2V nom, safer), Li-ion 18650 (3.6V nom, higher energy density)
- **Protection**: Overvoltage (>4.25V cell damage/fire), undervoltage (<2.5V irreversible capacity loss), overcurrent, short-circuit, overtemperature; protection IC (DW01A + 8205A MOSFETs for single cell)
- **Balancing**: Passive (bleed resistor on highest cell) vs Active (charge redistribution); critical for series strings (3S+); imbalance causes weakest cell to hit limits first
- **Coulomb counting**: Integrate current (I*dt) for SOC; drift over time; combine with OCV (open-circuit voltage) lookup for calibration; fuel gauge ICs (MAX17048 for single-cell, BQ34Z100 for multi-cell)
- **Charging**: CC-CV profile (constant current to 4.2V, then constant voltage until current drops to C/20); pre-charge for deeply discharged cells; MCP73831 (single-cell), BQ25895 (multi-chemistry + USB PD)

### Power Budgeting
- Measure each mode's current: Active (CPU + radio), Sleep (leakage + RTC), Peripheral active (GPS, cellular modem warm-up)
- Duty cycle calculation: `avg_current = sum(I_mode * t_mode) / T_total`
- Battery life: `capacity_mAh / avg_current_mA = hours`; derate 10-20% for temperature, aging, self-discharge
- Example: 1000mAh LiPo, MCU 5mA active 100ms + 10µA sleep 10s: avg = (5*0.1 + 0.01*10)/10.1 = 0.05mA + 0.0099mA ≈ 60µA → ~16,667 hours ≈ 1.9 years

## 8. Security

### Secure Boot Chain
1. **ROM bootloader** (immutable, in silicon): Verifies first-stage bootloader signature using OTP-fused public key hash; root of trust
2. **First-stage bootloader** (MCUboot/U-Boot SPL): Verifies main application/kernel image signature (RSA-2048/ECDSA-P256/Ed25519)
3. **Application/Kernel**: Verifies loaded modules/firmware update images
- Each stage verifies next before executing → chain of trust from hardware root
- STM32 Secure Boot: OB_RDP Level 2 (permanent read protection), PCROP (proprietary code read-out protection), SBSFU reference implementation

### Hardware Root of Trust
- **OTP fuses**: One-time programmable; store public key hash, device ID, security configuration; cannot be modified after programming
- **Secure Element (SE)**: Separate tamper-resistant IC; ATECC608A/B (Microchip): ECDH/ECDSA, SHA-256, AES-128, secure key storage (16 slots), monotonic counters; I2C interface; use for TLS mutual auth, secure boot key verification, IoT device identity
- **TPM 2.0**: Platform-level root of trust (PCR measurements, sealed storage); more relevant for embedded Linux platforms
- **PUF (Physically Unclonable Function)**: Derives unique key from manufacturing variations (SRAM startup pattern); Intrinsic ID, Infineon OPTIGA Trust

### ARM TrustZone
- **TrustZone-A** (Cortex-A): Normal World + Secure World; SMC (Secure Monitor Call) for world switching; Secure OS (OP-TEE) runs trusted applications; used for DRM, payment, key storage
- **TrustZone-M** (Cortex-M23/M33/M55): SAU (Security Attribution Unit) + IDAU defines Secure/Non-Secure memory regions; NSC (Non-Secure Callable) veneer functions for secure API calls; no need for separate secure OS — integrated into firmware; Secure Gateway instruction (SG) prevents non-secure code from jumping into arbitrary secure addresses
- **TEE (Trusted Execution Environment)**: Isolated execution environment; GlobalPlatform TEE standard; OP-TEE open source for Cortex-A

### Firmware Security
- **Encryption at rest**: AES-256 encrypted firmware image in flash; decryption key in secure element or OTP; prevents IP theft from physical access; OTFDEC (on-the-fly decryption) on STM32H5/U5 allows executing encrypted code directly
- **Signing**: ECDSA-P256 or Ed25519 signature; public key in OTP/secure element; verify before flashing; prevents unauthorized firmware installation
- **Secure firmware update (OTA)**: Signed + encrypted image; version monotonic counter (anti-rollback); A/B update scheme with fallback; MCUboot does this (swap or overwrite mode)
- **Read-out protection**: Prevent JTAG/SWD from reading flash; STM32 RDP Level 1 (reversible, erases flash) / Level 2 (permanent, JTAG disabled); similar on nRF (APPROTECT), ESP32 (flash encryption + secure boot)

### Side-Channel Attacks
- **SPA (Simple Power Analysis)**: Observe power trace during crypto operation; key-dependent branches visible (e.g., square-and-multiply RSA)
- **DPA (Differential Power Analysis)**: Statistical analysis of many power traces to extract key bits; attacks AES, DES; countermeasure: masking (randomize intermediate values), shuffling (randomize operation order)
- **Timing attacks**: Execution time varies with secret data (e.g., early-exit comparison); countermeasure: constant-time implementations (`mbedtls` has constant-time bignum)
- **EM (Electromagnetic) attacks**: Similar to power analysis but measured via EM probe; can be more localized
- **Countermeasures**: Random delays, dummy operations, power filtering/decoupling, shielding, algorithmic masking/blinding, secure element (physically resistant)

### Fault Injection
- **Voltage glitching**: Brief V_core drop causes instruction skip or wrong computation; can bypass secure boot checks
- **Clock glitching**: Overclock single cycle to cause ALU errors; similar effects to voltage glitch
- **Laser fault injection**: Focused laser on decapped IC flips specific bits; expensive but precise
- **Countermeasures**: Voltage/clock monitors (brownout detection, clock security system), redundant checks (verify condition twice), instruction flow monitoring, sensor mesh on IC surface

## 9. Testing & Debugging

### Debug Interfaces
- **JTAG** (Joint Test Action Group): 4-5 wires (TDI, TDO, TMS, TCK, optional TRST); daisy-chain multiple devices; boundary scan (IEEE 1149.1) for board-level testing; slower than SWD for ARM
- **SWD** (Serial Wire Debug): ARM-specific, 2 wires (SWDIO, SWCLK); same debug capability as JTAG but fewer pins; supports SWO (Serial Wire Output) for ITM printf-style trace
- **ETM (Embedded Trace Macrocell)**: Non-invasive instruction trace; requires trace probe (J-Trace, ULINKpro); enables code coverage analysis and execution profiling without instrumentation; TPIU output
- **RTT (Real-Time Transfer)**: SEGGER technology; bidirectional communication via debug channel; zero-overhead compared to UART printf; uses shared memory buffer + background DMA by debug probe
- **OpenOCD**: Open-source debug server; supports JTAG/SWD adapters (ST-Link, J-Link, CMSIS-DAP); GDB remote target

### Test Equipment
- **Oscilloscope**: Time-domain signal visualization; bandwidth ≥ 5× highest frequency of interest; digital scope features: trigger (edge, pulse width, protocol), math (FFT), decode (UART/SPI/I2C/CAN); key specs: bandwidth, sample rate (≥ 2× bandwidth), memory depth, bit resolution (8-12 bit)
- **Logic analyzer**: Many channels (8-32+), digital only (threshold-based), deep memory; protocol decode; Saleae Logic Pro popular for embedded; useful for timing analysis of multi-signal protocols
- **Protocol analyzer**: Dedicated hardware for specific protocol (USB analyzer: Beagle 480/5000; CAN: PCAN; BLE: Ellisys); captures at physical layer, full protocol decode
- **Spectrum analyzer**: Frequency-domain; essential for wireless compliance testing (spurious emissions, channel power, occupied bandwidth); TinySA for hobbyist, R&S for compliance

### Hardware-in-the-Loop (HIL)
- Real controller + simulated plant/environment; test ECU logic without physical actuators
- Real-time simulation of physical system (motor, vehicle dynamics, power grid) at ~1ms step time
- dSPACE, NI VeriStand, Speedgoat are commercial HIL platforms
- Fault injection: Simulate sensor failures, wire breaks, out-of-range signals
- Automated regression testing: CI/CD pipeline triggers HIL test suites on firmware changes

### Static Analysis & Standards
- **MISRA C**: Coding guidelines for safety-critical C; MISRA C:2012 with 175 rules (mandatory/required/advisory); prohibits dynamic memory allocation, recursion, certain pointer arithmetic; enforced by tools (Polyspace, PC-lint, Parasoft, cppcheck --addon=misra)
- **CERT C**: SEI CERT C Coding Standard; security-focused; complements MISRA for non-automotive
- **Static analyzers**: Coverity (enterprise), PVS-Studio, clang-tidy, Cppcheck; detect null pointer deref, buffer overflow, dead code, type mismatches, concurrency issues
- **Formal verification**: Mathematical proof of correctness; model checking (SPIN, CBMC for C bounded model checking); abstract interpretation (Astrée — used for Airbus A380 flight software); TLA+ for concurrent protocol verification
- **WCET analysis** (Worst-Case Execution Time): Required for hard real-time; static analysis (aiT from AbsInt — accounts for cache, pipeline); measurement-based (instrument + stress-test, less rigorous)
- **Dynamic analysis**: Valgrind (memcheck for leaks/errors — Linux embedded), AddressSanitizer (GCC/Clang -fsanitize=address), ThreadSanitizer for data races

## 10. Embedded Linux

### Build Systems
- **Buildroot**: Simple make-based; `make menuconfig` to configure; generates complete rootfs image; faster build times; better for fixed-purpose devices; packages as Makefile fragments; output: rootfs.tar, kernel image, device tree blob
- **Yocto/OpenEmbedded**: Layer-based architecture (meta-layers); BitBake task executor; recipes (.bb files) define how to fetch/build/install packages; more flexible, more complex; BSP layers from SoC vendors (meta-freescale, meta-ti, meta-raspberrypi); output: images, SDK, package feeds
- **Yocto key concepts**: Machine (HW target), Distro (SW policy), Image (rootfs recipe); local.conf, bblayers.conf; sstate-cache (shared build artifacts); CROPS/KAS for reproducible builds; devtool for rapid recipe development

### Device Tree
- **Purpose**: Describe hardware to kernel without hardcoding; separates board-specific from driver code
- **Format**: DTS (source) → DTC compiler → DTB (binary blob); loaded by bootloader, passed to kernel
- **Syntax**: Nodes represent devices/buses; properties describe configuration
  ```dts
  &i2c1 {
      clock-frequency = <400000>;
      status = "okay";
      accelerometer@1d {
          compatible = "nxp,fxos8700";
          reg = <0x1d>;
          interrupt-parent = <&gpio3>;
          interrupts = <7 IRQ_TYPE_EDGE_FALLING>;
      };
  };
  ```
- **Overlays**: Runtime device tree modifications; useful for HATs, capes, dynamic hardware; `dtoverlay=` in config.txt (RPi) or loaded via ConfigFS
- **Bindings**: YAML documents (Documentation/devicetree/bindings/) specifying valid properties per compatible string; `dt_binding_check` validates

### Kernel Modules
- **Loadable kernel modules (LKM)**: .ko files; `insmod`/`modprobe` (handles dependencies); `module_init()` / `module_exit()` macros
- **Character device driver**: `file_operations` struct (open, read, write, ioctl, release); register with `alloc_chrdev_region()` + `cdev_add()`; userspace access via /dev/mydev
- **Platform driver**: Matches device tree `compatible` string; `platform_driver` struct with `probe()` (device found) and `remove()` (device gone); `devm_*` managed resource API (auto-cleanup)
- **DMA in drivers**: `dma_alloc_coherent()` for DMA-safe buffers; `dma_map_single()` for streaming; handle cache maintenance automatically
- **GPIO subsystem**: `gpiod_get()`, `gpiod_set_value()`, `gpiod_to_irq()` for interrupt; consumer API preferred over legacy `gpio_request()`
- **IIO (Industrial I/O)**: Framework for ADCs, IMUs, DACs; provides sysfs interface + triggered buffer for high-speed sampling; userspace: `iio_readdev`

### U-Boot
- Universal bootloader; SPL (Secondary Program Loader) for minimal DRAM init, then loads full U-Boot
- Environment variables: `bootcmd` (auto-boot command), `bootargs` (kernel command line), `bootdelay`
- Scripting: `boot.scr` compiled from `boot.cmd`; conditional logic, loops, load from MMC/NAND/TFTP/USB
- FIT image: Flattened Image Tree; bundles kernel + DTB + initrd + signatures in single image; verified boot support
- `CONFIG_CMD_*` for optional commands; `CONFIG_BOOTCOUNT_LIMIT` for watchdog-based rollback

### Root Filesystem
- **Minimal rootfs**: busybox (single binary, all common utilities), /init or /sbin/init, /dev, /proc, /sys, /etc/inittab
- **Init systems**: busybox init (simplest), SysVinit (rcS scripts), systemd (most Linux distros, complex but feature-rich)
- **Overlay filesystem**: overlayfs — read-only base (squashfs on flash) + read-write layer (tmpfs or writable partition); factory reset = erase RW layer; Buildroot BR2_ROOTFS_OVERLAY
- **Read-only rootfs**: Critical for reliability; mount / as ro, /tmp and /var as tmpfs; prevents filesystem corruption from power loss; write user data to separate partition with journaling (f2fs, ext4)

## 11. FPGA Basics

### HDL Languages
- **Verilog/SystemVerilog**: C-like syntax; `module`, `always @(posedge clk)`, `assign` for combinational; SystemVerilog adds classes, assertions, constrained random verification
- **VHDL**: Ada-like syntax; strongly typed; `entity` (ports) + `architecture` (implementation); `process` blocks; more verbose but catches type errors at compile time
- **Chisel**: Scala-based HDL generating Verilog; used in RISC-V (Rocket Core); hardware construction language
- **Design level**: RTL (Register Transfer Level) describes registers and combinational logic between them; not sequential software — everything executes in parallel

### Synthesis & Implementation
- **Synthesis**: HDL → netlist of LUTs, flip-flops, block RAM, DSP slices; tools: Vivado (Xilinx/AMD), Quartus (Intel/Altera), Yosys (open-source for Lattice iCE40/ECP5)
- **Place & Route**: Map netlist to physical FPGA resources; routing determines max clock frequency (timing closure)
- **Timing constraints**: SDC (Synopsys Design Constraints) format; `create_clock`, `set_input_delay`, `set_output_delay`; setup/hold violations → reduce clock or optimize critical path
- **Resource types**: LUT (Look-Up Table, 4-6 input), FF (Flip-Flop), BRAM (Block RAM, 18/36Kbit), DSP48 (multiply-accumulate), PLL/MMCM (clock management), SerDes (high-speed transceivers)
- **Simulation**: Verilator (fast, cycle-accurate, C++), Icarus Verilog (interpreted), ModelSim/Questa (commercial, full-featured); testbench provides stimulus and checks

### Soft-Core Processors
- **RISC-V on FPGA**: PicoRV32 (small, Yosys-friendly), VexRiscv (SpinalHDL, configurable pipeline), NEORV32 (VHDL, well-documented, full SoC)
- **ARM on FPGA**: Cortex-M1/M3 DesignStart (free for prototyping on FPGA); Xilinx Zynq has hard Cortex-A9/A53 + FPGA fabric
- **MicroBlaze** (Xilinx): Soft-core, configurable; MMU optional; AXI bus interface; mature ecosystem
- **Nios II/V** (Intel): Similar to MicroBlaze for Altera/Intel FPGAs; Nios V is RISC-V based
- **Use case**: Custom peripheral + CPU on same FPGA; hardware acceleration (crypto, signal processing, protocol offload) tightly coupled with software control

## 12. Automotive Embedded

### AUTOSAR (AUTomotive Open System ARchitecture)
- **Classic AUTOSAR**: Layered architecture: Application SWCs → RTE (Runtime Environment) → BSW (Basic Software: OS, COM, DEM, DCM, NvM) → MCAL (Microcontroller Abstraction Layer) → ECU hardware
- **AUTOSAR OS**: Based on OSEK/VDX; static configuration (OIL files); priority ceiling protocol; trusted/non-trusted functions; schedule tables, alarm objects
- **Adaptive AUTOSAR**: For high-performance ECUs (Cortex-A, Linux-based); POSIX-based; service-oriented (SOME/IP); ara::com, ara::exec, ara::per; used for ADAS, infotainment
- **Communication**: COM module with signal-based abstraction; PDU (Protocol Data Unit) routing; SOME/IP for service discovery (Adaptive); SecOC (Secure Onboard Communication) — authentication of CAN/Ethernet messages

### ISO 26262 (Functional Safety)
- **ASIL levels**: A (lowest) → D (highest); determined by Severity × Exposure × Controllability
- **V-model**: Requirements → Design → Implementation → Unit Test → Integration Test → System Test → Validation; traceability required at each level
- **Hardware metrics**: SPFM (Single Point Fault Metric), LFM (Latent Fault Metric), PMHF (Probabilistic Metric for Hardware Failures); ASIL D requires SPFM ≥ 99%, LFM ≥ 90%
- **Software requirements by ASIL**: ASIL D mandates: MISRA C, MC/DC coverage (Modified Condition/Decision Coverage), formal verification encouraged, tool qualification (TCL 1-3), independence of verification activities
- **Decomposition**: ASIL D can be decomposed to ASIL B(D) + ASIL B(D) with sufficient independence (hardware redundancy); reduces per-element requirements
- **Freedom from interference**: Higher-ASIL SW must not be corrupted by lower-ASIL SW; achieved via MPU partitioning, temporal protection (AUTOSAR OS), or separate cores

### J1939 (Heavy-Duty Vehicle Network)
- Built on CAN 2.0B (29-bit extended ID); 250 kbps standard, 500 kbps optional
- **PGN** (Parameter Group Number): Encodes message type in CAN ID; 18-bit PGN within 29-bit ID
  - ID format: Priority(3) | Reserved(1) | Data Page(1) | PDU Format(8) | PDU Specific(8) | Source Address(8)
  - PDU1 (PDU Format < 240): Destination-specific; PDU Specific = Destination Address
  - PDU2 (PDU Format >= 240): Broadcast; PDU Specific = Group Extension
- **SPN** (Suspect Parameter Number): Individual data parameter within a PGN
- **Transport Protocol**: BAM (Broadcast Announce Message) for >8 byte messages; CMDT (Connection Mode Data Transfer) for point-to-point
- **Address claiming**: Contention-based; each ECU has NAME (64-bit); arbitration by NAME priority
- **Key PGNs**: EEC1 (61444) — Engine RPM/torque; CCVS (65265) — Vehicle speed; DM1 (65226) — Active DTCs; DM2 — Previously active DTCs; VD (65217) — Vehicle distance

### OBD-II (On-Board Diagnostics)
- **Physical layers**: CAN (ISO 15765, most common post-2008), K-line (ISO 14230 KWP2000), ISO 9141-2, SAE J1850 (PWM/VPW, older US vehicles)
- **Diagnostic connector**: DLC (Data Link Connector), 16-pin, under dashboard; pin 6+14 = CAN-H/L, pin 7 = K-line, pin 16 = battery+, pin 4+5 = chassis/signal ground
- **Protocol (ISO 15765-4)**: Request on 0x7DF (broadcast) or 0x7E0-0x7E7 (specific ECU); response on 0x7E8-0x7EF
- **Service modes (SIDs)**:
  - 01: Current data (live PIDs)
  - 02: Freeze frame data
  - 03: Stored DTCs (Diagnostic Trouble Codes)
  - 04: Clear DTCs
  - 05: O2 sensor monitoring
  - 06: On-board monitoring test results
  - 07: Pending DTCs
  - 09: Vehicle information (VIN, calibration ID)
- **Common PIDs (Mode 01)**:
  - 0x00: Supported PIDs [01-20]
  - 0x04: Calculated engine load (%)
  - 0x05: Engine coolant temperature (°C = A - 40)
  - 0x0C: Engine RPM (= (256*A + B) / 4)
  - 0x0D: Vehicle speed (km/h = A)
  - 0x0F: Intake air temperature
  - 0x10: MAF air flow rate (g/s = (256*A + B) / 100)
  - 0x11: Throttle position (%)
  - 0x1F: Run time since engine start
  - 0x2F: Fuel tank level (%)
  - 0x46: Ambient air temperature
- **UDS (ISO 14229)**: Unified Diagnostic Services; superset of OBD; manufacturer-specific DIDs (Data Identifiers); security access (seed-key); ECU programming/flashing; tester present keep-alive

## 13. Key Textbooks & References

### Core Textbooks
- **Elecia White** — *Making Embedded Systems* (O'Reilly, 2nd ed. 2024): Practical design patterns, architecture, debugging, hardware/software interface; best first book for embedded engineers
- **Vahid & Givargis** — *Embedded System Design* (Wiley): Formal treatment of custom single-purpose processors, general-purpose processors, memory, interfacing; good for understanding HW/SW co-design trade-offs
- **Wayne Wolf** — *Computers as Components* (Morgan Kaufmann, 4th ed.): Embedded computing platform design, RTOS concepts, performance analysis, power optimization, networking; bridges CS and EE perspectives
- **Lee & Seshia** — *Introduction to Embedded Systems: A Cyber-Physical Systems Approach* (MIT Press, 2nd ed., free online): Formal models of computation (FSM, dataflow, timed automata), concurrency, real-time scheduling theory; more theoretical/mathematical; excellent for PhD-level understanding of timing, composition, and verification

### Additional References
- **Joseph Yiu** — *The Definitive Guide to ARM Cortex-M3 and Cortex-M4 Processors* (Newnes): Essential for ARM architecture details, NVIC, MPU, debug, fault handling
- **Jean Labrosse** — *µC/OS-III: The Real-Time Kernel* (Micrium): Deep dive into RTOS internals with complete source code walkthrough
- **Phillip Johnston** — *Embedded Artistry* (blog + books): Modern C/C++ embedded practices, build systems, testing
- **Jack Ganssle** — *The Art of Designing Embedded Systems* (Newnes): Practical wisdom, firmware architecture, watchdogs, debugging war stories
- **Jonathan Valvano** — *Embedded Systems: Real-Time Interfacing to ARM Cortex-M Microcontrollers* (self-published): Hands-on with TM4C123/MSP432, excellent lab exercises
- **Chris Sawyer** — *Mastering STM32* (Leanpub): Comprehensive STM32 HAL/LL driver coverage
- **Patterson & Hennessy** — *Computer Organization and Design: RISC-V Edition*: Essential computer architecture (pipeline, cache, virtual memory) with RISC-V focus

### Standards & Specifications
- ARM Architecture Reference Manual (ARMv7-M, ARMv8-M): Definitive instruction set and system architecture reference
- RISC-V ISA Specification (Volume I: Unprivileged, Volume II: Privileged): Free and open
- IEEE 802.15.4 (Zigbee/Thread PHY), IEEE 802.11 (WiFi), Bluetooth Core Specification 5.4
- SAE J1939, ISO 15765 (CAN diagnostics), ISO 14229 (UDS), ISO 26262 (functional safety)
- IEC 61508 (general functional safety), DO-178C (avionics software), IEC 62443 (industrial cybersecurity)
- MISRA C:2012 Guidelines for the Use of the C Language in Critical Systems
