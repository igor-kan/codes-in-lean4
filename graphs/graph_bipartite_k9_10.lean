/-! # graph_bipartite_k9_10
Complete bipartite graph K_{9,10} edge count and handshaking identity.
-/
def bipLeftDeg_9_10 : Nat := 10
def bipRightDeg_9_10 : Nat := 9
def bipEdges_9_10 : Nat := 90

theorem bip_9_10_handshaking :
    9 * bipLeftDeg_9_10 + 10 * bipRightDeg_9_10 = 2 * bipEdges_9_10 := by
  decide

theorem bip_9_10_no_self_loop (x : Fin 19) :
    ((x.val < 9 && x.val ≥ 9) || (x.val ≥ 9 && x.val < 9)) = false := by
  simp

theorem bip_9_10_sum_eq : 9 * 10 = 10 * 9 := Nat.mul_comm 9 10
