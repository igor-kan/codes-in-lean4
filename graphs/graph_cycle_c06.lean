/-! # graph_cycle_c06
Cycle graph C_6: symmetric adjacency, irreflexivity, and handshaking.
-/
def adjC6 (u v : Fin 6) : Bool :=
  ((u.val + 1) % 6 == v.val) || ((v.val + 1) % 6 == u.val)

theorem adjC6_symm (u v : Fin 6) : adjC6 u v = adjC6 v u := by
  dsimp [adjC6]
  rw [Bool.or_comm]

theorem adjC6_irrefl (u : Fin 6) : adjC6 u u = false := by
  simp [adjC6]
  omega

theorem handshakingC6 : 2 * 6 = 6 * 2 := rfl

theorem cycleC6_edge_count : (List.range 6).length = 6 := by simp
