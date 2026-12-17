---
title: "A Client-server Deep Federated Learning for Cross-domain Surgical Image Segmentation"
authors: ["Ronast Subedi", "Rebati Raman Gaire", "Sharib Ali", "Anh Nguyen", "Danail Stoyanov", "Binod Bhattarai"]
venue: "MICCAI Workshop on Data Engineering in Medical Imaging (DEMI), Springer LNCS, pp. 21–33"
venue_short: "DEMI @ MICCAI 2023"
year: 2023
date: 2023-10-01
thumbnail: /assets/img/publication_preview/demi.jpg
selected: true
tags: [first-author, medical, vision]
links:
  paper: https://link.springer.com/chapter/10.1007/978-3-031-44992-5_3
  arxiv: https://arxiv.org/abs/2306.08720
  scholar: https://scholar.google.com/citations?view_op=view_citation&hl=en&user=ky1Tq6QAAAAJ&citation_for_view=ky1Tq6QAAAAJ:Tyk-4Ss8FVUC
tldr: >-
  A privacy-preserving federated architecture that adapts surgical and diagnostic image segmentation across
  hospitals without sharing patient data.
highlights:
  - "**Privacy-preserving**: no raw data leaves a center"
  - "**Cross-domain** adaptation between sites"
  - "**2 benchmarks**: polyp and skin-lesion segmentation"
abstract: >-
  This paper presents a solution to the cross-domain adaptation problem for 2D surgical image segmentation,
  explicitly considering the privacy protection of distributed datasets belonging to different centers. Deep
  learning architectures in medical image analysis necessitate extensive training data for better generalization.
  However, obtaining sufficient diagnostic and surgical data is still challenging, mainly due to the inherent cost of
  data curation and the need of experts for data annotation. Moreover, increased privacy and legal compliance
  concerns can make data sharing across clinical sites or regions difficult. Another ubiquitous challenge the medical
  datasets face is inevitable domain shifts among the collected data at the different centers. To this end, we
  propose a Client-server deep federated architecture for cross-domain adaptation. A server hosts a set of immutable
  parameters common to both the source and target domains. The clients consist of the respective domain-specific
  parameters and make requests to the server while learning their parameters and inferencing. We evaluate our
  framework in two benchmark datasets, demonstrating applicability in computer-assisted interventions for endoscopic
  polyp segmentation and diagnostic skin lesion detection and analysis. Our extensive quantitative and qualitative
  experiments demonstrate the superiority of the proposed method compared to competitive baseline and
  state-of-the-art methods.
bibtex: |
  @inproceedings{subedi2023client,
    title        = {A client-server deep federated learning for cross-domain surgical image segmentation},
    author       = {Subedi, Ronast and Gaire, Rebati Raman and Ali, Sharib and Nguyen, Anh and Stoyanov, Danail and Bhattarai, Binod},
    booktitle    = {MICCAI Workshop on Data Engineering in Medical Imaging},
    pages        = {21--33},
    year         = {2023},
    organization = {Springer}
  }
---

## Motivation

Medical segmentation models need large, diverse training sets, but surgical and diagnostic data are expensive to
annotate and often cannot be shared between hospitals because of privacy and legal constraints. On top of that,
images from different centers look different (different equipment, protocols, and patient populations), so a model
trained at one site degrades at another.

## Approach

We propose a **client-server federated architecture** for cross-domain adaptation:

- The **server** hosts a set of *immutable* parameters shared by the source and target domains, capturing
  domain-agnostic knowledge.
- Each **client** (hospital) keeps its own *domain-specific* parameters locally and queries the server during
  training and inference.

Because only model computations, not patient images, cross site boundaries, each center keeps control of its data
while still benefiting from what other centers have learned.

## Results

We evaluated the framework on two benchmarks, **endoscopic polyp segmentation** and **skin lesion segmentation**,
where it outperformed competitive baselines and state-of-the-art methods both quantitatively and qualitatively.

## My role

First author. I designed the federated architecture, implemented it, ran all experiments, and wrote the paper.
