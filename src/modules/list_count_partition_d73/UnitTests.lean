namespace CountPartD73.UnitTests
def countP (p : Nat -> Bool) : List Nat -> Nat
  | [] => 0
  | x :: xs => (if p x then 1 else 0) + countP p xs
theorem ground_even : countP (fun x => x % 2 == 0) [1, 2, 3, 4] = 2 := by decide
theorem ground_all : countP (fun _ => true) [1, 2, 3] = 3 := rfl
theorem ground_none : countP (fun _ => false) [1, 2, 3] = 0 := rfl
end CountPartD73.UnitTests
