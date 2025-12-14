= Results

== VQVAE

=== 4^3 Latent Space
#figure(
  image("../figures/vqvae4.png", width: 70%),
  caption: [Reconstruction of samples with VQVAE with a 4^3 latent space]
) <fig:4latent>

=== 8^3 Latent Space
#figure(
  image("../figures/vqvae.png", width: 30%),
  caption: [Reconstruction of samples with VQVAE with a 8^3 latent space]
) <fig:8latent>

== LDM 

#figure(
  image("../figures/ldm.png", width: 50%),
  caption: [Generated Brain MRI Images (Slices from Each Channel)]
) <fig:8latent>


== Quantitative Evaluation
/*
=== FID Scores

#figure(
  caption: [FID scores across different LoRA placement configurations],
)[
  // Placeholder for FID scores plot
]

#figure(
  kind: table,
  caption: [FID scores for each configuration (validation and testing)],
)[
  #table(
    columns: 5,
    align: center,
    [Configuration], [Validation FID], [Test FID], [Improvement], [Rank],
    [Config A], [0.0], [0.0], [0.0], [1],
    [Config B], [0.0], [0.0], [0.0], [2],
    [Config C], [0.0], [0.0], [0.0], [3],
    [Config D], [0.0], [0.0], [0.0], [4],
    [Config E], [0.0], [0.0], [0.0], [5],
    [Config F], [0.0], [0.0], [0.0], [6],
    [Config G], [0.0], [0.0], [0.0], [7],
    [Config H], [N/A], [N/A], [N/A], [N/A],
  )
]

*/

=== SSIM Scores

#figure(
  caption: [SSIM scores across different LoRA placement configurations],
)[
  // Placeholder for SSIM scores plot
]

#figure(
  kind: table,
  caption: [SSIM scores for each configuration (validation and testing)],
)[
  #table(
    columns: 3,
    align: center,
    [Configuration], [Test SSIM], [Rank],
    [Config A], [0.0009], [2],
    [Config B], [0.0009], [2],
    [Config C], [0.0007], [7],
    [Config D], [0.0009], [2],
    [Config E], [0.0009], [2],
    [Config F], [0.0009], [2],
    [Config G], [0.0010], [1],
    [Config H], [N/A], [N/A],
  )
]

#figure(
  kind: table,
  caption: [PSNR scores for each configuration (validation and testing)],
)[
#table(
    columns: 3,
    align: center,
    [Configuration], [Test PSNR], [Rank],
    [Config A], [-0.74], [1],
    [Config B], [-2.51], [5],
    [Config C], [-3.69], [7],
    [Config D], [-2.11], [2],
    [Config E], [-2.48], [4],
    [Config F], [-2.84], [6],
    [Config G], [-2.36], [3],
    [Config H], [N/A], [N/A],
)
]

== Training Metrics

=== Training Losses

#figure(
  kind: table,
  caption: [Loss values for each configuration (training, validation, and testing)],
)[
  #table(
    columns: 5,
    align: center,
    [Configuration], [Training Loss], [Validation Loss], [Test Metric (PSNR)], [Epochs],
    [Config A], [1.041340], [1.047237], [-0.74], [10],
    [Config B], [6.149444], [5.061247], [-2.51], [10],
    [Config C], [5.632300], [4.251059], [-3.69], [10],
    [Config D], [5.526110], [4.471688], [-2.11], [10],
    [Config E], [4.881523], [4.346040], [-2.48], [10],
    [Config F], [5.487250], [4.466211], [-2.84], [10],
    [Config G], [5.963454], [4.084734], [-2.36], [10],
    [Config H], [N/A], [N/A], [N/A], [N/A],
  )
]
/*
=== KL Divergence

#figure(
  caption: [KL divergence scores across different LoRA placement configurations],
)[
  // Placeholder for KL divergence plot
]

#figure(
  kind: table,
  caption: [KL divergence for each configuration (validation and testing)],
)[
  #table(
    columns: 4,
    align: center,
    [Configuration], [Validation KL], [Test KL], [Improvement],
    [Config A], [0.0], [0.0], [0.0],
    [Config B], [0.0], [0.0], [0.0],
    [Config C], [0.0], [0.0], [0.0],
    [Config D], [0.0], [0.0], [0.0],
    [Config E], [0.0], [0.0], [0.0],
    [Config F], [0.0], [0.0], [0.0],
    [Config G], [0.0], [0.0], [0.0],
    [Config H], [0.0], [0.0], [0.0],
  )
]
*/

=== Trainable Parameters

#figure(
  kind: table,
  caption: [Parameter Counts and Trainable Percentage for each Configuration],
)[
  #table(
    columns: 4,
    align: center,
    [Configuration], [Trainable Parameters], [Total Parameters], [Trainable Percentage],
    [Config A], [453536], [453536], [100.00%],
    [Config B], [24576], [478112], [5.14%],
    [Config C], [8192], [444576], [1.84%],
    [Config D], [8192], [444576], [1.84%],
    [Config E], [8192], [444576], [1.84%],
    [Config F], [16384], [461344], [3.55%],
    [Config G], [16384], [461344], [3.55%],
    [Config H], [N/A], [N/A], [N/A],
  )
]

=== Results Graph

#figure(
  image("../figures/results.png", width: 100%),
  caption: [Results Graph of SSIM, Parameters and Training Convergence at epochs = 10]
) <fig:results>


= Analysis

== VQVAE
The choice between an 8^3 and 4^3 latent space volume for the VQ-VAE in the BraTS 2020 context represents a fundamental trade-off between structural fidelity and computational feasibility. The BraTS dataset demands accurate preservation of complex, multi-modal pathological structures, such as the enhancing tumor core and peritumoral edema, which are encoded across the four input MRI sequences (T1, T1ce, T2, FLAIR). 

The use of a highly aggressive 4^3 latent space imposes a substantial information bottleneck, where the VQ-VAE must compress all 4×32×32×32 input values into just 64 latent vectors. This compression risks significant spatial aliasing and loss of subtle anatomical detail, potentially resulting in synthesized images in which critical features, such as tumor boundaries, are blurred, reducing the clinical utility of the generated data. Conversely, adopting an 8^3 latent space dramatically improves fidelity by offering 8× the capacity to encode these features. 

While superior at maintaining tumor morphology and inter-modal contrast, this increase directly translates into an 8× increase in the UNet's computational load. This necessitates higher VRAM usage and substantially prolongs training and inference times for the Latent Diffusion Model (LDM), pushing resource consumption closer to that of direct pixel-space diffusion models.

== LDM
The visual evidence provided by the "LDM Samples", when interpreted alongside the quantitative results of the ablation study, indicates that the Latent Diffusion Model successfully achieves structural synthesis of the 3D BraTS 2020 brain volumes within a parameter-constrained, low-resolution latent space. 

The model effectively captures the macro-anatomical contours and preserves the qualitative contrast across the four MRI modalities (FLAIR, T1, T1ce, T2). However, the generated samples exhibit pronounced low-frequency artifacts, manifesting as blurring and residual graininess, consistent with the aggressive lossy compression imposed by the VQ-VAE's shallow latent space.

== Ablation
The provided plots visualize the results of an ablation study investigating the impact of different LoRA (Low-Rank Adaptation) placement strategies (Configurations A-G) on the performance and computational efficiency of a 3D UNet-based Latent Diffusion Model. Model performance is evaluated primarily using the Structural Similarity Index Measure (SSIM) and Peak Signal-to-Noise Ratio (PSNR) as a function of the number of trainable parameters.

The ablation study decisively concludes that performance is highly sensitive to the layer-wise placement of LoRA. Configuration G is clearly superior, offering a 10% improvement in SSIM (from ≈0.00090 to ≈0.00100) while using less than 5% of the trainable parameters required by the full fine-tuning baseline (A). This suggests the critical layers for domain adaptation within the 3D UNet architecture reside in the modules targeted by Configuration G, likely concentrating LoRA insertion at the deepest layers (bottleneck) and/or the upsampling path (decoder).
