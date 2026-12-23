namespace TakeDrop.Types
def myTake {α : Type} : Nat -> List α -> List α
  | 0, _ => []
  | _, [] => []
  | n + 1, x :: xs => x :: myTake n xs
def moduleSlug : String := "list_take_drop_d1223"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end TakeDrop.Types
