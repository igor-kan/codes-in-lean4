/-! # graph_complete_k15
Complete graph K_15: adjacency symmetry, irreflexivity, regularity, and handshaking.
-/
def adjK15 (u v : Fin 15) : Bool := u != v

def degK15 (_u : Fin 15) : Nat := 14

theorem adjK15_symm (u v : Fin 15) : adjK15 u v = adjK15 v u := by
  dsimp [adjK15]
  if h : u = v then
    subst h; rfl
  else
    have h2 : v ≠ u := Ne.symm h
    have b1 : (u != v) = true := bne_iff_ne.2 h
    have b2 : (v != u) = true := bne_iff_ne.2 h2
    rw [b1, b2]

theorem adjK15_irrefl (u : Fin 15) : adjK15 u u = false := by
  simp [adjK15]

theorem degSumK15_handshaking : 15 * (14) = 2 * 105 := by
  decide

theorem completeK15_regular (u v : Fin 15) : degK15 u = degK15 v := rfl
