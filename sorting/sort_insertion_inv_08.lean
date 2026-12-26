/-! # sort_insertion_inv_08
Verified insertion sort orderedness and length preservation module #8.
-/
def ins_8 (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys => if x ≤ y then x :: y :: ys else y :: ins_8 x ys

def iSort_8 : List Nat → List Nat
  | [] => []
  | x :: xs => ins_8 x (iSort_8 xs)

def isSorted_8 : List Nat → Prop
  | [] => True
  | [_] => True
  | x :: y :: ys => x ≤ y ∧ isSorted_8 (y :: ys)

theorem ins_8_length (x : Nat) (xs : List Nat) :
    (ins_8 x xs).length = xs.length + 1 := by
  induction xs with
  | nil => rfl
  | cons y ys ih =>
    dsimp [ins_8]
    split <;> simp [ih]

theorem iSort_8_length (xs : List Nat) : (iSort_8 xs).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [iSort_8, ins_8_length, ih]

theorem ins_8_sorted (x : Nat) (xs : List Nat) (h : isSorted_8 xs) :
    isSorted_8 (ins_8 x xs) := by
  induction xs with
  | nil => trivial
  | cons y ys ih =>
    cases ys with
    | nil =>
      dsimp [ins_8]
      split
      · exact ⟨by assumption, trivial⟩
      · exact ⟨by omega, trivial⟩
    | cons z zs =>
      dsimp [ins_8]
      split
      · exact ⟨by assumption, h⟩
      · have hsorted := ih h.2
        dsimp [ins_8] at hsorted ⊢
        if hz : x ≤ z then
          simp [hz] at hsorted ⊢
          exact ⟨by omega, hsorted⟩
        else
          simp [hz] at hsorted ⊢
          exact ⟨h.1, hsorted⟩

theorem iSort_8_sorted (xs : List Nat) : isSorted_8 (iSort_8 xs) := by
  induction xs with
  | nil => trivial
  | cons x xs ih => exact ins_8_sorted x (iSort_8 xs) ih

#guard (iSort_8 [3, 13, 4, 14, 5, 15]).length == 6
