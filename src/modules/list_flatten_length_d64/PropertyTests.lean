namespace FlAtN.PropTests
structure FlattenPlan where
  outer : Nat
  inner : Nat
def flatten : List (List Nat) -> List Nat
  | [] => []
  | xs :: xss => xs ++ flatten xss
theorem append_law (a b : List (List Nat)) :
    flatten (a ++ b) = flatten a ++ flatten b := by
  induction a with
  | nil => rfl
  | cons xs rest ih => simp [flatten, ih, List.append_assoc]
theorem length_law (xss : List (List Nat)) :
    (flatten xss).length = (xss.map List.length).sum := by
  induction xss with
  | nil => rfl
  | cons xs rest ih => simp [flatten, ih, List.length_append]
theorem mem_law (x : Nat) (xss : List (List Nat)) :
    x ∈ flatten xss ↔ ∃ xs, xs ∈ xss ∧ x ∈ xs := by
  induction xss with
  | nil => simp [flatten]
  | cons xs rest ih => simp [flatten, ih, List.mem_append]
end FlAtN.PropTests
