namespace FiltConstD73.Decidability
def filterN (p : Nat -> Bool) : List Nat -> List Nat
  | [] => []
  | x :: xs => if p x then x :: filterN p xs else filterN p xs
def benchList : List Nat := [1, 3, 4, 6]
theorem bench_even : filterN (fun x => x % 2 == 0) benchList = [4, 6] := by decide
theorem bench_all : filterN (fun _ => true) benchList = benchList := rfl
end FiltConstD73.Decidability
