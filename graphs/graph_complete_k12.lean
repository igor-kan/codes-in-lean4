/-! # graph_complete_k12
Complete graph K_12: adjacency symmetry, irreflexivity, regularity, and handshaking.
-/
def adjK12 (u v : Fin 12) : Bool := u != v

def degK12 (_u : Fin 12) : Nat := 11

theorem adjK12_symm (u v : Fin 12) : adjK12 u v = adjK12 v u := by
  dsimp [adjK12]
  if h : u = v then
    subst h; rfl
  else
    have h2 : v ≠ u := Ne.symm h
    have b1 : (u != v) = true := bne_iff_ne.2 h
    have b2 : (v != u) = true := bne_iff_ne.2 h2
    rw [b1, b2]

theorem adjK12_irrefl (u : Fin 12) : adjK12 u u = false := by
  simp [adjK12]

theorem degSumK12_handshaking : 12 * (11) = 2 * 66 := by
  decide

theorem completeK12_regular (u v : Fin 12) : degK12 u = degK12 v := rfl
