/-! # bv64_xor_swap
Verified in-place XOR swap for BitVec 64.
-/
def xorSwap64 (a b : BitVec 64) : BitVec 64 × BitVec 64 :=
  let a1 := a ^^^ b
  let b1 := a1 ^^^ b
  let a2 := a1 ^^^ b1
  (a2, b1)

theorem xorSwap64_correct (a b : BitVec 64) : xorSwap64 a b = (b, a) := by
  dsimp [xorSwap64]
  apply Prod.ext
  · apply BitVec.eq_of_getLsbD_eq; intro i hi; simp; cases a.getLsbD i <;> cases b.getLsbD i <;> rfl
  · apply BitVec.eq_of_getLsbD_eq; intro i hi; simp
