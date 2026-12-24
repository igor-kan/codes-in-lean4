namespace ListRep24.Types
def repList {α : Type} : Nat -> α -> List α
  | 0, _ => []
  | n + 1, x => x :: repList n x
def moduleSlug : String := "list_replicate_len_d1224"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end ListRep24.Types
