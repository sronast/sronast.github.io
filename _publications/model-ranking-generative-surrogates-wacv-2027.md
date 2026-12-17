---
title: "An Annotation-Free Framework for Model Ranking in Unlabeled Target Environments via Generative Surrogates"
authors: ["Ronast Subedi", "Bishal Bashyal", "Aliza Subedi", "Shayok Chakraborty"]
venue: "IEEE/CVF Winter Conference on Applications of Computer Vision (WACV)"
venue_short: "WACV 2027"
year: 2027
date: 2026-12-15
thumbnail: /assets/img/publication_preview/wacv.jpg
figure_caption: >-
  Surrogate data generation pipeline. A VLM extracts target-domain visual attributes from a few unlabeled images,
  an LLM rewrites source captions to be target-aware, and a LoRA fine-tuned diffusion model with ControlNet
  synthesizes labeled target-style samples.
selected: true
tags: [first-author, vlm, data-efficient, vision]
links:
  paper: https://github.com/sronast/vmr_wacv
  code: https://github.com/sronast/vmr_wacv
tldr: >-
  Which pre-trained model should you deploy on a new, unlabeled domain? We generate a labeled surrogate dataset
  in the target style with VLMs, LLMs and diffusion models, and rank models on it, with no target labels or proxy data.
highlights:
  - "**State-of-the-art** ranking correlation on DomainNet, Office-Home & Office-Caltech"
  - "**11.1×** faster than adapting every model in a 40-model zoo"
  - "**Zero** target labels or proxy datasets required"
abstract: >-
  Selecting the optimal Deep Neural Network (DNN) from a Model Zoo, pre-trained in a source environment, for
  adaptation in an unlabeled target environment, is a fundamental challenge in computer vision. Existing approaches
  typically require labeled data in the target domain or multiple proxy datasets to estimate the relative
  performance of the pre-trained source models. However, such assumptions are often impractical in real-world
  scenarios due to computational, privacy, and/or resource constraints. In this paper, we introduce a novel
  generative framework that synthesizes labeled surrogate data in the target environment, which serves as a reliable
  probe for ranking and selecting the optimal pre-trained source model in the target domain. Our ranking pipeline
  first extracts domain-specific visual attributes from a few unlabeled target samples using a Vision-Language Model
  (VLM). Next, an instruction-tuned LLM converts the source image captions into target-aware captions, preserving key
  source domain objects while incorporating the target domain specific visual attributes. Finally, a fine-tunable
  diffusion model generates labeled surrogate samples to supplement the target domain data. Our extensive empirical
  studies across multiple source-target domain pairs from benchmark datasets (DomainNet, Office-Home, and
  Office-Caltech) demonstrate consistent improvements in performance compared to competing baselines in terms of
  different ranking metrics. Moreover, we demonstrate that adapting the model selected by our method for downstream
  tasks in the target domain surpasses a randomly selected model by a significant margin. To the best of our
  knowledge, ours is the first framework to rank models in an unlabeled target environment via labeled surrogate
  synthesis, enabling ranking via label-dependent transferability metrics (which existing unsupervised ranking
  techniques cannot support) and without requiring annotated real or proxy data in the target domain.
bibtex: |
  @inproceedings{subedi2027annotation,
    title     = {An Annotation-Free Framework for Model Ranking in Unlabeled Target Environments via Generative Surrogates},
    author    = {Subedi, Ronast and Bashyal, Bishal and Subedi, Aliza and Chakraborty, Shayok},
    booktitle = {Proceedings of the IEEE/CVF Winter Conference on Applications of Computer Vision (WACV)},
    year      = {2027}
  }
---

## Motivation

Pre-trained models are everywhere, and it is common to have a whole **model zoo** trained on a labeled source
domain. When you need to deploy on a new target domain (for example, moving from real photos to sketches or
paintings), the usual practice is to pick one model at random and adapt it. Ideally you would evaluate every
candidate on labeled target data and pick the best, but in the target domain **there are no labels**. Existing
alternatives either rely on noisy pseudo-labels or search for a labeled proxy dataset that is assumed to look like
the target, which is rarely true in practice.

## Approach

Instead of *searching* for a labeled proxy, we **generate** one. The pipeline synthesizes a labeled surrogate
dataset that looks like the target domain while preserving the objects, and therefore the labels, of the source
images:

1. **Target attribute extraction.** A VLM (Moondream 2) describes a small number of unlabeled target images:
   style, medium, texture, lighting, perspective, and so on. These descriptions are collected into a dictionary of
   target-domain visual attributes.
2. **Target-aware captions.** Source images are captioned by a VLM, and an instruction-tuned LLM
   (Llama-3.1-8B-Instruct) rewrites each caption to include sampled target attributes while keeping the source
   object intact.
3. **Labeled surrogate synthesis.** Stable Diffusion XL, LoRA fine-tuned on the unlabeled target images and
   conditioned on the source image's control maps through **ControlNet**, generates target-style images that keep
   the source structure, so each synthetic image inherits its source label.

Every model in the zoo is then scored on this surrogate set. Because the surrogate data is *labeled*, the models
can be ranked not only by accuracy but also by label-dependent transferability metrics (H-Score, LEEP, LogME, NCE,
PACTran, LFC), which purely unsupervised ranking methods cannot use.

## Results

- **Ranking quality.** Across source-target pairs on DomainNet, Office-Home and Office-Caltech, our rankings agree
  most closely with the ground-truth rankings (Kendall's τ and Spearman's ρ). On DomainNet we obtain the best
  result in 10 to 12 of 12 test cases per domain pair, often outperforming methods that *do* use labeled target or
  proxy data.
- **Accuracy-based ranking.** We consistently beat unsupervised accuracy estimators (ATC, SND, ALine) on every
  source-target pair.
- **Ranking, then adaptation.** Adapting the model we select yields significantly better downstream performance
  than adapting a randomly chosen model.
- **Efficiency.** For a 40-model zoo, generating the surrogates once, ranking, and adapting only the top model
  takes about 7.2 hours, versus about 80 hours to adapt every candidate: an **11.1× speedup**.
- **Few target images needed.** Ranking correlation stays high even when only a small percentage of unlabeled
  target images is available for attribute extraction and LoRA fine-tuning.

## My role

First author. I designed the generative ranking framework, built the VLM–LLM–diffusion pipeline, ran the
experiments, and wrote the paper. The code is available at
[github.com/sronast/vmr_wacv](https://github.com/sronast/vmr_wacv).
