= Results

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
  caption: [Training, validation, and testing loss curves across different LoRA placement configurations],
)[
  // Placeholder for training loss plot
]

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
