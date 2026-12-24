/-
Copyright (c) 2026 Ezzeri Esa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Ezzeri Esa
-/

module

public import Proof.Defs
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.FieldSimp

/-! The paper's pivot recurrence lemma: existence, positivity and slack transport. -/

@[expose] public section

namespace Proof

open Finset
variable {N : ℕ}

/-- The earlier draft's induction: every pivot is positive and covers its forward sum. -/
theorem perturbed_milu_positive (w : Fin N → Fin N → ℝ) (ε : ℝ)
    (hw : ∀ p q, 0 ≤ w p q) (ha : ∀ p, 0 < rowSum w p) (hε : 0 < ε)
    (e : Fin N → ℝ) (he : IsPerturbedMILUPivots w ε e) (p : Fin N) :
    0 < e p ∧ forwardSum w p ≤ e p := by
  induction p using WellFoundedLT.induction with
  | ind p ih =>
    have hs : 0 ≤ forwardSum w p := Finset.sum_nonneg fun s _ => hw p s
    have hrec := he p
    by_cases hp : p.val = 0
    · rw [ite_eq_left hp] at hrec
      have hsa : forwardSum w p ≤ rowSum w p :=
        Finset.sum_le_sum_of_subset_of_nonneg (Finset.filter_subset _ _) fun i _ _ => hw p i
      rw [hrec]
      exact ⟨ha p, hsa⟩
    · rw [ite_eq_right hp] at hrec
      have hterm : ∀ q ∈ predecessors w p,
          w p q / e q * forwardSum w q ≤ w p q := by
        intro q hq
        obtain ⟨heq, hsq⟩ := ih q (Finset.mem_filter.mp hq).2.1
        calc w p q / e q * forwardSum w q
            ≤ w p q / e q * e q := mul_le_mul_of_nonneg_left hsq (div_nonneg (hw p q) heq.le)
          _ = w p q := div_mul_cancel₀ (w p q) heq.ne'
      have hT := Finset.sum_le_sum hterm
      have hdisj : Disjoint (predecessors w p) (univ.filter (fun s => p < s)) :=
        Finset.disjoint_filter.mpr fun q _ h1 h2 => lt_asymm h1.1 h2
      have hU : (∑ q ∈ predecessors w p, w p q) + forwardSum w p ≤ rowSum w p := by
        rw [forwardSum, ← Finset.sum_union hdisj]
        exact Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _) fun i _ _ => hw p i
      have hεa : 0 < ε * rowSum w p := mul_pos hε (ha p)
      have hexp : (1 + ε) * rowSum w p = rowSum w p + ε * rowSum w p := by ring
      constructor <;> linarith

/-- Zero diagonal partitions the row into its forward and positive backward sums. -/
theorem row_split (w : Fin N → Fin N → ℝ) (hw : ∀ p q, 0 ≤ w p q)
    (hdiag : ∀ p, w p p = 0) (p : Fin N) :
    rowSum w p = forwardSum w p + ∑ q ∈ predecessors w p, w p q := by
  simp only [rowSum, forwardSum, predecessors, Finset.sum_filter, ← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro q _
  by_cases hpq : p < q
  · simp [hpq, not_lt_of_gt hpq]
  · by_cases hqp : q < p
    · by_cases hwq : 0 < w p q
      · simp [hpq, hqp, hwq]
      · have hz : w p q = 0 := le_antisymm (le_of_not_gt hwq) (hw p q)
        simp [hpq, hqp, hz]
    · have heq : p = q := le_antisymm (le_of_not_gt hqp) (le_of_not_gt hpq)
      subst q
      simp [hdiag]

/-- At the first vertex there are no predecessors. -/
theorem predecessors_first (w : Fin N → Fin N → ℝ) (p : Fin N) (hp : p.val = 0) :
    predecessors w p = ∅ := by
  apply Finset.eq_empty_iff_forall_notMem.mpr
  intro q hq
  have h := Fin.lt_def.mp (Finset.mem_filter.mp hq).2.1
  simp [hp] at h

/-- **Pivot recurrence (perturbed MILU).** Existence and the stated properties of every solution. -/
theorem perturbed_milu_pivot_recurrence (N : ℕ) (_hN : 2 ≤ N)
    (w : Fin N → Fin N → ℝ) (ε : ℝ)
    (hsym : ∀ p q, w p q = w q p) (hw : ∀ p q, 0 ≤ w p q)
    (hdiag : ∀ p, w p p = 0) (ha : ∀ p, 0 < rowSum w p) (hε : 0 < ε) :
    (∃ e, IsPerturbedMILUPivots w ε e) ∧
    ∀ e, IsPerturbedMILUPivots w ε e → PivotProperties w (perturbedMILUDelta w ε) e := by
  refine ⟨⟨perturbedMILUPivot w ε, perturbedMILUPivot_recurrence w ε⟩, ?_⟩
  intro e he p
  have hpos := perturbed_milu_positive w ε hw ha hε e he
  have hep := (hpos p).1
  have hslack := (hpos p).2
  have hs : 0 ≤ forwardSum w p := Finset.sum_nonneg fun q _ => hw p q
  refine ⟨hep, ?_, div_nonneg (sub_nonneg.mpr hslack) hep.le,
    (div_le_one hep).mpr (sub_le_self _ hs)⟩
  have hrow := row_split w hw hdiag p
  have hrec := he p
  by_cases hp : p.val = 0
  · rw [ite_eq_left hp] at hrec
    simp only [perturbedMILUDelta, hp, ite_eq_left, predecessors_first w p hp,
      Finset.sum_empty] at *
    linarith
  · rw [ite_eq_right hp] at hrec
    have hterm : ∀ q ∈ predecessors w p,
        w p q / e q * forwardSum w q +
          w q p * ((e q - forwardSum w q) / e q) = w p q := by
      intro q _
      rw [← hsym p q]
      field_simp [(hpos q).1.ne']
      ring
    have hsum := Finset.sum_congr rfl hterm
    rw [Finset.sum_add_distrib] at hsum
    simp only [perturbedMILUDelta, hp, ite_false]
    linarith

end Proof
