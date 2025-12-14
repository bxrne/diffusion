#import "@preview/hetvid:0.1.0": *

#show: hetvid.with(
  title: [Mini Project: Diffusion Models in Computer Vision],
  author: "Adam Byrne (22338004) & Dominick Stephens (22343288)",
  affiliation: "University of Limerick",
  header: "CS6524 - SOFTWARE MEETS WORLD 2025/26 SEM1",
  date-created: "2025-11-17",
  date-modified: "2025-11-19",
  abstract: [
    We investigate layer-wise LoRA placement in 3D diffusion models for brain MRI synthesis. Using BraTS 2020, we train eight U-Net configurations varying LoRA injection across encoder, decoder, and bottleneck layers. We evaluate generation quality (FID, SSIM) and computational efficiency (parameters, training time, memory). 
  ],
  toc: true,
)

#outline(
  title: [List of Figures],
  target: figure.where(kind: none),
)

#outline(
  title: [List of Tables],
  target: figure.where(kind: table),
)

#include "sections/01_literature_review.typ"
#include "sections/02_dataset_selection.typ"
#include "sections/03_model_architecture.typ"
#include "sections/04_innovation.typ"
#include "sections/05_implementation_plan.typ"
#include "sections/06_challenges.typ"
#include "sections/07_results.typ"

= References

#bibliography("references.bib", title: none, style: "harvard-cite-them-right")
