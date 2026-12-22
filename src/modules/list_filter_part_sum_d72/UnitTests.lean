namespace FiltSumD72.UnitTests
def sumNat : List Nat -> Nat
  | [] => 0
  | x :: xs => x + sumNat xs
theorem ground_even : sumNat ([1, 2, 3, 4].filter (fun x => x % 2 == 0)) = 6 := by decide
theorem ground_empty : sumNat ([] : List Nat) = 0 := rfl
theorem ground_all : sumNat [1, 2, 3] = 6 := rfl
end FiltSumD72.UnitTests
