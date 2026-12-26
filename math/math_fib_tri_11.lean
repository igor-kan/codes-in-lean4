/-! # math_fib_tri_11
Fibonacci, Lucas, and triangular number identities module #11.
-/
def tri_11 : Nat → Nat
  | 0 => 0
  | n + 1 => tri_11 n + (n + 1)

theorem gauss_sum_11 (n : Nat) : 2 * tri_11 n = n * (n + 1) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [tri_11, Nat.mul_add, ih]
    simp [Nat.mul_add, Nat.add_mul]
    omega

theorem tri_11_mono_step (n : Nat) : tri_11 n ≤ tri_11 (n + 1) := by
  simp [tri_11]
