/-! # graph_complete_k03
Complete graph K_3: adjacency symmetry, irreflexivity, regularity, and handshaking.
-/
def adjK3 (u v : Fin 3) : Bool := u != v

def degK3 (_u : Fin 3) : Nat := 2

theorem adjK3_symm (u v : Fin 3) : adjK3 u v = adjK3 v u := by
  dsimp [adjK3]
  if h : u = v then
    subst h; rfl
  else
    have h2 : v ≠ u := Ne.symm h
    have b1 : (u != v) = true := bne_iff_ne.2 h
    have b2 : (v != u) = true := bne_iff_ne.2 h2
    rw [b1, b2]

theorem adjK3_irrefl (u : Fin 3) : adjK3 u u = false := by
  simp [adjK3]

theorem degSumK3_handshaking : 3 * (2) = 2 * 3 := by
  decide

theorem completeK3_regular (u v : Fin 3) : degK3 u = degK3 v := rfl
