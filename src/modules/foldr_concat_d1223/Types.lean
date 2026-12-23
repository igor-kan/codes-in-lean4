namespace RevSum.Types
def sumNat : List Nat -> Nat
  | [] => 0
  | x :: xs => x + sumNat xs
def moduleSlug : String := "foldr_concat_d1223"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end RevSum.Types
