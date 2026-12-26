/-! # sort_insertion_inv_25
Verified insertion sort orderedness and length preservation module #25.
-/
def ins_25 (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys => if x ≤ y then x :: y :: ys else y :: ins_25 x ys

def iSort_25 : List Nat → List Nat
  | [] => []
  | x :: xs => ins_25 x (iSort_25 xs)

def isSorted_25 : List Nat → Prop
  | [] => True
  | [_] => True
  | x :: y :: ys => x ≤ y ∧ isSorted_25 (y :: ys)

theorem ins_25_length (x : Nat) (xs : List Nat) :
    (ins_25 x xs).length = xs.length + 1 := by
  induction xs with
  | nil => rfl
  | cons y ys ih =>
    dsimp [ins_25]
    split <;> simp [ih]

theorem iSort_25_length (xs : List Nat) : (iSort_25 xs).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [iSort_25, ins_25_length, ih]

theorem ins_25_sorted (x : Nat) (xs : List Nat) (h : isSorted_25 xs) :
    isSorted_25 (ins_25 x xs) := by
  induction xs with
  | nil => trivial
  | cons y ys ih =>
    cases ys with
    | nil =>
      dsimp [ins_25]
      split
      · exact ⟨by assumption, trivial⟩
      · exact ⟨by omega, trivial⟩
    | cons z zs =>
      dsimp [ins_25]
      split
      · exact ⟨by assumption, h⟩
      · have hsorted := ih h.2
        dsimp [ins_25] at hsorted ⊢
        if hz : x ≤ z then
          simp [hz] at hsorted ⊢
          exact ⟨by omega, hsorted⟩
        else
          simp [hz] at hsorted ⊢
          exact ⟨h.1, hsorted⟩

theorem iSort_25_sorted (xs : List Nat) : isSorted_25 (iSort_25 xs) := by
  induction xs with
  | nil => trivial
  | cons x xs ih => exact ins_25_sorted x (iSort_25 xs) ih

#guard (iSort_25 [3, 11, 0, 8, 16, 5]).length == 6
