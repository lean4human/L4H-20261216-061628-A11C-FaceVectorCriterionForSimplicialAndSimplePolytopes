import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Basic.Real.Basic
import Mathlib.Data.Finset.Powerset
import Mathlib.LinearAlgebra.AffineSpace.AffineSubspace.Defs
import Mathlib.LinearAlgebra.Dimension.Finrank

abbrev Pt316 (d : ℕ) := Fin d → ℝ

noncomputable def dim316 {d : ℕ} (S : Finset (Pt316 d)) : ℕ :=
  Module.finrank ℝ (vectorSpan ℝ (S : Set (Pt316 d)))

def supporting316 {d : ℕ} (S T : Finset (Pt316 d)) : Prop :=
  T.Nonempty ∧ ∃ L : Pt316 d →ₗ[ℝ] ℝ, ∃ a : ℝ,
    (∀ x ∈ S, L x ≤ a) ∧ ∀ x ∈ S, (x ∈ T ↔ L x = a)

noncomputable def faces316 {d : ℕ} (S : Finset (Pt316 d)) (k : ℕ) :
    Finset (Finset (Pt316 d)) := by
  classical
  exact S.powerset.filter fun T => supporting316 S T ∧ dim316 T = k

noncomputable def f316 {d : ℕ} (S : Finset (Pt316 d)) (k : ℕ) : ℕ :=
  (faces316 S k).card

noncomputable def incident316 {d : ℕ} (S T : Finset (Pt316 d)) (k : ℕ) : ℕ := by
  classical
  exact ((faces316 S k).filter fun U => U ⊆ T ∨ T ⊆ U).card

def gCriterion316 (d : ℕ) (f : ℕ → ℕ) : Prop :=
  ∃ h : ℕ → ℤ,
    (∀ t : ℤ, (t - 1)^d + ∑ i ∈ Finset.range d, (f i : ℤ) * (t - 1)^(d - 1 - i) =
      ∑ j ∈ Finset.range (d+1), h j * t^(d-j)) ∧
    (∀ j ≤ d, h j = h (d-j)) ∧
    ∃ m : ℕ, ∃ M : Finset (Fin m → ℕ),
      (0 : Fin m → ℕ) ∈ M ∧
      (∀ a ∈ M, ∀ b : Fin m → ℕ, b ≤ a → b ∈ M) ∧
      (∀ a ∈ M, ∑ k, a k ≤ d / 2) ∧
      ∀ j ≤ d / 2, h j - (if j = 0 then 0 else h (j-1)) =
        (((M.filter fun a => ∑ k, a k = j).card : ℕ) : ℤ)

def wishpool_target_prop : Prop :=
  ∀ (d : ℕ), 1 ≤ d → ∀ f : ℕ → ℕ,
    ((∃ S : Finset (Pt316 d), dim316 S = d ∧
       (∀ i < d, f316 S i = f i) ∧
       ∀ F ∈ faces316 S (d-1), incident316 S F 0 = d) ↔ gCriterion316 d f) ∧
    ((∃ S : Finset (Pt316 d), dim316 S = d ∧
       (∀ i < d, f316 S i = f i) ∧
       ∀ V ∈ faces316 S 0, incident316 S V (d-1) = d) ↔
       gCriterion316 d (fun i => f (d-1-i)))