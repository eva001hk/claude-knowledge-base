---
name: Top 10 University PhD-Level Machine Learning & Deep Learning Knowledge
description: Top 10 uni PhD — transformers, LLMs, CV, RL, generative models, GNNs, MLOps, optimization
type: feedback
---

# Top 10 University PhD-Level Machine Learning & Deep Learning Knowledge

**Curriculum internalized from:** MIT, Stanford, CMU, Berkeley, University of Toronto, Oxford, Cambridge, ETH Zurich, Georgia Tech, University of Montreal (Mila)

## 1. Theoretical Foundations

### 1.1 Bias-Variance Tradeoff
- **Decomposition**: E[(y - f_hat(x))^2] = Bias^2 + Variance + Irreducible noise (sigma^2)
- **Bias**: error from incorrect assumptions (underfitting) — model too simple to capture structure
- **Variance**: error from sensitivity to training data fluctuations (overfitting) — model memorizes noise
- **Tradeoff**: increasing model complexity reduces bias but increases variance; sweet spot minimizes total error
- **Double descent**: modern overparameterized models (deep nets) can exhibit a second descent in test error beyond the interpolation threshold — classical bias-variance U-curve breaks down
- **Practical**: regularization, ensembles, and early stopping manage this tradeoff

### 1.2 VC Dimension
- **Definition**: largest set of points that can be shattered (all 2^n labelings realized) by hypothesis class H
- **Linear classifiers in R^d**: VC(H) = d + 1
- **VC generalization bound**: with probability >= 1 - delta: R(h) <= R_emp(h) + O(sqrt((VC(H) * log(n) + log(1/delta)) / n))
- **Implications**: controls sample complexity — need n = O(VC(H)/epsilon^2) samples for epsilon-accurate learning
- **Rademacher complexity**: tighter, data-dependent alternative — Rad_n(H) = E_sigma[sup_{h in H} (1/n) sum_i sigma_i h(x_i)]
- **Neural nets**: VC dimension grows with parameters but can be bounded by weight norms (norm-based bounds)

### 1.3 PAC Learning
- **Definition**: hypothesis class H is PAC-learnable if exists algorithm A s.t. for all distributions D, for all epsilon, delta > 0, A outputs h with P(R(h) - R(h*) <= epsilon) >= 1 - delta using poly(1/epsilon, 1/delta, d) samples
- **Finite H**: sample complexity m >= (1/epsilon)(ln|H| + ln(1/delta)) — Occam's razor formalized
- **Agnostic PAC**: no realizability assumption; compete with best in H: R(h) <= min_{h' in H} R(h') + epsilon
- **No Free Lunch theorem**: no single algorithm dominates across all distributions — must assume structure
- **Computational learning theory**: PAC-learnable != efficiently PAC-learnable (polynomial time)

### 1.4 Regularization Theory
- **L2 (Ridge)**: penalty lambda * ||w||_2^2 — closed form: w = (X^T X + lambda I)^{-1} X^T y — shrinks weights toward zero, Bayesian interpretation as Gaussian prior
- **L1 (Lasso)**: penalty lambda * ||w||_1 — induces sparsity (exact zeros) — Bayesian interpretation as Laplace prior — solved via coordinate descent or LARS
- **Elastic Net**: alpha * ||w||_1 + (1-alpha) * ||w||_2^2 — combines L1 sparsity with L2 grouping effect — handles correlated features better than pure L1
- **Proximal gradient**: for non-smooth penalties, proximal operator: prox_{lambda*R}(w) = argmin_u (1/2)||u - w||^2 + lambda * R(u)
- **Dropout as regularization**: approximate Bayesian inference; equivalent to L2 with adaptive coefficient
- **Spectral norm regularization**: constrain largest singular value of weight matrices — Lipschitz continuity
- **Weight decay vs L2**: equivalent for SGD; NOT equivalent for Adam (AdamW decouples weight decay from gradient scaling)

### 1.5 Cross-Validation
- **k-Fold CV**: split data into k folds, train on k-1, validate on 1, rotate — standard k=5 or 10
- **Stratified k-Fold**: preserve class distribution in each fold — essential for imbalanced data
- **Leave-One-Out (LOOCV)**: k=n — nearly unbiased but high variance, computationally expensive
- **Nested CV**: outer loop for model selection, inner loop for hyperparameter tuning — unbiased performance estimate
- **Time series CV**: expanding window or sliding window — never use future data for training
- **Bootstrap .632+**: accounts for both bias and overfitting in bootstrap estimates
- **Bias-variance of CV estimators**: LOOCV has low bias/high variance; 5-fold has moderate bias/lower variance

### 1.6 Information Theory
- **Entropy**: H(X) = -sum_x p(x) log p(x) — measures uncertainty/information content — maximal for uniform distribution
- **Cross-entropy**: H(p, q) = -sum_x p(x) log q(x) = H(p) + D_KL(p||q) — loss function for classification
- **KL divergence**: D_KL(p||q) = sum_x p(x) log(p(x)/q(x)) — asymmetric, non-negative (Gibbs' inequality), zero iff p=q — measures "extra bits" from using q instead of p
- **Mutual information**: I(X;Y) = H(X) - H(X|Y) = D_KL(p(x,y) || p(x)p(y)) — symmetric, measures shared information
- **Data processing inequality**: X -> Y -> Z implies I(X;Z) <= I(X;Y) — processing can only lose information
- **Variational bounds**: I(X;Y) >= E_p(x,y)[log q(y|x)] + H(Y) — used in VAE (ELBO)
- **Fisher information**: I(theta) = E[(d/dtheta log p(x|theta))^2] — Cramer-Rao bound: Var(theta_hat) >= 1/I(theta)
- **Rate-distortion theory**: minimum bits to encode source within distortion D — relevant to lossy compression and representation learning
- **Information bottleneck**: optimize I(T;Y) - beta * I(T;X) — compress input X into T while preserving info about Y

---

## 2. Classical Machine Learning

### 2.1 Linear & Logistic Regression
- **Linear regression**: y = X w + epsilon — MLE under Gaussian noise = OLS — w = (X^T X)^{-1} X^T y
- **Normal equations**: O(nd^2 + d^3) — for large d, use gradient descent or conjugate gradient
- **Ridge regression**: adds lambda I to X^T X — always invertible, addresses multicollinearity
- **Logistic regression**: P(y=1|x) = sigma(w^T x) — MLE via cross-entropy loss — no closed form, use Newton-Raphson (IRLS) or gradient descent
- **Softmax regression**: multinomial logistic — P(y=k|x) = exp(w_k^T x) / sum_j exp(w_j^T x)
- **GLMs**: generalize to exponential family — link function g maps E[y|x] to linear predictor — logistic (Bernoulli), Poisson, gamma, etc.
- **Feature engineering**: polynomial features, interaction terms, basis functions (RBF, Fourier)

### 2.2 Support Vector Machines
- **Hard margin**: min (1/2)||w||^2 s.t. y_i(w^T x_i + b) >= 1 — maximizes margin 2/||w||
- **Soft margin**: introduce slack variables xi_i — min (1/2)||w||^2 + C * sum xi_i — C controls regularization
- **Dual formulation**: max sum alpha_i - (1/2) sum_ij alpha_i alpha_j y_i y_j x_i^T x_j — s.t. 0 <= alpha_i <= C, sum alpha_i y_i = 0
- **Support vectors**: points with alpha_i > 0 — only these define the decision boundary
- **Kernel trick**: replace x_i^T x_j with K(x_i, x_j) — implicitly maps to high-dimensional feature space
  - **Linear**: K(x,y) = x^T y
  - **RBF/Gaussian**: K(x,y) = exp(-gamma ||x-y||^2) — infinite-dimensional feature space — universal approximator
  - **Polynomial**: K(x,y) = (x^T y + c)^d
  - **Mercer's theorem**: K is valid kernel iff K is symmetric positive semi-definite
- **SMO algorithm**: solves dual by optimizing two alpha_i at a time — O(n^2) to O(n^3) typical
- **SVR**: epsilon-insensitive loss — tube around predictions — same kernel trick applies
- **Multi-class**: one-vs-one (n(n-1)/2 classifiers) or one-vs-all (n classifiers)

### 2.3 Decision Trees
- **ID3**: splits on max information gain = H(parent) - weighted avg H(children) — categorical features only
- **C4.5**: uses gain ratio = info_gain / split_info — handles continuous features (thresholding), missing values, pruning
- **CART**: binary splits — Gini impurity for classification: G = 1 - sum p_k^2 — MSE for regression
- **Pruning**: pre-pruning (max depth, min samples) or post-pruning (cost-complexity: minimize R(T) + alpha |T|)
- **Instability**: small data changes => very different trees — high variance, motivates ensembles
- **Feature importance**: total reduction in impurity across all splits on that feature
- **Oblique trees**: split on linear combinations of features (not axis-aligned) — more expressive, harder to train

### 2.4 Ensemble Methods
- **Bagging**: train B models on bootstrap samples, average predictions — reduces variance
  - **Random Forest**: bagging + random feature subsets (sqrt(d) for classification, d/3 for regression) at each split
  - **Out-of-bag (OOB) error**: ~36.8% of samples not in each bootstrap — free validation estimate
  - **Feature importance**: permutation importance (model-agnostic) or Gini importance (tree-specific)

- **Boosting**: sequential ensemble, each model corrects predecessors — reduces bias
  - **AdaBoost**: reweight misclassified samples — final: H(x) = sign(sum alpha_t h_t(x)) where alpha_t = (1/2)ln((1-err_t)/err_t) — minimizes exponential loss
  - **Gradient Boosting**: fit new tree to negative gradient of loss — F_{m+1} = F_m + eta * h_m where h_m fits residuals
  - **XGBoost**: second-order Taylor expansion of loss (uses Hessian), regularized objective (leaf weights + tree complexity), column subsampling, histogram-based splits, missing value handling, cache-aware access — Obj = sum L(y_i, F(x_i)) + sum Omega(f_k) where Omega = gamma T + (1/2)lambda ||w||^2
  - **LightGBM**: leaf-wise growth (vs level-wise), GOSS (Gradient-based One-Side Sampling — keep large gradients, subsample small), EFB (Exclusive Feature Bundling — bundle sparse features), histogram binning — faster than XGBoost on large data
  - **CatBoost**: ordered boosting (prevents target leakage), native categorical feature handling via ordered target statistics, symmetric trees (balanced), reduced overfitting on categorical-heavy data

- **Stacking**: train meta-learner on cross-validated predictions of base learners
- **Blending**: simpler version — use holdout set instead of CV for meta-features

### 2.5 k-Nearest Neighbors
- **Algorithm**: classify by majority vote of k nearest neighbors (or weighted by 1/distance)
- **Distance metrics**: Euclidean, Manhattan, Minkowski, Mahalanobis (accounts for covariance), cosine
- **Curse of dimensionality**: in high-d, distances converge — all points become equidistant — need exponentially more data
- **Approximate NN**: KD-trees (low d), ball trees, LSH (locality-sensitive hashing), HNSW (hierarchical navigable small world) — for large-scale retrieval
- **Choice of k**: small k = low bias/high variance; large k = high bias/low variance — use CV

### 2.6 Naive Bayes
- **Assumption**: features are conditionally independent given class — P(x|y) = prod_j P(x_j|y)
- **Variants**: Gaussian (continuous), Multinomial (counts/frequencies — text), Bernoulli (binary)
- **Posterior**: P(y|x) proportional to P(y) * prod P(x_j|y) — argmax over classes
- **Laplace smoothing**: add alpha to counts to avoid zero probabilities
- **Surprisingly effective**: despite strong assumption, often works well — especially for text (spam filtering, sentiment)
- **Calibration**: probabilities are poorly calibrated — use Platt scaling or isotonic regression if needed

### 2.7 Gaussian Processes
- **Definition**: distribution over functions — f(x) ~ GP(m(x), k(x,x')) — fully specified by mean and kernel
- **Posterior**: given data, posterior is also GP — f*|X,y,X* ~ N(mu*, Sigma*) — closed form for regression with Gaussian likelihood
- **Predictive**: mu* = K(X*,X)(K(X,X) + sigma^2 I)^{-1} y — naturally gives uncertainty estimates
- **Kernels**: RBF (smooth), Matern (tunable smoothness — Matern-1/2 = exponential, 3/2, 5/2), periodic, compositional (sum/product of kernels)
- **Hyperparameter optimization**: maximize marginal likelihood log p(y|X, theta) — automatic Occam's razor (balances fit and complexity)
- **Computational cost**: O(n^3) for exact inference — limits to ~10K points
- **Scalable approximations**: inducing points (sparse GP), random Fourier features, variational inference
- **Bayesian optimization**: use GP surrogate + acquisition function (EI, UCB, PI) to optimize expensive black-box functions — used for hyperparameter tuning

---

## 3. Neural Networks

### 3.1 Backpropagation & Automatic Differentiation
- **Computational graph**: DAG of operations — forward pass computes output, backward pass computes gradients via chain rule
- **Chain rule**: dL/dw = dL/dy * dy/dz * dz/dw — multiply Jacobians along path
- **Reverse-mode AD (backprop)**: compute all gradients w.r.t. all parameters in ONE backward pass — O(1) backward passes regardless of parameter count — ideal for loss -> many parameters
- **Forward-mode AD**: one pass per input dimension — efficient for few inputs, many outputs (e.g., Jacobian-vector products)
- **Vector-Jacobian product (VJP)**: core of reverse mode — v^T * (dF/dx) — computed without materializing full Jacobian
- **Jacobian-vector product (JVP)**: core of forward mode — (dF/dx) * v
- **Gradient checkpointing**: trade compute for memory — recompute intermediate activations during backward pass — reduces memory from O(L) to O(sqrt(L)) for L layers
- **Vanishing/exploding gradients**: product of many Jacobians can shrink/grow exponentially — addressed by residual connections, careful initialization, normalization
- **Higher-order gradients**: Hessian-vector products via nested AD — used in meta-learning (MAML), natural gradient, second-order optimization
- **Frameworks**: PyTorch (dynamic graph, eager), JAX (functional, XLA, vmap/pmap), TensorFlow (static/dynamic graph, tf.function)

### 3.2 Activation Functions
- **ReLU**: f(x) = max(0, x) — cheap, alleviates vanishing gradient for x > 0 — dead neurons if always negative
- **Leaky ReLU**: f(x) = max(alpha*x, x) — alpha typically 0.01 — prevents dead neurons
- **PReLU**: learned alpha per channel
- **ELU**: f(x) = x if x > 0, alpha(exp(x) - 1) if x <= 0 — smoother, push mean toward zero
- **GELU**: f(x) = x * Phi(x) where Phi is Gaussian CDF — approximation: x * sigma(1.702x) — used in BERT, GPT — smooth, non-monotonic
- **Swish/SiLU**: f(x) = x * sigma(beta*x) — smooth, non-monotonic — Google's AutoML found it — used in EfficientNet, many modern nets
- **Mish**: f(x) = x * tanh(softplus(x)) — smooth, non-monotonic — slightly better than Swish in some vision tasks
- **GLU (Gated Linear Unit)**: f(x) = x_a * sigma(x_b) — split input, gate one half — used in PaLM, LLaMA (SwiGLU variant: x_a * Swish(x_b))
- **Softmax**: sigma(z_i) = exp(z_i) / sum_j exp(z_j) — outputs sum to 1 — used for classification output and attention weights
- **GELU vs ReLU**: GELU is standard in transformers; ReLU still common in CNNs

### 3.3 Weight Initialization
- **Zero init**: all weights zero — symmetric neurons, no learning — never do this (except biases)
- **Random init**: break symmetry but scale matters
- **Xavier/Glorot**: W ~ N(0, 2/(n_in + n_out)) or U(-sqrt(6/(n_in+n_out)), sqrt(6/(n_in+n_out))) — preserves variance for linear/tanh activations
- **He/Kaiming**: W ~ N(0, 2/n_in) — accounts for ReLU zeroing half the distribution — standard for ReLU networks
- **LSUV (Layer-Sequential Unit Variance)**: initialize with orthogonal, then iteratively scale each layer so output variance = 1 — data-driven, works with any activation
- **Orthogonal init**: W = QR decomposition of random matrix — preserves gradient norms in linear nets
- **Fixup**: residual networks without normalization — scale residual branches by 1/sqrt(L) where L = number of layers
- **muP (Maximal Update Parameterization)**: parameterize so optimal hyperparameters transfer across model scales — used for scaling law studies

### 3.4 Normalization
- **Batch Normalization (BN)**: normalize across batch dimension — y = gamma * (x - mu_B) / sqrt(sigma_B^2 + epsilon) + beta — mu_B, sigma_B computed per mini-batch — running stats for inference — reduces internal covariate shift (debated), smooths loss landscape — doesn't work well with small batches or sequence models
- **Layer Normalization (LN)**: normalize across feature dimension (per sample) — no batch dependency — standard in transformers — y = gamma * (x - mu_L) / sqrt(sigma_L^2 + epsilon) + beta
- **Group Normalization (GN)**: divide channels into groups, normalize within each group — bridge between LN (1 group) and IN (C groups) — works with any batch size
- **Instance Normalization (IN)**: normalize each channel independently per sample — used in style transfer
- **RMSNorm**: simplification of LN — y = x / RMS(x) * gamma where RMS(x) = sqrt(mean(x^2)) — no mean centering — used in LLaMA, faster than LN
- **Pre-norm vs post-norm**: pre-norm (normalize before sublayer) more stable for deep transformers — post-norm (original) has better final performance but training is harder
- **Adaptive normalization**: AdaIN (style transfer), AdaLN (DiT for diffusion) — condition normalization params on external signal

### 3.5 Dropout
- **Standard dropout**: randomly zero activations with probability p during training — scale by 1/(1-p) (inverted dropout) — ensembles of subnetworks
- **Typical values**: p=0.1-0.5 — higher for larger layers
- **DropConnect**: drop weights instead of activations
- **Spatial dropout**: drop entire channels (for CNNs) — more aggressive
- **DropPath / Stochastic Depth**: drop entire residual blocks with increasing probability toward end of network — used in EfficientNet, DeiT
- **Modern LLMs**: many use NO dropout — rely on data scale and regularization from large datasets
- **Variational dropout**: learnable per-weight dropout rates — connection to sparse Bayesian learning

### 3.6 Skip/Residual Connections
- **ResNet formulation**: y = F(x) + x — learn residual F(x) = H(x) - x — identity mapping is easy (F=0)
- **Gradient flow**: dL/dx = dL/dy * (dF/dx + I) — gradient always has identity component — mitigates vanishing
- **Pre-activation ResNet**: BN -> ReLU -> Conv -> BN -> ReLU -> Conv + skip — better gradient flow
- **DenseNet**: concatenate all previous layer outputs — x_l = H_l([x_0, x_1, ..., x_{l-1}]) — feature reuse, parameter efficiency
- **Highway networks**: y = T(x) * H(x) + (1 - T(x)) * x — learned gating — predecessor to ResNets
- **Scaling residuals**: in very deep networks, scale residual branch by small constant (1/sqrt(L)) — ReZero, Fixup

---

## 4. Optimization

### 4.1 Gradient Descent Variants
- **SGD**: w_{t+1} = w_t - eta * g_t where g_t = grad L(w_t; x_i) — noisy but fast per step
- **Mini-batch SGD**: g_t = (1/B) sum_{i in batch} grad L(w_t; x_i) — variance reduction, GPU parallelism — typical B = 32-4096
- **Momentum**: v_{t+1} = mu * v_t + g_t; w_{t+1} = w_t - eta * v_{t+1} — accelerates along consistent gradient directions — mu typically 0.9
- **Nesterov momentum**: look ahead: g_t = grad L(w_t - eta * mu * v_t); v_{t+1} = mu * v_t + g_t — corrects overshoot — provably faster convergence for convex
- **SGD with momentum**: still preferred for vision tasks (ResNets, etc.) when tuned — often better generalization than Adam

### 4.2 Adaptive Methods
- **Adagrad**: accumulate squared gradients — w_{t+1} = w_t - eta * g_t / sqrt(sum_{s<=t} g_s^2 + epsilon) — adapts per-parameter — learning rate decays to zero (problem for non-convex)
- **RMSprop**: exponential moving average of squared gradients — v_t = beta * v_{t-1} + (1-beta) * g_t^2 — fixes Adagrad's decay
- **Adam**: combines momentum + RMSprop — m_t = beta1 * m_{t-1} + (1-beta1) * g_t; v_t = beta2 * v_{t-1} + (1-beta2) * g_t^2 — bias correction: m_hat = m/(1-beta1^t), v_hat = v/(1-beta2^t) — w_{t+1} = w_t - eta * m_hat / (sqrt(v_hat) + epsilon) — defaults: beta1=0.9, beta2=0.999, epsilon=1e-8
- **AdamW**: decouple weight decay from gradient — w_{t+1} = (1 - lambda * eta) * w_t - eta * m_hat / (sqrt(v_hat) + epsilon) — L2 and weight decay are NOT the same for Adam — AdamW is standard for transformers
- **LAMB (Layer-wise Adaptive Moments)**: AdamW + layer-wise trust ratio (norm of weights / norm of update) — enables large batch training (up to 64K batch size for BERT)
- **Adafactor**: memory-efficient Adam variant — factorizes second moment into row/column factors — used for large models to save optimizer state memory
- **Lion**: sign-based optimizer — simpler than Adam, discovered by AutoML — w_{t+1} = w_t - eta * (lambda * w_t + sign(beta1 * m_t + (1-beta1) * g_t))
- **8-bit optimizers**: quantize optimizer states to 8-bit — bitsandbytes library — reduces memory by ~75% with minimal quality loss

### 4.3 Learning Rate Schedules
- **Step decay**: reduce LR by factor every N epochs — simple but requires tuning schedule
- **Cosine annealing**: eta_t = eta_min + (eta_max - eta_min) * (1 + cos(pi * t / T)) / 2 — smooth decay — standard for many tasks
- **Cosine with warm restarts (SGDR)**: periodic cosine — restarts can escape local minima
- **Linear warmup**: linearly increase LR from 0 to target over W steps — essential for transformers (Adam with large LR diverges early due to biased second moment estimates)
- **Warmup + cosine decay**: standard LLM schedule — warmup for ~1-5% of steps, then cosine to near-zero
- **Cyclical LR**: triangle or cosine cycles between min/max LR — super-convergence: single cycle with high max LR
- **One-cycle policy**: warmup to high LR -> cosine decay -> final low LR phase — often fastest to converge
- **Polynomial decay**: eta_t = eta_0 * (1 - t/T)^power — power=1 is linear decay
- **WSD (Warmup-Stable-Decay)**: warmup, constant LR phase, then decay — used for LLM pretraining — allows checkpoints at different compute budgets

### 4.4 Gradient Clipping
- **Gradient norm clipping**: if ||g|| > threshold, scale g = g * threshold / ||g|| — prevents exploding gradients — standard max_norm = 1.0 for transformers
- **Gradient value clipping**: clip each component — less common, can change gradient direction
- **Adaptive clipping**: AGC (Adaptive Gradient Clipping) — clip based on ratio of gradient norm to parameter norm — used in NFNets (normalization-free networks)

### 4.5 Mixed Precision Training
- **FP16**: half precision — 2x memory savings, faster matmuls on tensor cores — but limited range (6e-8 to 65504)
- **BF16**: brain float — same exponent range as FP32 (1e-38 to 3e38) but less mantissa precision — no loss scaling needed — preferred for training on A100+/TPU
- **Loss scaling**: multiply loss by large factor before backward pass, then divide gradients — prevents underflow in FP16 gradients
- **Dynamic loss scaling**: start with large scale, halve on NaN/Inf, double periodically — automatic in AMP
- **FP8**: emerging format (E4M3, E5M2) — used in H100/B200 — 2x speedup over BF16 — requires careful scaling (per-tensor or per-block)
- **AMP (Automatic Mixed Precision)**: PyTorch autocast — automatically use FP16/BF16 for safe ops (matmul), FP32 for sensitive ops (softmax, layernorm, loss)
- **Master weights**: keep FP32 copy of weights, cast to lower precision for forward/backward — optimizer updates in FP32

### 4.6 Distributed Training
- **Data parallelism (DP)**: replicate model on each GPU, split batch — allreduce gradients — simple, limited by model size fitting in single GPU memory
- **DDP (Distributed Data Parallel)**: PyTorch — one process per GPU, NCCL allreduce — overlaps communication with backward pass — standard for multi-GPU
- **FSDP (Fully Sharded Data Parallel)**: shard parameters, gradients, AND optimizer states across GPUs — gather for forward/backward, shard after — O(1) memory per GPU (theoretically) — PyTorch FSDP, DeepSpeed ZeRO Stage 3
- **ZeRO stages**: Stage 1 = shard optimizer states; Stage 2 = + shard gradients; Stage 3 = + shard parameters — progressive memory reduction
- **Model/Tensor parallelism**: split layers across GPUs — Megatron-LM splits attention heads and MLP columns/rows — requires high-bandwidth interconnect (NVLink)
- **Pipeline parallelism**: split layers sequentially across GPUs — GPipe (micro-batches), PipeDream (1F1B schedule) — pipeline bubbles reduce efficiency
- **3D parallelism**: combine data + tensor + pipeline — used for training largest LLMs (GPT-4, PaLM)
- **Expert parallelism**: for MoE models — different experts on different GPUs — all-to-all communication for token routing
- **Communication**: NCCL (NVIDIA), Gloo (CPU), ring allreduce, tree allreduce — overlap with compute is critical
- **DeepSpeed**: Microsoft's library — ZeRO, offloading to CPU/NVMe, mixed precision, pipeline parallelism
- **FSDP2 / PyTorch Distributed**: evolving — DTensor, composable APIs, per-parameter sharding

---

## 5. Convolutional Neural Networks

### 5.1 Convolution Mathematics
- **2D convolution**: (f * g)(i,j) = sum_{m,n} f(m,n) * g(i-m, j-n) — in practice, cross-correlation (no flip)
- **Output size**: O = floor((I + 2P - K) / S) + 1 — I=input, P=padding, K=kernel, S=stride
- **Parameters**: K * K * C_in * C_out + C_out (bias) per layer
- **FLOPs**: K^2 * C_in * C_out * H_out * W_out * 2 (multiply-add)
- **1x1 convolution**: channel mixing, dimensionality reduction — used in Inception, ResNet bottleneck
- **Dilated/Atrous convolution**: insert gaps in kernel — exponentially grow receptive field without losing resolution — used in WaveNet, DeepLab
- **Transposed convolution**: "upsampling" — fractionally-strided convolution — used in decoders, generators — can cause checkerboard artifacts
- **Depthwise separable convolution**: depthwise (K*K per channel) + pointwise (1*1 across channels) — reduces params/FLOPs by ~K^2 — MobileNet

### 5.2 Pooling & Receptive Field
- **Max pooling**: take maximum in window — translation invariance, slight spatial contraction
- **Average pooling**: take mean — smoother than max
- **Global average pooling (GAP)**: average entire feature map to single value per channel — replaces fully connected layers — used in modern architectures
- **Receptive field**: R_l = R_{l-1} + (K_l - 1) * prod_{j<l} S_j — grows with depth, kernel size, stride, dilation
- **Effective receptive field**: Gaussian-shaped — center pixels contribute more — much smaller than theoretical RF

### 5.3 Architectures
- **LeNet-5** (1998): pioneer CNN — Conv -> Pool -> Conv -> Pool -> FC — MNIST
- **AlexNet** (2012): deep CNN + ReLU + dropout + GPU — ImageNet breakthrough
- **VGGNet** (2014): uniform 3x3 convs, deep (16-19 layers) — two 3x3 = one 5x5 receptive field with fewer params
- **GoogLeNet/Inception** (2014): parallel branches with different kernel sizes, 1x1 bottlenecks — Inception-v3/v4 refinements
- **ResNet** (2015): residual connections — 50-152+ layers — backbone standard for years — ResNet-50: 25.6M params, 4.1 GFLOPs
- **DenseNet** (2017): dense connections — concatenate all previous outputs — parameter efficient but memory intensive
- **EfficientNet** (2019): compound scaling (depth * width * resolution) — NAS-designed — EfficientNet-B0 to B7 — state-of-art efficiency
- **ConvNeXt** (2022): modernized ResNet with transformer-inspired design choices — 7x7 depthwise conv, LayerNorm, GELU, fewer activation/norm layers, inverted bottleneck — competitive with Vision Transformers
- **RegNet** (2020): design space optimization — simple, regular network structure — good scaling properties

### 5.4 Attention in Vision
- **SE-Net (Squeeze-and-Excitation)**: global avg pool -> FC -> ReLU -> FC -> Sigmoid -> channel-wise rescaling — learns channel importance — simple, effective, negligible cost
- **CBAM**: channel attention (like SE) + spatial attention (pool along channels -> conv -> sigmoid) — applied sequentially
- **Non-local networks**: self-attention applied to feature maps — captures long-range dependencies — O(N^2) with spatial positions
- **Vision Transformer (ViT)**: split image into patches (16x16), linear embed, add position tokens, standard transformer — needs large data or strong augmentation (DeiT)
- **Swin Transformer**: shifted window attention — linear complexity in image size — hierarchical feature maps — state-of-art across vision tasks

---

## 6. Transformers

### 6.1 Self-Attention Mechanism
- **Input**: sequence of embeddings X in R^{n x d}
- **QKV**: Q = XW_Q, K = XW_K, V = XW_V where W_Q, W_K in R^{d x d_k}, W_V in R^{d x d_v}
- **Attention**: Attn(Q,K,V) = softmax(QK^T / sqrt(d_k)) V — scaled dot-product attention
- **Scaling by sqrt(d_k)**: prevents dot products from growing with dimension, which would push softmax into saturated regions with tiny gradients
- **Complexity**: O(n^2 * d) time and O(n^2) memory for attention matrix — quadratic in sequence length
- **Causal masking**: set upper triangle of QK^T to -inf before softmax — prevents attending to future tokens — used in decoder / autoregressive models

### 6.2 Multi-Head Attention
- **MHA**: split d into h heads — each head has d_k = d/h — concatenate outputs and project
- **MultiHead(Q,K,V) = Concat(head_1, ..., head_h) W_O** where head_i = Attn(QW_Q^i, KW_K^i, VW_V^i)
- **Each head**: learns different attention pattern — positional, syntactic, semantic
- **Multi-Query Attention (MQA)**: share K,V across heads, separate Q — reduces KV cache by h factor — used in PaLM, Falcon
- **Grouped-Query Attention (GQA)**: intermediate — g groups of heads share K,V — g=1 is MQA, g=h is MHA — used in LLaMA 2, Mistral — good quality/efficiency tradeoff

### 6.3 Positional Encoding
- **Sinusoidal** (original transformer): PE(pos, 2i) = sin(pos / 10000^{2i/d}), PE(pos, 2i+1) = cos(pos / 10000^{2i/d}) — fixed, any length — relative position info via dot product
- **Learned absolute**: trainable embedding per position — limited to training max length
- **Relative position bias**: T5-style — learned scalar bias per relative distance, shared across layers — b(i-j) added to attention logits
- **RoPE (Rotary Position Embedding)**: rotate Q and K vectors by position-dependent angle — encodes relative position in dot product — used in LLaMA, Mistral, most modern LLMs — extends via NTK-aware scaling or YaRN for longer contexts
- **ALiBi (Attention with Linear Biases)**: subtract m * |i-j| from attention scores — m is head-specific slope — no trainable position params — linear length extrapolation — used in BLOOM, MPT
- **CoPE (Contextual Position Encoding)**: position is context-dependent, not just index — emerging research

### 6.4 Transformer Architecture Details
- **Encoder block**: LayerNorm -> Multi-Head Self-Attention -> Residual -> LayerNorm -> FFN -> Residual
- **FFN**: two linear layers with activation — FFN(x) = W_2 * GELU(W_1 * x + b_1) + b_2 — typically d_ff = 4d
- **SwiGLU FFN**: FFN(x) = W_2 * (Swish(W_1 x) * W_3 x) — three weight matrices — used in LLaMA/PaLM — better than ReLU/GELU FFN
- **Decoder block**: adds cross-attention (Q from decoder, K/V from encoder) — causal self-attention mask
- **Encoder-only**: BERT — bidirectional, masked language model — good for classification, NER
- **Decoder-only**: GPT — causal/autoregressive — dominant for generation, LLMs
- **Encoder-decoder**: T5, BART — good for seq2seq (translation, summarization)

### 6.5 Efficient Attention
- **KV Cache**: for autoregressive generation, cache K/V from previous tokens — only compute new token's Q — reduces generation from O(n^2) to O(n) per step — memory scales as 2 * n_layers * d_model * seq_len * 2 bytes (BF16) per sequence
- **Flash Attention**: tiled attention computation — fuses softmax, matmul in SRAM, avoids materializing full n*n attention matrix in HBM — exact (not approximate!) — O(n^2) compute but O(n) memory — 2-4x faster on GPU — FlashAttention-2 improves parallelism, FlashAttention-3 adds FP8
- **Sparse attention**: attend to subset of positions — local window + global tokens (Longformer, BigBird) — O(n * w) where w = window size
- **Linear attention**: replace softmax(QK^T)V with phi(Q)(phi(K)^T V) — kernel trick — O(n * d^2) — approximate, quality tradeoff — Performer, Linear Transformer
- **Ring attention**: distribute sequence across devices, overlap KV communication with attention computation — extends context length linearly with devices
- **Paged attention**: vLLM — manage KV cache like virtual memory pages — reduces waste from variable-length sequences — critical for serving

### 6.6 Mixture of Experts (MoE)
- **Concept**: replace single FFN with N expert FFNs + gating network — each token routed to top-k experts (typically k=1 or 2)
- **Gating**: G(x) = TopK(softmax(W_g * x)) — select top-k experts, weighted sum of outputs
- **Load balancing loss**: auxiliary loss to ensure experts are used roughly equally — prevent routing collapse
- **Parameter count**: total params = N * expert_params — but active params per token = k * expert_params — compute-efficient scaling
- **Switch Transformer**: k=1 (single expert routing), simplified training
- **Mixtral 8x7B**: 8 experts, top-2 routing — 46.7B total params, ~13B active — matches LLaMA 2 70B quality at fraction of compute
- **Expert parallelism**: place different experts on different GPUs — all-to-all communication for token routing
- **Granular MoE**: more smaller experts (e.g., 64 or 128) with higher k — DeepSeek-V2/V3 approach — finer-grained routing

---

## 7. Large Language Models

### 7.1 GPT Architecture
- **Stack of decoder-only transformer blocks**: token embedding + positional encoding -> N * (LayerNorm -> Causal MHA -> Residual -> LayerNorm -> FFN -> Residual) -> LayerNorm -> linear head
- **Training objective**: next token prediction — minimize cross-entropy: L = -sum_t log P(x_t | x_{<t})
- **Autoregressive generation**: sample or argmax from P(x_t | x_{<t}) — temperature scaling, top-k, top-p (nucleus) sampling
- **Modern LLM features**: RMSNorm (pre-norm), SwiGLU FFN, RoPE, GQA, no bias terms, tied embeddings (input/output)
- **Scaling**: GPT-3 175B, PaLM 540B, LLaMA 7-70B, Mixtral 8x7B, GPT-4 (rumored MoE ~1.8T), Claude, Gemini

### 7.2 Pre-training
- **Next token prediction**: causal language modeling on massive web corpus — learn general language understanding
- **Data**: Common Crawl, Books, Wikipedia, Code, curated data — quality filtering is critical (dedup, toxicity, quality scores)
- **Tokenization**:
  - **BPE (Byte Pair Encoding)**: iteratively merge most frequent adjacent pairs — GPT-2/3/4 use this — vocabulary ~50K-100K
  - **SentencePiece**: language-agnostic subword — treats input as raw bytes/Unicode — unigram model or BPE — used in LLaMA, T5
  - **Byte-level BPE**: operate on raw bytes — no unknown tokens — GPT-2 innovation
  - **Tiktoken**: OpenAI's fast BPE implementation — cl100k_base (GPT-4), o200k_base
- **Scaling laws (Chinchilla)**: optimal tokens T and parameters N scale equally with compute budget C — T = 20N (Chinchilla-optimal) — DeepSeek argues for more tokens (over-training)
- **Data-constrained scaling**: when data is limited, repeat data with diminishing returns — 4 epochs ~ 1.5x fresh data value
- **Curriculum**: start with easier/cleaner data, gradually add harder data — contested benefit
- **Pre-training compute**: LLaMA 2 70B used ~1.7M GPU-hours on A100s

### 7.3 Instruction Tuning & Alignment
- **Supervised Fine-Tuning (SFT)**: train on (instruction, response) pairs — teaches model to follow instructions — typically 10K-100K high-quality examples
- **RLHF (Reinforcement Learning from Human Feedback)**:
  1. Train reward model on human preference data (chosen vs rejected responses)
  2. Optimize policy (LLM) to maximize reward using PPO — with KL penalty to prevent reward hacking
  - **PPO**: clip ratio in [1-epsilon, 1+epsilon] — stable policy updates — expensive (4 models: policy, ref, reward, critic)
- **DPO (Direct Preference Optimization)**: eliminate reward model — directly optimize on preferences: L = -log sigma(beta * (log pi(y_w|x)/pi_ref(y_w|x) - log pi(y_l|x)/pi_ref(y_l|x))) — simpler, often comparable to RLHF
- **ORPO (Odds Ratio Preference Optimization)**: combine SFT and alignment in single stage — no reference model needed — odds ratio penalty: OR(y_w)/OR(y_l) — more efficient
- **KTO (Kahneman-Tversky Optimization)**: only needs binary (good/bad) signal per response — no paired preferences — more practical data collection
- **Constitutional AI (CAI)**: model critiques and revises own outputs using principles — self-alignment — used by Anthropic
- **RLAIF**: use AI feedback instead of human — cheaper, scalable — Claude and others

### 7.4 Prompt Engineering & In-Context Learning
- **Zero-shot**: direct instruction — "Translate to French: ..."
- **Few-shot**: provide examples in prompt — performance scales with number of examples (log-linear)
- **Chain-of-thought (CoT)**: "Let's think step by step" — elicits reasoning — emergent in large models (>~100B params)
- **Self-consistency**: sample multiple CoT paths, majority vote on final answer — improves over single CoT
- **Tree-of-thought**: explore multiple reasoning branches, evaluate, backtrack — more structured search
- **ReAct**: interleave reasoning and actions (tool use) — Thought -> Action -> Observation loop
- **System prompt**: set behavior, persona, constraints — processed first, influences all responses
- **In-context learning theory**: implicit Bayesian inference — transformer implements approximate gradient descent in forward pass — emergent from pre-training

### 7.5 Retrieval-Augmented Generation (RAG)
- **Architecture**: Retrieve relevant documents -> Augment prompt with context -> Generate answer
- **Retriever**: dense (bi-encoder: encode query and docs separately, cosine similarity), sparse (BM25), hybrid
- **Embedding models**: sentence-transformers, E5, BGE, OpenAI embeddings, Cohere Embed
- **Vector databases**: FAISS (in-memory, Facebook), Pinecone (managed), Weaviate, Qdrant, Chroma, Milvus
- **Chunking**: split documents into chunks (256-1024 tokens) — overlap for continuity — semantic chunking > fixed-size
- **Reranking**: cross-encoder reranks top-k retrieved docs — more accurate than bi-encoder but slower — Cohere Rerank, BGE reranker
- **Advanced RAG**: query decomposition, HyDE (hypothetical document embeddings), self-RAG (model decides when to retrieve), RAPTOR (tree-structured retrieval), ColBERT (late interaction), multi-hop retrieval
- **Evaluation**: faithfulness (is answer supported by context?), relevance (is context relevant?), answer correctness — RAGAS framework

### 7.6 Fine-Tuning
- **Full fine-tuning**: update all parameters — most expressive but expensive — catastrophic forgetting risk
- **LoRA (Low-Rank Adaptation)**: freeze base model, add trainable low-rank matrices — W' = W + BA where B in R^{d x r}, A in R^{r x d}, r << d — typically r=8-64 — reduces trainable params by 100-1000x — merge back for inference (no latency cost)
- **QLoRA**: quantize base model to 4-bit (NF4), add LoRA adapters in BF16 — fine-tune 65B model on single 48GB GPU — uses double quantization and paged optimizers
- **DoRA (Weight-Decomposed Low-Rank Adaptation)**: decompose weights into magnitude and direction, LoRA on direction — better than LoRA with similar params
- **Adapter layers**: insert small bottleneck modules between transformer layers — similar concept to LoRA but different implementation
- **Prefix tuning**: prepend trainable "virtual tokens" to input — only train prefix embeddings
- **IA3**: scale activations by learned vectors — even fewer params than LoRA
- **When to fine-tune vs RAG**: fine-tune for style/format/domain knowledge; RAG for factual recall and freshness

### 7.7 Inference Optimization
- **Quantization**: reduce weight precision — INT8 (GPTQ, AWQ), INT4 (GPTQ, GGUF/llama.cpp), FP8 — 2-4x memory reduction with minimal quality loss
- **Speculative decoding**: small "draft" model generates K tokens, large model verifies in parallel — speeds up by rejection sampling — no quality loss
- **Continuous batching**: vLLM — add/remove sequences from batch dynamically — maximize GPU utilization
- **KV cache quantization**: quantize cached K/V to INT8 or lower — reduces memory for long contexts
- **Structured pruning**: remove attention heads or FFN neurons — reduce model size — SparseGPT, Wanda
- **Distillation**: train smaller model to mimic larger model's outputs — soft labels from teacher — effective for deployment
- **Compilation**: torch.compile, TensorRT-LLM, ONNX Runtime — kernel fusion, graph optimization

---

## 8. Computer Vision (Deep Learning Era)

### 8.1 Object Detection
- **Two-stage**:
  - **R-CNN family**: region proposals -> classify each — R-CNN (slow), Fast R-CNN (RoI pooling), Faster R-CNN (RPN — Region Proposal Network)
  - **Feature Pyramid Network (FPN)**: multi-scale feature maps via top-down pathway — standard backbone enhancement
- **One-stage**:
  - **YOLO (You Only Look Once)**: single forward pass — divide image into grid, predict boxes + classes per cell — YOLOv1-v8, YOLO11 — real-time
  - **SSD**: multi-scale detection from different layers — anchor boxes at each scale
  - **RetinaNet**: focal loss = -alpha_t(1-p_t)^gamma * log(p_t) — addresses class imbalance (hard example mining) — gamma=2 typical
- **Anchor-free**:
  - **FCOS**: per-pixel prediction — predict distance to box edges from each point — no anchors
  - **CenterNet**: detect object centers as keypoints — predict center, size, offset
- **Transformer-based**:
  - **DETR**: end-to-end detection with transformers — set prediction with bipartite matching loss — no NMS, no anchors — slow convergence
  - **DINO**: improved DETR — denoising anchor boxes, contrastive denoising — state-of-art
  - **RT-DETR**: real-time DETR — hybrid encoder, efficient decoder
- **Metrics**: mAP (mean Average Precision) at IoU thresholds — COCO: mAP@0.5:0.95

### 8.2 Segmentation
- **Semantic segmentation**: per-pixel classification — every pixel gets a class label
  - **FCN**: fully convolutional — replace FC layers with 1x1 conv — skip connections for multi-scale
  - **DeepLab**: atrous/dilated convolutions, ASPP (Atrous Spatial Pyramid Pooling), CRF post-processing — DeepLabv3+
  - **SegFormer**: transformer encoder + lightweight MLP decoder — efficient, strong
- **Instance segmentation**: detect + segment each object instance
  - **Mask R-CNN**: Faster R-CNN + mask branch — RoI Align (bilinear interpolation, not quantized pooling)
  - **YOLACT**: real-time instance segmentation — prototype masks + per-instance coefficients
- **Panoptic segmentation**: semantic + instance — every pixel classified AND instances distinguished
- **SAM (Segment Anything Model)**: foundation model for segmentation — prompted with points/boxes/text — trained on 1B masks — zero-shot generalization — ViT encoder + prompt decoder — SAM 2 adds video
- **U-Net**: encoder-decoder with skip connections — originally for medical imaging — symmetric architecture — widely used for any dense prediction

### 8.3 Other Vision Tasks
- **Pose estimation**: detect body keypoints — OpenPose (bottom-up: detect all joints, then associate), HRNet (maintain high-res throughout), ViTPose — applications in sports, AR, healthcare
- **Depth estimation**: predict per-pixel depth — monocular (single image — MiDaS, Depth Anything) or stereo (two images) — self-supervised from video (Monodepth2) — metric vs relative depth
- **Image generation**: see Generative Models section (Sec 9) and Diffusion Models
- **Visual question answering (VQA)**: combine vision encoder + language model — BLIP-2, LLaVA
- **Multi-modal**: CLIP (contrastive image-text pre-training), SigLIP, Florence — align vision and language embeddings — zero-shot classification, retrieval

### 8.4 NeRF (Neural Radiance Fields)
- **Concept**: represent 3D scene as continuous function F(x, y, z, theta, phi) -> (RGB, sigma) — density and color at each 3D point and viewing direction
- **Rendering**: volumetric rendering along camera rays — C(r) = integral of T(t) * sigma(t) * c(t) dt — T(t) = exp(-integral sigma(s) ds) — transmittance
- **Training**: optimize MLP on input images with known camera poses — photometric loss
- **Positional encoding**: map coordinates to higher dimensions via sinusoids — capture high-frequency detail
- **Instant-NGP**: hash grid encoding — 1000x faster training — real-time rendering
- **3D Gaussian Splatting**: represent scene as 3D Gaussians — rasterize instead of ray march — faster rendering, explicit representation — state-of-art for novel view synthesis
- **Applications**: novel view synthesis, 3D reconstruction, VR/AR content, robotics

---

## 9. Generative Models

### 9.1 Variational Autoencoders (VAE)
- **Architecture**: encoder q_phi(z|x) -> latent z -> decoder p_theta(x|z)
- **ELBO**: log p(x) >= E_q[log p(x|z)] - D_KL(q(z|x) || p(z)) — maximize ELBO = maximize reconstruction - minimize KL to prior
- **Reparameterization trick**: z = mu + sigma * epsilon, epsilon ~ N(0,1) — enables backprop through sampling
- **Posterior collapse**: decoder ignores z, KL -> 0 — fix with KL annealing, free bits, delta-VAE
- **VQ-VAE**: discrete latent codes — vector quantization — used as tokenizer for images in DALL-E, Parti — VQ-VAE-2 for high-res
- **Hierarchical VAE**: multiple latent layers — NVAE, VDVAE — better density estimation
- **Applications**: generation, representation learning, anomaly detection, compression

### 9.2 Generative Adversarial Networks (GAN)
- **Formulation**: min_G max_D E_x[log D(x)] + E_z[log(1 - D(G(z)))] — generator vs discriminator minimax game
- **Training challenges**: mode collapse, training instability, vanishing gradients for generator
- **DCGAN**: convolutional architecture — batch norm, no pooling (strided conv), LeakyReLU in discriminator — established architecture guidelines
- **WGAN**: Wasserstein distance instead of JS divergence — critic (not discriminator) — weight clipping or gradient penalty (WGAN-GP) — more stable training, meaningful loss metric
- **StyleGAN**: mapping network (z -> w), adaptive instance normalization (AdaIN) per layer, progressive growing — exceptional face generation quality — StyleGAN2 removes artifacts, StyleGAN3 alias-free — w+ space for inversion and editing
- **Conditional GAN**: condition on class label or other info — cGAN, pix2pix (paired image translation), CycleGAN (unpaired — cycle consistency loss)
- **Evaluation**: FID (Frechet Inception Distance — lower is better), IS (Inception Score), precision/recall, LPIPS
- **Current status**: largely superseded by diffusion models for image generation — still used in some applications (super-resolution, style transfer, real-time generation)

### 9.3 Normalizing Flows
- **Concept**: chain of invertible transformations z_0 -> z_1 -> ... -> z_K = x — exact log-likelihood via change of variables
- **Log-likelihood**: log p(x) = log p(z_0) - sum_k log |det(dz_k/dz_{k-1})|
- **Architectures**: RealNVP (affine coupling layers), Glow (1x1 convolutions + actnorm), Neural Spline Flows
- **Tradeoff**: exact density but constrained architecture (must be invertible, efficient Jacobian)
- **Continuous normalizing flows (CNFs)**: neural ODE — continuous transformation — FFJORD (free-form Jacobian)
- **Flow matching**: train to regress vector field that transports noise to data — simpler than diffusion, competitive quality — used in Stable Diffusion 3

### 9.4 Diffusion Models
- **Forward process**: q(x_t|x_{t-1}) = N(x_t; sqrt(1-beta_t) x_{t-1}, beta_t I) — gradually add Gaussian noise over T steps
- **Reverse process**: p_theta(x_{t-1}|x_t) = N(x_{t-1}; mu_theta(x_t, t), sigma_t^2 I) — learn to denoise
- **Training**: minimize simplified objective: E_{t, x_0, epsilon}[||epsilon - epsilon_theta(x_t, t)||^2] — predict noise added at step t
- **DDPM**: Ho et al. 2020 — fixed variance schedule, T=1000 steps — high quality but slow sampling
- **DDIM**: deterministic sampling — skip steps — 10-50x faster with minimal quality loss
- **Score-based formulation**: learn score function nabla_x log p(x) — equivalent to noise prediction — score matching
- **Classifier-free guidance**: train with and without condition (randomly drop condition during training) — at inference: eps_guided = eps_uncond + w * (eps_cond - eps_uncond) — w > 1 increases adherence to condition — w=7.5 typical
- **Latent diffusion (Stable Diffusion)**: diffuse in VAE latent space instead of pixel space — 4-64x spatial compression — much cheaper — encode image -> diffuse latent -> decode
- **U-Net architecture**: encoder-decoder with skip connections + cross-attention for conditioning (text) — time embedding via sinusoidal + MLP
- **DiT (Diffusion Transformer)**: replace U-Net with transformer — adaptive layer norm (AdaLN) for timestep/class conditioning — scales better — used in Stable Diffusion 3, FLUX
- **ControlNet**: add trainable copy of encoder with zero convolutions — condition on spatial inputs (edges, depth, pose) — preserves pre-trained model quality
- **Consistency models**: directly learn mapping from noise to data — single-step generation — distilled or trained from scratch
- **Rectified flows**: straight-line paths from noise to data — simpler, faster sampling — FLUX architecture
- **Video diffusion**: extend to temporal dimension — Sora (OpenAI), Kling, Gen-3 — spacetime patches, temporal attention

### 9.5 Energy-Based Models
- **Definition**: p(x) = exp(-E_theta(x)) / Z — learn energy function, partition function Z is intractable
- **Training**: contrastive divergence, score matching, noise-contrastive estimation (NCE)
- **Connection to diffusion**: score function nabla_x log p(x) = -nabla_x E(x) — score matching trains energy-based model
- **Applications**: anomaly detection (high energy = anomaly), composition of concepts (product of experts)

### 9.6 Autoregressive Models
- **Factorization**: p(x) = prod_i p(x_i | x_{<i}) — model each dimension conditioned on previous
- **Image**: PixelCNN, PixelRNN — model pixels sequentially — high quality but very slow generation
- **Modern**: image tokenization (VQ-VAE) then transformer autoregressive over discrete tokens — DALL-E, Parti, LlamaGen
- **Trade-offs**: exact likelihood, simple training, slow sequential generation

---

## 10. Reinforcement Learning

### 10.1 Foundations
- **MDP**: (S, A, P, R, gamma) — states, actions, transition P(s'|s,a), reward R(s,a), discount gamma in [0,1)
- **Policy**: pi(a|s) — mapping from states to action distribution
- **Value function**: V^pi(s) = E_pi[sum_t gamma^t R_t | s_0 = s]
- **Action-value function**: Q^pi(s,a) = E_pi[sum_t gamma^t R_t | s_0 = s, a_0 = a]
- **Bellman equation**: V^pi(s) = sum_a pi(a|s) sum_{s'} P(s'|s,a)[R(s,a,s') + gamma V^pi(s')]
- **Bellman optimality**: V*(s) = max_a sum_{s'} P(s'|s,a)[R + gamma V*(s')] — Q*(s,a) = R + gamma sum_{s'} P(s'|s,a) max_{a'} Q*(s',a')
- **Exploration vs exploitation**: epsilon-greedy, UCB, Thompson sampling, intrinsic motivation (curiosity)

### 10.2 Value-Based Methods
- **Q-learning**: off-policy TD — Q(s,a) <- Q(s,a) + alpha[R + gamma max_{a'} Q(s',a') - Q(s,a)] — converges to Q* under conditions
- **DQN**: Q-network with experience replay + target network (periodically copy weights) — stabilizes training — Atari breakthrough
- **Double DQN**: decouple action selection and evaluation — reduces overestimation: Q_target = R + gamma Q_target(s', argmax_a Q_online(s',a))
- **Dueling DQN**: split Q into V(s) + A(s,a) — advantage function — better value estimation
- **Prioritized experience replay**: sample transitions proportional to TD error — focus on surprising experiences
- **Rainbow**: combine all DQN improvements — Double + Dueling + PER + n-step + NoisyNet + distributional (C51)
- **Distributional RL**: model full return distribution, not just expectation — C51 (categorical), QR-DQN (quantile regression), IQN

### 10.3 Policy Gradient Methods
- **REINFORCE**: grad J = E_pi[sum_t grad log pi(a_t|s_t) * G_t] where G_t = sum_{k>=t} gamma^{k-t} R_k — high variance — use baseline (V(s)) to reduce variance
- **Actor-Critic**: actor (policy pi) + critic (value V or Q) — critic reduces variance of policy gradient
- **A2C/A3C**: advantage actor-critic — A(s,a) = Q(s,a) - V(s) — A3C uses asynchronous parallel workers
- **PPO (Proximal Policy Optimization)**: clip surrogate objective — L = min(r_t * A_t, clip(r_t, 1-epsilon, 1+epsilon) * A_t) where r_t = pi_new/pi_old — prevents large policy updates — standard algorithm for most applications (including RLHF)
- **TRPO**: KL divergence constraint on policy update — theoretically grounded but computationally expensive — PPO is simpler approximation
- **SAC (Soft Actor-Critic)**: maximize reward + entropy — pi* = argmax E[sum R_t + alpha H(pi(.|s_t))] — off-policy, stable, good for continuous control — automatic temperature alpha tuning
- **TD3**: Twin Delayed DDPG — two critics (take minimum), delayed policy updates, target policy smoothing — addresses DDPG instability

### 10.4 Model-Based RL
- **World models**: learn dynamics model P(s'|s,a) — plan using learned model — Dreamer (v1/v2/v3), MuZero
- **MuZero**: learned dynamics + prediction + representation — no explicit environment model — masters Go, chess, Atari without knowing rules
- **MCTS (Monte Carlo Tree Search)**: selection (UCB) -> expansion -> simulation -> backpropagation — AlphaGo/AlphaZero — combined with neural network for evaluation and prior
  - **UCB**: argmax_a [Q(s,a) + c * sqrt(ln N(s) / N(s,a))] — balance exploitation and exploration
  - **AlphaZero**: self-play + MCTS + neural net (policy + value heads) — superhuman Go, chess, shogi from scratch
- **Dyna**: interleave real experience with simulated experience from learned model — sample efficiency

### 10.5 Multi-Agent RL
- **Independent learners**: each agent treats others as environment — non-stationary, no convergence guarantees
- **CTDE (Centralized Training, Decentralized Execution)**: shared critic during training, independent policies for execution — QMIX, MAPPO
- **Communication**: agents learn to communicate — DIAL, CommNet, TarMAC
- **Applications**: multi-player games (StarCraft, Dota), traffic, robotics swarms, auction mechanisms
- **Emergent behavior**: complex strategies arise from simple reward signals — OpenAI Five, AlphaStar

### 10.6 RL for LLMs
- **RLHF**: PPO with reward model — optimize LLM policy against human preferences — see Section 7.3
- **GRPO (Group Relative Policy Optimization)**: DeepSeek — no critic model, use group of outputs as baseline — simpler than PPO
- **Process reward models**: reward each reasoning step, not just final answer — improves math/code reasoning
- **RL for reasoning**: train models to think longer and more carefully — "test-time compute" scaling

---

## 11. Graph Neural Networks

### 11.1 Foundations
- **Graph**: G = (V, E) — nodes with features x_v, edges with features e_{uv} — adjacency matrix A
- **Spectral methods**: graph Fourier transform using Laplacian eigenvectors — ChebNet (polynomial filters), GCN
- **Spatial methods**: message passing — aggregate neighbor information — more flexible, inductive

### 11.2 Core Architectures
- **GCN (Graph Convolutional Network)**: h_v^{l+1} = sigma(sum_{u in N(v) union {v}} (1/sqrt(d_u * d_v)) W^l h_u^l) — normalized adjacency — Kipf & Welling 2017
- **GAT (Graph Attention Network)**: attention weights over neighbors — alpha_{vu} = softmax(LeakyReLU(a^T [Wh_v || Wh_u])) — learn which neighbors matter — multi-head attention
- **GraphSAGE**: sample fixed-size neighborhood, aggregate (mean/pool/LSTM) — inductive (works on unseen nodes) — mini-batch training on large graphs
- **GIN (Graph Isomorphism Network)**: maximally powerful GNN (within 1-WL test) — h_v = MLP((1 + epsilon) h_v + sum_{u in N(v)} h_u)

### 11.3 Message Passing Neural Networks (MPNN)
- **Framework**: unifies GNNs — two phases:
  1. **Message**: m_v^{t+1} = sum_{u in N(v)} M_t(h_v^t, h_u^t, e_{vu})
  2. **Update**: h_v^{t+1} = U_t(h_v^t, m_v^{t+1})
- **Readout**: for graph-level tasks — y = R({h_v^T | v in G}) — sum, mean, or attention pooling
- **Over-smoothing**: deep GNNs make all node embeddings converge — limit depth to 2-5 layers typically — addressed by residual connections, jumping knowledge, normalization

### 11.4 Graph Transformers
- **Concept**: apply transformer attention to graph — all-pairs attention OR constrained by graph structure
- **Graphormer**: centrality encoding + spatial encoding + edge encoding — all-pairs attention — strong on molecular tasks
- **GPS (General Powerful Scalable)**: local MPNN + global transformer attention — combines benefits of both
- **Positional encoding**: Laplacian eigenvectors, random walk, learned structural encodings
- **Scalability**: full attention is O(n^2) — use sparse/local attention for large graphs

### 11.5 Applications
- **Molecular property prediction**: atoms = nodes, bonds = edges — drug discovery, materials science
- **Recommendation systems**: user-item bipartite graphs — PinSage (Pinterest), LightGCN
- **Traffic prediction**: road networks — spatial-temporal GNNs
- **Knowledge graphs**: link prediction, entity classification — R-GCN (relational), CompGCN
- **Point clouds**: 3D object recognition — DGCNN, PointNet++

---

## 12. Time Series & Sequence Models

### 12.1 Classical RNNs
- **LSTM (Long Short-Term Memory)**: gates (forget f, input i, output o) control information flow — c_t = f_t * c_{t-1} + i_t * tanh(W_c [h_{t-1}, x_t]) — h_t = o_t * tanh(c_t) — cell state provides gradient highway
- **GRU (Gated Recurrent Unit)**: simplified LSTM — reset gate r, update gate z — fewer parameters, often comparable performance — z_t = sigma(W_z [h_{t-1}, x_t]); h_t = z_t * h_{t-1} + (1-z_t) * tanh(W [r_t * h_{t-1}, x_t])
- **Bidirectional**: forward + backward RNN — concatenate hidden states — captures both past and future context — used in encoder (not decoder)
- **Limitations**: sequential computation (no parallelism), difficulty with very long sequences despite gates

### 12.2 Temporal Convolutions
- **TCN (Temporal Convolutional Network)**: 1D causal convolutions + dilated convolutions — exponential receptive field growth — parallel training — often competitive with RNNs
- **WaveNet**: dilated causal convolutions + gated activations + residual + skip connections — originally for audio generation — dilation 1, 2, 4, ..., 512 stacked
- **Advantages**: parallel training, stable gradients, flexible receptive field — good for fixed-length forecasting

### 12.3 Modern Architectures
- **Temporal Fusion Transformer (TFT)**: multi-horizon forecasting — variable selection, static covariate encoders, interpretable multi-head attention, quantile outputs — handles known future inputs (e.g., holidays)
- **N-BEATS**: pure DL for time series — stack of blocks, each with FC layers producing backcast (past fit) and forecast — basis expansion (trend + seasonality or generic) — interpretable variant decomposes trend/seasonality
- **PatchTST**: patch time series into subsequences (like ViT patches images), transformer encoder — channel-independent — strong long-term forecasting — patches capture local semantic meaning
- **TSMixer**: all-MLP architecture — mix across time and features — competitive with transformers, much simpler
- **iTransformer**: invert dimensions — attention across variates (features), FFN across time — better for multivariate forecasting
- **TimesFM**: Google's time series foundation model — pre-trained on large corpus — zero-shot forecasting

### 12.4 State Space Models
- **SSM formulation**: continuous — dx/dt = Ax + Bu; y = Cx + Du — discretize for sequences
- **S4 (Structured State Spaces for Sequences)**: parameterize A with HiPPO initialization — efficient O(N log N) via convolution — handles very long sequences
- **Mamba**: selective state spaces — input-dependent parameters (A, B, C vary per timestep) — O(N) with hardware-efficient scan — linear-time alternative to transformers
  - **Selection mechanism**: lets model filter irrelevant information — context-dependent — key innovation
  - **Hardware-aware**: kernel-level optimizations — scan in SRAM, avoid materializing large states in HBM
  - **Mamba-2**: connects SSMs and attention — SSD (State Space Duality) — structured masked attention
- **RWKV**: RNN-transformer hybrid — linear attention with recurrent formulation — O(N) training and inference — RWKV-6 competitive with transformers at scale
- **Hybrid architectures**: Jamba (Mamba + attention layers), Zamba — combine strengths of both
- **Applications**: language modeling, audio (long sequences), genomics, time series — anywhere long sequences and efficiency matter

---

## 13. MLOps & Production ML

### 13.1 Experiment Tracking
- **MLflow**: open source — track params, metrics, artifacts — model registry — deployment tools — supports any ML library
- **Weights & Biases (W&B)**: cloud platform — rich visualization, hyperparameter sweeps, artifact versioning, team collaboration — integration with PyTorch, HF, etc.
- **Neptune.ai**: metadata store — flexible logging, comparison, collaboration
- **Key practices**: log everything (hyperparameters, code version, data hash, environment), reproducibility (random seeds, deterministic ops), compare runs systematically

### 13.2 Model Serving
- **TorchServe**: PyTorch-native — handlers for pre/post processing, batching, multi-model — REST/gRPC
- **Triton Inference Server**: NVIDIA — multi-framework (PyTorch, TF, ONNX, TensorRT) — dynamic batching, model ensemble, concurrent model execution — production-grade
- **vLLM**: LLM-specific — PagedAttention, continuous batching, tensor parallelism — fastest open-source LLM serving
- **TGI (Text Generation Inference)**: HuggingFace — optimized transformer serving — flash attention, quantization, watermarking
- **ONNX Runtime**: cross-framework optimization — graph optimization, quantization, hardware-specific optimizations
- **BentoML**: framework-agnostic — containerize models, REST API, batching — easy deployment
- **Patterns**: blue-green deployment, canary releases, shadow mode (run new model alongside old, compare)

### 13.3 Feature Stores
- **Purpose**: centralized feature repository — ensure consistency between training and serving — feature versioning, lineage
- **Feast**: open source — offline (batch) and online (low-latency) store — integrates with data warehouses
- **Key concepts**: feature definitions, point-in-time correctness (avoid future leakage), feature freshness, materialization
- **Online vs offline**: offline for training (batch), online for serving (sub-ms latency) — materialization pipelines keep in sync

### 13.4 Data Versioning & Pipelines
- **DVC (Data Version Control)**: Git for data — track large files, pipeline DAGs, experiment management — storage-agnostic
- **LakeFS**: Git-like operations on data lakes — branching, merging, diffing data — zero-copy
- **Pipeline orchestration**: Airflow, Prefect, Dagster, Kubeflow Pipelines — DAG-based workflow management
- **Feature engineering**: great features > great models — domain knowledge is critical — automate pipelines for reproducibility

### 13.5 Monitoring & Observability
- **Data drift**: input distribution changes — detect with KS test, PSI, MMD — retrain trigger
- **Concept drift**: P(Y|X) changes — performance degradation — harder to detect without labels
- **Model monitoring**: track prediction distributions, latency, error rates, feature importance stability
- **Tools**: Evidently (open source), Fiddler, WhyLabs, Arize — drift detection, performance monitoring, explainability
- **Alerting**: set thresholds on metrics, automated retraining pipelines, human-in-the-loop for critical decisions

### 13.6 A/B Testing
- **Design**: randomly split traffic — treatment (new model) vs control (old model) — measure business metrics
- **Statistical significance**: p-value < 0.05, confidence intervals, power analysis (sample size planning)
- **Multi-armed bandit**: Thompson sampling or UCB — adaptive allocation — faster convergence but harder statistical guarantees
- **Interleaving**: show results from both models intermixed — more sensitive than A/B for ranking tasks
- **Pitfalls**: novelty effects, sample ratio mismatch, multiple testing correction (Bonferroni, FDR)

---

## 14. Ethics, Fairness & Safety

### 14.1 Fairness
- **Demographic parity**: P(Y_hat=1|A=0) = P(Y_hat=1|A=1) — equal positive rates across groups — may conflict with accuracy
- **Equalized odds**: P(Y_hat=1|Y=1,A=0) = P(Y_hat=1|Y=1,A=1) AND same for Y=0 — equal TPR and FPR
- **Equal opportunity**: relaxation of equalized odds — only require equal TPR
- **Individual fairness**: similar individuals get similar predictions — Lipschitz condition on predictions w.r.t. task-relevant similarity
- **Calibration**: P(Y=1|Y_hat=p, A=a) = p for all groups — calibration can conflict with equalized odds (impossibility theorem)
- **Pre-processing**: reweight/resample data, learn fair representations — remove sensitive information
- **In-processing**: constrained optimization — add fairness constraints to loss function — adversarial debiasing
- **Post-processing**: adjust thresholds per group to achieve desired fairness metric

### 14.2 Explainability
- **SHAP (SHapley Additive exPlanations)**: game-theoretic feature attribution — phi_i = sum over coalitions of marginal contribution of feature i — additive: f(x) = phi_0 + sum phi_i — TreeSHAP (exact, polynomial time for trees), KernelSHAP (model-agnostic, approximate)
- **LIME (Local Interpretable Model-agnostic Explanations)**: fit local linear model around prediction — perturb input, observe output changes — interpretable surrogate — any model
- **Integrated Gradients**: attribution along path from baseline to input — IG_i = (x_i - x'_i) * integral_{alpha=0}^{1} (dF/dx_i)(x' + alpha(x-x')) d_alpha — satisfies completeness axiom
- **Attention visualization**: attention weights as (rough) proxy for importance — controversial: attention != explanation (Jain & Wallace 2019), but informative when used carefully
- **Concept-based**: TCAV (Testing with Concept Activation Vectors) — test sensitivity to human-defined concepts
- **Mechanistic interpretability**: reverse-engineer neural network internals — circuits, superposition, features — Anthropic's work on toy models and real transformers

### 14.3 Adversarial Robustness
- **Adversarial examples**: small perturbations that fool models — x_adv = x + delta where ||delta|| < epsilon
- **FGSM**: delta = epsilon * sign(grad_x L(x, y)) — single step, fast — PGD: iterative FGSM with projection
- **Certified defenses**: provably robust within epsilon-ball — randomized smoothing (Gaussian noise -> certified L2 radius)
- **Adversarial training**: augment training with adversarial examples — most effective empirical defense — reduces clean accuracy
- **Robustness-accuracy tradeoff**: inherent tension — more robust models are less accurate on clean data (Tsipras et al. 2019)
- **LLM attacks**: jailbreaking, prompt injection, indirect prompt injection — red teaming — constitutional AI as defense

### 14.4 Differential Privacy
- **Definition**: for adjacent datasets D, D' (differing in one record): P(M(D) in S) <= exp(epsilon) * P(M(D') in S) + delta — (epsilon, delta)-DP
- **Mechanisms**: Gaussian noise (sigma proportional to sensitivity/epsilon), Laplace noise
- **DP-SGD**: clip per-sample gradients + add Gaussian noise to gradient sum — train neural nets with privacy guarantees
- **Privacy budget**: epsilon accumulates over queries — composition theorems — Renyi DP for tighter bounds
- **Practical considerations**: large epsilon (1-10) for utility, small epsilon (<1) for strong privacy — tension with model quality
- **Federated learning**: train on decentralized data — clients send gradients/updates, not data — combine with DP for privacy — FedAvg algorithm

---

## 15. Key Textbooks & References

### 15.1 Core Textbooks
- **Goodfellow, Bengio, Courville — "Deep Learning" (2016)**: foundational DL textbook — backprop, CNNs, RNNs, optimization, regularization, generative models — freely available at deeplearningbook.org
- **Bishop — "Pattern Recognition and Machine Learning" (PRML, 2006)**: Bayesian perspective — graphical models, EM, kernel methods, mixture models — rigorous probabilistic framework — Bishop & Bishop "Deep Learning" (2024) is the updated version
- **Murphy — "Probabilistic Machine Learning" (PML, 2022/2023)**: modern, comprehensive — two volumes (Intro + Advanced) — covers classical ML through modern DL — Bayesian deep learning, generative models — freely available
- **Sutton & Barto — "Reinforcement Learning: An Introduction" (2nd ed, 2018)**: definitive RL textbook — tabular methods through function approximation — freely available online
- **Hastie, Tibshirani, Friedman — "Elements of Statistical Learning" (ESL, 2009)**: statistical learning theory — linear methods, trees, ensemble, kernel smoothing, high-dimensional — mathematical rigor — freely available

### 15.2 Supplementary References
- **Shalev-Shwartz & Ben-David — "Understanding Machine Learning" (2014)**: learning theory — PAC, VC dimension, convex optimization — rigorous theoretical foundations
- **Boyd & Vandenberghe — "Convex Optimization" (2004)**: optimization foundations — convexity, duality, algorithms — essential for understanding ML optimization
- **Vaswani et al. — "Attention Is All You Need" (2017)**: original transformer paper — self-attention, multi-head attention, positional encoding
- **Brown et al. — "Language Models are Few-Shot Learners" (GPT-3, 2020)**: scaling, in-context learning, few-shot prompting
- **Rombach et al. — "High-Resolution Image Synthesis with Latent Diffusion Models" (2022)**: Stable Diffusion paper — latent space diffusion
- **Gu & Dao — "Mamba: Linear-Time Sequence Modeling with Selective State Spaces" (2023)**: selective SSM, hardware-aware design
- **Zhang et al. — "Dive into Deep Learning" (d2l.ai)**: interactive textbook with code — PyTorch, TensorFlow, JAX — excellent for implementation

### 15.3 Key Conferences & Journals
- **ML**: NeurIPS, ICML, ICLR, AAAI, JMLR, MLSys
- **Vision**: CVPR, ICCV, ECCV
- **NLP**: ACL, EMNLP, NAACL
- **Robotics**: CoRL, RSS, ICRA
- **Preprints**: arXiv (cs.LG, cs.CV, cs.CL, cs.AI, stat.ML)

---

## Quick Reference: When to Use What

| Problem | First Try | Scale Up |
|---------|-----------|----------|
| Tabular classification | XGBoost/LightGBM | + feature engineering, stacking |
| Tabular regression | XGBoost/LightGBM | + target transforms, ensembles |
| Image classification | ResNet/EfficientNet | ViT/Swin + pre-training |
| Object detection | YOLOv8/YOLO11 | DINO/Co-DETR |
| Segmentation | U-Net | SAM + fine-tune |
| Text classification | Fine-tune BERT/RoBERTa | LLM few-shot |
| Text generation | GPT/LLaMA fine-tune | RAG + larger model |
| Time series | LightGBM + lag features | PatchTST, TFT |
| Recommendation | Matrix factorization | Two-tower + GNN |
| Graph tasks | GCN/GAT | Graph Transformer |
| RL (discrete) | DQN/Rainbow | PPO |
| RL (continuous) | SAC/TD3 | Model-based (Dreamer) |
| Anomaly detection | Isolation Forest | Autoencoder/VAE |
| Small data | Gaussian Process | Pre-trained + transfer |
