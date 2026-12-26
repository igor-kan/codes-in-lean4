/-! # sort_insertion_inv_14
Verified insertion sort orderedness and length preservation module #14.
-/
def ins_14 (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys => if x ≤ y then x :: y :: ys else y :: ins_14 x ys

def iSort_14 : List Nat → List Nat
  | [] => []
  | x :: xs => ins_14 x (iSort_14 xs)

def isSorted_14 : List Nat → Prop
  | [] => True
  | [_] => True
  | x :: y :: ys => x ≤ y ∧ isSorted_14 (y :: ys)

theorem ins_14_length (x : Nat) (xs : List Nat) :
    (ins_14 x xs).length = xs.length + 1 := by
  induction xs with
  | nil => rfl
  | cons y ys ih =>
    dsimp [ins_14]
    split <;> simp [ih]

theorem iSort_14_length (xs : List Nat) : (iSort_14 xs).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [iSort_14, ins_14_length, ih]

theorem ins_14_sorted (x : Nat) (xs : List Nat) (h : isSorted_14 xs) :
    isSorted_14 (ins_14 x xs) := by
  induction xs with
  | nil => trivial
  | cons y ys ih =>
    cases ys with
    | nil =>
      dsimp [ins_14]
      split
      · exact ⟨by assumption, trivial⟩
      · exact ⟨by omega, trivial⟩
    | cons z zs =>
      dsimp [ins_14]
      split
      · exact ⟨by assumption, h⟩
      · have hsorted := ih h.2
        dsimp [ins_14] at hsorted ⊢
        if hz : x ≤ z then
          simp [hz] at hsorted ⊢
          exact ⟨by omega, hsorted⟩
        else
          simp [hz] at hsorted ⊢
          exact ⟨h.1, hsorted⟩

theorem iSort_14_sorted (xs : List Nat) : isSorted_14 (iSort_14 xs) := by
  induction xs with
  | nil => trivial
  | cons x xs ih => exact ins_14_sorted x (iSort_14 xs) ih

#guard (iSort_14 [3, 0, 16, 13, 10, 7]).length == 6
