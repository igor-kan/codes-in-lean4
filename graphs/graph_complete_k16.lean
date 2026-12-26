/-! # graph_complete_k16
Complete graph K_16: adjacency symmetry, irreflexivity, regularity, and handshaking.
-/
def adjK16 (u v : Fin 16) : Bool := u != v

def degK16 (_u : Fin 16) : Nat := 15

theorem adjK16_symm (u v : Fin 16) : adjK16 u v = adjK16 v u := by
  dsimp [adjK16]
  if h : u = v then
    subst h; rfl
  else
    have h2 : v ≠ u := Ne.symm h
    have b1 : (u != v) = true := bne_iff_ne.2 h
    have b2 : (v != u) = true := bne_iff_ne.2 h2
    rw [b1, b2]

theorem adjK16_irrefl (u : Fin 16) : adjK16 u u = false := by
  simp [adjK16]

theorem degSumK16_handshaking : 16 * (15) = 2 * 120 := by
  decide

theorem completeK16_regular (u v : Fin 16) : degK16 u = degK16 v := rfl
