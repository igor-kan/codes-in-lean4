namespace ListApp24.Types
def myApp {α : Type} : List α -> List α -> List α
  | [], ys => ys
  | x :: xs, ys => x :: myApp xs ys
def moduleSlug : String := "list_append_len_d1224"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end ListApp24.Types
