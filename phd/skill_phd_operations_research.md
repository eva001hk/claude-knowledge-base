---
name: Top 10 University PhD-Level Operations Research Knowledge
description: Top 10 uni PhD — linear/integer programming, optimization, vehicle routing, scheduling, inventory, queuing theory, simulation, stochastic programming, network flows
type: feedback
---

# Top 10 University PhD-Level Operations Research Knowledge Base

**Curriculum internalized from:** MIT, Stanford, Georgia Tech, Cornell, University of Michigan, CMU, Columbia, Berkeley, Princeton, Northwestern

## How to Apply
When answering operations research questions:
- Use precise mathematical formulations with decision variables, objective, and constraints
- Provide complexity analysis (P, NP-hard, approximation ratios)
- Cite specific algorithms with pseudocode-level detail
- Connect theory to practical fleet/logistics/scheduling applications
- Flag computational tractability and recommend appropriate solution methods
- Safety first — validate model assumptions before trusting outputs

---

## 1. Linear Programming

### 1.1 Standard Form and Geometry

**Standard form:** min c^T x subject to Ax = b, x >= 0, where A is m x n, rank(A) = m.

**Fundamental theorem of LP:** If the feasible region is non-empty and bounded, an optimal solution exists at a vertex (basic feasible solution, BFS). A BFS corresponds to selecting m linearly independent columns of A (basis B) such that x_B = B^{-1}b >= 0, x_N = 0.

Number of BFS: at most C(n,m) = n! / (m!(n-m)!). The feasible region is a convex polyhedron (intersection of half-spaces). Vertices = extreme points = BFS.

### 1.2 Simplex Method

**Core idea:** Walk along edges of the polyhedron from vertex to vertex, improving the objective at each step.

**Algorithm:**
1. Start with a BFS (basis B, non-basis N)
2. Compute reduced costs: c_bar_j = c_j - c_B^T B^{-1} A_j for all j in N
3. If all c_bar_j >= 0, current solution is optimal (optimality condition)
4. Select entering variable: j* = argmin{c_bar_j : j in N} (Dantzig's rule) or any j with c_bar_j < 0
5. Compute direction: d = B^{-1} A_{j*}
6. If d <= 0, problem is unbounded
7. Minimum ratio test: theta* = min{(B^{-1}b)_i / d_i : d_i > 0} — determines leaving variable
8. Pivot: update basis, repeat

**Degeneracy:** When (B^{-1}b)_i = 0 for some basic variable. Causes theta* = 0 (no improvement), potential cycling. Solutions: Bland's rule (smallest index), lexicographic rule, perturbation method.

**Bland's Rule:** Among eligible entering variables, choose smallest index. Among eligible leaving variables, choose smallest index. Guarantees finite termination.

**Cycling example (Beale's):** Extremely rare in practice but theoretically possible without anti-cycling rules.

**Complexity:** Simplex is not polynomial in worst case (Klee-Minty cube: 2^n iterations on n-dimensional cube). But excellent in practice — typically O(m) to O(3m) iterations.

### 1.3 Revised Simplex Method

Store and update B^{-1} rather than the full tableau. At each iteration:
1. Solve B^T pi = c_B for dual variables (pi)
2. Price out: c_bar_j = c_j - pi^T A_j
3. Solve Bd = A_{j*} for the direction
4. Ratio test and pivot

**Eta-matrix update:** B_{new}^{-1} = E * B_{old}^{-1} where E is an elementary matrix differing from identity in one column. Periodically refactorize B to control numerical errors (LU factorization).

Memory: O(m^2) vs O(mn) for full tableau. Critical for large-scale LPs.

### 1.4 Interior Point Methods

**Karmarkar's Algorithm (1984):** Polynomial-time. Works in the interior of the feasible region, not on vertices. Projective scaling method.

**Barrier (Log-Barrier) Method:** Solve min c^T x - mu * sum(ln(x_j)) subject to Ax = b. As mu -> 0, solution approaches optimum. The logarithmic barrier keeps x > 0.

**Central path:** The set of solutions parameterized by mu > 0. As mu decreases, the central path converges to the optimal vertex.

**Primal-dual interior point method (most practical):**
KKT system at each iteration:
- Ax = b (primal feasibility)
- A^T y + s = c (dual feasibility)
- X S e = mu e (complementarity, relaxed)

Newton step on this system. Complexity: O(n^{3.5} L) where L = input bit length.

**Practical comparison:** Interior point beats simplex on very large, sparse problems. Simplex better for warm-starting (re-optimization after small changes). Modern solvers (Gurobi, CPLEX) use both.

### 1.5 Duality Theory

**Primal:** min c^T x, s.t. Ax = b, x >= 0
**Dual:** max b^T y, s.t. A^T y <= c (equivalently A^T y + s = c, s >= 0)

**Weak Duality Theorem:** For any primal feasible x and dual feasible (y, s): c^T x >= b^T y. The duality gap c^T x - b^T y >= 0.

**Strong Duality Theorem:** If primal has an optimal solution, dual has an optimal solution, and their objective values are equal. c^T x* = b^T y*.

**Complementary Slackness:** At optimality: x_j * s_j = 0 for all j. Either a variable is zero or its corresponding dual constraint is tight. This is the bridge between primal and dual solutions.

**Proof sketch of strong duality:** The final simplex tableau provides both primal and dual optimal solutions. y* = c_B^T B^{-1}.

### 1.6 Sensitivity Analysis

**Shadow price (marginal value):** y_i* = partial(z*) / partial(b_i). The rate of change of optimal objective per unit increase in RHS of constraint i. Valid within a range where the basis remains optimal.

**Reduced cost:** c_bar_j = c_j - c_B^T B^{-1} A_j. For non-basic variables: the amount c_j must decrease before x_j enters the basis.

**RHS ranging:** For constraint i, find range [b_i^-, b_i^+] where current basis remains optimal. Requires B^{-1}b >= 0 after perturbation.

**Objective coefficient ranging:** For basic variable x_k, find range [c_k^-, c_k^+] where current basis remains optimal. Requires all reduced costs remain non-negative.

**Parametric programming:** Solve min (c + theta d)^T x or with b + theta f. Trace optimal solution as theta varies. Basis changes at breakpoints — piecewise linear optimal value function.

### 1.7 Special LP Structures

**Transportation problem:** min sum_{ij} c_{ij} x_{ij}, s.t. sum_j x_{ij} = s_i (supply), sum_i x_{ij} = d_j (demand). TU constraint matrix — LP relaxation gives integer solution. Solved by transportation simplex (stepping stone method). O(m^3) for m sources.

**Assignment problem:** Special case with s_i = d_j = 1. Solved by Hungarian algorithm in O(n^3).

---

## 2. Integer Programming

### 2.1 Problem Formulation

**Mixed Integer Program (MIP):** min c^T x + h^T y, s.t. Ax + Gy <= b, x in Z^p, y >= 0.

**Pure Integer Program (IP):** All variables integer.

**Binary (0-1) IP:** x_j in {0, 1}. Extremely common — selection, assignment, sequencing.

**Common formulation techniques:**
- **Big-M:** If y = 1 then ax <= b: ax <= b + M(1-y). Choose M tight!
- **Indicator constraints:** Link binary to continuous. If y=0 then x=0: x <= My.
- **SOS1/SOS2:** Special ordered sets for piecewise linear functions.
- **Logical constraints:** OR: y1 + y2 >= 1. XOR: y1 + y2 = 1. Implication: y1 <= y2.

### 2.2 LP Relaxation and Bounds

**LP relaxation:** Drop integrality constraints. Provides a lower bound (for minimization). The gap between LP relaxation and IP optimal is the integrality gap.

**Integrality gap ratio:** z_IP / z_LP. For some problems this is bounded (e.g., vertex cover <= 2 * LP), for others unbounded.

**Total Unimodularity (TU):** Matrix A is TU if every square submatrix has determinant in {-1, 0, 1}. If A is TU and b is integer, then LP relaxation automatically gives integer solution. Network matrices are TU — so shortest path, max flow, min cost flow, assignment all have integer LP solutions.

**Sufficient conditions for TU:** Each entry is 0, +1, or -1. Each column has at most two non-zero entries. Rows can be partitioned into two sets such that if a column has two same-sign non-zeros, they're in different sets, and if opposite-sign, in the same set.

### 2.3 Branch and Bound

**Algorithm:**
1. Solve LP relaxation at root node
2. If solution is integer, done
3. Select fractional variable x_j = f (branching variable)
4. Create two subproblems: x_j <= floor(f) and x_j >= ceil(f)
5. Solve LP relaxation of each subproblem
6. Prune node if: (a) LP infeasible, (b) LP bound >= best known integer solution (incumbent), (c) LP solution is integer (update incumbent)
7. Select next node to explore (node selection strategy)

**Branching strategies:**
- Most fractional: x_j closest to 0.5
- Most infeasible: maximum min(f, 1-f)
- Strong branching: actually solve both children LPs, pick variable giving best bound improvement. Expensive but effective.
- Reliability branching: strong branching with caching
- Pseudocost branching: estimate from historical branching data

**Node selection:**
- Best-first (best bound): explore node with best LP bound. Best for proving optimality.
- Depth-first: memory-efficient, finds feasible solutions quickly. Can get stuck in poor subtrees.
- Best-estimate: combines bound and estimate of integer solution quality.
- Diving: depth-first with rounding heuristics.

**Complexity:** Worst case exponential (2^n nodes). But modern solvers handle millions of variables with good formulations.

### 2.4 Cutting Planes

**Idea:** Add linear inequalities (cuts) that are valid for the integer hull but cut off the fractional LP solution.

**Gomory fractional cuts:** From optimal simplex tableau row: sum_j (f_{ij}) x_j >= f_{i0}, where f values are fractional parts. Guaranteed to cut off current LP solution. Finite algorithm (in theory).

**Gomory mixed-integer cuts:** For MIP. Stronger than fractional cuts. Disjunctive argument.

**Knapsack cover cuts:** For sum a_j x_j <= b with x binary. A cover C is a subset where sum_{j in C} a_j > b. Cover inequality: sum_{j in C} x_j <= |C| - 1. Lifted cover inequalities are stronger.

**Chvatal-Gomory procedure:** Any valid inequality for IP can be derived by finite rounds of CG cuts. The CG rank of a facet measures how many rounds needed.

**Other important cuts:**
- **Clique cuts:** From conflict graph
- **Flow cover cuts:** For fixed-charge network problems
- **MIR (mixed integer rounding):** Generalization of Gomory MIC
- **Split cuts:** From disjunction pi^T x <= pi_0 OR pi^T x >= pi_0 + 1
- **Lift-and-project (Balas):** Systematic generation from disjunctions

### 2.5 Branch and Cut

Combine branch and bound with cutting plane generation at each node. The standard framework in modern MIP solvers.

**Algorithm:**
1. At each node, solve LP relaxation
2. Generate violated cuts (separation problem)
3. Add cuts, re-solve LP
4. Repeat cut generation until no more violated cuts found or diminishing returns
5. Branch if solution still fractional

**Cut management:** Cuts can make LP large. Age out inactive cuts. Pool management. Parallel cut generation.

### 2.6 Branch and Price (Column Generation)

For problems with exponentially many variables. The LP relaxation has too many columns to enumerate.

**Decomposition:** Master problem (restricted) + pricing subproblem.

**Master problem:** min sum_k c_k lambda_k, s.t. sum_k A_k lambda_k = b, lambda_k >= 0. Only a subset of columns present.

**Pricing subproblem:** Given dual variables pi from master, find column with most negative reduced cost: min (c_k - pi^T A_k). If no negative reduced cost column exists, current master solution is optimal for full LP.

**Applications:** Cutting stock (Gilmore-Gomory), vehicle routing, crew scheduling, graph coloring.

**Branch and price:** Column generation at each B&B node. Branching must be compatible with pricing structure (branch on original variables or Ryan-Foster branching for set partitioning).

### 2.7 Lagrangian Relaxation

**Idea:** Relax "complicating" constraints into the objective with multipliers.

**Lagrangian dual:** L(lambda) = min{c^T x + lambda^T(Ax - b) : x in X} where X captures "easy" constraints. L(lambda) <= z* for all lambda >= 0.

**Lagrangian dual problem:** max_{lambda >= 0} L(lambda). Provides the tightest lower bound obtainable by relaxing those constraints.

**Key theorem:** The Lagrangian dual bound equals the LP relaxation bound when X is a polyhedron (no integrality). When X includes integrality, the Lagrangian bound can be strictly better than LP relaxation.

**Subgradient optimization:** Update lambda^{k+1} = max(0, lambda^k + t_k * (Ax^k - b)). Step size t_k = alpha_k * (z_UB - L(lambda^k)) / ||Ax^k - b||^2. Decrease alpha_k when no improvement (e.g., halve every 30 iterations without improvement). Converges but slowly.

**Applications:** TSP (relax subtour elimination, solve 1-tree), facility location (relax assignment, solve knapsack per facility), scheduling (relax machine capacity).

---

## 3. Network Optimization

### 3.1 Shortest Path

**Dijkstra's Algorithm:** Single-source, non-negative weights. Greedy: always expand closest unvisited node.
- With binary heap: O((V + E) log V)
- With Fibonacci heap: O(V log V + E)
- Correctness: greedy choice property — shortest path to closest unfinished node cannot be improved

**Bellman-Ford:** Handles negative weights (not negative cycles). Relax all edges V-1 times. O(VE). Detect negative cycle: if any edge can still be relaxed after V-1 passes.

**A* Algorithm:** Dijkstra + heuristic h(v) estimating distance to target. f(v) = g(v) + h(v). Optimal if h is admissible (never overestimates) and consistent (h(u) <= c(u,v) + h(v)). For Euclidean graphs, h = straight-line distance.

**Floyd-Warshall:** All-pairs shortest path. DP: d_k(i,j) = min(d_{k-1}(i,j), d_{k-1}(i,k) + d_{k-1}(k,j)). O(V^3). Space O(V^2). Handles negative weights. Detect negative cycle: d(i,i) < 0.

**Johnson's Algorithm:** All-pairs with sparse graphs. Reweight using Bellman-Ford + Dijkstra from each source. O(V^2 log V + VE).

**Label-setting vs label-correcting:** Dijkstra is label-setting (each node finalized once). Bellman-Ford is label-correcting (labels may be updated multiple times).

### 3.2 Maximum Flow

**Max-flow min-cut theorem (Ford & Fulkerson, 1956):** The maximum flow from s to t equals the minimum capacity of an s-t cut.

**Ford-Fulkerson method:** Find augmenting path in residual graph, push flow along it. With BFS (Edmonds-Karp): O(VE^2). With arbitrary path selection and integer capacities: O(E * max_flow) — may not terminate with irrational capacities.

**Edmonds-Karp:** BFS for shortest augmenting path. O(VE^2). Each edge becomes critical at most V/2 times.

**Dinic's Algorithm:** Layered graph + blocking flow. O(V^2 E). For unit-capacity networks: O(E sqrt(V)).

**Push-Relabel (Goldberg-Tarjan):** Maintain preflow (excess at nodes). Push excess toward sink, relabel nodes when stuck.
- Generic: O(V^2 E)
- FIFO: O(V^3)
- Highest-label: O(V^2 sqrt(E)) — fastest in practice

**Applications:** bipartite matching, network connectivity, project selection, image segmentation, baseball elimination.

### 3.3 Minimum Cost Flow

**Problem:** min sum c_{ij} x_{ij}, s.t. flow conservation at each node, 0 <= x_{ij} <= u_{ij}.

**Network simplex:** Simplex specialized for network structure. Basis = spanning tree. Entering arc has most negative reduced cost. Leaving arc determined by cycle. O(VE log V log(VC)) with appropriate pivoting.

**Successive shortest paths:** Send flow along shortest path (by cost) in residual network. O(V * SP) where SP = shortest path computation.

**Cost scaling:** Scale costs, find approximately optimal flow, refine. O(V^3 log(VC)).

**Relationship:** Shortest path, max flow, assignment, transportation are all special cases of min cost flow.

### 3.4 Matching

**Bipartite matching:** Find maximum cardinality matching.
- **Hungarian Algorithm (Kuhn-Munkres):** For weighted bipartite matching (assignment problem). O(n^3). Maintains dual variables (potentials) and augments along shortest augmenting paths.
- **Hopcroft-Karp:** For unweighted bipartite matching. O(E sqrt(V)).

**General matching (non-bipartite):** Edmonds' blossom algorithm. O(V^3) or O(V^{1/2} E) with micali-vazirani.

**Assignment problem:** min sum c_{ij} x_{ij}, s.t. each row and column sum = 1, x_{ij} in {0,1}. Solved by Hungarian in O(n^3). LP relaxation gives integer solution (TU matrix).

---

## 4. Vehicle Routing Problem (VRP)

### 4.1 Traveling Salesman Problem (TSP)

**Formulation (Miller-Tucker-Zemlin):**
min sum_{ij} c_{ij} x_{ij}
s.t. sum_j x_{ij} = 1 for all i (leave each city once)
sum_i x_{ij} = 1 for all j (enter each city once)
u_i - u_j + n*x_{ij} <= n-1 for 2 <= i != j <= n (subtour elimination)
x_{ij} in {0,1}

**Dantzig-Fulkerson-Johnson (DFJ) formulation:** Exponentially many subtour elimination constraints: sum_{i in S, j in S} x_{ij} <= |S| - 1 for all S subset V, 2 <= |S| <= n-2. Stronger LP relaxation than MTZ. Solved by branch-and-cut with lazy constraint generation.

**Exact methods:**
- Branch and bound with assignment relaxation (drop subtour constraints)
- Branch and cut (Concorde solver — solved instances with 85,900 cities)
- Dynamic programming (Held-Karp): O(2^n * n^2), optimal for n <= 25

**Held-Karp bound:** Solve 1-tree relaxation with Lagrangian multipliers on degree constraints. Typically within 1% of optimal. Best known polynomial-time lower bound.

**Construction heuristics:**
- Nearest neighbor: Start at a city, always go to closest unvisited. O(n^2). Typically 20-25% above optimal.
- Nearest insertion: Insert city closest to partial tour. O(n^2). ~15% above optimal.
- Christofides algorithm: MST + min-weight perfect matching on odd-degree vertices + shortcutting. Guaranteed 3/2 approximation. Best known polynomial approximation ratio for metric TSP.

**Improvement heuristics:**
- 2-opt: Remove 2 edges, reconnect in the only other possible way. O(n^2) per pass. Repeat until no improving move.
- 3-opt: Remove 3 edges, reconnect (8 possible ways). O(n^3) per pass. Higher quality.
- Or-opt: Move sequences of 1, 2, or 3 consecutive cities to another position. Faster than 3-opt.
- Lin-Kernighan (LK): Variable-depth search. Sequence of 2-opt-like moves with backtracking. State-of-the-art for large instances. LKH implementation finds near-optimal solutions for instances with millions of cities.

### 4.2 Capacitated VRP (CVRP)

**Problem:** n customers, each with demand d_i. Homogeneous fleet of vehicles with capacity Q at a single depot. Minimize total distance.

**Formulation:**
min sum_{ij} c_{ij} x_{ij}
s.t. Each customer visited exactly once
Vehicle leaves and returns to depot
sum_{i in route} d_i <= Q for each route
Subtour elimination

**Lower bounds:** LP relaxation of set partitioning formulation. Column = feasible route. Solved by column generation (pricing = shortest path with resource constraints, SPPRC).

**Exact methods:** Branch-and-cut-and-price. State of art solves instances up to ~300 customers.

**Heuristics:**
- Clarke-Wright savings: Start with n routes (depot-i-depot). Merge routes with largest saving s_{ij} = c_{0i} + c_{0j} - c_{ij}. O(n^2 log n).
- Sweep algorithm: Sort customers by angle from depot, assign to routes by sweeping.

### 4.3 VRP with Time Windows (VRPTW)

Each customer i has a time window [a_i, b_i]. Vehicle must arrive by b_i (can wait if early). Service time s_i.

**Feasibility constraint:** a_i <= t_i <= b_i where t_i is arrival time. If vehicle arrives early, it waits: t_i = max(a_i, t_{prev} + s_{prev} + travel_time).

**Exact:** Branch-and-price where pricing subproblem is ESPPRC (elementary shortest path with resource constraints — time and capacity). NP-hard pricing subproblem. Relaxations: allow cycles (SPPRC in pseudo-polynomial time), ng-routes.

**Solomon benchmarks:** Standard test instances. Classified by customer distribution (clustered C, random R, mixed RC) and time window width (type 1: tight, type 2: wide). Best known solutions available online.

### 4.4 Pickup and Delivery (PDPTW)

Each request has origin (pickup) and destination (delivery). Precedence: pickup before delivery. Same vehicle serves both. Pairing constraints + time windows + capacity.

**Additional constraints:** For each request k: pickup i_k visited before delivery j_k, both by same vehicle. Load never exceeds Q, never drops below 0.

**Complexity:** Harder than VRPTW. Exact methods limited to ~50-100 requests.

### 4.5 Dynamic and Stochastic VRP

**Dynamic VRP:** Requests arrive over time. Must decide in real-time. Degree of dynamism = |dynamic requests| / |total requests|.

**Strategies:** Periodic re-optimization, insertion heuristics for new requests, waiting strategies (anticipate future requests), request buffering.

**Stochastic VRP:** Customer demands or presence uncertain. Known probability distributions.
- Stochastic customers (each present with probability p_i): Plan a priori tour, skip absent customers.
- Stochastic demands: Plan routes, but may need to return to depot for refill. Recourse actions.

**Solution:** Two-stage stochastic programming. First stage: plan routes. Second stage: recourse (return to depot, skip customers).

### 4.6 Metaheuristics for VRP

**Genetic Algorithm (GA):**
- Encoding: Permutation of customers (giant tour), split into routes
- Crossover: Order crossover (OX), partially matched crossover (PMX), edge assembly crossover (EAX)
- Mutation: Swap, inversion, insertion
- Selection: Tournament, roulette wheel
- Population management: elitism, diversity measures

**Simulated Annealing (SA):**
- Accept worse solutions with probability exp(-delta/T)
- Cooling schedule: geometric T_{k+1} = alpha * T_k (alpha ~ 0.95-0.999), logarithmic, adaptive
- Neighborhood: 2-opt, or-opt, relocate, exchange, cross-exchange
- Reheating: periodically increase T to escape local optima

**Tabu Search (TS):**
- Maintain tabu list of recent moves (forbid reversal)
- Tabu tenure: fixed or dynamic (reactive tabu search)
- Aspiration criteria: accept tabu move if it improves best known solution
- Neighborhoods: CROSS (exchange tails of two routes), Or-opt, GENI (generalized insertion)
- Adaptive memory: long-term memory for intensification (search near best solutions) and diversification (explore unvisited regions)

**Ant Colony Optimization (ACO):**
- Probability of edge (i,j): proportional to tau_{ij}^alpha * eta_{ij}^beta where tau = pheromone, eta = 1/distance
- Pheromone update: tau_{ij} = (1-rho)*tau_{ij} + sum_k delta_tau_k (deposit by ants using edge)
- MAX-MIN Ant System: bound pheromone values to prevent stagnation
- Elitist strategy: best ant deposits extra pheromone

**Adaptive Large Neighborhood Search (ALNS):** State-of-the-art for VRP.
- Destroy operators: random removal, worst removal (remove high-cost customers), Shaw removal (remove similar customers), historical knowledge removal
- Repair operators: greedy insertion, regret insertion (insert customer whose cost increases most if delayed), random insertion
- Adaptive selection: track operator scores, adjust probabilities using roulette wheel
- Accept: simulated annealing criterion

### 4.7 Multi-Depot and Heterogeneous Fleet

**Multi-depot:** Multiple depots, each vehicle returns to its origin depot. Assignment of customers to depots + routing within each depot.

**Heterogeneous fleet:** Different vehicle types with different capacities, costs, speed. Fleet composition (how many of each type) may be a decision.

---

## 5. Scheduling

### 5.1 Notation and Classification

**Graham notation:** alpha | beta | gamma
- alpha: machine environment (1, Pm, Qm, Rm, Fm, Jm, Om)
- beta: job characteristics (prec, r_j, pmtn, d_j, batch, ...)
- gamma: objective (C_max, sum C_j, sum w_j C_j, L_max, sum T_j, sum w_j T_j, sum U_j)

**Machine environments:**
- 1: single machine
- Pm: m identical parallel machines
- Qm: m uniform parallel machines (different speeds)
- Rm: m unrelated parallel machines
- Fm: flow shop (m machines in series, all jobs same order)
- Jm: job shop (m machines, each job has its own route)
- Om: open shop (m machines, order flexible)

### 5.2 Single Machine Problems

**1 || sum C_j:** SPT (Shortest Processing Time) rule is optimal. Sort jobs by p_j ascending. O(n log n). Proof: pairwise interchange argument.

**1 || sum w_j C_j:** WSPT (Weighted SPT) rule. Sort by p_j/w_j ascending (Smith's rule). O(n log n).

**1 | prec | sum w_j C_j:** NP-hard. Solved by B&B with preemptive relaxation bound.

**1 || L_max (L_max = max(C_j - d_j)):** EDD (Earliest Due Date) rule is optimal. Sort by d_j ascending.

**1 || sum T_j (T_j = max(0, C_j - d_j)):** NP-hard. Pseudo-polynomial DP: O(n * sum p_j). In practice, solved by B&B with EDD-based bounds.

**1 || sum U_j (U_j = 1 if C_j > d_j, 0 otherwise):** Minimize number of tardy jobs. Moore-Hodgson algorithm: process in EDD order, when a job is late, remove the longest job from the scheduled set. O(n log n).

**1 | r_j | C_max:** Trivially C_max = max(r_j) + sum p_j (if non-preemptive, sort by r_j).

**1 | r_j, pmtn | sum C_j:** SRPT (Shortest Remaining Processing Time). Preempt current job if new arrival has shorter remaining time.

### 5.3 Parallel Machine Scheduling

**Pm || C_max:** NP-hard (even for m=2, it's the partition problem). LPT (Longest Processing Time first) rule: 4/3 - 1/(3m) approximation ratio.

**P2 || C_max:** Equivalent to PARTITION. Pseudo-polynomial DP.

**Pm || C_max with preemption (pmtn):** McNaughton's algorithm. C_max = max(max p_j, sum p_j / m). Wrap-around assignment. O(n).

### 5.4 Flow Shop Scheduling

**F2 || C_max:** Johnson's algorithm (1954). Partition jobs into two sets: U = {j : p_{j1} <= p_{j2}} and V = {j : p_{j1} > p_{j2}}. Schedule U first in SPT of p_{j1}, then V in LPT of p_{j2}. O(n log n). Optimal.

**Fm || C_max (m >= 3):** NP-hard. Solved by:
- B&B with machine-based or job-based lower bounds
- NEH heuristic: sort jobs by total processing time (descending), insert each job in the position that minimizes partial makespan. O(n^2 m). Excellent performance.
- Metaheuristics: iterated greedy, genetic algorithms

**Permutation flow shop:** Same job sequence on all machines. Optimal for m=2, not necessarily for m >= 3 but commonly assumed.

### 5.5 Job Shop Scheduling

**Jm || C_max:** One of the hardest combinatorial optimization problems. Famous 10x10 instance (ft10) by Fisher & Thompson (1963) took 23 years to solve optimally.

**Disjunctive graph model:** Conjunctive arcs (job precedences) + disjunctive arcs (machine sequencing — choose direction). Solution = select one direction for each disjunctive pair. C_max = longest path in resulting directed graph.

**Lower bounds:** Machine-based (1 | r_j | C_max for each machine), job-based, LP relaxation.

**Solution methods:**
- Shifting bottleneck: solve single-machine subproblems, schedule bottleneck machine first, iterate
- Tabu search (Nowicki & Smutnicki): critical path based neighborhoods, extremely effective
- Constraint programming: CP solvers (e.g., CP-SAT by Google) competitive with MIP for scheduling

### 5.6 Resource-Constrained Project Scheduling (RCPSP)

**Problem:** Activities with precedence constraints, multiple renewable resources, each activity requires certain resource units during execution. Minimize makespan.

**Formulation:** Generalization of job shop (job shop = RCPSP with unit resource requirements and chain precedences).

**Complexity:** NP-hard (even with one resource).

**Solution methods:**
- Priority rule heuristics: schedule activities in priority order (earliest start, latest finish, most successors, greatest resource demand). Serial/parallel schedule generation scheme.
- B&B with temporal and resource-based bounds
- Metaheuristics: GA with serial SGS decoder, SA with shift neighborhoods

### 5.7 Crew Scheduling (Airline)

**Crew pairing:** Find minimum cost set of pairings (sequences of flights starting and ending at crew base) that cover all flights. Set partitioning formulation: min sum c_j x_j, s.t. sum_{j: flight i in pairing j} x_j = 1 for all flights, x_j in {0,1}. Millions of possible pairings — solved by column generation.

**Crew rostering:** Assign pairings to individual crew members over a month. Must respect regulations (max flying hours, minimum rest, days off). Set partitioning with side constraints.

**Pricing subproblem:** Shortest path on time-space network with resource constraints (flying time, duty time, overnight rest). Solved by DP on acyclic networks.

---

## 6. Inventory Management

### 6.1 Economic Order Quantity (EOQ)

**Assumptions:** Constant demand rate D, fixed order cost K, holding cost h per unit per time, no shortages.

**Total cost:** TC(Q) = K*D/Q + h*Q/2. First term: ordering cost. Second term: holding cost.

**Optimal order quantity:** Q* = sqrt(2KD/h). Derivation: set dTC/dQ = 0.

**Optimal cycle time:** T* = Q*/D = sqrt(2K/(hD)).

**Total cost at optimum:** TC* = sqrt(2KDh). Equal split between ordering and holding costs.

**Sensitivity:** TC(Q)/TC(Q*) = (1/2)(Q*/Q + Q/Q*). If Q is off by factor 2, cost increases only 25%. EOQ is robust.

**Extensions:**
- Quantity discounts: compare TC at each price break
- Finite production rate: EPQ. Q* = sqrt(2KD/(h(1-D/P))) where P = production rate
- Planned shortages: include backorder cost b. Q* = sqrt(2KD/h * (h+b)/b)

### 6.2 Newsvendor Problem

**Single period, stochastic demand.** Order Q units before demand D realized. Overage cost c_o (leftover), underage cost c_u (unmet demand).

**Critical ratio:** Q* = F^{-1}(c_u / (c_u + c_o)) where F is demand CDF.

**For normal demand D ~ N(mu, sigma^2):** Q* = mu + z * sigma where z = Phi^{-1}(c_u/(c_u+c_o)).

**Profit:** E[Profit] = (p-c)*mu - (p-c)*sigma*L(z) where L(z) = phi(z) - z*(1-Phi(z)) is the standard loss function.

**Multi-product newsvendor with budget constraint:** Lagrangian relaxation on budget. Each product has modified critical ratio accounting for shadow price of capital.

### 6.3 Multi-Period Inventory Policies

**(s, Q) Policy (Continuous Review, Fixed Order Quantity):**
When inventory position drops to s, order Q units.
- Reorder point: s = mu_L + z * sigma_L (mean demand during lead time + safety stock)
- Q typically set by EOQ

**(s, S) Policy (Continuous Review, Order-Up-To):**
When inventory position drops to or below s, order up to S.
Optimal for fixed + variable ordering cost under certain conditions.

**(R, S) Policy (Periodic Review, Order-Up-To):**
Every R periods, order up to S.
S = mu_{R+L} + z * sigma_{R+L}. Must cover demand over review period + lead time.

**(R, s, S) Policy (Periodic Review, (s,S)):**
Every R periods, if inventory position <= s, order up to S.

### 6.4 Safety Stock and Service Level

**Type 1 service level (alpha, cycle service level):** P(no stockout in a cycle) = P(D_L <= s) = alpha. s = mu_L + z_alpha * sigma_L.

**Type 2 service level (beta, fill rate):** Expected fraction of demand met from stock. beta = 1 - E[shortage per cycle] / Q = 1 - sigma_L * L(z) / Q. Solve for z iteratively.

**Safety stock:** SS = z * sigma_L = z * sigma_D * sqrt(L) (if demand is iid across periods and lead time is constant).

**With stochastic lead time:** sigma_L = sqrt(L * sigma_D^2 + mu_D^2 * sigma_L^2). Demand variability and lead time variability compound.

### 6.5 Multi-Echelon Inventory

**Serial system (Clark-Scarf, 1960):** Warehouse -> retailer. Decompose into single-stage problems using echelon stock (= own stock + all downstream stock). Echelon base-stock policies are optimal.

**Distribution system (one warehouse, N retailers):** Balance stock between retailers. METRIC model for spare parts.

**Bullwhip effect:** Demand variability amplifies upstream. Causes: demand signal processing, order batching, price fluctuations, rationing/shortage gaming. Mitigation: information sharing (POS data), VMI, EDLP, allocation policies.

### 6.6 ABC Analysis and Demand Forecasting

**ABC classification:** A items (top 20% by value, ~80% of revenue), B items (next 30%, ~15%), C items (remaining 50%, ~5%). Different policies: A = tight control, frequent review. C = simple rules, large safety stock.

**Forecasting methods:**
- Moving average: F_{t+1} = (1/N) sum_{i=0}^{N-1} D_{t-i}
- Exponential smoothing: F_{t+1} = alpha*D_t + (1-alpha)*F_t. alpha in [0,1]. Equivalent to infinite weighted moving average.
- Holt's (trend): level + trend components
- Holt-Winters (seasonality): level + trend + seasonal
- Croston's method: for intermittent demand. Separate exponential smoothing on demand size and inter-arrival time.

---

## 7. Queuing Theory

### 7.1 Kendall Notation

A/S/c/K/N/D: Arrival process / Service time distribution / Number of servers / System capacity / Population size / Discipline.
Common: M (Markov/exponential), D (deterministic), G (general), Ek (Erlang-k).

### 7.2 Little's Law

**L = lambda * W.** Mean number in system = arrival rate * mean time in system.

Also: L_q = lambda * W_q (queue only). And L_s = lambda * W_s = lambda * E[S] (service only).

Remarkably general: applies to any stable system regardless of arrival process, service distribution, number of servers, or discipline. Only requires steady state (stability: lambda < mu*c for c-server system).

### 7.3 M/M/1 Queue

Arrival rate lambda, service rate mu. Utilization rho = lambda/mu < 1 (stability condition).

**Steady-state probabilities:** P_n = (1-rho) * rho^n for n = 0, 1, 2, ...

**Performance measures:**
- L = rho / (1-rho) (mean number in system)
- L_q = rho^2 / (1-rho) (mean number in queue)
- W = 1 / (mu - lambda) (mean time in system)
- W_q = rho / (mu - lambda) (mean wait in queue)
- P(wait > t) = rho * exp(-(mu - lambda) * t)

**Key insight:** As rho -> 1, all measures blow up. At rho = 0.9, L = 9. At rho = 0.99, L = 99. Non-linear relationship between utilization and congestion.

### 7.4 M/M/c Queue

c servers, each with rate mu. rho = lambda / (c * mu) < 1.

**Erlang C formula (probability of waiting):**
P(wait > 0) = C(c, a) = [a^c/c! * 1/(1-rho)] / [sum_{k=0}^{c-1} a^k/k! + a^c/c! * 1/(1-rho)]
where a = lambda/mu (offered load).

**Performance:**
- L_q = C(c,a) * rho / (1-rho)
- W_q = L_q / lambda
- W = W_q + 1/mu

**Erlang B formula (M/M/c/c, loss system, no queue):**
P(loss) = B(c, a) = (a^c/c!) / sum_{k=0}^{c} a^k/k!
Used for telephone trunk sizing. PASTA: Poisson Arrivals See Time Averages.

### 7.5 M/G/1 Queue

General service time distribution with mean E[S] = 1/mu and second moment E[S^2]. rho = lambda * E[S].

**Pollaczek-Khinchine (P-K) formula:**
L_q = lambda^2 * E[S^2] / (2(1-rho)) = rho^2 * (1 + C_s^2) / (2(1-rho))
where C_s = sigma_S / E[S] is the coefficient of variation of service time.

**Key insight:** Variance of service matters! Higher variance -> more congestion. M/D/1 (deterministic service, C_s=0) has half the queue of M/M/1 (C_s=1).

**P-K mean value formula:** W_q = lambda*E[S^2] / (2(1-rho)). W = W_q + E[S].

**Residual life interpretation:** W_q = lambda * E[S^2]/2 (expected remaining service of customer being served, seen by a random arrival) / (1-rho) (correction for multiple waiters).

### 7.6 Jackson Networks

**Open Jackson network:** Multiple interconnected queues. External arrivals (Poisson), exponential service, Markovian routing. Traffic equations: lambda_j = a_j + sum_i lambda_i * r_{ij} where a_j = external arrival rate, r_{ij} = routing probability.

**Product-form solution:** P(n_1, n_2, ..., n_J) = product_{j=1}^J P_j(n_j). Each queue behaves as if independent M/M/c_j! Analyze each queue separately.

**Burke's theorem:** Departure process from M/M/c in steady state is Poisson with rate lambda. This is why product form works.

### 7.7 BCMP Theorem

Generalization of Jackson networks. Four types of service centers with product-form solutions:
1. FCFS with exponential service (M/M/c)
2. LCFS preemptive resume with general service
3. Processor sharing with general service
4. Infinite server with general service

Allows multiple customer classes with class-dependent routing. Product form holds.

### 7.8 Mean Value Analysis (MVA)

For closed queuing networks (fixed population N). Iterative algorithm:
1. W_j(N) = E[S_j] * (1 + L_j(N-1)) (mean time at station j with N customers)
2. lambda(N) = N / (sum_j V_j * W_j(N)) (throughput via Little's Law)
3. L_j(N) = lambda(N) * V_j * W_j(N) (mean queue length)

Start with L_j(0) = 0, iterate up to desired N. Exact for product-form networks. O(J*N).

### 7.9 Applications

**Server capacity planning:** Model web servers as M/G/1 or M/M/c. Target W_q < SLA threshold. Solve for minimum c.

**Call center staffing:** Erlang C for inbound calls. Square-root staffing rule: c = a + beta * sqrt(a) where beta depends on target service level. Handles non-stationary arrival rates via SIPP (stationary independent period-by-period).

**Fleet dispatch:** Vehicles as servers. Travel time = service time. Spatial queuing: Hypercube model for emergency services (ambulances, police).

---

## 8. Simulation

### 8.1 Discrete Event Simulation (DES)

**Components:** Entities, resources, events, state variables, event calendar (priority queue by time).

**Algorithm:**
1. Initialize: set clock = 0, schedule initial events, initialize state
2. Advance clock to next event time
3. Process event: update state, collect statistics, schedule future events
4. Repeat until termination condition

**Event list management:** Binary heap for O(log n) insert/delete-min. Calendar queue for O(1) amortized. Splay tree for adaptive.

**Time advance:** Next-event (standard). Fixed-increment (for continuous-time models).

### 8.2 Monte Carlo Methods

**Basic idea:** Estimate E[g(X)] = integral g(x)f(x)dx by sample mean (1/n) sum g(X_i). By CLT, error ~ sigma/sqrt(n). Doubling accuracy requires 4x samples.

**Applications:** Option pricing, reliability analysis, integral estimation, risk assessment.

**Confidence interval:** x_bar +/- z_{alpha/2} * s / sqrt(n). For 95%: z = 1.96.

### 8.3 Random Variate Generation

**Inverse transform:** If U ~ Uniform(0,1), then X = F^{-1}(U) has CDF F. Works for any distribution with invertible CDF. Exponential: X = -ln(U)/lambda. Geometric, Weibull, etc.

**Acceptance-Rejection:** To generate from f(x), use envelope g(x) >= f(x)/c. Generate Y from g, accept with probability f(Y)/(c*g(Y)). Efficiency = 1/c. For normal: use double exponential envelope.

**Box-Muller (Normal):** Z_1 = sqrt(-2 ln U_1) cos(2 pi U_2), Z_2 = sqrt(-2 ln U_1) sin(2 pi U_2). Both are independent standard normals.

**Composition:** Mixture distributions. Generate component index, then generate from that component.

**Special distributions:**
- Poisson: Count exponential inter-arrivals until sum exceeds 1. For large lambda, use normal approximation + correction.
- Binomial: n Bernoulli trials, or BTPE algorithm for large n.
- Gamma: Marsaglia-Tsang method. Sum of exponentials for integer shape.

### 8.4 Variance Reduction Techniques

Goal: reduce estimator variance without increasing sample size, thus improving efficiency.

**Antithetic Variates:** Use U and 1-U to generate paired samples. If g is monotone, Cov(g(U), g(1-U)) < 0, reducing variance. Variance reduction: up to ~75% for smooth monotone functions.

**Control Variates:** If Y is correlated with known-mean variable C, use Y_cv = Y - b*(C - E[C]) where b = Cov(Y,C)/Var(C). Variance reduction proportional to correlation^2.

**Importance Sampling:** Change probability measure: E_f[g(X)] = E_h[g(X)*f(X)/h(X)]. Choose h to reduce variance. Optimal: h*(x) proportional to |g(x)|*f(x). Critical for rare event simulation. Bad choice of h can increase variance dramatically.

**Stratified Sampling:** Partition sample space into strata, sample from each. Variance reduction when stratum means differ. Proportional allocation or optimal allocation (more samples in high-variance strata).

**Common Random Numbers (CRN):** For comparing systems A vs B, use same random numbers for both. Induces positive correlation, reduces Var(Y_A - Y_B).

**Conditional Monte Carlo:** E[Y] = E[E[Y|Z]]. If E[Y|Z] can be computed analytically, use it instead. Always reduces variance (by law of total variance).

### 8.5 Output Analysis

**Terminating simulation:** Run n independent replications. Estimate mean and CI from replication averages. Independence ensures standard CI formulas apply.

**Steady-state simulation:** Single long run. Challenges:
- **Warm-up period:** Initial bias due to empty-system start. Welch's method: average across replications, plot, identify when transient behavior ends, delete initial observations.
- **Autocorrelation:** Successive observations not independent. Solutions:
  - Batch means: divide run into batches of size b, use batch means as approximately independent observations. Choose b large enough for negligible autocorrelation.
  - Regenerative method: identify regeneration points (e.g., empty system), use tours between regenerations as iid observations.
  - Standardized time series: spectral methods.

### 8.6 Input Modeling

**Distribution fitting:**
1. Collect data, compute summary statistics
2. Hypothesize family (histogram shape, physical considerations)
3. Estimate parameters (MLE, method of moments)
4. Goodness-of-fit test: Chi-squared, Kolmogorov-Smirnov, Anderson-Darling
5. P-P plot, Q-Q plot for visual assessment

**Process modeling:** Non-stationary Poisson process (NSPP) for time-varying arrivals. Piecewise-constant rate function. Thinning method for generation.

---

## 9. Stochastic Programming

### 9.1 Two-Stage Recourse Models

**Formulation:**
min c^T x + E_xi[Q(x, xi)]
s.t. Ax = b, x >= 0
where Q(x, xi) = min{q^T y : Wy = h(xi) - T(xi)x, y >= 0}

First stage: decide x before uncertainty xi is realized.
Second stage: after observing xi, take recourse action y at cost q^T y.

**Properties:**
- Q(x, xi) is convex in x for fixed xi (since it's the value function of an LP parameterized by RHS)
- E[Q(x, xi)] is convex in x (expectation preserves convexity)
- Overall problem is convex — but evaluating the expectation is hard

### 9.2 Scenario-Based Formulation

Discretize xi into scenarios s = 1, ..., S with probabilities p_s:
min c^T x + sum_s p_s q^T y_s
s.t. Ax = b
T_s x + W y_s = h_s for all s
x >= 0, y_s >= 0 for all s

This is a large LP with special structure (linking first-stage variables). Size grows linearly with S.

### 9.3 L-Shaped Method (Benders Decomposition)

Exploit structure: fix x, solve S independent second-stage problems.

**Algorithm:**
1. Solve master problem (relaxation of first stage)
2. For each scenario s, solve second-stage LP. Get optimal dual pi_s.
3. Add optimality cut: theta >= sum_s p_s * pi_s^T (h_s - T_s x) (or disaggregated: theta_s >= pi_s^T(h_s - T_s x))
4. Add feasibility cuts if second stage infeasible for some scenario
5. Re-solve master, repeat until convergence

**Convergence:** Finite (finitely many extreme points of dual polyhedra generate finitely many cuts).

**Multi-cut vs single-cut:** Multi-cut (one theta_s per scenario) converges faster but larger master. Trade-off depends on |S|.

### 9.4 Sample Average Approximation (SAA)

When distribution is continuous or has too many scenarios:
1. Sample N scenarios from distribution
2. Solve deterministic equivalent with N scenarios
3. Repeat M times with different samples
4. Statistical bounds on optimality gap

**SAA theorem:** As N -> infinity, SAA optimal value converges to true optimal value (w.p.1). Rate: O(1/sqrt(N)) for the gap.

**Practical guidance:** Start with small N, increase until solution stabilizes. Use variance reduction. Validate with out-of-sample scenarios.

### 9.5 Chance Constraints

**Individual chance constraint:** P(a_i(xi)^T x <= b_i(xi)) >= 1 - epsilon_i.

**For normal distribution:** If a^T x ~ N(mu(x), sigma^2(x)), then: mu(x) + z_{1-epsilon} * sigma(x) <= b. If sigma depends on x, this is a second-order cone constraint (tractable).

**Joint chance constraint:** P(A(xi)x <= b(xi)) >= 1 - epsilon. Much harder. Conservative Bonferroni: split epsilon across individual constraints.

**CVaR approximation:** Replace chance constraint with CVaR constraint. CVaR_{1-epsilon}[g(x,xi)] <= 0 implies P(g(x,xi) <= 0) >= 1-epsilon. Conservative but convex.

### 9.6 Robust Optimization

**Soyster (1973):** Worst-case over box uncertainty. Very conservative. min c^T x, s.t. Ax <= b for all A in uncertainty set U. If U = {A : |a_{ij} - a_{ij}^0| <= a_hat_{ij}}, equivalent to: sum_j a_{ij}^0 x_j + sum_j a_hat_{ij} |x_j| <= b_i.

**Ben-Tal & Nemirovski:** Ellipsoidal uncertainty. Leads to SOCP (second-order cone program). Less conservative than Soyster.

**Bertsimas & Sim (2004):** Budget of uncertainty Gamma_i. At most Gamma_i coefficients deviate simultaneously in constraint i. Controls conservatism. LP tractable:
sum_j a_{ij}^0 x_j + max_{S: |S|=Gamma_i} sum_{j in S} a_hat_{ij} |x_j| <= b_i.
The inner max has a closed-form dual, yielding an LP.

**Distributionally Robust Optimization (DRO):**
min_x max_{P in ambiguity_set} E_P[f(x, xi)]
Ambiguity set defined by moment constraints (mean, covariance) or Wasserstein ball around empirical distribution. Often reduces to SDP or SOCP.

---

## 10. Dynamic Programming

### 10.1 Bellman Equation

**Principle of optimality:** An optimal policy has the property that, whatever the initial state and decision, the remaining decisions must constitute an optimal policy for the resulting state.

**Finite horizon:** V_t(s) = min_{a in A(s)} {c_t(s,a) + E[V_{t+1}(s') | s, a]}. Terminal condition: V_T(s) = c_T(s).

**Infinite horizon (discounted):** V(s) = min_{a in A(s)} {c(s,a) + gamma * E[V(s') | s, a]}, gamma in [0,1).

**Infinite horizon (average cost):** g + h(s) = min_{a} {c(s,a) + E[h(s') | s, a]} where g = long-run average cost per period.

### 10.2 Solution Methods

**Value Iteration:** V_{k+1}(s) = min_a {c(s,a) + gamma * sum_{s'} P(s'|s,a) V_k(s')} for all s. Converges: ||V_{k+1} - V*|| <= gamma ||V_k - V*||. Geometric convergence rate gamma.

**Policy Iteration:**
1. Policy evaluation: solve V^pi(s) = c(s,pi(s)) + gamma * sum_{s'} P(s'|s,pi(s)) V^pi(s') (linear system, |S| equations)
2. Policy improvement: pi_{new}(s) = argmin_a {c(s,a) + gamma * sum_{s'} P(s'|s,a) V^pi(s')}
3. If pi_{new} = pi, stop (optimal). Else repeat.

Converges in finitely many iterations (finite number of deterministic policies). Each iteration solves |S| x |S| linear system. Faster convergence than VI but each iteration more expensive.

**Modified policy iteration:** Truncated policy evaluation — do only k steps of value iteration instead of solving the linear system exactly. Interpolates between VI (k=1) and PI (k=infinity).

### 10.3 Curse of Dimensionality

State space grows exponentially with number of state variables. If each of d state variables takes m values, |S| = m^d.

**Example:** Inventory with 100 products, each with 100 possible levels: |S| = 100^100. Intractable.

**Mitigation strategies:**
- State aggregation: group similar states
- Approximate dynamic programming (ADP)
- Function approximation: V(s) ~ V_hat(s; theta) with parameterized function
- Simulation-based methods: don't enumerate all states, sample trajectories
- Decomposition: exploit problem structure

### 10.4 Approximate Dynamic Programming (ADP)

**Lookup table with aggregation:** Group states, use same value for all states in a group.

**Linear function approximation:** V(s) ~ theta^T phi(s) where phi(s) = feature vector. Update theta by temporal difference (TD) learning, LSTD (least squares TD), or gradient methods.

**Temporal Difference (TD(0)):** theta <- theta + alpha * [c + gamma*V(s'; theta) - V(s; theta)] * grad_theta V(s; theta).

**Q-learning (model-free):** Q(s,a) <- Q(s,a) + alpha * [c + gamma * min_{a'} Q(s',a') - Q(s,a)]. Converges to optimal Q-function under appropriate step-size schedule and exploration.

**Connection to reinforcement learning:** ADP = RL applied to operations. Same algorithms (Q-learning, policy gradient, actor-critic) but typically with known transition model.

### 10.5 Classical DP Applications

**Shortest path:** V(s) = min_{(s,s') in E} {c(s,s') + V(s')}. Bellman-Ford = value iteration on shortest path DP.

**Knapsack:** V(j, W) = max(V(j-1, W), v_j + V(j-1, W-w_j)). O(nW) pseudo-polynomial.

**Resource allocation:** Allocate B units among n activities. V_j(b) = max_{0<=x<=b} {r_j(x) + V_{j+1}(b-x)}.

**Optimal stopping:** At each period, stop (get reward g(s)) or continue (pay cost c, transition to next state). V(s) = max(g(s), -c + gamma*E[V(s')]). Threshold policies often optimal (stop when state exceeds threshold).

**Inventory (stochastic):** V_t(x) = min_{q>=0} {K*1_{q>0} + c*q + E[h*max(0, x+q-D) + p*max(0, D-x-q) + gamma*V_{t+1}(max(0, x+q-D))]}. (s,S) policy optimal when K > 0 (Scarf 1960).

---

## 11. Metaheuristics

### 11.1 Genetic Algorithms (GA)

**Components:**
- **Encoding:** Binary string, permutation, real-valued vector, or problem-specific
- **Fitness function:** Objective value (possibly transformed for selection pressure)
- **Selection:** Tournament (pick k random, select best), roulette wheel (probability proportional to fitness), rank-based
- **Crossover:** Single-point, two-point, uniform (binary). OX, PMX, CX (permutations). SBX, BLX-alpha (real-valued)
- **Mutation:** Bit flip (binary), swap/insert/invert (permutation), Gaussian perturbation (real)

**Order Crossover (OX) for permutations:**
1. Select random substring from parent 1
2. Copy to child in same positions
3. Fill remaining positions with elements from parent 2 in order (wrapping around), skipping those already placed

**Population management:**
- Elitism: preserve best k individuals
- Steady-state vs generational
- Diversity maintenance: crowding, fitness sharing, niching

**Parameters:** Population size (50-200 typical), crossover rate (0.6-0.9), mutation rate (1/n for binary, low), generations (100-10000).

**Schema theorem (Holland):** Short, low-order, above-average schemata receive exponentially increasing representation. Building block hypothesis: good solutions built from good sub-solutions.

### 11.2 Simulated Annealing (SA)

**Algorithm:**
1. Start with initial solution s, temperature T_0
2. Generate neighbor s' from N(s)
3. delta = f(s') - f(s)
4. If delta < 0, accept (improvement)
5. If delta >= 0, accept with probability exp(-delta/T) (Metropolis criterion)
6. Update temperature: T_{k+1} = alpha * T_k
7. Repeat until frozen

**Theoretical guarantee:** With logarithmic cooling schedule T_k = c/ln(k), SA converges to global optimum (but impractically slow). Practical: geometric cooling with alpha in [0.95, 0.999].

**Initial temperature:** Set so that acceptance probability for average deterioration is ~0.8. T_0 = -delta_avg / ln(0.8).

**Stopping criteria:** Final temperature, maximum iterations, no improvement for k iterations.

**Reheating:** Periodically reset T to escape deep local optima. Systematic: after fixed number of iterations. Adaptive: when acceptance rate drops too low.

### 11.3 Tabu Search (TS)

**Algorithm:**
1. Start with initial solution s, empty tabu list
2. Generate all neighbors N(s) (or a sample)
3. Select best non-tabu neighbor s' (even if worse than s)
4. Update tabu list: add reverse move, remove oldest if list full
5. Update best known solution if s' improves it
6. Repeat

**Tabu tenure:** Number of iterations a move stays tabu. Short (5-10): intensification. Long (20-50): diversification. Dynamic/reactive: adjust based on cycling detection.

**Aspiration criteria:** Override tabu status if move leads to new best solution.

**Intensification:** Return to best solution found, search its neighborhood more thoroughly. Path relinking: generate solutions on path between elite solutions.

**Diversification:** Penalize frequently used attributes. Restart from diverse solutions. Frequency-based memory.

### 11.4 Particle Swarm Optimization (PSO)

Each particle i has position x_i and velocity v_i:
v_i <- w*v_i + c_1*r_1*(pbest_i - x_i) + c_2*r_2*(gbest - x_i)
x_i <- x_i + v_i

Parameters: w (inertia, ~0.7), c_1 (cognitive, ~1.5), c_2 (social, ~1.5). r_1, r_2 ~ Uniform(0,1).

Good for continuous optimization. For discrete problems: use continuous relaxation + rounding, or discrete PSO variants.

### 11.5 Variable Neighborhood Search (VNS)

**Basic VNS:**
1. Define nested neighborhoods N_1 subset N_2 subset ... subset N_k_max
2. Set k = 1
3. Shake: generate random solution x' from N_k(x)
4. Local search: apply local search to x', get x''
5. If f(x'') < f(x): x = x'', k = 1 (improvement, restart)
6. Else: k = k + 1 (no improvement, try larger neighborhood)
7. If k > k_max: k = 1
8. Repeat

**Key idea:** Systematic change of neighborhood. Escape local optima of one neighborhood by searching in another.

### 11.6 GRASP (Greedy Randomized Adaptive Search Procedure)

**Two phases per iteration:**
1. **Construction:** Build solution greedily with randomization. Restricted Candidate List (RCL) contains elements with greedy value within alpha of best. alpha = 0: pure greedy. alpha = 1: random. Select randomly from RCL.
2. **Local search:** Improve constructed solution by local search.

Repeat for many iterations, return best solution found. Simple, effective, parallelizable.

### 11.7 Matheuristics

Combine exact methods with heuristics:
- **Fix-and-optimize:** Fix some variables (e.g., assignment decisions), optimize remaining (e.g., scheduling) by MIP. Iterate, fixing different subsets.
- **Relaxation-guided:** Use LP relaxation to guide heuristic search. Fix variables with LP value close to 0 or 1.
- **Destroy-and-repair with MIP:** Destroy part of solution, repair by solving MIP on subproblem.
- **Local branching (Fischetti & Lodi):** Add constraint that Hamming distance from incumbent <= k. Solve MIP in restricted neighborhood.

---

## 12. Multi-Objective Optimization

### 12.1 Pareto Optimality

**Dominance:** Solution x dominates y (x >> y) if f_i(x) <= f_i(y) for all i and f_j(x) < f_j(y) for at least one j.

**Pareto optimal (efficient) set:** Set of all non-dominated solutions. No solution can improve one objective without worsening another.

**Pareto front:** Image of efficient set in objective space. Characterizes all possible trade-offs.

### 12.2 Classical Methods

**Weighted sum:** min sum_i w_i f_i(x), w_i >= 0, sum w_i = 1. Varying weights traces Pareto front. Limitation: cannot find solutions on non-convex portions of Pareto front.

**Epsilon-constraint:** min f_1(x) s.t. f_k(x) <= epsilon_k for k = 2, ..., p. Vary epsilon to trace Pareto front. Can find non-convex portions. Generate systematic epsilon values by payoff table.

**Goal programming:** min sum_i (d_i^+ + d_i^-), s.t. f_i(x) - d_i^+ + d_i^- = g_i (goals), d_i^+, d_i^- >= 0. Preemptive (lexicographic) or weighted. Easy to formulate but solutions depend heavily on goal values.

### 12.3 Evolutionary Multi-Objective Optimization

**NSGA-II (Deb et al., 2002):**
1. Non-dominated sorting: classify population into fronts F_1, F_2, ...
2. Crowding distance: for each individual in a front, measure how isolated it is in objective space
3. Selection: prefer lower front rank. Within same front, prefer higher crowding distance (diversity)
4. Standard crossover and mutation

Complexity: O(M*N^2) where M = number of objectives, N = population size.

**MOEA/D (Zhang & Li, 2007):**
- Decompose multi-objective into N single-objective subproblems using weight vectors
- Each subproblem optimized using information from neighboring subproblems
- Approaches: weighted sum, Tchebycheff (min max_i w_i|f_i - z_i*|), boundary intersection
- Advantage: works well with many objectives (>3)

**Performance metrics:**
- Hypervolume: volume dominated by Pareto front approximation (larger is better, only strictly Pareto-compliant metric)
- Generational distance (GD): average distance to true Pareto front
- Spread: uniformity of distribution
- IGD (inverted generational distance): combines convergence and diversity

### 12.4 Many-Objective Optimization (>3 objectives)

Dominance becomes less discriminating as objectives increase. Most solutions are non-dominated.

**Reference point methods:** NSGA-III uses reference directions uniformly distributed on unit simplex. Associate solutions with closest reference direction. Maintain diversity by selecting solutions near underrepresented directions.

**Indicator-based:** SMS-EMOA uses hypervolume contribution as selection criterion.

---

## 13. Fleet Management Applications

### 13.1 Fleet Sizing

**Deterministic:** Given known demand schedule, find minimum number of vehicles. Model as max clique in interval graph (polynomial for intervals). Or min flow in time-space network.

**Stochastic:** Demand uncertain. Newsvendor-type model: cost of owning vs cost of shortage (outsourcing, lost demand). Q* depends on ratio of shortage cost to ownership cost.

**Mix optimization:** Multiple vehicle types with different capacity, cost, capability. MIP: min sum_k f_k * n_k (fixed cost) + operating costs, s.t. demand coverage, fleet balance.

### 13.2 Vehicle Assignment

**Problem:** Assign vehicles to trips over time horizon. Vehicle can serve trip j after trip i if deadhead (empty repositioning) time allows.

**Time-space network model:** Nodes = (location, time) pairs. Arcs = trips, deadheads, waiting. Find min-cost flow covering all trips. If TU structure (and it usually is for single-depot), LP gives integer solution.

**Multi-depot:** Need to assign vehicles to depots and trips. MIP with assignment + flow constraints.

### 13.3 Driver/Crew Scheduling

**Regulations:** Maximum driving hours per day (e.g., 11 hours US DOT), required rest periods (10 consecutive hours), weekly limits, break requirements (30 min after 8 hours).

**Formulation:** Set covering/partitioning. Each feasible duty (sequence of trips satisfying regulations) is a column. Find minimum cost set of duties covering all trips.

**Solution:** Column generation (pricing subproblem: find feasible duty with negative reduced cost, solved as constrained shortest path). Branch-and-price for integer solution.

### 13.4 Fuel Optimization

**Speed optimization:** Fuel consumption approximately proportional to v^3 (for ships) or v^2 (for trucks at highway speed). Trade-off between fuel cost and transit time.

**Optimal speed:** v* = (fuel_price * k)^{-1/alpha} where consumption = k * v^alpha. Slower when fuel is expensive.

**Route selection:** Consider distance, terrain (gradient), traffic, toll costs. Multi-criteria shortest path.

**Refueling problem:** Given fuel prices at stations along route, decide where and how much to refuel. DP: V(station, fuel_level) = min cost to reach destination.

### 13.5 Maintenance Scheduling

**Preventive maintenance (PM):** Schedule PM to minimize total cost (PM cost + expected failure cost). Age-replacement: replace at age T or failure, whichever first. Optimal T from renewal theory.

**Condition-based maintenance (CBM):** Monitor vehicle health (telematics data: engine temperature, vibration, oil quality). Predict remaining useful life (RUL) using survival analysis, ML models. Schedule maintenance when predicted failure probability exceeds threshold.

**Fleet-level scheduling:** Coordinate maintenance across fleet to balance workshop load. MIP with time windows, resource constraints (bay capacity, mechanic availability).

**Optimal replacement:** When to replace aging vehicle? Minimize NPV of lifecycle cost. DP: V(age, condition) = min{replace_cost + V(0, new), operate_cost(age) + gamma*E[V(age+1, condition')]}.

### 13.6 Demand Prediction

**Spatial-temporal forecasting:** Predict demand at location l and time t. Features: historical demand, time-of-day, day-of-week, weather, events, holidays.

**Methods:**
- Time series: ARIMA, Prophet, exponential smoothing per zone
- Spatial: kriging, spatial autoregression
- Deep learning: LSTM, ConvLSTM (spatial + temporal), Graph Neural Networks (GNN) on zone adjacency graph, Transformer-based models
- Ensemble: combine multiple models

**Evaluation:** MAPE, RMSE, MAE. Cross-validation respecting temporal order (no future leakage).

### 13.7 Real-Time Dispatch

**Problem:** Assign available vehicles to incoming requests in real-time. Minimize wait time, maximize utilization, balance supply.

**Myopic:** Assign nearest available vehicle. Fast but ignores future demand.

**Lookahead:** Consider expected future requests. Approximate DP with value function approximation. Assign vehicle to maximize immediate reward + expected future value.

**Batch assignment:** Accumulate requests over short window (30-60 seconds), solve bipartite matching (vehicles to requests). Re-solve periodically.

**Repositioning:** Proactively move idle vehicles to high-demand areas. Based on demand prediction. Formulated as min-cost flow or solved by RL (reward = reduced wait time).

### 13.8 Geofencing and Route Compliance

**Geofencing:** Define geographic boundaries for operational zones, restricted areas, customer sites. Point-in-polygon test (ray casting algorithm) for real-time position checking.

**Route compliance:** Compare actual GPS trajectory to planned route. Frechet distance or Hausdorff distance between curves. Alert on deviation exceeding threshold.

**Dwell time analysis:** Time spent at each geofenced location. Detect unauthorized stops, excessive idle time, delivery confirmation.

### 13.9 Integrated Fleet Optimization

**Strategic (years):** Fleet size, depot locations, vehicle types. Facility location + fleet sizing models.

**Tactical (weeks-months):** Route planning, crew scheduling, maintenance planning. Decomposition: solve routing, then crew scheduling, then maintenance sequentially with feedback.

**Operational (daily):** Dispatching, re-routing, breakdown response. Real-time optimization with rolling horizon.

**Key principle:** Decisions at each level constrain the next. Good strategic decisions make tactical and operational problems easier. Information flow: operational data feeds back to improve strategic models.

---

## 14. Complexity and Approximation

### 14.1 Complexity Classes

**P:** Solvable in polynomial time. LP, shortest path, max flow, matching, MST.

**NP:** Verifiable in polynomial time. Most combinatorial optimization problems have NP decision versions.

**NP-hard:** At least as hard as any NP problem. IP, TSP, VRP, job shop scheduling, set cover.

**NP-complete:** In NP and NP-hard. SAT, 3-SAT, vertex cover (decision version), Hamilton cycle.

**Co-NP:** Complement in NP. LP feasibility is in P (and hence in both NP and co-NP).

**Strong NP-hardness:** NP-hard even when all numbers are bounded by polynomial in input size. 3-partition, bin packing (strong), 3-machine flow shop. No pseudo-polynomial algorithm unless P=NP.

**Weak NP-hardness:** NP-hard but admits pseudo-polynomial algorithm. Knapsack, single-machine weighted tardiness.

### 14.2 Approximation Algorithms

**Approximation ratio:** Algorithm A is alpha-approximate if f(A(I))/f*(I) <= alpha for all instances I (minimization, alpha >= 1).

**Key results:**
- Vertex cover: 2-approximation (take both endpoints of maximal matching). No (2-epsilon) unless UGC false.
- Set cover: ln(n)-approximation (greedy). No (1-epsilon)*ln(n) unless P=NP.
- TSP (metric): 3/2 (Christofides). Recently improved to 3/2 - epsilon (Karlin-Klein-Gharan, 2020).
- Knapsack: FPTAS exists. (1+epsilon)-approximation in O(n/epsilon^2) time.
- Bin packing: asymptotic PTAS. First Fit Decreasing: 11/9 * OPT + 6/9.
- Max-SAT: 3/4-approximation (randomized rounding of LP relaxation).

**PTAS vs FPTAS:** PTAS: time polynomial in n for fixed epsilon. FPTAS: polynomial in both n and 1/epsilon. FPTAS is the gold standard — knapsack has one, bin packing does not.

### 14.3 Practical Problem-Solving Framework

1. **Model:** Formulate as optimization problem. Identify decision variables, objective, constraints.
2. **Classify:** Is it LP? Network flow? IP? NP-hard? What special structure?
3. **Bound:** Compute lower bounds (LP relaxation, Lagrangian relaxation). Know the gap you're working with.
4. **Exact or heuristic?** Small instance: exact (B&B, B&C). Large: heuristic/metaheuristic. Medium: try exact with time limit, then heuristic.
5. **Validate:** Check feasibility, compare with bounds, sensitivity analysis.
6. **Implement:** Use solver (Gurobi, CPLEX, OR-Tools, SCIP) for LP/MIP. Custom algorithms for specialized problems.

---

## 15. Computational Tools and Solvers

### 15.1 Commercial Solvers
- **Gurobi:** Leading MIP solver. Python/C/Java/C++ APIs. Presolve, cutting planes, heuristics, parallel B&B. Academic license free.
- **CPLEX (IBM):** Comparable to Gurobi. OPL modeling language. Strong LP solver.
- **FICO Xpress:** Strong in LP/MIP. Mosel modeling language.

### 15.2 Open-Source
- **OR-Tools (Google):** Constraint programming, routing (VRP), assignment, scheduling. CP-SAT solver competitive with commercial MIP.
- **SCIP:** Most powerful open-source MIP solver. Extensible framework for branch-cut-and-price.
- **COIN-OR:** CBC (MIP), CLP (LP), SYMPHONY, various.
- **HiGHS:** Fast open-source LP/MIP solver (successor to CPLEX's heritage).

### 15.3 Modeling Languages
- **Python-MIP, PuLP:** Python interfaces to solvers. Quick prototyping.
- **JuMP (Julia):** High-performance modeling. Supports multiple solvers.
- **AMPL, GAMS:** Algebraic modeling languages. Solver-independent formulation.
- **Pyomo:** Python-based. Flexible, supports stochastic programming.

### 15.4 Specialized Software
- **Concorde:** Exact TSP solver. Solved instances up to 85,900 cities.
- **LKH:** Lin-Kernighan heuristic for TSP. Near-optimal for millions of cities.
- **CPLEX CP Optimizer:** Constraint programming for scheduling. Interval variables, no-overlap constraints.
- **SimPy:** Python discrete event simulation library.
- **AnyLogic:** Commercial multi-method simulation (DES, agent-based, system dynamics).

---

## 16. Key Theorems and Results Summary

| Theorem | Statement | Significance |
|---------|-----------|--------------|
| Fundamental theorem of LP | Optimal at vertex if bounded | Justifies simplex method |
| Strong duality | Primal opt = Dual opt | Shadow prices, sensitivity |
| Complementary slackness | x_j*s_j = 0 | Bridge primal-dual solutions |
| Max-flow min-cut | max flow = min cut capacity | Network design, connectivity |
| Total unimodularity | TU + integer b => integer LP solution | Network problems are "easy" |
| Birkhoff-von Neumann | Doubly stochastic = convex combo of permutations | Assignment LP integrality |
| Little's Law | L = lambda * W | Universal queuing relation |
| PASTA | Poisson arrivals see time averages | Erlang formulas validity |
| Bellman optimality | Optimal substructure | DP foundation |
| No free lunch | No universal best metaheuristic | Problem-specific tuning needed |
| Christofides | 3/2-approx for metric TSP | Best known polynomial bound |
| Cook (1971) | SAT is NP-complete | Foundation of NP-completeness |

---

## 17. Cross-Domain Integration

### OR + Machine Learning
- **Predict-then-optimize:** ML predicts parameters (demand, travel time), OR optimizes given predictions. End-to-end: train ML to minimize decision cost, not prediction error (Smart Predict and Optimize, Elmachtoub & Grigas 2022).
- **ML for solver acceleration:** Learn branching decisions, cut selection, node selection in B&B. GNN on bipartite variable-constraint graph.
- **RL for combinatorial optimization:** Train policy network to construct solutions (Pointer Networks for TSP, Attention Model). Competitive with heuristics on small instances.

### OR + Simulation
- **Simheuristics:** Embed simulation within metaheuristic. Evaluate candidate solutions by simulation when objective is stochastic. Use deterministic approximation for fast screening, simulate only promising solutions.
- **Simulation optimization:** Find x* = argmin E[f(x, xi)] where f requires simulation to evaluate. Methods: response surface methodology, stochastic approximation, ranking and selection, OCBA (optimal computing budget allocation).

### OR + Data Science
- **Prescriptive analytics:** Move beyond descriptive (what happened) and predictive (what will happen) to prescriptive (what should we do). OR provides the optimization layer.
- **Digital twins:** Simulation model of physical system (warehouse, fleet, supply chain). Optimize decisions on digital twin before implementing. Continuously updated with real data.
