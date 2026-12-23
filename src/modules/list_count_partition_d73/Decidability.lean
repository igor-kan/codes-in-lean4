namespace CountPartD73.Decidability
def countP (p : Nat -> Bool) : List Nat -> Nat
  | [] => 0
  | x :: xs => (if p x then 1 else 0) + countP p xs
def benchList : List Nat := [2, 4, 5, 6, 7]
theorem bench_even : countP (fun x => x % 2 == 0) benchList = 3 := by decide
theorem bench_partition :
    countP (fun x => x % 2 == 0) benchList +
    countP (fun x => !(x % 2 == 0)) benchList = 5 := by decide
end CountPartD73.Decidability
