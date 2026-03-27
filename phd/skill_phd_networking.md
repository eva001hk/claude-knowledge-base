---
name: Top 10 University PhD-Level Networking Knowledge
description: Top 10 uni PhD — TCP/IP, BGP, DNS, TLS, HTTP/3, SDN, wireless, VPN, security, monitoring
type: feedback
---

# Top 10 University PhD-Level Networking Knowledge

**Curriculum internalized from:** MIT, Stanford, CMU, Berkeley, Princeton, University of Michigan, UIUC, Georgia Tech, ETH Zurich, University of Washington

Comprehensive reference covering OSI/TCP-IP stack, protocols, architecture, security, and operations at research-grade depth.

---

## 1. Layer 1-2: Physical & Data Link

### Ethernet Standards

| Standard | Speed | Medium | Max Distance | Encoding |
|----------|-------|--------|-------------|----------|
| 10GBASE-SR | 10 Gbps | MMF OM3/OM4 | 300m/400m | 64b/66b |
| 10GBASE-LR | 10 Gbps | SMF OS2 | 10 km | 64b/66b |
| 25GBASE-SR | 25 Gbps | MMF OM3/OM4 | 70m/100m | 64b/66b + RS-FEC |
| 100GBASE-SR4 | 100 Gbps | MMF (4 lanes) | 100m | 4x25G NRZ |
| 100GBASE-LR4 | 100 Gbps | SMF (WDM) | 10 km | 4x25G LAN-WDM |
| 400GBASE-SR8 | 400 Gbps | MMF (8 lanes) | 100m | 8x50G PAM4 |

**Key evolution**: 10G uses NRZ (2 levels), 50G+ lanes use PAM4 (4 levels, doubles bits/symbol but requires FEC due to reduced SNR margin).

### Fiber Optics

**Single-Mode Fiber (SMF)**:
- Core diameter: 8-10 um, cladding: 125 um
- OS2 standard (ITU-T G.652.D): low water peak, supports CWDM/DWDM
- Wavelengths: 1310 nm (O-band), 1550 nm (C-band)
- Attenuation: ~0.35 dB/km at 1310 nm, ~0.2 dB/km at 1550 nm
- Dispersion-limited at high speeds, use dispersion-shifted fiber or DCF modules
- Used for: long-haul, metro, data center interconnect (DCI)

**Multi-Mode Fiber (MMF)**:
- Core: 50 um (OM3/OM4/OM5), cladding: 125 um
- OM3: 2000 MHz*km EMB at 850 nm
- OM4: 4700 MHz*km EMB at 850 nm
- OM5: wideband MMF, supports SWDM (850-953 nm range) for 100G over 2 fibers
- Modal dispersion limits distance; laser-optimized (LOMMF) reduces differential mode delay
- Used for: intra-building, data center < 300m

**Transceiver Form Factors**:
- **SFP+**: 10G, single lane, hot-swappable, 20-pin electrical interface
- **SFP28**: 25G, same form factor as SFP+, backward compatible cage
- **QSFP+**: 40G (4x10G lanes), wider connector
- **QSFP28**: 100G (4x25G), same form factor as QSFP+
- **QSFP-DD**: 400G (8x50G), double-density, backward compatible with QSFP28
- **OSFP**: 400G/800G, larger thermal envelope than QSFP-DD

**Optical Link Budget**: P_tx - P_rx_sensitivity - (fiber_loss * distance) - connector_loss - splice_loss > margin (typ. 3 dB)

### 802.1Q VLANs

- 12-bit VLAN ID field: 0 (priority-tagged), 1 (default), 2-4093 (usable), 4094 (reserved), 4095 (reserved)
- Tag format: TPID (0x8100, 2 bytes) + TCI (PCP 3 bits + DEI 1 bit + VID 12 bits) = 4 bytes inserted after src MAC
- **802.1ad (QinQ)**: double tagging, S-VLAN (0x88A8) + C-VLAN (0x8100), used by service providers
- **Native VLAN**: untagged traffic on trunk ports; mismatch = VLAN hopping attack vector
- **VLAN pruning**: VTP pruning or manual allowed-VLAN list to limit broadcast domain scope
- **Private VLANs (RFC 5765)**: promiscuous, isolated, community ports for microsegmentation within a VLAN
- **Voice VLAN**: CDP/LLDP-MED tells IP phone which VLAN to tag; phone tags voice, passes data untagged

### Spanning Tree Protocol (STP/RSTP/MSTP)

**IEEE 802.1D (STP)**:
- Root bridge election: lowest Bridge ID (priority 4 bits + sys-id-ext 12 bits + MAC)
- Port states: Blocking → Listening (15s) → Learning (15s) → Forwarding
- Convergence: 30-50 seconds (2x forward delay + max age)
- BPDUs sent every 2 seconds from root; max age = 20s default

**IEEE 802.1w (RSTP)**:
- Port roles: Root, Designated, Alternate (backup root), Backup (backup designated)
- Port states: Discarding, Learning, Forwarding (3 states vs 5)
- Proposal/Agreement mechanism: sub-second convergence on point-to-point links
- Edge ports: immediate forwarding (like PortFast), auto-detected or configured
- Convergence: < 1 second on modern implementations

**IEEE 802.1s (MSTP)**:
- Multiple STP instances mapped to VLAN groups within MST regions
- IST (Internal Spanning Tree) = instance 0, interacts with CST (Common Spanning Tree)
- Reduces CPU/memory vs per-VLAN STP (PVST+)

**Security**: BPDU Guard (shutdown port on BPDU receipt), Root Guard (prevent rogue root), Loop Guard

### LACP (802.3ad / 802.1AX)

- Link Aggregation Control Protocol: negotiates bundle membership via LACPDUs (every 1s fast / 30s slow)
- System priority (2 bytes) + System MAC (6 bytes) = System ID
- Port priority + port number = Port ID; lower system priority decides which ports to aggregate
- Hash algorithms for load distribution: src/dst MAC, src/dst IP, src/dst L4 port, or combinations
- **Min-links**: minimum active member count before bundle goes down
- **MLAG/VPC**: multi-chassis LAG; vendor-specific (Cisco vPC, Arista MLAG) uses peer-link + keepalive
- Max 8 active + 8 standby links per LAG (802.3ad spec)

### LLDP (802.1AB)

- Link Layer Discovery Protocol: multicast to 01:80:C2:00:00:0E, EtherType 0x88CC
- TLVs: Chassis ID, Port ID, TTL, System Name, System Description, Management Address, Port-VLAN ID
- LLDP-MED: extension for VoIP (network policy, power via MDI, location ID)
- Replaces vendor-specific CDP (Cisco); mandatory in data centers for topology discovery
- Used by: OpenStack Ironic, MAAS, network automation for physical topology mapping

### Jumbo Frames

- Standard Ethernet MTU: 1500 bytes; Jumbo: typically 9000 bytes (up to 9216 on most switches)
- Benefit: fewer frames per unit data → less interrupt overhead, higher throughput
- **MUST be configured end-to-end**: every hop (NIC, switch, router) must support same MTU
- Path MTU Discovery (PMTUD) relies on ICMP "Fragmentation Needed" (type 3, code 4); firewalls blocking ICMP break this (PMTUD black hole)
- Baby jumbo (1528 bytes): accommodates QinQ + MPLS headers without fragmenting inner 1500-byte payload
- iSCSI, NFS, VM migration (vMotion) benefit most from jumbo frames
- Verification: `ping -M do -s 8972 <target>` (8972 + 28 bytes IP/ICMP header = 9000)

---

## 2. Layer 3: Network

### IPv4

**Addressing & Subnetting**:
- 32-bit address, dotted decimal notation
- CIDR notation: /prefix replaces classful A/B/C; e.g., 10.0.0.0/8 = 16,777,216 addresses
- Subnet math: hosts = 2^(32-prefix) - 2 (network + broadcast)
- VLSM (Variable Length Subnet Masking): allocate different prefix lengths per subnet based on need
- Private ranges (RFC 1918): 10.0.0.0/8, 172.16.0.0/12, 192.168.0.0/16
- CGNAT range (RFC 6598): 100.64.0.0/10 (used by Tailscale, ISP NAT)
- Link-local: 169.254.0.0/16 (APIPA)

**NAT Types**:
- SNAT (source NAT): internal → external, typical outbound
- DNAT (destination NAT): port forwarding, inbound
- PAT (Port Address Translation): many-to-one using src port mapping; most home routers
- Symmetric NAT: different external mapping per destination; breaks peer-to-peer (problematic for WebRTC, VoIP)
- NAT hairpin/loopback: accessing internal server via external IP from inside
- NAT traversal: STUN (discovers external mapping), TURN (relay fallback), ICE (orchestrates both)

### IPv6

**Addressing**:
- 128-bit, colon-hex notation, :: for consecutive zero groups (once only)
- /64 standard subnet (2^64 host addresses per subnet)
- Link-local: fe80::/10 (mandatory on every interface, derived from MAC via EUI-64 or random)
- ULA (Unique Local Address): fc00::/7 (fd00::/8 in practice), equivalent to RFC 1918
- Global Unicast: 2000::/3 (currently allocated)
- Multicast: ff00::/8; Solicited-Node multicast: ff02::1:ffXX:XXXX (replaces ARP broadcast)

**Key Differences from IPv4**:
- No broadcast (multicast only), no NAT by design (but NPTv6 exists), no ARP (NDP instead)
- NDP (Neighbor Discovery Protocol, RFC 4861): Router Solicitation/Advertisement, Neighbor Solicitation/Advertisement, Redirect
- SLAAC (Stateless Address Autoconfiguration, RFC 4862): host generates own address from RA prefix + interface ID
- Privacy extensions (RFC 8981): random interface ID, rotated periodically; default on most OS
- Extension headers: chained after base header (Hop-by-Hop, Routing, Fragment, Destination, AH, ESP)
- Flow Label (20 bits): identifies packet flows for QoS; routers can use for ECMP without deep inspection

**Dual-Stack & Transition**:
- **Dual-stack**: both IPv4 and IPv6 on all interfaces; simplest but requires full IPv4 infrastructure
- **NAT64/DNS64**: translates IPv6-only clients to IPv4 servers; DNS64 synthesizes AAAA records for A-only domains
- **464XLAT (RFC 6877)**: CLAT on client (464) + PLAT (NAT64); used on mobile networks (T-Mobile, etc.)
- **MAP-E/MAP-T (RFC 7597/7599)**: IPv4-over-IPv6 tunneling for ISPs; stateless, scalable
- **6to4, Teredo, ISATAP**: legacy tunneling mechanisms; mostly deprecated due to security/reliability issues
- Happy Eyeballs (RFC 8305): client tries IPv6 and IPv4 in parallel, prefers faster response

### OSPF (Open Shortest Path First)

**OSPFv2 (IPv4, RFC 2328) / OSPFv3 (IPv6, RFC 5340)**:
- Link-state protocol; Dijkstra's SPF algorithm
- Areas: backbone (Area 0) mandatory; all other areas must connect to Area 0 (or via virtual link)
- Area types: Normal, Stub (no external LSAs), Totally Stubby (no external + no inter-area summary), NSSA (external as Type-7 LSA)
- LSA Types: 1 (Router), 2 (Network), 3 (Summary Network), 4 (Summary ASBR), 5 (AS External), 7 (NSSA External)
- Adjacency formation: Down → Init → 2-Way → ExStart → Exchange → Loading → Full
- DR/BDR election on broadcast/NBMA segments (highest priority, then highest Router ID)
- Hello interval: 10s (broadcast), 30s (NBMA); Dead interval: 4x Hello
- Reference bandwidth: cost = reference_bw / interface_bw; default 100 Mbps (must adjust for 10G+)
- SPF throttle: initial wait, incremental wait, max wait to prevent CPU overload on flaps

**Advanced OSPF**:
- Graceful Restart (RFC 3623): helper routers maintain forwarding during OSPF restart
- BFD (Bidirectional Forwarding Detection): sub-second failure detection (50ms typical), paired with OSPF
- OSPF Segment Routing (RFC 8665): replaces LDP for MPLS label distribution; prefix-SID + adjacency-SID
- Incremental SPF (iSPF): recalculate only affected portion of SPT

### BGP (Border Gateway Protocol)

**Fundamentals (RFC 4271)**:
- Path-vector protocol; TCP port 179
- eBGP (between AS) vs iBGP (within AS)
- iBGP full mesh requirement (n*(n-1)/2 sessions) or use route reflectors / confederations
- Messages: OPEN, UPDATE, KEEPALIVE, NOTIFICATION, ROUTE-REFRESH (RFC 2918)
- FSM: Idle → Connect → Active → OpenSent → OpenConfirm → Established

**Path Attributes (ordered by decision process)**:
1. **Weight** (Cisco proprietary, local, higher preferred)
2. **LOCAL_PREF** (iBGP, higher preferred; default 100)
3. **Locally originated** (network/aggregate/redistribute)
4. **AS_PATH length** (shorter preferred; AS prepending inflates this)
5. **ORIGIN** (IGP < EGP < Incomplete)
6. **MED** (Multi-Exit Discriminator; lower preferred; compared only within same neighbor AS by default)
7. **eBGP over iBGP**
8. **IGP metric to next-hop** (hot potato routing)
9. **Oldest route** (stability)
10. **Lowest Router ID / Neighbor IP**

**Route Reflectors (RFC 4456)**:
- Solves iBGP full-mesh scaling; RR reflects routes between clients
- Cluster ID prevents loops; ORIGINATOR_ID prevents routing back to originator
- Hierarchical RR: multi-tier for large networks
- Pitfall: sub-optimal routing due to RR placement; use optimal RR topology or add-path

**BGP Communities (RFC 1997 / RFC 8092 Large Communities)**:
- Standard: 32-bit (ASN:value), e.g., 65000:100
- Extended: 64-bit, used for VPN Route Target (RT), Site of Origin (SoO)
- Large: 96-bit (Global Admin:Local Data 1:Local Data 2), for 4-byte ASNs
- Well-known: NO_EXPORT (0xFFFFFF01), NO_ADVERTISE (0xFFFFFF02), NO_EXPORT_SUBCONFED
- Used for: traffic engineering, blackholing (RTBH, typically community ASN:666), policy signaling

**BGP Security**:
- **BGP Hijacking**: announcing someone else's prefix; origin hijack (wrong origin AS), path hijack (fake AS path)
- **RPKI (Resource Public Key Infrastructure)**: ROA (Route Origin Authorization) binds prefix → authorized AS
  - ROV (Route Origin Validation): Valid, Invalid, NotFound
  - Deployed via RIR (ARIN, RIPE, APNIC); relying parties use validators (Routinator, Fort, rpki-client)
- **BGPsec (RFC 8205)**: cryptographic AS_PATH validation; not widely deployed (performance concerns)
- **IRR (Internet Routing Registry)**: RADB, etc.; less authoritative than RPKI but widely used for filters
- **TTL Security (GTSM, RFC 5082)**: set TTL=255, reject if < 254; prevents remote BGP session attacks
- **MD5 authentication (RFC 2385)**: TCP MD5 signature option; being replaced by TCP-AO (RFC 5925)
- **Prefix filtering**: max-prefix limits, bogon filtering, tier-1 provider filtering best practices

**BGP Operational**:
- Route dampening (RFC 2439): penalize flapping routes; mostly disabled now (harms convergence)
- Graceful Restart (RFC 4724): maintain forwarding during BGP restart
- Add-Path (RFC 7911): advertise multiple paths per prefix; improves convergence and path diversity
- BGP Flowspec (RFC 5575): distribute traffic filtering rules via BGP; used for DDoS mitigation

### MPLS (Multi-Protocol Label Switching)

- Inserts 32-bit label between L2 and L3 headers (label 20 bits, TC 3 bits, S 1 bit, TTL 8 bits)
- LSP (Label Switched Path): unidirectional, ingress LER → transit LSR → egress LER
- Label operations: PUSH (impose), SWAP (exchange), POP (remove)
- PHP (Penultimate Hop Popping): second-to-last router pops label; egress does IP lookup only
- Label distribution: LDP (RFC 5036), RSVP-TE (traffic engineered), Segment Routing (modern replacement)
- **MPLS VPN (RFC 4364)**: VPNv4 routes = RD (Route Distinguisher) + IPv4 prefix; RT for import/export policy
- **MPLS TE**: RSVP-TE signals explicit paths with bandwidth reservation; CSPF (Constrained SPF) computes paths
- Label stack: multiple labels; outer for transport, inner for VPN/service
- **Segment Routing (SR)**: replaces LDP/RSVP-TE; source routing via ordered list of segments
  - SR-MPLS: segments encoded as MPLS labels
  - SRv6: segments encoded as IPv6 addresses in SRH (Segment Routing Header)

### VXLAN (RFC 7348)

- Virtual eXtensible LAN: L2 overlay over L3 underlay (UDP encapsulation, dest port 4789)
- VNI (VXLAN Network Identifier): 24-bit → 16 million logical networks (vs 4094 VLANs)
- VTEP (VXLAN Tunnel Endpoint): encapsulates/decapsulates; can be on switch (hardware VTEP) or hypervisor (software VTEP)
- Header: outer Ethernet + outer IP + outer UDP + VXLAN header (8 bytes, includes VNI) + inner Ethernet + inner IP
- Overhead: 50 bytes (need MTU 1550+ on underlay, or set inner MTU to 1450)
- BUM (Broadcast, Unknown unicast, Multicast) handling:
  - Multicast-based: map VNI to multicast group; underlay must support PIM
  - Ingress replication (head-end replication): unicast copy to each remote VTEP; simpler but higher ingress load
  - EVPN-based: control plane eliminates most flooding

### EVPN (Ethernet VPN, RFC 7432)

- BGP-based control plane for VXLAN (and MPLS, PBB, etc.)
- Route Types:
  - Type 1: Ethernet Auto-Discovery (multi-homing, fast convergence)
  - Type 2: MAC/IP Advertisement (MAC learning via control plane, not data plane flooding)
  - Type 3: Inclusive Multicast Ethernet Tag (BUM traffic replication list)
  - Type 4: Ethernet Segment (designated forwarder election for multi-homing)
  - Type 5: IP Prefix (inter-subnet routing, L3VPN)
- **Symmetric IRB (Integrated Routing and Bridging)**: both source and destination VTEP do routing; uses L3 VNI
- **Asymmetric IRB**: source VTEP routes + bridges, destination VTEP only bridges; simpler but requires all VNIs everywhere
- ARP suppression: VTEP responds to ARP using cached Type-2 routes; reduces BUM traffic
- Multi-homing: active-active (ESI-based load balancing), active-standby; aliasing for upstream load distribution

### IS-IS (Intermediate System to Intermediate System)

- ISO/OSI link-state protocol (runs directly over L2, not IP); used heavily by large ISPs and hyperscalers
- Levels: L1 (intra-area), L2 (inter-area/backbone); L1/L2 routers leak routes between levels
- Advantages over OSPF: simpler area design (2 levels vs multiple area types), TLV-extensible, runs on L2 (no IP dependency)
- TLV-based: easy to add new capabilities (IPv6, Segment Routing, etc.) without protocol version change
- NET (Network Entity Title): area ID + System ID (6 bytes) + NSEL (00)
- SPF computation identical to OSPF (Dijkstra); similar convergence characteristics
- IS-IS SR (RFC 8667): Segment Routing extensions for IS-IS

---

## 3. Layer 4: Transport

### TCP (Transmission Control Protocol)

**Core Mechanisms**:
- 3-way handshake: SYN → SYN-ACK → ACK; 4-way teardown: FIN → ACK → FIN → ACK (or simultaneous close)
- Sequence numbers: 32-bit, ISN (Initial Sequence Number) should be randomized (RFC 6528) to prevent spoofing
- Window size: 16-bit field (max 65535); **Window Scaling (RFC 7323)**: option in SYN, shift count up to 14 → max window 1 GB
- **Nagle's Algorithm**: buffer small segments until ACK received or MSS-sized segment ready; disable with TCP_NODELAY for latency-sensitive apps
- **Delayed ACK**: wait up to 200ms to piggyback ACK on data; interacts badly with Nagle (200ms latency); set TCP_QUICKACK
- **MSS (Maximum Segment Size)**: negotiated in SYN; typically MTU - 40 (IPv4) or MTU - 60 (IPv6)
- **Timestamps (RFC 7323)**: RTT measurement (RTTM), PAWS (Protection Against Wrapped Sequences); 12 bytes per segment

**Congestion Control**:
- **Reno**: slow start (cwnd doubles per RTT) → congestion avoidance (cwnd += 1 MSS per RTT); on 3 dup ACKs: fast retransmit + fast recovery (cwnd = ssthresh = cwnd/2); on timeout: cwnd = 1 MSS
- **NewReno (RFC 6582)**: improves Reno's fast recovery; handles multiple losses in single window; stays in fast recovery until all data at time of loss is ACKed
- **CUBIC (RFC 8312)**: default Linux since 2.6.19; cwnd growth follows cubic function of time since last loss; window-based, not RTT-based → fairer across different RTTs; W_max tracks window at last loss
- **BBR (Bottleneck Bandwidth and RTT)**: Google, models the pipe; estimates bottleneck_bw and min_rtt; not loss-based → better performance on lossy links; BBRv2 addresses fairness with CUBIC and reduces retransmits; BBRv3 in development
- **DCTCP (Data Center TCP, RFC 8257)**: uses ECN marks to modulate cwnd proportionally; requires ECN support end-to-end; designed for low-latency data center fabrics
- **ECN (Explicit Congestion Notification, RFC 3168)**: IP header bits (ECT, CE); switch marks CE instead of dropping; TCP receiver echoes ECE flag; sender responds with CWR; avoids loss-based signals

**SACK (Selective Acknowledgment, RFC 2018)**:
- Option in SYN enables; receiver reports non-contiguous received blocks
- Sender retransmits only missing segments (vs Go-Back-N without SACK)
- DSACK (RFC 2883): reports duplicate segments; helps detect spurious retransmissions

**Fast Retransmit / Fast Recovery**:
- 3 duplicate ACKs → retransmit presumed lost segment without waiting for RTO
- Fast recovery (Reno): ssthresh = cwnd/2, cwnd = ssthresh + 3*MSS, inflate cwnd for each additional dup ACK
- PRR (Proportional Rate Reduction, RFC 6937): smoother recovery than traditional fast recovery; default in Linux

**Advanced TCP**:
- **TCP Fast Open (TFO, RFC 7413)**: data in SYN; cookie-based; saves 1 RTT on repeat connections
- **MPTCP (RFC 8684)**: multiple paths (e.g., WiFi + cellular); used by Apple (Siri, Apple Maps); subflows with ADD_ADDR/REMOVE_ADDR signaling
- **RACK (Recent ACKment, RFC 8985)**: loss detection based on time rather than dup ACK count; replaces 3-dup-ACK heuristic; default in Linux 5.x+
- **TLP (Tail Loss Probe)**: probe segment after PTO to trigger fast recovery instead of waiting for full RTO

### UDP (User Datagram Protocol)

- Connectionless, no congestion control, no retransmission, no ordering
- 8-byte header: src port, dst port, length, checksum (optional in IPv4, mandatory in IPv6)
- Used by: DNS, NTP, DHCP, SNMP, real-time media (RTP), gaming, QUIC
- UDP checksum offload: common NIC feature; GRO/GSO for performance
- **UDP amplification attacks**: DNS (28-54x), NTP monlist (556x), memcached (51000x); mitigate with BCP38 (source address validation)

### QUIC (RFC 9000)

- Google-originated, IETF standardized; UDP-based transport with built-in TLS 1.3
- **0-RTT connection establishment** (with session resumption; 1-RTT otherwise)
- **No head-of-line blocking**: streams are independent; loss in stream A doesn't block stream B (unlike HTTP/2 over TCP)
- **Connection migration**: Connection ID (not 4-tuple) identifies connection; survives NAT rebinding, WiFi↔cellular handoff
- **Built-in encryption**: all payload and most header fields encrypted; only short header fields visible to middleboxes
- **Congestion control**: pluggable; implementations use CUBIC or BBR
- **Flow control**: per-stream and connection-level; credit-based (MAX_STREAM_DATA, MAX_DATA frames)
- **QUIC version negotiation**: Version field in long header; server sends Version Negotiation packet if unsupported
- **Implementations**: quiche (Cloudflare/Rust), msquic (Microsoft/C), ngtcp2 (C), Quinn (Rust), Go net/quic

### SCTP (Stream Control Transmission Protocol, RFC 9260)

- Message-oriented (preserves boundaries), reliable, ordered or unordered delivery
- Multi-homing: association between sets of IP addresses; automatic failover between paths
- Multi-streaming: multiple independent streams per association; no HOL blocking between streams
- 4-way handshake with cookie (INIT → INIT-ACK with cookie → COOKIE-ECHO → COOKIE-ACK): prevents SYN flood
- Used by: SS7/SIGTRAN (telecom signaling), Diameter (AAA), WebRTC data channels (over DTLS/UDP in browsers)
- Partial reliability extension (PR-SCTP, RFC 3758): timed reliability for real-time data

### DCCP (Datagram Congestion Control Protocol, RFC 4340)

- Unreliable, congestion-controlled datagrams; negotiable congestion control (CCID 2 = TCP-like, CCID 3 = TFRC)
- Use case: streaming media that needs congestion control without reliability/ordering overhead
- Limited deployment; largely superseded by QUIC and WebRTC

---

## 4. DNS (Domain Name System)

### Architecture

**Recursive Resolver**:
- Client stub sends query → recursive resolver (ISP, 8.8.8.8, 1.1.1.1)
- Resolver walks the hierarchy: root → TLD → authoritative
- Caching based on TTL; negative caching (NXDOMAIN) per RFC 2308
- Iterative queries to upstream; recursive from client perspective
- Modern features: QNAME minimization (RFC 9156) — send only necessary labels to each server
- Aggressive NSEC caching (RFC 8198): use DNSSEC NSEC/NSEC3 to synthesize NXDOMAIN without querying

**Authoritative Server**:
- Holds zone data; responds with AA (Authoritative Answer) flag
- Primary (master) / Secondary (slave): zone transfers keep in sync
- Hidden primary pattern: primary not publicly accessible; only secondaries serve queries
- NOTIFY (RFC 1996): primary notifies secondaries of zone changes → triggers immediate transfer
- CATALOG zones (RFC 9432): automate zone provisioning on secondaries

### DNSSEC

- Chain of trust: root KSK → root ZSK → TLD DS → TLD ZSK → domain DS → domain ZSK → RRSIG on records
- **DNSKEY**: contains public key (KSK and ZSK)
- **RRSIG**: signature over an RRset using ZSK
- **DS (Delegation Signer)**: hash of child's KSK, placed in parent zone
- **NSEC/NSEC3**: prove non-existence of a name; NSEC3 uses hashed names to prevent zone enumeration (but still vulnerable to offline dictionary attacks)
- **Key rollover**: ZSK roll (pre-publish or double-signature), KSK roll (double-DS or double-KSK); automated via CDS/CDNSKEY (RFC 8078)
- **Algorithm**: RSA (2048-bit min), ECDSA P-256 (Algorithm 13, smaller signatures), Ed25519 (Algorithm 15, fastest)
- Pitfalls: misconfigured DNSSEC = total domain failure (SERVFAIL); must validate with tools like `delv`, `dnsviz.net`

### DoH / DoT / DoQ

- **DoT (DNS over TLS, RFC 7858)**: TLS on port 853; easy to block/identify by port
- **DoH (DNS over HTTPS, RFC 8484)**: HTTPS on port 443; blends with web traffic; harder to block
- **DoQ (DNS over QUIC, RFC 9250)**: QUIC transport; 0-RTT potential; lower latency than DoT
- **ODoH (Oblivious DoH)**: proxy-based; target resolver cannot see client IP, proxy cannot see query content
- Privacy implications: encrypts DNS from on-path observers; shifts trust to resolver operator
- Enterprise consideration: DoH bypasses corporate DNS policies; manage via canary domain (use-application-dns.net) or network-level detection

### GeoDNS & Split-Horizon

**GeoDNS**:
- Return different answers based on client IP geolocation (via EDNS Client Subnet or resolver IP)
- Used by CDNs to direct users to nearest edge PoP
- Implementation: BIND views, PowerDNS geoip backend, Route 53 geolocation routing
- ECS (EDNS Client Subnet, RFC 7871): recursive resolver sends truncated client IP to authoritative; privacy tradeoff

**Split-Horizon DNS**:
- Same domain resolves differently for internal vs external clients
- Internal view: private IPs for internal services; External view: public IPs
- Implementation: BIND views, or separate internal/external DNS servers
- Pitfall: DNS rebinding attacks; VPN users may get wrong view

### Zone Transfers

- **AXFR**: full zone transfer; TCP; entire zone content
- **IXFR (RFC 1995)**: incremental; only changes since serial; relies on serial number tracking
- **TSIG (RFC 8945)**: shared-secret HMAC authentication for zone transfers and dynamic updates
- **SIG(0)**: public-key authentication alternative to TSIG
- Security: restrict zone transfers to known secondary IPs (allow-transfer ACL); TSIG/SIG(0) for authentication
- Zone transfer over TLS (RFC 9103, XFR-over-TLS): encrypts zone data in transit

### DNS Amplification Attacks

- Attacker sends small query with spoofed source IP → open resolver sends large response to victim
- Amplification factor: ANY query can return 28-54x; DNSSEC-signed responses are larger
- Mitigation:
  - BCP38/BCP84: source address validation (ingress filtering) at network edge
  - RRL (Response Rate Limiting): authoritative servers limit identical responses per source
  - Disable open recursion; or use response policy zones (RPZ)
  - Anycast absorption: distribute authoritative servers globally

---

## 5. HTTP

### HTTP/1.1 (RFC 9112)

- Persistent connections (keep-alive) by default; Connection: close to disable
- **Pipelining**: send multiple requests without waiting for responses; responses MUST be in order (HOL blocking at response level)
- Largely unused in practice due to HOL blocking and buggy proxy implementations
- **Chunked transfer encoding**: streaming response without Content-Length; last chunk is 0-length
- **Range requests**: partial content (206), resume downloads; byte ranges
- Workarounds for concurrency: domain sharding (6 connections/domain limit in browsers), sprite sheets, concatenation
- Connection: upgrade mechanism for WebSocket, HTTP/2 cleartext (h2c)

### HTTP/2 (RFC 9113)

- Binary framing layer over single TCP connection
- **Multiplexing**: multiple concurrent streams on one connection; frames interleaved; eliminates domain sharding need
- **Stream prioritization**: weight + dependency tree (deprecated in favor of RFC 9218 Extensible Priorities)
- **Server Push**: server sends resources before client requests them; PUSH_PROMISE frame
  - Largely deprecated/removed: Chrome removed support (2022); 103 Early Hints preferred
- **HPACK (RFC 7541)**: header compression; static table (61 entries) + dynamic table; Huffman encoding
  - Prevents CRIME/BREACH-style attacks: HPACK uses indexing, not DEFLATE on combined header+body
- **Flow control**: per-stream and connection-level; WINDOW_UPDATE frames; initial window 65535 bytes
- Upgrade from HTTP/1.1: ALPN negotiation in TLS ("h2"); cleartext upgrade via h2c (rare)
- Still suffers TCP HOL blocking: single TCP connection means one packet loss stalls all streams

### HTTP/3 (RFC 9114)

- HTTP over QUIC (UDP-based); eliminates TCP HOL blocking
- **QPACK (RFC 9204)**: header compression adapted for QUIC's out-of-order delivery; encoder/decoder streams
- Connection establishment: 1-RTT (0-RTT with resumption) including TLS 1.3
- **Streams**: unidirectional + bidirectional; each HTTP request-response = one bidirectional QUIC stream
- **Alt-Svc**: server advertises HTTP/3 support via Alt-Svc header or HTTPS DNS record
- **Connection migration**: client can change IP/port (WiFi → cellular); server uses Connection ID
- Adoption: ~30% of web traffic (as of 2025); supported by major browsers, Cloudflare, Google, Meta

### WebSocket (RFC 6455)

- Full-duplex, persistent connection over single TCP connection
- HTTP Upgrade handshake: GET with Upgrade: websocket + Sec-WebSocket-Key
- Frames: text (UTF-8), binary, ping/pong (keepalive), close
- No built-in multiplexing (unlike HTTP/2); application must implement if needed
- Compression: permessage-deflate extension (RFC 7692)
- Security: WSS (WebSocket over TLS); origin checking to prevent CSWSH (Cross-Site WebSocket Hijacking)
- Scaling: sticky sessions required (or use pub/sub like Redis for multi-server state)

### Server-Sent Events (SSE)

- HTTP-based, unidirectional (server → client); text/event-stream content type
- Auto-reconnection with Last-Event-ID header; built into browser EventSource API
- Simpler than WebSocket for server-push-only use cases (notifications, live feeds)
- Works over HTTP/2 multiplexing; no special proxy configuration needed
- Limitation: text-only (encode binary as base64); max ~6 connections per domain on HTTP/1.1

### gRPC

- Google's RPC framework; HTTP/2 transport; Protocol Buffers (protobuf) serialization
- Call types: unary, server streaming, client streaming, bidirectional streaming
- Metadata: equivalent to HTTP headers; sent at call start and optionally at end (trailers)
- Deadlines/timeouts: propagated across service boundaries
- **gRPC-Web**: browser-compatible variant (no HTTP/2 trailers in browsers); requires Envoy or grpc-web proxy
- Load balancing: L7-aware needed (per-RPC, not per-connection); client-side LB, look-aside LB (xDS), proxy-based
- **xDS protocol**: gRPC uses Envoy's xDS API for service mesh integration; dynamic configuration

---

## 6. TLS (Transport Layer Security)

### TLS 1.2 vs 1.3

| Feature | TLS 1.2 | TLS 1.3 |
|---------|---------|---------|
| Handshake RTTs | 2-RTT | 1-RTT (0-RTT with PSK) |
| Key exchange | RSA, DHE, ECDHE | ECDHE, DHE only (no static RSA) |
| Cipher suites | ~37 defined | 5 defined (AEAD only) |
| Record encryption | CBC, stream, AEAD | AEAD only (AES-GCM, ChaCha20-Poly1305) |
| Forward secrecy | Optional (ECDHE) | Mandatory |
| Renegotiation | Supported | Removed |
| 0-RTT | Not available | Available (replay risk) |
| Handshake encryption | Only after Finished | Encrypted after ServerHello |

### TLS 1.3 Handshake (RFC 8446)

```
Client                              Server
  |                                    |
  |--- ClientHello ------------------>|  (supported_versions, key_share,
  |    (key_shares, cipher_suites,    |   signature_algorithms, ALPN, SNI, PSK)
  |     ALPN, SNI)                    |
  |                                    |
  |<--- ServerHello ------------------|  (selected cipher, key_share)
  |<--- EncryptedExtensions ----------|
  |<--- [CertificateRequest] ---------|  (if mTLS)
  |<--- Certificate ------------------|
  |<--- CertificateVerify ------------|  (signature over transcript)
  |<--- Finished ---------------------|
  |                                    |
  |--- [Certificate] ---------------->|  (if mTLS)
  |--- [CertificateVerify] ---------->|
  |--- Finished --------------------->|
  |                                    |
  |<========= Application Data ======>|
```

**Key Exchange**: X25519 (default in most implementations), P-256, P-384, X448
**0-RTT**: client sends early data with PSK; server processes before handshake completes; replay risk → application must handle idempotency; not suitable for non-idempotent operations

### Cipher Suites (TLS 1.3)

- TLS_AES_128_GCM_SHA256 (mandatory)
- TLS_AES_256_GCM_SHA384
- TLS_CHACHA20_POLY1305_SHA256 (preferred on hardware without AES-NI)
- TLS_AES_128_CCM_SHA256 (IoT)
- TLS_AES_128_CCM_8_SHA256 (IoT, short tag)

### Certificate Chains & PKI

- Leaf cert → Intermediate CA(s) → Root CA (in trust store)
- Server sends leaf + intermediates; client validates chain to trusted root
- **Certificate Transparency (RFC 6962)**: CAs must log all certs to public CT logs; monitors detect misissued certs
- **SCT (Signed Certificate Timestamp)**: proof of CT log inclusion; delivered via cert extension, TLS extension, or OCSP staple
- **CAA (RFC 8659)**: DNS record specifying which CAs may issue for a domain; checked by CAs before issuance

### OCSP Stapling

- Server fetches OCSP response from CA and staples it to TLS handshake (CertificateStatus)
- Client doesn't need to contact CA separately → faster + more private
- **OCSP Must-Staple**: certificate extension (1.3.6.1.5.5.7.1.24) requiring stapled response; hard-fail if missing
- Without Must-Staple: soft-fail (most browsers accept if OCSP unreachable) → revocation check ineffective
- **CRL (Certificate Revocation List)**: older mechanism; can be large; CRLite (Mozilla) compresses into bloom filter

### mTLS (Mutual TLS)

- Both client and server present certificates; server sends CertificateRequest in handshake
- Used for: service-to-service auth (service mesh: Istio, Linkerd), API authentication, zero trust
- Implementation: client cert provisioned via internal CA (Vault, cfssl, step-ca, SPIFFE/SPIRE)
- SPIFFE (Secure Production Identity Framework): x509-SVID or JWT-SVID for workload identity

### ALPN (Application-Layer Protocol Negotiation, RFC 7301)

- TLS extension in ClientHello; client proposes protocols (h2, http/1.1, h3), server selects
- Critical for HTTP/2 negotiation; also used for QUIC, MQTT, etc.
- Replaced NPN (Next Protocol Negotiation); ALPN is in the clear in TLS 1.2, encrypted in TLS 1.3 (within EncryptedExtensions)

---

## 7. Load Balancing

### L4 vs L7

**L4 (Transport Layer)**:
- Operates on IP + port; no application-layer inspection
- Methods: DNAT, DSR (Direct Server Return), IP tunneling
- DSR: load balancer rewrites dst MAC only; server responds directly to client (bypasses LB on return path); highest performance
- Lower latency, higher throughput; no TLS termination (pass-through)
- Cannot route based on HTTP path, headers, cookies

**L7 (Application Layer)**:
- Full HTTP/gRPC/WebSocket understanding; can route based on URL, headers, cookies, request body
- TLS termination at LB; re-encrypts to backends (or cleartext internally)
- Can modify requests/responses: add headers, rewrite URLs, inject fault testing
- Connection pooling/multiplexing to backends (HTTP/2 connection coalescing)
- Higher resource consumption (must parse application data)

### Algorithms

- **Round Robin**: simple rotation; works when backends are homogeneous
- **Weighted Round Robin**: proportional to backend capacity
- **Least Connections**: route to backend with fewest active connections
- **Consistent Hashing**: hash key (client IP, session ID, URL) maps to ring; adding/removing backends affects minimal keys
  - Virtual nodes / vnodes: improve balance; each backend gets multiple points on ring
  - Bounded load: Cap each backend at avg_load * (1 + epsilon); overflow goes to next ring position
  - Maglev hashing (Google): lookup table for O(1); minimal disruption on backend changes
- **Random-two-choices (P2C)**: pick 2 random backends, choose the less loaded; near-optimal with low overhead

### Health Checks

- **Active**: LB periodically probes backends (TCP connect, HTTP GET, gRPC health)
  - Interval, timeout, healthy/unhealthy thresholds (e.g., 3 consecutive failures = unhealthy)
- **Passive**: monitor response codes/latency from real traffic; outlier detection (Envoy)
  - Ejection: temporarily remove backend exceeding error rate; periodic recovery check
- **Graceful drain**: backend signals intent to stop (via health check failure or connection drain); LB stops sending new requests; existing requests complete

### Sticky Sessions

- **Cookie-based**: LB sets cookie identifying backend; works across client IP changes
- **Source IP**: hash client IP → backend; breaks with NAT/proxy
- **Application-managed**: token in URL/header; most reliable
- Drawback: uneven load distribution; impedes horizontal scaling; consider externalizing state (Redis, DB)

### Implementations

**HAProxy**:
- High-performance TCP/HTTP LB; single-threaded event loop (multi-thread since 2.x)
- ACLs for routing rules; stick tables for rate limiting + session persistence
- Runtime API: dynamic backend management, stats
- Health: TCP, HTTP, agent-check (external script)

**Nginx**:
- Web server + reverse proxy + L7 LB
- Upstream module: round_robin, least_conn, ip_hash, hash (generic)
- Plus (commercial): active health checks, session persistence, dynamic reconfiguration
- Open-source lacks active health checks (only passive fail detection)

**Envoy**:
- Cloud-native L7 proxy; designed for service mesh sidecar
- xDS API: dynamic configuration (CDS, EDS, LDS, RDS, SDS) from control plane (Istio, Consul Connect)
- Advanced LB: zone-aware, priority-based, P2C, ring hash, Maglev
- Outlier detection, circuit breaking, automatic retries, hedging
- Observability: Prometheus metrics, distributed tracing (Zipkin, Jaeger, OpenTelemetry), access logging
- HTTP/3, gRPC-native, WebSocket, ext_authz, Wasm extensions

**Cloudflare Load Balancing**:
- Anycast-based; GeoDNS + active health checks from 300+ PoPs
- Steering: off (random), geo, dynamic (latency-based), proximity
- Orange-cloud (proxied) mode: full L7 inspection + DDoS protection + WAF
- Tunnel (cloudflared): expose origin without public IP; zero-trust alternative to port forwarding

---

## 8. CDN (Content Delivery Network)

### Edge Caching

- CDN PoPs (Points of Presence) cache content close to users; reduce latency and origin load
- Cache key: URL + headers (Vary), query string parameters; configurable per CDN
- **Cache-Control**: max-age, s-maxage (shared/CDN-specific), no-cache (revalidate), no-store, stale-while-revalidate, stale-if-error
- **Conditional requests**: If-None-Match (ETag) / If-Modified-Since; 304 Not Modified saves bandwidth
- **Vary header**: response varies by specified request header (e.g., Vary: Accept-Encoding); each variant cached separately; over-varying kills cache hit rate

### Cache Invalidation

- **Purge**: remove specific URL(s) from cache; instant but granular
- **Ban/Surrogate-Key**: tag cached objects; purge by tag; Fastly Surrogate-Key, Cloudflare Cache-Tag
- **TTL-based**: rely on expiration; trade freshness for simplicity
- **Stale-while-revalidate**: serve stale content while fetching fresh in background; reduces latency spikes
- Best practice: immutable assets with content-hashed URLs (e.g., app.a1b2c3.js) + long TTL; HTML with short TTL

### Origin Shield

- Intermediate cache layer between edge PoPs and origin
- Edge → Shield → Origin (instead of Edge → Origin directly from every PoP)
- Reduces origin load by consolidating cache fills; one shield miss, many edge hits
- Cloudflare: Argo Tiered Caching; Fastly: Shielding; AWS CloudFront: Origin Shield

### Anycast

- Same IP advertised from multiple locations via BGP
- DNS resolvers (1.1.1.1, 8.8.8.8), CDN PoPs use Anycast
- Routing to nearest (BGP-wise) PoP; inherent DDoS absorption (attack traffic distributed)
- Challenge: TCP state; PoP change = connection reset; solved by consistent routing + ECMP, or QUIC connection migration
- Used for: DNS, CDN, DDoS mitigation (scrubbing centers)

### Cloudflare Workers / Edge Computing

- V8 isolates (not containers): sub-millisecond cold start; ~128 MB memory per invocation
- Workers KV: eventually consistent key-value store at edge
- Durable Objects: strongly consistent, single-point-of-coordination at edge; good for counters, rate limiting, WebSocket state
- R2: S3-compatible object storage; no egress fees
- D1: SQLite at edge (beta)
- Edge computing pattern: compute at CDN edge → reduce round trips to origin; personalization, A/B testing, auth, geolocation routing

---

## 9. VPN (Virtual Private Networks)

### WireGuard

- Modern VPN protocol; ~4000 lines of code (vs 100K+ for OpenVPN)
- **Noise Protocol Framework (IK handshake)**: Diffie-Hellman key exchange using Curve25519
- Cryptography (non-negotiable): Curve25519 (DH), ChaCha20-Poly1305 (AEAD), BLAKE2s (hash), SipHash (hashtable)
- **Cryptokey Routing**: each peer has a public key + allowed IPs; routing table maps allowed IPs to peer
- UDP-based; kernel module (Linux) for performance; userspace implementations for other platforms (wireguard-go)
- No connection state on server; stateless (responds to valid handshake initiation); 1-RTT handshake
- Timer-based keepalive for NAT traversal (PersistentKeepalive)
- No user authentication built-in (just key pairs); layer on LDAP/RADIUS/OIDC externally
- Performance: near line-rate in kernel (3-4 Gbps on modern hardware); hardware offload emerging

### IPsec

**IKEv2 (RFC 7296)**:
- Phase 1 (IKE SA): IKE_SA_INIT (DH exchange, 1 RTT) + IKE_AUTH (identity, auth, 1 RTT) = 2 RTT
- Phase 2 (Child SA / IPsec SA): CREATE_CHILD_SA; quick establishment under existing IKE SA
- MOBIKE (RFC 4555): mobile IKEv2; handles IP address changes without re-authentication
- EAP authentication: integrates with RADIUS/enterprise auth
- Supports certificate and PSK authentication

**ESP (Encapsulating Security Payload, RFC 4303)**:
- Encryption + integrity of IP payload
- Transport mode: only payload encrypted; Tunnel mode: entire original IP packet encrypted + new IP header
- SPI (Security Parameter Index) + Sequence Number in header

**AH (Authentication Header, RFC 4302)**:
- Integrity only (no encryption); authenticates entire IP packet including (immutable) header fields
- Rarely used alone; ESP with null encryption provides similar protection
- Incompatible with NAT (authenticates IP headers); NAT-T (UDP encapsulation, RFC 3947) for ESP

### Tailscale

- Built on WireGuard; adds control plane, identity, and NAT traversal
- **Coordination server**: manages keys, ACLs, DNS; no data plane traffic passes through it
- **NAT traversal**:
  1. Direct connection via STUN (discover public IP:port)
  2. UDP hole punching (symmetric NAT: tries port prediction)
  3. **DERP relay** (Designated Encrypted Relay for Packets): fallback when direct connection impossible; encrypted, Tailscale-operated; ~20 global relays
- **MagicDNS**: automatic DNS for Tailscale hostnames (hostname.tailnet-name.ts.net); split DNS for internal domains
- **ACL tags**: identity-based access control; policies defined in HuJSON; evaluated on coordination server
- **Subnet routers**: expose non-Tailscale subnets to tailnet; advertise routes via `--advertise-routes`
- **Exit nodes**: route all traffic through a tailnet node (VPN-like)
- **Headscale**: open-source self-hosted Tailscale control server
- Uses CGNAT range 100.64.0.0/10 for internal addresses
- Authentication: SSO (Google, Microsoft, Okta, etc.) via OIDC; device keys tied to identity

### OpenVPN

- SSL/TLS-based VPN; userspace process; supports TCP and UDP
- TUN (L3, routed) or TAP (L2, bridged) virtual interface
- TLS for control channel (key exchange, authentication); separate data channel (symmetric encryption)
- Cipher: AES-256-GCM recommended; older configs may use AES-256-CBC + HMAC (negotiate via NCP)
- tls-auth/tls-crypt: HMAC firewall on TLS control channel (prevents unauthenticated packets reaching TLS stack)
- Performance: slower than WireGuard due to userspace processing; typically 200-500 Mbps
- Advantage: mature, audited, highly configurable; works over TCP 443 (masquerades as HTTPS)

---

## 10. SDN (Software-Defined Networking)

### OpenFlow (ONF)

- Separates control plane from data plane; controller programs flow tables in switches
- Match fields: ingress port, L2 (MAC, VLAN, EtherType), L3 (IP src/dst, protocol, DSCP), L4 (ports)
- Actions: forward (port, controller, flood), drop, modify header, push/pop VLAN/MPLS
- Multiple tables: pipeline processing; packet matches table 0, can be sent to table N
- Controller protocols: OpenFlow 1.0 (single table) → 1.3 (multi-table, meters, IPv6) → 1.5
- Controllers: OpenDaylight (Java, heavyweight), ONOS (Java, carrier-grade), Ryu (Python, research), Floodlight
- Limitations: scalability of controller (centralized); reactive mode floods controller with unknown traffic
- Largely superseded by programmable data planes (P4) and overlay-based SDN in practice

### P4 (Programming Protocol-Independent Packet Processors)

- Domain-specific language for programming switch ASICs; defines parser, match-action tables, deparser
- **PSA (Portable Switch Architecture)**: standard architecture model; ingress/egress pipelines
- Targets: Tofino (Intel/Barefoot), BMv2 (software switch, for development), NetFPGA, eBPF
- Key concepts:
  - **Parser**: extract headers from packet into header instances
  - **Match-Action Tables**: like OpenFlow tables but custom-defined match fields and actions
  - **Extern functions**: counters, meters, registers, hash units
- P4Runtime: gRPC-based API for controller to program P4 tables at runtime
- Use cases: in-network computing, INT (In-band Network Telemetry), custom protocols, load balancing

### NFV (Network Functions Virtualization)

- Replace hardware appliances (firewall, LB, IDS) with VMs/containers on commodity servers
- **MANO (Management and Orchestration)**: ETSI framework; NFV Orchestrator + VNF Manager + VIM
- **VNF (Virtual Network Function)**: single function (router, firewall, etc.)
- **Service Function Chaining (SFC, RFC 7665)**: steer traffic through ordered set of VNFs
- NSH (Network Service Header, RFC 8300): metadata for SFC; service path ID + service index
- Performance: DPDK (Data Plane Development Kit) bypasses kernel for line-rate packet processing; AF_XDP, io_uring
- SR-MPLS / SRv6 as alternative to NSH for service chaining

### Intent-Based Networking (IBN)

- Operator declares desired state ("web servers should not communicate with database directly"); system figures out implementation
- Cisco ACI: contracts/EPGs define policy; fabric implements
- Apstra (Juniper): reference design → validation → auto-remediation
- Components: translation (intent → policy), automation (policy → config), assurance (verify compliance)
- Still maturing; gap between marketing and reality remains significant

---

## 11. Wireless (802.11)

### WiFi 6 (802.11ax)

- Bands: 2.4 GHz + 5 GHz (WiFi 6); 6 GHz added (WiFi 6E, 5925-7125 MHz)
- Max PHY rate: 9.6 Gbps (theoretical, 8 spatial streams, 160 MHz, 1024-QAM)
- **OFDMA (Orthogonal Frequency Division Multiple Access)**: subdivide channel into Resource Units (RUs); serve multiple clients simultaneously
  - Downlink + Uplink OFDMA; dramatically improves dense environments
  - RU sizes: 26, 52, 106, 242, 484, 996, 2x996 subcarriers
  - Trigger-based uplink: AP schedules client transmissions → reduces contention
- **MU-MIMO**: up to 8 spatial streams downlink (vs 4 in 802.11ac Wave 2); uplink MU-MIMO new in ax
- **BSS Coloring**: 6-bit color in PHY header; differentiate overlapping BSSes; allows spatial reuse (transmit even if detecting neighboring BSS at lower RSSI threshold)
- **Target Wake Time (TWT)**: AP schedules client wake intervals; saves battery (IoT, mobile)
- **1024-QAM**: 10 bits/symbol (vs 8 bits in 256-QAM); ~25% throughput increase in high-SNR conditions
- **Long OFDM Symbol**: 12.8 us (4x longer than 802.11ac); 0.8/1.6/3.2 us guard interval options; better for outdoor/multipath

### WiFi 6E (802.11ax in 6 GHz)

- 1200 MHz of new spectrum (varies by regulation): up to 59 new 20 MHz channels, 14x80 MHz, 7x160 MHz
- No legacy devices → clean spectrum; mandatory WPA3
- Out-of-Band Discovery: AP beacons on 2.4/5 GHz include 6 GHz info (reduced scanning overhead)
- Preferred Scanning Channel (PSC): subset of 20 MHz channels designated for active scanning; every 4th channel
- Range shorter than 5 GHz (higher frequency = more attenuation); best for high-density indoor

### Roaming (802.11r/k/v)

- **802.11r (Fast BSS Transition, FT)**: pre-authentication with target AP; reduces roam time from ~100ms to <50ms
  - Over-the-Air: client communicates directly with target AP
  - Over-the-DS: client communicates with target AP via current AP's distribution system
  - PMK-R0 → PMK-R1 key hierarchy; avoids full 802.1X re-auth
- **802.11k (Radio Resource Management)**: AP provides neighbor report; client knows where to roam without scanning all channels
- **802.11v (BSS Transition Management)**: AP suggests/forces client to roam to specific AP; load balancing, band steering
- Combined: k provides where, v provides when/why, r provides how (fast)

### Mesh Networking

- **802.11s**: mesh networking standard; HWMP (Hybrid Wireless Mesh Protocol) for path selection
- Multi-hop relaying; self-configuring, self-healing topology
- Commercial implementations: Google Nest WiFi, Eero, TP-Link Deco, Ubiquiti UniFi
- Backhaul: dedicated radio (tri-band: one radio for backhaul) vs shared (same radio for clients + backhaul)
- Practical limit: ~2-3 hops before latency/throughput degrades significantly

### WiFi 7 (802.11be - Extremely High Throughput)

- Max PHY rate: 46 Gbps (theoretical)
- **MLO (Multi-Link Operation)**: aggregate multiple bands/channels simultaneously (2.4 + 5 + 6 GHz); reduces latency via link selection + aggregation
- **4096-QAM**: 12 bits/symbol; ~20% throughput increase over 1024-QAM (requires very high SNR)
- **320 MHz channels**: double the widest WiFi 6 channel; only in 6 GHz band
- **16 spatial streams**: doubled from WiFi 6
- **Preamble puncturing**: transmit on 320 MHz but puncture (skip) sub-channels with interference
- **Multi-AP coordination**: coordinated spatial reuse, joint transmission; reduces inter-BSS interference
- **Restricted TWT**: guaranteed low-latency scheduling; targets real-time applications (AR/VR, gaming)

---

## 12. Network Security

### Firewalls

**Stateful Packet Inspection (SPI)**:
- Track connection state (TCP states, UDP pseudo-connections)
- Allow return traffic automatically based on state table
- Inspect: IP src/dst, ports, protocol, TCP flags, connection tracking
- iptables/nftables (Linux), PF (BSD), Windows Firewall

**Next-Generation Firewall (NGFW)**:
- Application-layer identification (L7 DPI); identify apps regardless of port (e.g., detect BitTorrent on port 443)
- User identity integration (LDAP, AD)
- IPS integrated; SSL/TLS inspection (decrypt, inspect, re-encrypt)
- URL filtering, threat intelligence feeds, sandboxing
- Vendors: Palo Alto (App-ID), Fortinet FortiGate, Check Point, Cisco Firepower

**Firewall Architectures**:
- Zone-based: interfaces assigned to zones; policies between zones
- Microsegmentation: per-workload firewall policies; east-west traffic inspection
- Distributed firewall: enforce at hypervisor/host level (NSX, Calico, Cilium)

### IDS/IPS

**Suricata**:
- Multi-threaded; supports IDS, IPS (inline), NSM (network security monitoring)
- Protocol detection independent of port; HTTP, TLS, DNS, SMB, etc.
- Lua scripting for custom detection logic
- EVE JSON logging: structured output → ELK/Splunk/Grafana
- Rule format compatible with Snort rules + extended keywords

**Snort**:
- Single-threaded (Snort 2); Snort 3 is multi-threaded with new rule syntax
- Large community ruleset; Talos-maintained commercial rules
- Preprocessors for protocol normalization

**Detection Methods**:
- Signature-based: match known patterns; fast, low false positives; misses zero-day
- Anomaly-based: statistical baseline; detects unknown attacks; higher false positives
- Protocol analysis: detect violations of RFC-defined behavior
- JA3/JA4 fingerprinting: TLS client fingerprint from ClientHello; detect malware, identify clients

### Microsegmentation

- Granular security policies at workload (VM, container, process) level
- Zero trust principle: deny by default, explicit allow
- Implementation: host-based (Cilium eBPF, Calico NetworkPolicy), hypervisor-based (NSX), proxy-based (Istio sidecar)
- Label/tag-based policies: "web-tier can talk to api-tier on port 8080" instead of IP-based rules
- Benefit: limit lateral movement (blast radius) after compromise

### Zero Trust Network Access (ZTNA)

- "Never trust, always verify" — no implicit trust based on network location
- Principles:
  1. Verify identity (strong authn: MFA, device posture, certificate)
  2. Least privilege access (per-resource, per-session)
  3. Assume breach (continuous validation, micro-perimeter)
- **BeyondCorp (Google)**: pioneered zero trust; access based on user + device trust, not network
- **SDP (Software-Defined Perimeter)**: single-packet authorization (SPA) to cloak infrastructure
- Implementations: Zscaler ZPA, Cloudflare Access, Tailscale ACLs, Teleport, Pomerium
- Per-application access (not network-level); replace VPN for remote access

---

## 13. Monitoring & Observability

### SNMP (Simple Network Management Protocol)

- v1/v2c: community strings (plaintext); read-only, read-write
- **v3 (RFC 3414)**: USM (User-based Security Model): authentication (MD5/SHA) + encryption (DES/AES)
- MIBs (Management Information Base): hierarchical OID tree; standard (IF-MIB, HOST-RESOURCES-MIB) + vendor-specific
- Operations: GET, GETNEXT, GETBULK, SET, TRAP (async notification), INFORM (acknowledged trap)
- Polling interval: typically 5 min for counters, 1 min for status
- Limitations: polling overhead at scale; counter wraps (32-bit ifInOctets at 10G = 3.4s); use 64-bit HC counters (IF-MIB)
- SNMP traps for event-driven monitoring; trap receiver processes and alerts

### NetFlow / sFlow / IPFIX

**NetFlow (Cisco)**:
- v5: fixed format, IPv4 only
- v9 (RFC 3954): template-based, extensible, IPv6 support
- Records: src/dst IP, ports, protocol, bytes, packets, interfaces, TCP flags, ToS
- Sampled or unsampled; sampled reduces CPU load at cost of accuracy

**IPFIX (RFC 7011)**:
- "NetFlow v10"; IETF standard; template-based like v9 but with Information Elements (IEs)
- Variable-length fields, structured data, enterprise-specific IEs
- Biflow: single record for both directions

**sFlow (RFC 3176)**:
- Sampling-based: 1-in-N packets sampled + counter polling
- Multi-vendor support; wire-speed on hardware (ASIC samples in data plane)
- Lower CPU impact than NetFlow; statistically representative at scale
- Sample includes packet header (up to 128 bytes) for L7 visibility

### OpenTelemetry (OTel)

- Unified observability framework: traces, metrics, logs
- **Collector**: receives, processes, exports telemetry data; pipelines (receivers → processors → exporters)
- **OTLP (OpenTelemetry Protocol)**: gRPC or HTTP; the standard export protocol
- **SDKs**: instrument applications in Go, Java, Python, JS, .NET, etc.
- **Auto-instrumentation**: agent/library injects spans without code changes (Java agent, Python auto-instrumentation)
- Replaces/unifies: Jaeger, Zipkin, Prometheus client libraries (in theory)
- Context propagation: W3C TraceContext (traceparent header), B3 (Zipkin), Jaeger headers
- Network context: emerging support for eBPF-based network observability (Cilium Hubble, Pixie)

### Grafana / Prometheus

**Prometheus**:
- Pull-based metrics collection; scrapes /metrics endpoints (HTTP)
- PromQL: powerful query language; rate(), histogram_quantile(), aggregation operators
- Time series DB: local storage (TSDB) or remote write to Thanos/Cortex/Mimir for long-term + HA
- Service discovery: Kubernetes, Consul, DNS, file-based, EC2, etc.
- Recording rules: precompute expensive queries; alerting rules: fire alerts to Alertmanager

**Grafana**:
- Visualization platform; dashboards for Prometheus, Loki (logs), Tempo (traces), InfluxDB, Elasticsearch, etc.
- Alerting: unified alerting across data sources; notification channels (Slack, PagerDuty, Discord, email)
- Grafana Loki: log aggregation (like Prometheus for logs); LogQL; stores labels not full text (cheaper)
- Grafana Tempo: distributed tracing backend; integrates with OTel

### Packet Capture

**tcpdump**:
- CLI packet capture; libpcap-based
- BPF filters: `tcpdump -i eth0 'tcp port 443 and host 10.0.0.1'`
- Write to pcap file: `-w capture.pcap`; read back: `-r capture.pcap`
- Useful flags: `-n` (no DNS resolution), `-v/-vv/-vvv` (verbosity), `-e` (link layer), `-X` (hex+ASCII)
- Ring buffer: `-C` (file size) + `-W` (file count) for continuous capture

**Wireshark / tshark**:
- Deep protocol dissectors (3000+ protocols); GUI (Wireshark) and CLI (tshark)
- Display filters: `tls.handshake.type == 1` (ClientHello), `http.request.method == "POST"`
- Follow stream: reassemble TCP/UDP/TLS sessions
- Statistics: conversations, endpoints, protocol hierarchy, IO graphs
- Remote capture: ssh | wireshark pipeline, or dumpcap with capture filters

**eBPF-based**:
- XDP (eXpress Data Path): process packets at NIC driver level; fastest possible in-kernel processing
- tc (traffic control) BPF: attach at qdisc layer; more features than XDP (can access full sk_buff)
- Tools: bpftrace, bcc (BPF Compiler Collection), Cilium Hubble (Kubernetes network observability)
- Advantages: programmable, low overhead, no packet copy to userspace for simple operations

---

## 14. QoS (Quality of Service)

### DiffServ (Differentiated Services, RFC 2474)

- DSCP (6 bits in IP ToS byte): 64 codepoints
- Per-Hop Behaviors (PHBs):
  - **EF (Expedited Forwarding, DSCP 46)**: low latency, low jitter, low loss; for VoIP/real-time
  - **AF (Assured Forwarding)**: 4 classes (AF1x-AF4x), 3 drop precedence each; e.g., AF41 = class 4, low drop
  - **CS (Class Selector)**: backward compatible with IP Precedence; CS0-CS7
  - **Default/BE (Best Effort, DSCP 0)**
- Trust boundary: mark DSCP at network edge; interior devices honor markings
- DiffServ vs IntServ: DiffServ is aggregate (per-class), scalable; IntServ (RSVP) is per-flow, doesn't scale

### Traffic Shaping vs Policing

**Shaping (egress)**:
- Buffers excess traffic; delays packets to conform to rate
- Token bucket: tokens refill at CIR (Committed Information Rate); burst up to CBS (Committed Burst Size)
- Dual token bucket: CIR/CBS + PIR/PBS (Peak Information Rate / Peak Burst Size); excess marked or queued
- Smooths traffic; adds latency under congestion; used at customer-facing interfaces

**Policing (ingress or egress)**:
- Drops or re-marks excess traffic immediately; no buffering
- Single-rate (srTCM, RFC 2697) or two-rate (trTCM, RFC 2698) three-color marking
- Conform (green) / Exceed (yellow) / Violate (red) actions: transmit, re-mark, drop
- Used at provider edge to enforce SLA rates

### Queue Management

**Tail Drop**: default; drop newest packets when queue full; causes global TCP synchronization (multiple flows back off simultaneously)

**RED (Random Early Detection)**: randomly drop packets before queue is full; probability increases as queue grows; different flows affected at different times → avoids synchronization

**WRED (Weighted RED)**: RED with different thresholds per DSCP/IP Precedence; higher priority → higher minimum threshold (later drops)

**CoDel (Controlled Delay, RFC 8289)**: targets queueing delay, not queue size; drops if per-packet sojourn time exceeds target (5ms default) for interval (100ms); drop rate increases until delay is controlled. Not biased by flow rate.

**FQ-CoDel (Fair Queuing + CoDel)**: combines CoDel with stochastic fair queuing; per-flow fairness + low latency; default qdisc in Linux since 4.x; excellent for bufferbloat mitigation

**CAKE (Common Applications Kept Enhanced)**: evolution of FQ-CoDel; adds per-host fairness, NAT-aware, link-layer compensation (ATM, PPPoE), shaping; ideal for home gateways

**ECN integration**: modern AQMs (CoDel, PIE) can mark ECN instead of dropping; TCP/QUIC react to marks → lower latency than drop-based signaling

---

## 15. Key Textbooks & References

### Foundational Texts

- **Tanenbaum & Wetherall, "Computer Networks" (6th ed.)**: comprehensive layered approach; covers physical → application; good breadth, accessible; standard undergrad text
- **Kurose & Ross, "Computer Networking: A Top-Down Approach" (8th ed.)**: starts from application layer; strong on Internet architecture, congestion control, security fundamentals; excellent for building intuition
- **Peterson & Davie, "Computer Networks: A Systems Approach" (6th ed.)**: systems perspective; deeper on protocol design rationale; free online version; covers SDN, data center networking
- **Stevens, "TCP/IP Illustrated, Volume 1" (2nd ed., by Fall & Stevens)**: definitive TCP/IP reference; packet-level analysis; essential for anyone doing protocol implementation/debugging
- **Stevens, "TCP/IP Illustrated, Volume 2"**: BSD kernel implementation of TCP/IP; dated but foundational for understanding networking code
- **Stevens, "Unix Network Programming" (3rd ed.)**: sockets API bible; covers TCP/UDP, I/O multiplexing, threads, advanced topics

### Advanced / Specialized

- **Doyle & Carroll, "Routing TCP/IP, Volume 1 & 2"**: Cisco-oriented but deep; OSPF, BGP, redistribution, policy; standard for CCIE preparation
- **Halabi, "Internet Routing Architectures"**: BGP design patterns; multihoming, traffic engineering, ISP architecture
- **Perlman, "Interconnections" (2nd ed.)**: bridging, routing, fundamental algorithms; written by STP inventor
- **Comer, "Internetworking with TCP/IP" (6th ed.)**: balanced treatment; stronger on protocol specification details
- **Clark, "Designing an Internet"**: Dave Clark (Internet architect); design philosophy, architectural principles, tussle in cyberspace

### Research & RFCs

- **RFC Editor (rfc-editor.org)**: primary source for all Internet standards
- **IETF Datatracker**: drafts, working groups, meeting materials
- Key RFCs to know by heart: 791 (IPv4), 793 (TCP), 2460 (IPv6), 4271 (BGP), 5246 (TLS 1.2), 8446 (TLS 1.3), 9000 (QUIC), 9114 (HTTP/3), 7348 (VXLAN)
- ACM SIGCOMM, IEEE INFOCOM, USENIX NSDI: top networking research conferences
- Google Scholar alerts on: BBR congestion control, SRv6, QUIC measurements, BGP security, WiFi 7

---

## Quick Diagnostic Reference

### Common Troubleshooting Commands

```bash
# Layer 1-2
ethtool eth0                    # link status, speed, duplex, errors
ethtool -S eth0                 # NIC statistics (drops, errors, CRC)
ip link show                    # interface state, MTU, MAC
bridge fdb show                 # MAC address table (Linux bridge)
lldpcli show neighbors          # LLDP neighbor info

# Layer 3
ip route show table all         # routing table (all tables)
ip -6 route show                # IPv6 routes
traceroute -I <target>          # ICMP traceroute
mtr <target>                    # combines ping + traceroute; live
ip neighbor show                # ARP/NDP cache

# Layer 4
ss -tunapl                      # socket statistics (replaces netstat)
ss -ti                          # TCP internal info (cwnd, rtt, retransmits)
nstat -az                       # kernel network statistics (TCP retransmits, etc.)

# DNS
dig +trace example.com          # full iterative resolution
dig +dnssec example.com         # DNSSEC validation
dig @1.1.1.1 +https example.com # DoH query
kdig +tls @1.1.1.1 example.com  # DoT query (knot-dnsutils)

# TLS
openssl s_client -connect host:443 -servername host  # TLS handshake debug
openssl x509 -in cert.pem -text -noout                # certificate details
testssl.sh <host>               # comprehensive TLS audit

# Performance
iperf3 -c <server> -P 8        # TCP throughput (8 parallel streams)
iperf3 -c <server> -u -b 10G   # UDP throughput test
curl -w "@curl-format.txt" -o /dev/null -s <url>  # HTTP timing breakdown

# Capture
tcpdump -i eth0 -w /tmp/cap.pcap 'tcp port 443'
tshark -r cap.pcap -Y 'tls.handshake.type==1' -T fields -e tls.handshake.extensions.server_name
```

### Performance Tuning Checklist

1. **NIC**: verify link speed/duplex, enable hardware offload (TSO, GRO, LRO), RSS (Receive Side Scaling), interrupt coalescing
2. **TCP**: tune rmem/wmem buffers (net.ipv4.tcp_rmem/wmem), enable BBR (`net.ipv4.tcp_congestion_control=bbr`), enable ECN
3. **MTU**: jumbo frames end-to-end if possible; verify with PMTUD
4. **Qdisc**: FQ-CoDel or CAKE instead of pfifo_fast; `tc qdisc replace dev eth0 root fq_codel`
5. **Conntrack**: increase nf_conntrack_max for high-connection-count servers; or bypass conntrack for specific flows
6. **IRQ affinity**: pin NIC interrupts to specific CPUs; avoid all interrupts on CPU 0
7. **NUMA**: ensure NIC and application on same NUMA node; avoid cross-socket memory access
8. **Kernel bypass**: DPDK, AF_XDP, io_uring for extreme performance requirements (100G+)

---

*This document covers networking at PhD-level depth. For implementation specifics in any area, cross-reference the relevant RFCs and textbooks listed above.*
