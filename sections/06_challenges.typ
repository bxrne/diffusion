= Challenges and Expected Outcomes

== Technical Challenges

*Posterior Collapse in Standard VAEs*: Initial experiments with standard variational autoencoders revealed the fundamental posterior collapse problem @vandenoord2017neural. The model could achieve either high-quality reconstructions or an informative latent space, but not both simultaneously. This trade-off is inherent to the KL divergence term in the VAE objective, which encourages the posterior to match the prior, often resulting in the encoder ignoring the input and producing uninformative latents. *Solution*: We switched to Vector Quantized VAE (VQVAE), which replaces continuous latent distributions with discrete codebook quantization. This approach eliminates posterior collapse by design, ensuring both high reconstruction fidelity and meaningful latent representations suitable for diffusion model training.

*GPU Memory*: 3D volumes strain memory. Mitigation: gradient checkpointing, FP16, batch size 8 for LDM (16 for VQVAE pre-training).

*Training Stability*: Diffusion models can diverge. Mitigation: gradient clipping (norm 1.0), EMA weights (decay 0.9999), cosine noise schedule.

*Evaluation*: Standard metrics may miss anatomical errors. Mitigation: multi-metric evaluation (4 quality + 3 anatomical metrics), visual inspection.

== Practical Considerations

*Timeline*: Training is time-intensive. Mitigation: parallel config training, weekly checkpoints, prioritise Configs B-D if constrained.

*Reproducibility*: Fixed seeds (data: 42, model: 123), version control, saved checkpoints and model files, comprehensive documentation.

*Resources*: Limited GPU quota. Mitigation: efficient compute usage, Kaggle backup, prioritised experiment configs.

