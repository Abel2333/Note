# Personal Notes

Technical notes in Mathematics, Machine Learning, and Computer Science written in Typst.

## Overview

This repository contains a collection of well-structured academic notes covering various topics in mathematics, machine learning, and related fields. All notes are written using [Typst](https://typst.app/), a modern markup-based typesetting system.

## Project Structure

```
Note/
├── notes/                          # All note content
│   ├── Mathematics/
│   │   ├── Optimization/           # Optimization notes
│   │   │   ├── Lagrangian_Duality.typ
│   │   │   └── references.bib
│   │   ├── Probability/
│   │   │   ├── Convergence_and_Limit_Theorems.typ
│   │   │   └── references.bib
│   │   ├── Statistics/
│   │   │   ├── Estimation_Theory.typ
│   │   │   ├── Likelihood.typ
│   │   │   ├── Asymptotic_Statistics.typ
│   │   │   └── references.bib
│   │   └── Analysis/               # Mathematical analysis notes
│   │       └── Cauchy-Schwarz_Inequality.typ
│   └── Machine_Learning/
│       ├── Supervised/             # Supervised learning algorithms
│       │   ├── Naive_Bayes.typ
│       │   └── K-Nearest_Neighbors.typ
│       ├── Deep_Learning/          # General deep-learning foundations
│       │   ├── Mixture_of_Experts.typ
│       │   └── references.bib
│       └── DeepSeek/               # DeepSeek study collection
│           ├── DeepSeek_Overview.typ
│           ├── DeepSeek_Architecture.typ
│           ├── DeepSeek_Reasoning.typ
│           ├── DeepSeek_Systems.typ
│           ├── DeepSeek_Multimodal.typ
│           ├── DeepSeek_Evidence.typ
│           └── references.bib
│
├── templates/                      # Typst templates and styling
│   └── lib.typ                     # Main template library
│
├── guides/                         # Writing and style guides
│   └── Expression.typ              # Mathematical writing guide
│
├── assets/                         # Shared resources
│   ├── images/
│   ├── diagrams/
│   └── data/
│
├── build/                          # Compiled PDF outputs (git-ignored)
│
├── Makefile                        # Build automation
├── .gitignore                      # Git ignore patterns
└── README.md                       # This file
```

## Prerequisites

- [Typst](https://github.com/typst/typst) - Install via:

  ```bash
  # macOS
  brew install typst

  # Linux
  cargo install --git https://github.com/typst/typst --locked typst-cli

  # Or download from https://github.com/typst/typst/releases
  ```

## Building Notes

### Build All Notes

```bash
make all
```

### Build Specific Categories

```nu
make mathematics  # Build the Mathematics notes
make optimization # Build the Lagrangian-duality note
make probability  # Build the convergence and limit theorems note
make statistics   # Build the three statistical inference notes
make check-math-build  # Check failure propagation in a temporary fixture
make ml           # Build Machine Learning notes, including Deep Learning
make deep-learning  # Build only general Deep Learning notes
make deepseek     # Build the DeepSeek study collection
make guides       # Build only guides
```

### Deep Learning Foundations

[`Mixture_of_Experts.typ`](notes/Machine_Learning/Deep_Learning/Mixture_of_Experts.typ) is a self-contained English foundation for Transformer FFN MoE layers. It separates routing definitions, capacity accounting, local gradient conditions, balancing limits, and frozen architecture case studies. The DeepSeek collection links to it for the generic material while retaining model-specific details.

Build it directly with Nushell:

```nu
make deep-learning
```

`make ml` also builds this strict target before the existing supervised-learning loop.

### Optimization Foundations

[`Lagrangian_Duality.typ`](notes/Mathematics/Optimization/Lagrangian_Duality.typ)
introduces constrained minimization from a scalar running example, then develops
weak and strong duality, Slater's condition, KKT certificates, recovery limits,
and the fixed-score MoE balanced-assignment dual convention.

Build it directly with Nushell:

```nu
make optimization
```

`make mathematics` and `make all` require Optimization, Probability and
Statistics to compile successfully. Build all three before following links
between their PDFs; keep the directory layout under `build/Mathematics/`.

### Optional Lagrangian-Duality Figure Maintenance

Normal Typst builds consume the checked-in SVG and do not require Python. The
following optional maintainer commands use the existing offline tool environment
to check the scalar identities or regenerate the SVG:

```nu
let lagrangian_figure_env = ($env.HOME | path join "Tools" "pyenvs" "pi-python-repl")
uv run --offline --project $lagrangian_figure_env python scripts/generate_lagrangian_duality_figure.py --check
uv run --offline --project $lagrangian_figure_env python scripts/generate_lagrangian_duality_figure.py
```

The final command refreshes `assets/diagrams/lagrangian_primal_dual_bounds.svg`;
`--check` has no SVG write side effect.

### Optional MoE Figure Maintenance

Normal Typst builds consume the checked-in curve SVG and do not require Python.
The following optional maintainer commands use the existing offline tool
environment to check fixed-support curve behavior or regenerate that SVG:

```nu
let moe_figure_env = ($env.HOME | path join "Tools" "pyenvs" "pi-python-repl")
uv run --offline --project $moe_figure_env python scripts/generate_moe_top1_gate_figure.py --check
uv run --offline --project $moe_figure_env python scripts/generate_moe_top1_gate_figure.py
```

The final command refreshes `assets/diagrams/moe_top1_gate_comparison.svg`;
`--check` has no SVG write side effect.

### DeepSeek Study Collection

The DeepSeek collection is a set of focused English Typst notes with a durable overview, technical derivations, source-class boundaries, and a correction ledger. Start with [`DeepSeek_Overview.typ`](notes/Machine_Learning/DeepSeek/DeepSeek_Overview.typ), then follow the links to the architecture, reasoning, systems, multimodal, and evidence notes. Its bibliography is [`references.bib`](notes/Machine_Learning/DeepSeek/references.bib).

Build it directly with:

```bash
make deepseek
```

The collection is also included in `make all`. The notes use an as-of date of 2026-09-30 and do not require the mutable `deepseek-papers.md` outline at build or reading time.

### Watch for Changes

```bash
make watch         # Auto-rebuild on changes (default file)
# Or watch a specific file:
typst watch --root . notes/Mathematics/Statistics/Likelihood.typ build/Mathematics/Statistics/Likelihood.pdf
```

### Clean Build Directory

```bash
make clean
```

### Get Help

```bash
make help
```

## Writing Notes

### Note Writing Standard

Apply this standard to new notes and sections being substantially revised. Leave unrelated legacy sections alone.

- **Make the outline searchable.** Use a subject as the document title, optionally followed by a descriptive subtitle. Use concise academic noun phrases for headings: `=` for a topic, `==` for a concept, theorem or method, and `===` for a distinct derivation or example. Do not skip levels or add a heading for every paragraph. Let the shared template number sections.
- **Use Title Case for English titles at every level.** Capitalize the first and last words, the first word after a colon, and major words (including both parts of `Finite-Sample`). Lowercase articles, coordinating conjunctions and short prepositions such as *of*, *in*, *to* and *for* elsewhere. Preserve proper names, mathematical notation and established forms such as `MoE` and `i.i.d.`.
- **Teach through the prose.** Prefer `Sampling Distributions` over `How often would each estimate occur?` in the outline. Ask the question in the opening paragraph, use a concrete example to motivate it, then introduce the terminology and notation. Keep proof steps and context-dependent numbers out of headings unless they identify the subject.
- **Make arguments checkable.** State assumptions before using a theorem. Explain the key transitions, distinguish exact claims from approximations, and give a counterexample when a condition matters. Label proof sketches and cite results used without proof. Link to the full argument rather than maintaining two copies.
- **Review the rendered note.** Read the contents page on its own: can a returning reader find each central concept? Check heading hierarchy, page headers, formulas, captions, references and links. Use the shared `conf` template and the [citation rules](#citations) below.

For a worked example, see [Estimation Theory](notes/Mathematics/Statistics/Estimation_Theory.typ).

### Creating a New Note

1. Choose the appropriate directory under `notes/`
2. Create a new `.typ` file
3. Use the template structure:

```typst
#import "/templates/lib.typ": EE, LL, RR, conf, definition, note, theorem

// Set Metadata
#set document(
  title: "Your Note Title",
  author: "Abel Zhan",
)

// Apply Template
#show: conf

= Your First Section

Content goes here...
```

### Citations

The shared template selects IEEE citation and bibliography styles. Keep source metadata in the topic's `references.bib`, cite a source in prose with `@key`, and place one cited-only list under a single heading in each PDF with sources:

```typst
The source reports this result @key.

= References
#bibliography("references.bib", title: none)
```

`DeepSeek_Evidence.typ` intentionally uses `full: true` as the collection source index. Relative `#link("Other_Note.pdf")[Other Note]` links are internal navigation, not citations. State the source class in prose, such as a paper, model card, official release note, repository, or third-party source.

### Available Template Components

- `theorem(title: "...", body)` - Theorem boxes
- `definition(title: "...", body)` - Definition boxes
- `note(body)` - Note boxes for important remarks
- `EE` - Expected value symbol
- `LL` - Loss function symbol
- `RR` - Real numbers symbol

### Writing Style Guide

See the [Note Writing Standard](#note-writing-standard) for structure and headings. [Expression.typ](guides/Expression.typ) covers English phrasing for mathematical arguments.

## Current Notes

### Mathematics

#### Optimization

- **[Lagrangian Duality](notes/Mathematics/Optimization/Lagrangian_Duality.typ)**: Constrained minimization, weak and strong duality, Slater's condition, KKT certificates, recovery limits, and the fixed-score MoE assignment dual.

#### Probability and Statistics

Follow one estimator from a finite sample to a confidence interval:

1. [Estimation Theory](notes/Mathematics/Statistics/Estimation_Theory.typ): compare estimators by bias and risk. Return to sufficiency and information bounds after step 2.
2. [Likelihood](notes/Mathematics/Statistics/Likelihood.typ): construct an MLE, check boundaries, and use information for Wald intervals and model comparison.
3. [Convergence and Limit Theorems](notes/Mathematics/Probability/Convergence_and_Limit_Theorems.typ): learn which limit operations justify the approximations. Start here if you already know likelihood.
4. [Asymptotic Statistics](notes/Mathematics/Statistics/Asymptotic_Statistics.typ): prove consistency and asymptotic normality under explicit assumptions, then see why a uniform endpoint behaves differently.

#### Analysis

- **Cauchy-Schwarz Inequality**: Proof and geometric interpretation

### Machine Learning

#### Supervised Learning

- **Naive Bayes**: Bayes decision theory, conditional independence, parameter estimation
- **K-Nearest Neighbors**: 1-NN algorithm, Cover-Hart bounds, asymptotic error analysis

#### Deep Learning

- **[Mixture of Experts](notes/Machine_Learning/Deep_Learning/Mixture_of_Experts.typ)**: Transformer FFN MoE routing, cost and capacity accounting, local gradient boundaries, balance mechanisms, and Switch/Mixtral/DeepSeek case studies.

#### DeepSeek Study Collection

- **[DeepSeek Collection](notes/Machine_Learning/DeepSeek/DeepSeek_Overview.typ)**: Evolution map, architecture and efficiency, reasoning, systems, multimodality, and an evidence/correction ledger.

## Contributing

When adding new notes:

1. Place files in the appropriate subject directory
2. Use the standard template from `templates/lib.typ`
3. Follow the naming convention: `Topic_Name.typ` (use underscores for spaces)
4. Ensure notes compile successfully with `typst compile`
5. Update this README if adding new categories

## License

Personal academic notes by Abel Zhan.

## Contact

For questions or suggestions, please open an issue in this repository.
