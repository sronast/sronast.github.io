---
title: "Placental Vessel Segmentation and Registration in Fetoscopy: Literature Review and MICCAI FetReg2021 Challenge Findings"
authors: ["Sophia Bano", "Alessandro Casella", "Francisco Vasconcelos", "Abdul Qayyum", "Abdesslam Benzinou", "Moona Mazher", "…", "Ronast Subedi", "…", "Danail Stoyanov"]
venue: "Medical Image Analysis, 103066"
venue_short: "MedIA 2024"
year: 2024
date: 2024-01-01
thumbnail: /assets/img/publication_preview/fetreg.jpg
tags: [medical, vision]
links:
  paper: https://www.sciencedirect.com/science/article/pii/S1361841523003262
  scholar: https://scholar.google.com/citations?view_op=view_citation&hl=en&user=ky1Tq6QAAAAJ&citation_for_view=ky1Tq6QAAAAJ:d1gkVwhDpl0C
tldr: >-
  Findings of the MICCAI FetReg2021 challenge, which released the first large-scale multi-center fetoscopy dataset
  for placental scene segmentation and video mosaicking, plus a literature review of computer-assisted TTTS surgery.
highlights:
  - "**2,060** pixel-annotated images from 18 in-vivo procedures"
  - "**First** large-scale multi-center TTTS fetoscopy dataset"
  - "**7** teams benchmarked on segmentation & registration"
abstract: >-
  Fetoscopy laser photocoagulation is a widely adopted procedure for treating Twin-to-Twin Transfusion Syndrome
  (TTTS). The procedure involves photocoagulation pathological anastomoses to restore a physiological blood exchange
  among twins. The procedure is particularly challenging, from the surgeon's side, due to the limited field of view,
  poor manoeuvrability of the fetoscope, poor visibility due to amniotic fluid turbidity, and variability in
  illumination. These challenges may lead to increased surgery time and incomplete ablation of pathological
  anastomoses, resulting in persistent TTTS. Computer-assisted intervention (CAI) can provide TTTS surgeons with
  decision support and context awareness by identifying key structures in the scene and expanding the fetoscopic
  field of view through video mosaicking. Research in this domain has been hampered by the lack of high-quality data
  to design, develop and test CAI algorithms. Through the Fetoscopic Placental Vessel Segmentation and Registration
  (FetReg2021) challenge, which was organized as part of the MICCAI2021 Endoscopic Vision (EndoVis) challenge, we
  released the first large-scale multi-center TTTS dataset for the development of generalized and robust semantic
  segmentation and video mosaicking algorithms with a focus on creating drift-free mosaics from long duration
  fetoscopy videos. For this challenge, we released a dataset of 2060 images, pixel-annotated for vessels, tool,
  fetus and background classes, from 18 in-vivo TTTS fetoscopy procedures and 18 short video clips of an average
  length of 411 frames for developing placental scene segmentation and frame registration for mosaicking techniques.
  Seven teams participated in this challenge and their model performance was assessed on an unseen test dataset of
  658 pixel-annotated images from 6 fetoscopic procedures and 6 short clips. The challenge provided an opportunity to
  create generalized solutions for fetoscopic scene understanding and mosaicking. In this paper, we present the
  findings of the FetReg2021 challenge, alongside reporting a detailed literature review for CAI in TTTS fetoscopy.
bibtex: |
  @article{bano2023placental,
    title     = {Placental vessel segmentation and registration in fetoscopy: literature review and MICCAI FetReg2021 challenge findings},
    author    = {Bano, Sophia and Casella, Alessandro and Vasconcelos, Francisco and Qayyum, Abdul and Benzinou, Abdesslam and Mazher, Moona and others},
    journal   = {Medical Image Analysis},
    pages     = {103066},
    year      = {2023},
    publisher = {Elsevier}
  }
---

## Background

Twin-to-Twin Transfusion Syndrome (TTTS) is treated with fetoscopic laser surgery, a procedure made difficult by a
narrow field of view, poor visibility, and changing illumination. Computer-assisted tools that segment vessels and
stitch video frames into a wider mosaic could help surgeons, but progress has been limited by a lack of public data.

## The challenge

The **FetReg2021** challenge, part of the MICCAI 2021 EndoVis challenges, released the first large-scale,
multi-center TTTS dataset:

- **Segmentation:** 2,060 images from 18 in-vivo procedures, pixel-annotated for vessels, tool, fetus, and
  background.
- **Registration / mosaicking:** 18 video clips averaging 411 frames.
- Methods were evaluated on an unseen test set of 658 annotated images and 6 clips from 6 procedures.

The paper reports the results of the seven participating teams and a detailed literature review of
computer-assisted intervention in TTTS fetoscopy.

## My role

Co-author as a member of a participating team. Our team's
[HOG-based multi-task segmentation method](/publications/hog-multitask-segmentation-media-2023/) won first place in
the segmentation task of the challenge.
