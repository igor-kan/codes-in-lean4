/-! # sort_insertion_inv_10
Verified insertion sort orderedness and length preservation module #10.
-/
def ins_10 (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys => if x ≤ y then x :: y :: ys else y :: ins_10 x ys

def iSort_10 : List Nat → List Nat
  | [] => []
  | x :: xs => ins_10 x (iSort_10 xs)

def isSorted_10 : List Nat → Prop
  | [] => True
  | [_] => True
  | x :: y :: ys => x ≤ y ∧ isSorted_10 (y :: ys)

theorem ins_10_length (x : Nat) (xs : List Nat) :
    (ins_10 x xs).length = xs.length + 1 := by
  induction xs with
  | nil => rfl
  | cons y ys ih =>
    dsimp [ins_10]
    split <;> simp [ih]

theorem iSort_10_length (xs : List Nat) : (iSort_10 xs).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [iSort_10, ins_10_length, ih]

theorem ins_10_sorted (x : Nat) (xs : List Nat) (h : isSorted_10 xs) :
    isSorted_10 (ins_10 x xs) := by
  induction xs with
  | nil => trivial
  | cons y ys ih =>
    cases ys with
    | nil =>
      dsimp [ins_10]
      split
      · exact ⟨by assumption, trivial⟩
      · exact ⟨by omega, trivial⟩
    | cons z zs =>
      dsimp [ins_10]
      split
      · exact ⟨by assumption, h⟩
      · have hsorted := ih h.2
        dsimp [ins_10] at hsorted ⊢
        if hz : x ≤ z then
          simp [hz] at hsorted ⊢
          exact ⟨by omega, hsorted⟩
        else
          simp [hz] at hsorted ⊢
          exact ⟨h.1, hsorted⟩

theorem iSort_10_sorted (xs : List Nat) : isSorted_10 (iSort_10 xs) := by
  induction xs with
  | nil => trivial
  | cons x xs ih => exact ins_10_sorted x (iSort_10 xs) ih

#guard (iSort_10 [3, 15, 8, 1, 13, 6]).length == 6
