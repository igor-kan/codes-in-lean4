/-! # sort_insertion_inv_24
Verified insertion sort orderedness and length preservation module #24.
-/
def ins_24 (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys => if x ≤ y then x :: y :: ys else y :: ins_24 x ys

def iSort_24 : List Nat → List Nat
  | [] => []
  | x :: xs => ins_24 x (iSort_24 xs)

def isSorted_24 : List Nat → Prop
  | [] => True
  | [_] => True
  | x :: y :: ys => x ≤ y ∧ isSorted_24 (y :: ys)

theorem ins_24_length (x : Nat) (xs : List Nat) :
    (ins_24 x xs).length = xs.length + 1 := by
  induction xs with
  | nil => rfl
  | cons y ys ih =>
    dsimp [ins_24]
    split <;> simp [ih]

theorem iSort_24_length (xs : List Nat) : (iSort_24 xs).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [iSort_24, ins_24_length, ih]

theorem ins_24_sorted (x : Nat) (xs : List Nat) (h : isSorted_24 xs) :
    isSorted_24 (ins_24 x xs) := by
  induction xs with
  | nil => trivial
  | cons y ys ih =>
    cases ys with
    | nil =>
      dsimp [ins_24]
      split
      · exact ⟨by assumption, trivial⟩
      · exact ⟨by omega, trivial⟩
    | cons z zs =>
      dsimp [ins_24]
      split
      · exact ⟨by assumption, h⟩
      · have hsorted := ih h.2
        dsimp [ins_24] at hsorted ⊢
        if hz : x ≤ z then
          simp [hz] at hsorted ⊢
          exact ⟨by omega, hsorted⟩
        else
          simp [hz] at hsorted ⊢
          exact ⟨h.1, hsorted⟩

theorem iSort_24_sorted (xs : List Nat) : isSorted_24 (iSort_24 xs) := by
  induction xs with
  | nil => trivial
  | cons x xs ih => exact ins_24_sorted x (iSort_24 xs) ih

#guard (iSort_24 [3, 10, 17, 5, 12, 0]).length == 6
