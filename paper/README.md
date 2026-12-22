# Paper

*PMILU conditioning for Neumann cut-cell matrices*

A preprint dated 22 December 2026, not peer reviewed: [preprint.pdf](preprint.pdf), 10 pages.
[BLUEPRINT.md](../BLUEPRINT.md) maps each step to its Lean file.

## Highlights

- **The question.** Does PMILU with ε = ch² keep the condition number of the singular Neumann cut-cell matrix at
  O(h⁻¹) on every smooth domain in two and three dimensions, as Lee and Min conjectured? Section 1 states the
  answer: yes in the plane, by the companion IE-24 paper, and no in space.
- **The idea.** Section 4 reads the PMILU recurrence as a forward random walk on the cells, killed at each cell with
  probability 1 − s_p/e_p; Sections 5 to 8 build one convex wall that steers the walks into a narrow strip in one
  transverse direction while an oscillation survives in the other, so the factor sees little energy where A sees a
  lot.
- **Left open.** Section 9: whether another perturbation scaling restores O(h⁻¹) in space, and whether the exponent
  12/11 is the true growth.

## Contents

- **1** The PMILU question
- **2** The matrices, earlier bounds, and scope
- **3** The pivot recurrence and the grid
- **4** PMILU as a killed forward walk
- **5** One fixed smooth convex wall
- **6** Drift, reach, and a narrow strip
- **7** A small factor energy from strip forcing
- **8** A large Dirichlet energy
- **9** What the proof leaves open
- AI disclosure

## Files

| File | What it is |
|---|---|
| [preprint.pdf](preprint.pdf) | the paper, 10 pages |
| [preprint.tex](preprint.tex) | its source, SHA-256 `4ac2e41d…` |
| [refs.bib](refs.bib) | the references |
| [style.sty](style.sty) | the style shared by papers made from the template |
| [figures/idea.tex](figures/idea.tex) | a figure's source |

Build the PDF here with `latexmk -pdf preprint.tex`.

## Checks

Who checked this paper, what each audit read, and what changed since: [reviews/](../reviews/README.md).
