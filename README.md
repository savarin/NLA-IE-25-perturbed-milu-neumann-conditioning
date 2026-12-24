# NLA-IE-25: Perturbed MILU conditioning for Neumann problems in two and three dimensions

Let A be the cut-cell finite-volume matrix of the Neumann problem for the Laplacian at grid width h, cells in
lexicographic order, and let M be its perturbed modified incomplete LU preconditioner (perturbed MILU) with ε = ch², c >
0 fixed. In the plane, on every bounded connected smooth domain, the pivots are positive for small h and every positive
generalized eigenvalue of (A, M) lies in [C⁻¹, Ch⁻¹]; this half is the theorem of the IE-24 repository. In space the
bound fails: on one fixed smooth convex domain the pivots stay positive, but κ₊(M⁻¹A) ≥ C_c h^(−12/11) along h = m⁻¹¹,
so no constant gives O(h⁻¹). The proof is on paper; Lean checks its pivot algebra. On a row of three cells with unit
weights, ε = 0, which is modified incomplete LU, gives pivots 1, 1 and 0, the breakdown the Neumann zero eigenvalue
forces; ε = 1/2 gives 1, 2 and 1. This answers problem IE-25 of OpenProblemsInNLA, Byungjoon Lee and Chohong Min's
conjecture for perturbed MILU, yes in two dimensions and in the negative in three; the catalog already recorded positive
pivots and the lower bound in both, and the upper bound was open.

## Status

| Part | State |
|---|---|
| Paper | final, 11 pages (`paper/preprint.tex`, SHA-256 `a4fe366b…`). No human review. AI checks only; the last read `a4fe366b…`, and reviews/ lists every change since: [reviews/](reviews/README.md) |
| Lean statement, `lean/Challenge.lean` | one theorem; imports only Mathlib; the boundary check passes |
| Lean proof | partial: the rows marked proved below, using only the three standard axioms; the main theorem is checked on paper only; [BLUEPRINT.md](BLUEPRINT.md) maps each paper step |

| Paper | Lean file | Proof |
|---|---|---|
| Lemma 3.1, Pivot recurrence | `lean/Proof/PivotRecurrence.lean` | proved |
| Lemma 3.2, Grid pivots | none | paper only |
| Lemma 4.1, Transport and killing | none | paper only |
| Lemma 6.1, Adverse excursions | none | paper only |
| Lemma 6.2, Reaching the strip | none | paper only |
| Lemma 6.3, Strip probability at a fixed level | none | paper only |
| Lemma 7.1, Factor energy of the response | none | paper only |
| Lemma 7.2, Surviving oscillation | none | paper only |
| Theorem 1.2 | none | paper only |

Supporting facts have files of their own, listed in [BLUEPRINT.md](BLUEPRINT.md). The Lean states only Lemma 3.1, the
algebra of the perturbed MILU pivot recurrence over any symmetric nonnegative weights; the grid, the wall, the random
walks and the eigenvalue bounds are not formalized.

## Main results

Stated in [lean/Challenge.lean](lean/Challenge.lean), namespace `NLA.IE25`; one line for each theorem Comparator checks.

- `perturbed_milu_pivot_recurrence`: for `N ≥ 2` cells with symmetric weights `w ≥ 0`, zero diagonal and positive row
  sums, and `0 < ε`, the perturbed MILU recurrence has a solution, and every solution has positive pivots, the slack
  transport identity `e p - s p = δ p + Σ w q p · λ q` and `0 ≤ λ p ≤ 1`.

Cells are numbered from 0 in Lean and from 1 in the paper. Lean's division is total, so "every solution" includes
any that a zero pivot would allow; the theorem proves there are none.

## How to check it

`lean/Challenge.lean` is the only file to trust: 33 lines of Lean code (62 with comments) that define the recurrence
and state the lemma. Everything else is checked by machine:

    lake exe cache get && lake build         # about 6 s for the project after the cache
    uv run scripts/check_boundary.py         # the one target, imports and axioms
    bash scripts/run_comparator.sh           # Comparator with NanoDa; Linux, or LOCAL=1 on macOS
    bash scripts/negative_control.sh         # must reject 0 ≤ ε in place of 0 < ε

Further checks, each described in its README: [scripts/checks/](scripts/checks/README.md).

## Verification

Each check on record, with its revision and date; full records in [verification/](verification/).

| Revision | Toolchain | Build | Boundary check | Comparator | Negative control | Date |
|---|---|---|---|---|---|---|
| 71e06a1 | v4.37.0-rc1 | 2,061 jobs, 6 s; peak 1.6 GiB | passed; only the three standard axioms | Lean kernel and NanoDa: passed, 11 s; peak 1.9 GiB | baseline accepted; 0 ≤ ε in place of 0 < ε rejected, 20 s | 2026-12-22 |
| da7563c | v4.37.0-rc1 | 2,061 jobs, 11 s; peak 1.7 GiB | passed; only the three standard axioms | Lean kernel and NanoDa: passed, 14 s; peak 1.9 GiB | baseline accepted; 0 ≤ ε in place of 0 < ε rejected, 22 s | 2026-12-23 |

No Lean source, Lake file, toolchain, Comparator configuration or check script has changed since da7563c, so its
runs cover every later commit. The 71e06a1 runs checked the same statement under its earlier names.

## Novelty and audience

Before this proof the catalog listed IE-25 as partially resolved; it has not yet been submitted to the catalog. GPT 6.3
Astra constructs the proof. Claude Opus 5.5 checks the proof line by line in a combined preprint, then its split into
the paper and its companion, and their revision. GPT 6.1 Sol writes the paper and formalizes its pivot lemma in Lean.
The author directs the research, verification and exposition. The proof has not been examined in depth by human experts;
the novelty of its ideas has not been established. It has been checked by AI agents; see [reviews/](reviews/README.md).
The paper is for readers who know finite volumes, incomplete factorizations and random walks.

## License

Apache-2.0; see [LICENSE](LICENSE).
