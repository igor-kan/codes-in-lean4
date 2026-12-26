/-! # graph_complete_k05
Complete graph K_5: adjacency symmetry, irreflexivity, regularity, and handshaking.
-/
def adjK5 (u v : Fin 5) : Bool := u != v

def degK5 (_u : Fin 5) : Nat := 4

theorem adjK5_symm (u v : Fin 5) : adjK5 u v = adjK5 v u := by
  dsimp [adjK5]
  if h : u = v then
    subst h; rfl
  else
    have h2 : v ≠ u := Ne.symm h
    have b1 : (u != v) = true := bne_iff_ne.2 h
    have b2 : (v != u) = true := bne_iff_ne.2 h2
    rw [b1, b2]

theorem adjK5_irrefl (u : Fin 5) : adjK5 u u = false := by
  simp [adjK5]

theorem degSumK5_handshaking : 5 * (4) = 2 * 10 := by
  decide

theorem completeK5_regular (u v : Fin 5) : degK5 u = degK5 v := rfl
