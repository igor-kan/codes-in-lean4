namespace PartLen.Core
structure PartitionSpec where
  predicateTag : Nat
  sourceLength : Nat
def partN (p : Nat -> Bool) : List Nat -> List Nat × List Nat
  | [] => ([], [])
  | x :: xs =>
      let r := partN p xs
      if p x then (x :: r.1, r.2) else (r.1, x :: r.2)
theorem partN_length_sum (p : Nat -> Bool) (xs : List Nat) :
    (partN p xs).1.length + (partN p xs).2.length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x rest ih =>
      simp only [partN]
      split <;> simp <;> omega
theorem partN_nil (p : Nat -> Bool) : partN p [] = ([], []) := rfl
theorem partN_reject_length (p : Nat -> Bool) (xs : List Nat) :
    (partN p xs).2.length <= xs.length := by
  have h := partN_length_sum p xs
  omega
example : (partN (fun n => n < 3) [1, 4, 2, 5]).1 = [1, 2] := rfl
example : (partN (fun n => n < 3) [1, 4, 2, 5]).2 = [4, 5] := rfl
end PartLen.Core
