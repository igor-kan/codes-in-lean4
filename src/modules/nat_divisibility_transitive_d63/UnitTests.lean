namespace DvdTrans.UnitTests
structure DvdPlan where
  dividend : Nat
  divisor : Nat
theorem dvd_three_twelve : 3 ∣ 12 := ⟨4, rfl⟩
theorem dvd_seven_seven : 7 ∣ 7 := ⟨1, rfl⟩
theorem dvd_nine_zero : 9 ∣ 0 := ⟨0, rfl⟩
theorem dvd_trans_ground : 3 ∣ 60 := by
  obtain ⟨u, hu⟩ : ∃ u, 12 = 3 * u := ⟨4, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v, 60 = 12 * v := ⟨5, rfl⟩
  exact ⟨u * v, by rw [hv, hu, Nat.mul_assoc]⟩
end DvdTrans.UnitTests
