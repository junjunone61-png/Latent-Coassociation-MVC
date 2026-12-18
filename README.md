# The Equivalence of Multi-view Clustering via Latent Co-association Matrix

MATLAB examples for the paper by Yalan Qin and Hanzhou Wu (ICLR 2027).

This repository contains two demonstrations, BinAlpha and Caltech20. They start from precomputed pools of base clusterings. They do not regenerate the pools or reproduce every experiment in the paper.

## Quick start

Open the repository root as the MATLAB Current Folder. The original scripts use Windows paths. Save your workspace before running either script because each starts with `clear`.

Check that MATLAB can find the normalization function with `which normr`. The scripts use `parfor` for repeated runs. Parallel execution uses Parallel Computing Toolbox.

Run one command at a time in the MATLAB Command Window.

```matlab
demo_iclr_BinAlpha
```

or

```matlab
demo_iclr_CalTech20
```

Each demo randomly draws 10 base clusterings per trial and repeats the experiment 20 times. The last two values printed are mean clustering accuracy (ACC) and normalized mutual information (NMI), in that order. Per-trial results remain in `ACC_SC` and `NMI_SC` until the workspace is cleared. Random sampling and clustering initialization can change the results.

## Files

| Path | Purpose |
| --- | --- |
| `bc_pool_binalpha.mat`, `binalpha_uni.mat` | BinAlpha inputs |
| `bc_pool_Caltech20.mat` | Caltech20 inputs |
| `auxiliaryfunction/` | Co-association matrices and TensorEnsemble |
| `twist/` | Tensor shrinkage and supporting routines |
| `baseline_clustering_method_csc.m` | Spectral clustering and evaluation |
| `ClusteringMeasure/` | Clustering and evaluation utilities |

## Attribution

Please cite the paper when using these experiments. Original attribution notices are retained in the supporting MATLAB files. Third-party code and datasets remain subject to their respective terms.
