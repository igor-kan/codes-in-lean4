namespace ListFunc.Types
def myMap {α β : Type} (f : α -> β) : List α -> List β
  | [] => []
  | x :: xs => f x :: myMap f xs
def moduleSlug : String := "list_map_comp_d1223"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end ListFunc.Types
