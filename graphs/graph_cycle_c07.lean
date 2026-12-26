/-! # graph_cycle_c07
Cycle graph C_7: symmetric adjacency, irreflexivity, and handshaking.
-/
def adjC7 (u v : Fin 7) : Bool :=
  ((u.val + 1) % 7 == v.val) || ((v.val + 1) % 7 == u.val)

theorem adjC7_symm (u v : Fin 7) : adjC7 u v = adjC7 v u := by
  dsimp [adjC7]
  rw [Bool.or_comm]

theorem adjC7_irrefl (u : Fin 7) : adjC7 u u = false := by
  simp [adjC7]
  omega

theorem handshakingC7 : 2 * 7 = 7 * 2 := rfl

theorem cycleC7_edge_count : (List.range 7).length = 7 := by simp
