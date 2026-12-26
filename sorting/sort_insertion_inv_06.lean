/-! # sort_insertion_inv_06
Verified insertion sort orderedness and length preservation module #6.
-/
def ins_6 (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys => if x ≤ y then x :: y :: ys else y :: ins_6 x ys

def iSort_6 : List Nat → List Nat
  | [] => []
  | x :: xs => ins_6 x (iSort_6 xs)

def isSorted_6 : List Nat → Prop
  | [] => True
  | [_] => True
  | x :: y :: ys => x ≤ y ∧ isSorted_6 (y :: ys)

theorem ins_6_length (x : Nat) (xs : List Nat) :
    (ins_6 x xs).length = xs.length + 1 := by
  induction xs with
  | nil => rfl
  | cons y ys ih =>
    dsimp [ins_6]
    split <;> simp [ih]

theorem iSort_6_length (xs : List Nat) : (iSort_6 xs).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [iSort_6, ins_6_length, ih]

theorem ins_6_sorted (x : Nat) (xs : List Nat) (h : isSorted_6 xs) :
    isSorted_6 (ins_6 x xs) := by
  induction xs with
  | nil => trivial
  | cons y ys ih =>
    cases ys with
    | nil =>
      dsimp [ins_6]
      split
      · exact ⟨by assumption, trivial⟩
      · exact ⟨by omega, trivial⟩
    | cons z zs =>
      dsimp [ins_6]
      split
      · exact ⟨by assumption, h⟩
      · have hsorted := ih h.2
        dsimp [ins_6] at hsorted ⊢
        if hz : x ≤ z then
          simp [hz] at hsorted ⊢
          exact ⟨by omega, hsorted⟩
        else
          simp [hz] at hsorted ⊢
          exact ⟨h.1, hsorted⟩

theorem iSort_6_sorted (xs : List Nat) : isSorted_6 (iSort_6 xs) := by
  induction xs with
  | nil => trivial
  | cons x xs ih => exact ins_6_sorted x (iSort_6 xs) ih

#guard (iSort_6 [3, 11, 0, 8, 16, 5]).length == 6
