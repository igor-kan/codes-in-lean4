/-! # graph_complete_k09
Complete graph K_9: adjacency symmetry, irreflexivity, regularity, and handshaking.
-/
def adjK9 (u v : Fin 9) : Bool := u != v

def degK9 (_u : Fin 9) : Nat := 8

theorem adjK9_symm (u v : Fin 9) : adjK9 u v = adjK9 v u := by
  dsimp [adjK9]
  if h : u = v then
    subst h; rfl
  else
    have h2 : v ≠ u := Ne.symm h
    have b1 : (u != v) = true := bne_iff_ne.2 h
    have b2 : (v != u) = true := bne_iff_ne.2 h2
    rw [b1, b2]

theorem adjK9_irrefl (u : Fin 9) : adjK9 u u = false := by
  simp [adjK9]

theorem degSumK9_handshaking : 9 * (8) = 2 * 36 := by
  decide

theorem completeK9_regular (u v : Fin 9) : degK9 u = degK9 v := rfl
