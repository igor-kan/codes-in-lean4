namespace PartLen.UnitTests
structure PartitionSpec where
  predicateTag : Nat
  sourceLength : Nat
def partN (p : Nat -> Bool) : List Nat -> List Nat × List Nat
  | [] => ([], [])
  | x :: xs =>
      let r := partN p xs
      if p x then (x :: r.1, r.2) else (r.1, x :: r.2)
theorem accepted_sample : (partN (fun n => n < 3) [1, 4, 2, 5, 0]).1 = [1, 2, 0] := rfl
theorem rejected_sample : (partN (fun n => n < 3) [1, 4, 2, 5, 0]).2 = [4, 5] := rfl
theorem sample_total : (partN (fun n => n < 3) [1, 4, 2, 5, 0]).1.length
    + (partN (fun n => n < 3) [1, 4, 2, 5, 0]).2.length = 5 := rfl
end PartLen.UnitTests
