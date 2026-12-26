/-! # graph_bipartite_k10_11
Complete bipartite graph K_{10,11} edge count and handshaking identity.
-/
def bipLeftDeg_10_11 : Nat := 11
def bipRightDeg_10_11 : Nat := 10
def bipEdges_10_11 : Nat := 110

theorem bip_10_11_handshaking :
    10 * bipLeftDeg_10_11 + 11 * bipRightDeg_10_11 = 2 * bipEdges_10_11 := by
  decide

theorem bip_10_11_no_self_loop (x : Fin 21) :
    ((x.val < 10 && x.val ≥ 10) || (x.val ≥ 10 && x.val < 10)) = false := by
  simp

theorem bip_10_11_sum_eq : 10 * 11 = 11 * 10 := Nat.mul_comm 10 11
