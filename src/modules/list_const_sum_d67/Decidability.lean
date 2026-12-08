namespace ConstListD67.Decidability
structure ConstPlan where
  n : Nat
  v : Nat
def constList : Nat -> Nat -> List Nat
  | 0, _ => []
  | n + 1, v => v :: constList n v
def sumL : List Nat -> Nat
  | [] => 0
  | x :: xs => x + sumL xs
def benchValues : List Nat := constList 5 2
theorem bench_len : benchValues.length = 5 := rfl
theorem bench_sum : sumL benchValues = 10 := rfl
end ConstListD67.Decidability
