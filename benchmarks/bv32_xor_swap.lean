/-! # bv32_xor_swap
Verified in-place XOR swap for BitVec 32.
-/
def xorSwap32 (a b : BitVec 32) : BitVec 32 × BitVec 32 :=
  let a1 := a ^^^ b
  let b1 := a1 ^^^ b
  let a2 := a1 ^^^ b1
  (a2, b1)

theorem xorSwap32_correct (a b : BitVec 32) : xorSwap32 a b = (b, a) := by
  dsimp [xorSwap32]
  apply Prod.ext
  · apply BitVec.eq_of_getLsbD_eq; intro i hi; simp; cases a.getLsbD i <;> cases b.getLsbD i <;> rfl
  · apply BitVec.eq_of_getLsbD_eq; intro i hi; simp
