/-! # sort_insertion_inv_09
Verified insertion sort orderedness and length preservation module #9.
-/
def ins_9 (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys => if x ≤ y then x :: y :: ys else y :: ins_9 x ys

def iSort_9 : List Nat → List Nat
  | [] => []
  | x :: xs => ins_9 x (iSort_9 xs)

def isSorted_9 : List Nat → Prop
  | [] => True
  | [_] => True
  | x :: y :: ys => x ≤ y ∧ isSorted_9 (y :: ys)

theorem ins_9_length (x : Nat) (xs : List Nat) :
    (ins_9 x xs).length = xs.length + 1 := by
  induction xs with
  | nil => rfl
  | cons y ys ih =>
    dsimp [ins_9]
    split <;> simp [ih]

theorem iSort_9_length (xs : List Nat) : (iSort_9 xs).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [iSort_9, ins_9_length, ih]

theorem ins_9_sorted (x : Nat) (xs : List Nat) (h : isSorted_9 xs) :
    isSorted_9 (ins_9 x xs) := by
  induction xs with
  | nil => trivial
  | cons y ys ih =>
    cases ys with
    | nil =>
      dsimp [ins_9]
      split
      · exact ⟨by assumption, trivial⟩
      · exact ⟨by omega, trivial⟩
    | cons z zs =>
      dsimp [ins_9]
      split
      · exact ⟨by assumption, h⟩
      · have hsorted := ih h.2
        dsimp [ins_9] at hsorted ⊢
        if hz : x ≤ z then
          simp [hz] at hsorted ⊢
          exact ⟨by omega, hsorted⟩
        else
          simp [hz] at hsorted ⊢
          exact ⟨h.1, hsorted⟩

theorem iSort_9_sorted (xs : List Nat) : isSorted_9 (iSort_9 xs) := by
  induction xs with
  | nil => trivial
  | cons x xs ih => exact ins_9_sorted x (iSort_9 xs) ih

#guard (iSort_9 [3, 14, 6, 17, 9, 1]).length == 6
