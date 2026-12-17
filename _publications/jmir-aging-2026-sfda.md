---
title: "Predicting Adherence to Computer-Based Cognitive Training Programs Among Older Adults Using Source-Free Domain Adaptation: Algorithm Development and Validation"
authors: ["Ronast Subedi", "Shayok Chakraborty", "Zhe He", "Yuanying Pang", "Shenghao Zhang", "Mia Liza Lustria", "Neil Charness", "Walter Boot"]
venue: "JMIR Aging, vol. 9, e79123"
venue_short: "JMIR Aging"
year: 2026
date: 2026-03-18
thumbnail: /assets/img/publication_preview/jmir_sfda.png
figure_caption: >-
  Source-free domain adaptation: a model trained on a source study's (locked) data initializes the target model,
  which is then adapted using only the target participants' data.
selected: true
tags: [first-author, data-efficient, medical]
links:
  paper: https://aging.jmir.org/2026/1/e79123
  scholar: https://scholar.google.com/citations?view_op=view_citation&hl=en&user=ky1Tq6QAAAAJ&citation_for_view=ky1Tq6QAAAAJ:LkGwnXOMwfcC
tldr: >-
  Predicting when older adults will lapse in cognitive training by adapting models trained on other studies,
  without ever accessing those studies' private data.
highlights:
  - "**First** use of source-free domain adaptation for daily adherence prediction"
  - "**3** cognitive training intervention studies"
  - "**Privacy-preserving**: source data is never shared"
abstract: >-
  Background: Cognitive decline in the aging population presents an unprecedented challenge worldwide. Recent
  research has shown the potential of cognitive training programs to mitigate cognitive decline. However, these
  interventions require sustained adherence to be effective, which can be challenging. Objective: In this study, we
  aim to enhance the accuracy of predicting adherence patterns in cognitive training programs for older adults,
  with the goal of developing personalized support systems that promote adherence and improve cognitive outcomes.
  Methods: A major challenge in developing deep neural networks for predicting adherence patterns is the limited
  availability of individual participants' training data. Although domain adaptation techniques can address this
  issue by leveraging training data from other clinical studies, our research considers a more practical scenario
  where the use of such data from other studies is restricted due to privacy and confidentiality concerns.
  Therefore, we used source-free domain adaptation (SFDA), which uses models trained on other cognitive studies
  without requiring access to the corresponding datasets. To the best of our knowledge, this is the first effort to
  use SFDA to predict older adults' daily adherence to cognitive training programs. Results: Using data from 3
  previously conducted cognitive training intervention studies, our results demonstrated the efficacy of deep
  learning models combined with SFDA to accurately predict adherence lapses while addressing data privacy concerns.
  Conclusions: Our findings indicate that deep learning and SFDA techniques can be useful in the development of
  adherence support systems for computerized cognitive training, aimed at improving the health and well-being of
  older adults.
bibtex: |
  @article{subedi2026predicting,
    title   = {Predicting Adherence to Computer-Based Cognitive Training Programs Among Older Adults Using Source-Free Domain Adaptation: Algorithm Development and Validation},
    author  = {Subedi, Ronast and Chakraborty, Shayok and He, Zhe and Pang, Yuanying and Zhang, Shenghao and Lustria, Mia Liza and Charness, Neil and Boot, Walter},
    journal = {JMIR Aging},
    volume  = {9},
    pages   = {e79123},
    year    = {2026},
    doi     = {10.2196/79123}
  }
---

## Motivation

Computer-based cognitive training can help slow cognitive decline in older adults, but only if people keep doing
it. Predicting adherence lapses ahead of time would allow personalized reminders and support. Deep learning models
for this need more data than any single participant provides. Our [earlier work](/publications/jmir-aging-2024-adherence/)
borrowed data from other participants and studies through domain adaptation. In practice, though, data from other
clinical studies often **cannot be shared** because of privacy and confidentiality constraints.

## Approach

We use **source-free domain adaptation (SFDA)**. Instead of sharing data, a study shares only a *trained model*:

- A 1D convolutional network is trained on a **source** study's participants to predict whether a participant
  will meet the minimum adherence level on the next day, based on recent play patterns.
- That model initializes a model for the **target** participants, which is then adapted using only the target
  data, with SFDA techniques such as local structure clustering. The source dataset itself is never accessed.

To our knowledge, this is the first use of SFDA to predict older adults' daily adherence to cognitive training.

## Results

Using data from **three** previously conducted cognitive training intervention studies, deep learning models
combined with SFDA accurately predicted adherence lapses while keeping the source studies' data private.

## My role

First author. I developed the source-free domain adaptation approach, ran the experiments, and wrote the paper.
