/-! # sort_insertion_inv_04
Verified insertion sort orderedness and length preservation module #4.
-/
def ins_4 (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys => if x ≤ y then x :: y :: ys else y :: ins_4 x ys

def iSort_4 : List Nat → List Nat
  | [] => []
  | x :: xs => ins_4 x (iSort_4 xs)

def isSorted_4 : List Nat → Prop
  | [] => True
  | [_] => True
  | x :: y :: ys => x ≤ y ∧ isSorted_4 (y :: ys)

theorem ins_4_length (x : Nat) (xs : List Nat) :
    (ins_4 x xs).length = xs.length + 1 := by
  induction xs with
  | nil => rfl
  | cons y ys ih =>
    dsimp [ins_4]
    split <;> simp [ih]

theorem iSort_4_length (xs : List Nat) : (iSort_4 xs).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [iSort_4, ins_4_length, ih]

theorem ins_4_sorted (x : Nat) (xs : List Nat) (h : isSorted_4 xs) :
    isSorted_4 (ins_4 x xs) := by
  induction xs with
  | nil => trivial
  | cons y ys ih =>
    cases ys with
    | nil =>
      dsimp [ins_4]
      split
      · exact ⟨by assumption, trivial⟩
      · exact ⟨by omega, trivial⟩
    | cons z zs =>
      dsimp [ins_4]
      split
      · exact ⟨by assumption, h⟩
      · have hsorted := ih h.2
        dsimp [ins_4] at hsorted ⊢
        if hz : x ≤ z then
          simp [hz] at hsorted ⊢
          exact ⟨by omega, hsorted⟩
        else
          simp [hz] at hsorted ⊢
          exact ⟨h.1, hsorted⟩

theorem iSort_4_sorted (xs : List Nat) : isSorted_4 (iSort_4 xs) := by
  induction xs with
  | nil => trivial
  | cons x xs ih => exact ins_4_sorted x (iSort_4 xs) ih

#guard (iSort_4 [3, 9, 15, 2, 8, 14]).length == 6
