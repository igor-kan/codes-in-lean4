namespace FiltSumD72.PropTests
def sumNat : List Nat -> Nat
  | [] => 0
  | x :: xs => x + sumNat xs
theorem filter_sum_le (p : Nat -> Bool) (xs : List Nat) :
    sumNat (xs.filter p) <= sumNat xs := by
  induction xs with
  | nil => simp [sumNat]
  | cons x xs ih =>
      cases hx : p x with
      | true => simp [sumNat, List.filter, hx, ih]
      | false => simp [sumNat, List.filter, hx, ih]; omega
theorem filter_complement_sum (p : Nat -> Bool) (xs : List Nat) :
    sumNat (xs.filter p) + sumNat (xs.filter (fun x => !p x)) = sumNat xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
      cases hx : p x with
      | true => simp [sumNat, List.filter, hx, ih]; omega
      | false => simp [sumNat, List.filter, hx, ih]; omega
end FiltSumD72.PropTests
