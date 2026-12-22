namespace ListAllD72.UnitTests
def allB (p : Nat -> Bool) : List Nat -> Bool
  | [] => true
  | x :: xs => p x && allB p xs
theorem ground_true : allB (fun x => x > 0) [1, 2, 3] = true := by decide
theorem ground_false : allB (fun x => x > 1) [1, 2, 3] = false := by decide
theorem ground_empty : allB (fun x => x > 0) ([] : List Nat) = true := rfl
end ListAllD72.UnitTests
