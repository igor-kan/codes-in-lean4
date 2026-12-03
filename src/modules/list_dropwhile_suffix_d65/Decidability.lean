namespace DropWhile.Decidability
structure DropPlan where
  bound : Nat
  kept : Nat
def dropWhileNat (p : Nat -> Bool) : List Nat -> List Nat
  | [] => []
  | x :: xs => if p x then dropWhileNat p xs else x :: xs
def benchInput : List Nat := [2, 4, 6, 7, 8]
theorem bench_stop : dropWhileNat (fun n => decide (n % 2 = 0)) benchInput = [7, 8] := rfl
theorem bench_length : (dropWhileNat (fun n => decide (n % 2 = 0)) benchInput).length = 2 := rfl
end DropWhile.Decidability
