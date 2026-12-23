namespace ParityNat.Types
def isEven : Nat -> Bool
  | 0 => true
  | 1 => false
  | n + 2 => isEven n
def moduleSlug : String := "nat_even_double_d1223"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end ParityNat.Types
