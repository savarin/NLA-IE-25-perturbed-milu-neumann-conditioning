# Blueprint

The formalization covers only **Pivot recurrence**, `lem:pivot-recurrence`, in the IE-25 paper.
The Lean was written against revision `c9cc2cb0…` of the paper; in `paper/preprint.tex` only the lemma's wording has
changed, not its statement.

## Target

For symmetric nonnegative real weights with zero diagonal, positive row sums and at least two
ordered vertices, the pivot recurrence has a solution. Every solution has positive pivots, obeys
`k_p = δ_p + Σ_{q→p} w_qp λ_q`, and satisfies `0 ≤ λ_p ≤ 1`, where `k_p = e_p - s_p` and
`λ_p = k_p / e_p`. Perturbed MILU assumes `ε > 0` and leaves the first pivot unperturbed.

## Proof route

Construct the pivots by recursion over the index. The perturbed MILU induction shows that every solution
has positive pivots covering its forward sums. Subtract the forward sum from the recurrence,
partition the row using the zero diagonal, and cancel each earlier positive denominator. This
gives the slack transport identity; nonnegative slack and forward sums give both bounds on `λ`.

## Key lemmas

| Paper | Lean file | Declaration | Status |
|---|---|---|---|
| Pivot recurrence: perturbed MILU | `lean/Proof/PivotRecurrence.lean` | `Proof.perturbed_milu_pivot_recurrence` | kernel checked |
| Boundary statement | `lean/Challenge.lean`, `lean/Solution.lean` | `NLA.IE25.perturbed_milu_pivot_recurrence` | kernel checked in Solution |
| Supporting definitions and recursive construction | `lean/Proof/Defs.lean` | `perturbedMILUPivot`, `perturbedMILUPivot_recurrence` (namespace `Proof`) | kernel checked |
| Supporting row split and first vertex | `lean/Proof/PivotRecurrence.lean` | `Proof.row_split`, `Proof.predecessors_first` | kernel checked |
| Supporting perturbed MILU induction | `lean/Proof/PivotRecurrence.lean` | `Proof.perturbed_milu_positive` | kernel checked |
| Theorem 1.2 (condition numbers) (`thm:main`) | — | — | paper only |
| Grid pivots (`lem:pivots`) | — | — | paper only |
| Transport and killing (`lem:kill`) | — | — | paper only |
| Adverse excursions (`lem:tail`) | — | — | paper only |
| Reaching the strip (`lem:reach`) | — | — | paper only |
| Strip probability at a fixed level (`lem:strip`) | — | — | paper only |
| Factor energy of the response (`lem:smallM`) | — | — | paper only |
| Surviving oscillation (`lem:oscillation`) | — | — | paper only |

## Pitfalls

- `Fin N` uses indices `0,...,N-1` for the paper's `1,...,N`. Thus `p.val = 0` is the first pivot.
- Lean division is total. Positivity is a conclusion for every algebraic solution, with no assumed
  nonzero pivots. Cancellation uses only earlier pivots after the induction proves them positive.
- Positive predecessors are filtered exactly as in the recurrence. Symmetry converts `w_pq` to
  `w_qp` in the transport sum; the diagonal hypothesis is used in the exact row partition.
- The Challenge keeps one intentional hole per selected theorem; Solution and Proof have none.
- The perturbed MILU recursive construction and positivity induction adapt the earlier IE-25 Lean draft.

## Code mapping

`Challenge` imports Mathlib only and defines every problem-specific term inline.
`Solution` repeats those definitions and statements, then applies `Proof.PivotRecurrence` through
`Proof`. `Proof.Defs` contains the recursive construction. No other paper result is formalized.
