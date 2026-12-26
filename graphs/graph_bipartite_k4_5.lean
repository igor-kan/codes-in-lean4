/-! # graph_bipartite_k4_5
Complete bipartite graph K_{4,5} edge count and handshaking identity.
-/
def bipLeftDeg_4_5 : Nat := 5
def bipRightDeg_4_5 : Nat := 4
def bipEdges_4_5 : Nat := 20

theorem bip_4_5_handshaking :
    4 * bipLeftDeg_4_5 + 5 * bipRightDeg_4_5 = 2 * bipEdges_4_5 := by
  decide

theorem bip_4_5_no_self_loop (x : Fin 9) :
    ((x.val < 4 && x.val ≥ 4) || (x.val ≥ 4 && x.val < 4)) = false := by
  simp

theorem bip_4_5_sum_eq : 4 * 5 = 5 * 4 := Nat.mul_comm 4 5
