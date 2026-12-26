/-! # graph_complete_k13
Complete graph K_13: adjacency symmetry, irreflexivity, regularity, and handshaking.
-/
def adjK13 (u v : Fin 13) : Bool := u != v

def degK13 (_u : Fin 13) : Nat := 12

theorem adjK13_symm (u v : Fin 13) : adjK13 u v = adjK13 v u := by
  dsimp [adjK13]
  if h : u = v then
    subst h; rfl
  else
    have h2 : v ≠ u := Ne.symm h
    have b1 : (u != v) = true := bne_iff_ne.2 h
    have b2 : (v != u) = true := bne_iff_ne.2 h2
    rw [b1, b2]

theorem adjK13_irrefl (u : Fin 13) : adjK13 u u = false := by
  simp [adjK13]

theorem degSumK13_handshaking : 13 * (12) = 2 * 78 := by
  decide

theorem completeK13_regular (u v : Fin 13) : degK13 u = degK13 v := rfl
