/-! # sort_insertion_inv_18
Verified insertion sort orderedness and length preservation module #18.
-/
def ins_18 (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys => if x ≤ y then x :: y :: ys else y :: ins_18 x ys

def iSort_18 : List Nat → List Nat
  | [] => []
  | x :: xs => ins_18 x (iSort_18 xs)

def isSorted_18 : List Nat → Prop
  | [] => True
  | [_] => True
  | x :: y :: ys => x ≤ y ∧ isSorted_18 (y :: ys)

theorem ins_18_length (x : Nat) (xs : List Nat) :
    (ins_18 x xs).length = xs.length + 1 := by
  induction xs with
  | nil => rfl
  | cons y ys ih =>
    dsimp [ins_18]
    split <;> simp [ih]

theorem iSort_18_length (xs : List Nat) : (iSort_18 xs).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [iSort_18, ins_18_length, ih]

theorem ins_18_sorted (x : Nat) (xs : List Nat) (h : isSorted_18 xs) :
    isSorted_18 (ins_18 x xs) := by
  induction xs with
  | nil => trivial
  | cons y ys ih =>
    cases ys with
    | nil =>
      dsimp [ins_18]
      split
      · exact ⟨by assumption, trivial⟩
      · exact ⟨by omega, trivial⟩
    | cons z zs =>
      dsimp [ins_18]
      split
      · exact ⟨by assumption, h⟩
      · have hsorted := ih h.2
        dsimp [ins_18] at hsorted ⊢
        if hz : x ≤ z then
          simp [hz] at hsorted ⊢
          exact ⟨by omega, hsorted⟩
        else
          simp [hz] at hsorted ⊢
          exact ⟨h.1, hsorted⟩

theorem iSort_18_sorted (xs : List Nat) : isSorted_18 (iSort_18 xs) := by
  induction xs with
  | nil => trivial
  | cons x xs ih => exact ins_18_sorted x (iSort_18 xs) ih

#guard (iSort_18 [3, 4, 5, 6, 7, 8]).length == 6
