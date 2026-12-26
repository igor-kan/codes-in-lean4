/-! # graph_bipartite_k6_7
Complete bipartite graph K_{6,7} edge count and handshaking identity.
-/
def bipLeftDeg_6_7 : Nat := 7
def bipRightDeg_6_7 : Nat := 6
def bipEdges_6_7 : Nat := 42

theorem bip_6_7_handshaking :
    6 * bipLeftDeg_6_7 + 7 * bipRightDeg_6_7 = 2 * bipEdges_6_7 := by
  decide

theorem bip_6_7_no_self_loop (x : Fin 13) :
    ((x.val < 6 && x.val ≥ 6) || (x.val ≥ 6 && x.val < 6)) = false := by
  simp

theorem bip_6_7_sum_eq : 6 * 7 = 7 * 6 := Nat.mul_comm 6 7
