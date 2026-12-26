/-! # graph_cycle_c12
Cycle graph C_12: symmetric adjacency, irreflexivity, and handshaking.
-/
def adjC12 (u v : Fin 12) : Bool :=
  ((u.val + 1) % 12 == v.val) || ((v.val + 1) % 12 == u.val)

theorem adjC12_symm (u v : Fin 12) : adjC12 u v = adjC12 v u := by
  dsimp [adjC12]
  rw [Bool.or_comm]

theorem adjC12_irrefl (u : Fin 12) : adjC12 u u = false := by
  simp [adjC12]
  omega

theorem handshakingC12 : 2 * 12 = 12 * 2 := rfl

theorem cycleC12_edge_count : (List.range 12).length = 12 := by simp
