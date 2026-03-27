---
name: Top 10 University PhD-Level Database Systems Knowledge
description: Top 10 uni PhD — storage engines, query optimization, transactions, distributed DB, MongoDB, PostgreSQL, vector DB
type: feedback
---

# Top 10 University PhD-Level Database Systems Knowledge

**Curriculum internalized from:** MIT, Stanford, CMU, Berkeley, University of Wisconsin-Madison, University of Washington, Cornell, UIUC, ETH Zurich, University of Michigan

## 1. Storage Engines

### B-Tree Family

**B+Tree** (most RDBMS: PostgreSQL, MySQL InnoDB, SQLite)
- Balanced tree where all data lives in leaf nodes; internal nodes hold only keys + child pointers
- Leaf nodes form a doubly-linked list for efficient range scans
- Typical branching factor: 100-500 (depends on page size, key width)
- Height = O(log_B(N)), typically 3-4 levels for billions of rows
- Page size usually 4KB-16KB; aligns with OS/disk page to minimize I/O
- Split/merge on insert/delete to maintain balance; fill factor controls pre-split slack
- Write amplification: updating one row rewrites an entire page
- Concurrency: latch crabbing (top-down lock coupling) or B-link tree (Lehman-Yao) with right-link pointers for lock-free traversal

**Fractal Tree** (TokuDB / PerconaFT)
- Each internal node has a message buffer; inserts/updates are buffered, flushed down lazily
- Converts random I/O to sequential I/O; dramatically reduces write amplification vs B+tree
- Point reads slightly slower (must check buffers); range scans comparable after flush
- Complexity: O(log_B(N) / B^ε) amortized per insert (ε ∈ (0,1) is buffer ratio)

### LSM-Tree (Log-Structured Merge-Tree)

**Architecture:**
- Write path: append to WAL → insert into in-memory memtable (red-black tree / skiplist)
- When memtable full → flush to disk as sorted immutable SSTable (Sorted String Table)
- Background compaction merges SSTables to bound read amplification

**Compaction Strategies:**

| Strategy | Write Amp | Read Amp | Space Amp | Used By |
|---|---|---|---|---|
| **Size-Tiered (STCS)** | Low (O(log N)) | High (check multiple SSTables per level) | High (temporary duplicates) | Cassandra default, HBase |
| **Leveled (LCS)** | High (O(log N × fan-out)) | Low (at most 1 SSTable per level per key range) | Low (bounded) | RocksDB default, LevelDB |
| **FIFO** | Minimal | High | Low | RocksDB (TTL workloads) |
| **Universal** | Configurable | Medium | Medium | RocksDB (tunable between STCS/LCS) |

**Key tuning knobs (RocksDB):**
- `write_buffer_size`: memtable size before flush
- `max_bytes_for_level_base` / `max_bytes_for_level_multiplier`: level sizing (default 10x)
- `level0_file_num_compaction_trigger`: L0 → L1 trigger
- Bloom filters on SSTables reduce false-positive disk reads (typically 10 bits/key → ~1% FPR)

**Write amplification analysis (leveled):**
- Level i is T times larger than level i-1 (T = size ratio, typically 10)
- Each key rewritten ~T times per level → total write amp ≈ O(T × L) where L = num levels
- RocksDB: typical 10-30x write amplification

### Column-Store

**Apache Parquet:**
- Columnar format for Hadoop ecosystem; row groups → column chunks → pages
- Encoding: dictionary, RLE, delta, bit-packing (chosen per column automatically)
- Predicate pushdown: skip row groups via min/max statistics in footer
- Nested data via Dremel repetition/definition levels (supports Protobuf-like schemas)
- Typical compression: Snappy (fast) or ZSTD (better ratio)

**Apache Arrow:**
- In-memory columnar format; zero-copy reads across processes (IPC/shared memory)
- Fixed-width types: contiguous buffers; variable-width: offset + data buffers
- Validity bitmap for nulls (1 bit per value)
- Flight RPC for high-speed data transfer over gRPC
- Arrow ↔ Parquet: read Parquet into Arrow for compute, write Arrow back to Parquet for storage
- Datafusion / Velox / Polars all built on Arrow

### In-Memory Engines

**Redis Internals:**
- Single-threaded event loop (epoll/kqueue); I/O threads added in 6.0 for read/write
- Data structures: SDS (Simple Dynamic String), ziplist (compact small lists/hashes), listpack (ziplist successor), skiplist (sorted sets), intset, dict (hash table with incremental rehashing)
- Memory: jemalloc allocator; `maxmemory-policy` eviction (LRU, LFU, random, volatile-*, noeviction)
- Persistence: RDB (point-in-time snapshot via fork + COW), AOF (append-only file, fsync policies: always/everysec/no)
- AOF rewrite: background process rewrites compacted AOF; hybrid RDB+AOF since 4.0
- Cluster: 16384 hash slots, gossip protocol, MOVED/ASK redirections
- Pub/Sub: per-channel subscriber list; Streams (5.0+): append-only log with consumer groups (like Kafka)

**Memcached:**
- Multi-threaded (libevent per thread); slab allocator (fixed-size chunk classes to reduce fragmentation)
- LRU per slab class; no persistence by design
- Consistent hashing on client side (ketama); server is simple key-value
- CAS (check-and-set) for optimistic concurrency
- Extstore: flash-backed storage for large values (keep keys in RAM, values on SSD)

---

## 2. Query Processing

### Query Pipeline

```
SQL text
  → Lexer/Parser → AST (Abstract Syntax Tree)
  → Semantic analysis (name resolution, type checking)
  → Logical plan (relational algebra tree)
  → Query rewrite / logical optimization
  → Physical plan (choose algorithms, access paths)
  → Cost-based optimization
  → Code generation or interpretation
  → Execution
```

### Logical Optimization (Rewrite Rules)

- Predicate pushdown: push σ (selection) below × (join) to reduce intermediate tuples
- Projection pushdown: carry only needed columns through operators
- Join reordering: commutative/associative rules (explored in cost-based phase)
- Subquery decorrelation: convert correlated subquery to join
- View merging: inline view definitions
- Constant folding, dead column elimination
- EXISTS → semi-join, NOT EXISTS → anti-join

### Cost-Based Optimization

**Cardinality Estimation:**
- Histograms: equi-width, equi-depth (most-common values + histogram in PostgreSQL)
- Independence assumption: P(A ∧ B) = P(A) × P(B) — often wildly wrong for correlated columns
- Multi-column statistics: PostgreSQL `CREATE STATISTICS` for functional dependencies and MCV lists
- Adaptive estimation: actual cardinality feedback to correct future estimates (PostgreSQL AQO, adaptive cursor sharing in Oracle)
- Estimation errors compound exponentially through join chains → catastrophic plan choices

**Selectivity:**
- Equality: 1/NDV (number of distinct values) with uniformity assumption
- Range: (high - value) / (high - low) with uniform distribution assumption
- LIKE 'prefix%': estimate from histogram; '%suffix' → full scan
- OR: sel(A) + sel(B) - sel(A) × sel(B)
- PostgreSQL: `pg_statistic` catalog, `default_statistics_target` (default 100 buckets)

**Join Ordering:**
- N tables → (2N-2)! / (N-1)! possible bushy trees; grows super-exponentially
- Dynamic programming (System R style): optimal for ≤ 10-12 tables; bottom-up enumeration of connected subsets
- Genetic algorithm: PostgreSQL `geqo` for > `geqo_threshold` (default 12) tables
- Heuristics: star-schema optimization, join hints
- Left-deep vs bushy: left-deep enables pipelining; bushy can be better with materialization

**Join Algorithms (physical operators):**
- **Nested loop**: O(N×M); good for small outer + indexed inner; index nested loop is O(N × log M)
- **Sort-merge**: O(N log N + M log M); excellent when inputs pre-sorted (index scan)
- **Hash join**: O(N + M) average; build phase on smaller relation, probe with larger; grace hash join for memory overflow (partition to disk)
- **Adaptive hash join**: start nested loop, switch to hash if selectivity estimate was wrong

### Execution Models

**Volcano (Iterator) Model:**
- Each operator implements `open()`, `next()`, `close()`
- Pull-based: top operator calls `next()` recursively down the tree; one tuple at a time
- Pros: simple, composable; cons: high per-tuple function call overhead, poor cache utilization
- Used by: PostgreSQL, MySQL, most traditional RDBMS

**Vectorized Execution:**
- Process batches (vectors) of ~1000-4096 values per `next()` call
- Amortizes function call overhead; enables SIMD; better cache locality
- Each operator works on columnar batches → tight loops per column
- Used by: DuckDB, Velox, ClickHouse, Snowflake, Databricks Photon

**Compiled Execution (Code Generation):**
- Generate specialized machine code for the entire query pipeline
- Push-based: data flows from leaves to root; producer pushes to consumer
- Tight, fused loops without virtual function dispatch overhead
- Holistic code generation (HyPer/Umbra approach): LLVM IR → native code
- Used by: HyPer/Umbra, Apache Spark Tungsten (Java bytecode), CockroachDB (partial)
- Trade-off: compilation latency (mitigated by LLVM ORC JIT or interpreter fallback)

### Adaptive Query Processing
- Mid-execution plan changes based on observed cardinalities
- Adaptive joins (e.g., eddies in Telegraph): route tuples to different join operators
- Materialized view routing: rewrite to use materialized results mid-plan
- PostgreSQL: no true AQP yet but has adaptive hash join sizing; Oracle has adaptive plans since 12c

---

## 3. Indexing

### B+Tree Index
- Default index for most RDBMS; supports equality + range + ORDER BY + MIN/MAX
- Clustered (InnoDB primary key) vs unclustered (secondary); clustered = data sorted by index
- Covering index: all query columns in index → index-only scan (no heap fetch)
- Composite index: leftmost prefix rule for usability; (a, b, c) supports WHERE a=1 AND b=2 but not WHERE b=2 alone
- Index-organized table (IOT/InnoDB): entire row stored in B+tree leaf (clustered index IS the table)

### Hash Index
- O(1) lookup for equality; no range support
- Static hashing: fixed buckets + overflow chains
- Extendible hashing: directory doubles; split one bucket at a time
- Linear hashing: split buckets round-robin; no directory needed
- Used by: PostgreSQL (CREATE INDEX ... USING hash), MySQL MEMORY engine, Redis dict

### Bitmap Index
- Bit vector per distinct value; i-th bit = 1 if row i has that value
- Extremely efficient for low-cardinality columns (gender, status, boolean)
- AND/OR/NOT via bitwise ops; very fast for multi-predicate OLAP queries
- Compression: WAH, Roaring bitmaps (used in Lucene, Pilosa, ClickHouse)
- Write-heavy workloads: bitmap updates expensive (must rewrite bitmaps on insert)

### GiST / GIN (PostgreSQL)

**GiST (Generalized Search Tree):**
- Framework for building balanced tree indexes over arbitrary data types
- Used for: geometric types (R-tree), full-text (ts_vector), range types, ltree
- Supports nearest-neighbor search (ORDER BY <-> operator)
- Lossy: may return false positives requiring recheck

**GIN (Generalized Inverted Index):**
- Maps each element value to a posting list of heap TIDs
- Used for: full-text search (tsvector), JSONB containment (@>), array overlap (&&)
- Fast reads; slow writes (pending list + fastupdate, periodic cleanup)
- `gin_pending_list_limit`: controls pending list size before auto-cleanup

### Full-Text Search (Inverted Index)
- Term → posting list (document IDs + positions + frequency)
- Pipeline: tokenize → lowercase → stemming → stopword removal → index
- TF-IDF / BM25 for relevance scoring
- Lucene/Elasticsearch: segment-based (immutable segments + merge, like LSM)
- PostgreSQL: tsvector/tsquery + GIN index; `ts_rank`, phrase search, weights (A/B/C/D)
- Positional index enables phrase queries and proximity search

### Spatial Indexes

**R-Tree:**
- Hierarchical bounding rectangles; each node's MBR (minimum bounding rectangle) contains children
- Supports: range query (intersects box), nearest-neighbor (priority queue traversal)
- Variants: R*-tree (forced reinsert on overflow for better packing), R+tree (no overlap between siblings)
- Used by: PostGIS (GiST-based R-tree), SQLite R*tree module, MongoDB 2dsphere

**Geohash:**
- Encode lat/lng into interleaved bit string → base32 string; prefix = bounding box
- Longer prefix = smaller area; enables range scans on 1D index for 2D queries
- Edge case: adjacent cells may have completely different prefixes at meridian/equator boundaries
- Used by: Redis GEO commands, Elasticsearch, DynamoDB (via geohash library)

### Bloom Filter
- Probabilistic set membership: no false negatives, tunable false positive rate
- k hash functions, m-bit array; FPR ≈ (1 - e^(-kn/m))^k
- Optimal k = (m/n) × ln(2)
- Uses: LSM-tree SSTable lookup, Cassandra partition filter, PostgreSQL (bloom extension), network routing
- Counting bloom filter: replace bits with counters to support deletion
- Cuckoo filter: better FPR per bit, supports deletion, cache-friendly

### Skip List
- Probabilistic balanced structure: linked list with O(log n) express lanes
- Randomized: each node promoted to next level with probability p (typically 0.5 or 0.25)
- Expected O(log n) search/insert/delete; simpler than balanced trees
- Used by: Redis sorted sets (zset), LevelDB/RocksDB memtable, Java ConcurrentSkipListMap

### Partial & Expression Indexes
- **Partial index**: CREATE INDEX ... WHERE condition; indexes only rows matching predicate
- Smaller index, faster scans; ideal for "active records" pattern (WHERE deleted = false)
- **Expression index**: CREATE INDEX ... ON (lower(email)); index on computed value
- PostgreSQL: arbitrary expressions; planner must see matching expression in query WHERE clause

---

## 4. Transactions & ACID

### ACID Properties
- **Atomicity**: all-or-nothing; undo log or shadow paging for rollback
- **Consistency**: DB transitions between valid states (constraints, triggers)
- **Isolation**: concurrent transactions appear serial; level determines anomalies allowed
- **Durability**: committed data survives crashes; WAL + fsync

### Isolation Levels & Anomalies

| Level | Dirty Read | Non-Repeatable Read | Phantom | Write Skew |
|---|---|---|---|---|
| Read Uncommitted | ✓ | ✓ | ✓ | ✓ |
| Read Committed | ✗ | ✓ | ✓ | ✓ |
| Repeatable Read | ✗ | ✗ | ✓ (SQL standard) | ✓ |
| Serializable | ✗ | ✗ | ✗ | ✗ |

**PostgreSQL reality:** "Repeatable Read" is actually Snapshot Isolation (SI); prevents phantoms but allows write skew. True serializability via SSI.

**MySQL InnoDB:** "Repeatable Read" uses next-key locking to prevent phantoms for locking reads (SELECT FOR UPDATE), but consistent reads (plain SELECT) use MVCC snapshot. Default level.

### MVCC

**PostgreSQL MVCC:**
- Each row version (tuple) has `xmin` (creating txn ID) and `xmax` (deleting/updating txn ID)
- UPDATE creates new tuple (xmin = current txn) and sets old tuple's xmax
- Visibility check: tuple visible if xmin committed AND (xmax invalid OR xmax aborted OR xmax > snapshot)
- Snapshot = set of active txn IDs at statement/transaction start
- Dead tuples accumulate → need VACUUM to reclaim space (see PostgreSQL section)
- No undo log needed; old versions are in-place in heap (unlike MySQL)

**MySQL InnoDB MVCC:**
- Clustered index stores latest version; old versions in undo log (rollback segment)
- Each row has hidden `DB_TRX_ID` (last modifying txn) and `DB_ROLL_PTR` (pointer to undo log)
- Read view: list of active txns at snapshot time; follow undo chain to find visible version
- Undo log purge: background thread removes undo records no longer needed by any active snapshot
- Advantage over PostgreSQL: no heap bloat from dead tuples; disadvantage: long undo chains slow reads

### Concurrency Control Protocols

**Two-Phase Locking (2PL):**
- Growing phase: acquire locks; shrinking phase: release locks; never acquire after first release
- Strict 2PL: hold all locks until commit (prevents cascading aborts)
- Strong strict 2PL: hold all exclusive locks until commit (most implementations)
- Guarantees conflict serializability

**Optimistic Concurrency Control (OCC):**
- Read phase: execute with private workspace
- Validation phase: check for conflicts with concurrent transactions
- Write phase: if validated, apply changes
- Better for low-contention workloads; wastes work on abort in high contention

**Serializable Snapshot Isolation (SSI):**
- PostgreSQL's approach to serializable isolation
- Track rw-dependencies (read-write conflicts) between concurrent transactions
- Detect dangerous structures: consecutive rw-dependencies forming a cycle
- Abort one transaction in potential cycle; false positives possible (safe side)
- Much better performance than strict 2PL for read-heavy workloads

**Write Skew:**
- Two transactions read overlapping data, make disjoint writes, violating a constraint
- Classic example: two doctors both read "2 doctors on call", both withdraw → 0 on call
- Prevented by: serializable isolation, explicit SELECT FOR UPDATE, application-level checks
- NOT prevented by snapshot isolation / repeatable read

**Phantom Reads:**
- Transaction re-executes range query, gets different rows due to concurrent insert/delete
- Prevented by: predicate locks, gap locks (InnoDB), next-key locks, SSI

---

## 5. Concurrency Control (Deep Dive)

### Lock Manager
- Hash table mapping resource IDs → lock queues
- Lock modes: S (shared), X (exclusive), IS, IX, SIX (intention locks for hierarchical locking)
- Lock escalation: row → page → table when too many row locks (SQL Server; PostgreSQL doesn't escalate)
- Lock granularity trade-off: fine (row) = high concurrency, high overhead; coarse (table) = low concurrency, low overhead

### Intention Locks
- IS (Intention Shared): transaction intends to acquire S locks on rows within table
- IX (Intention Exclusive): transaction intends to acquire X locks on rows
- SIX (Shared + Intention Exclusive): S lock on table + IX for some rows
- Compatibility: IS-IS ✓, IS-IX ✓, IX-IX ✓, S-IS ✓, S-IX ✗, X-anything ✗

### Gap Locks & Next-Key Locks (InnoDB)
- **Gap lock**: lock on gap between index records; prevents inserts into the gap
- **Next-key lock**: record lock + gap lock on gap before the record
- Prevents phantoms under REPEATABLE READ in InnoDB
- Example: SELECT * FROM t WHERE id BETWEEN 10 AND 20 FOR UPDATE locks gaps (−∞,10], (10,20], (20, next_record]
- Can cause surprising deadlocks; `innodb_locks_unsafe_for_binlog` disables gap locks (deprecated)

### Deadlock Detection
- **Wait-for graph**: directed graph of txn → txn dependencies; cycle = deadlock
- Detection frequency: InnoDB checks on every lock wait; PostgreSQL checks periodically
- Resolution: abort youngest / least-work transaction (victim selection heuristic)
- Timeout-based: simpler but slower; `innodb_lock_wait_timeout`, `lock_timeout` (PostgreSQL)
- Prevention: wound-wait (older wounds younger) or wait-die (older waits, younger dies); used in distributed DB (Spanner)

### Timestamp Ordering (TO)
- Each transaction assigned timestamp; data items have read-TS and write-TS
- Read: if TS(T) < write-TS(item) → abort (trying to read a future write)
- Write: if TS(T) < read-TS(item) → abort (trying to overwrite something already read by future txn)
- Thomas Write Rule: if TS(T) < write-TS(item), skip write (obsolete write) instead of aborting
- Multi-version TO: keep multiple versions, each reader sees correct version for its timestamp

---

## 6. Recovery

### Write-Ahead Logging (WAL)
- Rule: log record must be flushed to disk BEFORE the corresponding data page is written
- Ensures atomicity (undo uncommitted changes) and durability (redo committed changes)
- Log records: <txn_id, page_id, offset, old_value, new_value> (physiological logging)
- LSN (Log Sequence Number): monotonically increasing; each page stores pageLSN = latest applied LSN
- Group commit: batch multiple transactions' log flushes → amortize fsync cost

### ARIES (Algorithms for Recovery and Isolation Exploiting Semantics)

**Three phases:**

1. **Analysis:** Scan log from last checkpoint forward
   - Rebuild dirty page table (DPT): pages potentially not flushed to disk
   - Rebuild active transaction table (ATT): uncommitted transactions at crash
   - Determine redoLSN = min(recLSN) across all dirty pages

2. **Redo:** Scan forward from redoLSN
   - Reapply ALL logged changes (including uncommitted ones) to restore exact pre-crash state
   - Skip if page's pageLSN >= log record's LSN (already applied)
   - Brings DB to exact state at moment of crash

3. **Undo:** Scan backward
   - Rollback all active (uncommitted) transactions in ATT
   - Write CLR (Compensation Log Record) for each undone action (ensures idempotent recovery)
   - CLR has undoNextLSN pointing to next record to undo → handles crash during recovery

**Key ARIES principles:**
- Steal (dirty pages can be flushed before commit) + No-force (pages don't have to be flushed at commit)
- Physiological logging: physical to a page, logical within a page
- Repeating history: redo everything, then undo losers

### Checkpointing
- **Sharp checkpoint**: quiesce all activity, flush all dirty pages (simple but blocks writes)
- **Fuzzy checkpoint**: record DPT + ATT, continue processing; ARIES uses fuzzy checkpoints
- `checkpoint_timeout` / `checkpoint_completion_target` (PostgreSQL); `innodb_max_dirty_pages_pct` (MySQL)

### Point-in-Time Recovery (PITR)
- Base backup + WAL replay up to target timestamp/LSN/transaction ID
- PostgreSQL: `pg_basebackup` + archive WAL segments + `recovery_target_time` in recovery.conf
- MySQL: `mysqlbinlog --stop-datetime` + binary log replay
- Critical for disaster recovery; test regularly

### Replication: Logical vs Physical
- **Physical (WAL shipping)**: ship raw WAL bytes; exact page-level replica; same major version required
- **Logical**: ship decoded row-level changes (INSERT/UPDATE/DELETE); version-independent, selective table replication
- PostgreSQL: physical = streaming replication; logical = logical replication slots + publications/subscriptions
- Logical enables cross-version upgrades, partial replication, and multi-master (with conflict handling)

---

## 7. Distributed Databases

### Sharding Strategies

| Strategy | Pros | Cons | Example |
|---|---|---|---|
| **Hash** | Even distribution; no hotspots | No range queries on shard key; resharding expensive | MongoDB hashed shard key, Cassandra (Murmur3) |
| **Range** | Range queries on shard key; data locality | Hotspots on sequential keys (timestamps!) | MongoDB range shard key, HBase |
| **Directory** | Flexible; any mapping | Single point of failure/bottleneck (directory service) | Custom solutions |
| **Geo** | Data locality for users | Uneven distribution; complex routing | CockroachDB zone configs, Spanner |

### Consistent Hashing
- Ring of 2^n positions; each node owns arc between it and predecessor
- Adding/removing node affects only adjacent nodes (minimal disruption)
- Virtual nodes: each physical node → multiple ring positions for uniform distribution
- Used by: Cassandra, DynamoDB, Riak, memcached clients

### Distributed Transactions

**Two-Phase Commit (2PC):**
- Phase 1 (Prepare): coordinator asks all participants to vote yes/no
- Phase 2 (Commit/Abort): if all yes → commit; any no → abort
- Blocking protocol: if coordinator fails after prepare, participants block holding locks
- Used by: XA transactions, PostgreSQL (PREPARE TRANSACTION), MySQL, Spanner

**Three-Phase Commit (3PC):**
- Adds pre-commit phase between prepare and commit
- Non-blocking under certain failure models (no network partitions)
- Rarely used in practice — network partitions make theoretical advantage moot

**Saga Pattern:**
- Sequence of local transactions; each with a compensating transaction
- T1, T2, ..., Tn; if Ti fails → execute C(i-1), C(i-2), ..., C1
- Choreography (events) vs orchestration (central coordinator)
- No isolation between saga steps — requires careful design (semantic locks, commutative updates)
- Used in microservices: order → payment → inventory → shipping (each a local txn)

### Consensus Algorithms

**Raft:**
- Leader election + log replication; designed for understandability
- Leader sends AppendEntries RPCs; followers replicate log; committed when majority acknowledges
- Term-based leader election: candidate increments term, requests votes; wins with majority
- Leader completeness: any elected leader has all committed entries
- Joint consensus for membership changes (or single-server change simplification)
- Used by: etcd, CockroachDB, TiDB, Consul, RethinkDB

**Paxos:**
- Proposer, Acceptor, Learner roles
- Phase 1 (Prepare): proposer sends prepare(n) to acceptors; acceptors promise not to accept < n
- Phase 2 (Accept): proposer sends accept(n, v); acceptors accept if no higher promise
- Multi-Paxos: stable leader skips Phase 1 for consecutive slots → similar to Raft steady-state
- Notoriously difficult to implement correctly; many variants (Fast Paxos, Cheap Paxos)
- Used by: Google Chubby, Spanner (variant)

**EPaxos (Egalitarian Paxos):**
- No dedicated leader; any replica can propose
- Tracks command dependencies; fast path (1 RTT) when no conflicts
- Slow path (2 RTT) on conflict → dependency graph resolution
- Better load balancing and latency in geo-distributed settings
- Used by: research systems; CockroachDB evaluated but chose Raft

**Calvin:**
- Deterministic transaction ordering; sequence layer orders all transactions before execution
- All replicas execute in same order → no coordination during execution
- Removes 2PC overhead but requires knowing read/write sets in advance
- Used by: FaunaDB (inspired by Calvin)

**Spanner + TrueTime:**
- Globally consistent timestamps using TrueTime API (GPS + atomic clocks)
- TrueTime returns interval [earliest, latest]; commit waits until interval passes
- External consistency: if T1 commits before T2 starts, T1's timestamp < T2's timestamp
- Uses 2PC for cross-shard transactions + Paxos per shard for replication
- Lock-free snapshot reads at any timestamp
- Open-source alternatives approximate TrueTime with NTP + uncertainty bounds (CockroachDB HLC)

---

## 8. Replication

### Single-Leader (Primary-Secondary)
- All writes go to leader; leader replicates to followers via replication log
- Synchronous: write confirmed after ≥1 follower acknowledges (semi-sync in MySQL)
- Asynchronous: leader confirms immediately; risk of data loss on leader failure
- Failover: detect leader failure → promote follower → redirect clients; split-brain danger
- Read replicas: route reads to followers for horizontal read scaling; stale reads possible

### Multi-Leader
- Multiple nodes accept writes; replicate to each other asynchronously
- Use case: multi-datacenter (one leader per DC), offline-capable clients
- Conflict detection: on replication convergence, not at write time
- Topologies: all-to-all, circular, star; all-to-all most resilient

### Leaderless (Dynamo-style)
- Client writes to multiple replicas simultaneously
- **Quorum**: R + W > N ensures overlap → at least one node has latest value
- Common: N=3, W=2, R=2 (tolerate 1 failure for reads and writes)
- Sloppy quorum: write to any N reachable nodes (may not be designated replicas) + hinted handoff
- Read repair: on read, detect stale replicas and push latest value
- Anti-entropy: background Merkle tree comparison between replicas

### Conflict Resolution

| Strategy | Mechanism | Trade-off |
|---|---|---|
| **Last-Writer-Wins (LWW)** | Highest timestamp wins | Simple but lossy; clock skew → arbitrary loss |
| **Vector Clocks** | Per-node logical clocks detect concurrent writes | Accurate causality; grows with #nodes; sibling resolution needed |
| **CRDTs** | Mathematically convergent data structures | Automatic merge; limited data types (G-Counter, OR-Set, LWW-Register) |
| **Application-level** | Custom merge function | Most flexible; complex to implement |

**CRDTs (Conflict-free Replicated Data Types):**
- State-based (CvRDT): merge function on full state; commutative, associative, idempotent
- Operation-based (CmRDT): reliable broadcast of operations; commutative operations
- Examples: G-Counter (grow-only), PN-Counter, OR-Set (observed-remove), LWW-Register, RGA (sequence)
- Used by: Riak (sets, maps), Redis Enterprise (CRDTs across clusters), Automerge, Yjs

### Chain Replication
- Write → head of chain → propagated through chain → tail acknowledges to client
- Reads served by tail only → strong consistency
- Failure: remove failed node from chain; predecessor/successor take over
- CRAQ (Chain Replication with Apportioned Queries): reads from any node (check tail for version if dirty)

### Change Data Capture (CDC)
- Stream database changes (INSERT/UPDATE/DELETE) as events
- **Log-based CDC**: read database's internal replication log (most reliable, lowest overhead)
  - PostgreSQL: logical replication slots + `pgoutput` or `wal2json`
  - MySQL: binlog (ROW format) + Debezium
  - MongoDB: change streams (oplog tailing)
- **Trigger-based**: application-level triggers write to change table (higher overhead, schema coupling)
- **Debezium**: open-source CDC platform on Kafka Connect; connectors for PostgreSQL, MySQL, MongoDB, SQL Server
- CDC enables: event sourcing, cache invalidation, search index sync, data lake ingestion, microservice communication

---

## 9. MongoDB Deep Dive

### WiredTiger Storage Engine (default since 3.2)
- B-tree for indexes; optionally LSM-tree (rarely used)
- Document-level concurrency control (intent locks); no page-level locking
- Compression: snappy (default), zlib, zstd (recommended for storage savings)
- Cache: configurable (`wiredTigerCacheSizeGB`); default = max(50% RAM - 1GB, 256MB)
- Journaling: WAL with group commit (100ms default); `j:true` write concern for immediate durability
- Checkpoints: every 60 seconds or 2GB of journal data

### Aggregation Pipeline
**Stages:**
- `$match`: filter documents (pushdown to index when first stage)
- `$project` / `$addFields`: reshape documents
- `$group`: accumulate values (sum, avg, push, addToSet)
- `$sort`: sort (uses index if possible)
- `$lookup`: left outer join (local collection → foreign collection)
- `$unwind`: deconstruct array field
- `$facet`: parallel sub-pipelines on same input
- `$graphLookup`: recursive graph traversal
- `$merge` / `$out`: write results to collection
- `$setWindowFields` (5.0+): window functions (rank, running sum, moving average)

**Pipeline Optimization:**
- `$match` + `$match` → merged into single `$match`
- `$match` before `$project` → `$match` pushed ahead if fields available
- `$sort` + `$limit` → combined into top-k sort (bounded memory)
- `$lookup` + `$unwind` → combined into single optimized stage
- Use `explain("executionStats")` to verify optimization

### Sharding

**Shard Key Selection (critical for performance):**
- High cardinality: many distinct values (avoid boolean/status fields)
- Low frequency: even distribution across values (avoid monotonic keys like ObjectId → hash them)
- Non-monotonic: avoid hotspot on single shard for inserts
- Query isolation: queries targeting shard key → single shard; broadcast otherwise
- Cannot change shard key after sharding (until 5.0: `reshardCollection`)
- Compound shard key: e.g., `{tenant_id: 1, _id: "hashed"}` for multi-tenant

**Architecture:**
- Config servers (CSRS): store metadata, chunk → shard mapping (3-node replica set)
- `mongos`: query router; routes to shards based on chunk metadata
- Chunks: contiguous range of shard key values; default 128MB max size
- Balancer: background process moves chunks between shards to equalize; can be scheduled to off-peak hours
- Jumbo chunks: chunks that exceed max size but cannot be split (all same shard key value) — avoid!

### Replica Sets
- Oplog: capped collection of idempotent operations; secondaries tail oplog
- Elections: Raft-based (since 3.2); priority, votes, hidden members, arbiters
- Read preference: primary, primaryPreferred, secondary, secondaryPreferred, nearest
- Write concern: `w: "majority"`, `j: true` for durable majority acknowledgment
- Read concern: "local", "available", "majority", "linearizable", "snapshot"
- Causal consistency: `afterClusterTime` / `atClusterTime` in sessions

### Indexes
- **Single field**: standard B-tree on one field
- **Compound**: multi-field; ESR rule (Equality, Sort, Range) for optimal index design
- **Multikey**: automatic for array fields; each array element indexed separately
- **Text**: inverted index with stemming, stop words, weights, language support
- **Geospatial**: `2dsphere` (GeoJSON, WGS84 S2 cells), `2d` (legacy flat geometry)
- **Hashed**: hash of field value; for hash-based sharding; no range support
- **Wildcard**: index all fields matching a pattern (useful for dynamic schemas)
- **TTL**: automatic document deletion after expiry time
- **Partial**: index only documents matching filter expression
- **Hidden**: maintained but ignored by query planner (for safe testing before drop)

### Change Streams
- Real-time event stream from oplog for insert/update/replace/delete/invalidate
- Resumable: `resumeToken` survives connection drops / failover
- Watch: collection, database, or entire deployment
- Pre/post-image support (6.0+): get full document before/after change
- Use cases: real-time sync, event-driven architectures, cache invalidation

### Transactions (4.0+ replica set, 4.2+ sharded)
- Multi-document ACID transactions; snapshot isolation
- 60-second default lifetime (`transactionLifetimeLimitSeconds`)
- Performance overhead: use judiciously; design schema to minimize need
- WiredTiger creates snapshot; reads from snapshot, writes buffered until commit
- Distributed transactions (sharded): two-phase commit coordinated by `mongos`

---

## 10. PostgreSQL Deep Dive

### MVCC Implementation
- Heap tuple = (t_xmin, t_xmax, t_ctid, t_infomask, user data)
- `t_xmin`: transaction ID that inserted this tuple version
- `t_xmax`: transaction ID that deleted/updated (0 if live)
- `t_ctid`: physical location (page, offset); for HOT chains, points to next version
- Snapshot: list of in-progress txn IDs → determines visibility
- No undo log; old versions stored in-place in heap pages (advantage: instant rollback; disadvantage: bloat)

### VACUUM
- Marks dead tuples as reusable space (does NOT return space to OS in standard VACUUM)
- `VACUUM FULL`: rewrites entire table, reclaims space to OS; requires ACCESS EXCLUSIVE lock
- Autovacuum: background daemon; triggers based on `autovacuum_vacuum_threshold` + `autovacuum_vacuum_scale_factor` × reltuples
- Aggressive vacuum when approaching transaction ID wraparound (`autovacuum_freeze_max_age`, default 200M)
- Transaction ID wraparound: 32-bit txn IDs cycle; MUST freeze old tuples or DB shuts down
- `vacuum_freeze_min_age` (default 50M): minimum txn age before freezing
- Monitoring: `pg_stat_user_tables.n_dead_tup`, `pg_stat_user_tables.last_autovacuum`

### HOT Updates (Heap-Only Tuples)
- If UPDATE doesn't change any indexed column AND new tuple fits on same page:
  - New tuple placed on same page with `HEAP_ONLY_TUPLE` flag
  - Old tuple's `t_ctid` points to new tuple (HOT chain)
  - No index update needed! Huge performance win for frequently-updated non-indexed columns
- Fillfactor < 100 (e.g., 70) leaves room for HOT updates on each page
- `pg_stat_user_tables.n_tup_hot_upd` vs `n_tup_upd` to monitor HOT ratio

### Connection Pooling

**PgBouncer:**
- Lightweight connection pooler; single process, libevent-based; can handle thousands of clients
- Pool modes:
  - **Session**: client keeps server connection for entire session (least restrictive)
  - **Transaction**: server connection returned after each transaction (most common for web apps)
  - **Statement**: server connection returned after each statement (no multi-statement transactions)
- Transaction mode limitations: no prepared statements (with workarounds), no session-level SET, no LISTEN/NOTIFY
- `default_pool_size`: max server connections per user/database pair
- Alternative: Pgpool-II (more features: load balancing, replication, but heavier)

### Partitioning (10+)
- **Range**: e.g., by date range — most common for time-series
- **List**: e.g., by region/category — discrete value sets
- **Hash**: even distribution — when no natural range/list key
- Declarative syntax (10+): `CREATE TABLE ... PARTITION BY RANGE (col)`
- Partition pruning: query planner eliminates irrelevant partitions at plan time
- Default partition: catches rows not matching any partition
- Sub-partitioning: e.g., range by year → list by region
- `pg_partman` extension: automated partition creation/maintenance
- Attach/detach partitions concurrently (14+) for zero-downtime maintenance

### Key Extensions

**PostGIS:**
- Spatial data types: geometry (planar), geography (spheroid, WGS84)
- Indexes: GiST (R-tree for spatial), SP-GiST (space-partitioning)
- Functions: ST_Contains, ST_Intersects, ST_Distance, ST_DWithin, ST_Transform
- Raster support, topology, routing (pgRouting)

**pgvector:**
- Vector data type: `vector(1536)` for embeddings
- Index types: IVFFlat (inverted file), HNSW (hierarchical navigable small world)
- Operators: `<->` (L2), `<=>` (cosine), `<#>` (negative inner product)
- `SET ivfflat.probes = 10` to trade speed for recall
- HNSW (0.5.0+): better recall, no training step, higher memory; `ef_construction`, `m` parameters

**TimescaleDB:**
- Hypertables: auto-partitioned time-series tables (chunk per time interval)
- Continuous aggregates: materialized views that auto-refresh on data ingestion
- Compression: columnar compression on older chunks (10-20x compression)
- Retention policies: automatic data expiration
- Skip scan for DISTINCT queries on time column

### Query Planner & EXPLAIN ANALYZE

**Plan nodes:**
- Seq Scan, Index Scan, Index Only Scan, Bitmap Index Scan → Bitmap Heap Scan
- Nested Loop, Hash Join, Merge Join
- Sort, Aggregate, HashAggregate, GroupAggregate
- Append (UNION ALL, partition scan), Merge Append
- Materialize, CTE Scan, Subquery Scan

**EXPLAIN output interpretation:**
```sql
EXPLAIN (ANALYZE, BUFFERS, FORMAT TEXT) SELECT ...;
```
- `cost=startup..total` (arbitrary units; seq_page_cost = 1.0 baseline)
- `rows=N` (estimated) vs `actual rows=N` → big mismatch = bad stats → ANALYZE table
- `Buffers: shared hit=N read=N` → cache hit ratio
- `Planning Time` + `Execution Time`
- `actual loops=N` on nested loop → multiply rows × loops for true row count

**Key planner parameters:**
- `random_page_cost` (default 4.0; set to 1.1-1.5 for SSD)
- `effective_cache_size` (hint for planner; typically 75% of RAM)
- `work_mem` (per-operation memory for sorts/hashes; default 4MB, increase for complex queries)
- `enable_hashjoin`, `enable_seqscan`, etc.: emergency overrides (avoid in production)
- `join_collapse_limit` / `from_collapse_limit` (default 8): above this, use GEQO

---

## 11. NewSQL

### CockroachDB
- Distributed SQL, PostgreSQL wire protocol compatible
- Data organized into ranges (default 512MB); each range is a Raft group
- Raft per range: independent consensus per data partition → scales consensus
- Distributed transactions: parallel commits (reduce 2PC latency), txn pipelining
- Hybrid logical clocks (HLC): physical time + logical counter; approximates TrueTime without special hardware
- Follower reads: consistent stale reads from closest replica (bounded staleness)
- Zone configs: pin ranges to specific regions for data sovereignty
- SQL layer: distributed SQL engine; DistSQL for parallel query execution across nodes
- Backup/restore: incremental, to cloud storage (S3/GCS)

### TiDB
- MySQL compatible; horizontal scaling
- **TiDB**: stateless SQL layer (MySQL protocol); parse, optimize, distribute queries
- **TiKV**: distributed transactional key-value store (Raft per Region, ~96MB default)
- **Placement Driver (PD)**: metadata, timestamp oracle (TSO), scheduling, load balancing
- **TiFlash**: columnar replica for OLAP (Raft Learner, MPP engine); real-time HTAP
- Percolator-based transactions (Google Percolator): client-coordinated 2PC over TiKV
- TSO provides strictly monotonic timestamps (single PD leader → potential bottleneck)

### Vitess
- MySQL sharding middleware (originally YouTube's infrastructure)
- VTGate: query routing and scatter-gather
- VTTablet: per-shard MySQL agent; connection pooling, query rewriting, query sanitization
- VTOrc: automated orchestration, failover
- Resharding: online vertical and horizontal splitting with minimal downtime
- Schema management: coordinated schema changes across shards

### YugabyteDB
- PostgreSQL compatible (YSQL) + Cassandra compatible (YCQL)
- DocDB storage layer: distributed document store using Raft per tablet
- Hybrid clock (similar to CockroachDB HLC)
- Tablet splitting: auto-sharding based on size/load
- Colocated tables: small tables share a single tablet to reduce overhead
- xCluster replication: async cross-datacenter replication

---

## 12. Time-Series Databases

### TimescaleDB
- PostgreSQL extension; hypertables auto-partition by time (and optionally by space)
- Chunk interval: default 7 days; tunable based on data volume
- Continuous aggregates: `CREATE MATERIALIZED VIEW ... WITH (timescaledb.continuous)` + refresh policy
- Compression: `ALTER TABLE ... SET (timescaledb.compress)` + compression policy; columnar within chunks
- Retention: `add_retention_policy('table', INTERVAL '90 days')`
- Native skip scan, last-point query optimization
- Full SQL (it's PostgreSQL) — major advantage over purpose-built TSDBs

### InfluxDB
- Purpose-built; InfluxQL and Flux query languages (3.0: SQL + Apache Arrow)
- TSM (Time-Structured Merge Tree): LSM-variant optimized for time-series write patterns
- Tags (indexed, low cardinality) vs Fields (not indexed, values) vs Timestamps
- Retention policies + continuous queries for downsampling
- Cardinality explosion: too many unique tag combinations = OOM; critical design constraint
- Telegraf: collection agent with 300+ input plugins
- v3.0: rewritten in Rust on Apache Arrow/DataFusion/Parquet; columnar, SQL-native

### QuestDB
- Column-oriented, append-only; written in Java + JIT (low-level memory management)
- SQL with time-series extensions (SAMPLE BY, LATEST ON, ASOF JOIN)
- Memory-mapped files; zero-GC data path
- Ingestion: ILP (InfluxDB Line Protocol), REST, PostgreSQL wire protocol
- Extremely fast ingestion (millions of rows/sec) and aggregation queries

### Common Patterns
- **Downsampling**: reduce granularity of old data (1-minute → 1-hour → 1-day)
- **Retention policies**: auto-delete data older than threshold
- **Continuous aggregates**: pre-compute rollups on ingestion
- **Late-arriving data**: handle out-of-order inserts (most TSDBs support this with varying efficiency)

---

## 13. Vector Databases

### Core Concepts
- Store and query high-dimensional vectors (embeddings from ML models)
- Similarity search: find K nearest neighbors (KNN) or within radius
- Exact KNN: O(n×d) brute force — impractical at scale
- Approximate Nearest Neighbor (ANN): trade accuracy (recall) for speed

### Index Types

**HNSW (Hierarchical Navigable Small World):**
- Multi-layer graph; top layers sparse (long-range links), bottom layers dense (short-range)
- Search: enter at top layer, greedily descend; at each layer, find closest neighbors
- Build params: `M` (max connections per node, default 16), `ef_construction` (build-time beam width, default 200)
- Search param: `ef_search` (query-time beam width; higher = better recall, slower)
- Pros: excellent recall/speed trade-off, no training required
- Cons: high memory (graph structure in RAM), slow build time
- Used by: pgvector, Milvus, Weaviate, Qdrant, FAISS

**IVF (Inverted File Index):**
- Partition vectors into `nlist` clusters via k-means; each cluster has a posting list
- Query: find `nprobe` nearest clusters, search within those clusters
- Faster build than HNSW; lower memory; recall depends on nprobe/nlist ratio
- IVF-Flat: exact search within clusters; IVF-PQ: product quantization within clusters
- Used by: FAISS, Milvus, pgvector (IVFFlat)

**PQ (Product Quantization):**
- Compress vectors: split d-dim vector into m subvectors, quantize each to k centroids
- Storage: m × log2(k) bits per vector (vs d × 32 bits for float32)
- Asymmetric distance computation: query in original space, database in compressed
- OPQ: optimally rotate vectors before PQ for better subspace independence
- Often combined: IVF-PQ, HNSW-PQ (FAISS composite indexes)

**ScaNN (Google):**
- Anisotropic quantization: accounts for direction of error, not just magnitude
- Particularly good when inner product similarity is used
- Available as open-source library; used in Google Vertex AI Matching Engine

### Similarity Metrics
- **Cosine similarity**: 1 - cos(θ); direction-based; common for text embeddings (normalize to unit vectors → equivalent to IP)
- **L2 (Euclidean)**: straight-line distance; common for image embeddings
- **Inner Product (IP)**: dot product; for unnormalized vectors where magnitude matters
- **Jaccard**: for sparse binary vectors (set intersection / set union)

### Purpose-Built Vector Databases

**Pinecone:**
- Fully managed; simple API (upsert, query, delete)
- Pods or serverless; auto-scaling; metadata filtering
- Namespaces for logical separation within index

**Milvus:**
- Open-source; disaggregated storage/compute architecture (MinIO + etcd + message queue)
- Multiple index types: HNSW, IVF-FLAT, IVF-PQ, DiskANN, ScaNN
- Hybrid search: vector + scalar filtering (attribute filtering with EXPR)
- Partitioning by scalar field for data isolation

**Weaviate:**
- Open-source; GraphQL + REST API; schema-based
- Built-in vectorization modules (OpenAI, Cohere, HuggingFace, etc.)
- Hybrid search: BM25 + vector (keyword + semantic fusion)
- Multi-tenancy; HNSW + flat index (auto-select by collection size)

**Qdrant:**
- Rust-based; efficient memory usage
- Payload-based filtering (built into HNSW graph traversal, not post-filter)
- Quantization: scalar (int8) and product quantization for memory reduction
- Distributed mode with Raft for metadata consensus

---

## 14. Data Warehousing

### Schema Design

**Star Schema:**
- Central fact table (measures + foreign keys) surrounded by dimension tables
- Fact: large, append-heavy (sales, events, transactions)
- Dimension: small, slowly-changing (customer, product, time, geography)
- Denormalized dimensions for query simplicity; one join per dimension
- SCD (Slowly Changing Dimensions): Type 1 (overwrite), Type 2 (new row + effective dates), Type 3 (new column)

**Snowflake Schema:**
- Normalized dimensions (dimension tables have sub-dimensions)
- Saves storage; more joins; less common in modern warehouses (storage is cheap)

### Materialized Views
- Precomputed query results stored as table; refresh on demand or incrementally
- PostgreSQL: `CREATE MATERIALIZED VIEW ... AS SELECT ...`; `REFRESH MATERIALIZED VIEW CONCURRENTLY` (needs unique index)
- Use for: expensive aggregations, cross-table joins; trade storage + freshness for read speed
- Incremental refresh: only process changed data since last refresh (Oracle, Snowflake native; PostgreSQL via extensions)

### OLAP & Columnar Compression

**Columnar Benefits:**
- Column values stored contiguously → better compression (similar values adjacent)
- Only read needed columns (projection pushdown) → less I/O for wide tables
- SIMD-friendly for aggregation operations on column vectors

**Compression Techniques:**
- Dictionary encoding: replace values with integer codes; excellent for low-cardinality strings
- Run-Length Encoding (RLE): (value, count) pairs for sorted/clustered columns
- Delta encoding: store differences between consecutive values (timestamps, sequences)
- Bit-packing: use minimum bits needed per value
- LZ4/ZSTD: general-purpose block compression on top of encoding
- Typical combined compression: 5-20x depending on data characteristics

### Modern Warehouse Architectures

**Snowflake:**
- Shared-data architecture: storage (S3/GCS/Azure Blob) decoupled from compute (virtual warehouses)
- Virtual warehouses: independently scalable compute clusters; auto-suspend/resume
- Micro-partitions: 50-500MB columnar files; automatic clustering (no manual index management)
- Time travel (1-90 days) + fail-safe (7 days); zero-copy cloning
- Semi-structured data: VARIANT type; automatic schema detection

**BigQuery:**
- Serverless; Dremel execution engine (tree-shaped distributed query processing)
- Capacitor columnar format; Colossus distributed file system
- Slots: unit of compute; on-demand or reservation pricing
- Materialized views with automatic and smart tuning
- BI Engine: in-memory analysis acceleration layer
- Federated queries: query external data (Cloud Storage, Bigtable, Spanner) without loading

**ClickHouse:**
- Open-source, columnar OLAP; MergeTree engine family
- Extremely fast analytical queries; vectorized execution engine
- MergeTree: LSM-like architecture; insert → part → background merges
- Primary key = sparse index (granularity, default 8192 rows per mark); not unique constraint
- Materialized views as insert triggers (real-time aggregation)
- ReplicatedMergeTree: ZooKeeper/ClickHouse Keeper based replication
- Sharding: Distributed engine routes queries across shards

---

## 15. Key Textbooks & Courses

### Textbooks
- **Ramakrishnan & Gehrke, "Database Management Systems" (3rd ed.)**: Undergraduate/early-grad standard; thorough coverage of relational model, SQL, storage, indexing, query optimization, transactions, concurrency, recovery
- **Garcia-Molina, Ullman, Widom, "Database Systems: The Complete Book" (2nd ed.)**: Stanford text; strong theory (relational algebra/calculus), query optimization, data integration
- **Kleppmann, "Designing Data-Intensive Applications" (2017)**: The distributed systems bible for practitioners; replication, partitioning, transactions, consistency, batch/stream processing; essential reading
- **Graefe, "Query Evaluation Techniques for Large Databases" (1993)**: Seminal survey on query execution; volcano model, sort-based vs hash-based algorithms
- **Gray & Reuter, "Transaction Processing: Concepts and Techniques" (1993)**: Definitive reference on transactions, logging, recovery, 2PC
- **Bernstein & Newcomer, "Principles of Transaction Processing" (2009)**: Updated treatment of TP systems, including distributed transactions

### Courses
- **CMU 15-445 "Database Systems" (Andy Pavlo)**: Intro graduate DB; storage, buffer management, indexing, query execution, concurrency, recovery. All lectures on YouTube. BusTub project (C++).
- **CMU 15-721 "Advanced Database Systems" (Andy Pavlo)**: Research-level; MVCC, HTAP, query compilation, vectorized execution, new hardware. Paper-heavy. All lectures on YouTube.
- **UC Berkeley CS 186 "Introduction to Database Systems"**: Strong SQL and relational algebra foundation; RookieDB project (Java).
- **Stanford CS 245 "Principles of Data-Intensive Systems"**: Focus on modern data systems; papers on LSM trees, learned indexes, disaggregated storage.

### Seminal Papers
- Codd (1970): "A Relational Model of Data for Large Shared Data Banks" — foundation of relational model
- System R (1976): "System R: Relational Approach to Database Management" — first SQL implementation
- Gray et al. (1976): "Granularity of Locks and Degrees of Consistency" — lock hierarchy, isolation levels
- Mohan et al. (1992): "ARIES: A Transaction Recovery Method" — WAL recovery protocol used everywhere
- O'Neil et al. (1996): "The Log-Structured Merge-Tree (LSM-Tree)" — foundation for modern write-optimized stores
- Chang et al. (2006): "Bigtable: A Distributed Storage System" — inspired HBase, Cassandra
- DeCandia et al. (2007): "Dynamo: Amazon's Highly Available Key-value Store" — consistent hashing, quorums, vector clocks
- Corbett et al. (2012): "Spanner: Google's Globally-Distributed Database" — TrueTime, external consistency
- Ongaro & Ousterhout (2014): "In Search of an Understandable Consensus Algorithm (Raft)" — consensus made practical

---

## Quick Reference: When to Use What

| Workload | Storage Engine | Database | Index |
|---|---|---|---|
| OLTP (point lookups, small txns) | B+tree | PostgreSQL, MySQL | B+tree, hash |
| Write-heavy (logs, IoT) | LSM-tree | Cassandra, RocksDB, ScyllaDB | Bloom filter, sparse |
| Analytics (OLAP) | Columnar | ClickHouse, BigQuery, DuckDB | Bitmap, zone map |
| Time-series | Columnar + LSM hybrid | TimescaleDB, InfluxDB, QuestDB | Time-partitioned B-tree |
| Full-text search | Inverted index | Elasticsearch, PostgreSQL (GIN) | Inverted, BM25 |
| Geospatial | R-tree | PostGIS, MongoDB | GiST, 2dsphere, geohash |
| Vector/ML embeddings | HNSW / IVF | pgvector, Milvus, Pinecone | HNSW, IVF-PQ |
| Document/flexible schema | B-tree (WiredTiger) | MongoDB | Compound, wildcard, multikey |
| Caching / session | Hash table (in-memory) | Redis, Memcached | N/A |
| Global distributed OLTP | LSM + Raft | CockroachDB, Spanner, TiDB | Range-partitioned B-tree |
