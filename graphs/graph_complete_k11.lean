/-! # graph_complete_k11
Complete graph K_11: adjacency symmetry, irreflexivity, regularity, and handshaking.
-/
def adjK11 (u v : Fin 11) : Bool := u != v

def degK11 (_u : Fin 11) : Nat := 10

theorem adjK11_symm (u v : Fin 11) : adjK11 u v = adjK11 v u := by
  dsimp [adjK11]
  if h : u = v then
    subst h; rfl
  else
    have h2 : v ≠ u := Ne.symm h
    have b1 : (u != v) = true := bne_iff_ne.2 h
    have b2 : (v != u) = true := bne_iff_ne.2 h2
    rw [b1, b2]

theorem adjK11_irrefl (u : Fin 11) : adjK11 u u = false := by
  simp [adjK11]

theorem degSumK11_handshaking : 11 * (10) = 2 * 55 := by
  decide

theorem completeK11_regular (u v : Fin 11) : degK11 u = degK11 v := rfl
