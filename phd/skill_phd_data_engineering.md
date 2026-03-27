---
name: Top 10 University PhD-Level Data Engineering & Analytics Knowledge
description: Top 10 uni PhD — ETL/ELT, data pipelines, warehousing, stream processing, Kafka, Spark, dbt, Grafana, time series, data modeling, analytics engineering
type: feedback
---

# Top 10 University PhD-Level Data Engineering & Analytics Knowledge Base

**Curriculum internalized from:** MIT, Stanford, CMU, Berkeley, University of Washington, ETH Zurich, Georgia Tech, UIUC, Oxford, Caltech

---

## 1. Data Pipeline Architecture

### Batch vs Streaming Paradigms

**Batch processing**: bounded datasets, high throughput, high latency. MapReduce model: `Map(k1,v1) → list(k2,v2)`, `Reduce(k2,list(v2)) → list(v3)`. Optimal when `latency_tolerance > processing_time + scheduling_overhead`.

**Streaming processing**: unbounded datasets, low latency, continuous. Event-at-a-time or micro-batch. Optimal when `latency_requirement < batch_interval`.

**Throughput-latency trade-off**: `Throughput = BatchSize / (ProcessingTime + SchedulingOverhead)`. As batch size shrinks toward 1, throughput drops but latency improves. Micro-batch (Spark Streaming) balances at 100ms-2s intervals.

### ETL vs ELT

```
ETL (Traditional):                    ELT (Modern):
Source → [Transform] → Load → DW      Source → Load → DW → [Transform]
  CPU on ETL server                      CPU on warehouse (MPP)
  Schema-on-write                        Schema-on-read
  Pre-cloud era                          Cloud-native (Snowflake, BQ)
```

**ELT advantages**: leverage MPP compute (Snowflake scales to 4XL warehouses), raw data preservation, schema flexibility, dbt-driven transformations. **ETL advantages**: data minimization (GDPR), reduce storage costs, sensitive data never lands raw.

### Lambda Architecture

```
                    ┌──────────────────────┐
                    │    Serving Layer     │
                    │  (merge batch+speed) │
                    └──────┬───────┬───────┘
                           │       │
              ┌────────────┘       └────────────┐
              │                                 │
     ┌────────▼─────────┐            ┌──────────▼────────┐
     │   Batch Layer    │            │   Speed Layer     │
     │ (MapReduce/Spark)│            │ (Storm/Flink)     │
     │ Complete, accurate│            │ Approximate, fast │
     └────────▲─────────┘            └──────────▲────────┘
              │                                 │
              └──────────┬──────────────────────┘
                         │
                  ┌──────▼──────┐
                  │ Master Data │
                  │  (immutable)│
                  └─────────────┘
```

**Complexity cost**: maintaining two codebases (batch + speed) with identical business logic. Nathan Marz's original design assumed eventual consistency between layers.

### Kappa Architecture

Eliminates batch layer entirely. Single stream processing engine reprocesses from log (Kafka) for corrections. `current_state = f(replay(event_log))`. Simpler but requires replayable log with sufficient retention.

**When Kappa fails**: when reprocessing cost exceeds Lambda's dual-maintenance cost, or when batch-only sources exist (e.g., monthly vendor data dumps).

### Orchestration Deep Dive

**Apache Airflow**:
```python
# DAG with idempotent tasks, backfill-safe
from airflow.decorators import dag, task
from datetime import datetime, timedelta

@dag(
    schedule='@daily',
    start_date=datetime(2024, 1, 1),
    catchup=True,  # enables backfill
    max_active_runs=3,
    default_args={
        'retries': 2,
        'retry_delay': timedelta(minutes=5),
        'retry_exponential_backoff': True,
    }
)
def pipeline():
    @task(task_id='extract')
    def extract(ds=None):  # ds = execution_date (idempotent)
        return pull_data(date=ds)  # partition by execution date

    @task(task_id='transform')
    def transform(data):
        return clean_and_enrich(data)

    @task(task_id='load')
    def load(data, ds=None):
        # UPSERT pattern for idempotency
        upsert_to_warehouse(data, partition_key=ds)

    raw = extract()
    clean = transform(raw)
    load(clean)
```

**Dagster** advantages over Airflow: software-defined assets (declarative), built-in IO managers, native typing, asset materialization graph, better local dev experience. **Prefect**: Pythonic, no DAG required (imperative), built-in state handling, free tier.

### Idempotency Patterns

1. **Partition overwrite**: `DELETE FROM table WHERE date = execution_date; INSERT INTO...`
2. **UPSERT/MERGE**: `MERGE INTO target USING source ON key WHEN MATCHED THEN UPDATE WHEN NOT MATCHED THEN INSERT`
3. **Checkpointing**: store last processed offset/timestamp, resume from checkpoint
4. **Deterministic IDs**: `row_id = hash(natural_key + execution_date)` — re-runs produce same IDs

### Backfill Strategies

- **Full backfill**: reprocess entire history. Cost: `O(n)` where n = total data volume
- **Incremental backfill**: reprocess specific date partitions. Cost: `O(k)` where k = affected partitions
- **Parallel backfill**: Airflow `catchup=True` with `max_active_runs` limit to prevent resource exhaustion
- **Blue-green backfill**: write to shadow table, swap atomically via `ALTER TABLE RENAME`

### Exactly-Once Semantics

Three guarantees in distributed systems:
- **At-most-once**: fire and forget. Lost messages acceptable. `ack_before_process`
- **At-least-once**: retry until confirmed. Duplicates possible. `ack_after_process`
- **Exactly-once**: effectively at-least-once + idempotent processing. No true exactly-once in distributed systems (FLP impossibility); achieved via: transactional producers (Kafka), idempotent consumers, or two-phase commit

**Kafka exactly-once**: `enable.idempotence=true` (producer dedup via sequence numbers) + `isolation.level=read_committed` (consumer sees only committed txn) + `processing.guarantee=exactly_once_v2` (Kafka Streams)

---

## 2. Stream Processing

### Apache Kafka Deep Dive

**Architecture**:
```
Producers ──→ Broker Cluster ──→ Consumers
              ┌─────────────┐
              │  Broker 1   │    Topic: orders (3 partitions)
              │  P0-leader  │    ┌─────┐ ┌─────┐ ┌─────┐
              │  P1-replica │    │ P0  │ │ P1  │ │ P2  │
              ├─────────────┤    │off:0│ │off:0│ │off:0│
              │  Broker 2   │    │off:1│ │off:1│ │off:1│
              │  P1-leader  │    │off:2│ │off:2│ │off:2│
              │  P2-replica │    │ ... │ │ ... │ │ ... │
              ├─────────────┤    └─────┘ └─────┘ └─────┘
              │  Broker 3   │
              │  P2-leader  │    Replication factor=2
              │  P0-replica │    min.insync.replicas=2
              └─────────────┘    acks=all → no data loss
```

**Partition strategy**: `partition = hash(key) % num_partitions`. Keys ensure ordering within partition. Null keys = round-robin (no ordering guarantee). Custom partitioners for hotspot avoidance.

**Consumer group protocol**: each partition assigned to exactly one consumer in a group. Rebalance triggers: consumer join/leave, partition count change. Strategies: Range, RoundRobin, Sticky, CooperativeSticky (incremental rebalance, no stop-the-world).

**Offset management**: `__consumer_offsets` internal topic. Commit strategies:
- Auto-commit (default 5s): at-most-once risk on crash
- Manual sync commit: blocks, at-least-once
- Manual async commit: non-blocking, at-least-once with potential reprocessing

**Kafka performance tuning**:
```properties
# Producer
batch.size=65536                  # 64KB batches
linger.ms=10                      # wait 10ms to fill batch
compression.type=lz4              # best throughput/compression ratio
buffer.memory=67108864            # 64MB send buffer
max.in.flight.requests.per.connection=5  # with idempotence

# Consumer
fetch.min.bytes=1048576           # 1MB minimum fetch
fetch.max.wait.ms=500             # wait 500ms for min bytes
max.poll.records=1000             # batch processing size
session.timeout.ms=45000          # consumer liveness
max.poll.interval.ms=300000       # processing time limit

# Broker
num.io.threads=8                  # disk I/O threads
num.network.threads=3             # network request threads
log.segment.bytes=1073741824      # 1GB segments
log.retention.hours=168           # 7 days
```

**Kafka Streams topology**:
```java
StreamsBuilder builder = new StreamsBuilder();
KStream<String, Order> orders = builder.stream("orders");

// Windowed aggregation with grace period
KTable<Windowed<String>, Long> hourlyCounts = orders
    .groupByKey()
    .windowedBy(TimeWindows.ofSizeAndGrace(
        Duration.ofHours(1),
        Duration.ofMinutes(5)))  // late event grace
    .count(Materialized.as("hourly-counts"));

// Join with customer table (KTable-KStream join)
KTable<String, Customer> customers = builder.table("customers");
KStream<String, EnrichedOrder> enriched = orders
    .selectKey((k, v) -> v.getCustomerId())
    .join(customers, (order, customer) ->
        new EnrichedOrder(order, customer));
```

**ksqlDB** for SQL-on-streams:
```sql
CREATE STREAM orders (
  order_id VARCHAR KEY,
  customer_id VARCHAR,
  amount DECIMAL(10,2),
  ts TIMESTAMP
) WITH (
  kafka_topic='orders',
  value_format='AVRO',
  timestamp='ts'
);

-- Materialized view (continuously updated)
CREATE TABLE hourly_revenue AS
  SELECT customer_id,
         WINDOWSTART AS window_start,
         SUM(amount) AS total_revenue,
         COUNT(*) AS order_count
  FROM orders
  WINDOW TUMBLING (SIZE 1 HOUR)
  GROUP BY customer_id
  EMIT CHANGES;
```

### Apache Flink

**Core concepts**:
- **Event time** vs **processing time** vs **ingestion time**. Event time = when event occurred (embedded in data). Processing time = wall clock at operator. Always prefer event time for correctness.
- **Watermarks**: `W(t)` asserts no events with timestamp `< t` will arrive. Heuristic: `watermark = max_event_time - max_allowed_lateness`. Periodic (interval-based) or punctuated (special marker events).

```
Event timeline:  [e1:09:01] [e3:09:03] [e2:09:02] [e5:09:05] [e4:09:04]
                                                      ↑
Watermark W(09:02) ────────────────────────────────── fires window [09:00-09:05)
                    (max_lateness = 3s)                  after seeing 09:05

Late event e6:08:59 arrives → side output (or dropped)
```

**Window types**:
```
Tumbling:    |--W1--|--W2--|--W3--|     Fixed size, no overlap
Sliding:     |--W1--|               Fixed size, with overlap
               |--W2--|
                  |--W3--|
Session:     |--W1--|    |--W2-------|  Dynamic, gap-based
             (gap)       (activity)
Global:      |--------W1-------------|  Custom trigger required
```

**State backends**: HashMapStateBackend (heap, fast, limited by JVM memory), EmbeddedRocksDBStateBackend (disk-spilled, scales to TB state, slower). Checkpointing via Chandy-Lamport algorithm: inject barriers into streams, operators snapshot state upon barrier receipt.

**Checkpoint formula**: `checkpoint_interval > checkpoint_duration` to avoid backpressure. `Recovery_time ≈ checkpoint_restore + replay_from_last_checkpoint`.

### CDC with Debezium

```
┌──────────┐     ┌──────────┐     ┌──────────┐     ┌──────────┐
│ Source DB │────→│ Debezium │────→│  Kafka   │────→│  Target  │
│ (MySQL/  │ WAL │ Connector│     │  Topic   │     │ (DW/Lake)│
│  Postgres)│     └──────────┘     └──────────┘     └──────────┘
└──────────┘
  binlog/WAL       Captures INSERT/UPDATE/DELETE as events
```

**Event structure**: `before` (old row), `after` (new row), `op` (c/u/d/r), `source` (db, table, LSN/binlog pos). Snapshot on first run, then incremental CDC. Handles schema evolution via schema registry.

---

## 3. Data Warehousing

### Dimensional Modeling: Kimball vs Inmon

**Kimball (bottom-up)**: business-process-oriented, star schemas per subject area, conformed dimensions for cross-process analysis. Faster time-to-value, denormalized.

**Inmon (top-down)**: enterprise data model first, 3NF normalized, then build data marts. More rigorous, longer initial build, better long-term consistency.

**Data Vault 2.0**: hybrid. Hubs (business keys), Links (relationships), Satellites (descriptive attributes + history). Hash-based keys for parallel loading. Pattern:
```
Hub_Customer              Link_Order_Customer         Sat_Customer
├─ hub_customer_hk (PK)  ├─ link_hk (PK)            ├─ hub_customer_hk (FK)
├─ customer_bk           ├─ hub_customer_hk (FK)     ├─ load_date
├─ load_date             ├─ hub_order_hk (FK)        ├─ record_source
├─ record_source         ├─ load_date               ├─ hash_diff
                         ├─ record_source            ├─ name, email, ...
```

### Star Schema vs Snowflake

```
Star Schema:                          Snowflake Schema:
  ┌──────────┐                          ┌──────────┐
  │dim_product│                         │dim_brand │
  └─────┬────┘                          └─────┬────┘
        │                                     │
  ┌─────┴────┐  ┌──────────┐          ┌──────┴─────┐  ┌──────────┐
  │fact_sales│──│dim_date  │          │dim_product │──│dim_date  │
  └─────┬────┘  └──────────┘          └──────┬─────┘  └──────────┘
        │                                     │
  ┌─────┴────┐                         ┌──────┴─────┐
  │dim_store │                         │ fact_sales │
  └──────────┘                         └──────┬─────┘
                                              │
  Star: denormalized dims                ┌────┴─────┐  ┌──────────┐
  Fewer JOINs, more storage              │dim_store │──│dim_region│
                                         └──────────┘  └──────────┘
                                        Snowflake: normalized dims
                                        More JOINs, less redundancy
```

### Slowly Changing Dimensions (SCD)

| Type | Strategy | History | Storage |
|------|----------|---------|---------|
| 0 | Retain original | None | Minimal |
| 1 | Overwrite | None | Minimal |
| 2 | Add new row (surrogate key + valid_from/valid_to + is_current) | Full | High |
| 3 | Add previous column (e.g., prev_address) | Limited (1 prior) | Medium |
| 4 | Mini-dimension (separate history table) | Full | Medium |
| 5 | Type 4 + Type 1 outrigger | Full + current | Medium |
| 6 | Type 1 + Type 2 + Type 3 combined | Full + current attrs | High |

**SCD Type 2 implementation**:
```sql
-- Close existing record
UPDATE dim_customer
SET valid_to = CURRENT_TIMESTAMP - INTERVAL '1 second',
    is_current = FALSE
WHERE customer_bk = 'C001' AND is_current = TRUE;

-- Insert new version
INSERT INTO dim_customer (customer_sk, customer_bk, name, city,
                          valid_from, valid_to, is_current)
VALUES (nextval('seq'), 'C001', 'John', 'New York',
        CURRENT_TIMESTAMP, '9999-12-31', TRUE);
```

### Fact Table Types

1. **Transactional**: one row per event (sale, click). Finest grain. Additive measures (revenue, quantity).
2. **Periodic snapshot**: one row per entity per time period (daily account balance). Semi-additive (balance is not additive across time).
3. **Accumulating snapshot**: one row per process instance (order lifecycle). Updates as process progresses. Multiple date FKs (order_date, ship_date, deliver_date).
4. **Factless fact**: no measures, just dimension keys (student enrollment = student_key + course_key + date_key).

---

## 4. Data Lakehouse

### Table Formats Comparison

| Feature | Delta Lake | Apache Iceberg | Apache Hudi |
|---------|-----------|----------------|-------------|
| Origin | Databricks | Netflix/Apple | Uber |
| ACID | Yes (OCC) | Yes (OCC/serializable) | Yes (MVCC) |
| Time Travel | Yes (version) | Yes (snapshot) | Yes (timeline) |
| Schema Evolution | Add/rename/drop cols | Full (add/drop/rename/reorder) | Add cols |
| Partition Evolution | Rewrite required | In-place (hidden partitioning) | Limited |
| Row-Level Updates | Merge | Position/equality deletes | Copy-on-write/MoR |
| Engine Support | Spark-centric | Multi-engine (Spark/Flink/Trino/Presto) | Spark/Flink |

### Apache Iceberg Deep Dive

**Metadata hierarchy**:
```
Catalog (e.g., Hive Metastore, REST, Nessie)
  └── Table Metadata (metadata.json)
        ├── current-snapshot-id: 5
        ├── schemas: [{...}]
        ├── partition-specs: [{...}]
        └── snapshots:
              ├── snapshot 5 → manifest-list-5.avro
              │     ├── manifest-1.avro → [data-file-A.parquet, data-file-B.parquet]
              │     └── manifest-2.avro → [data-file-C.parquet]
              └── snapshot 4 → manifest-list-4.avro (time travel target)
```

**Hidden partitioning**: partition by `month(ts)` without physical directory structure. Query engine auto-prunes via manifest statistics. Partition evolution: change from `month(ts)` to `day(ts)` without rewriting data — new writes use new spec, old data retains old spec, both coexist.

**Z-ordering**: linearize multi-dimensional data for locality. Maps N-dimensional space to 1D via Z-curve (Morton code). Interleave bits of each dimension:
```
Point (x=5, y=3):
  x = 101 (binary)
  y = 011 (binary)
  Z = 100111 (interleave: x0,y0,x1,y1,x2,y2)
```
Improves predicate pushdown for multi-column filters. `OPTIMIZE table ZORDER BY (col1, col2)`.

**Data skipping**: each Parquet file stores column min/max in manifest. Query `WHERE city = 'NYC'` skips files where `city_max < 'NYC'` or `city_min > 'NYC'`. Combined with bloom filters for high-cardinality columns.

### Delta Lake

**Transaction log (_delta_log/)**: JSON files (000...000.json, 000...001.json, ...) recording actions: AddFile, RemoveFile, SetTransaction, Metadata, Protocol. Every 10 commits: checkpoint Parquet file for fast log replay.

**Optimistic Concurrency Control**: writers read current snapshot, apply changes, attempt atomic commit. On conflict: retry with re-read. Conflict resolution: file-level (disjoint file sets = no conflict).

```sql
-- Delta Lake MERGE (upsert)
MERGE INTO target AS t
USING source AS s
ON t.id = s.id
WHEN MATCHED AND s.op = 'delete' THEN DELETE
WHEN MATCHED THEN UPDATE SET *
WHEN NOT MATCHED THEN INSERT *;

-- Time travel
SELECT * FROM table VERSION AS OF 5;          -- by version
SELECT * FROM table TIMESTAMP AS OF '2024-01-01';  -- by timestamp

-- Vacuum (clean up old files, respect retention)
VACUUM table RETAIN 168 HOURS;  -- 7 days default
```

---

## 5. Data Modeling

### Normalization Theory

**Functional dependency (FD)**: `X → Y` means X uniquely determines Y.

**Normal forms**:
- **1NF**: atomic values, no repeating groups
- **2NF**: 1NF + no partial dependencies (every non-key attribute depends on the whole key)
- **3NF**: 2NF + no transitive dependencies (`A → B → C` implies `A → C` is transitive; remove by extracting B→C)
- **BCNF**: for every FD `X → Y`, X is a superkey. Stricter than 3NF. Decomposition may lose dependency preservation.
- **4NF**: BCNF + no multi-valued dependencies (`A →→ B` independent of `A →→ C`)
- **5NF**: no join dependencies that aren't implied by candidate keys. Lossless decomposition to smallest possible tables.

**Armstrong's axioms** for FD inference:
1. Reflexivity: if `Y ⊆ X` then `X → Y`
2. Augmentation: if `X → Y` then `XZ → YZ`
3. Transitivity: if `X → Y` and `Y → Z` then `X → Z`

**Denormalization trade-offs**: read performance vs write complexity. Pre-join frequently accessed dimensions. Cost: `write_amplification = num_denormalized_copies`. Acceptable when `read_frequency >> write_frequency` and query latency is critical.

### Time-Series Data Modeling

**TimescaleDB hypertable**:
```sql
CREATE TABLE sensor_data (
    time        TIMESTAMPTZ NOT NULL,
    device_id   TEXT NOT NULL,
    temperature DOUBLE PRECISION,
    humidity    DOUBLE PRECISION
);

SELECT create_hypertable('sensor_data', 'time',
    chunk_time_interval => INTERVAL '1 day',
    partitioning_column => 'device_id',
    number_partitions => 4
);

-- Continuous aggregate (materialized rollup)
CREATE MATERIALIZED VIEW hourly_stats
WITH (timescaledb.continuous) AS
SELECT device_id,
       time_bucket('1 hour', time) AS bucket,
       AVG(temperature) AS avg_temp,
       MAX(temperature) AS max_temp,
       MIN(temperature) AS min_temp,
       COUNT(*) AS sample_count
FROM sensor_data
GROUP BY device_id, bucket
WITH NO DATA;

-- Refresh policy
SELECT add_continuous_aggregate_policy('hourly_stats',
    start_offset => INTERVAL '3 days',
    end_offset   => INTERVAL '1 hour',
    schedule_interval => INTERVAL '1 hour'
);

-- Compression (columnar for old data)
ALTER TABLE sensor_data SET (
    timescaledb.compress,
    timescaledb.compress_segmentby = 'device_id',
    timescaledb.compress_orderby = 'time DESC'
);
SELECT add_compression_policy('sensor_data', INTERVAL '7 days');

-- Retention
SELECT add_retention_policy('sensor_data', INTERVAL '365 days');
```

**InfluxDB data model**: measurement (table), tag set (indexed), field set (not indexed), timestamp. Line protocol: `measurement,tag1=v1,tag2=v2 field1=v1,field2=v2 timestamp`.

### Document Modeling (MongoDB)

**Embedding vs referencing**:
- Embed when: 1:1 or 1:few, data accessed together, atomicity needed
- Reference when: 1:many or many:many, independent access, document size > 16MB risk

**Schema design patterns**:
- **Bucket pattern**: group time-series into buckets (e.g., 1 doc = 1 hour of readings). Reduces document count, improves query performance.
- **Outlier pattern**: flag documents exceeding normal bounds, store overflow in linked docs.
- **Computed pattern**: store pre-computed aggregates, update on write.
- **Polymorphic pattern**: different shapes in same collection, discriminator field.

### Wide-Column (Cassandra)

**Data modeling by query**: design tables for specific queries (no JOINs). Partition key determines data distribution. Clustering key determines sort order within partition.

```cql
-- Partition: device_id, Clustering: time DESC
CREATE TABLE device_readings (
    device_id   TEXT,
    time        TIMESTAMP,
    temperature DOUBLE,
    humidity    DOUBLE,
    PRIMARY KEY ((device_id), time)
) WITH CLUSTERING ORDER BY (time DESC)
  AND compaction = {'class': 'TimeWindowCompactionStrategy',
                    'compaction_window_size': 1,
                    'compaction_window_unit': 'DAYS'};
```

**Anti-patterns**: unbounded partition growth (add time bucketing: `PRIMARY KEY ((device_id, date), time)`), too many tombstones from frequent deletes, secondary indexes on high-cardinality columns.

---

## 6. Analytics Engineering

### dbt (Data Build Tool) Deep Dive

**Model materialization types**:
- `view`: SQL view, always fresh, slow for complex queries
- `table`: physical table, rebuilt fully each run
- `incremental`: append/merge new data only, fast for large tables
- `ephemeral`: CTE inlined into downstream models, no database object

**Incremental model pattern**:
```sql
-- models/fact_orders.sql
{{
  config(
    materialized='incremental',
    unique_key='order_id',
    incremental_strategy='merge',
    on_schema_change='sync_all_columns',
    cluster_by=['order_date']
  )
}}

SELECT
    order_id,
    customer_id,
    order_date,
    amount,
    {{ dbt_utils.star(from=ref('stg_order_items'), except=['order_id']) }},
    CURRENT_TIMESTAMP AS _loaded_at
FROM {{ ref('stg_orders') }}
{% if is_incremental() %}
  WHERE updated_at > (SELECT MAX(updated_at) FROM {{ this }})
{% endif %}
```

**dbt tests**:
```yaml
# schema.yml
models:
  - name: fact_orders
    columns:
      - name: order_id
        tests:
          - unique
          - not_null
      - name: customer_id
        tests:
          - relationships:
              to: ref('dim_customers')
              field: customer_id
      - name: amount
        tests:
          - dbt_expectations.expect_column_values_to_be_between:
              min_value: 0
              max_value: 1000000
```

**dbt macros**:
```sql
-- macros/generate_surrogate_key.sql
{% macro generate_surrogate_key(field_list) %}
    {{ dbt_utils.generate_surrogate_key(field_list) }}
{% endmacro %}

-- macros/cents_to_dollars.sql
{% macro cents_to_dollars(column_name) %}
    ({{ column_name }} / 100.0)::DECIMAL(10,2)
{% endmacro %}
```

**dbt snapshots** (SCD Type 2 automation):
```sql
{% snapshot snap_customers %}
{{
  config(
    target_schema='snapshots',
    unique_key='customer_id',
    strategy='timestamp',
    updated_at='updated_at',
    invalidate_hard_deletes=True
  )
}}
SELECT * FROM {{ source('crm', 'customers') }}
{% endsnapshot %}
```

### Metrics Layer / Semantic Layer

Centralized metric definitions, decoupled from BI tools:
```yaml
# dbt metrics (semantic layer)
semantic_models:
  - name: orders
    defaults:
      agg_time_dimension: order_date
    entities:
      - name: order_id
        type: primary
      - name: customer_id
        type: foreign
    measures:
      - name: total_revenue
        agg: sum
        expr: amount
      - name: order_count
        agg: count
    dimensions:
      - name: order_date
        type: time
        time_granularity: day

metrics:
  - name: revenue_per_customer
    type: derived
    expr: total_revenue / order_count
```

### Data Mesh

Four principles (Zhamak Dehghani):
1. **Domain ownership**: data owned by domain teams, not central data team
2. **Data as product**: SLAs, documentation, discoverability, quality guarantees
3. **Self-serve platform**: infrastructure abstraction for domain teams
4. **Federated computational governance**: global standards, local execution

**Data contracts**:
```yaml
# data_contract.yml
dataContractSpecification: 0.9.3
id: orders-v2
info:
  title: Orders Data Product
  version: 2.0.0
  owner: order-team@company.com
  description: All customer orders
servers:
  production:
    type: snowflake
    account: abc123
    database: ANALYTICS
    schema: ORDERS
models:
  - name: orders
    type: table
    columns:
      - name: order_id
        type: string
        required: true
        unique: true
        pii: false
      - name: customer_email
        type: string
        required: true
        pii: true
        classification: email
quality:
  type: SodaCL
  specification:
    checks for orders:
      - row_count > 0
      - freshness(created_at) < 1h
```

---

## 7. Data Quality & Observability

### Great Expectations

```python
import great_expectations as gx

context = gx.get_context()
datasource = context.sources.add_pandas("my_ds")
data_asset = datasource.add_dataframe_asset("orders")

# Build expectation suite
suite = context.add_expectation_suite("orders_suite")
suite.add_expectation(
    gx.expectations.ExpectColumnValuesToNotBeNull(column="order_id")
)
suite.add_expectation(
    gx.expectations.ExpectColumnValuesToBeBetween(
        column="amount", min_value=0, max_value=1e6)
)
suite.add_expectation(
    gx.expectations.ExpectColumnDistinctValuesToBeInSet(
        column="status", value_set=["pending", "shipped", "delivered", "cancelled"])
)
suite.add_expectation(
    gx.expectations.ExpectTableRowCountToBeBetween(min_value=1000, max_value=1e8)
)

# Run validation
checkpoint = context.add_or_update_checkpoint(
    name="orders_checkpoint",
    validations=[{"batch_request": batch_request, "expectation_suite_name": "orders_suite"}]
)
result = checkpoint.run()
```

### Data Observability Pillars

1. **Freshness**: `time_since_last_update = NOW() - MAX(updated_at)`. Alert if > SLA threshold.
2. **Volume**: row count anomaly detection. `z_score = (current_count - mean) / std_dev`. Alert if `|z| > 3`.
3. **Schema**: detect column additions, removals, type changes. Hash schema: `schema_hash = MD5(sorted(column_name + column_type))`.
4. **Distribution**: statistical profile per column. KS-test for distribution shift: `D = sup|F_n(x) - F_ref(x)|`. Alert if p-value < 0.01.
5. **Lineage**: track upstream/downstream dependencies. Impact analysis: if source X fails, which dashboards break?

**Anomaly detection for data quality** (statistical approach):
```
For metric M measured at intervals:
  μ = rolling_mean(M, window=30d)
  σ = rolling_std(M, window=30d)

  Alert levels:
    Warning:  |M - μ| > 2σ
    Critical: |M - μ| > 3σ

  Seasonal adjustment (for daily patterns):
    M_adj = M - seasonal_component(day_of_week)
    Apply z-score to M_adj
```

### Data Cataloging

**DataHub** architecture: metadata store (MySQL/Postgres), search (Elasticsearch), graph (Neo4j/DGraph), stream processing (Kafka). Supports push-based ingestion (SDKs) and pull-based (connectors for dbt, Airflow, Spark, etc.).

**Key metadata types**: technical (schema, stats, lineage), operational (freshness, query logs, popularity), business (owners, descriptions, tags, glossary terms).

### SLAs/SLOs for Data

```yaml
data_sla:
  table: fact_orders
  freshness:
    max_delay: 2h          # data no older than 2h
    measurement: MAX(event_time) vs wall clock
  completeness:
    min_row_count: 10000    # daily minimum
    null_rate_max: 0.01     # <1% nulls per column
  accuracy:
    referential_integrity: 99.9%  # FK match rate
  availability:
    uptime: 99.5%           # query-able 99.5% of time
  escalation:
    warning: slack #data-alerts
    critical: pagerduty
```

---

## 8. Time Series

### Storage Engine Internals

**TSM (Time-Structured Merge Tree)** — InfluxDB:
```
Write path:
  Event → WAL (write-ahead log) → In-memory cache → Flush to TSM files

TSM file structure:
  ┌──────────────────────────────────────────┐
  │ Data Blocks (compressed, sorted by time) │
  │  Block 1: series_key + timestamps + vals │
  │  Block 2: ...                            │
  ├──────────────────────────────────────────┤
  │ Index (series_key → block offsets)       │
  ├──────────────────────────────────────────┤
  │ Footer (index offset, version)           │
  └──────────────────────────────────────────┘

Compaction: merge small TSM files → larger, remove tombstones
  Level 1: recent data, small files
  Level 2: merged from L1
  Level 3: fully compacted, optimal
```

### Compression Algorithms

**Gorilla compression** (Facebook, timestamps):
Delta-of-delta encoding for timestamps:
```
Timestamps:  1609459200, 1609459260, 1609459320, 1609459380
Deltas:      —,          60,         60,         60
Delta-of-delta: —,       —,          0,          0

Encoding (delta-of-delta):
  0      → '0' (1 bit)
  [-63, 64]    → '10' + value (9 bits)
  [-255, 256]  → '110' + value (12 bits)
  [-2047, 2048]→ '1110' + value (16 bits)
  else         → '1111' + full 32 bits

Typical: 60s intervals → most δδ = 0 → 1 bit per timestamp
```

**XOR compression** (Gorilla, float values):
```
Values: 72.5, 72.6, 72.4, 72.8
XOR with previous:
  v1 = 72.5 (stored fully, 64 bits)
  v2 XOR v1 = small number (few meaningful bits)

Encoding:
  XOR = 0         → '0' (1 bit, same value)
  XOR meaningful bits within previous window → '10' + value bits
  XOR new window  → '11' + leading zeros (5 bits) + meaningful bits length (6 bits) + value

Average: 1.37 bits per value (vs 64 bits uncompressed)
Compression ratio: ~47x for typical sensor data
```

**Delta encoding** for integers:
```
Values:  100, 103, 107, 104, 108
Deltas:  100, 3,   4,  -3,   4
Zigzag:  200, 6,   8,   5,   8   (zigzag: (n<<1)^(n>>63) maps negatives to positives)
Varint:  each delta uses 1 byte instead of 8 bytes
```

### Downsampling & Retention

**Multi-resolution storage**:
```
Raw data (1s interval):     retain 7 days
5-minute aggregates:        retain 30 days
1-hour aggregates:          retain 1 year
1-day aggregates:           retain forever

Storage savings:
  Raw: 86400 points/day/series
  5min: 288 points/day/series (300x reduction)
  1hr: 24 points/day/series (3600x reduction)
  1day: 1 point/day/series (86400x reduction)
```

**Continuous aggregates** (TimescaleDB):
```sql
-- Auto-refreshing materialized aggregate
CREATE MATERIALIZED VIEW daily_vehicle_stats
WITH (timescaledb.continuous) AS
SELECT
    vehicle_id,
    time_bucket('1 day', ts) AS day,
    AVG(speed) AS avg_speed,
    MAX(speed) AS max_speed,
    AVG(fuel_level) AS avg_fuel,
    COUNT(*) AS reading_count,
    -- Approximate percentiles
    approx_percentile(0.95, percentile_agg(speed)) AS p95_speed
FROM vehicle_telemetry
GROUP BY vehicle_id, day;

-- Gap filling with interpolation
SELECT
    time_bucket_gapfill('1 hour', ts) AS hour,
    device_id,
    locf(AVG(temperature)) AS temp_locf,           -- last observation carried forward
    interpolate(AVG(temperature)) AS temp_interp    -- linear interpolation
FROM sensor_data
WHERE ts BETWEEN '2024-01-01' AND '2024-01-02'
GROUP BY hour, device_id;
```

### Gap Filling Methods

- **LOCF (Last Observation Carried Forward)**: `f(t_gap) = f(t_prev)`. Simple, appropriate for slowly changing values.
- **Linear interpolation**: `f(t) = f(t1) + (f(t2) - f(t1)) * (t - t1) / (t2 - t1)`. Assumes linear change.
- **Spline interpolation**: cubic spline through known points. Smoother but can oscillate.
- **Null/sentinel**: explicitly mark gaps. Honest but breaks aggregations.

---

## 9. Visualization & Dashboards

### Grafana Deep Dive

**Panel types**: Time series, Stat, Gauge, Bar, Table, Heatmap, Geomap, Logs, Node graph, Flame graph, Candlestick.

**Variables (template variables)**:
```json
// Dashboard JSON provisioning
{
  "templating": {
    "list": [
      {
        "name": "vehicle",
        "type": "query",
        "query": "SELECT DISTINCT vehicle_id FROM vehicles WHERE active = true",
        "datasource": "PostgreSQL",
        "refresh": 2,  // on time range change
        "multi": true,
        "includeAll": true
      },
      {
        "name": "interval",
        "type": "interval",
        "options": [
          {"text": "1m", "value": "1m"},
          {"text": "5m", "value": "5m"},
          {"text": "1h", "value": "1h"}
        ]
      }
    ]
  }
}
```

**Alerting (unified alerting)**:
```yaml
# Provisioned alert rule
apiVersion: 1
groups:
  - orgId: 1
    name: fleet_alerts
    folder: Fleet Monitoring
    interval: 1m
    rules:
      - uid: vehicle-offline
        title: Vehicle Offline
        condition: C
        data:
          - refId: A
            datasource: PostgreSQL
            model:
              rawSql: |
                SELECT COUNT(*) as online_count
                FROM vehicle_telemetry
                WHERE ts > NOW() - INTERVAL '5 minutes'
                AND vehicle_id = '$vehicle'
          - refId: C
            datasource: __expr__
            model:
              type: threshold
              conditions:
                - evaluator:
                    type: lt
                    params: [1]
        for: 5m
        annotations:
          summary: "Vehicle {{ $labels.vehicle_id }} has been offline for 5+ minutes"
        labels:
          severity: warning
```

**Dashboard provisioning (as code)**:
```yaml
# provisioning/dashboards/fleet.yml
apiVersion: 1
providers:
  - name: Fleet
    folder: Fleet Monitoring
    type: file
    options:
      path: /var/lib/grafana/dashboards/fleet
      foldersFromFilesStructure: true
```

**Grafana + TimescaleDB query optimization**:
```sql
-- Use $__timeFilter() macro for time range
SELECT
    $__timeGroup(ts, $interval) AS time,
    vehicle_id,
    AVG(speed) AS avg_speed
FROM vehicle_telemetry
WHERE $__timeFilter(ts)
  AND vehicle_id IN ($vehicle)
GROUP BY time, vehicle_id
ORDER BY time;
```

### Dashboard Anti-Patterns

1. **Wall of numbers**: too many panels, no hierarchy. Fix: progressive disclosure (overview → detail).
2. **Rainbow dashboards**: random colors per metric. Fix: semantic color system (green=good, red=bad, yellow=warning).
3. **No context thresholds**: raw numbers without reference. Fix: add target lines, historical comparison.
4. **Missing time context**: no indication of data freshness. Fix: "last updated" timestamp, staleness alerts.
5. **Vanity metrics**: metrics that look good but drive no action. Fix: actionable metrics tied to SLOs.
6. **Query-per-panel**: N panels = N queries. Fix: shared queries (Grafana mixed datasource), pre-aggregation.

### Real-Time Dashboard Architecture

```
IoT Device → MQTT/Kafka → Stream Processor → TimescaleDB → Grafana
                                   │
                                   └──→ Redis (latest values) → WebSocket → Custom UI

Refresh strategies:
  - Polling: Grafana auto-refresh (min 5s). Simple, works at scale.
  - Streaming: Grafana Live (WebSocket). Sub-second, limited to simple panels.
  - Hybrid: poll aggregates (1m), stream alerts (instant).
```

---

## 10. Performance

### Query Optimization

**Predicate pushdown**: push WHERE clauses as close to storage as possible. Parquet: use row group statistics (min/max per column) to skip irrelevant row groups. Iceberg: use manifest-level statistics to skip entire files.

**Partition pruning**: `WHERE date = '2024-01-01'` reads only the `date=2024-01-01` partition. Cost reduction: `1/N` where N = number of partitions. Design partitions by most-filtered columns.

**Bloom filters**: probabilistic data structure for set membership. `P(false_positive) = (1 - e^(-kn/m))^k` where k = hash functions, n = elements, m = bits. Used in Parquet for high-cardinality column filtering. No false negatives.

**Columnar format internals (Parquet)**:
```
Parquet file:
┌────────────────────────────────────────────┐
│ Row Group 1 (e.g., 128MB)                 │
│  ┌─────────┐ ┌─────────┐ ┌─────────┐     │
│  │ Col A   │ │ Col B   │ │ Col C   │     │
│  │ Page 1  │ │ Page 1  │ │ Page 1  │     │
│  │ Page 2  │ │ Page 2  │ │ Page 2  │     │
│  │ (dict/  │ │ (plain/ │ │ (delta/ │     │
│  │  RLE)   │ │  dict)  │ │  RLE)   │     │
│  └─────────┘ └─────────┘ └─────────┘     │
├────────────────────────────────────────────┤
│ Row Group 2                               │
│  ...                                      │
├────────────────────────────────────────────┤
│ Footer                                    │
│  ├─ Schema                                │
│  ├─ Row group metadata                    │
│  │   ├─ Column chunk offsets              │
│  │   ├─ Column statistics (min/max/null)  │
│  │   └─ Encoding info                     │
│  └─ Key-value metadata                    │
└────────────────────────────────────────────┘

Column encodings:
  - Dictionary: map values to integers (low cardinality)
  - RLE (Run-Length): repeated values
  - Delta: sorted/sequential integers
  - Bit-packing: small integers in fewer bits

Projection pushdown: read only needed columns
  SELECT col_a, col_c → skip col_b entirely
  I/O savings: (1 - selected_cols/total_cols) * data_size
```

### Vectorized Execution

Process data in batches (vectors) of 1024-4096 values instead of row-at-a-time. Exploits CPU SIMD instructions (AVX2/AVX-512), L1/L2 cache locality, and branch prediction.

```
Row-at-a-time:                    Vectorized:
for each row:                     for each batch of 1024 rows:
  evaluate predicate                evaluate predicate (SIMD)
  if match: project                 batch project matches
  emit row                         emit batch

Performance: 10-100x speedup for analytical queries
Used by: DuckDB, ClickHouse, Velox (Meta), DataFusion (Apache Arrow)
```

### Materialized Views & Caching

**Materialized view refresh strategies**:
- **Full refresh**: `REFRESH MATERIALIZED VIEW mv`. Simple, expensive. O(full_data).
- **Incremental refresh**: only process changes since last refresh. Requires change tracking. O(delta).
- **Concurrent refresh**: `REFRESH MATERIALIZED VIEW CONCURRENTLY mv` (Postgres). No lock on reads during refresh, requires unique index.

**Caching layers**:
```
Query → Result cache (Redis/Memcached) → Materialized view → Base tables
         TTL: seconds                    Refresh: minutes    Source of truth

Cache invalidation strategies:
  - TTL-based: simple, eventual consistency
  - Event-driven: Kafka CDC triggers cache invalidation
  - Read-through: cache miss → query → populate cache

Cache key design: hash(query + parameters + user_context)
```

### Cost-Based Optimization (CBO)

```
CBO estimates cost of each plan alternative:
  Cost(plan) = Σ (CPU_cost + IO_cost + Network_cost) for each operator

Key statistics:
  - Table cardinality: |R|
  - Column cardinality (distinct values): V(R, A)
  - Selectivity: sel(A = v) ≈ 1/V(R, A) for uniform distribution
  - Histogram-based selectivity for skewed distributions

Join order optimization (NP-hard for N tables):
  - Dynamic programming: O(2^N) optimal for N ≤ 12
  - Greedy heuristics: O(N²) for large N
  - Genetic algorithms: PostgreSQL GEQO for N > geqo_threshold (default 12)

Join cost estimates:
  Nested loop: O(|R| × |S|)          — small tables, indexed inner
  Hash join:   O(|R| + |S|)          — equi-joins, sufficient memory
  Sort-merge:  O(|R|log|R| + |S|log|S|) — pre-sorted or merge-beneficial
```

---

## 11. Data Governance

### RBAC & Column-Level Security

```sql
-- Snowflake row access policy
CREATE ROW ACCESS POLICY region_policy AS (region VARCHAR)
RETURNS BOOLEAN ->
  CURRENT_ROLE() = 'ADMIN'
  OR region IN (SELECT allowed_region FROM user_region_access
                WHERE username = CURRENT_USER());

ALTER TABLE sales ADD ROW ACCESS POLICY region_policy ON (region);

-- Column-level masking
CREATE MASKING POLICY email_mask AS (val STRING)
RETURNS STRING ->
  CASE
    WHEN CURRENT_ROLE() IN ('ADMIN', 'DATA_ENGINEER') THEN val
    WHEN CURRENT_ROLE() = 'ANALYST' THEN REGEXP_REPLACE(val, '.+@', '***@')
    ELSE '***'
  END;

ALTER TABLE customers MODIFY COLUMN email SET MASKING POLICY email_mask;
```

### PII Handling Pipeline

```
Ingestion → Classification → Tokenization/Masking → Storage → Access Control
     │            │                   │                │            │
     │     ML-based PII         Vault/KMS           Column-      RBAC +
     │     detection           tokenization         level        audit log
     │     (Presidio)          (reversible)         encryption

PII classification categories:
  - Direct identifiers: name, email, SSN, passport
  - Quasi-identifiers: DOB, zip code, gender (k-anonymity risk)
  - Sensitive: medical, financial, biometric

Anonymization techniques:
  - k-anonymity: each record indistinguishable from k-1 others on quasi-identifiers
  - l-diversity: each equivalence class has l distinct sensitive values
  - t-closeness: distribution of sensitive values in class ≈ overall distribution
  - Differential privacy: ε-DP: P(output|D) ≤ e^ε × P(output|D') for neighboring D, D'
```

### GDPR/PDPO Compliance

**Right to erasure (GDPR Art. 17 / PDPO s.26)**:
```
DELETE pipeline:
1. Receive deletion request
2. Identify all data stores containing user data (lineage map)
3. Execute deletion across:
   - Transactional DB: DELETE WHERE user_id = ?
   - Data warehouse: UPDATE SET pii_columns = NULL (or DELETE + reprocess)
   - Data lake: rewrite Parquet files excluding user (expensive!)
   - Caches: invalidate
   - Backups: mark for exclusion on restore (flag-based)
   - ML models: retrain if memorization risk
4. Audit log: record deletion event (without PII)
5. Confirm within 30 days (GDPR) / 40 days (PDPO)

Soft-delete pattern for lakehouses:
  Delta Lake: DELETE FROM table WHERE user_id = ? → creates removal marker
  VACUUM after retention period physically removes data
```

### Audit Logging

```sql
-- Immutable audit log table
CREATE TABLE audit_log (
    log_id      BIGSERIAL PRIMARY KEY,
    event_time  TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    actor       TEXT NOT NULL,          -- who
    action      TEXT NOT NULL,          -- what (SELECT, UPDATE, DELETE, EXPORT)
    resource    TEXT NOT NULL,          -- which table/column
    query_hash  TEXT,                   -- hash of executed query
    row_count   INTEGER,               -- how many rows affected
    ip_address  INET,                  -- from where
    details     JSONB                  -- additional context
);

-- Postgres audit trigger
CREATE OR REPLACE FUNCTION audit_trigger()
RETURNS TRIGGER AS $$
BEGIN
    INSERT INTO audit_log (actor, action, resource, details)
    VALUES (
        current_user,
        TG_OP,
        TG_TABLE_NAME,
        jsonb_build_object(
            'old', row_to_json(OLD),
            'new', row_to_json(NEW)
        )
    );
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;
```

---

## 12. Modern Data Stack

### Reference Architecture

```
┌─────────────────────────────────────────────────────────────────────┐
│                        Modern Data Stack                           │
├────────────┬──────────────┬──────────────┬──────────────┬──────────┤
│  Ingest    │  Store       │  Transform   │  Serve       │  Observe │
├────────────┼──────────────┼──────────────┼──────────────┼──────────┤
│ Fivetran   │ Snowflake    │ dbt          │ Looker       │ Monte    │
│ Airbyte    │ BigQuery     │ Spark        │ Metabase     │  Carlo   │
│ Stitch     │ Redshift     │ Flink        │ Superset     │ Elem-    │
│ Debezium   │ Databricks   │              │ Grafana      │  entary  │
│ Meltano    │ ClickHouse   │              │ Sigma        │ Soda     │
│            │ DuckDB       │              │              │          │
├────────────┴──────────────┴──────────────┴──────────────┴──────────┤
│  Orchestrate: Airflow / Dagster / Prefect                         │
│  Catalog: DataHub / Atlan / OpenMetadata                          │
│  Governance: Unity Catalog / Apache Ranger / Privacera            │
└───────────────────────────────────────────────────────────────────┘
```

### Engine Comparison

| Engine | Architecture | Best For | Latency | Concurrency |
|--------|-------------|----------|---------|-------------|
| Snowflake | Shared-data, virtual warehouses | General analytics, ease of use | Seconds | High |
| BigQuery | Serverless, Dremel | Ad-hoc queries, ML integration | Seconds | Very high |
| Redshift | MPP, shared-nothing | AWS-native, predictable workloads | Seconds | Medium |
| ClickHouse | Column-oriented, MergeTree | Real-time analytics, high insert | Sub-second | High |
| DuckDB | In-process OLAP | Local analytics, CI testing, embedded | Milliseconds | Single-user |
| Databricks | Spark + Delta Lake + Unity Catalog | ML + analytics unified | Seconds-min | High |

### ClickHouse for Real-Time Analytics

```sql
-- MergeTree engine with TTL and materialized columns
CREATE TABLE events (
    event_id    UUID DEFAULT generateUUIDv4(),
    event_time  DateTime64(3) DEFAULT now64(3),
    user_id     UInt64,
    event_type  LowCardinality(String),  -- dictionary-encoded
    properties  String,                   -- JSON string
    -- Materialized columns (computed on insert)
    event_date  Date MATERIALIZED toDate(event_time),
    hour        UInt8 MATERIALIZED toHour(event_time)
) ENGINE = MergeTree()
PARTITION BY toYYYYMM(event_time)
ORDER BY (event_type, user_id, event_time)
TTL event_time + INTERVAL 90 DAY
SETTINGS index_granularity = 8192;

-- Materialized view for real-time aggregation
CREATE MATERIALIZED VIEW hourly_events_mv
ENGINE = SummingMergeTree()
PARTITION BY toYYYYMM(hour_start)
ORDER BY (event_type, hour_start)
AS SELECT
    event_type,
    toStartOfHour(event_time) AS hour_start,
    count() AS event_count,
    uniqHLL12(user_id) AS unique_users
FROM events
GROUP BY event_type, hour_start;
```

### Airbyte (Open-Source Ingestion)

```yaml
# Airbyte connection config (API)
{
  "sourceId": "postgres-source",
  "destinationId": "snowflake-dest",
  "syncCatalog": {
    "streams": [
      {
        "stream": {
          "name": "orders",
          "namespace": "public"
        },
        "config": {
          "syncMode": "incremental",         # vs full_refresh
          "cursorField": ["updated_at"],     # track changes
          "destinationSyncMode": "append_dedup",
          "primaryKey": [["order_id"]]
        }
      }
    ]
  },
  "schedule": {
    "scheduleType": "cron",
    "cronExpression": "0 */6 * * *"          # every 6 hours
  }
}
```

---

## 13. Applied to User's Stack

### MongoDB Aggregation Pipelines (Fleet Data)

```javascript
// Real-time fleet analytics pipeline
db.vehicle_telemetry.aggregate([
  // Stage 1: Filter recent data
  { $match: {
    timestamp: { $gte: new Date(Date.now() - 3600000) },
    vehicle_id: { $in: activeVehicles }
  }},

  // Stage 2: Bucket by 5-minute intervals
  { $group: {
    _id: {
      vehicle_id: "$vehicle_id",
      bucket: {
        $dateTrunc: { date: "$timestamp", unit: "minute", binSize: 5 }
      }
    },
    avg_speed: { $avg: "$speed" },
    max_speed: { $max: "$speed" },
    avg_fuel: { $avg: "$fuel_level" },
    positions: { $push: { lat: "$lat", lng: "$lng" } },
    reading_count: { $sum: 1 },
    // Approximate percentile (requires MongoDB 7.0+)
    p95_speed: { $percentile: { input: "$speed", p: [0.95], method: "approximate" } }
  }},

  // Stage 3: Compute derived metrics
  { $addFields: {
    distance_km: {
      $reduce: {
        input: { $range: [1, { $size: "$positions" }] },
        initialValue: 0,
        in: {
          $add: ["$$value", {
            $function: {
              body: function(p1, p2) {
                // Haversine formula
                const R = 6371;
                const dLat = (p2.lat - p1.lat) * Math.PI / 180;
                const dLon = (p2.lng - p1.lng) * Math.PI / 180;
                const a = Math.sin(dLat/2)**2 +
                  Math.cos(p1.lat * Math.PI/180) *
                  Math.cos(p2.lat * Math.PI/180) *
                  Math.sin(dLon/2)**2;
                return R * 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1-a));
              },
              args: [
                { $arrayElemAt: ["$positions", { $subtract: ["$$this", 1] }] },
                { $arrayElemAt: ["$positions", "$$this"] }
              ],
              lang: "js"
            }
          }]
        }
      }
    }
  }},

  // Stage 4: Alert detection
  { $addFields: {
    alerts: {
      $filter: {
        input: [
          { $cond: [{ $gt: ["$max_speed", 120] },
            { type: "OVERSPEED", value: "$max_speed" }, "$$REMOVE"] },
          { $cond: [{ $lt: ["$avg_fuel", 15] },
            { type: "LOW_FUEL", value: "$avg_fuel" }, "$$REMOVE"] },
          { $cond: [{ $lt: ["$reading_count", 5] },
            { type: "SIGNAL_LOSS", value: "$reading_count" }, "$$REMOVE"] }
        ],
        cond: { $ne: ["$$this", null] }
      }
    }
  }},

  // Stage 5: Output to collection (materialized view pattern)
  { $merge: {
    into: "vehicle_stats_5min",
    on: ["_id.vehicle_id", "_id.bucket"],
    whenMatched: "replace",
    whenNotMatched: "insert"
  }}
]);

// Index strategy for telemetry
db.vehicle_telemetry.createIndex(
  { vehicle_id: 1, timestamp: -1 },
  { expireAfterSeconds: 7776000 }  // 90-day TTL
);

// Compound index for geospatial + time queries
db.vehicle_telemetry.createIndex({
  "location": "2dsphere",
  "timestamp": -1,
  "vehicle_id": 1
});
```

### TimescaleDB Continuous Aggregates (Fleet)

```sql
-- Hypertable for vehicle telemetry
CREATE TABLE vehicle_telemetry (
    ts          TIMESTAMPTZ NOT NULL,
    vehicle_id  TEXT NOT NULL,
    speed       DOUBLE PRECISION,
    fuel_level  DOUBLE PRECISION,
    lat         DOUBLE PRECISION,
    lng         DOUBLE PRECISION,
    engine_rpm  INTEGER,
    obd_dtcs    TEXT[]
);

SELECT create_hypertable('vehicle_telemetry', 'ts',
    chunk_time_interval => INTERVAL '1 day');

-- Continuous aggregate: hourly vehicle summary
CREATE MATERIALIZED VIEW vehicle_hourly
WITH (timescaledb.continuous) AS
SELECT
    vehicle_id,
    time_bucket('1 hour', ts) AS hour,
    AVG(speed) AS avg_speed,
    MAX(speed) AS max_speed,
    AVG(fuel_level) AS avg_fuel,
    MIN(fuel_level) AS min_fuel,
    COUNT(*) AS readings,
    -- Fuel consumption estimate
    FIRST(fuel_level, ts) - LAST(fuel_level, ts) AS fuel_consumed,
    -- Distance (simplified: avg_speed * time)
    AVG(speed) * (1.0/3600) AS approx_distance_km
FROM vehicle_telemetry
GROUP BY vehicle_id, hour;

-- Real-time + continuous aggregate (TimescaleDB 2.7+)
-- Queries automatically combine materialized + raw recent data
ALTER MATERIALIZED VIEW vehicle_hourly SET (
    timescaledb.materialized_only = false  -- real-time aggregation
);

-- Compression for old data
ALTER TABLE vehicle_telemetry SET (
    timescaledb.compress,
    timescaledb.compress_segmentby = 'vehicle_id',
    timescaledb.compress_orderby = 'ts DESC'
);
SELECT add_compression_policy('vehicle_telemetry', INTERVAL '7 days');
SELECT add_retention_policy('vehicle_telemetry', INTERVAL '180 days');
```

### Grafana for Fleet Monitoring

```sql
-- Grafana dashboard query: live vehicle positions
SELECT
    ts AS time,
    vehicle_id,
    lat,
    lng,
    speed,
    fuel_level,
    CASE
        WHEN speed > 120 THEN 'overspeed'
        WHEN fuel_level < 15 THEN 'low_fuel'
        WHEN ts < NOW() - INTERVAL '10 minutes' THEN 'offline'
        ELSE 'normal'
    END AS status
FROM vehicle_telemetry
WHERE $__timeFilter(ts)
  AND vehicle_id IN ($vehicle)
ORDER BY ts DESC
LIMIT 1000;

-- Alert: vehicle offline detection
SELECT
    vehicle_id,
    MAX(ts) AS last_seen,
    EXTRACT(EPOCH FROM NOW() - MAX(ts)) AS seconds_since
FROM vehicle_telemetry
WHERE ts > NOW() - INTERVAL '1 hour'
GROUP BY vehicle_id
HAVING MAX(ts) < NOW() - INTERVAL '5 minutes';
```

### Node.js Data Pipeline

```javascript
// Lightweight ETL pipeline for fleet data
const { Transform, pipeline } = require('stream');
const { MongoClient } = require('mongodb');
const { Pool } = require('pg');

class DataPipeline {
  constructor() {
    this.mongo = new MongoClient(process.env.MONGO_URI);
    this.pg = new Pool({ connectionString: process.env.TIMESCALE_URI });
    this.redis = new Redis(process.env.REDIS_URI);
    this.batchSize = 1000;
    this.buffer = [];
  }

  // Extract from MongoDB change stream (real-time CDC)
  async startCDC() {
    const db = this.mongo.db('fleet');
    const collection = db.collection('vehicle_telemetry');

    // Resume from last checkpoint
    const resumeToken = await this.redis.get('cdc:resume_token');
    const options = resumeToken
      ? { resumeAfter: JSON.parse(resumeToken) }
      : { startAtOperationTime: new Timestamp(0, Date.now() / 1000) };

    const changeStream = collection.watch(
      [{ $match: { operationType: 'insert' } }],
      { ...options, fullDocument: 'updateLookup' }
    );

    changeStream.on('change', async (change) => {
      const doc = change.fullDocument;
      this.buffer.push(this.transform(doc));

      if (this.buffer.length >= this.batchSize) {
        await this.flush();
        // Checkpoint: save resume token
        await this.redis.set(
          'cdc:resume_token',
          JSON.stringify(change._id)
        );
      }
    });

    // Periodic flush for small batches
    setInterval(() => {
      if (this.buffer.length > 0) this.flush();
    }, 5000);
  }

  // Transform
  transform(doc) {
    return {
      ts: doc.timestamp,
      vehicle_id: doc.vehicle_id,
      speed: doc.speed ?? null,
      fuel_level: doc.fuel_level ?? null,
      lat: doc.location?.coordinates?.[1] ?? null,
      lng: doc.location?.coordinates?.[0] ?? null,
      engine_rpm: doc.engine_rpm ?? null,
      obd_dtcs: doc.dtcs ?? [],
    };
  }

  // Load to TimescaleDB (batch COPY for performance)
  async flush() {
    const batch = this.buffer.splice(0, this.batchSize);
    if (batch.length === 0) return;

    const client = await this.pg.connect();
    try {
      // Use multi-row INSERT with ON CONFLICT for idempotency
      const values = batch.map((r, i) => {
        const base = i * 8;
        return `($${base+1}, $${base+2}, $${base+3}, $${base+4}, ` +
               `$${base+5}, $${base+6}, $${base+7}, $${base+8})`;
      }).join(',');

      const params = batch.flatMap(r => [
        r.ts, r.vehicle_id, r.speed, r.fuel_level,
        r.lat, r.lng, r.engine_rpm, r.obd_dtcs
      ]);

      await client.query(`
        INSERT INTO vehicle_telemetry
          (ts, vehicle_id, speed, fuel_level, lat, lng, engine_rpm, obd_dtcs)
        VALUES ${values}
        ON CONFLICT DO NOTHING
      `, params);

      // Update Redis latest values for real-time dashboard
      const pipeline = this.redis.pipeline();
      for (const r of batch) {
        pipeline.hset(`vehicle:${r.vehicle_id}:latest`, {
          speed: r.speed,
          fuel: r.fuel_level,
          lat: r.lat,
          lng: r.lng,
          ts: r.ts.toISOString()
        });
        pipeline.expire(`vehicle:${r.vehicle_id}:latest`, 300);
      }
      await pipeline.exec();

      console.log(`Flushed ${batch.length} records to TimescaleDB + Redis`);
    } finally {
      client.release();
    }
  }
}
```

### Redis for Real-Time Analytics

```javascript
// Real-time fleet analytics with Redis
class FleetRealtimeAnalytics {
  constructor(redis) {
    this.redis = redis;
  }

  // Sliding window: vehicles active in last N minutes
  async trackActive(vehicleId) {
    const now = Date.now();
    await this.redis.zadd('fleet:active', now, vehicleId);
    // Remove entries older than 10 minutes
    await this.redis.zremrangebyscore('fleet:active', 0, now - 600000);
  }

  async getActiveCount() {
    const cutoff = Date.now() - 600000;
    return this.redis.zcount('fleet:active', cutoff, '+inf');
  }

  // HyperLogLog: unique vehicles seen per day
  async trackUniqueVehicle(vehicleId) {
    const day = new Date().toISOString().slice(0, 10);
    await this.redis.pfadd(`fleet:unique:${day}`, vehicleId);
  }

  async getUniqueCount(day) {
    return this.redis.pfcount(`fleet:unique:${day}`);
    // HLL error: ±0.81% standard error
  }

  // Sorted set: leaderboard (top speed, most distance)
  async updateTopSpeed(vehicleId, speed) {
    await this.redis.zadd('fleet:top_speed:today', speed, vehicleId);
  }

  // Time-series (Redis TimeSeries module)
  async recordMetric(vehicleId, metric, value) {
    const key = `ts:${vehicleId}:${metric}`;
    await this.redis.call('TS.ADD', key, '*', value,
      'RETENTION', 86400000,           // 24h retention
      'LABELS', 'vehicle', vehicleId, 'metric', metric,
      'DUPLICATE_POLICY', 'LAST'
    );
  }

  async getAggregation(vehicleId, metric, bucketMs = 300000) {
    return this.redis.call('TS.RANGE',
      `ts:${vehicleId}:${metric}`,
      Date.now() - 3600000, '+',       // last hour
      'AGGREGATION', 'avg', bucketMs   // 5-min buckets
    );
  }

  // Pub/Sub for real-time alerts
  async publishAlert(alert) {
    await this.redis.publish('fleet:alerts', JSON.stringify(alert));
  }

  // Geo: find vehicles near a point
  async updatePosition(vehicleId, lng, lat) {
    await this.redis.geoadd('fleet:positions', lng, lat, vehicleId);
  }

  async findNearby(lng, lat, radiusKm) {
    return this.redis.geosearch('fleet:positions',
      'FROMLONLAT', lng, lat,
      'BYRADIUS', radiusKm, 'km',
      'WITHCOORD', 'WITHDIST',
      'COUNT', 50, 'ASC'
    );
  }
}
```

---

## Quick Reference: Architecture Decision Matrix

| Scenario | Recommended Stack | Why |
|----------|------------------|-----|
| < 10GB, single user analytics | DuckDB + dbt + Metabase | Zero infra, fast |
| 10-100GB, team analytics | Postgres/TimescaleDB + dbt + Grafana | Self-hosted, cost-effective |
| 100GB-10TB, cloud-native | Snowflake/BQ + Airbyte + dbt + Looker | Managed, scalable |
| Real-time + analytics | Kafka + Flink + ClickHouse + Grafana | Sub-second latency |
| IoT/Fleet telemetry | MQTT + Kafka + TimescaleDB + Grafana | Time-series optimized |
| ML + analytics unified | Databricks (Spark + Delta + MLflow) | One platform |
| Data mesh / multi-team | Iceberg + dbt + DataHub + Airflow | Decentralized governance |

## Key Formulas

```
Throughput = BatchSize / (ProcessingTime + SchedulingOverhead)
Latency = IngestionTime + ProcessingTime + QueryTime
Storage_efficiency = RawSize / CompressedSize (Parquet: 5-10x, Gorilla: 12-47x)
Bloom_FP_rate = (1 - e^(-kn/m))^k
HLL_error = 1.04 / sqrt(2^precision)  (precision=14 → ±0.81%)
Partition_count = data_size / target_partition_size (128MB-1GB optimal for Parquet)
Watermark_lag = max_event_time - max_allowed_lateness
CDC_lag = replication_lag + connector_processing + kafka_commit
SLA_uptime = 1 - (downtime_minutes / total_minutes)
Data_freshness = NOW() - MAX(event_time_in_target)
```
