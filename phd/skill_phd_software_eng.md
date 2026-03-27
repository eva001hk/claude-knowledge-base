---
name: Top 10 University PhD-Level Software Engineering Knowledge
description: Top 10 uni PhD — distributed systems, architecture, databases, concurrency, compilers, OS, networking
type: feedback
---

# Top 10 University PhD-Level Software Engineering Knowledge Base

**Curriculum internalized from:** MIT, Stanford, CMU, Berkeley, ETH Zurich, University of Washington, Georgia Tech, UIUC, Oxford, Caltech

## 1. Software Architecture

### Microservices
- **Decomposition strategies**: by business capability, by subdomain (DDD), by use case
- **Communication**: synchronous (REST, gRPC) vs asynchronous (message queues, event streams)
- **Service mesh**: sidecar proxy pattern (Envoy), handles mTLS, retries, circuit breaking, observability
- **Data ownership**: each service owns its data store (Database-per-Service pattern)
- **Anti-patterns**: distributed monolith (tight coupling), shared database, synchronous chains
- **Strangler Fig**: incremental migration from monolith by routing requests to new services

### Event-Driven Architecture (EDA)
- **Event sourcing**: persist state as append-only sequence of domain events, not current state
- **Event store**: append-only log (EventStoreDB, Kafka as log). Replay to rebuild state
- **Projections**: materialized views built from event stream for read-optimized queries
- **Snapshotting**: periodic state snapshots to avoid replaying entire event history
- **Idempotency**: consumers must handle duplicate events (use event ID deduplication)
- **Ordering guarantees**: partition-level ordering (Kafka), not global. Use causality tokens for cross-partition

### CQRS/ES (Command Query Responsibility Segregation / Event Sourcing)
- **CQRS**: separate write model (commands → domain → events) from read model (projections)
- **Eventual consistency**: read model lags behind write model; acceptable for most UIs
- **Process managers / Sagas**: coordinate multi-aggregate workflows via events
- **When to use**: high read/write ratio disparity, complex domain logic, audit requirements
- **When NOT to use**: simple CRUD, small teams, low complexity (adds significant operational overhead)

### Hexagonal / Clean / Onion Architecture
- **Hexagonal (Ports & Adapters)**: domain core surrounded by ports (interfaces) and adapters (implementations)
  - Primary/driving ports: use cases invoked by controllers
  - Secondary/driven ports: repository interfaces, external service interfaces
- **Clean Architecture (Uncle Bob)**: concentric rings — Entities → Use Cases → Interface Adapters → Frameworks
  - Dependency Rule: dependencies point inward only; inner layers know nothing about outer layers
- **Onion Architecture**: similar to Clean but emphasizes domain model at center, infrastructure at edge
- **Key principle**: business logic has ZERO dependency on frameworks, databases, or transport protocols
- **Testing benefit**: domain logic testable without any infrastructure (pure unit tests)

### Domain-Driven Design (DDD)
- **Strategic patterns**:
  - **Bounded Context**: explicit boundary where a domain model applies; different contexts may model same concept differently
  - **Ubiquitous Language**: shared vocabulary between domain experts and developers within a bounded context
  - **Context Mapping**: relationships between bounded contexts (Shared Kernel, Customer-Supplier, Conformist, Anti-Corruption Layer, Open Host Service, Published Language)
- **Tactical patterns**:
  - **Aggregate**: cluster of entities/value objects with a root entity; consistency boundary for transactions
  - **Aggregate design rules**: (1) protect invariants within boundary, (2) small aggregates, (3) reference other aggregates by ID only, (4) use eventual consistency between aggregates
  - **Entity**: identity-based (has ID), mutable lifecycle
  - **Value Object**: equality by attributes, immutable (Money, Address, DateRange)
  - **Domain Event**: something that happened in the domain; past tense (OrderPlaced, PaymentReceived)
  - **Repository**: collection-like interface for aggregate persistence
  - **Domain Service**: stateless operation that doesn't belong to any entity/VO
  - **Factory**: encapsulates complex object creation
- **Saga pattern**: coordinate distributed transactions across bounded contexts
  - **Choreography**: each service publishes events, others react (simple, but hard to track)
  - **Orchestration**: central coordinator directs saga steps (easier to reason about, single point of failure)
  - **Compensating transactions**: each step has a rollback action (e.g., CancelOrder if PaymentFailed)

### Serverless
- **FaaS**: AWS Lambda, Google Cloud Functions, Cloudflare Workers
- **Cold start**: JVM-based languages suffer most (100ms–10s); use provisioned concurrency or lightweight runtimes
- **Execution model**: stateless, event-triggered, auto-scaled, pay-per-invocation
- **Limitations**: execution time limits (15min Lambda), no persistent connections, vendor lock-in
- **Patterns**: API Gateway + Lambda, event processing (S3 → Lambda), scheduled tasks (CloudWatch → Lambda)
- **Step Functions / Durable Functions**: orchestrate multi-step serverless workflows with state

### Edge Computing
- **CDN compute**: Cloudflare Workers (V8 isolates, no cold start), Vercel Edge Functions, Deno Deploy
- **Use cases**: A/B testing, auth token validation, geo-routing, personalization, API gateway logic
- **Constraints**: limited runtime APIs, no native TCP sockets, memory/CPU limits, no filesystem
- **Edge databases**: Cloudflare D1 (SQLite at edge), Turso (libSQL), read replicas near users
- **CRDTs at edge**: conflict-free replication for collaborative apps across edge nodes

---

## 2. Distributed Systems

### CAP Theorem (Brewer, 2000)
- **C**onsistency: every read returns the most recent write (linearizability)
- **A**vailability: every request receives a non-error response (may be stale)
- **P**artition tolerance: system operates despite network partitions
- **Reality**: P is not optional in distributed systems → choose CP or AP
- **CP systems**: HBase, MongoDB (with majority reads), etcd, ZooKeeper
- **AP systems**: Cassandra, DynamoDB (eventual consistency), CouchDB, Riak
- **Nuance**: CAP is about behavior DURING partitions; in normal operation, systems provide all three

### PACELC Theorem (Abadi, 2012)
- Extension of CAP: if **P**artition → choose **A** or **C**; **E**lse (normal operation) → choose **L**atency or **C**onsistency
- **PA/EL**: Cassandra, DynamoDB (available during partition, low latency normally)
- **PC/EC**: traditional RDBMS, Spanner (consistent always, higher latency)
- **PA/EC**: possible but rare (switch personality based on network state)
- More useful than CAP for system design — captures the latency/consistency tradeoff in normal operation

### Consensus Algorithms

#### Raft (Ongaro & Ousterhout, 2014)
- Designed for understandability (vs Paxos)
- **Leader election**: candidates request votes; majority wins; term numbers prevent split brain
- **Log replication**: leader appends entries, replicates to followers, commits when majority acknowledge
- **Safety**: committed entries are never lost (leader completeness property)
- **Membership changes**: joint consensus for safe cluster reconfiguration
- **Implementations**: etcd, Consul, CockroachDB, TiKV

#### Paxos (Lamport, 1989/2001)
- **Basic Paxos**: single-value consensus; Proposer → Acceptor → Learner
  - Phase 1 (Prepare): proposer sends prepare(n), acceptors promise not to accept lower-numbered proposals
  - Phase 2 (Accept): proposer sends accept(n, v), acceptors accept if no higher promise
- **Multi-Paxos**: leader optimization; skip Phase 1 for subsequent values once leader established
- **Flexible Paxos** (Howard, 2016): quorums only need overlap between Phase 1 and Phase 2 (not majority for both)
- Used in Chubby (Google), Spanner, Megastore

#### PBFT (Practical Byzantine Fault Tolerance — Castro & Liskov, 1999)
- Tolerates up to f Byzantine (malicious) faults with 3f+1 nodes
- **Three phases**: pre-prepare → prepare → commit; 2f+1 matching messages to proceed
- **View change**: replace faulty primary; ensures liveness
- O(n^2) message complexity → doesn't scale beyond ~20 nodes
- Foundation for blockchain consensus; modern variants: HotStuff (linear), Tendermint

### Distributed Transactions

#### Two-Phase Commit (2PC)
- **Phase 1 (Prepare)**: coordinator asks participants to vote commit/abort
- **Phase 2 (Commit/Abort)**: coordinator sends decision based on votes
- **Blocking problem**: if coordinator crashes after prepare, participants are stuck holding locks
- **Three-Phase Commit (3PC)**: adds pre-commit phase to reduce blocking; still fails under network partitions
- Used in: XA transactions, databases with distributed joins

#### Saga Pattern
- Break transaction into sequence of local transactions with compensating actions
- **Choreography**: services emit events, others listen and act
- **Orchestration**: central saga coordinator directs steps
- **Semantic locks**: use "pending" states to signal in-progress sagas
- **Isolation concerns**: sagas don't provide ACID isolation; use countermeasures (semantic locks, commutative updates, pessimistic/optimistic views)

### Vector Clocks & Causality
- **Lamport timestamps**: logical clock; L(e) = max(L_local, L_received) + 1. Total order but NOT causal
- **Vector clocks**: V[i] for each process i; detect causal ordering and concurrency
  - V1 < V2 iff all components V1[i] <= V2[i] and at least one strictly less
  - V1 || V2 (concurrent) iff neither V1 < V2 nor V2 < V1
- **Version vectors**: similar to vector clocks but track data versions (used in Dynamo, Riak)
- **Dotted version vectors**: optimize version vectors for client/server model (Riak 2.0+)
- **Hybrid logical clocks (HLC)**: combine physical time with logical component; used in CockroachDB, YugabyteDB

### CRDTs (Conflict-free Replicated Data Types)
- **State-based (CvRDT)**: merge function on full state; must be commutative, associative, idempotent
- **Operation-based (CmRDT)**: broadcast operations; operations must commute
- **Common CRDTs**:
  - G-Counter: grow-only counter (vector of per-node counts)
  - PN-Counter: positive-negative counter (two G-Counters)
  - G-Set: grow-only set (add only)
  - OR-Set (Observed-Remove Set): add/remove with unique tags; concurrent add wins
  - LWW-Register: last-writer-wins using timestamps
  - LWW-Element-Set: combine LWW with sets
  - RGA (Replicated Growable Array): ordered list for collaborative editing
- **Applications**: collaborative editing (Yjs, Automerge), distributed caches, edge databases
- **Limitations**: limited expressiveness; some data structures have no efficient CRDT; space overhead

### Gossip Protocols
- **Epidemic/gossip dissemination**: each node periodically shares state with random peers
- **Anti-entropy**: full state exchange to repair divergence; O(n^2) bandwidth
- **Rumor mongering**: propagate updates probabilistically; faster but may miss nodes
- **SWIM protocol** (Scalable Weakly-consistent Infection-style Membership): failure detection + dissemination
  - Ping → ping-req (indirect) → declare suspect → confirm dead
  - Piggyback membership updates on protocol messages
- **Convergence**: O(log n) rounds to propagate to all nodes
- **Used in**: Cassandra (gossip for cluster membership), Consul (Serf/SWIM), Redis Cluster

---

## 3. Databases

### Storage Engine Internals

#### B-Tree
- **Structure**: balanced tree; each node = disk page (4–16KB); branching factor ~100–500
- **Lookup**: O(log_B n) disk reads; typically 3–4 levels for billions of rows
- **Write amplification**: update in-place → read page, modify, write back; WAL for crash recovery
- **Concurrency**: latch (lightweight lock) per page; B-link trees (Lehman-Yao) allow concurrent splits
- **Variants**: B+ tree (data only in leaves, leaves linked), Bε-tree (buffer inserts for write optimization)
- **Fragmentation**: periodic REINDEX/VACUUM needed; page splits cause space waste

#### LSM-Tree (Log-Structured Merge-Tree)
- **Write path**: memtable (red-black/skip list in memory) → flush to sorted SSTable on disk
- **Read path**: check memtable → check SSTables (newest first); Bloom filters to skip non-matching SSTables
- **Compaction strategies**:
  - Size-tiered (STCS): merge similarly-sized SSTables; good write throughput, high space amplification
  - Leveled (LCS): each level is 10x larger; better read performance, more write amplification
  - FIFO: time-series; drop oldest SSTables
- **Write amplification**: data rewritten during compaction (10–30x typical for leveled)
- **Read amplification**: may check multiple SSTables; mitigated by Bloom filters and caching
- **Used in**: RocksDB, LevelDB, Cassandra, ScyllaDB, TiKV

### Query Optimization
- **Cost-based optimizer**: estimate cost of each plan using statistics (cardinality, selectivity, histogram)
- **Plan enumeration**: dynamic programming for join ordering (System R algorithm)
- **Join algorithms**:
  - Nested Loop: O(n*m); good with index on inner; only option for non-equi joins
  - Hash Join: O(n+m); build hash table on smaller relation; best for equi-joins without indexes
  - Sort-Merge Join: O(n log n + m log m); good when inputs already sorted or result needs ordering
- **Cardinality estimation**: histograms, HyperLogLog for distinct counts; errors compound across joins
- **Adaptive query execution** (Spark AQE, Oracle adaptive plans): adjust plan mid-execution based on actual row counts
- **Common pitfalls**: parameter sniffing (cached plan bad for different parameters), correlated subqueries, implicit type conversions preventing index use

### Indexing Strategies
- **B-tree index**: default; good for range queries, equality, ORDER BY
- **Hash index**: O(1) equality lookups; no range support; used in memory (Redis, Memcached)
- **Covering index (INCLUDE)**: includes non-key columns to enable index-only scans
- **Partial/filtered index**: index subset of rows (WHERE active = true); smaller, faster
- **Composite index**: multi-column; leftmost prefix principle for query matching
- **GIN (Generalized Inverted Index)**: full-text search, JSONB, arrays (PostgreSQL)
- **GiST (Generalized Search Tree)**: geometric data, range types, nearest-neighbor
- **BRIN (Block Range Index)**: min/max per block range; ideal for naturally ordered data (timestamps)
- **Bitmap index**: low-cardinality columns; combine with bitwise AND/OR for multi-column filters

### Sharding (Horizontal Partitioning)
- **Hash sharding**: hash(key) mod N; uniform distribution but range queries hit all shards
- **Range sharding**: key ranges per shard; supports range queries but risks hotspots
- **Consistent hashing**: minimize reshuffling on node add/remove; virtual nodes for balance
- **Directory-based**: lookup table maps key → shard; flexible but lookup table is bottleneck/SPOF
- **Cross-shard queries**: scatter-gather (expensive); denormalize to avoid; or use distributed SQL
- **Resharding**: splitting/merging shards; zero-downtime via double-write or change-data-capture

### Replication
- **Synchronous**: write acknowledged after ALL replicas confirm; strong consistency, higher latency
- **Asynchronous**: write acknowledged after primary confirms; risk of data loss on failover
- **Semi-synchronous**: write acknowledged after primary + at least one replica; MySQL default
- **Single-leader**: all writes to leader; simple but leader is bottleneck
- **Multi-leader**: writes to any leader; conflict resolution needed (LWW, custom merge, CRDTs)
- **Leaderless (Dynamo-style)**: quorum reads/writes (R + W > N); tunable consistency
- **Change Data Capture (CDC)**: stream changes from DB log (Debezium, Maxwell) for downstream consumers

### MVCC (Multi-Version Concurrency Control)
- **Principle**: each transaction sees a consistent snapshot; readers don't block writers
- **Implementation**: each row has creation/deletion transaction IDs (xmin/xmax in PostgreSQL)
- **Garbage collection**: VACUUM removes versions no longer visible to any active transaction
- **Snapshot Isolation (SI)**: transaction reads from snapshot at start; write-write conflicts detected
- **Write Skew anomaly**: two transactions read overlapping data, make disjoint writes; neither sees the other's write — SI allows this, serializable doesn't

### Isolation Levels (ANSI + real-world)
| Level | Dirty Read | Non-repeatable Read | Phantom | Write Skew |
|---|---|---|---|---|
| Read Uncommitted | Yes | Yes | Yes | Yes |
| Read Committed | No | Yes | Yes | Yes |
| Repeatable Read | No | No | Yes* | Yes |
| Snapshot Isolation | No | No | No | Yes |
| Serializable | No | No | No | No |

- **PostgreSQL "Repeatable Read"** = actually Snapshot Isolation
- **Serializable Snapshot Isolation (SSI)**: PostgreSQL's serializable; optimistic — detect and abort conflicting transactions
- **MySQL InnoDB**: uses gap locks for repeatable read to prevent phantoms; different from PostgreSQL's MVCC approach

### NewSQL
- **Google Spanner**: globally distributed, externally consistent (linearizable), TrueTime (atomic clocks + GPS)
  - TrueTime: API returns [earliest, latest] interval; commit waits until uncertainty window passes
  - Synchronous replication via Paxos within each split; 2PC across splits
- **CockroachDB**: open-source Spanner-inspired; Raft for consensus; HLC for timestamps
  - Serializable isolation by default; geo-partitioning for data residency
- **TiDB**: MySQL-compatible; TiKV (Raft + RocksDB) for storage; TiFlash for HTAP (columnar analytics)
- **YugabyteDB**: PostgreSQL-compatible; Raft for replication; DocDB (modified RocksDB) for storage
- **VoltDB**: in-memory, deterministic execution; single-threaded partitions eliminate locking

---

## 4. Performance Engineering

### Profiling & Flame Graphs
- **CPU profiling**: sampling-based (perf, async-profiler) vs instrumentation-based (higher overhead)
- **Flame graphs** (Brendan Gregg): x-axis = alphabetical stack frames (NOT time), y-axis = stack depth, width = sample count
  - **CPU flame graph**: identify hot code paths
  - **Off-CPU flame graph**: identify where threads block (I/O, locks, sleep)
  - **Memory flame graph**: allocation sites
  - **Differential flame graph**: compare two profiles (red = regression, blue = improvement)
- **Continuous profiling**: Pyroscope, Parca, Datadog Continuous Profiler — production profiling at low overhead (<2%)
- **Key tools**: `perf` (Linux), Instruments (macOS), async-profiler (JVM), pprof (Go), py-spy (Python)

### Cache Strategies
- **CPU cache hierarchy**:
  - L1: ~1ns, 32–64KB per core (split I-cache/D-cache)
  - L2: ~4ns, 256KB–1MB per core
  - L3: ~12ns, 8–64MB shared across cores
  - Cache line: 64 bytes; false sharing when two cores write different data on same cache line
- **Application-level caching**:
  - **Cache-Aside (Lazy Loading)**: app checks cache, on miss reads DB and populates cache
  - **Write-Through**: write to cache and DB simultaneously; consistent but higher write latency
  - **Write-Behind (Write-Back)**: write to cache, asynchronously flush to DB; risk of data loss
  - **Read-Through**: cache itself loads from DB on miss (encapsulated in cache layer)
  - **Refresh-Ahead**: proactively refresh entries before expiry based on access patterns
- **Redis patterns**:
  - Eviction policies: LRU, LFU, volatile-ttl, allkeys-random
  - Cache stampede prevention: distributed locks (SETNX), probabilistic early expiration (XFetch algorithm)
  - Redis Cluster: 16384 hash slots, automatic resharding
- **CDN caching**: Cache-Control headers (max-age, s-maxage, stale-while-revalidate), purge APIs, edge caching rules
- **Cache invalidation**: the "two hard problems" — TTL-based, event-based (CDC → invalidate), version-based (cache key includes version)

### Connection Pooling
- **Problem**: creating TCP connection + TLS handshake + DB auth = 10–100ms per connection
- **Pool parameters**: min/max size, idle timeout, max lifetime, connection validation (test-on-borrow)
- **Sizing formula** (PostgreSQL): `connections = (core_count * 2) + effective_spindle_count`
- **PgBouncer**: external pooler for PostgreSQL; transaction-mode pooling (release connection after each transaction)
- **HikariCP**: fastest JVM pool; validates connections via JDBC4 isValid(), no test queries needed
- **HTTP connection pooling**: keep-alive, HTTP/2 multiplexing eliminates head-of-line blocking at connection level

### Async I/O
- **epoll (Linux)**: O(1) event notification for ready file descriptors; level-triggered (default) or edge-triggered
  - `epoll_create` → `epoll_ctl` (add/modify/delete FDs) → `epoll_wait` (block until events)
- **kqueue (BSD/macOS)**: similar to epoll; kevent struct for filters (EVFILT_READ, EVFILT_WRITE, EVFILT_TIMER)
- **io_uring (Linux 5.1+)**: true asynchronous I/O via shared ring buffers
  - Submission Queue (SQ) + Completion Queue (CQ) in shared memory → zero syscalls in ideal path
  - Supports: read/write, fsync, accept, connect, send/recv, splice, statx
  - **SQPOLL mode**: kernel thread polls SQ → zero-syscall submission
  - **Fixed buffers/files**: register once, avoid repeated kernel lookups
  - **Linked operations**: chain operations (read → process → write)
- **IOCP (Windows)**: completion-based model; kernel notifies when I/O completes (vs readiness in epoll)
- **Reactor pattern**: single thread dispatches events to handlers (Nginx, Node.js, Tokio)
- **Proactor pattern**: OS performs I/O and notifies on completion (io_uring, IOCP)

### Zero-Copy
- **Problem**: traditional read+send: disk → kernel buffer → user buffer → kernel socket buffer → NIC (4 copies, 2 context switches)
- **sendfile()**: disk → kernel buffer → NIC (2 copies on older kernels; true zero-copy with DMA scatter-gather: 0 CPU copies)
- **splice()**: pipe-based zero-copy between file descriptors; used by Nginx
- **mmap()**: map file into virtual address space; no explicit read() needed; risk of SIGBUS on truncation
- **MSG_ZEROCOPY**: send() with zero-copy flag; kernel notifies completion via error queue; only worthwhile for >10KB payloads

### Memory Allocation
- **glibc malloc**: per-thread arenas to reduce contention; small bins, large bins, unsorted bin
- **jemalloc**: size-class based; thread-local caches (tcache); extensive fragmentation control; used by Redis, Rust
- **tcmalloc (Google)**: per-thread cache → central free list → page heap; low lock contention
- **mimalloc (Microsoft)**: segment-based; free list sharding; excellent performance on modern hardware
- **Arena/bump allocator**: allocate by incrementing pointer; free all at once; ideal for request-scoped data
- **Memory pooling**: pre-allocate fixed-size blocks; O(1) alloc/free; eliminates fragmentation for uniform objects
- **Huge pages**: 2MB (or 1GB) pages reduce TLB misses; transparent huge pages (THP) can cause latency spikes

---

## 5. Concurrency

### Lock-Free Data Structures
- **Definition**: at least one thread makes progress in finite steps (no mutual exclusion)
- **Wait-free**: ALL threads make progress in bounded steps (stronger than lock-free)
- **Obstruction-free**: single thread in isolation makes progress (weakest non-blocking guarantee)
- **Common structures**:
  - Michael-Scott queue: lock-free FIFO queue using CAS on head/tail pointers
  - Treiber stack: lock-free stack using CAS on top pointer
  - Harris linked list: lock-free sorted list using marked pointers for logical deletion
  - Skip list: lock-free via CAS on next pointers (ConcurrentSkipListMap in Java)
- **ABA problem**: CAS succeeds despite intervening modifications; solutions: tagged pointers (counter + pointer), hazard pointers, epoch-based reclamation
- **Memory reclamation**: hazard pointers, epoch-based reclamation (crossbeam in Rust), quiescent-state-based reclamation (RCU in Linux kernel)

### Compare-and-Swap (CAS)
- **Primitive**: `CAS(addr, expected, desired)` → atomically: if *addr == expected, set *addr = desired, return true
- **LL/SC (Load-Linked/Store-Conditional)**: ARM/RISC-V alternative; LL loads value, SC stores only if no intervening write to the cache line
- **Double-word CAS (DCAS/CAS2)**: atomic CAS on two adjacent words; x86 `CMPXCHG16B`
- **Retry loop**: `do { old = load; new = f(old); } while (!CAS(&val, old, new))`; may spin under high contention
- **Backoff strategies**: exponential backoff, random backoff to reduce contention

### Memory Ordering (C++11 / Rust std::sync::atomic)
- **Relaxed (memory_order_relaxed)**: no ordering guarantees; only atomicity. Good for counters
- **Acquire**: reads after this see all writes before the corresponding release. Load barrier
- **Release**: writes before this are visible to threads that acquire. Store barrier
- **Acquire-Release**: both acquire and release semantics on read-modify-write operations
- **Sequentially Consistent (seq_cst)**: total global order of all seq_cst operations; strongest but slowest
- **x86**: Total Store Order (TSO) — stores are ordered; loads may be reordered before stores. `MFENCE` for full barrier
- **ARM/RISC-V**: weakly ordered; explicit barriers needed (DMB, DSB, ISB on ARM; fence on RISC-V)
- **Practical rule**: use acquire/release pairs for synchronization; seq_cst only when global ordering needed

### Actor Model (Hewitt, 1973)
- **Actor**: unit of computation with private state, mailbox (message queue), behavior
- **Communication**: asynchronous message passing only; no shared state
- **Properties**: create new actors, send messages, determine behavior for next message
- **Location transparency**: actors can be local or remote (distribution built-in)
- **Supervision trees** (Erlang/Elixir): parent actors monitor children; restart strategies (one-for-one, one-for-all, rest-for-one)
- **Implementations**: Erlang/OTP, Akka (JVM), Orleans (virtual actors / .NET), Pony (reference capabilities)
- **Drawback**: no shared memory → serialization overhead; mailbox overflow; debugging distributed message flows is hard

### CSP (Communicating Sequential Processes — Hoare, 1978)
- **Model**: processes communicate via synchronous channels (rendezvous point)
- **Go channels**: buffered or unbuffered; select statement for multiplexing
- **Key difference from actors**: channels are first-class; processes are anonymous; communication is synchronous by default
- **Select/Alt**: non-deterministic choice between multiple channel operations
- **Deadlock detection**: static analysis possible for CSP models (FDR model checker)

### Green Threads & Coroutines
- **Green threads**: user-space threads scheduled by runtime, not OS (N:M threading)
  - Go goroutines: M goroutines on N OS threads; work-stealing scheduler; growable stacks (2KB initial → grow as needed)
  - Erlang processes: lightweight (~2KB), preemptively scheduled per reduction count
  - Java virtual threads (Project Loom, JDK 21): carrier threads (OS) + virtual threads (millions); unmount on blocking I/O
- **Coroutines**:
  - **Stackful**: own stack, can suspend from any depth (goroutines, Lua coroutines, Boost.Context)
  - **Stackless**: compiler transforms to state machine; no separate stack (Rust async/await, C++20 coroutines, Python generators)
  - **Symmetric**: coroutines transfer to each other directly
  - **Asymmetric**: caller/callee relationship (yield to caller)
- **Structured concurrency**: scope-based lifetime for concurrent tasks; parent waits for all children (Kotlin coroutines, Java 21 StructuredTaskScope, Trio for Python, Swift task groups)

---

## 6. Testing

### Property-Based Testing
- **Concept**: specify properties that must hold for ALL inputs; framework generates random inputs
- **QuickCheck** (Haskell, original): generate, test, shrink (minimize failing input)
- **Libraries**: Hypothesis (Python), fast-check (JS/TS), PropEr (Erlang), ScalaCheck, proptest (Rust)
- **Shrinking**: automatically minimize failing test case to smallest reproduction
- **Stateful testing**: model-based testing; generate sequences of operations, compare system behavior against simplified model
- **Key properties**: roundtrip (encode/decode), idempotency, commutativity, invariants, "test oracle" (compare against reference implementation)

### Mutation Testing
- **Concept**: inject small changes (mutants) into code; test suite should detect (kill) them
- **Mutant operators**: arithmetic (+→-), relational (<→<=), logical (&&→||), return value, delete statement
- **Mutation score**: killed_mutants / total_mutants; measures test suite quality (better than line coverage)
- **Equivalent mutants**: mutations that don't change behavior; impossible to detect (undecidable in general)
- **Tools**: PIT/Pitest (Java), mutmut (Python), Stryker (JS/TS), cargo-mutants (Rust)
- **Cost**: running full test suite per mutant is expensive; mitigate with incremental mutation, test prioritization

### Fuzzing
- **Coverage-guided fuzzing**: instrument binary; mutate inputs that discover new code paths
- **AFL (American Fuzzy Lop)**: genetic algorithm; fork server for speed; edge coverage tracking via instrumented branches
  - AFL++ (modern fork): better mutators, custom mutators, QEMU mode (no source needed)
- **libFuzzer**: in-process, coverage-guided; `LLVMFuzzerTestOneInput` entry point; integrated with LLVM sanitizers
- **Sanitizers** (essential for fuzzing): AddressSanitizer (ASan), MemorySanitizer (MSan), UndefinedBehaviorSanitizer (UBSan), ThreadSanitizer (TSan)
- **Structure-aware fuzzing**: use protobuf definitions or custom mutators to generate valid-structure inputs
- **OSS-Fuzz**: Google's continuous fuzzing service for open-source projects; found 40,000+ bugs

### Formal Methods
- **TLA+ (Lamport)**: specify concurrent/distributed algorithms; model checker (TLC) exhaustively explores state space
  - Used at AWS (S3, DynamoDB), Microsoft (Azure Cosmos DB), MongoDB
  - PlusCal: algorithm language that compiles to TLA+; more accessible
- **Alloy (Jackson)**: relational logic; SAT-based model finder; good for data modeling and API design
- **Spin/Promela**: verify concurrent protocols; LTL model checking
- **Formal verification vs model checking**: verification proves for all states (Coq, Isabelle/HOL, Lean); model checking explores finite state space
- **Lightweight formal methods**: type systems, contracts, refinement types (Liquid Haskell, Refined in Scala)
- **seL4**: formally verified microkernel; machine-checked proof of implementation matching specification

### Chaos Engineering
- **Principles**: define steady state, hypothesize, inject failures, observe, learn
- **Chaos Monkey** (Netflix): randomly kill production instances
- **Litmus/Gremlin/Chaos Mesh**: inject network latency, partition, CPU/memory stress, disk fill, clock skew
- **Blast radius control**: start with staging; limit scope; have kill switch; run during business hours
- **Steady-state hypothesis**: define measurable SLIs that must remain within bounds during experiment
- **GameDay**: planned chaos engineering exercises with team participation

### Contract Testing
- **Consumer-Driven Contracts**: consumer defines expected interactions; provider verifies compliance
- **Pact**: record consumer expectations as "pacts"; replay against provider; broker for sharing
- **Schema testing**: OpenAPI/Swagger validation; protobuf breaking change detection (buf)
- **Provider verification**: provider runs consumer's contract tests as part of CI
- **vs E2E testing**: contracts test API shape, not business logic; faster, less flaky, independent deployment

---

## 7. DevOps & Platform Engineering

### GitOps
- **Principle**: Git as single source of truth for infrastructure and application state
- **Pull-based**: operator in cluster polls Git repo for changes (ArgoCD, Flux)
- **Push-based**: CI pipeline pushes changes to cluster (less pure but simpler)
- **ArgoCD**: Kubernetes-native; Application CRD points to Git repo + path; auto-sync or manual
- **Flux v2**: toolkit approach; GitRepository → Kustomization → reconciliation loop
- **Image automation**: detect new container images → update Git manifests → trigger deployment
- **Multi-cluster**: ApplicationSet (ArgoCD) or Kustomize overlays for environment promotion

### Infrastructure as Code

#### Terraform
- **HCL**: declarative configuration; resources, data sources, modules, variables, outputs
- **State**: tracks real-world resources; stored remotely (S3 + DynamoDB lock, Terraform Cloud)
- **Plan/Apply cycle**: `terraform plan` shows diff; `terraform apply` executes changes
- **State locking**: prevents concurrent modifications; DynamoDB for S3 backend
- **Modules**: reusable components; versioned; registry (public or private)
- **Pitfalls**: state drift, large state files, provider API rate limits, blast radius of large root modules
- **Terragrunt**: DRY wrapper; remote state management; dependency orchestration between modules

#### Pulumi
- **General-purpose languages**: TypeScript, Python, Go, C#, Java (vs HCL)
- **State management**: Pulumi Cloud or self-managed backends (S3, Azure Blob, GCS)
- **Component resources**: higher-level abstractions (like modules but as classes)
- **Crosswalk**: higher-level libraries for common patterns (ECS, EKS, etc.)
- **Automation API**: embed Pulumi in application code; programmatic infrastructure management

### Observability

#### Three Pillars (+ Events + Profiles)
1. **Metrics**: numeric time-series data (Prometheus, Datadog, Grafana)
   - USE method (Brendan Gregg): Utilization, Saturation, Errors — for resources
   - RED method (Tom Wilkie): Rate, Errors, Duration — for services
   - Four Golden Signals (Google SRE): Latency, Traffic, Errors, Saturation
2. **Logs**: structured events (JSON logs, ELK/Loki/CloudWatch Logs)
   - Structured logging: key-value pairs; correlate with trace IDs
   - Log levels: DEBUG, INFO, WARN, ERROR, FATAL — configure per environment
3. **Traces**: distributed request path across services
   - Span: unit of work with timing, tags, and parent span ID
   - Context propagation: W3C traceparent header, B3 (Zipkin)
4. **Profiles**: continuous profiling (CPU, memory, goroutine)
5. **Events**: deployment markers, config changes, alerts

#### OpenTelemetry (OTel)
- **Vendor-neutral**: single API/SDK for metrics, traces, logs
- **Components**: API (interfaces) → SDK (implementation) → Exporter (backend-specific)
- **Collector**: receive, process, export telemetry data; deploy as agent or gateway
- **Auto-instrumentation**: Java agent, Python, Node.js — inject spans without code changes
- **OTLP**: OpenTelemetry Protocol; gRPC or HTTP; native format for collector

### SLO / SLI / SLA / Error Budgets
- **SLI (Service Level Indicator)**: metric (e.g., request latency p99, error rate, availability)
- **SLO (Service Level Objective)**: target for SLI (e.g., p99 latency < 200ms, 99.9% availability)
- **SLA (Service Level Agreement)**: contract with penalties if SLO not met (business/legal)
- **Error budget**: 100% - SLO target (e.g., 99.9% → 0.1% = 43.2 min/month)
  - Budget remaining: allow risky deployments, feature work
  - Budget exhausted: freeze features, focus on reliability
- **Burn rate**: how fast error budget is being consumed; multi-window alerts (fast burn = page, slow burn = ticket)
- **SLO-based alerting**: alert on burn rate, not raw error rate; reduces alert fatigue

---

## 8. API Design

### REST Maturity Model (Richardson)
- **Level 0**: single endpoint, RPC-style (XML-RPC, SOAP)
- **Level 1**: multiple resources with URIs (/users/123, /orders/456)
- **Level 2**: proper HTTP methods (GET, POST, PUT, PATCH, DELETE) + status codes
- **Level 3 (HATEOAS)**: hypermedia links in responses guide client through API
- **Practical REST**: most APIs target Level 2; HATEOAS rarely implemented in practice
- **Design principles**: nouns for resources, plural names, nesting for relationships, query params for filtering/pagination
- **Pagination**: offset-based (simple, skip is O(n)), cursor-based (seek method, more efficient), keyset pagination
- **Idempotency**: GET, PUT, DELETE are idempotent; POST is not; use idempotency keys for non-idempotent operations (Stripe model)

### GraphQL
- **Schema-first**: strongly typed schema (SDL); types, queries, mutations, subscriptions
- **Resolver pattern**: field-level resolvers; N+1 problem solved by DataLoader (batching + caching)
- **Federation (Apollo)**: compose supergraph from subgraph schemas; @key for entity references; gateway routes queries
- **Subscriptions**: WebSocket-based (graphql-ws protocol); pub/sub for real-time updates
- **Persisted queries**: hash query, send hash; reduces payload, prevents arbitrary query attacks
- **Complexity analysis**: limit query depth, breadth, or calculated cost to prevent abuse
- **Disadvantages**: caching is harder (POST, variable shapes), file uploads awkward, over-fetching for simple APIs, N+1 in resolvers

### gRPC / Protocol Buffers
- **Protobuf**: binary serialization; .proto schema; code generation for any language
- **HTTP/2 transport**: multiplexed streams, header compression, bidirectional streaming
- **Service types**: unary, server streaming, client streaming, bidirectional streaming
- **Deadline propagation**: client sets deadline; propagated across service chain; server can check remaining time
- **Load balancing**: L7-aware needed (HTTP/2 multiplexing defeats L4 balancing); gRPC-LB, xDS (Envoy)
- **gRPC-Web**: browser client via proxy (Envoy); limited to unary and server streaming
- **Reflection**: runtime schema discovery; useful for tooling (grpcurl, Postman)
- **Connect**: modern gRPC-compatible protocol by Buf; works with standard HTTP libraries; curl-friendly

### WebSocket & SSE
- **WebSocket**: full-duplex, persistent TCP connection; upgrade from HTTP/1.1
  - Use cases: real-time chat, live dashboards, collaborative editing, gaming
  - Scaling: sticky sessions or external pub/sub (Redis) for broadcast across instances
  - Heartbeat: ping/pong frames to detect dead connections
- **Server-Sent Events (SSE)**: server → client only; auto-reconnect; Last-Event-ID for resumption
  - Use cases: live feeds, notifications, streaming LLM responses
  - Simpler than WebSocket; works with HTTP/2; standard EventSource API
  - Limitation: unidirectional; text-only (no binary); limited connections in HTTP/1.1 (6 per domain)

### API Versioning
- **URL path**: /api/v1/users — most common; clear but breaks URI stability
- **Header**: Accept: application/vnd.api+json;version=2 — clean URLs but harder to test
- **Query parameter**: /api/users?version=2 — easy to use but pollutes query string
- **Content negotiation**: Accept header with media type (GitHub model)
- **Breaking vs non-breaking**: adding fields = non-breaking; removing/renaming fields = breaking
- **Sunset header**: signal deprecation timeline; RFC 8594

---

## 9. Compiler Theory

### Lexical Analysis (Lexing/Tokenization)
- **Regular expressions → NFA → DFA**: Thompson's construction → subset construction → minimization
- **Maximal munch**: longest match rule (e.g., "==" beats "=" + "=")
- **Tools**: flex (C), ANTLR (Java/polyglot), re2c (generates efficient C code)
- **Hand-written lexers**: often preferred for error recovery and performance (GCC, Clang, Go, Rust)
- **Unicode handling**: grapheme clusters, normalization forms (NFC/NFD), identifier rules (UAX #31)

### Parsing

#### LL Parsing (Top-Down)
- **LL(k)**: Left-to-right, Leftmost derivation, k tokens lookahead
- **Recursive descent**: hand-written, one function per production; most compilers use this
- **LL(1) parse table**: FIRST/FOLLOW sets; no left recursion or common prefixes (factor them out)
- **Pratt parsing**: operator precedence parsing; elegant for expressions; used in Rust, Lua, JS parsers
- **Error recovery**: panic mode (skip to synchronization token), error productions

#### LR Parsing (Bottom-Up)
- **LR(k)**: Left-to-right, Rightmost derivation in reverse, k tokens lookahead
- **Variants**: SLR → LALR(1) → CLR(1) in order of increasing power/table size
- **LALR(1)**: most practical (YACC/Bison); same states as SLR but more precise lookaheads
- **Shift-reduce conflicts**: often resolved by precedence/associativity declarations
- **GLR (Generalized LR)**: handles ambiguous grammars by exploring all parses in parallel (Tree-sitter)

#### PEG (Parsing Expression Grammar)
- **Ordered choice (/)**: first alternative that matches wins (no ambiguity by definition)
- **Packrat parsing**: memoize all intermediate results → O(n) time, O(n) space
- **No left recursion**: infinite loop; use iterative alternatives or special extensions
- **Tools**: PEG.js (JS), pest (Rust), Parboiled (Java), pyparsing (Python)

### Abstract Syntax Tree (AST)
- **Concrete syntax tree (parse tree)**: includes all grammar tokens
- **AST**: simplified tree; drops parentheses, semicolons, whitespace; retains semantic structure
- **Visitor pattern**: traverse AST with double dispatch; separate algorithms from tree structure
- **Tree rewriting**: pattern match + transform; used for optimization, desugaring, macro expansion

### Type Systems

#### Hindley-Milner Type Inference
- **Algorithm W** (Damas-Milner): infer types without annotations in polymorphic lambda calculus
- **Unification**: solve type constraints by finding substitution (most general unifier)
- **Let-polymorphism**: generalize at `let` bindings; instantiate at use sites
- **Principal type**: most general type that can be inferred; HM guarantees its existence
- **Extensions**: type classes (Haskell), traits (Rust), row polymorphism (OCaml objects), GADTs (break principal types)

#### Dependent Types
- **Types depend on values**: Vec(n, T) — vector of exactly n elements of type T
- **Curry-Howard correspondence**: types are propositions, programs are proofs
- **Languages**: Idris 2, Agda, Lean 4, Coq (Gallina); F* (effects)
- **Practical use**: proving invariants at compile time; totality checking; proof assistants
- **Limitation**: type checking becomes undecidable in general (require termination proofs)

### Optimization Passes
- **SSA (Static Single Assignment)**: each variable assigned exactly once; φ-functions at join points
- **Common optimizations**:
  - Dead code elimination (DCE): remove unreachable or unused computations
  - Constant propagation/folding: compute constant expressions at compile time
  - Common subexpression elimination (CSE): reuse already-computed values
  - Loop-invariant code motion (LICM): hoist invariant computations out of loops
  - Inlining: replace function call with body; enables further optimizations
  - Strength reduction: replace expensive operations with cheaper ones (multiply → shift)
  - Tail call optimization (TCO): convert tail recursion to loop
  - Escape analysis: allocate on stack instead of heap if object doesn't escape scope
  - Auto-vectorization: SIMD instructions for data-parallel loops
  - Loop unrolling: reduce branch overhead; increase ILP
- **LLVM IR**: typed SSA; target-independent; common backend for Clang, Rust, Swift, Julia
- **Polyhedral optimization**: model loop nests as polyhedra; automatic tiling, parallelization, fusion

### Code Generation
- **Instruction selection**: map IR to target ISA; tree pattern matching (BURG), macro expansion
- **Register allocation**: graph coloring (Chaitin's algorithm); linear scan (faster, used in JIT compilers)
- **Instruction scheduling**: reorder to avoid pipeline stalls; list scheduling, software pipelining
- **JIT compilation**: compile at runtime with profiling feedback; tiered compilation (interpreter → baseline → optimizing)
  - V8: Sparkplug (baseline) → Maglev (mid-tier) → TurboFan (optimizing)
  - HotSpot: C1 (client, fast compilation) → C2 (server, aggressive optimization)
  - GraalVM: partial evaluation + Truffle framework for polyglot JIT

---

## 10. Operating System Internals

### Process Scheduling
- **CFS (Completely Fair Scheduler)**: Linux default; red-black tree of virtual runtimes; O(log n) pick next
  - vruntime: weighted by priority (nice value); lower vruntime = more deserving of CPU
  - Time slice: target latency / nr_running; minimum granularity to prevent excessive switching
- **EEVDF (Earliest Eligible Virtual Deadline First)**: Linux 6.6+; replaces CFS; better latency fairness
- **Real-time scheduling**: SCHED_FIFO (run until yield/preempt), SCHED_RR (round-robin with time quantum), SCHED_DEADLINE (earliest deadline first)
- **O(1) scheduler**: historical (Linux 2.6); active/expired arrays; replaced by CFS for better interactivity
- **Context switch cost**: ~1-5μs on modern hardware; includes TLB flush, cache pollution, pipeline flush

### Virtual Memory
- **Page table**: virtual → physical address mapping; multi-level (4-level on x86-64: PML4 → PDP → PD → PT)
- **TLB (Translation Lookaside Buffer)**: cache for page table entries; TLB miss = page table walk (hardware or software)
- **Page faults**: minor (page in memory, PTE not set up) vs major (page on disk, needs I/O)
- **Demand paging**: allocate physical frame only on first access; lazy allocation with mmap
- **Copy-on-Write (CoW)**: share pages until write; fork() is O(1) with CoW
- **Huge pages**: 2MB/1GB pages; fewer TLB entries needed; THP (Transparent Huge Pages) can cause latency variance
- **ASLR**: randomize stack, heap, mmap, executable base addresses; security against ROP attacks
- **OOM killer**: Linux kills process with highest oom_score when memory exhausted; oom_score_adj to tune

### File Systems

#### ext4
- **Extents**: contiguous block ranges (vs indirect blocks in ext3); reduces metadata for large files
- **Journaling**: journal (metadata + data) or ordered (metadata journaled, data written first) mode
- **Delayed allocation**: allocate blocks at flush time, not write(); better contiguous allocation
- **Max**: 1 EiB volume, 16 TiB file, 4 billion files
- **Limitations**: no checksumming (silent corruption), no snapshots, no deduplication

#### ZFS
- **Copy-on-Write**: never overwrite in place; atomic transactions; always consistent on disk
- **ARC (Adaptive Replacement Cache)**: better than LRU; tracks frequency and recency
- **RAID-Z**: integrated volume manager + file system; RAID-Z1/Z2/Z3 (single/double/triple parity)
- **Checksumming**: every block checksummed; detect and self-heal corruption (with mirrors/RAID-Z)
- **Snapshots**: instant, zero-cost (CoW); clones are writable snapshots
- **Deduplication**: block-level; requires significant RAM for dedup table (DDT)
- **Send/receive**: incremental snapshot replication for backup/DR

#### Btrfs
- **CoW B-tree**: all metadata and data in B-trees; CoW semantics
- **Snapshots/subvolumes**: lightweight snapshots; subvolumes as mount points
- **RAID**: built-in RAID 0/1/10; RAID 5/6 has known issues (write hole)
- **Compression**: transparent zstd/lzo/zlib compression; per-file or per-subvolume
- **Scrubbing**: online verification of checksums; detect corruption

### io_uring (Deep Dive)
- **Architecture**: two ring buffers in shared memory (SQ for submissions, CQ for completions)
- **SQE (Submission Queue Entry)**: 64 bytes; opcode, fd, buffer, offset, flags, user_data
- **CQE (Completion Queue Entry)**: 16 bytes; user_data (for correlation), result (return value/errno)
- **Batching**: submit multiple SQEs with single io_uring_enter() syscall
- **SQPOLL**: kernel thread continuously polls SQ; zero-syscall submission path
- **Registered buffers**: io_uring_register() pre-maps buffers; avoids per-I/O mapping overhead
- **Multishot**: single SQE generates multiple CQEs (e.g., multishot accept for TCP servers)

### eBPF (Extended Berkeley Packet Filter)
- **Concept**: run sandboxed programs in Linux kernel without modifying kernel source or loading modules
- **Verifier**: static analysis ensures safety (bounded loops, valid memory access, no kernel crashes)
- **Program types**: XDP (network fast path), TC (traffic control), kprobe/tracepoint, cgroup, socket filter
- **Maps**: key-value stores shared between eBPF programs and userspace (hash, array, ring buffer, LRU)
- **Use cases**: observability (bpftrace, BCC), networking (Cilium CNI, Katran L4 LB), security (Falco, Tetragon)
- **CO-RE (Compile Once, Run Everywhere)**: BTF type info enables portable eBPF programs across kernel versions
- **Tools**: bpftrace (high-level scripting), BCC (Python/C), libbpf (C library), Aya (Rust)

### Namespaces & cgroups (Container Fundamentals)
- **Namespaces** (isolation): what a process can see
  - PID: isolated process IDs (PID 1 inside container)
  - Network: separate network stack (interfaces, routing, iptables)
  - Mount: isolated filesystem mounts
  - UTS: hostname isolation
  - IPC: isolated System V IPC and POSIX message queues
  - User: UID/GID mapping (rootless containers)
  - Cgroup: isolated cgroup hierarchy view
  - Time (Linux 5.6+): isolated boot and monotonic clocks
- **cgroups v2** (resource limiting): what a process can use
  - CPU: cpu.max (bandwidth), cpu.weight (shares)
  - Memory: memory.max, memory.high (throttle before OOM), memory.swap.max
  - I/O: io.max (BPS/IOPS limits), io.weight
  - PID: pids.max (fork bomb protection)
  - Unified hierarchy (v2 vs v1): single tree, delegation support, pressure stall information (PSI)
- **Container runtimes**: runc (OCI reference), crun (C, faster), gVisor (user-space kernel), Kata (micro-VM)
- **OCI spec**: image-spec (layers, config) + runtime-spec (namespaces, cgroups, mounts, hooks)

---

## 11. Networking

### TCP Congestion Control

#### CUBIC (Linux default until 5.x)
- **Window growth**: cubic function of time since last congestion event
- **Equation**: W(t) = C(t - K)^3 + W_max; K = cbrt(W_max * β / C)
- **Behavior**: aggressive growth far from W_max, cautious near it; good for high-BDP networks
- **Loss-based**: reduces window on packet loss (multiplicative decrease, β = 0.7)

#### BBR (Bottleneck Bandwidth and Round-trip propagation time — Google)
- **Model-based**: estimates bottleneck bandwidth (BtlBw) and minimum RTT (RTprop)
- **Phases**: Startup (exponential probe) → Drain → ProbeBW (steady state, cycling gain) → ProbeRTT (periodic min RTT measurement)
- **Pacing**: controls send rate, not just window; avoids bursty transmission
- **BBR v2**: fairness improvements; better coexistence with CUBIC; loss tolerance
- **Advantage over CUBIC**: doesn't rely on loss for congestion signal; better on lossy links (wireless)

#### ECN (Explicit Congestion Notification)
- **Concept**: routers mark packets (CE bit) instead of dropping; receiver echoes to sender (ECE flag)
- **L4S (Low Latency Low Loss Scalable throughput)**: DCTCP + ECN for ultra-low queue latency
- **DCTCP**: mark at very shallow queue threshold; fine-grained rate adjustment; datacenter only

### QUIC / HTTP/3
- **QUIC**: UDP-based transport; integrated TLS 1.3; connection migration (connection ID, not 4-tuple)
- **0-RTT handshake**: resumed connections send data immediately (with replay protection caveats)
- **Stream multiplexing**: independent streams within one connection; no head-of-line blocking (unlike HTTP/2 over TCP)
- **Loss recovery**: per-packet sequence numbers (no retransmission ambiguity); ACK of ACKs
- **Flow control**: per-stream and connection-level; credit-based
- **Connection migration**: change IP/port (e.g., WiFi → cellular) without reconnection
- **HTTP/3**: HTTP semantics over QUIC; QPACK for header compression (vs HPACK in HTTP/2)
- **Implementations**: quiche (Cloudflare), msquic (Microsoft), ngtcp2, Quinn (Rust)

### mTLS (Mutual TLS)
- **Standard TLS**: server presents certificate, client verifies → server authenticated
- **mTLS**: both sides present certificates → mutual authentication
- **Certificate management**: CA per organization; short-lived certs (SPIFFE/SPIRE); auto-rotation
- **Service mesh**: sidecar proxy handles mTLS transparently (Istio mTLS STRICT mode); app code is plaintext
- **Zero-trust**: mTLS is foundation; verify identity of every connection, not just perimeter

### Service Mesh

#### Architecture
- **Data plane**: sidecar proxies (Envoy) alongside every service; handle all network traffic
- **Control plane**: configure proxies (xDS API); Istiod, Linkerd control plane
- **Features**: mTLS, retries, timeouts, circuit breaking, load balancing, observability (distributed tracing, metrics), traffic shaping (canary, A/B)

#### Istio
- **Istiod**: single binary control plane (Pilot + Citadel + Galley merged)
- **VirtualService**: routing rules (match, route, timeout, retry, fault injection)
- **DestinationRule**: load balancing, connection pool settings, outlier detection
- **Gateway**: ingress/egress traffic management
- **Authorization Policy**: L7 access control (by path, method, JWT claims, source identity)
- **Ambient Mesh** (Istio): ztunnel (per-node L4 proxy) + waypoint proxies (optional L7); eliminates sidecar overhead

#### Linkerd
- **Rust-based proxy** (linkerd2-proxy): smaller, faster, lower resource usage than Envoy
- **Simpler**: fewer features than Istio but easier to operate
- **Per-route metrics**: automatic request-level observability without configuration
- **Multi-cluster**: cross-cluster service discovery and traffic management via gateway

### DNS Internals
- **Resolution chain**: stub resolver → recursive resolver → root → TLD → authoritative
- **Record types**: A (IPv4), AAAA (IPv6), CNAME (alias), MX (mail), NS (nameserver), SRV (service), TXT (text), CAA (certificate authority authorization)
- **TTL**: time-to-live for caching; lower = faster propagation, higher = less load on authoritative
- **DNSSEC**: chain of trust from root; RRSIG (signatures), DNSKEY, DS (delegation signer)
- **DNS-over-HTTPS (DoH)**: RFC 8484; encrypted DNS queries via HTTPS (Cloudflare 1.1.1.1/dns-query)
- **DNS-over-TLS (DoT)**: encrypted DNS on port 853
- **Anycast**: same IP announced from multiple locations; route to nearest DNS server
- **DNS load balancing**: round-robin (A records), weighted, geo-based (Route53, Cloudflare)
- **Negative caching**: cache NXDOMAIN/NODATA responses; SOA minimum TTL field
- **DNS rebinding attack**: attacker's DNS returns victim's internal IP; mitigation: validate Host header, DNS pinning

---

## 12. Key Textbooks & References

### Designing Data-Intensive Applications (Martin Kleppmann, 2017)
- **Coverage**: data models, storage engines (B-tree vs LSM), replication, partitioning, transactions, consistency, batch/stream processing
- **Key insight**: no one-size-fits-all; understand tradeoffs to choose appropriate data systems
- **Chapters to master**: Ch. 5 (Replication), Ch. 7 (Transactions), Ch. 8 (Trouble with Distributed Systems), Ch. 9 (Consistency and Consensus)

### Structure and Interpretation of Computer Programs (Abelson & Sussman, 1996)
- **"SICP"**: foundational CS text using Scheme/Lisp
- **Key concepts**: abstraction, higher-order procedures, data abstraction, metalinguistic abstraction (building interpreters), register machines
- **Impact**: teaches thinking about computation, not just programming; the "wizard book"

### Compilers: Principles, Techniques, and Tools (Aho, Lam, Sethi, Ullman)
- **"Dragon Book"**: definitive compiler textbook
- **Coverage**: lexing (regex/DFA), parsing (LL/LR), semantic analysis, intermediate code, optimization, code generation
- **Modern supplement**: Engineering a Compiler (Cooper & Torczon) — more practical, better optimization coverage

### Operating Systems: Three Easy Pieces (Remzi & Andrea Arpaci-Dusseau)
- **"OSTEP"**: freely available; excellent pedagogy
- **Three pieces**: Virtualization (processes, address spaces), Concurrency (threads, locks, condition variables), Persistence (file systems, I/O)
- **Key chapters**: LFS (Log-Structured File Systems), Flash-Based SSDs, Crash Consistency (fsck vs journaling)

### Modern Operating Systems / Computer Networks (Andrew Tanenbaum)
- **Modern Operating Systems**: processes/threads, memory management, file systems, security, virtualization
- **Computer Networks**: layered protocol model, physical through application layer, security
- **Minix**: Tanenbaum's teaching OS; inspired Linux

### Design Patterns: Elements of Reusable Object-Oriented Software (Gamma, Helm, Johnson, Vlissides)
- **"Gang of Four" (GoF)**: 23 classic patterns organized by Creational, Structural, Behavioral
- **Most useful**: Strategy, Observer, Factory Method, Decorator, Adapter, Command, Iterator
- **Modern criticism**: many patterns are workarounds for language limitations; functional languages obviate many (Strategy = higher-order function, Command = closure)
- **Modern patterns**: Dependency Injection, Repository, Unit of Work, Circuit Breaker, Bulkhead, Sidecar

### Clean Architecture (Robert C. Martin, 2017)
- **Dependency Rule**: source code dependencies point inward only (frameworks → adapters → use cases → entities)
- **Screaming Architecture**: project structure should communicate domain, not framework
- **Boundaries**: define interfaces at architectural boundaries; depend on abstractions
- **Criticism**: over-engineering for small projects; too many layers for CRUD apps; "Clean" is contextual

### Additional Essential References
- **Distributed Systems (Maarten van Steen & Andrew Tanenbaum)**: comprehensive distributed systems textbook; free PDF
- **Database Internals (Alex Petrov, 2019)**: deep dive into storage engines, B-trees, LSM, distributed database internals
- **The Art of Multiprocessor Programming (Herlihy & Shavit)**: lock-free algorithms, linearizability, consensus theory
- **Site Reliability Engineering (Google SRE Book)**: SLOs, error budgets, toil, incident management, on-call; free online
- **Release It! (Michael Nygard, 2018)**: stability patterns (circuit breaker, bulkhead, timeout); anti-patterns (cascading failure, resource exhaustion)
- **A Philosophy of Software Design (John Ousterhout, 2018)**: deep modules, information hiding, complexity management
- **Systems Performance (Brendan Gregg, 2020)**: performance analysis methodology, tools (perf, BPF), resource analysis
- **Fundamentals of Software Architecture (Richards & Ford, 2020)**: architecture styles, characteristics, trade-off analysis
- **Crafting Interpreters (Robert Nystrom, 2021)**: build two interpreters (tree-walk in Java, bytecode in C); free online; excellent practical guide

---

## Quick Reference: Decision Heuristics

### When to Use What Database
| Need | Choose | Why |
|---|---|---|
| ACID transactions, complex queries | PostgreSQL | Battle-tested, extensible, correct |
| High write throughput, time-series | Cassandra / ScyllaDB | LSM-based, tunable consistency |
| Document model, flexible schema | MongoDB | JSON-native, aggregation pipeline |
| Global distribution + strong consistency | CockroachDB / Spanner | Distributed SQL, serializable |
| Caching, pub/sub, rate limiting | Redis | In-memory, rich data structures |
| Full-text search | Elasticsearch / Meilisearch | Inverted index, relevance scoring |
| Graph relationships | Neo4j / DGraph | Cypher/GraphQL, traversal-optimized |
| Analytics (OLAP) | ClickHouse / DuckDB | Columnar, vectorized execution |

### Architecture Decision Guide
| Situation | Pattern |
|---|---|
| Small team, startup | Modular monolith → extract services later |
| High read/write asymmetry | CQRS (separate read/write models) |
| Need complete audit trail | Event sourcing |
| Cross-service data consistency | Saga (choreography for simple, orchestration for complex) |
| Latency-sensitive reads | Cache-aside + CDN + read replicas |
| Variable load, cost-sensitive | Serverless (Lambda/Workers) |
| Complex domain logic | DDD (bounded contexts, aggregates) |
| Real-time collaboration | CRDTs + WebSocket |

### Consistency Model Selection
| Requirement | Model |
|---|---|
| Financial transactions | Serializable (SSI in PostgreSQL) |
| Shopping cart | Eventual consistency + CRDTs |
| Inventory count | Linearizable (consensus-based) |
| Social media feed | Eventual consistency + read-your-writes |
| Configuration data | Linearizable (etcd/ZooKeeper) |
| Analytics counters | Eventual consistency (good enough) |
