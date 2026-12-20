---
layout: archive
title: "Research"
permalink: /research/
author_profile: true
description: "Xianqi Deng’s research on molecular language models, fluorescent nanoclusters, molecular energies, and infrared spectroscopy."
---

<div class="research-content" markdown="1">

<nav aria-label="Research topics" markdown="1">
- [Learned masking](#learned-masking)
- [Token geometry](#token-geometry)
- [DNA design](#dna-design)
- [Molecular energies](#molecular-energies)
- [IR spectra](#infrared-spectra)
- [LoRA course project](#graph-lora)
</nav>

## Learning which molecular tokens to mask
{: #learned-masking}

A molecular language model can often infer a missing token from its immediate neighbors. I use reinforcement learning to choose which tokens to hide together during pretraining. As a teacher model improves, the policy seeks out combinations it still struggles to reconstruct. I study whether this helps the model learn how distant parts of a molecule jointly influence its properties.

## Predicting sequence properties from token embeddings
{: #token-geometry}

Averaging token embeddings can obscure relationships between distant parts of a sequence. In [Token Embedding Geometry (TEG)](https://doi.org/10.1137/1.9781611979329.48), we build a graph that connects tokens if they are neighbors in the sequence or have similar embeddings. Pooling information over this graph lets us use both local and long-range relationships to predict properties of molecules, proteins, and DNA from sequence alone.

## Designing DNA for fluorescent silver nanoclusters
{: #dna-design}

The DNA strand that stabilizes a silver nanocluster helps determine the color of light it emits. I co-developed [PrIVAE](https://arxiv.org/abs/2509.14287), a generative model that places DNA sequences with similar emission spectra close together in a learned space. Starting from a desired spectrum, we used this space to [design and experimentally validate new DNA sequences](https://doi.org/10.1145/3770855.3818843) for rare emission patterns, including near-infrared light.

## Modeling molecular energies and electronic structure
{: #molecular-energies}

We use graph neural networks to predict quantities that are costly to compute in quantum chemistry. [FB-GNN-MBE](https://arxiv.org/abs/2411.01578) estimates the energy of a molecular cluster by combining the energies of its fragments with learned interactions between them. We [transferred this knowledge to smaller models](https://doi.org/10.1063/5.0337921) that generalize to new cluster sizes. [GNN-ωPBE](https://doi.org/10.1021/acsorginorgau.6c00073) uses a molecule’s three-dimensional shape to predict a parameter that governs how electron exchange is modeled at different distances.

## Identifying molecules from infrared spectra
{: #infrared-spectra}

We approach molecular identification from infrared spectra as a translation problem. Our [sequence-to-sequence models](https://doi.org/10.26434/chemrxiv-2025-n4q84) read the frequencies and intensities of absorption peaks and generate a string describing how atoms are connected. We investigate how much of a molecule’s structure the full pattern of peaks reveals and whether the model can distinguish individual compounds in a mixture.

## Graph-conditioned LoRA for molecular language models
{: #graph-lora}

In this **course project**, I explored whether a language model could adapt to each molecule while keeping its pretrained weights fixed. I extended [LLaMo](https://github.com/mlvlab/LLaMo) with a form of low-rank adaptation (LoRA) that uses the molecule’s graph to control which features the adapter emphasizes. I tested the approach on molecular property prediction and chemical name generation.

</div>
