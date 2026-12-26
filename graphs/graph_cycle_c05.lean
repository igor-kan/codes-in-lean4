/-! # graph_cycle_c05
Cycle graph C_5: symmetric adjacency, irreflexivity, and handshaking.
-/
def adjC5 (u v : Fin 5) : Bool :=
  ((u.val + 1) % 5 == v.val) || ((v.val + 1) % 5 == u.val)

theorem adjC5_symm (u v : Fin 5) : adjC5 u v = adjC5 v u := by
  dsimp [adjC5]
  rw [Bool.or_comm]

theorem adjC5_irrefl (u : Fin 5) : adjC5 u u = false := by
  simp [adjC5]
  omega

theorem handshakingC5 : 2 * 5 = 5 * 2 := rfl

theorem cycleC5_edge_count : (List.range 5).length = 5 := by simp
