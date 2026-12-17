---
title: "GAN-Based Two-Step Pipeline for Real-World Image Super-Resolution"
authors: ["Rebati Raman Gaire*", "Ronast Subedi*", "Ashim Sharma", "Shishir Subedi", "Sharad Kumar Ghimire", "Subarna Shakya"]
author_note: "* equal contribution"
venue: "ICT with Intelligent Applications: Proceedings of ICTIS 2021, Vol. 1, Springer, pp. 763–772"
venue_short: "ICTIS 2021"
year: 2021
date: 2021-09-01
thumbnail: /assets/img/publication_preview/ictis.jpg
tags: [first-author, vision]
links:
  paper: https://link.springer.com/chapter/10.1007/978-981-16-4177-0_75
  code: https://github.com/rrgaire/Real-World-Image-SR
  scholar: https://scholar.google.com/citations?view_op=view_citation&hl=en&user=ky1Tq6QAAAAJ&citation_for_view=ky1Tq6QAAAAJ:u5HHmVD_uO8C
tldr: >-
  Super-resolving real-world photos by first translating them into "clean" bicubic-like images with a GAN, then
  upscaling 4× with an nESRGAN+ network.
highlights:
  - "**4×** upscaling of real-world low-resolution images"
  - "**Two-step** GAN pipeline: clean, then upscale"
  - "**Open-source** code and trained models"
abstract: >-
  Mostly, the prior works on single image super-resolution are dependent on high-resolution image and their
  bicubically downsampled low-resolution image pairs. Such methods have achieved outstanding results in single image
  super-resolution. Yet, these methods struggle to generalize real-world low-resolution images. Real-world
  low-resolution images have large varieties of degradation, and modeling these degradation accurately is a
  challenging task. Although some works have been proposed to address this problem, their results still lack fine
  perceptual details. Here, we use a GAN-based two-step pipeline to address this challenging problem of real-world
  image super-resolution. At first, we train a GAN network that transforms real-world low-resolution images to a
  space of bicubic images of the same size. This network is trained on real-world low-resolution images as input and
  bicubically downsampled version of their corresponding high-resolution images as ground truth. Then, we employ the
  nESRGAN+ network trained on bicubically downsampled low-resolution and high-resolution image pairs to super-resolve
  the transformed bicubic alike images. Hence, the first network transforms the wide varieties of degraded images
  into the bicubic space, and the second network upscales the first output by the factor of four. We show the
  effectiveness of this work by evaluating its output on various benchmark test datasets and comparing our results
  with other works. We also show that our work outperforms prior works in both qualitative and quantitative
  comparison.
bibtex: |
  @inproceedings{gaire2022gan,
    title        = {GAN-Based Two-Step Pipeline for Real-World Image Super-Resolution},
    author       = {Gaire, Rebati Raman and Subedi, Ronast and Sharma, Ashim and Subedi, Shishir and Ghimire, Sharad Kumar and Shakya, Subarna},
    booktitle    = {ICT with Intelligent Applications: Proceedings of ICTIS 2021, Volume 1},
    pages        = {763--772},
    year         = {2022},
    organization = {Springer}
  }
---

## Motivation

Most super-resolution models are trained on synthetic pairs, a high-resolution image and its bicubically
downsampled copy. They work well on that kind of input but break down on real photos, whose degradations (blur,
noise, compression artifacts) are varied and hard to model.

## Approach

Rather than modeling every real-world degradation, we split the problem into two steps:

1. **Real-to-bicubic translation.** A GAN learns to map real-world low-resolution images into the space of clean,
   bicubic-like images of the same size.
2. **Super-resolution.** An **nESRGAN+** network, trained on standard bicubic pairs, upscales the translated image
   by 4×.

Since the second network only ever sees the kind of input it was trained on, it produces sharper, more faithful
details.

## Results

On several benchmark test sets, the pipeline outperformed prior methods both quantitatively and qualitatively. The
code and trained models are publicly available, and we also built a full-stack web app (ReactJS, Flask, TensorFlow
Serving, Docker) to serve the model.

## My role

Co-first author. I co-designed the two-step pipeline, trained and evaluated the models, and co-wrote the paper.
