/-! # bv4_xor_swap
Verified in-place XOR swap for BitVec 4.
-/
def xorSwap4 (a b : BitVec 4) : BitVec 4 × BitVec 4 :=
  let a1 := a ^^^ b
  let b1 := a1 ^^^ b
  let a2 := a1 ^^^ b1
  (a2, b1)

theorem xorSwap4_correct (a b : BitVec 4) : xorSwap4 a b = (b, a) := by
  dsimp [xorSwap4]
  apply Prod.ext
  · apply BitVec.eq_of_getLsbD_eq; intro i hi; simp; cases a.getLsbD i <;> cases b.getLsbD i <;> rfl
  · apply BitVec.eq_of_getLsbD_eq; intro i hi; simp
