# 🧠 Leveraging Biomedical Large Language Models for Causality Assessment of Individual Case Safety Reports

> **AI-assisted pharmacovigilance research using real-world ICSRs, biomedical LLMs, and structured causality algorithms**

---

## 📌 Abstract
The rapid growth in **Individual Case Safety Reports (ICSRs)** submitted to spontaneous reporting systems such as FAERS and VAERS is placing increasing strain on pharmacovigilance workflows, particularly for **individual-level causality assessment**.

This project evaluates whether **biomedical literature–trained large language models (LLMs)**, combined with structured **prompt engineering strategies**, can support causality assessment using established frameworks (Naranjo and WHO–UMC). Model outputs are systematically compared with expert human assessments using agreement metrics, performance measures, and qualitative error analysis.

---

## 🎯 Objectives
This repository supports a research project with the following objectives:

- 🔍 Evaluate the feasibility of biomedical LLMs for **individual-level causality assessment**
- 🧩 Compare **prompt engineering strategies** (Chain-of-Thought vs. Decomposition)
- 📊 Quantify agreement between LLMs and **human expert assessors**
- ⚠️ Identify **systematic reasoning errors and inconsistencies**
- 🧠 Assess how **causality algorithm choice** affects LLM reliability

---

## 📈 Study Outcomes
Key outcomes of the project include:

- Agreement analysis using **percentage agreement, Gwet’s AC1**, and standard classification metrics  
- Evidence that **structured, item-based algorithms (Naranjo)** align better with LLM reasoning than narrative frameworks (WHO–UMC)
- Identification of recurring weaknesses in:
  - Temporal reasoning  
  - Alternative cause identification  
  - Interpretation of objective clinical evidence
- A structured **taxonomy of LLM errors** relevant for regulatory pharmacovigilance

---

## 🧪 Conclusions
Biomedical literature–trained LLMs show **substantially improved performance** compared with general-purpose models in ICSR causality assessment. However, current models remain **unsuitable for autonomous decision-making** due to limitations in:

- Explanation quality and justification
- Uncertainty handling
- Evidence-source interpretation

These findings support the use of LLMs as **human-in-the-loop decision-support tools**, with algorithm compatibility emerging as a critical design requirement for reliable deployment.

---

## ⚠️ Limitations
- Off-the-shelf model configurations (no hyperparameter optimization)
- Frozen knowledge cutoffs in biomedical LLMs
- Inherent incompleteness and noise in spontaneous reporting databases
- Narrative-based causality frameworks pose challenges for machine reasoning

---

## 🗂 Repository Structure
The repository is organized as follows:
├── data/
│   ├── raw/            # Original FAERS / VAERS-derived datasets (where permitted)
│   ├── processed/      # Structured and preprocessed case-level inputs
│   └── metadata/       # Data dictionaries and variable documentation
│
├── software/
│   ├── prompts/        # Prompt templates (CoT, Decomposition, etc.)
│   ├── models/         # Model configuration and inference settings
│   ├── pipelines/     # Case processing and LLM assessment scripts
│   └── analysis/      # Statistical analysis and evaluation code
│
├── output/
│   ├── results/        # Agreement metrics and performance summaries
│   ├── figures/        # Plots and visualizations
│   └── logs/           # Model outputs and execution logs

> 🔒 **Data note:** Due to data protection and regulatory constraints, raw ICSRs may not be fully shareable. Where applicable, processed representations or synthetic examples are provided.

---

## 🔁 Reproducibility & Transparency
- All prompts and model configurations are documented
- Analysis scripts enable replication of reported metrics
- Outputs are retained in machine-readable formats to support auditability

---

## 📚 Citation
If you use this repository or its materials in academic work, please cite:

### Plain text
Barbieri MA, Papoutsi DG, Heckmann NS, Mølgaard SN, Schmidt SØ, Melskens L, Sessa M.  
*Leveraging Biomedical Literature-trained Large Language Models and Prompt Engineering for Causality Assessment of Individual Case Safety Reports in Pharmacovigilance.*

### BibTeX
```bibtex
@article{Barbieri2025LLMCausality,
  title   = {Leveraging Biomedical Literature-trained Large Language Models and Prompt Engineering for Causality Assessment of Individual Case Safety Reports in Pharmacovigilance},
  author  = {Barbieri, Maria Antonietta and Papoutsi, Despoina Georgia and Heckmann, Nicole Sonne and Mølgaard, Søren Norlin and Schmidt, Simon Ørum and Melskens, Lars and Sessa, Maurizio},
  year    = {2025},
  journal = {Manuscript under review}
}
