namespace ListFilt24.Types
def filt {α : Type} (p : α -> Bool) : List α -> List α
  | [] => []
  | x :: xs => if p x then x :: filt p xs else filt p xs
def moduleSlug : String := "list_filter_len_d1224"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end ListFilt24.Types
