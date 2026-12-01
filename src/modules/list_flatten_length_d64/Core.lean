namespace FlAtN.Core
structure FlattenPlan where
  outer : Nat
  inner : Nat
def flatten : List (List Nat) -> List Nat
  | [] => []
  | xs :: xss => xs ++ flatten xss
theorem flatten_append (a b : List (List Nat)) :
    flatten (a ++ b) = flatten a ++ flatten b := by
  induction a with
  | nil => rfl
  | cons xs rest ih => simp [flatten, ih, List.append_assoc]
theorem flatten_length (xss : List (List Nat)) :
    (flatten xss).length = (xss.map List.length).sum := by
  induction xss with
  | nil => rfl
  | cons xs rest ih => simp [flatten, ih, List.length_append]
theorem flatten_mem (x : Nat) (xss : List (List Nat)) :
    x ∈ flatten xss ↔ ∃ xs, xs ∈ xss ∧ x ∈ xs := by
  induction xss with
  | nil => simp [flatten]
  | cons xs rest ih => simp [flatten, ih, List.mem_append]
end FlAtN.Core
