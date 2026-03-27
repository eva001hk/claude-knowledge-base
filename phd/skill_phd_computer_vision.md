---
name: Top 10 University PhD-Level Computer Vision Knowledge
description: Top 10 uni PhD — image processing, CNNs, object detection, segmentation, ADAS, dashcam analytics, LPR, anomaly detection, 3D vision, video understanding
type: feedback
---

# Top 10 University PhD-Level Computer Vision Knowledge Base

**Curriculum internalized from:** MIT, Stanford, CMU, Berkeley, University of Toronto, Oxford, ETH Zurich, Georgia Tech, Caltech, University of Michigan

---

## 1. Image Processing Foundations

### Convolution & Filtering
- **2D Convolution**: `(I * K)(x,y) = sum_m sum_n I(x-m, y-n) * K(m,n)` — foundation of all spatial filtering
- **Separable filters**: A 2D kernel K = v * h^T can be decomposed into two 1D passes: O(k) instead of O(k^2) per pixel
- **Gaussian filter**: `G(x,y) = (1 / 2*pi*sigma^2) * exp(-(x^2+y^2) / (2*sigma^2))` — smoothing, noise reduction, scale-space
  - Truncate at 3*sigma typically; sigma controls blur radius
  - Cascaded Gaussians: `G(sigma1) * G(sigma2) = G(sqrt(sigma1^2 + sigma2^2))`
- **Sobel operator**: Gradient approximation, combines smoothing + differentiation
  - Gx = [[-1,0,1],[-2,0,2],[-1,0,1]], Gy = Gx^T
  - Gradient magnitude: `|G| = sqrt(Gx^2 + Gy^2)`, direction: `theta = atan2(Gy, Gx)`
- **Laplacian**: Second derivative, `nabla^2 f = d^2f/dx^2 + d^2f/dy^2`, kernel [[0,1,0],[1,-4,1],[0,1,0]]
- **Laplacian of Gaussian (LoG)**: Combine smoothing + edge detection, approximated by Difference of Gaussians (DoG)
- **Bilateral filter**: Edge-preserving smoothing — weights combine spatial AND intensity proximity
  - `BF[I]_p = (1/W_p) * sum_q G_s(||p-q||) * G_r(|I_p - I_q|) * I_q`
  - Spatial Gaussian G_s, range Gaussian G_r — preserves edges while smoothing flat regions
  - O(n^2) per pixel naive; fast bilateral filter uses piecewise-linear approximation
- **Non-local means**: Patch-based denoising, compares patches not individual pixels
- **Guided filter**: O(n) edge-preserving filter using a guidance image, no gradient reversal artifacts

### Edge Detection
- **Canny edge detector** (multi-stage):
  1. Gaussian smoothing (suppress noise)
  2. Gradient computation (Sobel)
  3. Non-maximum suppression (thin edges to 1px)
  4. Double thresholding (strong/weak edges)
  5. Edge tracking by hysteresis (connect weak to strong)
- **Zero-crossing of LoG**: Edges at zero-crossings of Laplacian of Gaussian
- **Structured edge detection (SE)**: Random forest on gradient channels — fast and accurate

### Morphological Operations
- **Erosion**: `(A ominus B)(x,y) = min over (i,j) in B of A(x+i, y+j)` — shrinks foreground
- **Dilation**: `(A oplus B)(x,y) = max over (i,j) in B of A(x+i, y+j)` — expands foreground
- **Opening**: Erosion then dilation — removes small noise
- **Closing**: Dilation then erosion — fills small holes
- **Top-hat transform**: `I - opening(I)` — extracts bright features on dark background
- **Morphological gradient**: `dilation(I) - erosion(I)` — edge detection alternative
- **Hit-or-miss transform**: Pattern matching with structuring element pairs

### Histogram & Color
- **Histogram equalization**: CDF-based intensity remapping for contrast enhancement
  - `s = T(r) = (L-1) * CDF(r)` where L = number of levels
  - CLAHE (Contrast Limited Adaptive HE): tile-based with clip limit to prevent over-amplification
- **Color spaces**:
  - **RGB**: Device-dependent, additive, not perceptually uniform
  - **HSV/HSL**: Hue-Saturation-Value, intuitive for color selection, singularity at V=0
  - **YUV/YCbCr**: Luminance + chrominance, used in video compression (4:2:0 subsampling)
  - **LAB (CIELAB)**: Perceptually uniform, L* = lightness, a* = green-red, b* = blue-yellow
  - **LUV**: Alternative perceptually uniform space, better for additive color mixing
- **White balance**: Von Kries adaptation, gray world assumption, illuminant estimation

### Image Pyramids
- **Gaussian pyramid**: Successive Gaussian blur + downsampling by 2x
- **Laplacian pyramid**: Difference between Gaussian levels — bandpass decomposition, used in blending
- **Steerable pyramids**: Oriented subbands, rotation-invariant decomposition
- **Scale-space theory** (Lindeberg): Gaussian is the unique kernel satisfying scale-space axioms (no spurious extrema creation)

### Hough Transform
- **Line detection**: Parameterize as `rho = x*cos(theta) + y*sin(theta)`, vote in (rho, theta) space
- **Circle detection**: 3D parameter space (cx, cy, r), or gradient-based reduction to 2D
- **Generalized Hough Transform**: Arbitrary shape detection using R-table
- **Probabilistic Hough**: Random sampling for efficiency, OpenCV HoughLinesP

### Feature Detection & Description
- **Harris corner detector**: `M = sum w(x,y) [[Ix^2, IxIy],[IxIy, Iy^2]]`, response `R = det(M) - k*trace(M)^2`
  - Corner: both eigenvalues large; edge: one large; flat: both small
- **Shi-Tomasi**: `R = min(lambda1, lambda2)` — better for tracking (Good Features to Track)
- **SIFT** (Scale-Invariant Feature Transform):
  1. Scale-space extrema detection via DoG pyramid
  2. Keypoint localization (sub-pixel via Taylor expansion)
  3. Orientation assignment (gradient histogram, 36 bins)
  4. Descriptor: 4x4 grid of 8-bin orientation histograms = 128-D vector
  - Invariant to scale, rotation, partially to illumination and viewpoint
- **SURF**: Approximated SIFT using box filters + integral images, Hessian-based detector, 64-D descriptor
- **ORB** (Oriented FAST and Rotated BRIEF):
  - FAST keypoint detector + Harris corner measure for ranking
  - Steered BRIEF descriptor (rotation-invariant binary descriptor)
  - Binary descriptor: Hamming distance, extremely fast matching
  - 256-bit descriptor, ~10x faster than SURF
- **AKAZE**: Accelerated KAZE, nonlinear scale space (preserves edges better than Gaussian), binary descriptor
- **SuperPoint** (DeTone et al.): Self-supervised CNN keypoint detector + descriptor, MagicPoint pre-training on synthetic shapes
- **SuperGlue**: GNN-based feature matching with attention, learned outlier rejection

### Homography & Geometric Transforms
- **Homography**: 3x3 projective transformation, 8 DOF, `x' = Hx` (homogeneous coords)
- **RANSAC**: Robust estimation — sample minimal set, count inliers, iterate
  - Iterations needed: `k = log(1-p) / log(1-(1-e)^n)` where p = success prob, e = outlier ratio, n = min samples
  - MAGSAC: marginalized sample consensus — weighted scoring without hard threshold
- **Affine transform**: 6 DOF (rotation, scale, shear, translation), preserves parallel lines
- **Perspective transform**: 8 DOF, preserves straight lines only
- **Essential matrix**: `x'^T E x = 0`, encodes rotation + translation (calibrated cameras), 5 DOF
- **Fundamental matrix**: `x'^T F x = 0`, uncalibrated, 7 DOF, `F = K'^{-T} E K^{-1}`

---

## 2. CNN Architectures

### Evolution & Key Innovations
- **LeNet-5** (LeCun 1998): 5 layers, 60K params, MNIST digit recognition
  - Conv -> Pool -> Conv -> Pool -> FC -> FC -> Output
  - Sigmoid/tanh activations, average pooling
- **AlexNet** (Krizhevsky 2012): ImageNet breakthrough, 60M params, 8 layers
  - ReLU activation (solved vanishing gradient), dropout regularization
  - Data augmentation (crops, flips, PCA color jitter), GPU training (2x GTX 580)
  - Local Response Normalization (LRN) — largely replaced by BatchNorm
- **VGGNet** (Simonyan & Zisserman 2014): Deep and simple — all 3x3 convs
  - VGG-16: 138M params, 16 weight layers
  - Key insight: two 3x3 convs = one 5x5 receptive field with fewer params and more nonlinearity
  - Still widely used as feature extractor / backbone
- **GoogLeNet/Inception** (Szegedy 2014): 22 layers, 5M params (efficient!)
  - **Inception module**: Parallel 1x1, 3x3, 5x5 convs + 3x3 maxpool, concatenated
  - 1x1 convolutions as bottleneck for dimensionality reduction before expensive convs
  - Auxiliary classifiers for gradient flow (removed in later versions)
  - Inception-v2/v3: factorized convolutions (5x5 -> two 3x3, nxn -> 1xn + nx1), label smoothing, BN
  - Inception-v4 / Inception-ResNet: combined with residual connections

### Residual Networks & Beyond
- **ResNet** (He et al. 2015): Skip connections enable training 100+ layer networks
  - **Residual block**: `y = F(x) + x` — learn residual F(x) = H(x) - x instead of H(x)
  - **Identity mapping** (ResNet-v2): Pre-activation — BN -> ReLU -> Conv -> BN -> ReLU -> Conv
  - **Bottleneck block**: 1x1 (reduce) -> 3x3 -> 1x1 (expand) — 256-d to 64-d to 256-d
  - ResNet-50: 25.6M params; ResNet-152: 60M params
  - Why it works: Gradient can flow directly through skip connections; effectively an ensemble of shallow networks
  - **ResNeXt**: Grouped convolutions — "cardinality" as new dimension (32x4d)
- **DenseNet** (Huang et al. 2017): Dense connections — each layer receives all previous feature maps
  - `x_l = H_l([x_0, x_1, ..., x_{l-1}])` — concatenation not addition
  - Growth rate k: each layer adds k feature maps
  - Transition layers: 1x1 conv + 2x2 avg pool for downsampling
  - Feature reuse, fewer params than ResNet for same performance
- **EfficientNet** (Tan & Le 2019): Compound scaling — simultaneously scale depth, width, resolution
  - `depth: d = alpha^phi`, `width: w = beta^phi`, `resolution: r = gamma^phi`
  - Subject to `alpha * beta^2 * gamma^2 ≈ 2` (FLOPS roughly double)
  - NAS-searched base architecture (EfficientNet-B0) with MBConv blocks
  - EfficientNet-B7: 66M params, 84.3% top-1 on ImageNet
  - EfficientNetV2: Progressive learning (small image -> large), Fused-MBConv in early stages
- **ConvNeXt** (Liu et al. 2022): Modernized ResNet to compete with Vision Transformers
  - Key changes: patchify stem (4x4, stride 4), inverted bottleneck, depthwise conv, larger kernel (7x7), fewer activation/norm, LayerNorm instead of BatchNorm, GELU instead of ReLU
  - ConvNeXt-T/S/B/L competitive with Swin Transformer at similar FLOPs

### Lightweight Architectures
- **MobileNet-v1** (Howard 2017): Depthwise separable convolutions
  - Standard conv: `D_K * D_K * M * N * D_F * D_F` — depthwise separable: `D_K * D_K * M * D_F * D_F + M * N * D_F * D_F`
  - Reduction factor: `1/N + 1/D_K^2` — for 3x3 conv, ~8-9x reduction
  - Width multiplier alpha, resolution multiplier rho for size/accuracy tradeoff
- **MobileNet-v2** (Sandler 2018): Inverted residuals with linear bottleneck
  - Thin -> Expand (1x1) -> Depthwise (3x3) -> Project (1x1, linear) -> Thin
  - Residual connection on narrow layers (information preserved in low-dim)
  - ReLU6 activation: `min(max(0, x), 6)` — quantization-friendly
- **MobileNet-v3**: NAS-searched + NetAdapt for platform-aware optimization, SE blocks, h-swish
- **ShuffleNet** (Zhang et al. 2018): Channel shuffle after group convolution to enable cross-group info flow
  - ShuffleNet-v2: Direct metric optimization (FLOPs != latency), 4 practical guidelines
- **GhostNet**: Ghost module — generate feature maps via cheap linear operations from a few intrinsic features

### Neural Architecture Search (NAS)
- **DARTS**: Differentiable architecture search — continuous relaxation of discrete architecture choices
  - `o(x) = sum_k (exp(alpha_k) / sum_j exp(alpha_j)) * o_k(x)` — softmax over operations
  - Bilevel optimization: weights on training set, architecture params on validation
- **ProxylessNAS**: Search directly on target task/hardware, latency in loss function
- **Once-for-All (OFA)**: Train one super-network, sample sub-networks without retraining
- **Hardware-aware NAS**: Latency tables, FLOPs constraints, memory budgets

### Key Training Techniques
- **Batch Normalization**: `hat{x} = (x - mu_B) / sqrt(sigma_B^2 + epsilon)`, then `y = gamma * hat{x} + beta`
  - Reduces internal covariate shift, allows higher learning rate, regularization effect
- **Data augmentation**: RandomCrop, HorizontalFlip, ColorJitter, Cutout, Mixup (`x = lambda*x_i + (1-lambda)*x_j`), CutMix, RandAugment, AutoAugment
- **Label smoothing**: `y_smooth = (1-epsilon)*y_hot + epsilon/K` — prevents overconfident predictions
- **Knowledge distillation**: `L = alpha*L_CE(y, p_s) + (1-alpha)*T^2*KL(p_t/T || p_s/T)` — soft targets from teacher
- **Stochastic depth**: Randomly drop residual blocks during training (survival probability linearly decays)
- **Learning rate schedules**: Step decay, cosine annealing (`lr = lr_min + 0.5*(lr_max-lr_min)*(1+cos(pi*t/T))`), warmup + cosine, one-cycle

---

## 3. Object Detection

### Two-Stage Detectors (Region-Based)
- **R-CNN** (Girshick 2014):
  1. Selective Search -> ~2000 region proposals
  2. Warp each to 227x227, extract CNN features (AlexNet)
  3. SVM classifier per class + bounding box regressor
  - Slow: CNN forward pass per proposal (~47s per image)
- **Fast R-CNN** (Girshick 2015):
  - Single CNN pass on entire image, RoI pooling to extract fixed-size features per proposal
  - Multi-task loss: classification (softmax) + bbox regression (smooth L1)
  - `L = L_cls(p, u) + lambda * [u >= 1] * L_loc(t^u, v)` where u = class, v = gt bbox
  - Smooth L1: `0.5*x^2 if |x|<1, |x|-0.5 otherwise` — less sensitive to outliers than L2
  - ~9x faster than R-CNN (training), 213x faster (test)
- **Faster R-CNN** (Ren et al. 2015): Replace selective search with Region Proposal Network (RPN)
  - RPN: sliding window on feature map, predict objectness + bbox offsets at each location
  - Anchors: multiple scales (128, 256, 512) x aspect ratios (1:1, 1:2, 2:1) = 9 anchors per location
  - RPN + detector share convolutional backbone — alternating training or joint training
  - Two-stage: RPN proposals -> RoI Pooling -> classifier + bbox regressor
  - **RoI Align** (Mask R-CNN): Bilinear interpolation instead of quantized RoI Pooling — eliminates misalignment
- **Cascade R-CNN** (Cai & Vasconcelos 2018): Multi-stage refinement with increasing IoU thresholds
  - Stage 1: IoU=0.5, Stage 2: IoU=0.6, Stage 3: IoU=0.7
  - Each stage refines proposals from previous stage — better high-quality detections
- **Feature Pyramid Network (FPN)** (Lin et al. 2017):
  - Top-down pathway + lateral connections for multi-scale feature maps
  - Bottom-up: ResNet stages {C2,C3,C4,C5}, top-down: {P5,P4,P3,P2} via 1x1 conv + 2x upsample + add
  - Each level detects objects at different scales
  - **PANet** (Path Aggregation): Bottom-up path augmentation after FPN
  - **BiFPN** (EfficientDet): Weighted bidirectional FPN with learnable fusion weights

### One-Stage Detectors
- **YOLO v1** (Redmon et al. 2016): Single-shot, divide image into SxS grid
  - Each cell predicts B bounding boxes (x, y, w, h, confidence) + C class probabilities
  - `confidence = Pr(Object) * IoU(pred, gt)`
  - Fast (45 FPS) but poor localization, max 1 object per cell
- **YOLO v2 (YOLO9000)**: Batch normalization, anchor boxes, multi-scale training, Darknet-19, passthrough layer
- **YOLO v3**: Darknet-53 (residual blocks), 3-scale detection (FPN-like), binary cross-entropy per class (multi-label)
- **YOLO v4**: CSPDarknet53, SPP, PANet, Mish activation, mosaic augmentation, CIoU loss, self-adversarial training
- **YOLO v5**: PyTorch implementation (Ultralytics), auto-anchor, focus layer, CSP bottleneck
- **YOLO v7**: E-ELAN (extended efficient layer aggregation), model reparameterization, coarse-to-fine label assignment
- **YOLO v8**: Anchor-free, decoupled head (separate cls/reg branches), C2f module, distribution focal loss
  - Unified framework: detection, segmentation, pose, classification, tracking
- **SSD** (Liu et al. 2016): Multi-scale feature maps from VGG, default boxes at each scale
  - 6 feature maps of decreasing resolution, each predicts offsets + confidences
  - Hard negative mining (3:1 neg/pos ratio), data augmentation critical
- **RetinaNet** (Lin et al. 2017): FPN backbone + **focal loss** for class imbalance
  - **Focal loss**: `FL(p_t) = -alpha_t * (1 - p_t)^gamma * log(p_t)`
  - gamma = 2 focuses on hard examples; easy negatives (p_t >> 0.5) are down-weighted
  - Solved foreground-background class imbalance that made one-stage detectors inferior

### Anchor-Free Detectors
- **CenterNet** (Objects as Points): Detect center point via heatmap, regress size directly
  - Keypoint estimation: predict heatmap, offset, size — no NMS needed
  - Gaussian kernel for ground truth heatmap generation
- **FCOS** (Fully Convolutional One-Stage): Per-pixel prediction of (l, t, r, b) distances to bbox edges
  - Multi-level prediction with centerness branch to suppress low-quality detections
  - `centerness = sqrt(min(l,r)/max(l,r) * min(t,b)/max(t,b))`
- **CornerNet**: Detect top-left and bottom-right corners, group via embedding vectors
- **ATSS** (Adaptive Training Sample Selection): Automatically select positive/negative based on IoU statistics

### Transformer-Based Detection
- **DETR** (Carion et al. 2020): End-to-end detection with transformers — no anchors, no NMS
  - CNN backbone -> flatten -> transformer encoder -> transformer decoder (with learned object queries)
  - Bipartite matching loss (Hungarian algorithm) for set prediction
  - `L_match = lambda_cls * L_cls + lambda_box * L_box + lambda_giou * L_giou`
  - 100 object queries, parallel decoding, simple but slow convergence
- **Deformable DETR**: Deformable attention — attend to small set of sampling points, not all pixels
  - Multi-scale deformable attention, 10x faster convergence than DETR
- **DINO** (DETR with Improved deNoising anchOr boxes): Contrastive denoising, anchor box initialization, mixed query selection
- **RT-DETR**: Real-time DETR — efficient hybrid encoder, IoU-aware query selection

### Evaluation Metrics
- **IoU** (Intersection over Union): `IoU = |A ∩ B| / |A ∪ B|`
- **GIoU**: `GIoU = IoU - |C \ (A ∪ B)| / |C|` where C = smallest enclosing box
- **DIoU**: Adds center distance penalty; **CIoU**: Adds aspect ratio consistency
- **NMS** (Non-Maximum Suppression): Greedy, sort by confidence, suppress overlapping (IoU > threshold)
  - **Soft-NMS**: Decay scores instead of hard suppression: `s_i = s_i * exp(-IoU^2 / sigma)`
  - **DIoU-NMS**: Use DIoU instead of IoU for suppression criterion
- **mAP** (mean Average Precision):
  - AP = area under precision-recall curve (for each class)
  - mAP = mean AP across all classes
  - COCO: mAP@[0.5:0.95] (average over IoU thresholds 0.5 to 0.95, step 0.05)
  - PASCAL VOC: mAP@0.5 (single IoU threshold)
  - AP_S, AP_M, AP_L: Small (<32^2), Medium (32^2-96^2), Large (>96^2) objects

### Bounding Box Regression
- **Parameterization**: `t_x = (x - x_a)/w_a, t_y = (y - y_a)/h_a, t_w = log(w/w_a), t_h = log(h/h_a)`
- **Loss functions**: Smooth L1, IoU loss, GIoU loss, DIoU loss, CIoU loss
- **CIoU loss**: `L_CIoU = 1 - IoU + rho^2(b, b_gt)/c^2 + alpha*v`
  - v = (4/pi^2) * (atan(w_gt/h_gt) - atan(w/h))^2, alpha = v / ((1-IoU) + v)

---

## 4. Semantic/Instance/Panoptic Segmentation

### Semantic Segmentation (pixel-level classification)
- **FCN** (Long et al. 2015): Replace FC layers with 1x1 convs — fully convolutional
  - FCN-32s, FCN-16s, FCN-8s: skip connections from earlier layers for finer predictions
  - Upsampling via transposed convolution (learnable) or bilinear interpolation
  - **Transposed convolution**: `output_size = (input_size - 1) * stride - 2*padding + kernel_size`
  - Checkerboard artifacts from transposed convolution — use resize + conv instead
- **U-Net** (Ronneberger 2015): Encoder-decoder with skip connections (concatenation)
  - Symmetric architecture: contracting path (downsampling) + expansive path (upsampling)
  - Skip connections preserve spatial detail lost in downsampling
  - Originally for biomedical image segmentation, now ubiquitous
  - **U-Net++**: Dense skip connections (nested U-Nets), deep supervision
  - **Attention U-Net**: Attention gates on skip connections to focus on relevant features
  - **nnU-Net**: Self-configuring U-Net that adapts architecture/training to dataset

### DeepLab Family
- **DeepLab v1**: Atrous (dilated) convolution + CRF post-processing
  - **Atrous convolution**: Insert zeros between filter weights — increase receptive field without reducing resolution
  - `y[i] = sum_k x[i + r*k] * w[k]` where r = dilation rate
  - Effective kernel size: `k_eff = k + (k-1)*(r-1)`
- **DeepLab v2**: Atrous Spatial Pyramid Pooling (ASPP) — parallel atrous convs at multiple rates
  - ASPP: rates {6, 12, 18, 24} capture multi-scale context
  - ResNet-101 backbone, CRF post-processing
- **DeepLab v3**: Improved ASPP with image-level features (global average pooling branch)
  - Batch normalization in ASPP, no CRF needed
  - Multi-grid: different dilation rates within a ResNet block
- **DeepLab v3+**: Encoder-decoder with atrous separable convolution
  - Decoder: upsample encoder output, concatenate with low-level features, refine
  - Xception backbone with depthwise separable convolutions
  - Modified aligned Xception: deeper, all max pooling -> stride conv, extra BN+ReLU after depthwise

### Instance Segmentation
- **Mask R-CNN** (He et al. 2017): Faster R-CNN + mask prediction branch
  - Per-instance binary mask: 28x28 per RoI, one mask per class
  - RoI Align (bilinear interpolation) critical for mask quality
  - Multi-task loss: `L = L_cls + L_box + L_mask`
  - Mask branch: small FCN (4 conv + 1 deconv) applied to each RoI
  - Decoupled mask and class prediction (binary masks, not multi-class)
- **YOLACT** (You Only Look At CoefficienTs): Real-time instance segmentation
  - Generate prototype masks (global) + per-instance coefficients -> linear combination
  - `mask_i = sigma(sum_k c_{i,k} * p_k)` — fast assembly via matrix multiply
- **SOLOv2**: Segment Objects by LOcations — direct instance mask prediction by position
  - Dynamic convolutions: kernel predicted per instance, applied to mask feature
- **CondInst**: Conditional convolutions — instance-aware mask head with dynamic filters
- **Mask2Former**: Unified architecture for semantic, instance, and panoptic segmentation
  - Masked attention: restrict cross-attention to predicted mask regions
  - Wins across all three segmentation tasks

### Panoptic Segmentation
- Unifies semantic (stuff: sky, road, grass) + instance (things: car, person) segmentation
- **Panoptic Quality (PQ)**: `PQ = (sum_{(p,g) matched} IoU(p,g)) / (|TP| + 0.5*|FP| + 0.5*|FN|)`
  - PQ = SQ (segmentation quality) * RQ (recognition quality)
- **Panoptic FPN**: FPN + semantic segmentation head + Mask R-CNN instance head, merge with heuristic
- **Panoptic-DeepLab**: Bottom-up approach, instance centers + offsets + semantic segmentation
- **MaskFormer / Mask2Former**: Transformer-based, unified set prediction for all segmentation types

### Segment Anything Model (SAM)
- **Architecture**: ViT encoder (MAE pre-trained) + prompt encoder + lightweight mask decoder
- **Prompts**: Points, boxes, masks, text — flexible input
- **Training**: SA-1B dataset (1B masks, 11M images) — data engine with model-in-the-loop annotation
- **Zero-shot transfer**: Generalizes to new domains without fine-tuning
- **SAM 2**: Extended to video — memory attention for temporal consistency, streaming architecture
- **Efficient SAM / MobileSAM / FastSAM**: Lightweight variants for edge deployment

### Loss Functions for Segmentation
- **Cross-entropy**: `L = -sum_c y_c * log(p_c)` — standard per-pixel classification loss
- **Weighted cross-entropy**: Class weights inversely proportional to frequency
- **Dice loss**: `L_dice = 1 - (2*|P ∩ G| + epsilon) / (|P| + |G| + epsilon)` — handles class imbalance
  - Soft Dice: use predicted probabilities instead of hard predictions
- **Focal loss**: Down-weight easy examples, focus on hard pixels
- **Boundary loss**: Distance transform-based, penalizes boundary errors
- **Lovasz-Softmax**: Convex surrogate for IoU optimization (submodular set function)
- **Tversky loss**: Generalization of Dice with alpha/beta controlling FP/FN penalty

### Evaluation Metrics
- **mIoU** (mean Intersection over Union): Standard metric for semantic segmentation
  - `IoU_c = TP_c / (TP_c + FP_c + FN_c)`, mIoU = mean over classes
- **Pixel accuracy**: Simple but biased toward majority class
- **Frequency-weighted IoU**: Weight IoU by class frequency
- **Boundary F1**: Evaluate boundary quality specifically
- **PQ, SQ, RQ**: For panoptic segmentation (defined above)

---

## 5. Video Understanding

### Optical Flow
- **Definition**: Dense pixel-wise motion field between consecutive frames
  - `I(x, y, t) = I(x + u, y + v, t + dt)` — brightness constancy assumption
  - Taylor expansion -> `I_x*u + I_y*v + I_t = 0` — one equation, two unknowns (aperture problem)
- **Lucas-Kanade** (sparse): Assume constant flow in local window, least squares
  - `[u, v]^T = (A^T A)^{-1} A^T b` where A = [Ix, Iy] per pixel in window, b = -It
  - Good features: Harris corners (eigenvalues of A^T A both large)
  - Pyramidal LK: Coarse-to-fine for large displacements
- **Horn-Schunck** (dense): Global smoothness constraint
  - Minimize `E = integral (I_x*u + I_y*v + I_t)^2 + alpha*(|grad u|^2 + |grad v|^2)`
  - Iterative Gauss-Seidel/Jacobi solver
- **Farneback**: Polynomial expansion-based dense flow, OpenCV default
- **FlowNet / FlowNet2.0**: First CNN for optical flow, encoder-decoder with correlation layer
- **PWC-Net**: Pyramid, Warping, Cost volume — lightweight and accurate
- **RAFT** (Recurrent All-Pairs Field Transforms): State-of-the-art optical flow
  - All-pairs correlation volume (4D), iterative updates via ConvGRU
  - Multi-scale correlation lookup (not pyramid), recurrent refinement (12-32 iterations)
  - EPE (End-Point Error): `sqrt((u_pred - u_gt)^2 + (v_pred - v_gt)^2)`
- **GMFlow**: Transformer-based flow with global matching
- **VideoFlow**: Temporal propagation for consistent multi-frame flow

### Action Recognition
- **Two-Stream Networks** (Simonyan & Zisserman 2014): Spatial stream (RGB) + temporal stream (optical flow), late fusion
- **C3D**: 3D convolutions on video clips (3x3x3 kernels), learns spatiotemporal features
- **I3D** (Inflated 3D): Inflate 2D Inception weights to 3D — transfer ImageNet pre-training
  - Two-stream I3D: RGB + optical flow streams with 3D convs
- **R(2+1)D**: Factorize 3D conv into spatial 2D + temporal 1D — more nonlinearity, easier optimization
- **SlowFast** (Feichtenhofer et al. 2019):
  - Slow pathway: low frame rate (e.g., 4 fps), large channel capacity — captures spatial semantics
  - Fast pathway: high frame rate (e.g., 32 fps), lightweight (1/8 channels) — captures motion
  - Lateral connections: Fast -> Slow (temporal stride + channel transform)
- **TimeSformer**: Divided space-time attention — separate spatial and temporal attention
  - Variants: joint, divided, sparse attention patterns
- **Video Swin Transformer**: Shifted window attention extended to 3D
- **VideoMAE**: Masked autoencoder for video — 90%+ masking ratio works due to temporal redundancy
- **X-CLIP / VideoCLIP**: Video-language pre-training for zero-shot action recognition

### Video Object Detection & Tracking
- **SORT** (Simple Online Realtime Tracking): Kalman filter + Hungarian algorithm
  - State: [x, y, s, r, x_dot, y_dot, s_dot] (center, scale, aspect ratio, velocities)
  - Association: IoU-based cost matrix, Hungarian matching
- **DeepSORT**: SORT + appearance descriptor (Re-ID CNN) for association
  - Combined cost: `c = lambda * d_motion + (1-lambda) * d_appearance`
  - Mahalanobis distance for motion, cosine distance for appearance
  - Cascade matching: prioritize recently seen tracks
- **ByteTrack** (Zhang et al. 2022): Associate every detection box (including low-confidence)
  - First match high-confidence detections, then match low-confidence to remaining tracks
  - Simple yet state-of-the-art — key insight: low-score detections are often occluded objects
- **BoT-SORT**: Combines camera motion compensation (homography) + Kalman filter + Re-ID
- **OC-SORT**: Observation-centric SORT — better handling of occlusion with virtual trajectory
- **StrongSORT**: Enhanced DeepSORT with stronger Re-ID, EMA, NSA Kalman, AFLink, GSI
- **Multi-Object Tracking metrics**:
  - MOTA: `1 - (FN + FP + IDSW) / GT` — overall accuracy
  - MOTP: Average IoU of matched pairs — localization precision
  - IDF1: `2*IDTP / (2*IDTP + IDFP + IDFN)` — identity-aware F1
  - HOTA: Geometric mean of detection and association accuracy — balanced metric

### Temporal Modeling
- **Temporal Segment Networks (TSN)**: Sparse sampling from video, consensus across segments
- **Non-local Neural Networks**: Self-attention for capturing long-range dependencies in video
  - `y_i = (1/C(x)) * sum_j f(x_i, x_j) * g(x_j)` — pairwise feature interaction
- **TRN** (Temporal Relation Network): Multi-scale temporal relations between frames
- **Video Transformers**: Full self-attention over space-time tokens (expensive), various factorizations
- **Memory networks for video**: Compressed memory banks for long-term video understanding

---

## 6. 3D Computer Vision

### Stereo Vision & Depth Estimation
- **Epipolar geometry**: Corresponding points lie on epipolar lines — reduces 2D search to 1D
- **Stereo matching pipeline**: Rectification -> cost computation -> cost aggregation -> disparity optimization -> refinement
- **Disparity-depth relationship**: `Z = f * B / d` where f = focal length, B = baseline, d = disparity
- **Block matching**: SAD/SSD/NCC over windows, winner-take-all
- **Semi-global matching (SGM)**: Aggregate costs along multiple directions (8 or 16 paths)
  - `L_r(p, d) = C(p, d) + min(L_r(p-r, d), L_r(p-r, d-1)+P1, L_r(p-r, d+1)+P1, min_i L_r(p-r, i)+P2) - min_k L_r(p-r, k)`
  - P1: small disparity change penalty, P2: large disparity change penalty
- **CNN stereo**: DispNet, GC-Net (3D cost volume + 3D conv), PSMNet (spatial pyramid pooling + 3D hourglass)
  - **AANet**: Adaptive aggregation, no 3D convolutions — faster
  - **RAFT-Stereo**: RAFT architecture adapted for stereo, iterative refinement on correlation volume
  - **CREStereo**: Cascaded recurrent with adaptive group correlation
- **Monocular depth estimation**:
  - **Supervised**: MiDaS (relative depth, robust multi-dataset training), DPT (Dense Prediction Transformer), ZoeDepth (metric depth)
  - **Self-supervised**: Monodepth2 — photometric loss from stereo or temporal pairs
    - `L_p = alpha * SSIM(I, I') + (1-alpha) * |I - I'|` — appearance matching loss
    - Auto-masking for static scenes, minimum reprojection for occlusions
  - **Depth Anything**: Foundation model for monocular depth, semi-supervised on 62M images
  - **Metric3D**: Canonical camera transformation for metric depth across datasets

### Point Cloud Processing
- **PointNet** (Qi et al. 2017): Direct point cloud processing — per-point MLP + max pooling (symmetric function)
  - Input transform (T-Net: 3x3) -> MLP(64,64) -> Feature transform (64x64) -> MLP(64,128,1024) -> max pool -> global feature
  - Key insight: max pooling creates permutation invariance over unordered point sets
  - Classification: global feature -> MLP -> class scores
  - Segmentation: concatenate global + local features -> per-point scores
- **PointNet++** (Qi et al. 2017): Hierarchical feature learning on point sets
  - Set Abstraction: Farthest Point Sampling -> Ball Query/kNN -> PointNet on local groups
  - Multi-scale grouping (MSG) or multi-resolution grouping (MRG) for varying density
  - Feature propagation: interpolation + skip connections for segmentation
- **DGCNN**: Dynamic graph CNN — EdgeConv: construct kNN graph in feature space at each layer
  - `e_{ij} = h(x_i, x_j - x_i)` — edge features capture local geometry
- **Point Transformer**: Self-attention on point clouds with vector attention
  - `y_i = sum_j softmax(phi(x_i) - psi(x_j) + delta) * (alpha(x_j) + delta)`
  - Positional encoding delta from relative positions
- **KPConv**: Kernel Point Convolution — continuous convolution with deformable kernel points
- **MinkowskiNet**: Sparse convolution on voxelized point clouds — O(N) instead of O(V)
- **Point cloud registration**: ICP (Iterative Closest Point), RANSAC-based, DCP (Deep Closest Point)

### 3D Object Detection
- **VoxelNet** (Zhou et al. 2018): Voxelize point cloud -> 3D sparse conv -> 2D BEV conv -> detection
  - Voxel Feature Encoding (VFE): PointNet per voxel
- **PointPillars** (Lang et al. 2019): Organize points into vertical pillars (simplified voxels)
  - PointNet per pillar -> 2D pseudo-image -> 2D conv backbone -> SSD head
  - Fast: ~62 FPS, strong baseline for LiDAR detection
- **SECOND**: Sparse Embedded Convolutional Detection — sparse 3D convolutions for efficiency
- **CenterPoint**: Center-based 3D detection — detect centers, regress attributes
  - Heatmap prediction on BEV, regress (z, size, rotation, velocity)
- **PV-RCNN**: Point-Voxel fusion — voxel features + keypoint features from raw points
- **TransFusion**: Transformer-based LiDAR-camera fusion for 3D detection

### SLAM (Simultaneous Localization and Mapping)
- **Visual SLAM pipeline**: Feature extraction -> Feature matching -> Motion estimation -> Mapping -> Loop closure
- **ORB-SLAM** (Mur-Artal et al.): Feature-based, three parallel threads
  - Tracking: ORB features, motion model, local map tracking
  - Local mapping: Bundle adjustment on local keyframes
  - Loop closing: DBoW2 bag-of-words, similarity detection, pose graph optimization
  - ORB-SLAM2: Stereo + RGB-D support; ORB-SLAM3: IMU integration (visual-inertial)
- **LSD-SLAM**: Direct (photometric) semi-dense SLAM
  - No feature extraction — minimize photometric error directly
  - Semi-dense depth maps on high-gradient regions
- **DSO** (Direct Sparse Odometry): Direct + sparse, joint optimization of geometry and camera params
- **DROID-SLAM**: Deep learning + differentiable BA — dense, robust, accurate
  - Recurrent iterative updates to depth and pose via correlation volumes
- **Bundle Adjustment**: Jointly optimize 3D points + camera poses
  - `min sum_i sum_j ||x_{ij} - pi(C_j, X_i)||^2` — reprojection error minimization
  - Levenberg-Marquardt optimizer, sparse Schur complement for efficiency
- **Loop closure**: DBoW2 (bag of visual words), NetVLAD (CNN descriptor), geometric verification
- **Graph-based SLAM backend**: Pose graph optimization with g2o, GTSAM, or Ceres

### Structure from Motion (SfM)
- **Incremental SfM** (COLMAP): Initialize from 2-view, incrementally add images + triangulate + BA
- **Global SfM**: Estimate all rotations/translations simultaneously — faster but less robust
- **Multi-View Stereo (MVS)**: Dense reconstruction after SfM — patch matching, depth map fusion
- **3D Gaussian Splatting** (Kerbl et al. 2023): Real-time novel view synthesis
  - Represent scene as millions of 3D Gaussians with position, covariance, color (SH), opacity
  - Differentiable rasterization: project Gaussians to 2D, alpha-blending, tile-based sorting
  - Train via photometric loss: `L = (1-lambda)*L1 + lambda*L_SSIM`
  - Adaptive density control: clone, split, prune Gaussians during optimization
  - Real-time rendering (>100 FPS), competitive quality with NeRF
  - Extensions: 4D-GS (dynamic), SuGaR (mesh extraction), Mip-Splatting (anti-aliasing)

### Neural Radiance Fields (NeRF)
- **NeRF** (Mildenhall et al. 2020): MLP maps (x,y,z,theta,phi) -> (RGB, sigma)
  - Volume rendering: `C(r) = sum_i T_i * (1 - exp(-sigma_i * delta_i)) * c_i`
  - `T_i = exp(-sum_{j<i} sigma_j * delta_j)` — accumulated transmittance
  - Positional encoding: `gamma(p) = [sin(2^0*pi*p), cos(2^0*pi*p), ..., sin(2^{L-1}*pi*p), cos(2^{L-1}*pi*p)]`
  - Hierarchical sampling: coarse network -> importance sampling for fine network
- **Instant-NGP**: Hash encoding + tiny MLP — 1000x faster training (seconds not hours)
  - Multi-resolution hash grid, learned feature vectors at grid vertices
- **Mip-NeRF**: Anti-aliased NeRF using integrated positional encoding over conical frustums
- **Nerfacto** (Nerfstudio): Best-of-breed combination for practical NeRF

---

## 7. ADAS & Autonomous Driving

### Lane Detection
- **Traditional**: Canny edges + Hough transform + curve fitting (polynomial, spline)
- **LaneNet**: Instance segmentation approach — binary lane/no-lane + embedding for instance clustering
- **SCNN** (Spatial CNN): Message passing across rows/columns — captures spatial relationships
- **Ultra Fast Lane Detection**: Row-based classification — predict lane position per row
  - Formulate as selecting column positions from a grid — extremely fast (>300 FPS)
- **LaneATT**: Anchor-based with attention — lane anchors + feature pooling
- **BEVLaneDet**: Lane detection in BEV space via view transformation
- **Evaluation**: Accuracy (correct lane ratio), FP rate, FN rate — CULane, TuSimple benchmarks

### Traffic Sign & Light Recognition
- **GTSRB/GTSDB**: German Traffic Sign benchmark — classification + detection
- **Multi-scale CNN**: Sign detection at various scales in real-time
- **Attention mechanisms**: Focus on sign region despite cluttered background
- **Traffic light**: State classification (red/yellow/green/off/arrow), small object detection challenge
- **Temporal consistency**: Voting across frames to reduce flicker/errors

### Pedestrian Detection
- **HOG + SVM** (Dalal & Triggs 2005): Classic — histogram of oriented gradients + linear SVM
  - 8x8 cells, 16x16 blocks, 9 orientation bins, L2-norm block normalization
- **DPM** (Deformable Parts Model): Root + part filters with deformation cost
- **Modern**: Faster R-CNN / YOLO with pedestrian-specific training, anchor optimization
- **Challenges**: Occlusion (CityPersons benchmark), small scale, nighttime
- **Pedestrian attribute recognition**: Gender, age, clothing — multi-task learning

### Sensor Fusion
- **Camera + LiDAR fusion levels**:
  - **Early fusion**: Project LiDAR to image or lift image to 3D, fuse raw features
  - **Mid-level fusion**: Fuse feature maps from independent backbones (most common)
  - **Late fusion**: Independent detections, merge in post-processing
- **Camera-to-LiDAR projection**: `p_img = K * [R|t] * p_lidar` — calibration essential
- **BEVFusion** (MIT/NVIDIA): Lift camera features to BEV (LSS), concatenate with LiDAR BEV features
  - Camera: image backbone -> depth estimation -> voxel pooling -> BEV
  - LiDAR: voxelization -> 3D backbone -> BEV
  - Unified BEV -> conv fusion -> detection/segmentation heads
- **LSS** (Lift, Splat, Shoot): Predict depth distribution per pixel, scatter to 3D voxels, collapse to BEV
- **TransFusion**: Query-based fusion — LiDAR proposals as queries attend to camera features
- **DeepFusion**: Deep continuous fusion — continuous feature alignment between modalities
- **Radar fusion**: Sparse but provides velocity; complementary to camera/LiDAR
  - CRF-Net, RadarNet, CenterFusion — radar as additional input modality

### BEV Perception
- **BEV** (Bird's Eye View): Top-down representation unifying multi-camera + LiDAR
- **BEVDet**: Multi-camera 3D detection via view transformation to BEV
- **BEVFormer**: Spatial and temporal attention in BEV space
  - Spatial cross-attention: BEV queries attend to multi-camera features via 3D reference points
  - Temporal self-attention: Attend to previous BEV features (aligned by ego-motion)
- **BEVDepth**: Explicit depth supervision improves view transformation
- **PETRv2**: 3D position-aware feature encoding, temporal alignment
- **StreamPETR**: Streaming temporal fusion for long-term context
- **UniAD**: Unified autonomous driving — planning-oriented multi-task in BEV

### End-to-End Driving
- **Imitation learning**: Learn driving policy from human demonstrations
  - Behavioral cloning: `pi(a|s) = argmin E[L(pi(s), a_expert)]` — compounding error problem
  - DAgger: Dataset Aggregation — query expert during rollout
- **Conditional imitation learning**: Command-conditioned policy (turn left/right/straight)
- **CILRS**: Conditional imitation with speed regularization
- **TransFuser**: Transformer fusion of camera + LiDAR for end-to-end driving
- **InterFuser**: Interpretable sensor fusion with safety mind map
- **Tesla's approach**: Vision-only, occupancy networks, neural planner
  - Occupancy networks: Predict 3D occupancy grid from multi-camera images
  - No HD map dependency — predict road topology online
- **Planning**: Trajectory prediction + planning in BEV, CostNet for trajectory scoring
- **World models**: MILE, GAIA-1 — learn environment dynamics for simulation/planning

### HD Map & Map-Free Driving
- **Online HD map construction**: Predict road layout, lane lines, crosswalks from sensor data
  - MapTR: Structured map learning with transformers, vectorized output
  - VectorMapNet: End-to-end vectorized map prediction
- **Map-free driving**: Replace HD maps with online perception
  - TopoNet: Topology reasoning for lane graphs
  - OpenLane-V2: 3D lane topology benchmark

---

## 8. Dashcam & Fleet Analytics

### Driver Behavior Analysis
- **Drowsiness detection**:
  - **PERCLOS**: Percentage of eye closure over time — >80% closed for >1s = drowsy
  - **EAR** (Eye Aspect Ratio): `EAR = (||p2-p6|| + ||p3-p5||) / (2*||p1-p4||)` — drops when eyes close
  - 68-point facial landmark detection (dlib, MediaPipe Face Mesh — 468 points)
  - Yawn detection: mouth aspect ratio (MAR), mouth opening area
  - Head pose estimation: pitch/yaw/roll from landmarks via PnP solver
  - Temporal patterns: blink rate, blink duration, PERCLOS over sliding window
- **Distraction detection**:
  - Gaze direction estimation: head pose + eye gaze vector
  - Looking away from road for >2s = distraction (NHTSA guideline)
  - Multi-class: forward, left mirror, right mirror, instrument cluster, phone, other
  - StateFarm distracted driver dataset: 10 distraction classes
- **Phone use detection**:
  - Hand + phone detection near face region
  - Pose estimation: hand position relative to ear/face
  - YOLO/SSD with phone-in-hand class
- **Smoking detection**: Cigarette object detection + hand-to-mouth gesture recognition
- **Seatbelt detection**: Binary classification on driver region

### Collision & Risk Detection
- **Forward collision warning (FCW)**: Time-to-collision (TTC) estimation
  - `TTC = d / v_rel` where d = distance to lead vehicle, v_rel = closing speed
  - Monocular TTC: track bounding box expansion rate (tau = h / (dh/dt))
  - Alert thresholds: typically 2.5s (warning), 1.5s (critical)
- **Tailgating detection**: Measure following distance / time headway
  - Distance from monocular depth or known vehicle size
  - Time headway: `THW = distance / ego_speed` — < 1.5s = tailgating
- **Lane departure warning (LDW)**: Track ego-lane boundaries, predict departure
  - TLC (Time to Lane Crossing): lateral distance / lateral velocity
- **Blind spot monitoring**: Side-camera object detection + trajectory prediction

### Speed Estimation from Video
- **Optical flow-based**: Ego-motion estimation from road plane flow
  - Ground plane homography: `v = (d * fps) / (scale_factor * flow_magnitude)`
- **Object tracking**: Track vehicles, estimate speed from displacement + calibration
- **Deep learning**: SpeedNet, self-supervised speed from video sequences
- **Camera calibration required**: Focal length, mounting angle, height — converts pixels to meters
- **Accuracy**: Typically +/- 5-10% without radar reference

### Weather & Visibility Classification
- **Categories**: Clear, rain, fog, snow, night, glare, wet road
- **CNN classifiers**: ResNet/EfficientNet on image patches, multi-label
- **Fog density estimation**: Dark channel prior, atmospheric scattering model
  - `I(x) = J(x)*t(x) + A*(1-t(x))` where J = scene radiance, t = transmission, A = atmospheric light
- **Rain detection**: Streaks in temporal difference images, raindrop on windshield detection
- **Road surface classification**: Dry, wet, icy, snowy — texture + reflection patterns
- **Visibility distance estimation**: Contrast-based, object visibility range

### Edge Inference Optimization
- **Frame rate management**: Process every Nth frame for non-critical tasks
- **ROI-based processing**: Only process driver face region for behavior analysis
- **Model cascading**: Lightweight detector triggers heavyweight classifier
- **Temporal smoothing**: Moving average / exponential smoothing of predictions — reduce flicker
- **Multi-task models**: Shared backbone for face detection + landmark + gaze — amortize cost
- **Hardware targets**: Qualcomm Snapdragon (NPU), NVIDIA Jetson (Orin/Xavier/Nano), Rockchip (RV1106/RK3588)
- **Batch inference**: Accumulate frames, batch through GPU — higher throughput
- **Resolution scaling**: Full resolution for detection, cropped ROI for classification

### Incident Recording & Event Detection
- **G-sensor trigger**: Accelerometer spike (>2g) triggers video save
- **Pre/post buffer**: Circular buffer (30-60s pre-event, 30-60s post-event)
- **Event classification**: Harsh braking, harsh acceleration, sharp turn, collision, near-miss
- **Automatic upload**: Critical events uploaded via 4G; routine events synced over WiFi
- **Video compression**: H.264/H.265, adaptive bitrate based on event importance
- **Evidence chain**: Timestamp + GPS + G-sensor + video = complete incident record

---

## 9. License Plate Recognition (LPR/ALPR/ANPR)

### Detection
- **WPOD-NET** (Warped Planar Object Detection): Detect + rectify plate in one shot
  - Predict affine transformation parameters to unwarp detected plates
  - Handles rotation, perspective distortion, different plate sizes
- **YOLO-based detection**: YOLOv5/v8 trained on plate datasets — fast, accurate
- **Multi-stage**: Vehicle detection -> plate localization -> character segmentation
- **Challenges**: Variable size (0.1% to 10% of image area), angle, occlusion, multiple plates per vehicle

### Segmentation & Recognition
- **Character segmentation**: Connected component analysis, vertical projection histogram
  - Fixed-width: segment by equal division (some countries)
  - Variable-width: projection-based or sliding window
- **CRNN** (Convolutional Recurrent Neural Network):
  - CNN feature extractor -> BiLSTM sequence modeling -> CTC decoder
  - CTC loss: `L_CTC = -log p(l | y)` — sum over all valid alignments
  - Handles variable-length output without explicit segmentation
  - CTC decoding: greedy (best path) or beam search (better accuracy)
- **Attention-based OCR**: Encoder-decoder with attention — handles irregular text
  - ASTER: Spatial transformer (rectification) + attention-based recognizer
  - ABINet: Autonomous, Bidirectional, Iterative — language model refinement
- **STR** (Scene Text Recognition): STR benchmark — IIIT5K, SVT, IC13, IC15, SVTP, CUTE80
- **End-to-end**: Detect + recognize without explicit segmentation — LPRNet, RPNet

### Multi-Country Plate Formats
- **Format variations**: US (ABC 1234), EU (AB-123-CD), Japan (region + kana + 4 digits), HK (AB 1234), China (province + alphanumeric)
- **Physical characteristics**: Size, color, reflectivity, font, number of rows
- **Multi-row plates**: Japan (2 rows), EU motorcycle (2 rows), some Asian plates
- **Handling**: Country/format classifier first, then format-specific recognition
- **Unicode support**: Chinese characters, Japanese kana, Arabic, Thai scripts

### Low-Light & Motion Blur Handling
- **Low-light enhancement**: Histogram equalization, CLAHE, RetinexNet, Zero-DCE
- **IR illumination**: Active NIR LED + IR-sensitive camera — consistent illumination
  - Retroreflective plates: Plate material reflects IR back — high contrast
  - Day/night switching: Visible light by day, IR by night
- **Motion blur**: Deblurring CNNs (DeblurGAN, MIMO-UNet), short exposure + gain
  - `blur kernel: h(x) = (1/T) * integral_0^T delta(x - s(t)) dt` — motion during exposure
- **Super-resolution**: ESRGAN, Real-ESRGAN for upscaling low-resolution plates
- **Data augmentation**: Synthetic motion blur, brightness variation, noise injection during training

### Real-Time Pipeline Architecture
- **Pipeline stages**: Frame capture -> vehicle detection -> plate detection -> plate recognition -> database lookup
- **Throughput optimization**: Vehicle ROI extraction -> plate search only within vehicle bbox
- **Multi-lane**: One camera per lane, or wide-angle + crop per lane
- **Edge processing**: Jetson/RK3588 for local inference, upload results (not video) to cloud
- **Database integration**: Real-time lookup against watchlists, parking databases, toll records
- **Accuracy benchmarks**: >95% accuracy at highway speed (day), >90% (night), per character >99%

---

## 10. Anomaly Detection in Video

### Autoencoder-Based
- **Reconstruction-based**: Train autoencoder on normal data, high reconstruction error = anomaly
  - `anomaly_score(x) = ||x - D(E(x))||^2` — MSE between input and reconstruction
  - Convolutional autoencoder: spatial, temporal, or spatiotemporal
- **Memory-augmented autoencoder (MemAE)**: Memory module stores prototypical normal patterns
  - Query memory with attention -> reconstruct from memory items only
  - Anomalies cannot be reconstructed from normal prototypes
- **Variational Autoencoder (VAE)**: Latent space regularization
  - Anomaly score: reconstruction + KL divergence from prior
  - `L_VAE = E[log p(x|z)] - KL(q(z|x) || p(z))` — ELBO
- **Future frame prediction**: Predict next frame, large prediction error = anomaly
  - U-Net generator, adversarial training, optical flow consistency loss

### GAN-Based Anomaly Detection
- **AnoGAN**: Map test image to latent space via iterative optimization, anomaly = poor mapping
  - Slow inference: requires optimization per test image
- **f-AnoGAN**: Add encoder for fast mapping to latent space — no iterative optimization needed
- **OCGAN**: One-class GAN — generator produces only normal-class images
  - Denoising autoencoder + informative-negative mining

### One-Class Classification
- **Deep SVDD** (Support Vector Data Description): Learn hypersphere around normal data in feature space
  - `min (1/n) * sum ||phi(x_i) - c||^2 + regularization`
  - Anomaly if distance to center > threshold
- **Deep One-Class**: Combine deep feature extraction with one-class objective
- **Contrastive learning**: Learn representations where normal data clusters tightly
  - Distribution-augmented contrastive learning for anomaly detection

### Temporal Anomaly Detection
- **Unusual trajectory**: Object tracking + trajectory clustering — outlier trajectories are anomalous
  - LSTM/GRU trajectory prediction: high prediction error = abnormal motion
- **Unusual behavior**: Action recognition + frequency analysis — rare actions flagged
- **Speed anomaly**: Objects moving too fast or too slow for context (e.g., running in hallway)
- **Crowd anomaly**: Optical flow analysis — sudden changes in flow pattern indicate panic, fight
  - Social force model: deviation from expected pedestrian dynamics
- **Graph-based**: Scene graph construction, anomaly in relational dynamics

### Manufacturing Defect Detection
- **Surface inspection**: Texture anomaly detection — scratches, dents, stains, cracks
- **PatchCore** (Roth et al. 2022): Coreset of patch-level features from pre-trained CNN
  - Nearest-neighbor anomaly score in feature space
  - State-of-the-art on MVTec-AD benchmark (99.6% AUROC)
- **PaDiM**: Patch distribution modeling — multivariate Gaussian per patch position
  - Mahalanobis distance as anomaly score
- **CFlow-AD**: Conditional normalizing flow on multi-scale features
- **DRAEM**: Discriminatively trained anomaly detection with simulated anomalies
  - Generate synthetic anomalies via Perlin noise, train to detect them
- **MVTec-AD benchmark**: 15 categories (textures + objects), 5354 images, pixel-level annotations
  - Metrics: Image AUROC, Pixel AUROC, PRO (Per-Region Overlap)
- **WinCLIP**: Zero-shot anomaly detection using CLIP — no training data needed
  - Text prompts describing normal/anomalous states

### Surveillance Anomaly
- **Anomaly datasets**: UCF-Crime, ShanghaiTech, CUHK Avenue, UCSD Ped1/Ped2
- **Weakly supervised**: Only video-level labels (normal/anomalous), MIL (Multiple Instance Learning)
  - `max(1, max_{i in B_a} s_i - max_{j in B_n} s_j + margin)` — top-k MIL ranking loss
- **Real-world categories**: Abuse, arrest, arson, assault, burglary, explosion, fighting, robbery, shooting, shoplifting, stealing, vandalism, traffic accident
- **Self-supervised pretext tasks**: Jigsaw, arrow of time, motion prediction — learn normal patterns

---

## 11. Vision Transformers

### ViT (Vision Transformer)
- **Architecture** (Dosovitskiy et al. 2020): Split image into patches, linear projection, transformer encoder
  - Patch embedding: image (H,W,C) -> patches (N, P^2*C) -> linear projection (N, D)
  - N = HW/P^2 patches; typical P = 16, so 224x224 -> 196 patches
  - Prepend [CLS] token, add positional embeddings (learnable or sinusoidal)
  - Standard transformer encoder: multi-head self-attention + MLP + LayerNorm + residual
  - `Attention(Q,K,V) = softmax(QK^T / sqrt(d_k)) * V`
  - Quadratic complexity: O(N^2 * D) — limits resolution
- **Training**: Requires large-scale pre-training (ImageNet-21k or JFT-300M) — data hungry
  - ViT-B/16: 86M params, ViT-L/16: 307M params, ViT-H/14: 632M params
  - With sufficient data and compute, outperforms CNNs on image classification

### DeiT (Data-efficient Image Transformers)
- **Key innovations** (Touvron et al. 2021): Train ViT effectively on ImageNet-1K alone
  - Knowledge distillation from CNN teacher (RegNet)
  - Distillation token (alongside [CLS] token) trained with teacher's hard labels
  - Strong data augmentation: RandAugment, Mixup, CutMix, random erasing
  - Stochastic depth, repeated augmentation
- **DeiT-III**: Improved training recipe — 3-augment, simple random cropping, grayscale augment

### Swin Transformer
- **Architecture** (Liu et al. 2021): Hierarchical ViT with shifted window attention
  - **Window attention**: Self-attention within non-overlapping local windows (e.g., 7x7)
    - Reduces complexity from O(N^2) to O(N * M^2) where M = window size
  - **Shifted windows**: Alternate between regular and shifted window partitions
    - Enables cross-window connections without global attention
    - Efficient implementation via cyclic shift + attention mask
  - **Patch merging**: 2x2 patches -> concatenate + linear projection — halve spatial dims, double channels
  - Hierarchical: 4 stages with increasing channels, decreasing resolution — like CNN backbone
- **Swin-v2**: Post-norm, scaled cosine attention, log-spaced continuous relative position bias — scales to larger images and models
- **Swin used everywhere**: Classification, detection (Cascade Mask R-CNN), segmentation (UPerNet)

### BEiT & MAE (Self-Supervised Pre-training)
- **BEiT** (Bidirectional Encoder representation from Image Transformers):
  - Visual tokenizer (dVAE) encodes image patches to discrete tokens
  - Mask random patches, predict visual tokens (like BERT for images)
- **MAE** (Masked Autoencoders — He et al. 2022):
  - Mask 75% of patches, encode only visible patches (efficient!)
  - Lightweight decoder reconstructs pixel values of masked patches
  - Asymmetric encoder-decoder: heavy encoder on 25% patches, light decoder on all
  - Pre-training task: MSE on normalized pixel patches
  - Key insight: Images are more information-redundant than text — need higher masking ratio

### DINO & DINOv2
- **DINO** (Self-Distillation with No Labels): Self-supervised ViT training via self-distillation
  - Student-teacher framework: teacher = EMA of student
  - Multi-crop: 2 global views (224px) + N local views (96px)
  - Student sees all crops, teacher sees only global crops
  - Cross-entropy loss between student/teacher output distributions
  - **Emergent properties**: Attention maps capture object boundaries — unsupervised segmentation!
  - [CLS] token contains rich semantic features — excellent for retrieval, clustering
- **DINOv2** (Oquab et al. 2024): Scaled up DINO with curated data (LVD-142M)
  - ViT-g/14: 1.1B params, competitive with CLIP on many tasks
  - Frozen features work well across tasks — universal visual feature extractor
  - iBOT objective combined with DINO — masked image modeling + self-distillation

### Hybrid Architectures
- **CoAtNet**: Depthwise conv (local) + attention (global) in different stages
- **MaxViT**: Multi-axis attention — block attention + grid attention = efficient global receptive field
- **EfficientFormer**: Latency-optimized transformer for mobile — MHSA only in last stage
- **FastViT**: RepMixer (reparameterizable token mixing) + structural reparameterization
- **Attention visualization**: Attention rollout, gradient-weighted attention maps
  - Rollout: multiply attention matrices across layers — approximate receptive field
  - GradCAM on ViT: gradient-weighted attention to [CLS] token

---

## 12. Edge Deployment

### Model Quantization
- **Post-Training Quantization (PTQ)**: Quantize pre-trained model without retraining
  - `x_q = clamp(round(x / s + z), q_min, q_max)` where s = scale, z = zero-point
  - **Symmetric**: z = 0, `s = max(|x|) / (2^{b-1} - 1)` — simpler, used for weights
  - **Asymmetric**: `s = (x_max - x_min) / (2^b - 1), z = round(-x_min / s)` — activations
  - **Per-tensor vs per-channel**: Per-channel more accurate (different scale per output channel)
  - **INT8**: 8-bit quantization — ~4x model size reduction, 2-4x inference speedup
    - Accuracy drop: typically <1% for well-designed models
  - **INT4**: 4-bit — more aggressive, may need careful calibration or QAT
  - **Mixed precision**: Sensitive layers in FP16, others in INT8 — balance accuracy/speed
  - **Calibration**: Run representative dataset through model to determine scale/zero-point
    - MinMax, entropy (KL divergence), percentile calibration strategies
- **Quantization-Aware Training (QAT)**: Simulate quantization during training
  - Fake quantization nodes: quantize + dequantize in forward pass
  - Straight-Through Estimator (STE): Gradient passes through rounding operation
  - Better accuracy than PTQ, especially at INT4 and below
  - `forward: x_q = Q(x), backward: grad_x = grad_{x_q}` (STE)
- **Dynamic quantization**: Quantize weights statically, activations dynamically at runtime
- **Weight-only quantization**: GPTQ, AWQ, SqueezeLLM — for large models, weights dominate

### Pruning
- **Unstructured pruning**: Zero out individual weights below threshold
  - Magnitude-based: remove smallest absolute weights
  - `mask = |W| > threshold`, `W_pruned = W * mask`
  - High compression ratio possible (90%+) but requires sparse computation support
- **Structured pruning**: Remove entire filters/channels/layers
  - Filter importance: L1-norm of filter weights, Taylor expansion of loss
  - After pruning: fine-tune to recover accuracy
  - Results in smaller dense model — no sparse computation needed
- **Lottery Ticket Hypothesis**: Dense network contains sparse subnetwork that trains to same accuracy
- **Iterative pruning**: Prune small amount -> retrain -> repeat — better than one-shot
- **Network slimming**: L1 penalty on batch norm scale factors -> prune channels with small gamma

### Knowledge Distillation
- **Offline distillation**: Pre-trained teacher, train student to match soft targets
  - `L = alpha * L_CE(y, sigma(z_s)) + (1-alpha) * T^2 * KL(sigma(z_t/T) || sigma(z_s/T))`
  - Temperature T softens distributions — reveals inter-class similarities
  - Typical T = 3-20, alpha = 0.1-0.5
- **Feature distillation**: Match intermediate features, not just outputs
  - FitNets: hint layers from teacher guide student's hidden layers
  - Attention transfer: match attention maps between teacher and student
  - Relational KD: preserve pairwise distance relationships between samples
- **Self-distillation**: Model distills knowledge to itself (e.g., deeper layers teach shallower)
- **Online distillation**: No pre-trained teacher — students teach each other (Deep Mutual Learning)

### Inference Frameworks
- **TensorRT** (NVIDIA): GPU optimization — layer fusion, kernel auto-tuning, quantization
  - FP32 -> FP16 -> INT8 with calibration
  - Dynamic shapes, plugin system for custom layers
  - Typically 2-5x speedup over PyTorch
- **ONNX Runtime**: Cross-platform, supports CPU/GPU/NPU, graph optimization
  - ONNX as interchange format between frameworks
  - Execution providers: CUDA, TensorRT, OpenVINO, CoreML, NNAPI
- **OpenVINO** (Intel): CPU/iGPU/VPU optimization
  - Model Optimizer: Convert + optimize (fold BN, fuse convolutions)
  - Inference Engine: Optimized execution on Intel hardware
  - INT8 calibration with accuracy checker
- **NCNN** (Tencent): Lightweight, mobile-first, optimized for ARM
  - Vulkan GPU backend, no dependencies, small binary size
  - Widely used in mobile apps: face detection, style transfer
- **TFLite** (Google): Mobile/embedded deployment for TensorFlow models
  - Quantization (PTQ/QAT), GPU delegate (OpenCL/OpenGL), NNAPI delegate (Android NPU)
  - Edge TPU support (Coral)
- **MNN** (Alibaba): High-performance inference on mobile/embedded
- **CoreML** (Apple): iOS/macOS deployment, Neural Engine support, model compression tools

### Luckfox/RV1106 NPU Optimization
- **RKNN Toolkit2**: Convert ONNX/TFLite/Caffe to RKNN format for Rockchip NPU
  - `rknn.config(mean_values=[[0,0,0]], std_values=[[255,255,255]], target_platform='rv1106')`
  - `rknn.load_onnx(model='model.onnx')`
  - `rknn.build(do_quantization=True, dataset='calibration.txt')` — INT8 quantization
  - `rknn.export_rknn('model.rknn')`
- **RV1106 NPU specs**: 0.5 TOPS INT8, supports Conv/DW-Conv/Pool/FC/Relu/Softmax
  - Limited op support — check compatibility before model design
  - Pre-/post-processing on CPU, inference on NPU — pipeline critical
- **Optimization strategies**:
  - Use supported ops only (check RKNN op support list)
  - Avoid dynamic shapes — fixed input size
  - Quantize to INT8 (NPU native precision)
  - Fuse BN, remove dropout, simplify graph before conversion
  - Target input resolution: 320x320 or 640x640 for detection
  - Multi-thread: NPU inference + CPU pre-processing in parallel
- **RK3588 NPU**: 6 TOPS INT8, 3 NPU cores — more capable, same RKNN toolkit
  - Can run YOLOv8-s at ~30 FPS (INT8, 640x640)

### FPS vs Accuracy Tradeoffs
- **Input resolution**: 640 -> 320 = ~4x speedup, ~5-10% mAP drop
- **Model scaling**: YOLOv8-n (3.2M) vs YOLOv8-x (68.2M) — 20x params difference
- **Backbone choice**: MobileNet (fast, lower accuracy) vs ResNet-50 (slower, higher accuracy)
- **Quantization impact**: FP32 -> INT8 = ~2-4x speedup, ~0.5-2% accuracy drop
- **Practical targets**:
  - Real-time dashcam: 15-30 FPS minimum at 720p
  - LPR: 10 FPS sufficient (stationary camera)
  - ADAS: 30 FPS minimum, <100ms latency
  - Driver monitoring: 10-15 FPS for drowsiness/distraction
- **Profiling**: Layer-by-layer latency analysis — find bottlenecks
  - Common bottlenecks: large conv layers, upsample, post-processing (NMS)

---

## 13. Multimodal Vision-Language Models

### CLIP (Contrastive Language-Image Pre-training)
- **Architecture** (Radford et al. 2021): Dual encoder — image encoder (ViT/ResNet) + text encoder (Transformer)
  - Image: ViT-B/32, ViT-B/16, ViT-L/14, RN50, RN101
  - Text: 12-layer transformer, BPE tokenizer, 77 token max
- **Training**: Contrastive learning on 400M image-text pairs from internet
  - `L = -log(exp(sim(I_i, T_i)/tau) / sum_j exp(sim(I_i, T_j)/tau))` — InfoNCE loss
  - Symmetric: image-to-text + text-to-image contrastive loss
  - Temperature tau is a learnable parameter
  - Cosine similarity: `sim(I, T) = (I / ||I||) . (T / ||T||)`
- **Zero-shot classification**: Embed class names as text, classify by nearest text embedding
  - Prompt engineering: "a photo of a {class}" — prompt template matters significantly
  - Ensemble prompts: "a photo of a {class}", "a drawing of a {class}", etc.
- **Applications**: Zero-shot classification, image-text retrieval, visual similarity search
- **OpenCLIP**: Open-source reproduction, trained on LAION-2B, competitive with original
- **SigLIP**: Sigmoid loss instead of softmax — better batch efficiency, no global normalization
- **EVA-CLIP**: Efficient training with model initialization from EVA (masked image modeling)

### BLIP & BLIP-2
- **BLIP** (Bootstrapping Language-Image Pre-training):
  - Multi-task: Image-Text Contrastive (ITC), Image-Text Matching (ITM), Language Modeling (LM)
  - CapFilt: Caption and Filter — bootstrap noisy web captions with captioner + filter
  - Unified model for understanding (retrieval, VQA) and generation (captioning)
- **BLIP-2** (Li et al. 2023): Efficient vision-language pre-training via Q-Former
  - Frozen image encoder (ViT-g) + lightweight Q-Former + frozen LLM (OPT/FlanT5)
  - Q-Former: Learnable query tokens attend to frozen image features
  - Two-stage pre-training: (1) vision-language representation learning, (2) vision-to-language generation
  - Much more efficient than end-to-end training — only Q-Former is trained
- **InstructBLIP**: BLIP-2 + instruction tuning for better zero-shot generalization

### LLaVA (Large Language and Vision Assistant)
- **Architecture** (Liu et al. 2023): CLIP ViT encoder + projection layer + LLM (Vicuna/LLaMA)
  - Visual tokens: CLIP features projected to LLM embedding space via MLP
  - Interleave visual tokens with text tokens as LLM input
- **Training**: Two-stage
  1. Pre-training: Image-caption pairs, train only projection layer (feature alignment)
  2. Instruction tuning: Multi-turn visual conversations, train projection + LLM
- **LLaVA-1.5**: Higher resolution (336px), MLP projection (not linear), more diverse instruction data
- **LLaVA-NeXT**: Dynamic high resolution via AnyRes — split image into tiles, encode each
- **Capabilities**: Visual question answering, image description, visual reasoning, OCR

### Flamingo & Other Architectures
- **Flamingo** (Alayrac et al. 2022, DeepMind): Few-shot visual learning
  - Perceiver Resampler: Variable-length visual features -> fixed-length tokens
  - Gated cross-attention: Interleave visual information into frozen LLM layers
  - Supports interleaved image-text sequences — few-shot learning via in-context examples
- **CogVLM**: Deep visual-language feature alignment via visual expert in attention/FFN
- **Qwen-VL**: Alibaba's vision-language model, strong OCR and grounding capabilities
- **InternVL**: Scales visual encoder to 6B params — closes gap between vision and language scale

### Visual Grounding & Localization
- **Task**: Given text query, localize referred object in image (bounding box or mask)
- **OWL-ViT** (Open-World Localization): CLIP-based open-vocabulary detection
  - Image encoder -> patch tokens -> classify each patch against text queries
  - Zero-shot: detect any object described by text — no predefined classes
  - OWLv2: Self-training with pseudo-labels for improved performance
- **Grounding DINO**: DETR-based grounding with text-guided queries
  - Language-guided query selection: text features guide which queries attend to what
  - Cross-modality fusion: image and text features interact in encoder
  - State-of-the-art zero-shot detection — combine with SAM for open-vocab segmentation
- **GLIP**: Grounded Language-Image Pre-training — unify detection and grounding
- **Referring expression comprehension**: RefCOCO, RefCOCO+, RefCOCOg benchmarks
  - "The person in red on the left" -> bounding box

### Image Captioning
- **Show and Tell**: CNN encoder + LSTM decoder — beam search for caption generation
- **Show, Attend and Tell**: Soft/hard attention over image regions during generation
- **OSCAR**: Object-Semantic Aligned Representations — use detected objects as anchor points
- **CoCa** (Contrastive Captioners): Single encoder-decoder combining contrastive + captioning objectives
- **Evaluation metrics**:
  - BLEU: n-gram precision with brevity penalty
  - METEOR: Harmonic mean of precision and recall with synonyms
  - CIDEr: TF-IDF weighted n-gram consensus — specifically designed for captioning
  - SPICE: Semantic propositional content — scene graph based
  - CLIPScore: CLIP-based reference-free metric — correlates better with human judgment

### Visual Question Answering (VQA)
- **Task**: Given image + question, predict answer (open-ended or multiple choice)
- **Datasets**: VQA v2 (1.1M questions), GQA (scene graph-based), VizWiz (blind users), TextVQA (text in images), DocVQA (document understanding)
- **Architecture patterns**:
  - Fusion: Concatenate/multiply/bilinear-pool image + text features -> classifier
  - Cross-attention: Text queries attend to image features (or vice versa)
  - Generative: Produce answer tokens auto-regressively
- **Challenges**: Compositional reasoning, counting, spatial relationships, reading text in images
- **Vision-language pre-training**: LXMERT, UNITER, ViLBERT — cross-modal transformers pre-trained on image-text pairs

---

## Key Mathematical Foundations

### Convolution Theorem
- `F{f * g} = F{f} . F{g}` — convolution in spatial domain = pointwise multiplication in frequency domain
- Fast convolution via FFT for large kernels: O(N log N) vs O(N * K)

### Backpropagation Through Convolution
- Forward: `Y = W * X + b` (convolution)
- Backward: `dL/dX = dL/dY * rot180(W)` (full convolution with rotated kernel)
- `dL/dW = X * dL/dY` (valid cross-correlation)
- im2col: Unroll convolution to matrix multiplication — GPU-efficient

### Receptive Field Calculation
- `RF_l = RF_{l-1} + (k_l - 1) * prod_{i=1}^{l-1} s_i`
- Where k = kernel size, s = stride at each layer
- Effective receptive field (ERF) is much smaller than theoretical RF — Gaussian-shaped

### IoU Gradient
- IoU is not differentiable at boundary — use GIoU/DIoU/CIoU as differentiable alternatives
- Smooth approximation for differentiable NMS

### Attention Complexity
- Self-attention: O(N^2 * D) time, O(N^2) memory — N = sequence length (number of patches)
- Linear attention: O(N * D^2) — kernel trick, approximate softmax
- Window attention: O(N * M^2 * D) — M = window size (Swin Transformer)
- Flash Attention: IO-aware algorithm — same complexity, much less memory reads/writes
  - Tiling + recomputation: avoid materializing N x N attention matrix
  - 2-4x wall-clock speedup, enables longer sequences

### Loss Function Gradients
- **Cross-entropy**: `dL/dz_k = p_k - y_k` (after softmax) — gradient is simply prediction minus target
- **Focal loss**: `dL/dp_t = -alpha_t * ((1-p_t)^gamma * (gamma*p_t*log(p_t) + p_t - 1)) / p_t`
- **Dice loss**: `dL/dp_i = -2*(g_i*S - p_i*G_intersect) / S^2` where S = sum(p) + sum(g)

---

## Practical Deployment Patterns

### Model Selection Decision Tree
```
Latency < 10ms? -> MobileNet/ShuffleNet + TensorRT INT8
Latency < 50ms? -> EfficientNet/YOLOv8-s + TensorRT FP16
Accuracy critical? -> Swin-L / ConvNeXt-L + ensemble
Edge device (no GPU)? -> YOLOv8-n + NCNN/TFLite INT8
NPU available? -> RKNN quantized model (INT8)
```

### Training Best Practices
- **Data**: Quality > quantity; balanced classes; aggressive augmentation
- **Learning rate**: Warmup (5-10 epochs) + cosine decay; lr finder for initial LR
- **Batch size**: Larger = more stable gradients; scale LR linearly with batch size
- **Regularization**: Weight decay (1e-4 to 5e-4), dropout (0.1-0.5), stochastic depth
- **EMA** (Exponential Moving Average): `theta_ema = alpha * theta_ema + (1-alpha) * theta` — smoother model, better generalization
- **Mixed precision training**: FP16 forward/backward + FP32 master weights — 2x speedup, less memory
- **Gradient accumulation**: Simulate large batch on small GPU
- **Multi-scale training**: Random resize input during training — better scale robustness

### Evaluation Protocol
- **Train/Val/Test split**: Never touch test set during development
- **K-fold cross-validation**: For small datasets — report mean +/- std
- **Class-balanced evaluation**: Report per-class metrics, not just overall
- **Confidence calibration**: ECE (Expected Calibration Error), temperature scaling
- **Statistical significance**: Bootstrap confidence intervals, paired t-test across folds
- **Ablation studies**: One change at a time — isolate contributions

### Common Pitfalls
- **Data leakage**: Augmented copies of same image in train/test, overlapping video frames
- **Class imbalance**: Use focal loss, oversampling, class weights — not just accuracy metric
- **Overfitting to benchmarks**: Models tuned for specific benchmarks may not generalize
- **Evaluation metric mismatch**: Optimize for task-relevant metric, not just mAP
- **Resolution sensitivity**: Test at deployment resolution, not just training resolution
- **Domain gap**: Lab data != real-world data — domain adaptation / fine-tuning essential
- **Temporal leakage in video**: Frames from same video must stay in same split

---

## Datasets & Benchmarks Reference

| Dataset | Task | Size | Key Metric |
|---------|------|------|------------|
| ImageNet-1K | Classification | 1.28M train, 50K val, 1000 classes | Top-1/Top-5 Accuracy |
| COCO | Detection/Segmentation | 118K train, 5K val, 80 classes | mAP@[.5:.95] |
| PASCAL VOC | Detection/Segmentation | 11.5K train+val, 20 classes | mAP@0.5 |
| ADE20K | Semantic Segmentation | 20K train, 2K val, 150 classes | mIoU |
| Cityscapes | Urban Segmentation | 2975 train, 500 val, 19 classes | mIoU |
| KITTI | Driving (depth/flow/det) | 7481 train, stereo/LiDAR | Various |
| nuScenes | 3D Detection | 1000 scenes, 1.4M 3D boxes | mAP, NDS |
| Waymo Open | 3D Detection/Tracking | 1150 scenes, 12M 3D boxes | mAPH |
| MVTec-AD | Anomaly Detection | 5354 images, 15 categories | Image AUROC |
| MOT17/20 | Multi-Object Tracking | Video sequences | MOTA, IDF1, HOTA |
| UCF-Crime | Video Anomaly | 1900 videos, 13 anomaly types | AUC |
| CULane | Lane Detection | 133K frames, 4 difficulties | F1 |
| BDD100K | Driving (multi-task) | 100K videos, 10 tasks | Various |
