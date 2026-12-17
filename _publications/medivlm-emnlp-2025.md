---
title: "MediVLM: A Vision Language Model for Radiology Report Generation from Medical Images"
authors: ["Debanjan Goswami", "Ronast Subedi", "Shayok Chakraborty"]
venue: "Findings of the Association for Computational Linguistics: EMNLP 2025, pp. 10287–10304"
venue_short: "EMNLP 2025"
year: 2025
date: 2025-11-04
thumbnail: /assets/img/publication_preview/medivlm.jpg
figure_caption: >-
  MediVLM architecture: a Faster R-CNN extracts salient anatomical regions, CLIP-ViT and ClinicalBERT encode
  image patches and text, a contrastive projection layer and cross-attention fuse them, and a fine-tuned GPT-2
  decoder writes the report.
selected: true
tags: [vlm, medical]
links:
  paper: https://aclanthology.org/2025.findings-emnlp.544/
  pdf: https://aclanthology.org/2025.findings-emnlp.544.pdf
  code: https://sites.google.com/view/medivlm/home
  scholar: https://scholar.google.com/citations?view_op=view_citation&hl=en&user=ky1Tq6QAAAAJ&citation_for_view=ky1Tq6QAAAAJ:ufrVoPGSRksC
tldr: >-
  A vision-language model that focuses on salient anatomical regions to write radiology reports, can be trained
  even when no reports are available, and outputs a severity score to help prioritize patients.
highlights:
  - "**3** benchmarks: IU X-Ray, CASIA-CXR and MIMIC-CXR"
  - "**Report-free** training through pseudo-labeling"
  - "**Severity score** to flag patients who need urgent care"
abstract: >-
  Generating radiology reports from medical images has garnered sufficient attention in the research community.
  While existing methods have demonstrated promise, they often tend to generate reports that are factually
  incomplete and inconsistent, fail to focus on informative regions within an image, and impose strong annotation
  assumptions, such as bounding box annotations, image level annotations (which can be challenging to obtain) for
  model training. In this paper, we propose MediVLM, a vision language model (VLM) for radiology report generation
  from medical images. The proposed model consists of a pre-trained object detector to extract the salient
  anatomical regions from the images, an image encoder, a text encoder, a module to align the visual and text
  representations, a cross attention layer to fuse the two representations and finally, a transformer based
  decoder to generate the final report. MediVLM can generate radiology reports even when no reports are available
  for training; this is an extremely useful feature, as curating such reports is a labor-intensive task. Further,
  it computes a severity score (depicting the seriousness of a patient's medical condition) from the generated
  radiology reports, which can be used to prioritize patients who need immediate medical attention. Our extensive
  empirical analyses on three benchmark datasets corroborate the promise and potential of our method against
  competing baselines.
bibtex: |
  @inproceedings{goswami-etal-2025-medivlm,
    title     = {{M}edi{VLM}: A Vision Language Model for Radiology Report Generation from Medical Images},
    author    = {Goswami, Debanjan and Subedi, Ronast and Chakraborty, Shayok},
    booktitle = {Findings of the Association for Computational Linguistics: EMNLP 2025},
    month     = nov,
    year      = {2025},
    address   = {Suzhou, China},
    publisher = {Association for Computational Linguistics},
    url       = {https://aclanthology.org/2025.findings-emnlp.544/},
    doi       = {10.18653/v1/2025.findings-emnlp.544},
    pages     = {10287--10304}
  }
---

## Motivation

Writing radiology reports is slow, and trained radiologists are scarce. Automatic report generation could help,
but existing methods often produce reports that are **incomplete** (they miss findings) or **inconsistent** (they
state incorrect facts). Many of them also use image-level features, so they don't focus on the specific regions
that contain abnormalities, and some need extra annotations such as bounding boxes that are expensive to collect.

## Approach

MediVLM combines region-level vision with clinical language models:

- **Region extraction (frozen).** A pre-trained Faster R-CNN finds the most salient anatomical regions. These
  patches are cropped, and their box coordinates are encoded so spatial information is kept.
- **Image and text encoders (frozen).** CLIP-ViT encodes the image patches and ClinicalBERT encodes the reports. A
  BioT5 decoder first cleans up partial or incoherent input reports.
- **Alignment and fusion (trainable).** A projection layer aligns image and text embeddings with a contrastive
  loss, and a cross-attention module fuses them.
- **Report decoder (fine-tuned).** Layers from a pre-trained GPT-2 generate the final free-text report.

Two practical features stand out:

- **Training without reports.** When no ground-truth reports are available, MediVLM uses a pseudo-labeling
  strategy and trains on its own generated reports, with no change to the architecture.
- **Severity scoring.** A severity score computed from the generated report summarizes how serious the patient's
  condition is, which can help prioritize patients who need immediate attention.

## Results

We evaluated MediVLM on **IU X-Ray**, **CASIA-CXR** (French-language reports, Pneumonia category) and
**MIMIC-CXR**. On IU X-Ray, MediVLM achieves the highest scores on all language metrics (BLEU-1 to BLEU-4, METEOR,
ROUGE-L), outperforming recent methods such as HistGen and X-RGen. On clinically oriented metrics (BERTScore,
RadGraph-F1 and RaTEScore), it outperforms all baselines on every metric. On CASIA-CXR it achieves the best result
on four of the six language metrics.

## My role

Second author. I worked on developing the model for radiology report generation and severity scoring.
