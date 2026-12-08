-- trureturing-ref: ee7fa2a38c08e960e55785b88191af7a521273ca
import Target
import D5.S3.Geometry.FiniteGeometry.LiFullCharacter.FullSpectrumBound

open D5.S3.Geometry.FiniteGeometry.LiFullCharacter.FullSpectrumBound

private theorem realize_mass {K : Type} [Field K] {n k r : ℕ}
    (v : Fin n → Fin k → K) (hfull : LiLiLuo.FullCharacterSpectrum v r)
    (m : ℕ) (hm : m ≤ Fintype.card (Fin n) - r) :
    ∃ W : Submodule K (Fin k → K),
      Module.finrank K W = Module.finrank K (Fin k → K) - r ∧ mass v W = m := by
  have hin : m ∈ Set.Iic (n - r) :=
    Set.mem_Iic.mpr (by simpa only [Fintype.card_fin] using hm)
  rw [LiLiLuo.FullCharacterSpectrum] at hfull
  rw [← hfull] at hin
  obtain ⟨⟨W, hW⟩, hmass⟩ := hin
  exact ⟨W, by simpa only [Module.finrank_fintype_fun_eq_card, Fintype.card_fin] using hW,
    hmass⟩

theorem wishpool_solution : wishpool_target_prop := by
  intro K _ _ n k r _ _ hr hthreshold
  rintro ⟨v, _, hspan, hfull⟩
  have hdim : Module.finrank K (Fin k → K) = k := by
    simp only [Module.finrank_fintype_fun_eq_card, Fintype.card_fin]
  have hcodim : r ≤ Module.finrank K (Fin k → K) := by
    rw [hdim]
    exact (Nat.le_add_right r 2).trans hr
  have hbound := full_spectrum_bound v hspan r hcodim (realize_mass v hfull)
  rw [hdim, Fintype.card_fin] at hbound
  exact (Nat.not_lt_of_ge hthreshold) hbound
