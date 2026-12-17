---
title: "Empowering Active Learning for 3D Molecular Graphs with Geometric Graph Isomorphism"
authors: ["Ronast Subedi*", "Lu Wei*", "Wenhan Gao*", "Shayok Chakraborty†", "Yi Liu†"]
author_note: "* equal contribution · † corresponding author"
venue: "Advances in Neural Information Processing Systems (NeurIPS)"
venue_short: "NeurIPS 2024"
year: 2024
date: 2024-12-10
thumbnail: /assets/img/publication_preview/neurips.png
selected: true
tags: [first-author, data-efficient]
links:
  paper: https://openreview.net/forum?id=He2GCHeRML
  pdf: https://openreview.net/pdf?id=He2GCHeRML
  code: https://github.com/sronast/al_3dgraph
  scholar: https://scholar.google.com/citations?view_op=view_citation&hl=en&user=ky1Tq6QAAAAJ&citation_for_view=ky1Tq6QAAAAJ:W7OEmFMy1HYC
tldr: >-
  A principled active learning framework for 3D molecular graphs that picks samples which are both
  geometrically diverse and uncertain, cutting the cost of expensive DFT labels.
highlights:
  - "**>7%** improvement over baseline active learning methods"
  - "**Provably** at least as expressive as the Geometric Weisfeiler-Lehman test"
  - "**QP-based** sampling that unifies diversity and uncertainty"
abstract: >-
  Molecular learning is pivotal in many real-world applications, such as drug discovery. Supervised learning
  requires heavy human annotation, which is particularly challenging for molecular data; e.g., the commonly used
  density functional theory (DFT) is highly computationally expensive. Active learning (AL) automatically queries
  labels for the most informative samples, thereby remarkably alleviating the annotation hurdle. In this paper, we
  present a principled AL paradigm for molecular learning, where we treat molecules as 3D molecular graphs.
  Specifically, we propose a new diversity sampling method to eliminate mutual redundancy built on distributions of
  3D geometries. We first propose a set of new 3D graph isometries for 3D graph isomorphism analysis. Our method is
  provably at least as expressive as the Geometric Weisfeiler-Lehman (GWL) test. The moments of the distributions of
  the associated geometries are then extracted for efficient diversity computing. To ensure our AL paradigm selects
  samples with maximal uncertainties, we carefully design a Bayesian geometric graph neural network to compute
  uncertainties specifically for 3D molecular graphs. We pose active sampling as a quadratic programming (QP) problem
  using the proposed components. Experimental results demonstrate the effectiveness of our AL paradigm, as well as
  the proposed diversity and uncertainty methods.
bibtex: |
  @inproceedings{subedi2024empowering,
    title     = {Empowering Active Learning for 3D Molecular Graphs with Geometric Graph Isomorphism},
    author    = {Subedi, Ronast and Wei, Lu and Gao, Wenhan and Chakraborty, Shayok and Liu, Yi},
    booktitle = {Advances in Neural Information Processing Systems},
    volume    = {37},
    pages     = {55507--55537},
    year      = {2024}
  }
---

## Motivation

Machine learning on molecules powers applications such as drug discovery and materials design, but supervised
models need labels, and for molecules those labels are expensive: computing properties with density functional
theory (DFT) can take hours of compute per molecule. **Active learning** reduces this cost by choosing *which*
molecules are worth labeling. Most existing active learning methods, however, were designed for images or text and
ignore the 3D geometry that determines a molecule's properties.

## Approach

We treat each molecule as a **3D molecular graph** and design both halves of a good active learning criterion
specifically for that structure:

- **Diversity from 3D geometry.** We introduce a new set of 3D graph isometries for analyzing 3D graph isomorphism,
  and show the resulting representation is provably at least as expressive as the Geometric Weisfeiler-Lehman (GWL)
  test. Moments of the distributions of these geometric quantities give a compact signature per molecule, so
  redundancy between candidates can be measured efficiently.
- **Uncertainty from a Bayesian geometric GNN.** A Bayesian geometric graph neural network estimates how unsure the
  model is about each unlabeled molecule.
- **Selection as an optimization problem.** Diversity and uncertainty are combined into a quadratic program (QP),
  which selects a batch of molecules that are informative *and* non-redundant.

## Results

Across molecular property prediction benchmarks, the framework outperforms standard active learning baselines,
improving performance by more than 7% over baseline AL methods. Ablations show that both the geometric diversity
term and the uncertainty term contribute to the gains.

## My role

Co-first author. I designed and implemented the active learning pipeline, ran the experiments, and contributed to
writing the paper. The code is open-source at [github.com/sronast/al_3dgraph](https://github.com/sronast/al_3dgraph).
