/-! # sort_insertion_inv_13
Verified insertion sort orderedness and length preservation module #13.
-/
def ins_13 (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys => if x ≤ y then x :: y :: ys else y :: ins_13 x ys

def iSort_13 : List Nat → List Nat
  | [] => []
  | x :: xs => ins_13 x (iSort_13 xs)

def isSorted_13 : List Nat → Prop
  | [] => True
  | [_] => True
  | x :: y :: ys => x ≤ y ∧ isSorted_13 (y :: ys)

theorem ins_13_length (x : Nat) (xs : List Nat) :
    (ins_13 x xs).length = xs.length + 1 := by
  induction xs with
  | nil => rfl
  | cons y ys ih =>
    dsimp [ins_13]
    split <;> simp [ih]

theorem iSort_13_length (xs : List Nat) : (iSort_13 xs).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [iSort_13, ins_13_length, ih]

theorem ins_13_sorted (x : Nat) (xs : List Nat) (h : isSorted_13 xs) :
    isSorted_13 (ins_13 x xs) := by
  induction xs with
  | nil => trivial
  | cons y ys ih =>
    cases ys with
    | nil =>
      dsimp [ins_13]
      split
      · exact ⟨by assumption, trivial⟩
      · exact ⟨by omega, trivial⟩
    | cons z zs =>
      dsimp [ins_13]
      split
      · exact ⟨by assumption, h⟩
      · have hsorted := ih h.2
        dsimp [ins_13] at hsorted ⊢
        if hz : x ≤ z then
          simp [hz] at hsorted ⊢
          exact ⟨by omega, hsorted⟩
        else
          simp [hz] at hsorted ⊢
          exact ⟨h.1, hsorted⟩

theorem iSort_13_sorted (xs : List Nat) : isSorted_13 (iSort_13 xs) := by
  induction xs with
  | nil => trivial
  | cons x xs ih => exact ins_13_sorted x (iSort_13 xs) ih

#guard (iSort_13 [3, 18, 14, 10, 6, 2]).length == 6
