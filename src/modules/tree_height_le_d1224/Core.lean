namespace TreeHt24.Core
inductive BinT (α : Type) where
  | nil : BinT α
  | nd : α -> BinT α -> BinT α -> BinT α
def tCount {α : Type} : BinT α -> Nat
  | .nil => 0
  | .nd _ l r => 1 + tCount l + tCount r
def tHeight {α : Type} : BinT α -> Nat
  | .nil => 0
  | .nd _ l r => 1 + max (tHeight l) (tHeight r)
theorem tHeight_le_tCount {α : Type} (t : BinT α) : tHeight t <= tCount t := by
  induction t with
  | nil => exact Nat.le_refl 0
  | nd _ l r ihl ihr =>
      simp [tHeight, tCount]
      omega
end TreeHt24.Core
