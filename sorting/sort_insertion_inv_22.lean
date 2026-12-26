/-! # sort_insertion_inv_22
Verified insertion sort orderedness and length preservation module #22.
-/
def ins_22 (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys => if x ≤ y then x :: y :: ys else y :: ins_22 x ys

def iSort_22 : List Nat → List Nat
  | [] => []
  | x :: xs => ins_22 x (iSort_22 xs)

def isSorted_22 : List Nat → Prop
  | [] => True
  | [_] => True
  | x :: y :: ys => x ≤ y ∧ isSorted_22 (y :: ys)

theorem ins_22_length (x : Nat) (xs : List Nat) :
    (ins_22 x xs).length = xs.length + 1 := by
  induction xs with
  | nil => rfl
  | cons y ys ih =>
    dsimp [ins_22]
    split <;> simp [ih]

theorem iSort_22_length (xs : List Nat) : (iSort_22 xs).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [iSort_22, ins_22_length, ih]

theorem ins_22_sorted (x : Nat) (xs : List Nat) (h : isSorted_22 xs) :
    isSorted_22 (ins_22 x xs) := by
  induction xs with
  | nil => trivial
  | cons y ys ih =>
    cases ys with
    | nil =>
      dsimp [ins_22]
      split
      · exact ⟨by assumption, trivial⟩
      · exact ⟨by omega, trivial⟩
    | cons z zs =>
      dsimp [ins_22]
      split
      · exact ⟨by assumption, h⟩
      · have hsorted := ih h.2
        dsimp [ins_22] at hsorted ⊢
        if hz : x ≤ z then
          simp [hz] at hsorted ⊢
          exact ⟨by omega, hsorted⟩
        else
          simp [hz] at hsorted ⊢
          exact ⟨h.1, hsorted⟩

theorem iSort_22_sorted (xs : List Nat) : isSorted_22 (iSort_22 xs) := by
  induction xs with
  | nil => trivial
  | cons x xs ih => exact ins_22_sorted x (iSort_22 xs) ih

#guard (iSort_22 [3, 8, 13, 18, 4, 9]).length == 6
