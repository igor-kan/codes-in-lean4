namespace ParityMod.Types
structure ParityPlan where
  residue : Nat
  quotient : Nat
def moduleSlug : String := "nat_mod_two_parity_d66"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end ParityMod.Types
