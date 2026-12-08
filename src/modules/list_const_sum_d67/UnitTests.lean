namespace ConstListD67.UnitTests
structure ConstPlan where
  n : Nat
  v : Nat
def constList : Nat -> Nat -> List Nat
  | 0, _ => []
  | n + 1, v => v :: constList n v
def sumL : List Nat -> Nat
  | [] => 0
  | x :: xs => x + sumL xs
theorem const_length : (constList 4 7).length = 4 := rfl
theorem const_sum : sumL (constList 3 5) = 15 := rfl
theorem const_empty : constList 0 9 = [] := rfl
end ConstListD67.UnitTests
