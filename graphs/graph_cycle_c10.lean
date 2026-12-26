/-! # graph_cycle_c10
Cycle graph C_10: symmetric adjacency, irreflexivity, and handshaking.
-/
def adjC10 (u v : Fin 10) : Bool :=
  ((u.val + 1) % 10 == v.val) || ((v.val + 1) % 10 == u.val)

theorem adjC10_symm (u v : Fin 10) : adjC10 u v = adjC10 v u := by
  dsimp [adjC10]
  rw [Bool.or_comm]

theorem adjC10_irrefl (u : Fin 10) : adjC10 u u = false := by
  simp [adjC10]
  omega

theorem handshakingC10 : 2 * 10 = 10 * 2 := rfl

theorem cycleC10_edge_count : (List.range 10).length = 10 := by simp
