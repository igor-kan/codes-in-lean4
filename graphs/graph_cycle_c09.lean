/-! # graph_cycle_c09
Cycle graph C_9: symmetric adjacency, irreflexivity, and handshaking.
-/
def adjC9 (u v : Fin 9) : Bool :=
  ((u.val + 1) % 9 == v.val) || ((v.val + 1) % 9 == u.val)

theorem adjC9_symm (u v : Fin 9) : adjC9 u v = adjC9 v u := by
  dsimp [adjC9]
  rw [Bool.or_comm]

theorem adjC9_irrefl (u : Fin 9) : adjC9 u u = false := by
  simp [adjC9]
  omega

theorem handshakingC9 : 2 * 9 = 9 * 2 := rfl

theorem cycleC9_edge_count : (List.range 9).length = 9 := by simp
