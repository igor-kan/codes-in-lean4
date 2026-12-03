namespace DropWhile.UnitTests
structure DropPlan where
  bound : Nat
  kept : Nat
def dropWhileNat (p : Nat -> Bool) : List Nat -> List Nat
  | [] => []
  | x :: xs => if p x then dropWhileNat p xs else x :: xs
theorem drop_ground : dropWhileNat (fun n => decide (n < 3)) [1, 2, 3, 1] = [3, 1] := rfl
theorem drop_empty : dropWhileNat (fun _ => true) ([] : List Nat) = [] := rfl
theorem drop_none : dropWhileNat (fun _ => false) [4, 5] = [4, 5] := rfl
end DropWhile.UnitTests
