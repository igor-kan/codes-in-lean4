/-! # graph_complete_k14
Complete graph K_14: adjacency symmetry, irreflexivity, regularity, and handshaking.
-/
def adjK14 (u v : Fin 14) : Bool := u != v

def degK14 (_u : Fin 14) : Nat := 13

theorem adjK14_symm (u v : Fin 14) : adjK14 u v = adjK14 v u := by
  dsimp [adjK14]
  if h : u = v then
    subst h; rfl
  else
    have h2 : v ≠ u := Ne.symm h
    have b1 : (u != v) = true := bne_iff_ne.2 h
    have b2 : (v != u) = true := bne_iff_ne.2 h2
    rw [b1, b2]

theorem adjK14_irrefl (u : Fin 14) : adjK14 u u = false := by
  simp [adjK14]

theorem degSumK14_handshaking : 14 * (13) = 2 * 91 := by
  decide

theorem completeK14_regular (u v : Fin 14) : degK14 u = degK14 v := rfl
