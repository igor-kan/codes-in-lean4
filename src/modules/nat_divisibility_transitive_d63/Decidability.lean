namespace DvdTrans.Decidability
structure DvdPlan where
  dividend : Nat
  divisor : Nat
theorem bench_transitive : 5 ∣ 100 := by
  obtain ⟨u, hu⟩ : ∃ u, 25 = 5 * u := ⟨5, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v, 100 = 25 * v := ⟨4, rfl⟩
  exact ⟨u * v, by rw [hv, hu, Nat.mul_assoc]⟩
theorem bench_additive : 6 ∣ 42 := by
  obtain ⟨u, hu⟩ : ∃ u, 18 = 6 * u := ⟨3, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v, 24 = 6 * v := ⟨4, rfl⟩
  exact ⟨u + v, by
    show 18 + 24 = 6 * (u + v)
    rw [hu, hv, Nat.mul_add]⟩
end DvdTrans.Decidability
