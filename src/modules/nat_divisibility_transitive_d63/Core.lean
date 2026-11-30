namespace DvdTrans.Core
structure DvdPlan where
  dividend : Nat
  divisor : Nat
theorem dvdTrans (a b c : Nat) (hab : a ∣ b) (hbc : b ∣ c) : a ∣ c := by
  obtain ⟨u, hu⟩ := hab
  obtain ⟨v, hv⟩ := hbc
  exact ⟨u * v, by rw [hv, hu, Nat.mul_assoc]⟩
theorem dvdRefl (a : Nat) : a ∣ a := ⟨1, (Nat.mul_one a).symm⟩
theorem dvdZero (a : Nat) : a ∣ 0 := ⟨0, (Nat.mul_zero a).symm⟩
theorem dvdAdd (a b c : Nat) (hb : a ∣ b) (hc : a ∣ c) : a ∣ (b + c) := by
  obtain ⟨u, hu⟩ := hb
  obtain ⟨v, hv⟩ := hc
  exact ⟨u + v, by rw [hu, hv, Nat.mul_add]⟩
example : 3 ∣ 60 := dvdTrans 3 12 60 ⟨4, rfl⟩ ⟨5, rfl⟩
example : 4 ∣ 40 := dvdAdd 4 16 24 ⟨4, rfl⟩ ⟨6, rfl⟩
end DvdTrans.Core
