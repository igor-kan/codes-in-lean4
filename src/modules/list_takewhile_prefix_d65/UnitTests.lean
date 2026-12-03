namespace TakeWhile.UnitTests
structure TakePlan where
  bound : Nat
  kept : Nat
def takeWhileNat (p : Nat -> Bool) : List Nat -> List Nat
  | [] => []
  | x :: xs => if p x then x :: takeWhileNat p xs else []
theorem take_ground : takeWhileNat (fun n => decide (n < 3)) [1, 2, 3, 1] = [1, 2] := rfl
theorem take_empty : takeWhileNat (fun _ => true) ([] : List Nat) = [] := rfl
theorem take_all : takeWhileNat (fun _ => true) [4, 5, 6] = [4, 5, 6] := rfl
end TakeWhile.UnitTests
