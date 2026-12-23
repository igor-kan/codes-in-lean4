namespace FiltConstD73.UnitTests
def filterN (p : Nat -> Bool) : List Nat -> List Nat
  | [] => []
  | x :: xs => if p x then x :: filterN p xs else filterN p xs
theorem ground_gt : filterN (fun x => x > 2) [1, 2, 3, 4] = [3, 4] := by decide
theorem ground_true : filterN (fun _ => true) [5, 6] = [5, 6] := rfl
theorem ground_false : filterN (fun _ => false) [1, 2] = [] := rfl
end FiltConstD73.UnitTests
