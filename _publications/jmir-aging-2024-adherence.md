---
title: "Predicting Adherence to Computer-Based Cognitive Training Programs Among Older Adults: Study of Domain Adaptation and Deep Learning"
authors: ["Ankita Singh", "Shayok Chakraborty", "Zhe He", "Yuanying Pang", "Shenghao Zhang", "Ronast Subedi", "Mia Liza Lustria", "Neil Charness", "Walter Boot"]
venue: "JMIR Aging, vol. 7, no. 1, e53793"
venue_short: "JMIR Aging"
year: 2024
date: 2024-09-16
thumbnail: /assets/img/publication_preview/jmir_gaf.png
figure_caption: >-
  Each participant's time series of play behavior is normalized, mapped to polar coordinates, and converted into a
  Gramian angular field (GAF) image, which is used to cluster participants with similar patterns for domain adaptation.
tags: [data-efficient, medical]
links:
  paper: https://aging.jmir.org/2024/1/e53793
  scholar: https://scholar.google.com/citations?view_op=view_citation&hl=en&user=ky1Tq6QAAAAJ&citation_for_view=ky1Tq6QAAAAJ:YsMSGLbcyi4C
tldr: >-
  Domain adaptation and deep learning to predict which older adults will adhere to computer-based cognitive
  training, improving accuracy, recall, and F1 by more than 15% over baselines.
highlights:
  - "**>15%** improvement in accuracy, recall, and F1 over baselines"
  - "**Best accuracy** with domain adaptation in all 3 experiments"
  - "**GAF images** turn time series into images for clustering"
abstract: >-
  Background: Cognitive impairment and dementia pose a significant challenge to the aging population, impacting
  the well-being, quality of life, and autonomy of affected individuals. As the population ages, this will place
  enormous strain on health care and economic systems. While computerized cognitive training programs have
  demonstrated some promise in addressing cognitive decline, adherence to these interventions can be challenging.
  Objective: The objective of this study is to improve the accuracy of predicting adherence lapses to ultimately
  develop tailored adherence support systems to promote engagement with cognitive training among older adults.
  Methods: Data from 2 previously conducted cognitive training intervention studies were used to forecast
  adherence levels among older participants. Deep convolutional neural networks were used to leverage their
  feature learning capabilities and predict adherence patterns based on past behavior. Domain adaptation (DA) was
  used to address the challenge of limited training data for each participant, by using data from other
  participants with similar playing patterns. Time series data were converted into image format using Gramian
  angular fields, to facilitate clustering of participants during DA. To the best of our knowledge, this is the
  first effort to use DA techniques to predict older adults' daily adherence to cognitive training programs.
  Results: Our results demonstrated the promise and potential of deep neural networks and DA for predicting
  adherence lapses. In all 3 studies, using 2 independent datasets, DA consistently produced the best accuracy
  values. Conclusions: Our findings highlight that deep learning and DA techniques can aid in the development of
  adherence support systems for computerized cognitive training, as well as for other interventions aimed at
  improving health, cognition, and well-being.
bibtex: |
  @article{singh2024predicting,
    title     = {Predicting Adherence to Computer-Based Cognitive Training Programs Among Older Adults: Study of Domain Adaptation and Deep Learning},
    author    = {Singh, Ankita and Chakraborty, Shayok and He, Zhe and Pang, Yuanying and Zhang, Shenghao and Subedi, Ronast and Lustria, Mia Liza and Charness, Neil and Boot, Walter},
    journal   = {JMIR Aging},
    volume    = {7},
    number    = {1},
    pages     = {e53793},
    year      = {2024},
    doi       = {10.2196/53793},
    publisher = {JMIR Publications}
  }
---

## Motivation

Cognitive training programs delivered on computers are a promising, scalable way to support cognitive health in
older adults, yet many participants stop using them. Accurately predicting adherence from early usage data would
let program designers personalize reminders or support. The challenge is that data from a single study is small,
and models trained on one cohort do not always generalize to another.

## Approach

Given a participant's play patterns over the previous days, a deep convolutional network predicts whether they
will meet the minimum adherence level the next day. Because each participant contributes little data, we used
**domain adaptation** to borrow data from other participants with similar playing patterns. To find those
participants, each time series is converted into a **Gramian angular field** image, and participants are
clustered on these images before adaptation. Data came from two previously conducted cognitive training
intervention studies.

## Results

Across all three experiments on the two independent datasets, domain adaptation consistently gave the best
accuracy, improving accuracy, recall, and F1 score by more than 15% compared with baseline methods.

## My role

Co-author. I developed the domain adaptation CNN models and ran the experiments. This line of work continues in our
[source-free domain adaptation paper (JMIR Aging 2026)](/publications/jmir-aging-2026-sfda/).
