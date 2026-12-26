/-! # sort_insertion_inv_03
Verified insertion sort orderedness and length preservation module #3.
-/
def ins_3 (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys => if x ≤ y then x :: y :: ys else y :: ins_3 x ys

def iSort_3 : List Nat → List Nat
  | [] => []
  | x :: xs => ins_3 x (iSort_3 xs)

def isSorted_3 : List Nat → Prop
  | [] => True
  | [_] => True
  | x :: y :: ys => x ≤ y ∧ isSorted_3 (y :: ys)

theorem ins_3_length (x : Nat) (xs : List Nat) :
    (ins_3 x xs).length = xs.length + 1 := by
  induction xs with
  | nil => rfl
  | cons y ys ih =>
    dsimp [ins_3]
    split <;> simp [ih]

theorem iSort_3_length (xs : List Nat) : (iSort_3 xs).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [iSort_3, ins_3_length, ih]

theorem ins_3_sorted (x : Nat) (xs : List Nat) (h : isSorted_3 xs) :
    isSorted_3 (ins_3 x xs) := by
  induction xs with
  | nil => trivial
  | cons y ys ih =>
    cases ys with
    | nil =>
      dsimp [ins_3]
      split
      · exact ⟨by assumption, trivial⟩
      · exact ⟨by omega, trivial⟩
    | cons z zs =>
      dsimp [ins_3]
      split
      · exact ⟨by assumption, h⟩
      · have hsorted := ih h.2
        dsimp [ins_3] at hsorted ⊢
        if hz : x ≤ z then
          simp [hz] at hsorted ⊢
          exact ⟨by omega, hsorted⟩
        else
          simp [hz] at hsorted ⊢
          exact ⟨h.1, hsorted⟩

theorem iSort_3_sorted (xs : List Nat) : isSorted_3 (iSort_3 xs) := by
  induction xs with
  | nil => trivial
  | cons x xs ih => exact ins_3_sorted x (iSort_3 xs) ih

#guard (iSort_3 [3, 8, 13, 18, 4, 9]).length == 6
