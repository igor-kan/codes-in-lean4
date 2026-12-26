/-! # sort_insertion_inv_02
Verified insertion sort orderedness and length preservation module #2.
-/
def ins_2 (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys => if x ≤ y then x :: y :: ys else y :: ins_2 x ys

def iSort_2 : List Nat → List Nat
  | [] => []
  | x :: xs => ins_2 x (iSort_2 xs)

def isSorted_2 : List Nat → Prop
  | [] => True
  | [_] => True
  | x :: y :: ys => x ≤ y ∧ isSorted_2 (y :: ys)

theorem ins_2_length (x : Nat) (xs : List Nat) :
    (ins_2 x xs).length = xs.length + 1 := by
  induction xs with
  | nil => rfl
  | cons y ys ih =>
    dsimp [ins_2]
    split <;> simp [ih]

theorem iSort_2_length (xs : List Nat) : (iSort_2 xs).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [iSort_2, ins_2_length, ih]

theorem ins_2_sorted (x : Nat) (xs : List Nat) (h : isSorted_2 xs) :
    isSorted_2 (ins_2 x xs) := by
  induction xs with
  | nil => trivial
  | cons y ys ih =>
    cases ys with
    | nil =>
      dsimp [ins_2]
      split
      · exact ⟨by assumption, trivial⟩
      · exact ⟨by omega, trivial⟩
    | cons z zs =>
      dsimp [ins_2]
      split
      · exact ⟨by assumption, h⟩
      · have hsorted := ih h.2
        dsimp [ins_2] at hsorted ⊢
        if hz : x ≤ z then
          simp [hz] at hsorted ⊢
          exact ⟨by omega, hsorted⟩
        else
          simp [hz] at hsorted ⊢
          exact ⟨h.1, hsorted⟩

theorem iSort_2_sorted (xs : List Nat) : isSorted_2 (iSort_2 xs) := by
  induction xs with
  | nil => trivial
  | cons x xs ih => exact ins_2_sorted x (iSort_2 xs) ih

#guard (iSort_2 [3, 7, 11, 15, 0, 4]).length == 6
