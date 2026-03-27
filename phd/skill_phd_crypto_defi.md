---
name: Top 10 University PhD-Level Cryptocurrency & DeFi Knowledge
description: Top 10 uni PhD — blockchain, Ethereum, smart contracts, DeFi, MEV, L2, ZK proofs, tokenomics, HK regulation
type: feedback
---

# Top 10 University PhD-Level Cryptocurrency & DeFi Knowledge

**Curriculum internalized from:** MIT, Stanford, Berkeley, Princeton, Cornell, ETH Zurich, Imperial College London, University of Chicago, NUS, UIUC

## 1. Blockchain Fundamentals

### Distributed Ledger Technology
- **Blockchain**: append-only linked list of blocks, each containing a cryptographic hash of the previous block header, forming a tamper-evident chain
- **State machine replication**: all honest nodes converge on the same state transition sequence
- **Byzantine fault tolerance**: system tolerates up to f < n/3 Byzantine (arbitrarily malicious) nodes in asynchronous networks (FLP impossibility bounds)
- **CAP theorem tradeoff**: blockchains sacrifice availability or consistency under partition — Bitcoin chooses availability (eventual consistency), Tendermint chooses consistency (halts under partition)

### Consensus Mechanisms

#### Proof of Work (PoW) — Nakamoto Consensus
- **Mechanism**: miners solve partial hash preimage puzzle: find nonce such that `SHA256(SHA256(block_header)) < target`
- **Difficulty adjustment**: Bitcoin recalculates every 2016 blocks (~2 weeks) to maintain 10-minute block interval; `new_target = old_target * (actual_time / expected_time)`, clamped to 4x adjustment max
- **Security model**: honest majority of hashrate (>50%); 51% attack allows double-spend but NOT theft of funds
- **Longest chain rule**: fork choice = most cumulative proof-of-work (not longest chain by block count)
- **Selfish mining** (Eyal & Sirer 2014): profitable above 1/3 hashrate with optimal strategy; withhold blocks to waste honest miners' work
- **Energy**: ~150 TWh/yr for Bitcoin (2024); ASIC-dominated (SHA-256d: Bitmain Antminer S21, ~17.5 J/TH)

#### Proof of Stake (PoS)

**Casper FFG (Ethereum)**:
- **Validators**: stake 32 ETH, propose and attest to blocks
- **Finality**: Casper FFG overlay on LMD-GHOST fork choice; 2/3 supermajority attestations across 2 epochs (64 slots, ~12.8 min) to finalize
- **Slashing conditions**: (1) double voting (attesting to two different blocks in same slot), (2) surround voting (attestation that surrounds or is surrounded by a previous attestation)
- **Inactivity leak**: if chain fails to finalize for >4 epochs, inactive validators' stakes gradually drain until 2/3 supermajority is restored among active validators
- **Validator lifecycle**: pending → active → exiting → withdrawable; activation queue limits churn to ~8 validators/epoch

**Tendermint/CometBFT**:
- **Classical BFT**: deterministic finality in single round (propose → prevote → precommit)
- **Tolerates f < n/3 Byzantine validators**; liveness requires >2/3 online
- **Round-robin proposer selection** weighted by stake
- **Used by**: Cosmos SDK chains (IBC interoperability), Binance Chain

**DPoS (Delegated Proof of Stake)**:
- Token holders vote for a fixed set of block producers (e.g., EOS: 21 BPs, Tron: 27 SRs)
- Higher throughput but more centralized; cartel/vote-buying risks
- Variants: Nominated PoS (Polkadot — NPoS with Phragmen election)

**PBFT (Practical Byzantine Fault Tolerance)**:
- Castro & Liskov 1999; O(n^2) message complexity per consensus round
- Used in permissioned chains (Hyperledger Fabric with Raft/PBFT orderer)
- Deterministic finality, but poor scalability beyond ~100 nodes

### Data Structures

#### Merkle Trees
- Binary hash tree; leaf nodes = H(data), internal nodes = H(left || right)
- **Merkle proof**: O(log n) hashes to prove inclusion of a transaction in a block
- Bitcoin: Merkle root of txids in block header; SPV (Simplified Payment Verification) clients verify tx inclusion without downloading full block

#### State Tries (Ethereum)
- **Modified Merkle Patricia Trie (MPT)**: key-value mapping for world state (accounts), storage, transactions, receipts
- **Nodes**: branch (16 children + value), extension (shared nibble prefix), leaf (remaining key + value)
- **State root**: single 32-byte hash in block header committing to entire world state
- **Verkle trees** (proposed EIP-6800): replace MPT with vector commitments (polynomial/KZG); smaller proofs (~150B vs ~1KB), enabling stateless clients

#### Block Structure
**Bitcoin block header** (80 bytes):
- Version (4B), Previous block hash (32B), Merkle root (32B), Timestamp (4B), Difficulty target (4B), Nonce (4B)

**Ethereum block header** (post-Merge):
- parentHash, stateRoot, transactionsRoot, receiptsRoot, logsBloom, number, gasLimit, gasUsed, timestamp, baseFeePerGas, withdrawalsRoot, blobGasUsed, excessBlobGas, parentBeaconBlockRoot

### Finality
- **Probabilistic (Bitcoin)**: confidence increases exponentially with confirmations; 6 confirmations ≈ 99.97% (for attacker with <30% hashrate)
- **Deterministic (Tendermint, Casper FFG)**: once finalized, reversal requires ≥1/3 stake to be slashed — economic finality
- **Economic finality**: cost to revert = slashed stake; Ethereum: ~$10B+ to revert a finalized block

---

## 2. Bitcoin

### UTXO Model
- **Unspent Transaction Output**: Bitcoin tracks coins as a set of UTXOs, not account balances
- Each UTXO is locked by a scriptPubKey (locking script); spending requires a scriptSig (unlocking script) that satisfies the lock
- **Advantages**: natural parallelism (UTXOs are independent), no nonce/replay issues, privacy (fresh addresses per UTXO)
- **Disadvantages**: complex for stateful applications, UTXO set growth (~90M UTXOs as of 2024)
- **CoinJoin**: multiple users combine inputs/outputs in single transaction for privacy; Wasabi Wallet, JoinMarket

### Script Language
- **Stack-based, non-Turing-complete**: no loops, intentionally limited
- **Opcodes**: OP_DUP, OP_HASH160, OP_EQUALVERIFY, OP_CHECKSIG, OP_CHECKMULTISIG, OP_IF/OP_ELSE, OP_CHECKLOCKTIMEVERIFY (CLTV), OP_CHECKSEQUENCEVERIFY (CSV)
- **Standard scripts**: P2PKH (`OP_DUP OP_HASH160 <pubkeyHash> OP_EQUALVERIFY OP_CHECKSIG`), P2SH, P2WPKH, P2WSH, P2TR
- **Timelock**: CLTV (absolute block height/timestamp), CSV (relative — BIP 112); essential for Lightning

### Transaction Structure
```
Transaction:
  version: 4 bytes
  marker: 0x00 (SegWit flag)
  flag: 0x01
  input_count: varint
  inputs[]:
    prev_txid: 32 bytes (outpoint)
    prev_vout: 4 bytes (output index)
    scriptSig: (empty for SegWit)
    sequence: 4 bytes (for RBF, CSV)
  output_count: varint
  outputs[]:
    value: 8 bytes (satoshis)
    scriptPubKey: variable
  witness[]: (SegWit data, per input)
    witness_items[]
  locktime: 4 bytes
```
- **txid**: H(serialization without witness); **wtxid**: H(full serialization with witness)

### SegWit (BIP 141/143/144)
- Separates witness (signature) data from transaction data
- **Discount**: witness bytes count as 0.25 weight units; block weight limit = 4M WU (vs old 1MB limit)
- Fixes **transaction malleability** (third parties could alter txid by modifying scriptSig)
- Enables Lightning Network (requires non-malleable txids for pre-signed refund transactions)
- **Addresses**: Bech32 (bc1q... for v0), Bech32m (bc1p... for v1/Taproot)

### Taproot (BIP 340/341/342)
- **Schnorr signatures** (BIP 340): linear, enabling key aggregation (MuSig2), batch verification, ~11% smaller than ECDSA
- **Taproot** (BIP 341): P2TR output = tweaked public key; spend via key path (single Schnorr sig, indistinguishable from regular spend) or script path (Merkle branch to reveal one script in a MAST tree)
- **Tapscript** (BIP 342): updated Script for Taproot; OP_CHECKSIGADD replaces OP_CHECKMULTISIG, 10K byte script size limit removed
- **Privacy benefit**: all P2TR spends look identical on-chain regardless of complexity (multisig, timelocks, etc.)

### Lightning Network
- **Layer 2 payment channel network**: off-chain bilateral channels, routed payments

**Payment Channels**:
- **Funding tx**: 2-of-2 multisig UTXO on-chain
- **Commitment txs**: pre-signed, asymmetric (each party holds different version); includes penalty mechanism for publishing revoked state
- **Revocation**: LN-penalty — each state update exchanges revocation secrets; broadcasting old state allows counterparty to sweep all funds

**HTLCs (Hash Time-Locked Contracts)**:
- **Hashlock**: recipient must reveal preimage `r` where `H(r) = h` to claim funds
- **Timelock**: if not claimed within T blocks, sender reclaims funds
- **Atomic multi-hop routing**: A→B→C→D; all HTLCs use same hash; D reveals preimage, settlement cascades back
- **Onion routing**: each hop only knows previous and next hop (Sphinx packet construction)

**Routing**:
- **Gossip protocol**: nodes announce channels, capacities, fee policies
- **Pathfinding**: modified Dijkstra on fee graph; MPP (Multi-Path Payments) splits large payments across routes
- **Capacity limitations**: channel liquidity is directional; rebalancing via circular payments or submarine swaps
- **Current stats** (~2024): ~16K nodes, ~60K channels, ~5000 BTC capacity

### Mining
- **Difficulty adjustment**: every 2016 blocks; target_new = target_old × (time_2016_blocks / 20160 minutes)
- **Halving**: block reward halves every 210,000 blocks (~4 years); 50→25→12.5→6.25→3.125 BTC (2024 halving)
- **Total supply**: 21M BTC; last satoshi mined ~2140; security budget must transition to fee-only
- **Mempool**: unconfirmed transaction pool; miners select by fee rate (sat/vB) to maximize revenue
- **Fee estimation**: analyze mempool depth by fee rate; Bitcoin Core's `estimatesmartfee` uses historical confirmation data
- **Mining pools**: Stratum V2 protocol; FPPS (Full Pay Per Share) vs PPLNS fee models; top pools: Foundry, AntPool, F2Pool
- **Compact blocks** (BIP 152): relay block as short txid list; recipients reconstruct from mempool — reduces propagation delay

---

## 3. Ethereum

### Account Model
- **Two account types**: Externally Owned Accounts (EOA — private key controlled) and Contract Accounts (code-controlled)
- **Account state**: nonce, balance, storageRoot (Merkle root of contract storage), codeHash
- **Advantages over UTXO**: simpler for stateful contracts, native support for smart contract interaction
- **Nonce**: sequential counter preventing replay attacks; must be exact — gap causes pending txs

### Ethereum Virtual Machine (EVM)

**Architecture**:
- **Stack machine**: 1024 max stack depth, 256-bit (32-byte) words
- **Memory**: byte-addressable, linear, volatile (cleared per call frame); expansion cost = quadratic beyond 724 bytes
- **Storage**: 2^256 key-value slots per contract; persistent across calls; SSTORE costs 20K gas (cold, set non-zero), 2.9K (warm), SLOAD 2.1K (cold), 100 (warm)
- **Calldata**: read-only input data; 4 gas/byte (non-zero), cheaper than storage
- **Returndata**: output buffer from last external call

**Key Opcodes**:
- Arithmetic: ADD, MUL, SUB, DIV, SDIV, MOD, ADDMOD, MULMOD, EXP
- Comparison: LT, GT, EQ, ISZERO
- Bitwise: AND, OR, XOR, NOT, SHL, SHR, SAR
- Crypto: SHA3 (Keccak-256)
- Environment: ADDRESS, BALANCE, CALLER, CALLVALUE, CALLDATALOAD, GASPRICE, BLOCKHASH, CHAINID
- Storage: SLOAD, SSTORE
- Control: JUMP, JUMPI, JUMPDEST, REVERT, STOP, RETURN, SELFDESTRUCT (deprecated EIP-6049)
- Call: CALL, STATICCALL, DELEGATECALL, CREATE, CREATE2
- EIP-1153: TLOAD, TSTORE (transient storage — cleared after transaction; cheap cross-function communication)

**Gas**:
- Metering unit preventing infinite execution; each opcode has fixed gas cost
- **Gas limit**: per-transaction maximum; block gas limit ~30M (target 15M with EIP-1559 elasticity)
- **EIP-2929** (Berlin): access lists; cold vs warm access pricing (2100 vs 100 gas for SLOAD)
- **Out of gas**: execution reverts, but gas is consumed (paid to block producer)

### Solidity

**Storage Layout**:
- State variables packed left-to-right in 32-byte slots; `uint128 a; uint128 b;` share slot 0
- Dynamic arrays: `keccak256(slot)` = start of data; length stored at slot
- Mappings: `keccak256(key . slot)` = value location; keys not enumerable
- Strings/bytes: short (≤31 bytes) stored in-place with length*2 in lowest byte; long strings: slot stores length*2+1, data at keccak256(slot)
- **Storage collisions**: critical risk in proxy patterns; EIP-1967 standardizes storage slots

**Proxy Patterns**:
- **Transparent Proxy** (OpenZeppelin): admin calls hit proxy logic, users delegatecall to implementation; admin cannot call implementation functions (selector clash protection)
- **UUPS (Universal Upgradeable Proxy Standard)**: upgrade logic lives in implementation contract; cheaper deployment, but if implementation lacks upgrade function, contract is frozen permanently
- **Beacon Proxy**: multiple proxies point to a beacon contract; single beacon upgrade updates all proxies simultaneously
- **Diamond/EIP-2535**: multiple implementation contracts (facets); function selector → facet mapping in diamond storage; unlimited contract size, modular upgrades

**Upgradeable Contracts**:
- `delegatecall`: execute implementation code in proxy's storage context
- **Initializer pattern**: constructors don't work with proxies (constructor runs in implementation context); use `initialize()` with `initializer` modifier
- **Storage gaps**: `uint256[50] __gap;` reserves slots for future base contract variables
- **Namespaced storage** (EIP-7201): `keccak256("namespace.storage.slot") - 1` to avoid collision

### ABI Encoding
- **Function selector**: first 4 bytes of `keccak256("functionName(type1,type2)")`
- **Static types**: left-padded to 32 bytes (uint, address, bool, bytesN)
- **Dynamic types** (bytes, string, arrays): offset pointer (32B) → length (32B) → data
- **abi.encode**: standard encoding with padding; **abi.encodePacked**: tightly packed, no padding — NEVER use for hashing multiple dynamic types (collision risk)

### Beacon Chain & Proof of Stake

**Validators**:
- 32 ETH stake; activation queue: ~900 validators/day max churn
- **Proposer**: selected pseudo-randomly (RANDAO + validator index), weighted by effective balance
- **Attestation**: vote on head of chain (LMD-GHOST) + source/target checkpoints (Casper FFG)
- **Committees**: validators shuffled into committees per slot; each committee attests to one slot
- **Sync committees**: 512 validators updated every ~27 hours; produce light client signatures

**Slashing**:
- **Double proposal**: proposing two blocks in same slot
- **Double vote**: two attestations for same target epoch
- **Surround vote**: attestation source/target surrounds or is surrounded by previous attestation
- **Penalty**: minimum 1/32 of stake + correlation penalty (up to full stake if many slashed simultaneously)
- **Whistleblower reward**: 1/512 of slashed validator's effective balance

**MEV in PoS**:
- Proposer can reorder/insert transactions; MEV-Boost separates proposer and builder roles
- **Proposer-Builder Separation (PBS)**: proposers auction block space to builders; builders construct optimal blocks
- Post-Merge: validators earn MEV via tips and MEV-Boost relay payments

### EIP-1559 (London)
- **Base fee**: algorithmically determined; increases/decreases by max 12.5% per block based on gas utilization vs 15M target
- **Base fee burned**: deflationary pressure on ETH supply (ultrasound money thesis)
- **Priority fee (tip)**: goes to block producer; incentivizes inclusion
- **Max fee**: `maxFeePerGas` = maximum total willing to pay; refund = maxFee - (baseFee + priorityFee)
- **Fee estimation**: `baseFee` from latest block + suggested priority fee (2 gwei typical)
- **Impact**: more predictable fees, reduced overpayment, ~3M ETH burned since London

### EIP-4844 (Proto-Danksharding, Deneb/Cancun)
- **Blob transactions**: new tx type carrying ~128KB binary blobs (max 6 blobs/block)
- **Blob data**: NOT accessible to EVM; only blob commitment (KZG) available via BLOBHASH opcode
- **Data availability**: blobs pruned after ~18 days (4096 epochs); sufficient for L2 fraud/validity proof windows
- **KZG commitments**: polynomial commitment scheme; trusted setup ceremony (140K+ participants)
- **Blob fee market**: separate base fee for blob gas; target 3 blobs/block, max 6
- **Impact**: 10-100x cheaper L2 data posting; Optimism/Arbitrum/Base fees dropped >90%
- **Full danksharding** (future): data availability sampling (DAS), 2D KZG, target 32 blobs/block (16MB/block)

---

## 4. Smart Contracts

### Design Patterns

**Factory Pattern**:
- Contract that deploys other contracts; `CREATE` (address = keccak256(deployer, nonce)) or `CREATE2` (address = keccak256(0xff, deployer, salt, initCodeHash))
- **Minimal Proxy (EIP-1167)**: clone factory deploying cheap (~45 byte) proxies; all delegatecall to single implementation
- **Deterministic deployment**: CREATE2 enables pre-computed addresses; useful for counterfactual instantiation

**Proxy Patterns**: (see Solidity section above)

**Diamond Pattern (EIP-2535)**:
- Single proxy with multiple facets (implementation contracts)
- `diamondCut()`: add/replace/remove function selectors
- **Diamond storage**: each facet uses unique storage position `keccak256("diamond.storage.facetname")`
- Overcomes 24KB contract size limit (EIP-170)

**Pull Payment**:
- Instead of pushing ETH via `transfer()` (2300 gas, can fail), credit a mapping; recipients call `withdraw()`
- Prevents reentrancy and handles contracts that reject ETH

**Other Patterns**:
- **Checks-Effects-Interactions (CEI)**: validate → update state → external calls; prevents reentrancy
- **Emergency stop (circuit breaker)**: `Pausable` modifier from OpenZeppelin
- **Access control**: `Ownable`, `AccessControl` (role-based), `TimelockController` (governance delay)
- **Commit-reveal**: hash commitment in tx1, reveal in tx2; prevents front-running in auctions/voting

### Security Vulnerabilities

**Reentrancy**:
- Attacker contract's fallback/receive function calls back into victim before state updates
- **Classic**: The DAO hack (2016, $60M); `withdraw()` sent ETH before zeroing balance
- **Cross-function**: reentering a different function that reads stale state
- **Cross-contract**: reentering through a different contract sharing state
- **Read-only reentrancy**: view function returns stale state during reentrant call; affects protocols reading external contract state (e.g., Curve LP price during remove_liquidity)
- **Mitigations**: CEI pattern, `ReentrancyGuard` (mutex), EIP-1153 transient storage locks

**Flash Loan Attacks**:
- Borrow unlimited capital in single transaction (no collateral); execute arbitrage/manipulation, repay in same tx
- **Oracle manipulation**: use flash loan to skew AMM price, then exploit protocol using that AMM as price oracle
- **Examples**: bZx ($1M, 2020), Cream Finance ($130M, 2021), Euler ($197M, 2023)
- **Mitigation**: TWAP oracles, Chainlink feeds, multi-block delay, flash loan-resistant oracle design

**Oracle Manipulation**:
- Spot price oracles (single block) trivially manipulable via flash loans or large trades
- **TWAP (Time-Weighted Average Price)**: resistant to single-block manipulation but vulnerable to multi-block attacks with sufficient capital
- **Chainlink**: decentralized oracle network; multiple independent nodes, median aggregation, deviation/heartbeat triggers
- **Pyth**: pull-based oracle; on-demand price updates with Pythnet attestations

**Front-running & Sandwich Attacks**:
- **Front-running**: observer sees pending tx in mempool, submits same/similar tx with higher gas to execute first
- **Sandwich**: attacker places buy before victim's swap (front-run) and sell after (back-run), profiting from price impact
- **Mitigation**: private mempools (Flashbots Protect), commit-reveal, MEV-aware slippage settings, batch auctions (CoW Protocol)

**Other Vectors**:
- **Integer overflow/underflow**: pre-Solidity 0.8 (no default checks); use SafeMath or ≥0.8
- **Delegatecall to untrusted contract**: attacker controls implementation, writes to victim's storage
- **tx.origin phishing**: `tx.origin` returns EOA, not calling contract; never use for auth
- **Unchecked return values**: low-level `.call()` returns bool; must check
- **Denial of Service**: unbounded loops, block gas limit griefing, unexpected revert in push patterns
- **Signature replay**: missing chainId/nonce in EIP-712 signed messages
- **Storage collision in proxies**: implementation upgrade changes variable layout, corrupting data

### Formal Verification
- **SMTChecker** (Solidity built-in): bounded model checking via SMT solvers (Z3, CVC5)
- **Certora Prover**: specification language (CVL) for invariant checking; checks all reachable states
- **Halmos**: symbolic execution framework for Foundry tests
- **KEVM**: formal semantics of EVM in K framework; full EVM specification
- **Runtime Verification**: real-time monitoring of deployed contracts against specifications

### Development Frameworks

**Foundry**:
- Rust-based, fast compilation and testing
- **forge**: build, test (Solidity-native tests), fuzz, invariant test, fork testing
- **cast**: CLI for interacting with contracts, sending transactions, reading state
- **anvil**: local EVM node (fork mainnet at specific block)
- **chisel**: Solidity REPL
- **Fuzz testing**: auto-generates random inputs; `function test_fuzz(uint256 x) public`
- **Invariant testing**: stateful fuzzing; define target contracts and invariants

**Hardhat**:
- JavaScript/TypeScript ecosystem; plugins (ethers.js, Waffle, gas reporter)
- **Hardhat Network**: local EVM with console.log, stack traces, mainnet forking
- **Tasks & scripts**: deployment automation, verification on Etherscan

**OpenZeppelin Contracts**:
- Audited, community-standard implementations: ERC20, ERC721, ERC1155, Access Control, Governance, Proxy, etc.
- **Defender**: admin dashboard, relayer, automated monitoring, upgrade management

---

## 5. DeFi Protocols

### Automated Market Makers (AMMs)

**Constant Product (Uniswap v2)**:
- Invariant: `x * y = k` (where x, y are reserve quantities)
- **Price**: `dy = y * dx / (x + dx)` (with fee); price = y/x
- **Swap fee**: 0.3% (0.25% to LPs, 0.05% to protocol if enabled)
- **LP tokens**: minted proportional to liquidity share; burned on withdrawal
- **Price impact**: larger trades → worse execution; slippage = f(trade_size / reserve_size)

**Uniswap v3 — Concentrated Liquidity**:
- LPs provide liquidity within custom price ranges [p_a, p_b]
- **Capital efficiency**: up to 4000x vs v2 for tight ranges
- **Tick system**: discrete price points; `price = 1.0001^tick`; tick spacing varies by fee tier (1bp, 5bp, 30bp, 100bp)
- **Liquidity math**: `L = sqrt(x * y)`; within range: `Δx = L * (1/√p_lower - 1/√p_upper)`, `Δy = L * (√p_upper - √p_lower)`
- **NFT positions**: each LP position is unique (ERC-721), not fungible
- **Active liquidity**: only in-range positions earn fees; out-of-range = single asset, earning nothing
- **JIT (Just-In-Time) liquidity**: MEV strategy — add concentrated liquidity just before large swap, remove after

**Uniswap v4**:
- **Singleton contract**: all pools in one contract; saves gas on multi-hop swaps
- **Hooks**: custom logic at pool lifecycle points (beforeSwap, afterSwap, beforeAddLiquidity, etc.)
- **Flash accounting**: net-settle balances at end of transaction; enables complex multi-pool operations
- **Native ETH support**: no WETH wrapping needed
- **Custom curves**: hooks enable non-xy=k AMMs (e.g., oracle-based, dynamic fees)

**Impermanent Loss Formula**:
```
IL = 2√p / (1 + p) - 1
where p = price_ratio (current_price / entry_price)
```
- At 2x price change: IL = 2√2/(1+2) - 1 ≈ -5.7%
- At 5x: IL ≈ -25.5%
- IL is "impermanent" — reverts if price returns to entry; becomes permanent on withdrawal
- **For v3 concentrated positions**: IL amplified proportionally to capital efficiency multiple

**Curve Finance**:
- **StableSwap invariant**: hybrid of constant-product and constant-sum; `A * n^n * Σx + D = A * D * n^n + D^(n+1) / (n^n * Πx)`
- **Amplification parameter A**: higher A → flatter curve near peg → less slippage for stablecoin swaps
- **Tricrypto**: extended to volatile assets with modified invariant
- **veCRV**: vote-escrowed CRV; lock CRV for up to 4 years; boost LP rewards (up to 2.5x), governance voting, protocol fee share
- **Curve Wars**: protocols (Convex, Yearn) accumulate veCRV to direct gauge emissions to their pools

### Lending Protocols

**Aave**:
- **Deposit → aTokens**: interest-bearing, rebasing (balance increases each block); 1:1 redeemable
- **Variable rate**: utilization-based model; rate jumps above optimal utilization (kink model)
- **Stable rate**: semi-fixed, can be rebalanced if market conditions change significantly
- **Health Factor**: `HF = Σ(collateral_i * LTV_i) / total_debt`; liquidation when HF < 1
- **Liquidation**: liquidator repays up to 50% of debt, receives collateral + liquidation bonus (5-15%)
- **Flash loans**: borrow any amount with 0.09% fee, must repay in same transaction; no collateral needed
- **E-mode (Efficiency Mode)**: correlated assets (e.g., stablecoins) get higher LTV (up to 97%)
- **Isolation mode**: new/risky assets can only borrow specific stablecoins up to a debt ceiling
- **Aave v3**: cross-chain portals, supply/borrow caps, risk admins

**Compound**:
- **cTokens**: interest-bearing, exchange-rate based (not rebasing); exchange rate increases over time
- **Interest rate model**: `borrowRate = baseRate + multiplier * utilization` (below kink); `borrowRate = jumpMultiplier * (utilization - kink) + normalRate` (above kink)
- **Utilization**: `U = totalBorrows / (totalCash + totalBorrows - totalReserves)`
- **Compound III (Comet)**: single-asset borrowing model; supply multiple collaterals, borrow only one asset (e.g., USDC)
- **Governance**: COMP token, Governor Bravo, timelock

### Stablecoins

**Algorithmic/Crypto-Collateralized**:
- **MakerDAO (DAI)**: over-collateralized (150%+); CDPs (Collateral Debt Positions) / Vaults
  - **Stability fee**: interest on DAI debt (set by governance)
  - **Dai Savings Rate (DSR)**: yield on DAI deposits; funded by stability fees
  - **Liquidation**: if collateral ratio drops below threshold; Dutch auction (Clipper module)
  - **PSM (Peg Stability Module)**: swap USDC↔DAI at 1:1; maintains peg but introduces centralization risk
  - **Multi-collateral**: ETH, WBTC, stETH, real-world assets (RWA)

**Fiat-Backed**:
- **USDC** (Circle): 1:1 USD reserves (Treasuries + cash); regulated, monthly attestations; can blacklist addresses
- **USDT** (Tether): largest by market cap; reserves include Treasuries, commercial paper (historically controversial), secured loans
- **Depegging risk**: SVB collapse (March 2023) briefly depegged USDC to $0.87

**Algorithmic (Uncollateralized/Under-Collateralized)**:
- **UST/LUNA**: mint/burn mechanism; $1 UST ↔ $1 of LUNA; death spiral when LUNA sell pressure exceeded capacity (May 2022, ~$40B lost)
- **FRAX**: fractional-algorithmic; partially collateralized + algorithmic stabilization
- **Ethena USDe**: delta-neutral strategy (ETH spot + short perp); not truly collateralized, dependent on funding rates

### Derivatives

**Perpetual Futures**:
- No expiry; funding rate mechanism maintains peg to spot price
- **Funding rate**: periodic payment between longs and shorts; `funding_rate = clamp(TWAP_mark - TWAP_index, ±0.05%) + interest_rate`
- Positive funding → longs pay shorts (market is bullish); negative → shorts pay longs
- **Mark price**: index price + decaying basis; used for liquidation calculation (not manipulation-prone last trade price)

**GMX**:
- **GLP pool**: multi-asset liquidity pool (ETH, BTC, USDC, etc.); LPs are counterparty to all trades
- **Zero slippage**: trades execute at Chainlink oracle price (for size up to open interest caps)
- **Fees**: 0.1% open/close + borrow fee (proportional to utilization)
- **GMX v2 (GM pools)**: isolated pools per market, funding rate mechanism, synthetic assets

**Synthetix**:
- **Synths**: synthetic assets tracking real-world prices (sUSD, sETH, sEUR, sBTC)
- **Debt pool**: SNX stakers mint sUSD against 400%+ collateral ratio; share a global debt pool
- **Debt mirror**: individual debt fluctuates based on all synth traders' PnL
- **Perps v2/v3**: on Optimism; dynamic funding, Pyth oracle integration
- **V3**: modular architecture, multi-collateral, cross-chain, permissionless market creation

---

## 6. Yield Strategies

### Liquidity Mining
- Protocols distribute governance tokens to LPs to bootstrap liquidity (e.g., COMP, UNI, SUSHI)
- **Emission schedule**: typically decreasing over time; early farmers earn most
- **APR vs APY**: APY = (1 + APR/n)^n - 1; auto-compounding matters for high-rate farming

### Yield Farming
- Actively moving capital between protocols to maximize returns
- **Strategies**: LP in highest-APR pool, stake LP tokens for additional rewards, borrow against LP position to re-enter
- **Risks**: smart contract risk, impermanent loss, token price decline, rug pulls, protocol exploits

### Leverage Loops
- **Recursive borrowing**: deposit asset → borrow stablecoin → swap to asset → re-deposit → repeat
- **Effective leverage**: `1 / (1 - LTV)` at limit; e.g., 80% LTV → 5x max leverage
- **Use case**: amplify staking rewards (e.g., deposit stETH, borrow ETH, buy more stETH)
- **Risk**: liquidation cascade if collateral value drops or borrow rate spikes
- **Example**: Aave stETH/ETH loop: ~3-5x leverage on staking yield; liquidation risk minimal if stETH maintains peg

### Delta-Neutral Strategies
- **Basis trade**: long spot + short perpetual; earn funding rate with zero directional exposure
- **Ethena USDe**: institutional-scale basis trade; deposit stETH → short ETH perp → collect staking yield + funding
- **Risk**: negative funding periods, counterparty/exchange risk, stETH depeg, liquidation during extreme volatility
- **Cash-and-carry**: buy spot, sell calendar future at premium; earn basis (annualized 10-40% in crypto bull markets)

### Auto-Compounders
- **Yearn Finance**: automated yield optimization; deposit to Vaults, strategies auto-compound rewards
- **Strategies**: complex multi-protocol strategies (e.g., deposit to Curve, stake in Convex, auto-harvest CRV/CVX, compound)
- **Vault tokens (yvTokens)**: share-based; value appreciates as strategy earns yield
- **Beefy Finance**: multi-chain auto-compounder; wider protocol coverage

### Liquid Staking
- **Lido (stETH)**: stake ETH, receive stETH (rebasing token); use in DeFi while earning ~3-4% staking yield
- **wstETH**: wrapped stETH; non-rebasing (value appreciates vs ETH); better for DeFi composability
- **Rocket Pool (rETH)**: decentralized; permissionless node operators with 8 ETH + RPL bond; rETH = non-rebasing LST
- **cbETH** (Coinbase): centralized LST; institutional grade
- **Risk**: validator slashing (insured by Lido/RP), smart contract risk, liquidity risk (secondary market discount), depegging during mass exits

### Restaking (EigenLayer)
- **Concept**: reuse staked ETH to secure additional protocols (AVS — Actively Validated Services)
- **Native restaking**: point validator withdrawal credentials to EigenPod; restake beacon chain ETH
- **LST restaking**: deposit stETH/rETH/cbETH into EigenLayer
- **AVS**: EigenDA (data availability), oracle networks, bridges, keeper networks — each imposes additional slashing conditions
- **Risk**: compounding slashing risk across multiple AVS; smart contract risk; operator collusion
- **EigenLayer points/EIGEN token**: governance + intersubjective slashing (social consensus for non-attributable faults)
- **Liquid Restaking Tokens (LRTs)**: EtherFi (eETH), Renzo (ezETH), Puffer (pufETH) — composable restaking exposure

---

## 7. MEV (Maximal Extractable Value)

### Taxonomy
- **MEV**: total value extractable by reordering, inserting, or censoring transactions in a block
- Previously "Miner Extractable Value" (PoW era); now primarily validator/proposer MEV

### MEV Supply Chain (Post-Merge)

**Searchers**:
- Monitor mempool/state for MEV opportunities; construct transaction bundles
- Run simulations against forked state to verify profitability
- Compete on speed (latency) and strategy sophistication

**Builders**:
- Construct full blocks from searcher bundles + public mempool transactions
- Maximize block value (tips + MEV); bid in auction for block space
- Top builders: beaverbuild, Titan, rsync, Flashbots

**Relayers**:
- Trusted intermediaries between builders and proposers
- Verify block validity and builder payment; prevent proposer from stealing MEV
- **MEV-Boost relay**: Flashbots, bloXroute, Ultrasound, Agnostic

**Proposers (Validators)**:
- Select highest-value block from relay auction
- **MEV-Boost**: sidecar to consensus client; queries multiple relays for optimal block
- ~90%+ of Ethereum blocks built via MEV-Boost (2024)

### MEV Strategies

**DEX Arbitrage**:
- Price discrepancies between DEXes/pools; atomic arbitrage in single transaction
- **Cyclic arbitrage**: A→B→C→A across multiple pools; solved via Bellman-Ford for negative cycles
- Most competitive MEV type; margins compressed to near-zero for common paths

**Liquidations**:
- Monitor lending protocol positions approaching HF < 1; submit liquidation transaction
- **Priority gas auction (PGA)**: searchers compete on gas price; extracted value = liquidation bonus - gas cost
- Flash loans enable liquidation with zero capital

**Sandwich Attacks**:
- Front-run victim swap (push price up), back-run (sell at inflated price)
- **Profit**: proportional to victim's trade size and slippage tolerance
- **Cost to victim**: worse execution price (hidden tax)
- **Mitigation**: private transaction submission (Flashbots Protect, MEV Blocker), low slippage tolerance, MEV-aware routing

**Backrunning**:
- Place transaction immediately after a target transaction
- **Examples**: arbitrage after large swap, claim after oracle update, liquidate after price drop
- Less harmful than front-running/sandwiching; can be value-neutral

**Time-Bandit Attacks**:
- Reorg past blocks to steal MEV retroactively; requires >50% hashrate (PoW) or significant stake (PoS)
- Theoretical in PoS due to finality; practical concern in PoW with high-value MEV opportunities
- Finality (Casper FFG) makes this economically irrational for finalized blocks

### Proposer-Builder Separation (PBS)
- **Current**: enshrined via MEV-Boost (out-of-protocol); proposers trust relays
- **ePBS (enshrined PBS)**: protocol-level builder auction; removes relay trust assumption
- **Inclusion lists**: proposers specify transactions that MUST be included; anti-censorship mechanism
- **FOCIL (Fork-Choice Enforced Inclusion Lists)**: committee-based inclusion list construction
- **MEV smoothing**: distribute MEV across validator set to reduce variance

---

## 8. Layer 2 Scaling

### Rollups — General

- **Core idea**: execute transactions off-chain, post transaction data (or state diffs) to L1 for data availability
- **Inherit L1 security**: L1 verifies correctness (validity proof) or assumes correctness with fraud challenge window
- **State commitment**: rollup posts state root to L1 contract; L1 contract = canonical state

### Optimistic Rollups

**Mechanism**:
- Transactions executed off-chain by sequencer; state roots posted to L1
- **Fraud proof window**: ~7 days; anyone can submit fraud proof showing invalid state transition
- **Interactive fraud proof** (Arbitrum): multi-round bisection game; dispute narrowed to single instruction, executed on L1
- **Non-interactive** (Optimism Cannon): single-round proof; re-execute disputed transaction on-chain (via MIPS on-chain VM)

**Arbitrum**:
- **Arbitrum One**: flagship rollup; Nitro upgrade (WASM-based fraud proofs, Geth fork for execution)
- **Arbitrum Nova**: AnyTrust model; data committee instead of full L1 DA (cheaper, for gaming/social)
- **Stylus**: WASM smart contracts alongside EVM; write in Rust, C, C++
- **Orbit**: L3 chains built on Arbitrum; customizable

**Optimism (OP Stack)**:
- **OP Mainnet**: EVM-equivalent rollup; Bedrock architecture (modular, minimal diff from Geth)
- **Superchain**: network of OP Stack chains sharing security and communication layer (Base, Zora, Mode, etc.)
- **Fault proofs**: Cannon (MIPS VM) for on-chain dispute resolution
- **Revenue**: transaction fees - L1 data posting costs; sequencer profits redistributed via RetroPGF

### ZK Rollups

**Mechanism**:
- Sequencer executes transactions, generates cryptographic validity proof (zk-SNARK/STARK)
- L1 verifier contract checks proof; valid → state root updated; **no challenge period** (instant finality from L1 perspective)
- **Prover cost**: generating proofs is computationally expensive (GPUs, FPGAs, specialized hardware)

**zkSync (Era)**:
- **zkEVM type 4** (language-level): compiles Solidity/Vyper to custom ZK-friendly bytecode (not EVM bytecode)
- LLVM-based compiler; some EVM differences (gas costs, precompiles)
- **Account abstraction**: native; all accounts are smart contract accounts
- **Boojum**: STARK-based proof system; GPU prover
- **Hyperchains**: L3 ZK chains (customizable ZK rollups)

**StarkNet**:
- **STARK proofs**: no trusted setup, quantum-resistant, larger proofs than SNARKs
- **Cairo**: custom language for STARK-provable programs; not EVM-compatible
- **SHARP**: Shared Prover; multiple StarkEx apps share proof costs
- **Recursive proofs**: prove validity of proofs; compress multiple blocks into single L1 proof
- **Kakarot**: EVM implemented in Cairo (EVM-on-StarkNet compatibility layer)

**Polygon zkEVM**:
- **Type 2 zkEVM**: EVM-equivalent at bytecode level; existing Solidity contracts deploy without modification
- **Proof system**: custom SNARK (PLONK + FRI); proving time ~minutes per batch
- Targets full EVM equivalence including opcodes, precompiles, gas costs

### Validity Proofs vs Fraud Proofs

| | Validity Proofs (ZK) | Fraud Proofs (Optimistic) |
|---|---|---|
| Assumption | Prove correctness | Assume correct, challenge if wrong |
| Finality | Immediate (once proof verified) | Delayed (7-day challenge window) |
| Cost | High prover computation | Low (fraud proof only if dispute) |
| Withdrawal | Fast (~hours, proof generation) | 7 days (unless liquidity bridges) |
| Complexity | Complex cryptography | Simpler execution, complex dispute games |

### Data Availability
- **On-chain (calldata)**: all tx data posted to L1; most secure but expensive (~16 gas/byte)
- **EIP-4844 blobs**: dedicated DA layer; ~0.0001-0.001 ETH/blob; pruned after 18 days
- **Off-chain DA**: validium (StarkEx), Arbitrum Nova (DAC); cheaper but weaker security guarantees
- **Dedicated DA layers**: Celestia, EigenDA, Avail; modular DA with economic security guarantees
- **Data availability sampling (DAS)**: future Ethereum upgrade; nodes verify DA by sampling random chunks

### Bridging

**Lock-and-Mint**:
- Lock asset on source chain → mint wrapped version on destination
- **Canonical bridge**: official L1↔L2 bridge; trusted (secured by rollup's own proof system)
- **Third-party bridges**: independent validators/relayers; faster but additional trust assumptions

**Cross-Chain Messaging**:
- **L1↔L2 messaging**: send messages via rollup's canonical bridge (e.g., Arbitrum's Inbox/Outbox)
- **Cross-L2**: currently requires routing through L1 (slow); future: direct L2↔L2 via shared proving
- **LayerZero**: ultra-light node + oracle + relayer; configurable security
- **Wormhole**: guardian network (19 validators) for cross-chain VAA (Verified Action Approval)
- **Bridge exploits**: Ronin ($625M), Wormhole ($320M), Nomad ($190M) — bridges are high-value targets

### Sequencer Decentralization
- **Current state**: most rollups run centralized sequencer (single point of failure/censorship)
- **Shared sequencing**: Espresso, Astria; decentralized sequencer set serving multiple rollups
- **Based rollups**: L1 proposers also sequence L2 transactions; maximum decentralization but potentially higher latency
- **Forced inclusion**: L1 mechanism allowing users to bypass sequencer (Arbitrum: delayed inbox, Optimism: L1 deposits)

---

## 9. Zero-Knowledge Proofs

### Fundamentals
- **ZKP**: prove knowledge of a statement without revealing the underlying information
- **Properties**: completeness (honest prover convinces), soundness (dishonest prover fails), zero-knowledge (verifier learns nothing beyond validity)
- **Interactive vs non-interactive**: Fiat-Shamir heuristic transforms interactive proofs to non-interactive (via hash function as random oracle)

### zk-SNARKs (Succinct Non-interactive ARguments of Knowledge)

**Groth16**:
- Most gas-efficient verifier (~200K gas on Ethereum); proof size = 3 group elements (~128 bytes)
- **Requires trusted setup**: per-circuit (toxic waste: if setup compromised, fake proofs possible)
- **Pairing-based**: BN254/BLS12-381 elliptic curves
- **Used by**: Zcash Sapling, Tornado Cash, Loopring

**PLONK (Permutations over Lagrange-bases for Oecumenical Noninteractive arguments of Knowledge)**:
- **Universal trusted setup**: one ceremony for all circuits (up to a size bound); updateable
- **KZG polynomial commitments**: proof = one group element; efficient batch verification
- **Arithmetization**: PLONK gates (addition + multiplication); custom gates extend expressiveness
- **Variants**: TurboPlonk, UltraPlonk (lookup tables), HyperPlonk, Plonky2 (FRI-based, no trusted setup)
- **Plonky2/Plonky3** (Polygon): combines PLONK with FRI; recursive-friendly, fast prover

### zk-STARKs (Scalable Transparent ARguments of Knowledge)
- **No trusted setup**: transparent (uses publicly verifiable randomness)
- **Quantum-resistant**: based on hash functions (collision resistance), not elliptic curves
- **Proof size**: ~50-100KB (larger than SNARKs); verification cost higher
- **FRI (Fast Reed-Solomon IOP)**: polynomial commitment via repeated folding + Merkle trees
- **Scalability**: prover time quasi-linear; verification polylogarithmic
- **Used by**: StarkNet, StarkEx (dYdX, Immutable X, Sorare)

### Arithmetic Circuits & R1CS

**Arithmetic Circuits**:
- Programs compiled to addition/multiplication gates over finite field
- **Witness**: assignment of all wire values satisfying the circuit
- **Flattening**: complex operations → primitive gates (e.g., `x^3` → `t1 = x*x; t2 = t1*x`)

**R1CS (Rank-1 Constraint System)**:
- Each constraint: `(A · w) * (B · w) = (C · w)` where A, B, C are coefficient vectors, w = witness
- System of m constraints over n variables
- **QAP (Quadratic Arithmetic Program)**: polynomial representation of R1CS; enables efficient SNARK verification
- **Circom**: DSL for writing R1CS circuits; compiles to Groth16/PLONK provers

**AIR (Algebraic Intermediate Representation)**:
- STARK arithmetization; define transition constraints over execution trace
- **Trace**: table of field elements; each row = computation step
- **Transition constraints**: polynomial relations between consecutive rows
- Cairo programs compile to AIR automatically

### Trusted Setup
- **Powers of tau ceremony**: participants sequentially contribute randomness; security requires at least ONE honest participant
- **Universal**: PLONK; one setup for all circuits ≤ max size
- **Circuit-specific**: Groth16; new setup per circuit
- **Zcash ceremonies**: Sprout (6 participants), Sapling (90+), Powers of Tau (87+ independent contributions)
- **KZG ceremony**: Ethereum's EIP-4844; 140K+ participants; largest trusted setup ever

### Recursive Proofs
- **Concept**: prove that a previous proof is valid; compress computation arbitrarily
- **Incrementally Verifiable Computation (IVC)**: chain proofs together; each step proves "previous proof is valid AND this step is correct"
- **Applications**: aggregate multiple ZK rollup batches into single L1 proof; reduce verification cost
- **Nova**: folding scheme for IVC; R1CS based; efficient recursive step
- **Halo**: recursive proof composition without trusted setup (Zcash Orchard)

### Applications

**Privacy (Tornado Cash)**:
- Deposit: compute `commitment = H(nullifier, secret)`; insert commitment into Merkle tree
- Withdraw: generate ZKP proving "I know a (nullifier, secret) whose commitment is in the tree" without revealing which commitment
- **Nullifier**: prevents double-spending (same commitment can only be withdrawn once)
- **OFAC sanctioned** (Aug 2022); smart contract immutable but frontend/relayers restricted

**Scaling (ZK Rollups)**:
- Validity proof attests to correct execution of thousands of transactions
- L1 verifier checks proof in ~300K gas regardless of batch size
- State diffs (not full tx data) sufficient for reconstruction with validity proof

**Identity (Semaphore)**:
- Prove membership in a group without revealing which member you are
- **Signals**: anonymous signaling with rate limiting (via external nullifier)
- Applications: anonymous voting, whistleblowing, sybil resistance (Worldcoin uses similar tech)

**zkML**: prove ML inference correctness without revealing model weights; emerging field

---

## 10. Tokenomics

### Token Supply Models

**Fixed Supply**:
- Bitcoin (21M), BNB (200M originally, burn to 100M target)
- Scarcity narrative; deflationary if tokens lost/burned

**Inflationary**:
- New tokens minted for security/incentives (ETH staking rewards ~3-4% pre-burn)
- Must offset inflation with utility/demand or price declines
- **Tail emission**: constant block reward (Monero); ensures perpetual security budget

**Deflationary**:
- More tokens burned than minted; ETH post-EIP-1559 during high activity periods
- **Buyback-and-burn**: protocol revenue used to buy and burn tokens (BNB quarterly burns)
- Risk: death spiral if deflation exceeds economic activity

**Dual-Token**:
- Governance + utility separation: AXS (governance) / SLP (utility); VET/VTHO; NEO/GAS
- Insulates governance value from inflationary utility token
- Risk: complexity, one token may lose value disproportionately

### Vesting Schedules
- **Cliff**: initial period with no vesting (e.g., 1-year cliff)
- **Linear vesting**: tokens unlock steadily after cliff (e.g., 4-year linear, monthly unlock)
- **Typical allocation**: team (15-20%), investors (15-25%), community/ecosystem (30-50%), treasury (10-20%)
- **TGE (Token Generation Event) unlock**: initial circulating supply (typically 5-15%)
- **Red flags**: large insider allocation, short vesting, no cliff, concentrated holdings

### Governance

**veToken (Vote-Escrowed)**:
- Lock tokens for time period → receive veTokens (non-transferable); longer lock = more voting power
- **Curve (veCRV)**: pioneered model; 1 CRV locked 4 years = 1 veCRV, decays linearly
- **Benefits**: align long-term incentives, reduce sell pressure, boost yields
- **Bribing markets**: Votium, Hidden Hand; protocols bribe veToken holders to vote for their gauge

**Quadratic Voting**:
- Cost of N votes = N^2 tokens; 1 vote = 1 token, 2 votes = 4 tokens, etc.
- Reduces plutocracy; gives more marginal influence to smaller holders
- **Gitcoin Grants**: quadratic funding; matching pool amplifies small donations disproportionately
- **Challenge**: sybil attacks (split into multiple identities for linear cost); requires identity verification

**Conviction Voting**:
- Votes accumulate "conviction" over time; continuous signal rather than discrete yes/no
- Proposals pass when conviction threshold crossed; longer support = more weight
- **Used by**: 1Hive (Honey), Gardens framework
- Resistant to flash loan governance attacks (time-weighted)

### Fee Distribution
- **Revenue share**: protocol fees distributed to token stakers/holders (Sushi → xSUSHI, GMX → esGMX)
- **Real yield**: protocol revenue in ETH/USDC (not own token); distinguishes sustainable protocols
- **Token buyback**: protocol buys own token on market (reduces supply, supports price)
- **Treasury diversification**: hold stables/ETH, not 100% own token

---

## 11. NFTs

### Token Standards

**ERC-721**:
- Each token unique (tokenId → owner mapping); ownerOf, transferFrom, safeTransferFrom, approve, setApprovalForAll
- **tokenURI**: returns metadata URI (JSON with name, description, image, attributes)
- **safeTransferFrom**: checks receiver implements ERC721Receiver (prevents tokens locked in non-compatible contracts)

**ERC-1155 (Multi-Token)**:
- Single contract manages both fungible and non-fungible tokens
- **Batch operations**: transferBatch, balanceOfBatch; gas-efficient for gaming (items, currencies)
- **URI pattern**: `https://api.example.com/token/{id}.json` — ID substitution

### Metadata

**Off-Chain (IPFS)**:
- Content-addressable: `ipfs://QmHash...`; immutable if pinned
- **Pinning services**: Pinata, Infura, nft.storage, web3.storage
- **Risk**: if no one pins, data disappears; "rug pull" if metadata URI points to mutable server

**On-Chain**:
- SVG/JSON stored in contract storage or generated dynamically (Loot, Autoglyphs, Art Blocks)
- **Base64 encoding**: `data:application/json;base64,...` in tokenURI
- Expensive to store but fully decentralized and permanent

**Arweave**:
- Permanent storage (pay once, store forever); `ar://txid`
- **Bundlr/Irys**: L2 for Arweave; cheaper, faster uploads
- Preferred by high-value collections (Permaweb guarantees)

### Royalties (ERC-2981)
- Standard royalty info interface: `royaltyInfo(tokenId, salePrice) → (receiver, royaltyAmount)`
- **NOT enforceable on-chain**: marketplaces can choose to ignore (OpenSea Operator Filter was attempt to enforce)
- **Royalty debate**: creator economy vs free market; most marketplaces moved to optional/zero royalties
- **Creator-controlled**: token-gated transfers (block non-royalty marketplaces); controversial

### Soulbound Tokens (ERC-5192)
- Non-transferable NFTs; bound to an address permanently
- **Use cases**: credentials, reputation, membership, identity, certifications
- **Locked()**: event emitted when token becomes soulbound
- **Vitalik's paper**: "Decentralized Society: Finding Web3's Soul" (2022)

### Dynamic NFTs
- Metadata changes based on external conditions (oracle data, time, owner actions)
- **Chainlink Automation + VRF**: trigger metadata updates based on real-world events
- **ERC-6551 (Token Bound Accounts)**: NFTs as smart contract wallets; NFT can own other assets
- **Examples**: NBA TopShot (stats update), Bored Ape mutations, evolving game items

---

## 12. Security

### Private Key Management

**HD Wallets (BIP-32/39/44)**:
- **BIP-39**: mnemonic phrase (12/24 words) → seed (512-bit via PBKDF2)
- **BIP-32**: hierarchical deterministic derivation; master key → child keys via HMAC-SHA512
  - `CKDpriv(parent_key, index)` → child_key; hardened (index ≥ 2^31) vs normal derivation
  - Hardened: parent public key cannot derive child public keys (more secure)
- **BIP-44**: standard derivation paths: `m/44'/60'/0'/0/0` (Ethereum), `m/44'/0'/0'/0/0` (Bitcoin)
  - purpose / coin_type / account / change / address_index
- **BIP-84**: native SegWit derivation (`m/84'/0'/...`)
- **BIP-86**: Taproot derivation (`m/86'/0'/...`)

### Multisig (Safe/Gnosis Safe)
- **M-of-N threshold**: requires M signatures from N total signers to execute transaction
- **Safe contract**: proxy pattern; modular (modules for spending limits, recovery, etc.)
- **Transaction flow**: propose → confirm (collect M sigs off-chain) → execute
- **Common setups**: 2-of-3 (personal), 3-of-5 (team), 4-of-7 (DAO treasury)
- **Guard contracts**: pre-transaction checks (e.g., restrict token transfers, daily limits)

### MPC Wallets
- **Multi-Party Computation**: key shares distributed across parties; reconstruct signature without assembling full key
- **Threshold ECDSA/Schnorr**: 2-of-3 or t-of-n; looks like single signature on-chain (no smart contract needed)
- **Providers**: Fireblocks, Fordefi, Zengo, Lit Protocol
- **Advantages over multisig**: chain-agnostic (works on Bitcoin, non-EVM), cheaper (single sig), no smart contract deployment
- **Key resharing**: rotate key shares without changing the public key

### Social Recovery
- **Concept**: designate guardians who can collectively replace signing key (if lost/compromised)
- **Vitalik's proposal**: smart contract wallet with guardian-based recovery
- **Implementations**: Argent wallet; guardians can be friends, hardware wallets, institutions
- **Account abstraction (ERC-4337)**: native support for social recovery via smart contract wallets

### Hardware Wallets
- **Secure element**: private keys never leave tamper-resistant chip; sign transactions on device
- **Ledger**: ST33J2M0 secure element; Nano S/X/S+, Stax; closed-source firmware (controversy after Recover feature announcement)
- **Trezor**: open-source; uses general-purpose MCU (less secure element, more auditable)
- **Air-gapped**: Keystone, NGRAVE; QR code communication (no USB/Bluetooth)
- **Shamir backup**: split seed into N shares, require M to reconstruct (Trezor Model T supports natively)

### Smart Contract Auditing
- **Manual review**: line-by-line analysis by security researchers; focus on logic bugs, access control, economic attacks
- **Automated tools**: Slither (static analysis), Mythril (symbolic execution), Echidna (fuzzing), Certora (formal verification)
- **Audit firms**: Trail of Bits, OpenZeppelin, Consensys Diligence, Spearbit, Code4rena (competitive audits)
- **Bug bounties**: Immunefi ($150M+ paid); tiered rewards up to $10M for critical protocol bugs
- **Invariant testing**: define properties that must ALWAYS hold; fuzz test to find violations

### Common Attack Vectors (Summary)
1. **Reentrancy** (cross-function, cross-contract, read-only)
2. **Flash loan oracle manipulation**
3. **Access control** (missing auth checks, privilege escalation)
4. **Front-running / sandwich / MEV**
5. **Price oracle staleness / manipulation**
6. **Integer overflow/underflow** (pre-0.8)
7. **Delegate call to malicious contract**
8. **Governance attacks** (flash loan voting, low quorum)
9. **Bridge exploits** (validator compromise, message spoofing)
10. **Supply chain** (compromised dependencies, malicious upgrades)

---

## 13. Regulation

### Hong Kong (SFC)

**Licensing Framework for Virtual Assets**:
- **Type 1**: Dealing in securities (includes security tokens)
- **Type 7**: Providing automated trading services (VA exchanges)
- **Type 9**: Asset management (VA fund management)
- **VASP regime** (effective June 2023): all centralized VA exchanges operating in HK must be licensed by SFC
  - **Licensed exchanges**: HashKey Exchange, OSL; retail trading allowed for select tokens (BTC, ETH)
  - **Requirements**: insurance/compensation, custody standards, AML/KYC, market surveillance, cybersecurity audit
  - **Professional investors**: >$8M portfolio; broader token access

**SFC Guidelines**:
- **VA futures ETFs**: approved (BTC/ETH futures ETFs listed on HKEX, April 2023)
- **Spot VA ETFs**: approved (BTC/ETH spot ETFs, April 2024); in-kind creation/redemption model
- **Stablecoin regulation**: HKMA proposed licensing regime (2024); fiat-referenced stablecoins require license
- **STO (Security Token Offerings)**: must comply with Securities and Futures Ordinance
- **DeFi**: no specific framework yet; SFC monitoring; intermediaries may need licensing

### EU (MiCA — Markets in Crypto-Assets Regulation)
- **Effective**: phased from June 2024 (stablecoins) to December 2024 (full)
- **CASP (Crypto-Asset Service Provider)**: licensing required for exchanges, custody, advisory, portfolio management
- **Stablecoins**: Asset-Referenced Tokens (ARTs) and E-Money Tokens (EMTs); reserve requirements, redemption rights
- **Issuer obligations**: whitepaper requirements, liability, reserve audits
- **Travel rule**: transfers must include originator/beneficiary information
- **NFTs**: generally exempt unless "fractionalized" or fungible in practice
- **DeFi**: largely out of scope for "truly decentralized" protocols (debatable)

### United States (SEC / CFTC)

**SEC**:
- **Howey Test**: investment contract = (1) investment of money, (2) common enterprise, (3) expectation of profits, (4) from efforts of others
- **SEC v. Ripple** (2023): programmatic sales on exchanges NOT securities; institutional sales ARE securities (partial win)
- **SEC v. Coinbase/Binance** (2023-24): most altcoins classified as unregistered securities
- **Gensler era**: regulation by enforcement; hostile to crypto
- **ETF approvals**: spot BTC ETFs (Jan 2024, 11 approved), spot ETH ETFs (July 2024)
- **SAB 121**: controversial guidance requiring custodians to report crypto on balance sheet (vetoed rescission)

**CFTC**:
- Bitcoin, Ethereum classified as commodities
- Regulates derivatives (futures, options, perpetuals); Binance/KuCoin enforcement actions
- **DeFi enforcement**: Ooki DAO (first DAO enforcement action)

**Stablecoin Bills**:
- Multiple proposed frameworks; federal vs state licensing debate
- **State level**: NY BitLicense, Wyoming DAO LLC, digital asset banks

### AML/KYC

**Travel Rule (FATF Recommendation 16)**:
- **VASP-to-VASP transfers**: originator and beneficiary info must be transmitted (name, address, account number)
- **Threshold**: typically $1,000 (FATF); varies by jurisdiction (EU: €0, US: $3,000)
- **Implementation**: TRISA, Notabene, Shyft, Chainalysis Travel Rule compliance tools
- **Unhosted wallets**: enhanced due diligence for transfers to/from non-custodial wallets (EU requirement above €1,000)
- **On-chain analytics**: Chainalysis, Elliptic, TRM Labs; trace fund flows for compliance
- **Sanctions screening**: OFAC SDN list; Tornado Cash addresses flagged; compliance obligation for all VASPs

---

## 14. Key References

### Foundational Papers
- **Bitcoin Whitepaper**: Nakamoto (2008) — "Bitcoin: A Peer-to-Peer Electronic Cash System"
- **Ethereum Yellow Paper**: Wood (2014) — formal EVM specification, state transition function, gas schedule
- **Ethereum Whitepaper**: Buterin (2013) — smart contract platform design, account model
- **Casper FFG**: Buterin & Griffith (2017) — "Casper the Friendly Finality Gadget"

### Protocol Whitepapers
- **Uniswap v2**: Adams et al. (2020) — constant product AMM formalization
- **Uniswap v3**: Adams et al. (2021) — concentrated liquidity, tick math, oracle improvements
- **Uniswap v4**: Adams et al. (2023) — singleton, hooks, flash accounting
- **Curve StableSwap**: Egorov (2019) — StableSwap invariant derivation
- **Aave v3**: Aave (2022) — efficiency mode, isolation, portals
- **Compound v3 (Comet)**: Leshner & Hayes (2022) — single-asset borrow model
- **EigenLayer**: Kannan (2023) — restaking, AVS, slashing conditions

### MEV Research
- **Flashboys 2.0**: Daian et al. (2019) — first systematic study of MEV; front-running, sandwich, PGA
- **MEV-Explore**: Flashbots dashboard and taxonomy
- **PBS research**: Ethereum Foundation; ePBS, FOCIL, MEV smoothing proposals

### Books
- **Mastering Bitcoin**: Antonopoulos (3rd ed.) — comprehensive Bitcoin technical reference
- **Mastering Ethereum**: Antonopoulos & Wood — EVM, Solidity, DeFi, tokens, security
- **The Infinite Machine**: Russo — Ethereum history narrative

### EIP References
- **EIP-20**: ERC-20 token standard
- **EIP-721**: ERC-721 NFT standard
- **EIP-1155**: Multi-token standard
- **EIP-1559**: Fee market reform (base fee + priority fee)
- **EIP-2535**: Diamond standard (multi-facet proxy)
- **EIP-2929**: Gas cost increases for state access (cold/warm)
- **EIP-2981**: NFT royalty standard
- **EIP-4337**: Account abstraction (UserOperations, bundlers, paymasters)
- **EIP-4844**: Proto-danksharding (blob transactions)
- **EIP-5192**: Soulbound tokens
- **EIP-6551**: Token bound accounts (NFT wallets)
- **EIP-7201**: Namespaced storage layout
- **EIP-7702**: Set EOA code (account abstraction evolution, Pectra upgrade)

### Developer Resources
- **Solidity Docs**: docs.soliditylang.org
- **Foundry Book**: book.getfoundry.sh
- **OpenZeppelin Docs**: docs.openzeppelin.com
- **EVM Codes**: evm.codes (opcode reference + playground)
- **Etherscan**: contract verification, tx analysis, gas tracker
- **Dune Analytics**: on-chain data queries (SQL on blockchain data)
- **DefiLlama**: TVL tracking, yield aggregation, protocol comparison
