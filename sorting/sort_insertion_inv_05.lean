/-! # sort_insertion_inv_05
Verified insertion sort orderedness and length preservation module #5.
-/
def ins_5 (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys => if x ≤ y then x :: y :: ys else y :: ins_5 x ys

def iSort_5 : List Nat → List Nat
  | [] => []
  | x :: xs => ins_5 x (iSort_5 xs)

def isSorted_5 : List Nat → Prop
  | [] => True
  | [_] => True
  | x :: y :: ys => x ≤ y ∧ isSorted_5 (y :: ys)

theorem ins_5_length (x : Nat) (xs : List Nat) :
    (ins_5 x xs).length = xs.length + 1 := by
  induction xs with
  | nil => rfl
  | cons y ys ih =>
    dsimp [ins_5]
    split <;> simp [ih]

theorem iSort_5_length (xs : List Nat) : (iSort_5 xs).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [iSort_5, ins_5_length, ih]

theorem ins_5_sorted (x : Nat) (xs : List Nat) (h : isSorted_5 xs) :
    isSorted_5 (ins_5 x xs) := by
  induction xs with
  | nil => trivial
  | cons y ys ih =>
    cases ys with
    | nil =>
      dsimp [ins_5]
      split
      · exact ⟨by assumption, trivial⟩
      · exact ⟨by omega, trivial⟩
    | cons z zs =>
      dsimp [ins_5]
      split
      · exact ⟨by assumption, h⟩
      · have hsorted := ih h.2
        dsimp [ins_5] at hsorted ⊢
        if hz : x ≤ z then
          simp [hz] at hsorted ⊢
          exact ⟨by omega, hsorted⟩
        else
          simp [hz] at hsorted ⊢
          exact ⟨h.1, hsorted⟩

theorem iSort_5_sorted (xs : List Nat) : isSorted_5 (iSort_5 xs) := by
  induction xs with
  | nil => trivial
  | cons x xs ih => exact ins_5_sorted x (iSort_5 xs) ih

#guard (iSort_5 [3, 10, 17, 5, 12, 0]).length == 6
