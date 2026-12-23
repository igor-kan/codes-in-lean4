namespace NatPowLaw.Types
def natPow (b : Nat) : Nat -> Nat
  | 0 => 1
  | n + 1 => natPow b n * b
def moduleSlug : String := "nat_pow_add_d1223"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end NatPowLaw.Types
