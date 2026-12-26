/-! # bv8_xor_swap
Verified in-place XOR swap for BitVec 8.
-/
def xorSwap8 (a b : BitVec 8) : BitVec 8 × BitVec 8 :=
  let a1 := a ^^^ b
  let b1 := a1 ^^^ b
  let a2 := a1 ^^^ b1
  (a2, b1)

theorem xorSwap8_correct (a b : BitVec 8) : xorSwap8 a b = (b, a) := by
  dsimp [xorSwap8]
  apply Prod.ext
  · apply BitVec.eq_of_getLsbD_eq; intro i hi; simp; cases a.getLsbD i <;> cases b.getLsbD i <;> rfl
  · apply BitVec.eq_of_getLsbD_eq; intro i hi; simp
