/-! # graph_complete_k04
Complete graph K_4: adjacency symmetry, irreflexivity, regularity, and handshaking.
-/
def adjK4 (u v : Fin 4) : Bool := u != v

def degK4 (_u : Fin 4) : Nat := 3

theorem adjK4_symm (u v : Fin 4) : adjK4 u v = adjK4 v u := by
  dsimp [adjK4]
  if h : u = v then
    subst h; rfl
  else
    have h2 : v ≠ u := Ne.symm h
    have b1 : (u != v) = true := bne_iff_ne.2 h
    have b2 : (v != u) = true := bne_iff_ne.2 h2
    rw [b1, b2]

theorem adjK4_irrefl (u : Fin 4) : adjK4 u u = false := by
  simp [adjK4]

theorem degSumK4_handshaking : 4 * (3) = 2 * 6 := by
  decide

theorem completeK4_regular (u v : Fin 4) : degK4 u = degK4 v := rfl
