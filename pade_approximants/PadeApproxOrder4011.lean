/-! # Pade approximant (order 4011)
Formal Lean 4 verification for `compute_pade_approx_4011` in rational approximation.
-/

/-- Linear recurrence model `x * 4011 + 4011` for Pade approximant order 4011. -/
def compute_pade_approx_4011 (x : Nat) : Nat :=
  x * 4011 + 4011

/-- Positivity for every natural input. -/
theorem compute_pade_approx_4011_pos (x : Nat) : compute_pade_approx_4011 x > 0 := by
  dsimp [compute_pade_approx_4011]
  omega

/-- Base value at zero equals `4011`. -/
theorem compute_pade_approx_4011_zero : compute_pade_approx_4011 0 = 4011 := by
  simp [compute_pade_approx_4011]

/-- Constant-step recurrence `compute_pade_approx_4011 (x + 1) = compute_pade_approx_4011 x + 4011`. -/
theorem compute_pade_approx_4011_succ (x : Nat) : compute_pade_approx_4011 (x + 1) = compute_pade_approx_4011 x + 4011 := by
  dsimp [compute_pade_approx_4011]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_4011_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_4011 x < compute_pade_approx_4011 y := by
  dsimp [compute_pade_approx_4011]
  omega

/-- Injectivity of `compute_pade_approx_4011` on `Nat`. -/
theorem compute_pade_approx_4011_injective {x y : Nat} (h : compute_pade_approx_4011 x = compute_pade_approx_4011 y) : x = y := by
  dsimp [compute_pade_approx_4011] at h
  omega

/-- Factorization `compute_pade_approx_4011 x = 4011 * (x + 1)`. -/
theorem compute_pade_approx_4011_factor (x : Nat) : compute_pade_approx_4011 x = 4011 * (x + 1) := by
  dsimp [compute_pade_approx_4011]
  omega

/-- Divisibility: `4011` divides every value of `compute_pade_approx_4011`. -/
theorem compute_pade_approx_4011_dvd (x : Nat) : 4011 ∣ compute_pade_approx_4011 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_4011]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_pade_approx_4011_diff (x k : Nat) : compute_pade_approx_4011 (x + k) - compute_pade_approx_4011 x = k * 4011 := by
  dsimp [compute_pade_approx_4011]
  omega

#guard compute_pade_approx_4011 0 == 4011
#guard compute_pade_approx_4011 1 == 8022
#guard compute_pade_approx_4011 2 == 12033
#eval compute_pade_approx_4011 2
