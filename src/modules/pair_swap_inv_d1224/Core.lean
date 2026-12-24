namespace PairSw24.Core
def pairSwap {α β : Type} (p : α × β) : β × α := (p.2, p.1)
theorem pairSwap_inv {α β : Type} (p : α × β) : pairSwap (pairSwap p) = p := rfl
theorem pairSwap_fst {α β : Type} (p : α × β) : (pairSwap p).1 = p.2 := rfl
theorem pairSwap_snd {α β : Type} (p : α × β) : (pairSwap p).2 = p.1 := rfl
end PairSw24.Core
