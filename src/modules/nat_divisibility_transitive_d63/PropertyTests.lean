namespace DvdTrans.PropTests
structure DvdPlan where
  dividend : Nat
  divisor : Nat
theorem transitivity (a b c : Nat) (hab : a ∣ b) (hbc : b ∣ c) : a ∣ c := by
  obtain ⟨u, hu⟩ := hab
  obtain ⟨v, hv⟩ := hbc
  exact ⟨u * v, by rw [hv, hu, Nat.mul_assoc]⟩
theorem reflexivity (a : Nat) : a ∣ a := ⟨1, (Nat.mul_one a).symm⟩
theorem zero_absorption (a : Nat) : a ∣ 0 := ⟨0, (Nat.mul_zero a).symm⟩
theorem additive_closure (a b c : Nat) (hb : a ∣ b) (hc : a ∣ c) : a ∣ (b + c) := by
  obtain ⟨u, hu⟩ := hb
  obtain ⟨v, hv⟩ := hc
  exact ⟨u + v, by rw [hu, hv, Nat.mul_add]⟩
end DvdTrans.PropTests
