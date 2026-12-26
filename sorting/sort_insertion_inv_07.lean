/-! # sort_insertion_inv_07
Verified insertion sort orderedness and length preservation module #7.
-/
def ins_7 (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys => if x ≤ y then x :: y :: ys else y :: ins_7 x ys

def iSort_7 : List Nat → List Nat
  | [] => []
  | x :: xs => ins_7 x (iSort_7 xs)

def isSorted_7 : List Nat → Prop
  | [] => True
  | [_] => True
  | x :: y :: ys => x ≤ y ∧ isSorted_7 (y :: ys)

theorem ins_7_length (x : Nat) (xs : List Nat) :
    (ins_7 x xs).length = xs.length + 1 := by
  induction xs with
  | nil => rfl
  | cons y ys ih =>
    dsimp [ins_7]
    split <;> simp [ih]

theorem iSort_7_length (xs : List Nat) : (iSort_7 xs).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [iSort_7, ins_7_length, ih]

theorem ins_7_sorted (x : Nat) (xs : List Nat) (h : isSorted_7 xs) :
    isSorted_7 (ins_7 x xs) := by
  induction xs with
  | nil => trivial
  | cons y ys ih =>
    cases ys with
    | nil =>
      dsimp [ins_7]
      split
      · exact ⟨by assumption, trivial⟩
      · exact ⟨by omega, trivial⟩
    | cons z zs =>
      dsimp [ins_7]
      split
      · exact ⟨by assumption, h⟩
      · have hsorted := ih h.2
        dsimp [ins_7] at hsorted ⊢
        if hz : x ≤ z then
          simp [hz] at hsorted ⊢
          exact ⟨by omega, hsorted⟩
        else
          simp [hz] at hsorted ⊢
          exact ⟨h.1, hsorted⟩

theorem iSort_7_sorted (xs : List Nat) : isSorted_7 (iSort_7 xs) := by
  induction xs with
  | nil => trivial
  | cons x xs ih => exact ins_7_sorted x (iSort_7 xs) ih

#guard (iSort_7 [3, 12, 2, 11, 1, 10]).length == 6
