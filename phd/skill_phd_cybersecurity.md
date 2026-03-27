---
name: Top 10 University PhD-Level Cybersecurity Knowledge
description: Top 10 uni PhD — crypto, offensive/defensive, cloud, IoT, compliance, MITRE ATT&CK
type: feedback
---

# Top 10 University PhD-Level Cybersecurity Knowledge Base

**Curriculum internalized from:** MIT, Stanford, CMU, Georgia Tech, Berkeley, Oxford, ETH Zurich, University of Maryland, UIUC, Imperial College London

## 1. Network Security

### 1.1 TCP/IP Attack Surface

**TCP Session Hijacking**: Attacker predicts or sniffs TCP sequence numbers to inject packets into an established session. Mitigations: randomized ISNs (RFC 6528), encrypted transport (TLS), TCP-AO (RFC 5925) replacing TCP-MD5.

**SYN Flood (CVE-1999-0116 class)**: Half-open connections exhaust server backlog. Mitigations: SYN cookies (Bernstein), rate limiting, `tcp_syncookies=1`, hardware offload. Modern kernels use SYN cookies automatically when backlog overflows.

**TCP Reset Attack**: Off-path attacker sends RST with guessed sequence number. Particularly dangerous for long-lived BGP sessions. Mitigation: TCP-MD5 (RFC 2385, deprecated) -> TCP-AO (RFC 5925), or IPsec.

**IP Spoofing**: Forging source IP. BCP38/RFC 2827 (ingress filtering) and RFC 3704 (multihomed networks) are the defenses. uRPF (unicast Reverse Path Forwarding) in strict or feasible-path mode.

**ICMP Attacks**: Smurf (broadcast amplification, largely dead), redirect attacks (ICMP type 5 to reroute traffic), PMTUD black holes. Mitigate: disable ICMP redirects, `net.ipv4.conf.all.accept_redirects=0`.

**ARP Spoofing/Cache Poisoning**: Layer 2 MITM. Defenses: Dynamic ARP Inspection (DAI) on managed switches, static ARP entries for critical hosts, 802.1X port authentication, ARP monitoring (arpwatch).

### 1.2 BGP Hijacking

**Mechanics**: BGP trusts route announcements by default. Attacker (or misconfigured AS) announces more-specific prefixes to attract traffic. Famous incidents: Pakistan Telecom/YouTube (2008), Rostelecom hijacking (2020).

**Attack Types**:
- **Prefix hijacking**: Announce someone else's prefix from your AS
- **Sub-prefix hijacking**: Announce more-specific route (e.g., /25 vs /24) — always preferred by longest-match routing
- **Path manipulation**: AS-path prepending or AS-path shortening to influence route selection
- **Route leak**: Propagating learned routes to unintended neighbors (RFC 7908)

**Defenses**:
- **RPKI (Resource Public Key Infrastructure)**: ROAs (Route Origin Authorizations) bind prefixes to authorized origin ASes. ROV (Route Origin Validation) filters invalid origins. Adoption ~40% of routes globally as of 2025.
- **BGPsec (RFC 8205)**: Cryptographic path validation. Each AS signs its segment. Computationally expensive, minimal deployment.
- **IRR (Internet Routing Registry)**: RPSL-based prefix filtering. Inconsistent data quality.
- **ASPA (AS Provider Authorization)**: Draft standard for preventing route leaks. Complements RPKI.
- **BGP Monitoring**: RIPE RIS, RouteViews, BGPStream for real-time detection.

### 1.3 DNS Security

**DNS Cache Poisoning (Kaminsky Attack, 2008)**: Flood recursive resolver with forged responses with guessed TXID + source port. Birthday attack on 16-bit TXID. Mitigations: source port randomization (Kaminsky patch), 0x20 encoding (random case in query name), DNSSEC.

**DNS Amplification DDoS**: Open resolvers + spoofed source IP + ANY queries = 50-70x amplification. Mitigations: BCP38, Response Rate Limiting (RRL), disabling open recursion.

**DNSSEC**:
- Chain of trust from root (.) -> TLD -> zone
- Record types: RRSIG (signature), DNSKEY (public key), DS (delegation signer), NSEC/NSEC3 (authenticated denial of existence)
- KSK (Key Signing Key) and ZSK (Zone Signing Key) separation
- NSEC3 prevents zone walking but is vulnerable to offline dictionary attacks
- Gotcha: DNSSEC does not encrypt — only authenticates. Use DoH/DoT for confidentiality

**DNS over HTTPS (DoH, RFC 8484) / DNS over TLS (DoT, RFC 7858)**: Encrypt DNS queries. DoH uses port 443 (hard to block), DoT uses port 853. Privacy benefit but complicates enterprise security monitoring. DNS over QUIC (DoQ, RFC 9250) emerging.

**DNS Rebinding**: Attacker's DNS server alternates between attacker IP and internal IP, bypassing same-origin policy to access internal services from browser. Mitigation: DNS pinning, validate Host header, internal network segmentation.

### 1.4 TLS/mTLS and Certificate Pinning

**TLS 1.3 (RFC 8446)**:
- 1-RTT handshake (vs 2-RTT in TLS 1.2), 0-RTT resumption (with replay risk)
- Only AEAD ciphers: AES-128-GCM, AES-256-GCM, ChaCha20-Poly1305
- Key exchange: ECDHE (x25519, P-256) or FFDHE only. No RSA key exchange (forward secrecy mandatory)
- Server sends EncryptedExtensions — less metadata in cleartext
- Removed: RSA key transport, static DH, CBC mode ciphers, compression, renegotiation
- ECH (Encrypted Client Hello): Encrypts SNI to prevent traffic analysis. Uses HPKE.

**mTLS (Mutual TLS)**:
- Both client and server present certificates
- Used in service mesh (Istio, Linkerd auto-rotate certs via SPIFFE/SPIRE)
- Client cert validation: check chain, revocation (CRL/OCSP), SAN matching
- Common in Zero Trust architectures for service-to-service auth

**Certificate Pinning**:
- **HPKP (HTTP Public Key Pinning)**: Deprecated (RFC 7469) — too dangerous, self-DoS risk
- **Application-level pinning**: Pin leaf cert, intermediate, or SPKI hash in mobile apps
- Android: `network_security_config.xml` with `<pin-set>` — pins SHA-256 of SubjectPublicKeyInfo
- iOS: `NSPinnedDomains` in Info.plist or via TrustKit
- Best practice: Pin intermediate CA cert (not leaf) to allow rotation. Include backup pin.
- **Certificate Transparency (CT)**: All CAs must log certs to public append-only logs. Monitors (e.g., crt.sh) detect misissued certs. Expect-CT header. SCT (Signed Certificate Timestamp) required.

**OCSP Stapling**: Server fetches OCSP response and includes it in TLS handshake. Avoids client-side OCSP check latency and privacy leak. OCSP Must-Staple extension forces stapling.

---

## 2. Application Security

### 2.1 OWASP Top 10 (2021) Deep Dive

**A01:2021 — Broken Access Control** (moved from #5):
- IDOR (Insecure Direct Object Reference): Predictable resource IDs without authorization checks. Test: change `user_id=123` to `user_id=124`.
- Privilege escalation: Horizontal (access peer's data) and vertical (access admin functions).
- Missing function-level access control: Admin endpoints accessible to regular users.
- CORS misconfiguration: `Access-Control-Allow-Origin: *` with credentials.
- Force browsing: Accessing `/admin/` without authentication.
- Mitigations: Default deny, server-side enforcement, ownership checks, parameterized queries for resource access, centralized access control module.

**A02:2021 — Cryptographic Failures** (was Sensitive Data Exposure):
- Data in transit: Enforce TLS, HSTS with preload, no mixed content.
- Data at rest: AES-256-GCM for encryption, Argon2id/bcrypt for passwords (never MD5/SHA1).
- Key management: HSMs for production keys, envelope encryption, rotate regularly.
- Weak algorithms: MD5, SHA1, DES, 3DES, RC4 — all broken or deprecated.
- Side channels: Timing attacks on string comparison — use constant-time comparison (`crypto.timingSafeEqual`).

**A03:2021 — Injection**:
- SQL injection: Union-based, blind (boolean/time), error-based, second-order. Mitigations: parameterized queries (prepared statements), ORM with care (raw queries still vulnerable), stored procedures (if no dynamic SQL), least-privilege DB accounts.
- NoSQL injection: MongoDB `{$gt: ""}` in JSON. Use `mongo-sanitize` or explicit type checking.
- OS command injection: `child_process.exec(userInput)` — use `execFile` with args array.
- LDAP injection: Escape special chars `(`, `)`, `*`, `\`, NUL.
- Template injection (SSTI): Jinja2 `{{config}}`, Pug, EJS. Sandbox templates, don't pass user input to template engine.
- Expression Language injection: Spring EL, OGNL (Struts2 CVE-2017-5638).

**A04:2021 — Insecure Design**:
- Threat modeling: STRIDE (Spoofing, Tampering, Repudiation, Information Disclosure, DoS, Elevation), PASTA, attack trees.
- Secure design patterns: Input validation at trust boundaries, defense in depth, fail-safe defaults, least privilege, separation of duties.
- Business logic flaws: Race conditions in financial transactions, coupon reuse, negative quantity in cart.

**A05:2021 — Security Misconfiguration**:
- Default credentials, unnecessary features enabled, verbose error messages, missing security headers, open cloud storage buckets.
- XML External Entity (XXE): Now part of this category. Disable DTD processing: `factory.setFeature("http://apache.org/xml/features/disallow-doctype-decl", true)`.
- HTTP security headers: CSP, X-Content-Type-Options, X-Frame-Options (superseded by CSP frame-ancestors), Referrer-Policy, Permissions-Policy.

**A06:2021 — Vulnerable and Outdated Components**:
- SCA (Software Composition Analysis): Snyk, Dependabot, Trivy, Grype.
- SBOM (Software Bill of Materials): CycloneDX, SPDX formats. Executive Order 14028 mandates for US gov suppliers.
- Supply chain attacks: event-stream (2018), ua-parser-js (2021), codecov (2021), xz/liblzma (2024, CVE-2024-3094).
- Lock files: `package-lock.json`, `Cargo.lock`, `poetry.lock` — always commit.

**A07:2021 — Identification and Authentication Failures**:
- Credential stuffing: Rate limit, CAPTCHA, account lockout (with care — DoS vector), breached password lists (HIBP).
- Session management: Secure, HttpOnly, SameSite cookies. Regenerate session ID after login. Absolute and idle timeouts.
- MFA bypass: SIM swapping, SS7 attacks, real-time phishing proxies (evilginx2). Use FIDO2/WebAuthn.
- Password storage: Argon2id (winner of PHC), bcrypt (cost 12+), scrypt. Salt per user, pepper (server-side secret).

**A08:2021 — Software and Data Integrity Failures** (new):
- CI/CD pipeline poisoning: Compromised build dependencies, malicious GitHub Actions.
- Insecure deserialization: Java (ObjectInputStream), Python (pickle), PHP (unserialize), .NET (BinaryFormatter). Use safe alternatives (JSON, protobuf) or whitelist classes.
- Code signing: Sign releases, verify signatures. Sigstore/cosign for containers.
- Auto-update without integrity verification.

**A09:2021 — Security Logging and Monitoring Failures**:
- Log injection: Newline characters creating fake log entries. Sanitize or use structured logging (JSON).
- What to log: Authentication events, authorization failures, input validation failures, application errors, admin actions.
- What NOT to log: Passwords, tokens, PII (or mask/hash).
- Alerting: Define SLOs for detection and response time.

**A10:2021 — Server-Side Request Forgery (SSRF)**:
- Access internal services (metadata endpoints, internal APIs) via server-side HTTP requests.
- Cloud metadata SSRF: `http://169.254.169.254/latest/meta-data/` (AWS), `http://metadata.google.internal/` (GCP).
- Bypasses: IP decimal encoding, IPv6, DNS rebinding, redirect chains, URL parser differentials.
- Mitigations: Allowlist outbound destinations, block RFC 1918 ranges, disable HTTP redirects, use IMDSv2 (AWS — requires token).

### 2.2 SAST/DAST/IAST and Fuzzing

**SAST (Static Application Security Testing)**:
- Analyzes source code without execution. High false-positive rate (30-70%).
- Techniques: Taint analysis (track user input to dangerous sinks), control flow analysis, data flow analysis, pattern matching.
- Tools: Semgrep (rule-based, low FP), CodeQL (GitHub, query-based, very powerful), SonarQube, Checkmarx, Fortify.
- Limitations: Can't detect runtime config issues, business logic flaws, or authentication bypasses.

**DAST (Dynamic Application Security Testing)**:
- Black-box testing of running application. Tests real attack vectors but limited coverage.
- Tools: OWASP ZAP, Burp Suite (Pro scanner), Nuclei (template-based), Nikto.
- Crawling + active scanning. Authenticated scanning for better coverage.

**IAST (Interactive Application Security Testing)**:
- Agent instrumented inside running application. Combines SAST + DAST benefits.
- Monitors actual data flow at runtime. Low false positive rate.
- Tools: Contrast Security, Hdiv, Seeker.
- Limitation: Only covers exercised code paths.

**Fuzzing**:
- **Coverage-guided fuzzing**: AFL++, libFuzzer, Honggfuzz. Instrument binary, mutate inputs, maximize code coverage.
- **Grammar-based fuzzing**: Generate structured inputs (Peach, Dharma, Domato for DOM).
- **Protocol fuzzing**: Boofuzz (successor to Sulley) for network protocols.
- **OSS-Fuzz**: Google's continuous fuzzing service for open-source. Found 10,000+ bugs.
- **Sanitizers**: ASan (address), MSan (memory), UBSan (undefined behavior), TSan (thread). Use with fuzzers.
- **Differential fuzzing**: Compare outputs of two implementations with same input.

**Taint Analysis**:
- **Sources**: User input (request params, headers, body, file uploads, env vars).
- **Sinks**: SQL queries, OS commands, file paths, HTML output, eval(), deserialization.
- **Propagation**: Track taint through assignments, string operations, function calls.
- **Sanitizers**: Functions that neutralize taint (parameterized queries, HTML encoding, path canonicalization).
- Tools: FlowDroid (Android), Joern (C/C++), CodeQL taint tracking queries.

---

## 3. Cryptography

### 3.1 Symmetric Cryptography

**AES (Advanced Encryption Standard)**:
- Block cipher: 128-bit blocks, 128/192/256-bit keys.
- SubBytes (S-box), ShiftRows, MixColumns, AddRoundKey. 10/12/14 rounds.
- Hardware acceleration: AES-NI on x86, ARMv8 Cryptographic Extensions.

**AES Modes of Operation**:
- **ECB (Electronic Codebook)**: NEVER use. Identical plaintext blocks -> identical ciphertext blocks. The penguin problem.
- **CBC (Cipher Block Chaining)**: XOR with previous ciphertext block + IV. Padding oracle attacks (Vaudenay 2002, POODLE). Not parallelizable encryption.
- **CTR (Counter)**: Block cipher -> stream cipher. Parallelizable. Nonce reuse = catastrophic (XOR of plaintexts). No authentication.
- **GCM (Galois/Counter Mode)**: CTR + GHASH for authentication. AEAD. 96-bit nonce (MUST be unique per key). Most widely used modern mode. Nonce reuse leaks authentication key (Joux "forbidden attack").
- **CCM**: CTR + CBC-MAC. Used in 802.11i (WPA2). Two-pass (slower than GCM).
- **XTS**: For disk encryption (not general purpose). Tweakable block cipher.
- **SIV (Synthetic IV, RFC 5297)**: Nonce-misuse resistant. Deterministic if nonce reused (leaks equality only). AES-GCM-SIV (RFC 8452) is the modern choice when nonce reuse is a concern.

**ChaCha20-Poly1305 (RFC 8439)**:
- Stream cipher (ChaCha20) + MAC (Poly1305). AEAD.
- No AES-NI needed — fast in software (ARM, mobile, embedded).
- Used in TLS 1.3, WireGuard, SSH.
- 256-bit key, 96-bit nonce, 32-bit counter. 64-byte blocks.
- XChaCha20: Extended nonce (192-bit) via HChaCha20 derivation.

**Key Derivation Functions**:
- **HKDF (RFC 5869)**: Extract-then-expand. For deriving keys from high-entropy input (DH shared secrets).
- **PBKDF2**: Iterate HMAC. Minimum 600,000 iterations (OWASP 2023) for passwords. GPU-friendly (weakness).
- **Argon2id (RFC 9106)**: Winner of Password Hashing Competition. Memory-hard (resists GPU/ASIC). Hybrid of Argon2i (side-channel resistant) and Argon2d (GPU resistant). Recommended: 64MB memory, 3 iterations, 4 parallelism.
- **bcrypt**: Blowfish-based. Cost factor 12+. Max 72 bytes input (truncation risk with long passwords — pre-hash with SHA-256). Still acceptable.
- **scrypt**: Memory-hard. Parameters: N (CPU/memory cost), r (block size), p (parallelism). Less tunable than Argon2.

### 3.2 Asymmetric Cryptography

**RSA**:
- Security based on integer factorization hardness.
- Key generation: Two large primes p, q. n = p*q. e (commonly 65537). d = e^-1 mod phi(n).
- PKCS#1 v1.5 padding: Vulnerable to Bleichenbacher's attack (1998). Avoid for new systems.
- OAEP (Optimal Asymmetric Encryption Padding): Use MGF1 with SHA-256.
- PSS (Probabilistic Signature Scheme): Preferred for signatures over PKCS#1 v1.5.
- Key sizes: 2048-bit minimum (NIST through 2030), 3072-bit recommended, 4096-bit for long-term.
- Performance: Slow. Typically used for key exchange/wrapping, not bulk encryption.

**Elliptic Curve Cryptography (ECC)**:
- Security based on Elliptic Curve Discrete Logarithm Problem (ECDLP).
- 256-bit ECC ~ 3072-bit RSA security. Much smaller keys and signatures.
- **P-256 (secp256r1/prime256v1)**: NIST curve. Widely deployed (TLS, JWT). Concerns about seed generation ("nothing-up-my-sleeve" controversy).
- **P-384 (secp384r1)**: Required for NSA Suite B / CNSA 1.0 at TOP SECRET level.
- **secp256k1**: Bitcoin curve. Chosen for efficiency, no NIST involvement.
- **Curve25519 / X25519**: Bernstein. Montgomery curve for ECDH. Constant-time, misuse-resistant. Used in TLS 1.3, Signal, WireGuard.
- **Ed25519**: Edwards curve for EdDSA signatures. Deterministic (no nonce generation — avoids Sony PS3 ECDSA nonce reuse disaster). 64-byte signatures. Fast verification.
- **Ed448**: 224-bit security level. RFC 8032.

**ECDSA vs EdDSA**:
- ECDSA requires high-quality randomness for nonce k. If k is reused or biased, private key is recoverable (Sony PlayStation 3 hack, many Bitcoin wallet thefts).
- EdDSA (Ed25519): Deterministic nonce derived from private key + message hash. Immune to nonce reuse attacks. Faster, simpler, safer.
- RFC 6979: Deterministic ECDSA (mitigates nonce issue but adds complexity).

### 3.3 Hash Functions and MACs

**SHA-2 Family**: SHA-256, SHA-384, SHA-512, SHA-512/256. Merkle-Damgard construction. No practical attacks. SHA-256 standard for most uses.

**SHA-3 (Keccak)**: Sponge construction. Not Merkle-Damgard — immune to length extension attacks by design. SHAKE128/SHAKE256 are XOFs (extendable output functions). Less hardware support than SHA-2 currently.

**BLAKE2 / BLAKE3**: Faster than SHA-256 in software. BLAKE2b (optimized for 64-bit), BLAKE2s (32-bit). BLAKE3 is a Merkle tree hash — parallelizable, extremely fast. Used in Bao, many modern systems.

**Broken hashes**: MD5 (collision in seconds, Flame malware used MD5 collision for code signing), SHA-1 (SHAttered attack 2017, chosen-prefix collision 2020). Never use for security.

**HMAC (RFC 2104)**: `HMAC(K, m) = H((K' XOR opad) || H((K' XOR ipad) || m))`. Secure even if hash has collision weaknesses (but don't use MD5). Used in TLS, API authentication, JWT.

**Length Extension Attack**: MD5, SHA-1, SHA-256 are vulnerable. Attacker knowing H(secret||message) and length can compute H(secret||message||padding||extension) without knowing secret. HMAC, SHA-3, SHA-512/256, BLAKE2 are immune.

### 3.4 Digital Signatures and PKI

**Digital Signature Schemes**:
- RSA-PSS: Probabilistic, provably secure in ROM. Preferred over PKCS#1v1.5 signatures.
- ECDSA: Compact signatures. Nonce-sensitive (use RFC 6979).
- EdDSA (Ed25519, Ed448): Deterministic, fast, safe defaults. Recommended for new systems.
- Schnorr signatures: Basis for EdDSA. Linearly aggregatable (Musig2 in Bitcoin Taproot).

**PKI (Public Key Infrastructure)**:
- Certificate hierarchy: Root CA -> Intermediate CA -> Leaf cert. Root CAs in trust stores.
- X.509v3 certificates: Subject, Issuer, SAN (Subject Alternative Name), Key Usage, Extended Key Usage, CRL Distribution Points, Authority Information Access.
- Certificate lifecycle: CSR generation -> CA signing -> deployment -> renewal/revocation.
- **Revocation**: CRL (Certificate Revocation List — bulky, slow updates), OCSP (Online Certificate Status Protocol — privacy issue, latency), OCSP stapling (server includes fresh OCSP response), CRLite (compressed revocation data, Firefox).
- **Certificate Transparency (RFC 6962)**: Append-only Merkle tree logs. All publicly trusted CAs must submit. SCTs (Signed Certificate Timestamps) prove inclusion. Monitors detect misissued certs.
- **ACME (RFC 8555)**: Let's Encrypt protocol. Automated cert issuance and renewal. Domain validation via HTTP-01, DNS-01, TLS-ALPN-01 challenges.
- **Short-lived certs**: 90-day (Let's Encrypt) moving toward even shorter. Reduces revocation need.

### 3.5 Post-Quantum Cryptography

**The Threat**: Shor's algorithm breaks RSA, ECC, DH in polynomial time on a sufficiently large quantum computer. Grover's algorithm halves symmetric key security (AES-256 -> 128-bit security — still safe).

**NIST Post-Quantum Standards (finalized 2024)**:

**ML-KEM (FIPS 203, formerly CRYSTALS-Kyber)** — Key Encapsulation:
- Lattice-based (Module-LWE problem).
- Three security levels: ML-KEM-512 (128-bit), ML-KEM-768 (192-bit), ML-KEM-1024 (256-bit).
- Public key ~800-1568 bytes, ciphertext ~768-1568 bytes. Fast.
- Already deployed: Chrome/Cloudflare hybrid X25519+ML-KEM-768 in TLS, Signal PQXDH protocol.

**ML-DSA (FIPS 204, formerly CRYSTALS-Dilithium)** — Digital Signatures:
- Lattice-based (Module-LWE + Module-SIS).
- ML-DSA-44 (128-bit), ML-DSA-65 (192-bit), ML-DSA-87 (256-bit).
- Signatures ~2.4-4.6 KB. Larger than ECDSA but reasonable.

**SLH-DSA (FIPS 205, formerly SPHINCS+)** — Stateless Hash-Based Signatures:
- Conservative choice — security relies only on hash function security.
- Large signatures (~8-50 KB) but minimal assumptions.
- Backup option if lattice assumptions broken.

**FN-DSA (formerly FALCON)** — Compact Lattice Signatures:
- NTRU lattice-based. Smallest PQ signatures (~666-1280 bytes).
- Complex implementation (requires constant-time Gaussian sampling). Standardization in progress.

**Hybrid Approach**: Combine classical + PQ algorithms during transition. E.g., X25519 + ML-KEM-768 for key exchange. If either is secure, the combination is secure.

**Harvest Now, Decrypt Later**: Adversaries recording encrypted traffic today to decrypt with future quantum computers. Motivates early PQ migration for long-secrecy data.

**CNSA 2.0 (NSA)**: Timeline for US government PQ migration. ML-KEM-1024 and ML-DSA-87 mandatory by 2030-2035.

---

## 4. Offensive Security

### 4.1 MITRE ATT&CK Framework

**Structure**: Matrices (Enterprise, Mobile, ICS) x Tactics x Techniques x Sub-techniques x Procedures.

**14 Enterprise Tactics (kill chain order)**:
1. **Reconnaissance** (TA0043): Active scanning, search open databases, phishing for information.
2. **Resource Development** (TA0042): Acquire infrastructure, compromise accounts, develop capabilities.
3. **Initial Access** (TA0001): Phishing (T1566), exploit public-facing app (T1190), supply chain compromise (T1195), valid accounts (T1078).
4. **Execution** (TA0002): Command/scripting interpreter (T1059), exploitation for client execution, user execution.
5. **Persistence** (TA0003): Boot/logon autostart, scheduled tasks, implant container image, valid accounts.
6. **Privilege Escalation** (TA0004): Exploitation for privilege escalation, process injection (T1055), access token manipulation.
7. **Defense Evasion** (TA0005): Obfuscated files, indicator removal, masquerading, process injection, rootkits.
8. **Credential Access** (TA0006): OS credential dumping (T1003 — Mimikatz), brute force, keylogging, Kerberoasting (T1558.003).
9. **Discovery** (TA0007): Network service scanning, system information discovery, AD enumeration.
10. **Lateral Movement** (TA0008): Remote services (SMB, RDP, SSH), pass-the-hash (T1550.002), pass-the-ticket.
11. **Collection** (TA0009): Data from local system, screen capture, clipboard data, email collection.
12. **Command and Control** (TA0011): Application layer protocol (HTTPS, DNS), encrypted channel, proxy, traffic signaling.
13. **Exfiltration** (TA0010): Exfil over C2 channel, exfil over alternative protocol, exfil to cloud storage.
14. **Impact** (TA0040): Data encrypted for impact (ransomware), data destruction, defacement, DoS.

**ATT&CK Usage**: Map detections to techniques. Identify coverage gaps. Purple teaming. Threat intelligence sharing (STIX/TAXII format).

**ATT&CK Navigator**: Visual heatmap tool for coverage analysis. Layer files for red/blue team coverage comparison.

### 4.2 Cyber Kill Chain (Lockheed Martin)

Seven phases: Reconnaissance -> Weaponization -> Delivery -> Exploitation -> Installation -> Command & Control -> Actions on Objectives.

Criticism: Linear model, doesn't capture modern tactics (living-off-the-land, insider threats, supply chain). ATT&CK is more comprehensive.

### 4.3 Pentesting Methodology (PTES)

**Pre-engagement**: Scope definition, rules of engagement, authorization letter, emergency contacts, time windows.

**Intelligence Gathering**:
- OSINT: Shodan, Censys, theHarvester, Maltego, LinkedIn, GitHub dorks, Google dorks (`site:target.com filetype:pdf`).
- DNS: Zone transfers (dig AXFR), subdomain enumeration (Amass, Subfinder, crt.sh CT logs).
- Fingerprinting: Nmap service detection, Wappalyzer, WhatWeb.

**Threat Modeling**: Map attack surface, identify high-value targets, create attack trees.

**Vulnerability Analysis**:
- Automated: Nessus, OpenVAS, Qualys.
- Manual: Code review, configuration review, logic testing.
- Correlation: Cross-reference scanner results with manual findings.

**Exploitation**:
- Metasploit Framework: Modules (exploits, payloads, encoders, post).
- Cobalt Strike / Mythic C2 / Sliver: Adversary simulation platforms.
- Network: Responder (LLMNR/NBNS poisoning), Impacket (SMB/MSRPC), BloodHound (AD attack path mapping).
- Web: sqlmap, Burp Suite, custom scripts.
- Privilege escalation: LinPEAS/WinPEAS enumeration, kernel exploits, misconfigured services, SUID binaries, sudo misconfig.

**Post-Exploitation**: Credential harvesting, lateral movement, data exfiltration, persistence establishment, covering tracks.

**Reporting**: Executive summary, technical findings (CVSS scoring), evidence/PoC, remediation recommendations, retest timeline.

### 4.4 Exploit Development

**Buffer Overflow (Stack-based)**:
1. Find vulnerable function (strcpy, gets, sprintf without bounds checking).
2. Determine offset to overwrite EIP/RIP (pattern_create/pattern_offset, De Bruijn sequence).
3. Control instruction pointer.
4. Without protections: Jump to shellcode on stack.
5. With NX/DEP: Use ROP (Return-Oriented Programming).

**Protections and Bypasses**:
- **Stack canaries**: Random value before return address. Bypass: Info leak, brute force (fork servers), format string to read canary.
- **ASLR**: Randomize base addresses of stack, heap, libraries, executable. Bypass: Info leak (format string, partial overwrite), brute force (32-bit), return-to-PLT.
- **NX/DEP (No-Execute)**: Stack/heap not executable. Bypass: ROP, JOP (Jump-Oriented Programming), ret2libc.
- **PIE (Position Independent Executable)**: Randomize main binary base. Bypass: Info leak.
- **RELRO**: Partial (GOT writable after relocation), Full (GOT read-only after load). Full RELRO prevents GOT overwrite.
- **CFI (Control Flow Integrity)**: Restrict indirect call/jump targets. Clang CFI, Intel CET (shadow stack + indirect branch tracking).

**ROP Chains (Return-Oriented Programming)**:
- Chain "gadgets" (instruction sequences ending in `ret`) from existing code.
- Build arbitrary computation without injecting code.
- Tools: ROPgadget, ropper, pwntools (Python).
- Common patterns: `pop rdi; ret` to set function arguments, then call system("/bin/sh").
- Sigreturn-Oriented Programming (SROP): Use sigreturn syscall to set all registers.
- JOP/COP: Jump/Call-oriented programming — use indirect jumps instead of returns. Bypasses return-address-based defenses.

**SSRF Exploitation**:
- Cloud metadata: AWS `169.254.169.254`, GCP `metadata.google.internal`, Azure `169.254.169.254` (header required).
- Internal port scanning via timing differences.
- Protocol smuggling: Gopher protocol to interact with Redis, Memcached, SMTP.
- Bypasses: URL encoding, decimal IP (2130706433 = 127.0.0.1), IPv6 (::1, ::ffff:127.0.0.1), DNS rebinding, redirect chains, URL parser inconsistencies (NodeJS url.parse vs URL).

**Deserialization Attacks**:
- Java: `ObjectInputStream.readObject()`. Gadget chains in classpath (Commons Collections, Spring, etc.). Tools: ysoserial, marshalsec.
- PHP: `unserialize()` + magic methods (`__wakeup`, `__destruct`). POP chains.
- Python: `pickle.loads()` — can execute arbitrary code via `__reduce__`. Never unpickle untrusted data.
- .NET: `BinaryFormatter`, `XmlSerializer`, `JavaScriptSerializer`. Type confusion + gadget chains.
- Mitigations: Avoid native deserialization of untrusted data. Use JSON/protobuf. Integrity checks (HMAC) on serialized data. Whitelist allowed classes.

---

## 5. Defensive Security

### 5.1 SIEM and SOC Operations

**SIEM (Security Information and Event Management)**:
- Log aggregation, correlation, alerting, dashboards, compliance reporting.
- Products: Splunk (SPL query language), Elastic Security (KQL/Lucene), Microsoft Sentinel (KQL), Google Chronicle (YARA-L), CrowdStrike LogScale (Humio).
- Data sources: Firewall logs, endpoint telemetry (EDR), proxy logs, authentication logs, DNS logs, cloud audit trails (CloudTrail, GCP Audit Logs), application logs.
- Correlation rules: Multi-stage attack detection. E.g., "brute force login followed by lateral movement within 1 hour."
- SIGMA rules: Vendor-agnostic detection rules in YAML. Convert to Splunk SPL, Elastic KQL, etc. Community-maintained.

**SOC Operations**:
- **Tier 1 (Alert Triage)**: Initial investigation, false positive filtering, enrichment, escalation.
- **Tier 2 (Incident Analysis)**: Deep investigation, root cause analysis, containment recommendations.
- **Tier 3 (Threat Hunting/Engineering)**: Proactive hunting, detection engineering, tool development.
- **SOC metrics**: MTTD (Mean Time to Detect), MTTR (Mean Time to Respond), false positive rate, coverage ratio (ATT&CK techniques detected / total).
- **SOAR (Security Orchestration, Automation, Response)**: Playbook automation. Tools: Cortex XSOAR, Splunk SOAR, Tines, Shuffle.

### 5.2 Threat Hunting

**Hypothesis-Driven Hunting**: Based on threat intelligence, ATT&CK techniques, or known TTPs of adversary groups.

**Hunting Methodologies**:
- **Intel-driven**: Start with IOCs or TTP from threat reports. Hunt for specific indicators.
- **Analytics-driven**: Statistical anomalies. Rare process-parent relationships, unusual outbound connections, beaconing detection (periodic C2 callbacks).
- **Situational awareness**: Know your normal. Baseline network traffic, process execution, user behavior. Detect deviations.

**Key Hunts**:
- Persistence mechanisms: Scheduled tasks, services, registry run keys, WMI subscriptions, startup folders, cron jobs, systemd units.
- Lateral movement: PsExec, WMI, WinRM, RDP, SSH, DCOM. Look for new service installations on remote hosts.
- Credential theft: LSASS access (Sysmon EventID 10), DCSync (Directory Replication), Kerberoasting (TGS requests for SPNs).
- C2 beaconing: JA3/JA3S TLS fingerprints, periodic connection patterns (jitter analysis), DNS over HTTPS to non-standard resolvers, high-entropy domain names (DGA detection).
- Living-off-the-land (LOLBins): certutil, mshta, rundll32, regsvr32, wmic, powershell encoded commands — legitimate tools used maliciously.

**Tools**: Elastic/Kibana, Velociraptor (endpoint forensics + hunting), OSQuery (SQL interface to endpoint state), Zeek/Bro (network monitoring), RITA (beacon detection).

### 5.3 Incident Response (NIST SP 800-61 Rev 2)

**Four Phases**:

1. **Preparation**: IR plan, playbooks, communication templates, team roles, tools (forensic workstations, jump bags), tabletop exercises, retainer with external IR firm.

2. **Detection and Analysis**:
   - Indicators: IDS alerts, antivirus, SIEM correlation, user reports, threat intel feeds.
   - Triage: Classify severity (P1-P4), determine scope, initial containment assessment.
   - Analysis: Timeline construction, IOC extraction, malware triage (sandbox: Any.run, Joe Sandbox, Cuckoo).
   - Documentation: Every action timestamped. Chain of custody for forensic evidence.

3. **Containment, Eradication, Recovery**:
   - **Short-term containment**: Network isolation (disable switch port, VLAN change, host firewall), account disablement.
   - **Long-term containment**: Patch vulnerability, apply compensating controls, rebuild compromised systems.
   - **Eradication**: Remove malware, persistence mechanisms, compromised credentials. Verify no backdoors remain.
   - **Recovery**: Restore from clean backups, monitor for re-compromise, gradual reconnection, verify integrity.

4. **Post-Incident Activity**: Lessons learned meeting (within 2 weeks), update playbooks, improve detection, report metrics, evidence retention per policy.

**Legal Considerations**: Preservation of evidence, law enforcement notification, regulatory breach notification (GDPR 72 hours, state laws vary), attorney-client privilege (involve legal early), insurance notification.

### 5.4 Digital Forensics

**Forensic Process**: Identification -> Preservation -> Collection -> Examination -> Analysis -> Reporting.

**Evidence Handling**: Write-blockers for disk imaging. Hash verification (SHA-256) before and after. Chain of custody documentation. Work on copies, never originals.

**Disk Forensics**:
- Imaging: dd, dc3dd, FTK Imager, ewfacquire (E01 format).
- Analysis: Autopsy/Sleuth Kit, X-Ways, EnCase.
- File system artifacts: MFT (NTFS), journal, $UsnJrnl, $LogFile, deleted file recovery, alternate data streams.
- Timeline analysis: File MAC times (Modified, Accessed, Created), Shellbags, Prefetch, Amcache, SRUM.

**Memory Forensics**:
- Acquisition: WinPmem, LiME (Linux), macOS volatile memory (osxpmem).
- Analysis: Volatility 3 (vol3). Process listing, network connections, injected code, command history, clipboard, encryption keys in memory.
- Key artifacts: Process hollowing detection, unlinked DLLs, hidden processes, YARA scanning.

**Network Forensics**: Full packet capture (tcpdump, Wireshark, Moloch/Arkime), NetFlow analysis, DNS query logs, proxy logs, TLS metadata (JA3/JA4 fingerprints).

**Log Analysis**:
- Windows: Security Event Log (4624/4625 logon, 4688 process creation, 4720 account creation), Sysmon (process creation with hashes, network connections, file creation), PowerShell ScriptBlock logging (4104).
- Linux: auth.log/secure (authentication), audit.log (auditd rules), syslog, journal, .bash_history, wtmp/btmp.
- Centralize with syslog-ng/rsyslog -> SIEM. Protect log integrity (immutable storage, log signing).

---

## 6. Cloud Security

### 6.1 Cloud Security Models

**Shared Responsibility Model**: Cloud provider secures infrastructure "of" the cloud. Customer secures what they put "in" the cloud. Boundary varies by service model:
- **IaaS**: Customer responsible for OS, apps, data, network config. Provider: hypervisor, physical.
- **PaaS**: Customer: application code, data. Provider: OS, runtime, middleware.
- **SaaS**: Customer: data, access management. Provider: everything else.

### 6.2 AWS Security

**IAM (Identity and Access Management)**:
- Principal types: Root account (never use day-to-day), IAM users, IAM roles (preferred — temporary credentials via STS), federated identities (SAML/OIDC).
- Policies: Identity-based, resource-based (S3 bucket policies, KMS key policies), SCPs (Service Control Policies — organization-wide guardrails), permission boundaries.
- Least privilege: AWS Access Analyzer for unused permissions. IAM Access Analyzer for external access.
- Dangerous permissions: `iam:PassRole`, `sts:AssumeRole`, `lambda:CreateFunction` + `iam:PassRole` = privilege escalation. `s3:GetObject` on `*` = data exfil. `ec2:RunInstances` with user data = credential theft.

**Key AWS Security Services**:
- **GuardDuty**: Threat detection (ML-based). Analyzes VPC Flow Logs, DNS logs, CloudTrail, EKS audit, S3 data events.
- **CloudTrail**: API audit log. Enable in all regions. Log to S3 with integrity validation. CloudTrail Lake for SQL queries.
- **Config**: Resource configuration history and compliance rules. Detect drift.
- **Security Hub**: Aggregates findings from GuardDuty, Inspector, Macie, Firewall Manager. CIS Benchmarks, PCI-DSS checks.
- **KMS**: Key management. CMKs (Customer Master Keys), envelope encryption. HSM-backed. Key policies control access.
- **Secrets Manager**: Rotate secrets automatically. Better than Parameter Store for credentials.
- **VPC Security**: Security groups (stateful), NACLs (stateless), VPC endpoints (private access to AWS services without internet), PrivateLink.
- **IMDSv2**: Token-required instance metadata. Mitigates SSRF -> credential theft. **Always enforce IMDSv2**.

### 6.3 GCP Security

- **IAM**: Resource hierarchy (Organization -> Folders -> Projects -> Resources). Policy inheritance. Predefined roles, custom roles.
- **VPC Service Controls**: Perimeter around GCP services. Prevents data exfiltration even with valid credentials.
- **Binary Authorization**: Enforce signed container images in GKE. Attestation-based deployment.
- **Chronicle/Security Command Center**: SIEM and security posture management.
- **Workload Identity Federation**: Keyless authentication from external providers (GitHub Actions, AWS, Azure AD).
- **BeyondCorp Enterprise**: Zero-trust access proxy. Context-aware access based on device posture and user identity.

### 6.4 Azure Security

- **Entra ID (formerly Azure AD)**: Identity provider. Conditional Access Policies (device compliance, location, risk level). PIM (Privileged Identity Management) for just-in-time admin access.
- **Defender for Cloud**: CSPM + CWP. Secure score. Recommendations across Azure, AWS, GCP (multicloud).
- **Sentinel**: Cloud-native SIEM. KQL queries, workbooks, playbooks (Logic Apps).
- **Key Vault**: HSM-backed secret/key/certificate management. Managed identity access.
- **NSGs + Azure Firewall + Front Door WAF**: Layered network security.

### 6.5 Container Security (Docker/Kubernetes)

**Docker Security**:
- Image security: Minimal base images (distroless, Alpine, scratch). Scan with Trivy, Grype, Snyk Container. No secrets in images (use build secrets or runtime injection).
- Runtime: Drop all capabilities, add only needed (`--cap-drop=ALL --cap-add=NET_BIND_SERVICE`). Read-only filesystem (`--read-only`). No `--privileged`. Non-root user (`USER 1000`). Seccomp profiles. AppArmor/SELinux.
- Build: Multi-stage builds. Pin base image digests (not tags). `.dockerignore` to exclude secrets.

**Kubernetes Security**:
- **Pod Security Standards (PSS)**: Privileged, Baseline, Restricted. Replace deprecated PodSecurityPolicy. Enforced via Pod Security Admission controller.
- **RBAC**: Role/ClusterRole + RoleBinding/ClusterRoleBinding. Principle of least privilege. Audit with `kubectl auth can-i --list`.
- **Network Policies**: Default deny all ingress/egress. Whitelist allowed pod-to-pod communication. CNI must support (Calico, Cilium).
- **Secrets management**: K8s Secrets are base64 (not encrypted at rest by default!). Enable etcd encryption. Better: External Secrets Operator + Vault/AWS Secrets Manager.
- **Service mesh security**: Istio/Linkerd auto-mTLS between pods. Authorization policies. Traffic encryption.
- **Admission controllers**: OPA Gatekeeper, Kyverno — enforce policies (no privileged pods, required labels, image registry restrictions).
- **Supply chain**: Cosign/sigstore for image signing. SLSA framework for build provenance. In-toto for supply chain attestation.

### 6.6 Supply Chain Attacks

**Notable Incidents**:
- **SolarWinds (2020)**: Build system compromised. SUNBURST backdoor in signed updates. 18,000+ organizations affected.
- **Codecov (2021)**: CI script modified. Credentials exfiltrated from CI environments.
- **xz/liblzma (2024, CVE-2024-3094)**: Multi-year social engineering of open-source maintainer. Backdoor in build system targeting SSH (via systemd -> libsystemd -> liblzma). Detected by performance anomaly.
- **event-stream (2018)**: NPM package takeover. Targeted cryptocurrency wallet.

**Defenses**: SBOM generation, dependency pinning (lockfiles + hash verification), Sigstore/cosign for artifact signing, SLSA build provenance, reproducible builds, Scorecard for open-source project risk, private registries with scanning, vendor security assessments.

---

## 7. Web Security

### 7.1 Content Security Policy (CSP)

- HTTP header controlling resource loading. Mitigates XSS, data injection.
- Key directives: `default-src`, `script-src`, `style-src`, `img-src`, `connect-src`, `frame-ancestors` (replaces X-Frame-Options), `base-uri`, `form-action`.
- `script-src 'self'`: Only same-origin scripts. Block inline scripts.
- Nonce-based: `script-src 'nonce-{random}'`. Each response generates new nonce. Scripts must have matching nonce attribute.
- `strict-dynamic`: Trust propagates to scripts loaded by already-trusted scripts. Simplifies CSP with bundlers.
- `report-uri` / `report-to`: Receive violation reports for monitoring. Deploy in report-only mode first.
- Strictest useful CSP: `default-src 'none'; script-src 'nonce-xxx' 'strict-dynamic'; style-src 'nonce-xxx'; img-src 'self'; connect-src 'self'; base-uri 'none'; form-action 'self'; frame-ancestors 'none';`

### 7.2 CORS (Cross-Origin Resource Sharing)

- Browser enforces same-origin policy. CORS relaxes it with server consent.
- Preflight (OPTIONS) for non-simple requests. Headers: `Access-Control-Allow-Origin`, `Access-Control-Allow-Methods`, `Access-Control-Allow-Headers`, `Access-Control-Allow-Credentials`, `Access-Control-Max-Age`.
- **Vulnerabilities**: Reflecting `Origin` header as `Allow-Origin` = universal bypass. `Allow-Origin: *` with `Allow-Credentials: true` is rejected by browsers (but misconfig may skip credentials check server-side). Null origin bypass (sandboxed iframe, data: URI).
- **Secure config**: Whitelist specific origins. Never reflect arbitrary origin with credentials. Validate against known list server-side.

### 7.3 Subresource Integrity (SRI)

- `<script src="cdn.js" integrity="sha384-hash..." crossorigin="anonymous">`.
- Browser verifies hash before executing. Protects against CDN compromise or MITM.
- Use `crossorigin="anonymous"` for CORS-enabled CDN resources.
- Generate: `shasum -b -a 384 file.js | awk '{ print $1 }' | xxd -r -p | base64`.

### 7.4 Cookie Security

- **Secure**: Only sent over HTTPS. Always set.
- **HttpOnly**: Inaccessible to JavaScript (`document.cookie`). Prevents XSS cookie theft.
- **SameSite**: `Strict` (never sent cross-site), `Lax` (sent on top-level navigations — default in modern browsers), `None` (requires Secure flag — for cross-site APIs).
- **__Host- prefix**: `__Host-session=abc; Secure; Path=/`. Cannot be set from subdomain or non-HTTPS. Strongest cookie integrity.
- **__Secure- prefix**: Must have Secure flag.
- **Cookie theft vectors**: XSS (mitigated by HttpOnly), subdomain takeover, network sniffing (mitigated by Secure), CSRF (mitigated by SameSite).

### 7.5 JWT Attacks

- **Algorithm confusion**: Change header `alg` to `none` — some libraries accept unsigned tokens. Always validate algorithm server-side.
- **RS256 -> HS256**: Server expects RS256 (asymmetric). Attacker changes to HS256, signs with public key (which is public). Vulnerable libraries verify HMAC with the RSA public key. Mitigation: Explicitly specify expected algorithm.
- **Key injection (jwk/jku header)**: Attacker embeds their own public key in JWT header. Mitigation: Never trust keys from JWT headers. Use server-side key store.
- **Weak secrets**: HMAC-signed JWTs with guessable secrets. Tools: jwt_tool, hashcat mode 16500.
- **Excessive claims**: JWT contains too much sensitive data. Remember: JWT payload is base64, not encrypted (unless using JWE).
- **Best practices**: Short expiry (15 min access tokens), refresh token rotation, store in HttpOnly cookie (not localStorage — XSS-accessible), validate issuer/audience claims, use asymmetric keys (RS256/ES256/EdDSA) for multi-party verification.

### 7.6 OAuth 2.0 / OIDC Vulnerabilities

- **Authorization code interception**: Mitigated by PKCE (RFC 7636, now mandatory even for confidential clients per Security BCP).
- **Open redirect**: `redirect_uri` validation bypass via subdirectory, fragment, parameter pollution. Exact match validation required.
- **CSRF on callback**: Missing `state` parameter -> attacker forces victim to link attacker's account.
- **Token leakage**: Implicit flow (deprecated) returns token in URL fragment — referer header, browser history. Use authorization code + PKCE instead.
- **Scope escalation**: Request additional scopes after initial consent.
- **IdP mix-up attack**: Multi-IdP client confused about which IdP issued the code. Mitigation: `iss` parameter (RFC 9207).
- **SSRF via dynamic client registration**: Client metadata URLs (logo_uri, jwks_uri) fetched by server.
- **OIDC specifics**: `id_token` validation (signature, issuer, audience, expiry, nonce). `at_hash` claim binds access token to id_token.

---

## 8. IoT and Embedded Security

### 8.1 Firmware Analysis

**Acquisition**:
- Download from vendor website, update servers (intercept OTA).
- Extract from flash chip: SPI flash reader (CH341A), JTAG/SWD debug interfaces, chip-off (desoldering).
- Runtime dump: U-Boot shell (`md` command), debug console, exploiting running services.

**Analysis Pipeline**:
1. `binwalk -e firmware.bin`: Identify and extract embedded filesystems (SquashFS, JFFS2, CramFS, UBIFS).
2. `file`, `strings`, `hexdump` for initial triage.
3. `unsquashfs` to extract filesystem. Analyze `/etc/passwd`, `/etc/shadow`, SSH keys, config files.
4. Find hardcoded credentials, API keys, certificates, private keys.
5. Reverse engineer binaries: Ghidra, IDA Pro, Binary Ninja. Cross-architecture (ARM, MIPS, RISC-V).
6. Emulate with QEMU: `qemu-user-static` for individual binaries, `qemu-system-*` for full system. FirmAE/Firmadyne for automated emulation.
7. Dynamic analysis: Run services, fuzz HTTP interfaces, test authentication.

**Common Firmware Vulnerabilities**: Hardcoded credentials (Mirai botnet exploited default creds), command injection in web interfaces, buffer overflows in CGI handlers, unauthenticated debug interfaces, cleartext protocols (Telnet, HTTP), outdated kernels with known CVEs, unsigned firmware updates.

### 8.2 Hardware Debug Interfaces

**JTAG (Joint Test Action Group, IEEE 1149.1)**:
- Signals: TDI, TDO, TMS, TCK, (optional TRST).
- Provides: Boundary scan, CPU halt/step, memory read/write, flash programming.
- Tools: OpenOCD, J-Link, Bus Pirate, JTAGulator (auto-detect pinout).
- Finding JTAG: Look for test points, use JTAGulator, logic analyzer on boot.
- Attack: Full device compromise — dump firmware, modify memory, bypass secure boot (if JTAG not fused).

**SWD (Serial Wire Debug)**: ARM's 2-wire alternative to JTAG. SWDIO + SWCLK. Same capabilities as JTAG for ARM cores. Used on STM32, nRF52, ESP32-S3 (RISC-V uses JTAG).

**UART (Universal Asynchronous Receiver-Transmitter)**: Serial console. Often provides root shell or bootloader (U-Boot) access. Find TX/RX/GND pins with multimeter or logic analyzer. Common baud: 115200.

**Mitigations**: Disable JTAG/SWD via fuse bits (OTP — one-time programmable). Remove debug headers from production boards. Require authentication for debug interfaces. Encrypt firmware. Disable UART console in production.

### 8.3 Side-Channel Attacks

**Timing Attacks**: Execution time varies based on secret data. Classic: RSA decryption time reveals key bits (Kocher 1996). Mitigation: Constant-time implementations (`crypto.timingSafeEqual`, Montgomery ladder, bit-slicing).

**Power Analysis**:
- **SPA (Simple Power Analysis)**: Single trace reveals algorithm structure (RSA square vs multiply).
- **DPA (Differential Power Analysis)**: Statistical analysis of many traces. Kocher 1999. Correlate power consumption with intermediate values to extract AES key byte-by-byte.
- **CPA (Correlation Power Analysis)**: Refined DPA with Hamming weight model.
- Tools: ChipWhisperer (open-source), Riscure Inspector.
- Mitigations: Masking (randomize intermediate values), hiding (constant power consumption), hardware countermeasures, decoupling capacitors.

**Electromagnetic Analysis (EMA)**: Same as power analysis but using EM emanations. Can target specific chip regions. Near-field EM probes.

**Fault Injection**:
- **Voltage glitching**: Brief voltage drop causes instruction skip or bit flip. Can bypass secure boot checks. Tools: ChipWhisperer.
- **Clock glitching**: Manipulate clock signal to cause faults.
- **Laser fault injection**: Precise spatial targeting. Expensive but very effective. Can flip individual bits.
- **Rowhammer**: Repeated DRAM row access causes bit flips in adjacent rows. Exploitable for privilege escalation (Google Project Zero). Mitigations: TRR (Target Row Refresh), ECC RAM (reduces but doesn't eliminate), increased refresh rate.

### 8.4 Secure Boot and TEE

**Secure Boot Chain**:
1. ROM bootloader (immutable, contains root of trust public key hash).
2. Verify and load first-stage bootloader (SPL/BL2).
3. Each stage verifies next stage's signature before execution.
4. Chain: ROM -> BL2 -> BL31 (TF-A) -> BL33 (U-Boot) -> Kernel -> rootfs.
5. Hardware Root of Trust: eFuse-programmed key hash, TPM, secure element.

**ARM TrustZone**:
- Hardware isolation: Normal World (Rich OS) and Secure World (Trusted OS).
- SMC (Secure Monitor Call) for world switching.
- Secure World runs Trusted OS (OP-TEE, Trusty) with Trusted Applications (TAs).
- Use cases: Key storage, DRM, biometric processing, secure payment.
- Attacks: Several TA vulnerabilities found in Samsung, Qualcomm implementations. Secure World compromise = full device compromise (more privileged than kernel).

**TPM (Trusted Platform Module)**:
- Hardware security module. PCRs (Platform Configuration Registers) for measured boot.
- Sealed storage: Decrypt only if PCR values match (known-good boot state).
- Remote attestation: Prove system integrity to remote verifier.
- TPM 2.0: Algorithm agile, supports ECC. FIPS 140-2 Level 1+.

**Intel SGX / AMD SEV**:
- **SGX**: Enclaves — encrypted memory regions. Code runs in protected enclave, OS cannot access. Used for confidential computing. Vulnerable to side channels (Spectre, LVI, AEPIC, Plundervolt).
- **AMD SEV-SNP**: VM-level encryption. Hypervisor cannot access VM memory. Remote attestation of VM state.
- **ARM CCA (Confidential Compute Architecture)**: Realms — hardware-isolated VMs. TrustZone evolution for cloud.

---

## 9. Zero Trust Architecture

### 9.1 Core Principles (NIST SP 800-207)

1. **All data sources and computing services are considered resources.**
2. **All communication is secured regardless of network location.** Internal network is not trusted.
3. **Access to individual enterprise resources is granted on a per-session basis.** No persistent access.
4. **Access is determined by dynamic policy** — client identity, application, requesting asset state, behavioral/environmental attributes.
5. **Enterprise monitors and measures integrity and security posture of all owned and associated assets.**
6. **All resource authentication and authorization are dynamic and strictly enforced before access is allowed.**
7. **Enterprise collects as much information as possible about the current state of assets, network infrastructure, and communications, and uses it to improve security posture.**

### 9.2 Implementation Components

**Identity**: Strong authentication (MFA, passwordless/FIDO2). Continuous verification. Device identity (certificates, TPM attestation). Service identity (SPIFFE/SPIRE — X.509 SVIDs).

**Policy Engine / Policy Decision Point (PDP)**: Evaluates access requests against policy. Considers: user identity, device health, location, time, resource sensitivity, threat intelligence. Products: Google BeyondCorp, Zscaler Private Access, Cloudflare Access, Azure AD Conditional Access.

**Policy Enforcement Point (PEP)**: Reverse proxy / gateway that enforces PDP decisions. All resource access goes through PEP. No direct network access to resources.

### 9.3 Microsegmentation

- Granular network segmentation at workload level (not just subnet/VLAN).
- East-west traffic control (traditional firewalls focus on north-south).
- Implementation: Host-based firewalls (iptables/nftables per host), service mesh (Istio authorization policies), VMware NSX, Illumio, Cilium network policies.
- Software-defined perimeter (SDP): Resources invisible until authenticated. "Dark cloud" — no DNS or IP reachable without authorization.

### 9.4 BeyondCorp (Google's Zero Trust Implementation)

- Published in 2014 research papers. Production at Google scale.
- Key components: Device inventory database, device certificate, access proxy, single sign-on, access control engine.
- Trust tiers based on device health (patch level, disk encryption, screen lock) and user role.
- Access decisions at the application layer, not network layer. VPN eliminated.
- Open-source implementations: BeyondCorp Enterprise (Google product), Identity-Aware Proxy (IAP).

---

## 10. Compliance Frameworks

### 10.1 SOC 2 (Service Organization Control 2)

- Developed by AICPA. For SaaS/cloud service providers.
- **Trust Service Criteria**: Security (mandatory), Availability, Processing Integrity, Confidentiality, Privacy.
- **Type I**: Design of controls at a point in time.
- **Type II**: Operating effectiveness over a period (typically 12 months). More valuable.
- **Key controls**: Access control, change management, incident response, risk assessment, vendor management, encryption, monitoring.
- Audit performed by CPA firm. Report shared under NDA with customers.

### 10.2 ISO 27001

- International standard for Information Security Management System (ISMS).
- **Plan-Do-Check-Act cycle**: Risk assessment -> implement controls -> monitor -> improve.
- **Annex A controls** (ISO 27002:2022): 93 controls in 4 themes — Organizational (37), People (8), Physical (14), Technological (34).
- Certification by accredited certification body. 3-year cycle with annual surveillance audits.
- Scope definition is critical — can certify subset of organization.
- ISO 27017 (cloud), 27018 (PII in cloud), 27701 (privacy — GDPR mapping).

### 10.3 GDPR (General Data Protection Regulation)

- EU regulation. Effective May 2018. Extraterritorial (applies to any org processing EU residents' data).
- **Lawful bases for processing**: Consent, contract, legal obligation, vital interests, public interest, legitimate interests.
- **Data subject rights**: Access, rectification, erasure (right to be forgotten), portability, restriction, objection, not be subject to automated decision-making.
- **Data Protection by Design and Default** (Article 25): Privacy built into system architecture.
- **DPIA (Data Protection Impact Assessment)**: Required for high-risk processing.
- **Data breach notification**: 72 hours to supervisory authority. "Without undue delay" to data subjects if high risk.
- **Penalties**: Up to 4% of annual global turnover or 20M EUR, whichever is higher.
- **Technical measures**: Pseudonymization, encryption, access controls, data minimization, purpose limitation, storage limitation.
- **Cross-border transfers**: Adequacy decisions, SCCs (Standard Contractual Clauses), BCRs (Binding Corporate Rules). Schrems II invalidated Privacy Shield — SCCs with supplementary measures required.

### 10.4 PCI-DSS (Payment Card Industry Data Security Standard)

- Version 4.0 (March 2024 mandatory). For any entity storing/processing/transmitting cardholder data.
- **12 Requirements** grouped in 6 goals:
  1. Build and maintain secure network (firewalls, no vendor defaults)
  2. Protect cardholder data (encryption at rest and transit)
  3. Maintain vulnerability management (antivirus, secure development)
  4. Implement strong access control (need-to-know, unique IDs, MFA for admin)
  5. Monitor and test networks (logging, regular testing)
  6. Maintain security policy (documented, reviewed annually)
- **Scope reduction**: Tokenization (replace PAN with token), P2PE (Point-to-Point Encryption), network segmentation.
- **SAQ (Self-Assessment Questionnaire)**: A through D based on transaction volume and method. Level 1 merchants require QSA audit.
- **PCI DSS v4.0 changes**: Targeted risk analysis for flexible control frequency, enhanced authentication (MFA everywhere), client-side script management (CSP, SRI), automated log review.

---

## 11. Key Textbooks and Researchers

### 11.1 Essential Textbooks

| Area | Title | Authors |
|------|-------|---------|
| Cryptography | *Serious Cryptography* (2nd ed) | Jean-Philippe Aumasson |
| Cryptography | *Cryptography Engineering* | Ferguson, Schneier, Kohno |
| Cryptography | *Introduction to Modern Cryptography* | Katz & Lindell |
| Applied Crypto | *Real-World Cryptography* | David Wong |
| Network Security | *Network Security: Private Communication in a Public World* | Kaufman, Perlman, Speciner |
| Web Security | *The Web Application Hacker's Handbook* (2nd ed) | Stuttard & Pinto |
| Web Security | *The Tangled Web* | Michal Zalewski |
| Malware | *Practical Malware Analysis* | Sikorski & Honig |
| Exploitation | *Hacking: The Art of Exploitation* (2nd ed) | Jon Erickson |
| Exploitation | *Shellcoder's Handbook* | Anley, Heasman, Lindner, Richarte |
| Reverse Eng | *Reversing: Secrets of Reverse Engineering* | Eldad Eilam |
| Forensics | *The Art of Memory Forensics* | Ligh, Case, Levy, Walters |
| Incident Response | *Incident Response & Computer Forensics* (3rd ed) | Luttgens, Pepe, Mandia |
| Systems | *Security Engineering* (3rd ed) | Ross Anderson (free online) |
| Cloud | *Cloud Security and Privacy* | Mather, Kumaraswamy, Latif |
| OS Security | *The Linux Command Line and Shell Scripting Bible* + *Linux Security Cookbook* | Various |
| Pentesting | *Penetration Testing* | Georgia Weidman |
| Threat Modeling | *Threat Modeling: Designing for Security* | Adam Shostack |

### 11.2 Key Researchers and Practitioners

- **Daniel J. Bernstein (djb)**: Curve25519, Ed25519, ChaCha20, SipHash, qmail, djbdns. Pioneer in usable cryptography and post-quantum.
- **Bruce Schneier**: Applied Cryptography, Blowfish/Twofish, Schneier's Law, security commentator.
- **Whitfield Diffie & Martin Hellman**: Public key cryptography (DH key exchange).
- **Adi Shamir**: RSA co-inventor, differential cryptanalysis, visual cryptography.
- **Tanja Lange**: Post-quantum crypto research, NTRU, lattice-based crypto.
- **Matthew Green**: Cryptographer (JHU). Let's Encrypt, practical crypto analysis, excellent blog.
- **Tavis Ormandy**: Google Project Zero. Prolific vulnerability researcher.
- **Travis Goodspeed**: Embedded/RF security, GoodFET, hardware hacking.
- **Charlie Miller & Chris Valasek**: Automotive security (Jeep hack), browser/OS exploitation.
- **Katie Moussouris**: Bug bounty pioneer (Microsoft, HackerOne). Vulnerability disclosure policy.
- **Alex Stamos**: Facebook/Yahoo CISO, Stanford Internet Observatory.
- **Mudge (Peiter Zatko)**: L0pht, cDc, DARPA, Twitter whistleblower. L0phtCrack.
- **HD Moore**: Metasploit creator. Rapid7.
- **Moxie Marlinspike**: Signal protocol, libsignal. Practical crypto and privacy.
- **Halvar Flake / Thomas Dullien**: Reverse engineering, BinDiff, Zynamics, binary analysis theory.
- **Chris Krebs**: Former CISA director. Critical infrastructure defense.
- **Mikko Hypponen**: F-Secure CRO. Malware history, cyber warfare commentary.

### 11.3 Key Standards and Frameworks

| Standard | Description |
|----------|-------------|
| NIST SP 800-53 | Security and Privacy Controls catalog |
| NIST SP 800-61 | Incident Response guide |
| NIST SP 800-207 | Zero Trust Architecture |
| NIST CSF 2.0 | Cybersecurity Framework (Govern, Identify, Protect, Detect, Respond, Recover) |
| MITRE ATT&CK | Adversary tactics and techniques knowledge base |
| MITRE D3FEND | Defensive technique knowledge graph |
| OWASP Top 10 | Web application security risks |
| OWASP ASVS | Application Security Verification Standard (levels 1-3) |
| OWASP SAMM | Software Assurance Maturity Model |
| CIS Benchmarks | Hardening guides for OS, cloud, applications |
| FIPS 140-3 | Cryptographic module validation |
| Common Criteria (ISO 15408) | Product security evaluation (EAL1-7) |
| CVSS 4.0 | Common Vulnerability Scoring System |
| STIX/TAXII | Threat intelligence sharing standards |
| SLSA | Supply chain Levels for Software Artifacts |

---

## 12. Quick Reference: Security Decision Matrix

### Encryption Selection
| Use Case | Algorithm | Notes |
|----------|-----------|-------|
| Symmetric encryption | AES-256-GCM | Default choice. Use unique 96-bit nonce. |
| Symmetric (nonce-reuse risk) | AES-256-GCM-SIV | Nonce-misuse resistant |
| Symmetric (no AES-NI) | XChaCha20-Poly1305 | Software-friendly, extended nonce |
| Key exchange | X25519 + ML-KEM-768 | Hybrid classical + post-quantum |
| Digital signatures | Ed25519 | Fast, deterministic, safe |
| PQ signatures | ML-DSA-65 | NIST standard, lattice-based |
| Password hashing | Argon2id | 64MB, 3 iterations, 4 parallelism |
| Key derivation (high entropy) | HKDF-SHA256 | For DH outputs, master secrets |
| General hashing | SHA-256 or BLAKE3 | BLAKE3 for performance |
| MAC | HMAC-SHA256 | Or Poly1305 with ChaCha20 |

### Authentication Selection
| Use Case | Method | Notes |
|----------|--------|-------|
| User auth (strongest) | FIDO2/WebAuthn | Phishing-resistant, hardware key |
| User auth (practical) | Passkeys | Platform authenticators, cross-device |
| API auth | OAuth 2.0 + PKCE | Short-lived tokens, refresh rotation |
| Service-to-service | mTLS | SPIFFE/SPIRE for identity |
| Session tokens | Random 256-bit, HttpOnly cookie | Regenerate on privilege change |

### Header Security Checklist
```
Strict-Transport-Security: max-age=63072000; includeSubDomains; preload
Content-Security-Policy: default-src 'none'; script-src 'nonce-{random}' 'strict-dynamic'; ...
X-Content-Type-Options: nosniff
X-Frame-Options: DENY (or use CSP frame-ancestors 'none')
Referrer-Policy: strict-origin-when-cross-origin
Permissions-Policy: camera=(), microphone=(), geolocation=()
Cross-Origin-Opener-Policy: same-origin
Cross-Origin-Resource-Policy: same-origin
Cross-Origin-Embedder-Policy: require-corp
```
