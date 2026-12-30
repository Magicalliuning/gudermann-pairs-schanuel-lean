module

public import Mathlib.Analysis.SpecialFunctions.Complex.Log
public import Mathlib.FieldTheory.IntermediateField.Adjoin.Basic
public import Mathlib.RingTheory.AlgebraicIndependent.TranscendenceBasis
public import Mathlib.RingTheory.AlgebraicIndependent.Transcendental
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp

/-!
# Palomar Challenge: Arithmetic Classification of Gudermann Pairs (`arXiv:2612.03572v1`)
-/

@[expose] public section

noncomputable section

namespace F382.Upstream

open IntermediateField

def SchanuelStatement : Prop :=
  ∀ (n : ℕ) (z : Fin n → ℂ), LinearIndependent ℚ z →
    (n : Cardinal) ≤ Algebra.trdeg ℚ (adjoin ℚ (Set.range z ∪ Set.range (Complex.exp ∘ z)))

def FourExponentialsStatement : Prop :=
  ∀ (x : Fin 2 → ℂ) (y : Fin 2 → ℂ),
    LinearIndependent ℚ x → LinearIndependent ℚ y →
    ∃ i j : Fin 2, Transcendental ℚ (Complex.exp (x i * y j))

end F382.Upstream

namespace GudermannPairs

open IntermediateField
open scoped Real

def gd (y : ℝ) : ℝ := Real.arctan (Real.sinh y)

def IsGudermannPair (x y : ℝ) : Prop := 0 < y ∧ x = gd y

def scaledMoment (r : ℕ) (y : ℝ) : ℝ := -y * (Real.pi / 2) ^ (2 * r)

abbrev SchanuelBound := F382.Upstream.SchanuelStatement

abbrev piField : IntermediateField ℚ ℂ := adjoin ℚ {(π : ℂ)}

theorem independent_pi_y_exp (hS : SchanuelBound) {x y : ℝ}
    (h : IsGudermannPair x y) (hx : IsAlgebraic ℚ x) :
    AlgebraicIndependent ℚ ![(π : ℂ), (y : ℂ), Complex.exp (y : ℂ)] := by
  sorry

theorem not_both_algebraic (hS : SchanuelBound) {x y : ℝ}
    (h : IsGudermannPair x y) (hx : IsAlgebraic ℚ x) : Transcendental ℚ y := by
  sorry

theorem x_trans_of_scaled_alg (hS : SchanuelBound) {x y : ℝ}
    (h : IsGudermannPair x y) {r : ℕ} (hz : IsAlgebraic piField (scaledMoment r y : ℂ)) :
    Transcendental ℚ x := by
  sorry

theorem classification (hS : SchanuelBound) {r : ℕ} (hr : 0 < r) {x y : ℝ}
    (h : IsGudermannPair x y) :
    (IsAlgebraic ℚ x ∧ Transcendental ℚ y ∧ Transcendental ℚ (scaledMoment r y)) ∨
    (Transcendental ℚ x ∧ IsAlgebraic ℚ y ∧ Transcendental ℚ (scaledMoment r y)) ∨
    (Transcendental ℚ x ∧ Transcendental ℚ y ∧ IsAlgebraic ℚ (scaledMoment r y)) ∨
    (Transcendental ℚ x ∧ Transcendental ℚ y ∧ Transcendental ℚ (scaledMoment r y)) := by
  sorry

theorem mean_point (hS : SchanuelBound) {x y C : ℝ} (h : IsGudermannPair x y)
    {r : ℕ} (hid : C = -y * (Real.pi / 2) ^ (2 * r)) (hC : IsAlgebraic ℚ C) :
    Transcendental ℚ x := by
  sorry

theorem scaled_iff {y : ℝ} (hy : 0 < y) (r : ℕ) :
    IsAlgebraic ℚ (scaledMoment r y) ↔
      ∃ b : ℝ, 0 < b ∧ IsAlgebraic ℚ b ∧ y = b * (2 / π) ^ (2 * r) := by
  sorry

theorem at_most_one (hS : SchanuelBound) {y : ℝ} (hy : 0 < y)
    {r s : ℕ} (hr : IsAlgebraic ℚ (scaledMoment r y))
    (hs : IsAlgebraic ℚ (scaledMoment s y)) : r = s := by
  sorry

theorem gd_pi (hS : SchanuelBound) : Transcendental ℚ (gd π) := by
  sorry

theorem gd_e (hS : SchanuelBound) : Transcendental ℚ (gd (Real.exp 1)) := by
  sorry

end GudermannPairs

end
end
