/-! # graph_bipartite_k7_8
Complete bipartite graph K_{7,8} edge count and handshaking identity.
-/
def bipLeftDeg_7_8 : Nat := 8
def bipRightDeg_7_8 : Nat := 7
def bipEdges_7_8 : Nat := 56

theorem bip_7_8_handshaking :
    7 * bipLeftDeg_7_8 + 8 * bipRightDeg_7_8 = 2 * bipEdges_7_8 := by
  decide

theorem bip_7_8_no_self_loop (x : Fin 15) :
    ((x.val < 7 && x.val ≥ 7) || (x.val ≥ 7 && x.val < 7)) = false := by
  simp

theorem bip_7_8_sum_eq : 7 * 8 = 8 * 7 := Nat.mul_comm 7 8
