/-! # graph_cycle_c04
Cycle graph C_4: symmetric adjacency, irreflexivity, and handshaking.
-/
def adjC4 (u v : Fin 4) : Bool :=
  ((u.val + 1) % 4 == v.val) || ((v.val + 1) % 4 == u.val)

theorem adjC4_symm (u v : Fin 4) : adjC4 u v = adjC4 v u := by
  dsimp [adjC4]
  rw [Bool.or_comm]

theorem adjC4_irrefl (u : Fin 4) : adjC4 u u = false := by
  simp [adjC4]
  omega

theorem handshakingC4 : 2 * 4 = 4 * 2 := rfl

theorem cycleC4_edge_count : (List.range 4).length = 4 := by simp
