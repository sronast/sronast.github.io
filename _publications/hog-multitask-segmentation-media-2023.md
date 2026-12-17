---
title: "Histogram of Oriented Gradients Meet Deep Learning: A Novel Multi-task Deep Network for 2D Surgical Image Semantic Segmentation"
authors: ["Binod Bhattarai", "Ronast Subedi*", "Rebati Raman Gaire*", "Eduard Vazquez", "Danail Stoyanov"]
author_note: "* equal contribution"
venue: "Medical Image Analysis, vol. 85, 102747"
venue_short: "MedIA 2023"
year: 2023
date: 2023-01-15
thumbnail: /assets/img/publication_preview/hog.jpg
award: "Winner, FetReg 2021 @ MICCAI"
selected: true
tags: [first-author, medical, vision]
links:
  paper: https://doi.org/10.1016/j.media.2023.102747
  pdf: https://www.sciencedirect.com/science/article/pii/S1361841523000087
  code: https://github.com/rrgaire/medical_image_segmentation
  scholar: https://scholar.google.com/citations?view_op=view_citation&hl=en&user=ky1Tq6QAAAAJ&citation_for_view=ky1Tq6QAAAAJ:9yKSN-GCB0IC
tldr: >-
  Multi-task segmentation without extra labels: HOG features generated automatically serve as a free auxiliary
  task, improving UNet and U2Net and winning the FetReg 2021 challenge.
highlights:
  - "**1st place** in the FetReg EndoVis challenge at MICCAI 2021"
  - "**Up to 13%** IoU gain over UNet / U2Net baselines"
  - "**Zero** extra annotation for the auxiliary task"
abstract: >-
  We present our novel deep multi-task learning method for medical image segmentation. Existing multi-task methods
  demand ground truth annotations for both the primary and auxiliary tasks. Contrary to it, we propose to generate
  the pseudo-labels of an auxiliary task in an unsupervised manner. To generate the pseudo-labels, we leverage
  Histogram of Oriented Gradients (HOGs), one of the most widely used and powerful hand-crafted features for
  detection. Together with the ground truth semantic segmentation masks for the primary task and pseudo-labels for
  the auxiliary task, we learn the parameters of the deep network to minimize the loss of both the primary task and
  the auxiliary task jointly. We employed our method on two powerful and widely used semantic segmentation networks:
  UNet and U2Net to train in a multi-task setup. To validate our hypothesis, we performed experiments on two
  different medical image segmentation data sets. From the extensive quantitative and qualitative results, we
  observe that our method consistently improves the performance compared to the counter-part method. Moreover, our
  method is the winner of FetReg Endovis Sub-challenge on Semantic Segmentation organised in conjunction with MICCAI
  2021.
bibtex: |
  @article{bhattarai2023histogram,
    title     = {Histogram of oriented gradients meet deep learning: A novel multi-task deep network for 2D surgical image semantic segmentation},
    author    = {Bhattarai, Binod and Subedi, Ronast and Gaire, Rebati Raman and Vazquez, Eduard and Stoyanov, Danail},
    journal   = {Medical Image Analysis},
    volume    = {85},
    pages     = {102747},
    year      = {2023},
    publisher = {Elsevier}
  }
---

## Motivation

Multi-task learning, training one network on a main task and a related auxiliary task, is a reliable way to learn
better features. In medical imaging, though, every auxiliary task normally needs its own expert annotations, which
are slow and expensive to collect. We asked: *can we get the benefit of multi-task learning without annotating
anything extra?*

## Approach

We use **Histogram of Oriented Gradients (HOG)**, a classic hand-crafted descriptor of edges and shape, to create
pseudo-labels for an auxiliary task automatically. The network has two heads:

- a **segmentation head** trained on the ground-truth masks (primary task), and
- a **HOG-prediction head** trained to reproduce the HOG features of the input (auxiliary task).

Both losses are minimized jointly, so the shared encoder learns structure-aware features at no annotation cost. We
plugged this into two widely used segmentation networks, **UNet** and **U2Net**.

## Results

On two medical image segmentation datasets, the HOG-based multi-task models consistently beat their single-task
counterparts, improving IoU by up to 13%. The method won **first place in the FetReg 2021 EndoVis sub-challenge on
placental vessel segmentation** at MICCAI 2021.

## My role

Co-first author. I co-developed the multi-task method, implemented the models, ran the experiments, and was part of
the team that won the FetReg challenge.
