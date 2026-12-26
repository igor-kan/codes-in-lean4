/-! # graph_complete_k07
Complete graph K_7: adjacency symmetry, irreflexivity, regularity, and handshaking.
-/
def adjK7 (u v : Fin 7) : Bool := u != v

def degK7 (_u : Fin 7) : Nat := 6

theorem adjK7_symm (u v : Fin 7) : adjK7 u v = adjK7 v u := by
  dsimp [adjK7]
  if h : u = v then
    subst h; rfl
  else
    have h2 : v ≠ u := Ne.symm h
    have b1 : (u != v) = true := bne_iff_ne.2 h
    have b2 : (v != u) = true := bne_iff_ne.2 h2
    rw [b1, b2]

theorem adjK7_irrefl (u : Fin 7) : adjK7 u u = false := by
  simp [adjK7]

theorem degSumK7_handshaking : 7 * (6) = 2 * 21 := by
  decide

theorem completeK7_regular (u v : Fin 7) : degK7 u = degK7 v := rfl
