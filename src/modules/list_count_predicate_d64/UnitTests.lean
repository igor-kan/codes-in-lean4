namespace CtPred.UnitTests
structure CountPlan where
  hits : Nat
  total : Nat
def count (p : Nat -> Bool) : List Nat -> Nat
  | [] => 0
  | x :: xs => (if p x then 1 else 0) + count p xs
theorem count_gt_two : count (fun n => decide (n > 2)) [1, 2, 3, 4] = 2 := rfl
theorem count_empty : count (fun n => decide (n = 7)) [] = 0 := rfl
theorem count_all : count (fun _ => true) [5, 6, 7] = 3 := rfl
end CtPred.UnitTests
