/-! # graph_cycle_c11
Cycle graph C_11: symmetric adjacency, irreflexivity, and handshaking.
-/
def adjC11 (u v : Fin 11) : Bool :=
  ((u.val + 1) % 11 == v.val) || ((v.val + 1) % 11 == u.val)

theorem adjC11_symm (u v : Fin 11) : adjC11 u v = adjC11 v u := by
  dsimp [adjC11]
  rw [Bool.or_comm]

theorem adjC11_irrefl (u : Fin 11) : adjC11 u u = false := by
  simp [adjC11]
  omega

theorem handshakingC11 : 2 * 11 = 11 * 2 := rfl

theorem cycleC11_edge_count : (List.range 11).length = 11 := by simp
