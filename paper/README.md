# Paper

*Perturbed MILU conditioning for Neumann problems in two and three dimensions*

A preprint dated 22 December 2026, not peer reviewed: [preprint.pdf](preprint.pdf), 11 pages.
[BLUEPRINT.md](../BLUEPRINT.md) maps each step to its Lean file.

## Highlights

- **The question.** Does the perturbed modified incomplete LU preconditioner (perturbed MILU) with ε = ch² keep the
  condition number of the singular Neumann cut-cell matrix at O(h⁻¹) on every smooth domain in two and three
  dimensions, as Byungjoon Lee and Chohong Min asked? Section 1 states the answer: yes in the plane, by the
  companion IE-24 paper, and no in space.
- **The idea.** Section 4 reads the perturbed MILU recurrence as a forward random walk on the cells, killed at each
  cell with probability 1 − s_p/e_p; Sections 5 to 8 build one convex wall that steers the walks into a narrow strip
  in one transverse direction while an oscillation survives in the other, so the factor sees little energy where A
  sees a lot.
- **Left open.** Section 9: whether another fixed perturbation scaling restores O(h⁻¹) in space, and how the best
  spatial growth depends on the ordering; the exponent 12/11 is not claimed to be optimal.

## Contents

- **1** The perturbed MILU question for Neumann problems
- **2** The matrices, earlier bounds, and scope
- **3** The pivot recurrence and its grid hypotheses
- **4** Perturbed MILU and a killed forward walk
- **5** One fixed smooth convex wall
- **6** Drift, reach, and a narrow strip
- **7** A small factor energy from strip forcing
- **8** A large energy for the Neumann matrix
- **9** What the proof leaves open
- AI disclosure

## Files

| File | What it is |
|---|---|
| [preprint.pdf](preprint.pdf) | the paper, 11 pages |
| [preprint.tex](preprint.tex) | its source, SHA-256 `a4fe366b…` |
| [refs.bib](refs.bib) | the references |
| [style.sty](style.sty) | the style shared by papers made from the template |
| [figures/idea.tex](figures/idea.tex) | a figure's source |

Build the PDF here with `latexmk -pdf preprint.tex`.

## Checks

Who checked this paper, what each audit read, and what changed since: [reviews/](../reviews/README.md).
