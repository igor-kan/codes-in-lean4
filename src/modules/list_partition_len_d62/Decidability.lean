namespace PartLen.Decidability
structure PartitionSpec where
  predicateTag : Nat
  sourceLength : Nat
def partN (p : Nat -> Bool) : List Nat -> List Nat × List Nat
  | [] => ([], [])
  | x :: xs =>
      let r := partN p xs
      if p x then (x :: r.1, r.2) else (r.1, x :: r.2)
def benchInput : List Nat := [1, 2, 3, 4, 5, 6, 7, 8]
def benchAccepted : Nat := (partN (fun n => n % 2 == 0) benchInput).1.length
theorem bench_accepted_count : benchAccepted = 4 := rfl
theorem bench_input_size : benchInput.length = 8 := rfl
end PartLen.Decidability
