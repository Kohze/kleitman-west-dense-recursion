# Exact recursion at positive density in the Kleitman-West problem

**Robin Gounder** (Vaionex Corporation) and **Samuel Schmidt** (Vaionex Corporation and Cornell University)  
Research preprint · 30 December 2026 · [v1.1.0](https://github.com/Kohze/kleitman-west-dense-recursion/releases/tag/v1.1.0) · [Correspondence](mailto:robin@vaionex.com)

[PDF](https://github.com/Kohze/kleitman-west-dense-recursion/releases/download/v1.1.0/Exact-Recursion-at-Positive-Density.pdf) · [LaTeX](https://github.com/Kohze/kleitman-west-dense-recursion/blob/v1.1.0/Exact-Recursion-at-Positive-Density.tex) · [BibTeX](https://github.com/Kohze/kleitman-west-dense-recursion/blob/v1.1.0/Exact-Recursion-at-Positive-Density.bib) · [Download all files](https://github.com/Kohze/kleitman-west-dense-recursion/releases/download/v1.1.0/Exact-Recursion-at-Positive-Density-source.zip)

For fixed rank at least three, above half density and a fixed proportion away from the adjacent binomial sizes, every maximizing family consists of a complete family and an optimal link. A signed lexicographic order is optimal for a proportion tending to one of all sizes. We also obtain a second-order formula and classify maximizers at binomial sizes at least half the slice.

The proof uses the uniform asymptotics and the scalar inequality of Jiasheng Zeng. It gives no effective starting dimension. The finite comparison table records five misses for the two constructions taken together.

## Changes in v1.1.0

Makes the local conclusion at a limiting tie explicit and distinguishes it from the global density hypothesis. [Previous edition](https://github.com/Kohze/kleitman-west-dense-recursion/releases/tag/v1.0.0).

## Formal checks

The checks cover the kernel calculation, exterior charges, degree identities and error estimates. The continuous analysis, selection arguments and full theorems rely on the written proofs.

[DenseRecursion.lean](https://github.com/Kohze/kleitman-west-dense-recursion/blob/v1.1.0/lean/DenseRecursion.lean) (15)

The [Lean log](https://github.com/Kohze/kleitman-west-dense-recursion/blob/v1.1.0/evidence/lean.txt) records 15 axiom reports, module source hashes and the kernel replay. The formalized declarations cover selected steps.

## Reproduce the checks

First check the unmodified source archive from its top-level directory with `python -B verify.py`. This verifies the manifest and the recorded reports. Use a fresh copy for the remaining commands because some regenerate files. Use Python 3.11 with assertions enabled. The numerical checks use only the standard library.

```text
python -B checks/dense_recursion.py
```

The Python script checks the recurrence against the supplied table, tests the kernel identity and audits the counting of transferred edges. It uses the table as input. The table itself is unnecessary for the mathematical argument.

To repeat the kernel replay, use Lean 4.34.1 with a [built Mathlib checkout](https://github.com/leanprover-community/mathlib4/tree/d13f23b723b8a846827a245b89c10fc7d3f11612) including dependencies in .lake/packages. The optional argument `--prefix` accepts the Lean installation directory containing bin.

```text
python -B checks/replay.py --mathlib PATH_TO_BUILT_MATHLIB
```

## Build the paper

Run the following command three times with a TeX installation including newtx and microtype.

```text
pdflatex -interaction=nonstopmode -halt-on-error Exact-Recursion-at-Positive-Density.tex
```

## Generative AI disclosure

OpenAI Codex contributed substantially to the mathematical development, checking, literature search, writing, formalization and numerical tests. This preprint awaits independent mathematical and author review.
