/-! # graph_bipartite_k2_3
Complete bipartite graph K_{2,3} edge count and handshaking identity.
-/
def bipLeftDeg_2_3 : Nat := 3
def bipRightDeg_2_3 : Nat := 2
def bipEdges_2_3 : Nat := 6

theorem bip_2_3_handshaking :
    2 * bipLeftDeg_2_3 + 3 * bipRightDeg_2_3 = 2 * bipEdges_2_3 := by
  decide

theorem bip_2_3_no_self_loop (x : Fin 5) :
    ((x.val < 2 && x.val ≥ 2) || (x.val ≥ 2 && x.val < 2)) = false := by
  simp

theorem bip_2_3_sum_eq : 2 * 3 = 3 * 2 := Nat.mul_comm 2 3
