/-! # sort_insertion_inv_01
Verified insertion sort orderedness and length preservation module #1.
-/
def ins_1 (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys => if x ≤ y then x :: y :: ys else y :: ins_1 x ys

def iSort_1 : List Nat → List Nat
  | [] => []
  | x :: xs => ins_1 x (iSort_1 xs)

def isSorted_1 : List Nat → Prop
  | [] => True
  | [_] => True
  | x :: y :: ys => x ≤ y ∧ isSorted_1 (y :: ys)

theorem ins_1_length (x : Nat) (xs : List Nat) :
    (ins_1 x xs).length = xs.length + 1 := by
  induction xs with
  | nil => rfl
  | cons y ys ih =>
    dsimp [ins_1]
    split <;> simp [ih]

theorem iSort_1_length (xs : List Nat) : (iSort_1 xs).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [iSort_1, ins_1_length, ih]

theorem ins_1_sorted (x : Nat) (xs : List Nat) (h : isSorted_1 xs) :
    isSorted_1 (ins_1 x xs) := by
  induction xs with
  | nil => trivial
  | cons y ys ih =>
    cases ys with
    | nil =>
      dsimp [ins_1]
      split
      · exact ⟨by assumption, trivial⟩
      · exact ⟨by omega, trivial⟩
    | cons z zs =>
      dsimp [ins_1]
      split
      · exact ⟨by assumption, h⟩
      · have hsorted := ih h.2
        dsimp [ins_1] at hsorted ⊢
        if hz : x ≤ z then
          simp [hz] at hsorted ⊢
          exact ⟨by omega, hsorted⟩
        else
          simp [hz] at hsorted ⊢
          exact ⟨h.1, hsorted⟩

theorem iSort_1_sorted (xs : List Nat) : isSorted_1 (iSort_1 xs) := by
  induction xs with
  | nil => trivial
  | cons x xs ih => exact ins_1_sorted x (iSort_1 xs) ih

#guard (iSort_1 [3, 6, 9, 12, 15, 18]).length == 6
