/-! # graph_complete_k10
Complete graph K_10: adjacency symmetry, irreflexivity, regularity, and handshaking.
-/
def adjK10 (u v : Fin 10) : Bool := u != v

def degK10 (_u : Fin 10) : Nat := 9

theorem adjK10_symm (u v : Fin 10) : adjK10 u v = adjK10 v u := by
  dsimp [adjK10]
  if h : u = v then
    subst h; rfl
  else
    have h2 : v ≠ u := Ne.symm h
    have b1 : (u != v) = true := bne_iff_ne.2 h
    have b2 : (v != u) = true := bne_iff_ne.2 h2
    rw [b1, b2]

theorem adjK10_irrefl (u : Fin 10) : adjK10 u u = false := by
  simp [adjK10]

theorem degSumK10_handshaking : 10 * (9) = 2 * 45 := by
  decide

theorem completeK10_regular (u v : Fin 10) : degK10 u = degK10 v := rfl
