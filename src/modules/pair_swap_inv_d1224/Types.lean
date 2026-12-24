namespace PairSw24.Types
def pairSwap {α β : Type} (p : α × β) : β × α := (p.2, p.1)
def moduleSlug : String := "pair_swap_inv_d1224"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end PairSw24.Types
