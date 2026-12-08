import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

/-- The character counts all labeled occurrences lying in the subspace. -/
noncomputable def LiLiLuo.mass {K : Type} [Field K] {n k : ℕ}
    (v : Fin n → Fin k → K) (W : Submodule K (Fin k → K)) : ℕ := by
  classical
  exact (Finset.univ.filter fun i => v i ∈ W).card

/-- The spectrum on projective codimension-`r` flats is the entire interval `[0, n - r]`. -/
def LiLiLuo.FullCharacterSpectrum {K : Type} [Field K] {n k : ℕ}
    (v : Fin n → Fin k → K) (r : ℕ) : Prop :=
  Set.range (fun W : {W : Submodule K (Fin k → K) // Module.finrank K W = k - r} =>
    LiLiLuo.mass v W.val) = Set.Iic (n - r)

/-- Li, Li and Luo, arXiv:2610.42006v1, Problem 5.1, in its equivalent nonexistence form. -/
def wishpool_target_prop : Prop :=
  ∀ (K : Type) [Field K] [Fintype K] (n k r : ℕ),
    k ≤ n → 2 ≤ r → r + 2 ≤ k → 2 ^ (k - r + 1) ≤ n - r + 1 →
    ¬ ∃ v : Fin n → Fin k → K,
      (∀ i, v i ≠ 0) ∧ Submodule.span K (Set.range v) = ⊤ ∧
      LiLiLuo.FullCharacterSpectrum v r
