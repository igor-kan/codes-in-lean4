namespace PartLen.PropTests
structure PartitionSpec where
  predicateTag : Nat
  sourceLength : Nat
def partN (p : Nat -> Bool) : List Nat -> List Nat × List Nat
  | [] => ([], [])
  | x :: xs =>
      let r := partN p xs
      if p x then (x :: r.1, r.2) else (r.1, x :: r.2)
theorem length_sum_law (p : Nat -> Bool) (xs : List Nat) :
    (partN p xs).1.length + (partN p xs).2.length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x rest ih =>
      simp only [partN]
      split <;> simp <;> omega
theorem empty_total (p : Nat -> Bool) :
    (partN p []).1.length + (partN p []).2.length = 0 := rfl
theorem reject_le_total (p : Nat -> Bool) (xs : List Nat) :
    (partN p xs).2.length <= xs.length := by
  have h := length_sum_law p xs
  omega
end PartLen.PropTests
