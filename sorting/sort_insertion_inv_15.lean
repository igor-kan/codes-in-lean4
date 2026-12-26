/-! # sort_insertion_inv_15
Verified insertion sort orderedness and length preservation module #15.
-/
def ins_15 (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys => if x ≤ y then x :: y :: ys else y :: ins_15 x ys

def iSort_15 : List Nat → List Nat
  | [] => []
  | x :: xs => ins_15 x (iSort_15 xs)

def isSorted_15 : List Nat → Prop
  | [] => True
  | [_] => True
  | x :: y :: ys => x ≤ y ∧ isSorted_15 (y :: ys)

theorem ins_15_length (x : Nat) (xs : List Nat) :
    (ins_15 x xs).length = xs.length + 1 := by
  induction xs with
  | nil => rfl
  | cons y ys ih =>
    dsimp [ins_15]
    split <;> simp [ih]

theorem iSort_15_length (xs : List Nat) : (iSort_15 xs).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [iSort_15, ins_15_length, ih]

theorem ins_15_sorted (x : Nat) (xs : List Nat) (h : isSorted_15 xs) :
    isSorted_15 (ins_15 x xs) := by
  induction xs with
  | nil => trivial
  | cons y ys ih =>
    cases ys with
    | nil =>
      dsimp [ins_15]
      split
      · exact ⟨by assumption, trivial⟩
      · exact ⟨by omega, trivial⟩
    | cons z zs =>
      dsimp [ins_15]
      split
      · exact ⟨by assumption, h⟩
      · have hsorted := ih h.2
        dsimp [ins_15] at hsorted ⊢
        if hz : x ≤ z then
          simp [hz] at hsorted ⊢
          exact ⟨by omega, hsorted⟩
        else
          simp [hz] at hsorted ⊢
          exact ⟨h.1, hsorted⟩

theorem iSort_15_sorted (xs : List Nat) : isSorted_15 (iSort_15 xs) := by
  induction xs with
  | nil => trivial
  | cons x xs ih => exact ins_15_sorted x (iSort_15 xs) ih

#guard (iSort_15 [3, 1, 18, 16, 14, 12]).length == 6
