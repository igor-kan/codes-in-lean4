/-! # sort_insertion_inv_19
Verified insertion sort orderedness and length preservation module #19.
-/
def ins_19 (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys => if x ≤ y then x :: y :: ys else y :: ins_19 x ys

def iSort_19 : List Nat → List Nat
  | [] => []
  | x :: xs => ins_19 x (iSort_19 xs)

def isSorted_19 : List Nat → Prop
  | [] => True
  | [_] => True
  | x :: y :: ys => x ≤ y ∧ isSorted_19 (y :: ys)

theorem ins_19_length (x : Nat) (xs : List Nat) :
    (ins_19 x xs).length = xs.length + 1 := by
  induction xs with
  | nil => rfl
  | cons y ys ih =>
    dsimp [ins_19]
    split <;> simp [ih]

theorem iSort_19_length (xs : List Nat) : (iSort_19 xs).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [iSort_19, ins_19_length, ih]

theorem ins_19_sorted (x : Nat) (xs : List Nat) (h : isSorted_19 xs) :
    isSorted_19 (ins_19 x xs) := by
  induction xs with
  | nil => trivial
  | cons y ys ih =>
    cases ys with
    | nil =>
      dsimp [ins_19]
      split
      · exact ⟨by assumption, trivial⟩
      · exact ⟨by omega, trivial⟩
    | cons z zs =>
      dsimp [ins_19]
      split
      · exact ⟨by assumption, h⟩
      · have hsorted := ih h.2
        dsimp [ins_19] at hsorted ⊢
        if hz : x ≤ z then
          simp [hz] at hsorted ⊢
          exact ⟨by omega, hsorted⟩
        else
          simp [hz] at hsorted ⊢
          exact ⟨h.1, hsorted⟩

theorem iSort_19_sorted (xs : List Nat) : isSorted_19 (iSort_19 xs) := by
  induction xs with
  | nil => trivial
  | cons x xs ih => exact ins_19_sorted x (iSort_19 xs) ih

#guard (iSort_19 [3, 5, 7, 9, 11, 13]).length == 6
