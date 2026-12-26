/-! # graph_bipartite_k8_9
Complete bipartite graph K_{8,9} edge count and handshaking identity.
-/
def bipLeftDeg_8_9 : Nat := 9
def bipRightDeg_8_9 : Nat := 8
def bipEdges_8_9 : Nat := 72

theorem bip_8_9_handshaking :
    8 * bipLeftDeg_8_9 + 9 * bipRightDeg_8_9 = 2 * bipEdges_8_9 := by
  decide

theorem bip_8_9_no_self_loop (x : Fin 17) :
    ((x.val < 8 && x.val ≥ 8) || (x.val ≥ 8 && x.val < 8)) = false := by
  simp

theorem bip_8_9_sum_eq : 8 * 9 = 9 * 8 := Nat.mul_comm 8 9
