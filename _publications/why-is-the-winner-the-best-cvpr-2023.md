---
title: "Why is the Winner the Best?"
authors: ["Matthias Eisenmann", "Annika Reinke", "Vivienn Weru", "Minu D. Tizabi", "Fabian Isensee", "Tim J. Adler", "Sharib Ali", "…", "Ronast Subedi", "…", "Lena Maier-Hein"]
venue: "Proceedings of the IEEE/CVF Conference on Computer Vision and Pattern Recognition (CVPR), pp. 19955–19966"
venue_short: "CVPR 2023"
year: 2023
date: 2023-06-18
thumbnail: /assets/img/publication_preview/cvpr.jpg
selected: true
tags: [medical, vision]
links:
  paper: https://openaccess.thecvf.com/content/CVPR2023/html/Eisenmann_Why_Is_the_Winner_the_Best_CVPR_2023_paper.html
  arxiv: https://arxiv.org/abs/2303.17719
  scholar: https://scholar.google.com/citations?view_op=view_citation&hl=en&user=ky1Tq6QAAAAJ&citation_for_view=ky1Tq6QAAAAJ:2osOgNQ5qMEC
tldr: >-
  A multi-center study of all 80 competitions at IEEE ISBI 2021 and MICCAI 2021 that identifies what winning
  biomedical image analysis solutions have in common.
highlights:
  - "**80** competitions analyzed (ISBI & MICCAI 2021)"
  - "**63%** of winners used multi-task learning"
  - "**100%** of winners focused on data augmentation"
abstract: >-
  International benchmarking competitions have become fundamental for the comparative performance assessment of
  image analysis methods. However, little attention has been given to investigating what can be learnt from these
  competitions. Do they really generate scientific progress? What are common and successful participation
  strategies? What makes a solution superior to a competing method? To address this gap in the literature, we
  performed a multi-center study with all 80 competitions that were conducted in the scope of IEEE ISBI 2021 and
  MICCAI 2021. Statistical analyses performed based on comprehensive descriptions of the submitted algorithms linked
  to their rank as well as the underlying participation strategies revealed common characteristics of winning
  solutions. These typically include the use of multi-task learning (63%) and/or multi-stage pipelines (61%), and a
  focus on augmentation (100%), image preprocessing (97%), data curation (79%), and postprocessing (66%). The
  "typical" lead of a winning team is a computer scientist with a doctoral degree, five years of experience in
  biomedical image analysis, and four years of experience in deep learning. Two core general development strategies
  stood out for highly-ranked teams: the reflection of the metrics in the method design and the focus on analyzing
  and handling failure cases. According to the organizers, 43% of the winning algorithms exceeded the state of the
  art but only 11% completely solved the respective domain problem. The insights of our study could help researchers
  (1) improve algorithm development strategies when approaching new problems, and (2) focus on open research
  questions revealed by this work.
bibtex: |
  @inproceedings{eisenmann2023winner,
    title     = {Why is the winner the best?},
    author    = {Eisenmann, Matthias and Reinke, Annika and Weru, Vivienn and Tizabi, Minu D and Isensee, Fabian and Adler, Tim J and Ali, Sharib and others},
    booktitle = {Proceedings of the IEEE/CVF Conference on Computer Vision and Pattern Recognition},
    pages     = {19955--19966},
    year      = {2023}
  }
---

## Motivation

Benchmark challenges are how the biomedical imaging community compares methods, but rarely does anyone ask what
these competitions actually teach us. Do they drive scientific progress? What strategies do winning teams share?

## Approach

This large, multi-center study analyzed **all 80 competitions** held at IEEE ISBI 2021 and MICCAI 2021. Participating
teams provided detailed descriptions of their algorithms and development strategies, which were linked to their
final rankings and analyzed statistically.

## Key findings

- Winning solutions typically used **multi-task learning (63%)** and/or **multi-stage pipelines (61%)**.
- Nearly all focused on **augmentation (100%)**, **preprocessing (97%)**, **data curation (79%)**, and
  **postprocessing (66%)**.
- Top teams consistently **reflected the evaluation metric in their method design** and **analyzed failure cases**.
- According to organizers, 43% of winning algorithms exceeded the state of the art, but only 11% fully solved the
  underlying problem, leaving clear open research questions.

## My role

Co-author as part of a participating challenge team. Our team won first place in the
[FetReg 2021 challenge](/publications/hog-multitask-segmentation-media-2023/) at MICCAI 2021, one of the competitions
included in this study.
