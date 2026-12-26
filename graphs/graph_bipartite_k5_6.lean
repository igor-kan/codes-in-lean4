/-! # graph_bipartite_k5_6
Complete bipartite graph K_{5,6} edge count and handshaking identity.
-/
def bipLeftDeg_5_6 : Nat := 6
def bipRightDeg_5_6 : Nat := 5
def bipEdges_5_6 : Nat := 30

theorem bip_5_6_handshaking :
    5 * bipLeftDeg_5_6 + 6 * bipRightDeg_5_6 = 2 * bipEdges_5_6 := by
  decide

theorem bip_5_6_no_self_loop (x : Fin 11) :
    ((x.val < 5 && x.val ≥ 5) || (x.val ≥ 5 && x.val < 5)) = false := by
  simp

theorem bip_5_6_sum_eq : 5 * 6 = 6 * 5 := Nat.mul_comm 5 6
