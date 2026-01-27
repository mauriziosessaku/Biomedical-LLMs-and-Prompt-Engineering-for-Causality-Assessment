# 🧠 Leveraging Biomedical Literature-trained Large Language Models and Prompt Engineering for Causality Assessment of Individual Case Safety Reports in Pharmacovigilance 

---

## 📌 Background
The rapid growth in **Individual Case Safety Reports (ICSRs)** submitted to spontaneous reporting systems such as FAERS and VAERS is placing increasing strain on pharmacovigilance workflows, particularly for **individual-level causality assessment**.

This project evaluates whether **biomedical literature–trained large language models (LLMs)**, combined with structured **prompt engineering strategies**, can support causality assessment using established frameworks (Naranjo and WHO–UMC). Model outputs are systematically compared with expert human assessments using agreement metrics, performance measures, and qualitative error analysis.

---

## 🎯 Objectives
This project aims to evaluate whether **biomedical literature–trained LLMs** can support **individual-level causality assessment** in pharmacovigilance by:
- 📊 Quantify agreement between LLMs and **human expert assessors**
- ⚠️ Identify **systematic reasoning errors and inconsistencies**
- 🧠 Assess how **causality algorithm choice** affects LLM reliability

---

## 📊 Key Results & Findings

**Dataset:** 150 real-world ICSRs (FAERS & VAERS)

### 🔹 Overall Performance
- Biomedical LLMs outperformed general-purpose models from previous study by Abate et al, 2024.
> 🏆 **Best-performing configuration**  
> **Medicine LLaMA3 8B** · **Chain-of-Thought prompting** · **Naranjo algorithm**
- Achieved **~60–65% agreement** with expert human assessors on final causality classification

### 🔹 Algorithm Compatibility
- **Naranjo-based assessments** → moderate agreement and stable reasoning
- **WHO–UMC-based assessments** → low final adherence (~20–25%)
- Conclusion: **structured, item-based algorithms align better with current LLM reasoning**

### 🔹 Persistent Weak Points
Lowest agreement across all models:
- **Q1** → Prior conclusive reports (SmPC listing)
- **Q2** → Temporal relationship
- **Q5** → Alternative causes
- **Q10** → Objective clinical evidence

These require evidentiary weighting and temporal reconstruction that remain challenging for LLMs.

### 🔹 Common Error Patterns
- Prompt echoing  
- Missing or weak justifications  
- Overconfidence under uncertainty  
- Instruction drift in multi-step prompts  

> 📌 Full statistical analyses, confusion matrices, and error taxonomies are reported in the accompanying manuscript.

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
│   ├── raw/                 # Original FAERS- and VAERS-cases
│   └── gold standard/       # Expert assessment (Gold Standard)
│
├── software/
│   ├── ICSR extraction/     # Scripts for FAERS and VAERS case extraction
│   ├── prompts/             # Prompts (CoT, Decomposition, etc.)
│   └── data analysis/       # Statistical analysis and evaluation code
│
├── output/
│   ├── results/             # Agreement metrics and performance summaries
│   ├── figures/             # Plots and visualizations
│   └── logs/                # Model outputs and execution logs
├── README.md                # This file
```

---

## 👥 Contributors

- Nicole Heckmann (Master's Student, Dept. of Drug Design and Pharmacology (ILF), University of Copenhagen)
- Despoina Georgia Papoutsi (Master's Student, Dept. of Drug Design and Pharmacology (ILF), University of Copenhagen)
- Maria Antonietta Barbieri (Assistant Proffessor, Dept. of Clinical and Experimental Medicine, University of Messina, Messina, Italy)
- Vera Battini (Assistant Proffessor, Dept. of Biomedical and Clinical Sciences (DIBIC), Università degli Studi di Milano, Milan, Italy)
- Søren Norlin Mølgaard (Advisor Specialist, Safety Operations, Novo Nordisk)
- Simon Ørum Schmidt (Senior Director, Safety Operations, Novo Nordisk)
- Lars Melskens (Vice Precident, Safety Operations, Novo Nordisk)
- Maurizio Sessa (Advisor and Coordinator, Dept. of Drug Design and Pharmacology (ILF), University of Copenhagen)

---

## 📚 Citation
If you use this repository or its materials in academic work, please cite:
### BibTeX
```bibtex
@article{Heckmann2025LLMCausality,
  title   = {Biomedical Large Language Models and Prompt Engineering for Causality Assessment of Individual Case Safety Reports in Pharmacovigilance},
  author  = {Heckmann, Nicole Sonne and Papoutsi, Despoina Georgia and Barbieri, Maria Antonietta and Battini, Vera and Mølgaard, Søren Norlin and Schmidt, Simon Ørum and Melskens, Lars and Sessa, Maurizio},
  year    = {2026},
  journal = {Manuscript under review}
}
