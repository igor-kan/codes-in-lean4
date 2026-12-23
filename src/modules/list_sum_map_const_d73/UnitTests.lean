namespace SumMapD73.UnitTests
def total : List Nat -> Nat
  | [] => 0
  | x :: xs => x + total xs
theorem ground_sum : total [1, 2, 3] = 6 := rfl
theorem ground_const : total ([1, 2, 3].map (fun _ => 5)) = 15 := rfl
theorem ground_empty : total ([] : List Nat) = 0 := rfl
end SumMapD73.UnitTests
