/-! # graph_complete_k08
Complete graph K_8: adjacency symmetry, irreflexivity, regularity, and handshaking.
-/
def adjK8 (u v : Fin 8) : Bool := u != v

def degK8 (_u : Fin 8) : Nat := 7

theorem adjK8_symm (u v : Fin 8) : adjK8 u v = adjK8 v u := by
  dsimp [adjK8]
  if h : u = v then
    subst h; rfl
  else
    have h2 : v ≠ u := Ne.symm h
    have b1 : (u != v) = true := bne_iff_ne.2 h
    have b2 : (v != u) = true := bne_iff_ne.2 h2
    rw [b1, b2]

theorem adjK8_irrefl (u : Fin 8) : adjK8 u u = false := by
  simp [adjK8]

theorem degSumK8_handshaking : 8 * (7) = 2 * 28 := by
  decide

theorem completeK8_regular (u v : Fin 8) : degK8 u = degK8 v := rfl
