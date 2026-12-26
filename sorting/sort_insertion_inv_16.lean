/-! # sort_insertion_inv_16
Verified insertion sort orderedness and length preservation module #16.
-/
def ins_16 (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys => if x ≤ y then x :: y :: ys else y :: ins_16 x ys

def iSort_16 : List Nat → List Nat
  | [] => []
  | x :: xs => ins_16 x (iSort_16 xs)

def isSorted_16 : List Nat → Prop
  | [] => True
  | [_] => True
  | x :: y :: ys => x ≤ y ∧ isSorted_16 (y :: ys)

theorem ins_16_length (x : Nat) (xs : List Nat) :
    (ins_16 x xs).length = xs.length + 1 := by
  induction xs with
  | nil => rfl
  | cons y ys ih =>
    dsimp [ins_16]
    split <;> simp [ih]

theorem iSort_16_length (xs : List Nat) : (iSort_16 xs).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [iSort_16, ins_16_length, ih]

theorem ins_16_sorted (x : Nat) (xs : List Nat) (h : isSorted_16 xs) :
    isSorted_16 (ins_16 x xs) := by
  induction xs with
  | nil => trivial
  | cons y ys ih =>
    cases ys with
    | nil =>
      dsimp [ins_16]
      split
      · exact ⟨by assumption, trivial⟩
      · exact ⟨by omega, trivial⟩
    | cons z zs =>
      dsimp [ins_16]
      split
      · exact ⟨by assumption, h⟩
      · have hsorted := ih h.2
        dsimp [ins_16] at hsorted ⊢
        if hz : x ≤ z then
          simp [hz] at hsorted ⊢
          exact ⟨by omega, hsorted⟩
        else
          simp [hz] at hsorted ⊢
          exact ⟨h.1, hsorted⟩

theorem iSort_16_sorted (xs : List Nat) : isSorted_16 (iSort_16 xs) := by
  induction xs with
  | nil => trivial
  | cons x xs ih => exact ins_16_sorted x (iSort_16 xs) ih

#guard (iSort_16 [3, 2, 1, 0, 18, 17]).length == 6
