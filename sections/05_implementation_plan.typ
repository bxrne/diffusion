= Implementation Timeline

== Week 1: Foundation and Base Model
- Download and preprocess BraTS 2020 dataset (normalisation, resampling, skull stripping).
- Develop and test the data pipeline and training splits.
- Implement and train 3D VQVAE model (100 epochs, batch size 16, target SSIM >0.95).
- Establish base latent diffusion model architecture and begin training (U-Net, DDPM, 250 epochs, 500 timesteps).
- Deliverables: Preprocessed dataset, trained VQVAE, base model checkpoint, data visualisation notebook.

== Week 2: LoRA Placement Implementation & Experiments
- Integrate LoRA parameter injection for attention/feed-forward layers in codebase.
- Define and implement 8 layer-wise placement configs (A-H, fixed rank r=16).
- Train all configs (50 epochs each, 300 timesteps); monitor convergence and resource use.
- Develop and validate evaluation metrics (FID, SSIM, PSNR, LPIPS, anatomical metrics).
- Deliverables: All config checkpoints, full evaluation results for each config, learning curves.

== Week 3: Analysis and Visualisation
- Perform quantitative/statistical analysis (tests, convergence, performance table/plots).
- Conduct qualitative analysis (reconstructions, metric breakdowns, qualitative insights).
- Create visualisations (tables and plots).
- Profile computational resources and conduct any final error analysis.
- Deliverables: Analysis notebook, performance/efficiency tables and plots, quality/reconstruction figures.

== Week 4: Synthesis and Reporting
- Organise and write project report (focus: methods, results, discussion, conclusion).
- Compile/label evaluation outputs for report figures.
- Prepare presentation slides showing results, analysis, and key diagrams.
- Deliverables: Complete written report, reproducibility notebook, slide deck, and supporting code/supplementary material.

== Risk Management

*Training Time Overruns*:
- Prioritise configs with most scientific value if time limited; reduce training steps if necessary.

*GPU Quota Exhaustion*:
- Use gradient checkpointing, mixed precision; batch evaluation if needed.

*Evaluation Complexity*:
- Prepare fallback plan: test subset only if resource-limited; use open-source baseline model outputs for comparison if needed.

*Writing Timeline Slippage*:
- Draft results/methods as soon as analysis is available; maintain weekly checkpoints.

