/-! # graph_bipartite_k3_4
Complete bipartite graph K_{3,4} edge count and handshaking identity.
-/
def bipLeftDeg_3_4 : Nat := 4
def bipRightDeg_3_4 : Nat := 3
def bipEdges_3_4 : Nat := 12

theorem bip_3_4_handshaking :
    3 * bipLeftDeg_3_4 + 4 * bipRightDeg_3_4 = 2 * bipEdges_3_4 := by
  decide

theorem bip_3_4_no_self_loop (x : Fin 7) :
    ((x.val < 3 && x.val ≥ 3) || (x.val ≥ 3 && x.val < 3)) = false := by
  simp

theorem bip_3_4_sum_eq : 3 * 4 = 4 * 3 := Nat.mul_comm 3 4
