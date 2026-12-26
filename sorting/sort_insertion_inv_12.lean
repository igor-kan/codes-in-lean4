/-! # sort_insertion_inv_12
Verified insertion sort orderedness and length preservation module #12.
-/
def ins_12 (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys => if x ≤ y then x :: y :: ys else y :: ins_12 x ys

def iSort_12 : List Nat → List Nat
  | [] => []
  | x :: xs => ins_12 x (iSort_12 xs)

def isSorted_12 : List Nat → Prop
  | [] => True
  | [_] => True
  | x :: y :: ys => x ≤ y ∧ isSorted_12 (y :: ys)

theorem ins_12_length (x : Nat) (xs : List Nat) :
    (ins_12 x xs).length = xs.length + 1 := by
  induction xs with
  | nil => rfl
  | cons y ys ih =>
    dsimp [ins_12]
    split <;> simp [ih]

theorem iSort_12_length (xs : List Nat) : (iSort_12 xs).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [iSort_12, ins_12_length, ih]

theorem ins_12_sorted (x : Nat) (xs : List Nat) (h : isSorted_12 xs) :
    isSorted_12 (ins_12 x xs) := by
  induction xs with
  | nil => trivial
  | cons y ys ih =>
    cases ys with
    | nil =>
      dsimp [ins_12]
      split
      · exact ⟨by assumption, trivial⟩
      · exact ⟨by omega, trivial⟩
    | cons z zs =>
      dsimp [ins_12]
      split
      · exact ⟨by assumption, h⟩
      · have hsorted := ih h.2
        dsimp [ins_12] at hsorted ⊢
        if hz : x ≤ z then
          simp [hz] at hsorted ⊢
          exact ⟨by omega, hsorted⟩
        else
          simp [hz] at hsorted ⊢
          exact ⟨h.1, hsorted⟩

theorem iSort_12_sorted (xs : List Nat) : isSorted_12 (iSort_12 xs) := by
  induction xs with
  | nil => trivial
  | cons x xs ih => exact ins_12_sorted x (iSort_12 xs) ih

#guard (iSort_12 [3, 17, 12, 7, 2, 16]).length == 6
