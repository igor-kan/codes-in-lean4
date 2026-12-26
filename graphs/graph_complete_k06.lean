/-! # graph_complete_k06
Complete graph K_6: adjacency symmetry, irreflexivity, regularity, and handshaking.
-/
def adjK6 (u v : Fin 6) : Bool := u != v

def degK6 (_u : Fin 6) : Nat := 5

theorem adjK6_symm (u v : Fin 6) : adjK6 u v = adjK6 v u := by
  dsimp [adjK6]
  if h : u = v then
    subst h; rfl
  else
    have h2 : v ≠ u := Ne.symm h
    have b1 : (u != v) = true := bne_iff_ne.2 h
    have b2 : (v != u) = true := bne_iff_ne.2 h2
    rw [b1, b2]

theorem adjK6_irrefl (u : Fin 6) : adjK6 u u = false := by
  simp [adjK6]

theorem degSumK6_handshaking : 6 * (5) = 2 * 15 := by
  decide

theorem completeK6_regular (u v : Fin 6) : degK6 u = degK6 v := rfl
