---
title: "Ranking Models Without Labels: Generating a Target Domain to Test On"
description: >-
  You have a zoo of pre-trained models and a new domain with no labels. Which model should you deploy? A
  walkthrough of our WACV 2027 paper, which answers this by synthesizing a labeled surrogate of the target domain
  with a VLM, an LLM and a diffusion model.
tags: [model-selection, domain-adaptation, diffusion, vlm, paper-walkthrough]
---

Picture a common situation. You have a **model zoo**: dozens of networks trained on the same labeled source data
but with different architectures, pre-training and hyperparameters. Now you need to deploy on a new **target
domain** (sketches instead of photos, or paintings, or clip art), and you have plenty of target images but **no
labels**.

Which model do you pick?

With labels, the answer is easy: evaluate every model on the target data and take the best one. Without labels,
people usually pick one at random and adapt it with unsupervised domain adaptation (UDA), hoping it was a good
starting point. This post walks through our
[WACV 2027 paper](/publications/model-ranking-generative-surrogates-wacv-2027/), which takes a different route:
**if there's no labeled target data, generate some.**

## Why existing approaches fall short

There are two main families of label-free model ranking:

- **Pseudo-labels or unsupervised accuracy estimators** (such as ATC, SND and ALine) guess each model's accuracy
  without labels. Pseudo-labels are noisy, and these methods can only rank by accuracy. They cannot use
  transferability metrics like LEEP, LogME or H-Score, which need labeled samples.
- **Proxy-dataset methods** search a collection of other labeled datasets for one that resembles the target. That
  assumes such a dataset exists, which is often not true in practice.

## The idea: a labeled surrogate of the target domain

We construct a synthetic dataset that **looks like the target domain** while **keeping the labels of the source
images**. Then we rank the models on that surrogate as if it were labeled target data.

![Surrogate data generation pipeline](/assets/img/publication_preview/wacv.jpg)

The pipeline has three stages.

### 1. Describe the target domain in words

A vision-language model (we use Moondream 2) looks at a small number of unlabeled target images and describes their
visual traits: style, medium, texture, lighting, perspective, level of detail, mood. Pooling these answers gives a
**dictionary of target-domain attributes**, a compact text summary of what the target domain looks like.

### 2. Rewrite source captions in the target style

Each labeled source image gets a caption from a VLM. An instruction-tuned LLM (Llama-3.1-8B-Instruct) then
rewrites that caption, keeping the object intact but blending in attributes sampled from the target dictionary.
"A photo of an ambulance on a street" turns into something like "a pencil sketch of an ambulance, rough hatching,
monochrome."

### 3. Generate images that keep the label

Stable Diffusion XL, **LoRA fine-tuned** on the unlabeled target images, generates an image from the rewritten
caption. To make sure the generated image still shows the *same object*, and therefore keeps the source label, we
condition generation on the source image's structure through **ControlNet**.

The result is a labeled dataset in the target style. Every model in the zoo is evaluated on it, and the models are
ranked.

## Does it work?

We compared the predicted rankings against ground-truth rankings (obtained with real target labels) using Kendall's
τ and Spearman's ρ, on DomainNet, Office-Home and Office-Caltech.

- **Transferability-based ranking.** Because the surrogate data is labeled, we can rank with six transferability
  metrics (H-Score, LEEP, LogME, NCE, PACTran, LFC). On DomainNet, our method gave the best result in 10 to 12 of
  the 12 test cases for each domain pair, and in most cases it beat methods that *do* use labeled target or proxy
  data.
- **Accuracy-based ranking.** It consistently outperformed the unsupervised accuracy estimators on every
  source-target pair.
- **Both components matter.** Removing the target attributes or removing ControlNet lowers ranking quality. The
  attributes steer the style, and ControlNet keeps the label correct.
- **It needs few target images.** Ranking stays accurate even when only a small percentage of the unlabeled target
  data is used to build the attribute dictionary and fine-tune the LoRA.

## Rank first, then adapt

The practical payoff shows up when you include adaptation. For a 40-model zoo on Real → Sketch:

| Approach | Estimated time |
| --- | --- |
| Adapt all 40 models with UDA, then pick the best | ~80 hours |
| Ours: generate surrogates once, rank, adapt only the top model | ~7.2 hours |

That is roughly an **11× speedup**, and adapting the model we select clearly beats adapting a randomly chosen
one.

## Limitations

As with domain adaptation in general, things get harder when the gap between source and target is very large. In
that case, both generating faithful surrogates and adapting the chosen model become more difficult.

## Takeaway

Generative models are good enough now that we can **create the evaluation data we're missing**. By combining a VLM
to describe the target, an LLM to translate captions, and a diffusion model to render labeled images, we can choose
the right pre-trained model for an unlabeled domain without any target annotations.

The code is open-source at [github.com/sronast/vmr_wacv](https://github.com/sronast/vmr_wacv), and the full
details are in the [paper page](/publications/model-ranking-generative-surrogates-wacv-2027/).
