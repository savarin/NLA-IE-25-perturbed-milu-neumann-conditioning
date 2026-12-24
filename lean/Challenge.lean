/-
Copyright (c) 2026 Ezzeri Esa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Ezzeri Esa
-/

module

public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Basic.Real.Basic

/-! The finite pivot lemma only. The domain and spectral results remain on paper. -/

@[expose] public section

noncomputable section

namespace NLA.IE25

open Finset

variable {N : ℕ}

/-- The full row sum a_p. -/
def rowSum (w : Fin N → Fin N → ℝ) (p : Fin N) : ℝ := ∑ q, w p q

/-- The forward sum s_p. Indices 0,...,N-1 represent the paper's 1,...,N. -/
def forwardSum (w : Fin N → Fin N → ℝ) (p : Fin N) : ℝ :=
  ∑ q ∈ univ.filter (fun q => p < q), w p q

/-- Positive-weight predecessors, exactly the neighbors used in the paper's sums. -/
def predecessors (w : Fin N → Fin N → ℝ) (p : Fin N) : Finset (Fin N) :=
  univ.filter (fun q => q < p ∧ 0 < w p q)

/-- Perturbed MILU, with the first pivot unperturbed. -/
def IsPerturbedMILUPivots (w : Fin N → Fin N → ℝ) (ε : ℝ) (e : Fin N → ℝ) : Prop :=
  ∀ p, e p = if p.val = 0 then rowSum w p
    else (1 + ε) * rowSum w p -
      ∑ q ∈ predecessors w p, w p q / e q * forwardSum w q

/-- The perturbed MILU source δ_p. -/
def perturbedMILUDelta (w : Fin N → Fin N → ℝ) (ε : ℝ) (p : Fin N) : ℝ :=
  if p.val = 0 then 0 else ε * rowSum w p

/-- Positive pivots, the slack transport identity, and both bounds on λ_p. -/
def PivotProperties (w : Fin N → Fin N → ℝ) (δ e : Fin N → ℝ) : Prop :=
  ∀ p, 0 < e p ∧
    e p - forwardSum w p = δ p +
      ∑ q ∈ predecessors w p, w q p * ((e q - forwardSum w q) / e q) ∧
    0 ≤ (e p - forwardSum w p) / e p ∧
    (e p - forwardSum w p) / e p ≤ 1

/-- **Pivot recurrence (perturbed MILU).** Existence and the stated properties of every solution. -/
theorem perturbed_milu_pivot_recurrence (N : ℕ) (hN : 2 ≤ N)
    (w : Fin N → Fin N → ℝ) (ε : ℝ)
    (hsym : ∀ p q, w p q = w q p) (hw : ∀ p q, 0 ≤ w p q)
    (hdiag : ∀ p, w p p = 0) (ha : ∀ p, 0 < rowSum w p) (hε : 0 < ε) :
    (∃ e, IsPerturbedMILUPivots w ε e) ∧
    ∀ e, IsPerturbedMILUPivots w ε e → PivotProperties w (perturbedMILUDelta w ε) e := by
  sorry

end NLA.IE25
