/-! # sort_insertion_inv_17
Verified insertion sort orderedness and length preservation module #17.
-/
def ins_17 (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys => if x ≤ y then x :: y :: ys else y :: ins_17 x ys

def iSort_17 : List Nat → List Nat
  | [] => []
  | x :: xs => ins_17 x (iSort_17 xs)

def isSorted_17 : List Nat → Prop
  | [] => True
  | [_] => True
  | x :: y :: ys => x ≤ y ∧ isSorted_17 (y :: ys)

theorem ins_17_length (x : Nat) (xs : List Nat) :
    (ins_17 x xs).length = xs.length + 1 := by
  induction xs with
  | nil => rfl
  | cons y ys ih =>
    dsimp [ins_17]
    split <;> simp [ih]

theorem iSort_17_length (xs : List Nat) : (iSort_17 xs).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [iSort_17, ins_17_length, ih]

theorem ins_17_sorted (x : Nat) (xs : List Nat) (h : isSorted_17 xs) :
    isSorted_17 (ins_17 x xs) := by
  induction xs with
  | nil => trivial
  | cons y ys ih =>
    cases ys with
    | nil =>
      dsimp [ins_17]
      split
      · exact ⟨by assumption, trivial⟩
      · exact ⟨by omega, trivial⟩
    | cons z zs =>
      dsimp [ins_17]
      split
      · exact ⟨by assumption, h⟩
      · have hsorted := ih h.2
        dsimp [ins_17] at hsorted ⊢
        if hz : x ≤ z then
          simp [hz] at hsorted ⊢
          exact ⟨by omega, hsorted⟩
        else
          simp [hz] at hsorted ⊢
          exact ⟨h.1, hsorted⟩

theorem iSort_17_sorted (xs : List Nat) : isSorted_17 (iSort_17 xs) := by
  induction xs with
  | nil => trivial
  | cons x xs ih => exact ins_17_sorted x (iSort_17 xs) ih

#guard (iSort_17 [3, 3, 3, 3, 3, 3]).length == 6
