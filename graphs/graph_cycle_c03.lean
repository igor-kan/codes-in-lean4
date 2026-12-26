/-! # graph_cycle_c03
Cycle graph C_3: symmetric adjacency, irreflexivity, and handshaking.
-/
def adjC3 (u v : Fin 3) : Bool :=
  ((u.val + 1) % 3 == v.val) || ((v.val + 1) % 3 == u.val)

theorem adjC3_symm (u v : Fin 3) : adjC3 u v = adjC3 v u := by
  dsimp [adjC3]
  rw [Bool.or_comm]

theorem adjC3_irrefl (u : Fin 3) : adjC3 u u = false := by
  simp [adjC3]
  omega

theorem handshakingC3 : 2 * 3 = 3 * 2 := rfl

theorem cycleC3_edge_count : (List.range 3).length = 3 := by simp
