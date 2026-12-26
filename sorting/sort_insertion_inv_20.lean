/-! # sort_insertion_inv_20
Verified insertion sort orderedness and length preservation module #20.
-/
def ins_20 (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys => if x ≤ y then x :: y :: ys else y :: ins_20 x ys

def iSort_20 : List Nat → List Nat
  | [] => []
  | x :: xs => ins_20 x (iSort_20 xs)

def isSorted_20 : List Nat → Prop
  | [] => True
  | [_] => True
  | x :: y :: ys => x ≤ y ∧ isSorted_20 (y :: ys)

theorem ins_20_length (x : Nat) (xs : List Nat) :
    (ins_20 x xs).length = xs.length + 1 := by
  induction xs with
  | nil => rfl
  | cons y ys ih =>
    dsimp [ins_20]
    split <;> simp [ih]

theorem iSort_20_length (xs : List Nat) : (iSort_20 xs).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [iSort_20, ins_20_length, ih]

theorem ins_20_sorted (x : Nat) (xs : List Nat) (h : isSorted_20 xs) :
    isSorted_20 (ins_20 x xs) := by
  induction xs with
  | nil => trivial
  | cons y ys ih =>
    cases ys with
    | nil =>
      dsimp [ins_20]
      split
      · exact ⟨by assumption, trivial⟩
      · exact ⟨by omega, trivial⟩
    | cons z zs =>
      dsimp [ins_20]
      split
      · exact ⟨by assumption, h⟩
      · have hsorted := ih h.2
        dsimp [ins_20] at hsorted ⊢
        if hz : x ≤ z then
          simp [hz] at hsorted ⊢
          exact ⟨by omega, hsorted⟩
        else
          simp [hz] at hsorted ⊢
          exact ⟨h.1, hsorted⟩

theorem iSort_20_sorted (xs : List Nat) : isSorted_20 (iSort_20 xs) := by
  induction xs with
  | nil => trivial
  | cons x xs ih => exact ins_20_sorted x (iSort_20 xs) ih

#guard (iSort_20 [3, 6, 9, 12, 15, 18]).length == 6
