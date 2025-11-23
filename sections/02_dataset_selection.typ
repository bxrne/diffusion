= Dataset Selection

== Rationale

For this investigation, we have selected the BraTS (Brain Tumour Segmentation) 2020 dataset as our primary training corpus @brats2020. This dataset provides high-quality, multi-modal MRI scans (T1, T1ce, T2, FLAIR) of brain tumours, offering substantial diversity in anatomical structures and pathological presentations. The BraTS dataset comprises 369 training and 125 validation cases with multiple MRI sequences per patient, providing sufficient data volume for training diffusion models whilst remaining computationally tractable for parameter-efficient fine-tuning experiments.

This dataset is used for an annual segmentation challenge, ensuring well-curated data with expert annotations. We are particularly interested in generating synthetic MRI volumes that capture the complex anatomical and pathological variations present in brain tumours, making BraTS an ideal testbed for evaluating layer-wise LoRA placement strategies in 3D diffusion models.

This dataset is a good candidate for this experiment as it has:
+ *Clinical relevance*: Brain imaging represents a domain where synthetic data generation holds particular value due to privacy concerns and data scarcity
+ *Structured anatomy*: Clear evaluation criteria including ventricular symmetry, grey-white matter boundaries, and tumour morphology
+ *Architectural challenge*: Complex anatomical structures test the expressivity of different LoRA placement strategies

The dataset's resolution (typically 240×240×155 voxels) represents a realistic challenge for 3D diffusion models. For our experiments, we standardise to 128×128×128 volumes to balance model capacity with computational feasibility, consistent with recent literature @wang2024meddiffusion. This resolution maintains sufficient anatomical detail for evaluation whilst enabling efficient training on available GPU resources (Google Colab A100 allocation).

== Data Preprocessing

Preprocessing follows established protocols for medical image normalisation:

+ *Intensity normalisation*: Z-score normalisation per scan to standardise intensity distributions
+ *Spatial resampling*: Isotropic resampling to 1mm³ voxel spacing with trilinear interpolation
+ *Skull stripping*: Brain extraction to focus generation on brain tissue
+ *Volume cropping/padding*: Standardisation to 128³ volumes centred on brain tissue
+ *Data augmentation*: Random rotations (±15°), scaling (0.9-1.1), elastic deformations

== Dataset Splits

We partition the 369 and 125 BraTS cases as follows:
+ *Training set*: 369 cases for model training (pure training set from BraTS 2020) 
+ *Validation set*: 50 cases for hyperparameter tuning and early stopping (random subset from BraTS 2020 validation set)
+ *Test set*: 75 cases for final evaluation of model performance (remaining cases from BraTS 2020 validation set)

This split ensures sufficient data for training whilst maintaining a robust test set for unbiased evaluation of layer-wise placement strategies.

