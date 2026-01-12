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

## 📊 Results (High-Level Summary)

Key findings from the evaluation of 150 real-world ICSRs are summarized below.

### 🔹 Overall Performance
- Biomedical literature–trained LLMs outperformed general-purpose models in individual-level causality assessment.
- The best-performing configuration combined:
  - **Medicine LLaMA3 8B**
  - **Chain-of-Thought prompting**
  - **Naranjo algorithm**
- This setup achieved approximately **60–65% agreement** with human expert assessors on final causality classification.

### 🔹 Algorithm Matters More Than Prompting
- **Naranjo-based assessments** consistently showed moderate agreement with human experts.
- **WHO–UMC–based configurations** demonstrated substantially lower adherence to final causality classification (≈20–25%), despite acceptable performance on isolated questions.
- This indicates that **structured, item-based causality tools are better aligned with current LLM reasoning capabilities**.

### 🔹 Question-Level Weaknesses
Across all Naranjo-based configurations, the lowest agreement was observed for:
- **Q1** – Prior conclusive reports / SmPC listing  
- **Q2** – Temporal relationship  
- **Q5** – Alternative causes  
- **Q10** – Objective clinical evidence  

These questions require temporal reconstruction, evidentiary weighting, and differentiation between narrative and verified clinical data — reasoning steps that remain challenging for current LLMs.

### 🔹 Error Patterns
Common and recurring error types included:
- Prompt echoing (syntactic mirroring of instructions)
- Lack of explicit justification for categorical answers
- Overconfidence in the presence of missing or ambiguous data
- Instruction drift in multi-step prompts

> 📌 **Note:** Detailed quantitative results, statistical analyses, confusion matrices, and error taxonomies are reported in the accompanying manuscript.

---

## 🧪 Conclusions
Biomedical literature–trained LLMs show **substantially improved performance** compared with general-purpose models in ICSR causality assessment. However, current models remain **unsuitable for autonomous decision-making** due to limitations in:

- Explanation quality and justification
- Uncertainty handling
- Evidence-source interpretation

These findings support the use of LLMs as **human-in-the-loop decision-support tools**, with algorithm compatibility emerging as a critical design requirement for reliable deployment.

---

## 🗂 Repository Structure
The repository is organized as follows:
```bash
├── data/
│   ├── raw/            # Original FAERS- and VAERS-cases
│   └── metadata/       # Expert assessment (Gold Standard)
│
├── software/
│   ├── prompts/        # Prompts (CoT, Decomposition, etc.)
│   └── analysis/       # Statistical analysis and evaluation code
│
├── output/
│   ├── results/        # Agreement metrics and performance summaries
│   ├── figures/        # Plots and visualizations
│   └── logs/           # Model outputs and execution logs
├── README.md           # This file
```

> 🔒 **Data note:** Due to data protection and regulatory constraints, raw ICSRs may not be fully shareable.

---

## 👥 Contributors

- Maria Antonietta Barbieri (PhD, Dept. of Clinical and Experimental Medicine, University of Messina, Messina, Italy)
- Despoina Georgia Papoutsi (Master's Student, Dept. of Drug Design and Pharmacology (ILF), University of Copenhagen)
- Nicole Heckmann (Master's Student, Dept. of Drug Design and Pharmacology (ILF), University of Copenhagen)
- Lars Melskens (Vice Precident, Safety Operations, Novo Nordisk)
- Simon Ørum Schmidt (Senior Director, Safety Operations, Novo Nordisk)
- Søren Norlin Mølgaard (Specialist, Clinical Adjudication Management, Novo Nordisk)
- Maurizio Sessa (Advisor and Coordinator, Dept. of Drug Design and Pharmacology (ILF), University of Copenhagen)

---

## 📚 Citation
If you use this repository or its materials in academic work, please cite:
### BibTeX
```bibtex
@article{Barbieri2025LLMCausality,
  title   = {Leveraging Biomedical Literature-trained Large Language Models and Prompt Engineering for Causality Assessment of Individual Case Safety Reports in Pharmacovigilance},
  author  = {Barbieri, Maria Antonietta and Papoutsi, Despoina Georgia and Heckmann, Nicole Sonne and Mølgaard, Søren Norlin and Schmidt, Simon Ørum and Melskens, Lars and Sessa, Maurizio},
  year    = {2025},
  journal = {Manuscript under review}
}
