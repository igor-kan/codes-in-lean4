/-! # graph_bipartite_k11_12
Complete bipartite graph K_{11,12} edge count and handshaking identity.
-/
def bipLeftDeg_11_12 : Nat := 12
def bipRightDeg_11_12 : Nat := 11
def bipEdges_11_12 : Nat := 132

theorem bip_11_12_handshaking :
    11 * bipLeftDeg_11_12 + 12 * bipRightDeg_11_12 = 2 * bipEdges_11_12 := by
  decide

theorem bip_11_12_no_self_loop (x : Fin 23) :
    ((x.val < 11 && x.val ≥ 11) || (x.val ≥ 11 && x.val < 11)) = false := by
  simp

theorem bip_11_12_sum_eq : 11 * 12 = 12 * 11 := Nat.mul_comm 11 12
