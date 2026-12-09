namespace SumAppendD68.Decidability
def sumL : List Nat -> Nat
  | [] => 0
  | x :: xs => x + sumL xs
def benchInput : List Nat := [1, 2, 3, 4]
theorem bench_sum : sumL benchInput = 10 := rfl
theorem bench_len : benchInput.length = 4 := rfl
end SumAppendD68.Decidability
