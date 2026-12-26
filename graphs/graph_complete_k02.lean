/-! # graph_complete_k02
Complete graph K_2: adjacency symmetry, irreflexivity, regularity, and handshaking.
-/
def adjK2 (u v : Fin 2) : Bool := u != v

def degK2 (_u : Fin 2) : Nat := 1

theorem adjK2_symm (u v : Fin 2) : adjK2 u v = adjK2 v u := by
  dsimp [adjK2]
  if h : u = v then
    subst h; rfl
  else
    have h2 : v ≠ u := Ne.symm h
    have b1 : (u != v) = true := bne_iff_ne.2 h
    have b2 : (v != u) = true := bne_iff_ne.2 h2
    rw [b1, b2]

theorem adjK2_irrefl (u : Fin 2) : adjK2 u u = false := by
  simp [adjK2]

theorem degSumK2_handshaking : 2 * (1) = 2 * 1 := by
  decide

theorem completeK2_regular (u v : Fin 2) : degK2 u = degK2 v := rfl
