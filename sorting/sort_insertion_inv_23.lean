/-! # sort_insertion_inv_23
Verified insertion sort orderedness and length preservation module #23.
-/
def ins_23 (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys => if x ≤ y then x :: y :: ys else y :: ins_23 x ys

def iSort_23 : List Nat → List Nat
  | [] => []
  | x :: xs => ins_23 x (iSort_23 xs)

def isSorted_23 : List Nat → Prop
  | [] => True
  | [_] => True
  | x :: y :: ys => x ≤ y ∧ isSorted_23 (y :: ys)

theorem ins_23_length (x : Nat) (xs : List Nat) :
    (ins_23 x xs).length = xs.length + 1 := by
  induction xs with
  | nil => rfl
  | cons y ys ih =>
    dsimp [ins_23]
    split <;> simp [ih]

theorem iSort_23_length (xs : List Nat) : (iSort_23 xs).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [iSort_23, ins_23_length, ih]

theorem ins_23_sorted (x : Nat) (xs : List Nat) (h : isSorted_23 xs) :
    isSorted_23 (ins_23 x xs) := by
  induction xs with
  | nil => trivial
  | cons y ys ih =>
    cases ys with
    | nil =>
      dsimp [ins_23]
      split
      · exact ⟨by assumption, trivial⟩
      · exact ⟨by omega, trivial⟩
    | cons z zs =>
      dsimp [ins_23]
      split
      · exact ⟨by assumption, h⟩
      · have hsorted := ih h.2
        dsimp [ins_23] at hsorted ⊢
        if hz : x ≤ z then
          simp [hz] at hsorted ⊢
          exact ⟨by omega, hsorted⟩
        else
          simp [hz] at hsorted ⊢
          exact ⟨h.1, hsorted⟩

theorem iSort_23_sorted (xs : List Nat) : isSorted_23 (iSort_23 xs) := by
  induction xs with
  | nil => trivial
  | cons x xs ih => exact ins_23_sorted x (iSort_23 xs) ih

#guard (iSort_23 [3, 9, 15, 2, 8, 14]).length == 6
