namespace ListRep24.Core
def repList {α : Type} : Nat -> α -> List α
  | 0, _ => []
  | n + 1, x => x :: repList n x
theorem repList_length {α : Type} (n : Nat) (x : α) :
    (repList n x).length = n := by
  induction n with
  | zero => rfl
  | succ k ih => simp [repList, ih]
theorem map_repList {α β : Type} (f : α -> β) (n : Nat) (x : α) :
    List.map f (repList n x) = repList n (f x) := by
  induction n with
  | zero => rfl
  | succ k ih => simp [repList, ih]
end ListRep24.Core
