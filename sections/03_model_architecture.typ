= Model Architecture

=== Vector Quantized Variational Autoencoder (VQVAE)

The VQVAE compresses 3D volumes from 128×128×128×4 to an 8×8×8×64 latent representation, achieving 16× spatial compression whilst preserving anatomical details. Architecture:
- Encoder: 2 downsampling blocks (128³ → 16³ → 8³) with residual connections
- Quantizer: Discrete codebook with 256 embeddings, embedding dimension 64
- Decoder: 2 upsampling blocks (8³ → 16³ → 128³) with residual connections
- Total parameters: ~4M (4,020,836 parameters, frozen after pre-training)

The VQVAE replaces the continuous latent distribution of standard VAEs with vector quantization, mapping encoder outputs to discrete codebook entries. This approach avoids posterior collapse by ensuring the latent space remains informative whilst maintaining high reconstruction fidelity @vandenoord2017neural.

=== U-Net Denoising Network

The core denoising network operates in the VQVAE latent space (8×8×8×64) with a compact architecture designed for efficiency:

*Architecture*:
- Input projection: 64 channels (from VQVAE embedding dimension) → 32 base channels
- Encoder: 2 residual blocks with time embedding (no spatial downsampling)
- Bottleneck: 2 residual blocks with time embedding
- Decoder: 2 residual blocks with time embedding
- Output projection: 32 base channels → 64 channels
- Skip connection from encoder to decoder
- Time embedding dimension: 128

The compact design maintains spatial dimensions at 8×8×8 throughout, operating directly on the quantized latent space from the VQVAE. This architecture balances model capacity with computational efficiency for 3D medical image generation.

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
- Training: DDPM with 500 diffusion timesteps (base model), 300 timesteps (LoRA fine-tuning)
- Inference: DDIM with 50 steps for efficiency
- Noise schedule: Cosine schedule for improved sample quality

*VQVAE Pre-training*:
- Optimiser: AdamW
- Learning rate: $3 times 10^(-4)$
- Batch size: 16 volumes
- Epochs: 100
- Target: SSIM >0.95

*LDM Base Model Training*:
- Optimiser: AdamW with $beta_1 = 0.9$, $beta_2 = 0.999$
- Learning rate: $1 times 10^(-4)$ with cosine annealing
- Batch size: 8 volumes (limited by GPU memory)
- Epochs: 250
- Mixed precision: FP16 training

*LoRA Fine-tuning*:
- Optimiser: AdamW
- Learning rate: $1 times 10^(-4)$
- Batch size: 16 volumes
- Epochs: 50
- LoRA rank: 16

*Training Phases*:
+ Phase 1 (100 epochs): Pre-train VQVAE on full-resolution volumes
+ Phase 2 (250 epochs): Train base U-Net diffusion model in latent space
+ Phase 3 (50 epochs): Fine-tune with LoRA on medical imaging domain

