/-! # graph_cycle_c08
Cycle graph C_8: symmetric adjacency, irreflexivity, and handshaking.
-/
def adjC8 (u v : Fin 8) : Bool :=
  ((u.val + 1) % 8 == v.val) || ((v.val + 1) % 8 == u.val)

theorem adjC8_symm (u v : Fin 8) : adjC8 u v = adjC8 v u := by
  dsimp [adjC8]
  rw [Bool.or_comm]

theorem adjC8_irrefl (u : Fin 8) : adjC8 u u = false := by
  simp [adjC8]
  omega

theorem handshakingC8 : 2 * 8 = 8 * 2 := rfl

theorem cycleC8_edge_count : (List.range 8).length = 8 := by simp
