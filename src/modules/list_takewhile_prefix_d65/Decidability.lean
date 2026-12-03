namespace TakeWhile.Decidability
structure TakePlan where
  bound : Nat
  kept : Nat
def takeWhileNat (p : Nat -> Bool) : List Nat -> List Nat
  | [] => []
  | x :: xs => if p x then x :: takeWhileNat p xs else []
def benchInput : List Nat := [10, 11, 12, 13]
theorem bench_stop : takeWhileNat (fun n => decide (n < 12)) benchInput = [10, 11] := rfl
theorem bench_length : (takeWhileNat (fun n => decide (n < 12)) benchInput).length = 2 := rfl
end TakeWhile.Decidability
