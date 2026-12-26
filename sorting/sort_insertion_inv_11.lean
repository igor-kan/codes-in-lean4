/-! # sort_insertion_inv_11
Verified insertion sort orderedness and length preservation module #11.
-/
def ins_11 (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys => if x ≤ y then x :: y :: ys else y :: ins_11 x ys

def iSort_11 : List Nat → List Nat
  | [] => []
  | x :: xs => ins_11 x (iSort_11 xs)

def isSorted_11 : List Nat → Prop
  | [] => True
  | [_] => True
  | x :: y :: ys => x ≤ y ∧ isSorted_11 (y :: ys)

theorem ins_11_length (x : Nat) (xs : List Nat) :
    (ins_11 x xs).length = xs.length + 1 := by
  induction xs with
  | nil => rfl
  | cons y ys ih =>
    dsimp [ins_11]
    split <;> simp [ih]

theorem iSort_11_length (xs : List Nat) : (iSort_11 xs).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [iSort_11, ins_11_length, ih]

theorem ins_11_sorted (x : Nat) (xs : List Nat) (h : isSorted_11 xs) :
    isSorted_11 (ins_11 x xs) := by
  induction xs with
  | nil => trivial
  | cons y ys ih =>
    cases ys with
    | nil =>
      dsimp [ins_11]
      split
      · exact ⟨by assumption, trivial⟩
      · exact ⟨by omega, trivial⟩
    | cons z zs =>
      dsimp [ins_11]
      split
      · exact ⟨by assumption, h⟩
      · have hsorted := ih h.2
        dsimp [ins_11] at hsorted ⊢
        if hz : x ≤ z then
          simp [hz] at hsorted ⊢
          exact ⟨by omega, hsorted⟩
        else
          simp [hz] at hsorted ⊢
          exact ⟨h.1, hsorted⟩

theorem iSort_11_sorted (xs : List Nat) : isSorted_11 (iSort_11 xs) := by
  induction xs with
  | nil => trivial
  | cons x xs ih => exact ins_11_sorted x (iSort_11 xs) ih

#guard (iSort_11 [3, 16, 10, 4, 17, 11]).length == 6
