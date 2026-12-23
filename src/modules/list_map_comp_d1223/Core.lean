namespace ListFunc.Core
def myMap {α β : Type} (f : α -> β) : List α -> List β
  | [] => []
  | x :: xs => f x :: myMap f xs
theorem myMap_id {α : Type} (xs : List α) : myMap (fun x => x) xs = xs := by
  induction xs with
  | nil => rfl
  | cons x tl ih => simp [myMap, ih]
theorem myMap_comp {α β γ : Type} (f : β -> γ) (g : α -> β) (xs : List α) :
    myMap f (myMap g xs) = myMap (fun x => f (g x)) xs := by
  induction xs with
  | nil => rfl
  | cons x tl ih => simp [myMap, ih]
end ListFunc.Core
