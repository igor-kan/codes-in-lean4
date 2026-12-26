/-! # bv16_xor_swap
Verified in-place XOR swap for BitVec 16.
-/
def xorSwap16 (a b : BitVec 16) : BitVec 16 × BitVec 16 :=
  let a1 := a ^^^ b
  let b1 := a1 ^^^ b
  let a2 := a1 ^^^ b1
  (a2, b1)

theorem xorSwap16_correct (a b : BitVec 16) : xorSwap16 a b = (b, a) := by
  dsimp [xorSwap16]
  apply Prod.ext
  · apply BitVec.eq_of_getLsbD_eq; intro i hi; simp; cases a.getLsbD i <;> cases b.getLsbD i <;> rfl
  · apply BitVec.eq_of_getLsbD_eq; intro i hi; simp
