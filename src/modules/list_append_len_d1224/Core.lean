namespace ListApp24.Core
def myApp {α : Type} : List α -> List α -> List α
  | [], ys => ys
  | x :: xs, ys => x :: myApp xs ys
theorem myApp_nil_r {α : Type} (xs : List α) : myApp xs [] = xs := by
  induction xs with
  | nil => rfl
  | cons x tl ih => simp [myApp, ih]
theorem myApp_assoc {α : Type} (a b c : List α) :
    myApp (myApp a b) c = myApp a (myApp b c) := by
  induction a with
  | nil => rfl
  | cons x tl ih => simp [myApp, ih]
theorem myApp_length {α : Type} (xs ys : List α) :
    (myApp xs ys).length = xs.length + ys.length := by
  induction xs with
  | nil => simp [myApp]
  | cons x tl ih => simp [myApp, ih]; omega
end ListApp24.Core
