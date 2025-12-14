= Innovation: Layer-Wise LoRA Placement

== Research Question

#align(center, box(width: 85%, inset: 12pt, fill: rgb("#f0f0f0"), radius: 4pt, [
  Which U-Net layers are critical for adapting diffusion models to medical imaging, and what is the minimal parameter budget for clinically acceptable quality?
]))

== Motivation

Whilst LoRA enables parameter-efficient fine-tuning, optimal placement for 3D medical imaging is unknown. Network depth may correspond to anatomical hierarchy: shallow layers capture fine details (boundaries, textures), deep layers capture global structure (ventricles, tumour extent). Identifying critical layers enables minimal adaptation budgets for clinical deployment.

== Experimental Design

=== Configurations

We evaluate eight LoRA placement strategies with fixed rank $r = 16$:

+ *Config A*: Full fine-tuning (baseline, all parameters trainable)
+ *Config B*: All attention layers (Q, K, V, O projections)
+ *Config C*: Encoder attention only
+ *Config D*: Decoder attention only
+ *Config E*: Bottleneck attention only
+ *Config F*: Encoder + bottleneck
+ *Config G*: Decoder + bottleneck
+ *Config H*: Feed-forward layers (no attention)

#figure(
  image("../figures/placement_strategies.svg", width: 100%),
  caption: [LoRA placement configurations. Green: adapted layers. Grey: frozen layers.]
) <fig:placements>

=== Metrics

*Generation Quality*:
- FID (Fréchet Inception Distance)
  - measures similarity between synthetic and real image distributions; lower is better. 
  - $"FID" = ||mu_r - mu_s||^2 + "Trace"(Sigma_r + Sigma_s - 2(Sigma_r Sigma_s)^(1/2))$
  - where $(mu_r, Sigma_r)$ and $(mu_s, Sigma_s)$ are the means and covariances of real and synthetic feature embeddings from a pre-trained network and Trace denotes the trace operator (sum of diagonal elements).
- SSIM (Structural Similarity Index)
  - quantifies perceptual similarity; higher is better.
  - $"SSIM"(x, y) = ((2 mu_x mu_y + C_1)(2 sigma_"xy" + C_2)) / ((mu_x^2 + mu_y^2 + C_1)(sigma_x^2 + sigma_y^2 + C_2))$
  - where $mu_x, mu_y$ are means, $sigma_x^2, sigma_y^2$ are variances, $sigma_"xy"$ is covariance, and $C_1, C_2$ are stabilising constants.
- PSNR (Peak Signal-to-Noise Ratio)
  - assesses reconstruction fidelity; higher is better.
  - $"PSNR" = 10 log_10 ("MAX"_I^2 / "MSE")$
  - where $"MAX"_I$ is the maximum possible pixel value and MSE is the mean squared error between images. 
- LPIPS (Learned Perceptual Image Patch Similarity)
   - evaluates perceptual differences using deep features; lower is better.
   - $"LPIPS"(x, y) = sum_l (1 / H_l W_l) sum_(h,w) || w_l * (phi_l(x)_(h,w) - phi_l(y)_(h,w)) ||_2^2$
    - where $phi_l$ are feature maps from layer $l$, $w_l$ are learned weights, and $H_l, W_l$ are spatial dimensions.

*Efficiency*:
- Trainable parameters (millions)
- Training time (hours)
- GPU memory (GB)

=== Analysis

For each configuration:
- Train 50 epochs (300 diffusion timesteps) on BraTS training set (369 cases)
- Generate 50 synthetic volumes on held-out test set
- Compute metrics with 95% confidence intervals
- Statistical significance testing (Wilcoxon signed-rank)
- Identify Pareto-optimal configurations

== Hypotheses

*H1*: Decoder layers outperform encoder layers for reconstruction quality

*H2*: Bottleneck alone is insufficient; requires encoder or decoder adaptation

*H3*: Attention layers provide better efficiency than feed-forward layers

*H4*: Hybrid strategy (Config F or G) achieves >95% baseline quality with \<2% parameters

== Visualisation

*Quantitative*:
- Parameter-performance Pareto frontier
- Per-configuration metric comparison tables
- Training convergence curves

*Qualitative*:
- Side-by-side reconstruction comparisons
- Attention map visualisations per layer

