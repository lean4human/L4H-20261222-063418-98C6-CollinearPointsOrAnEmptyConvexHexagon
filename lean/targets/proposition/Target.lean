import Mathlib.Analysis.Convex.Hull
import Mathlib.LinearAlgebra.AffineSpace.FiniteDimensional
import Mathlib.Basic.Real.Basic

def wishpool_target_prop : Prop :=
  ∀ ℓ : ℕ, 3 ≤ ℓ → ∃ N : ℕ, ∀ P : Finset (ℝ × ℝ), N ≤ P.card →
    (∃ L : Finset (ℝ × ℝ), L ⊆ P ∧ L.card = ℓ ∧ Collinear ℝ (L : Set (ℝ × ℝ))) ∨
    ∃ S : Finset (ℝ × ℝ), S ⊆ P ∧ S.card = 6 ∧
      (∀ x ∈ S, x ∉ convexHull ℝ ((S : Set (ℝ × ℝ)) \ {x})) ∧
      (P : Set (ℝ × ℝ)) ∩ convexHull ℝ (S : Set (ℝ × ℝ)) = (S : Set (ℝ × ℝ))
