= Model Architecture

=== Variational Autoencoder (VAE)

The VAE compresses 3D volumes from 128×128×128 to a 32× 32×32×4 latent representation, achieving 16× compression whilst preserving anatomical details. Architecture:
- Encoder: 4 downsampling blocks with residual connections
- Latent bottleneck: Gaussian distribution parameterisation
- Decoder: 4 upsampling blocks with skip connections
- Total parameters: ~50M (frozen after pre-training)

=== U-Net Denoising Network

The core denoising network operates in latent space with transformer-based blocks. The U-Net comprises:

*Encoder Path* (4 levels):
- Each level: 2 residual blocks + self-attention + downsampling
- Channels: 128 → 256 → 512 → 512
- Total encoder parameters: ~180M

*Bottleneck* (1 level):
- 2 residual blocks + self-attention
- Channels: 512
- Total bottleneck parameters: ~40M

*Decoder Path* (4 levels):
- Each level: 2 residual blocks + self-attention + upsampling
- Channels: 512 → 512 → 256 → 128
- Skip connections from encoder
- Total decoder parameters: ~180M

*Total U-Net parameters*: ~400M (base model)

== LoRA Integration Mechanism

LoRA injects low-rank decomposition into existing weight matrices without modifying original parameters. For a pre-trained weight matrix $W in bb(R)^(d times k)$, LoRA adds an update:

$ W' = W + B A $

where $B in bb(R)^(d times r)$, $A in bb(R)^(r times k)$, and $r << min(d, k)$ is the rank. @fig:lora illustrates this decomposition.

#figure(
  image("../figures/lora_mechanism.svg", width: 70%),
  caption: [LoRA parameter injection mechanism showing low-rank decomposition of weight updates. Original weights $W$ remain frozen whilst trainable matrices $A$ and $B$ provide task-specific adaptation.]
) <fig:lora>

=== Injection Targets

Within each transformer block, LoRA can be applied to:
- Self-attention query projection: $W_Q$
- Self-attention key projection: $W_K$
- Self-attention value projection: $W_V$
- Self-attention output projection: $W_O$
- Feed-forward first layer: $W_("FF1")$
- Feed-forward second layer: $W_("FF2")$

Our layer-wise placement study systematically evaluates which combinations of these targets and architectural regions (encoder, bottleneck, decoder) yield optimal parameter-performance trade-offs.

== Training Configuration

*Noise Scheduler*:
- Training: DDPM with 1000 diffusion steps
- Inference: DDIM with 50 steps for efficiency
- Noise schedule: Cosine schedule for improved sample quality

*Optimisation*:
- Optimiser: AdamW with $beta_1 = 0.9$, $beta_2 = 0.999$
- Learning rate: $1 times 10^(-4)$ with cosine annealing
- Batch size: 4 volumes (limited by GPU memory)
- Mixed precision: FP16 training

*Training Phases*:
+ Phase 1 (10k steps): Pre-train VAE on full-resolution volumes
+ Phase 2 (50k steps): Train base U-Net diffusion model
+ Phase 3 (5k steps): Fine-tune with LoRA on medical imaging domain

