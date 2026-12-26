/-! # sort_insertion_inv_21
Verified insertion sort orderedness and length preservation module #21.
-/
def ins_21 (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys => if x ≤ y then x :: y :: ys else y :: ins_21 x ys

def iSort_21 : List Nat → List Nat
  | [] => []
  | x :: xs => ins_21 x (iSort_21 xs)

def isSorted_21 : List Nat → Prop
  | [] => True
  | [_] => True
  | x :: y :: ys => x ≤ y ∧ isSorted_21 (y :: ys)

theorem ins_21_length (x : Nat) (xs : List Nat) :
    (ins_21 x xs).length = xs.length + 1 := by
  induction xs with
  | nil => rfl
  | cons y ys ih =>
    dsimp [ins_21]
    split <;> simp [ih]

theorem iSort_21_length (xs : List Nat) : (iSort_21 xs).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [iSort_21, ins_21_length, ih]

theorem ins_21_sorted (x : Nat) (xs : List Nat) (h : isSorted_21 xs) :
    isSorted_21 (ins_21 x xs) := by
  induction xs with
  | nil => trivial
  | cons y ys ih =>
    cases ys with
    | nil =>
      dsimp [ins_21]
      split
      · exact ⟨by assumption, trivial⟩
      · exact ⟨by omega, trivial⟩
    | cons z zs =>
      dsimp [ins_21]
      split
      · exact ⟨by assumption, h⟩
      · have hsorted := ih h.2
        dsimp [ins_21] at hsorted ⊢
        if hz : x ≤ z then
          simp [hz] at hsorted ⊢
          exact ⟨by omega, hsorted⟩
        else
          simp [hz] at hsorted ⊢
          exact ⟨h.1, hsorted⟩

theorem iSort_21_sorted (xs : List Nat) : isSorted_21 (iSort_21 xs) := by
  induction xs with
  | nil => trivial
  | cons x xs ih => exact ins_21_sorted x (iSort_21 xs) ih

#guard (iSort_21 [3, 7, 11, 15, 0, 4]).length == 6
