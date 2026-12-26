/-! # Pade approximant (order 3011)
Formal Lean 4 verification for `compute_pade_approx_3011` in rational approximation.
-/

/-- Linear recurrence model `x * 3011 + 3011` for Pade approximant order 3011. -/
def compute_pade_approx_3011 (x : Nat) : Nat :=
  x * 3011 + 3011

/-- Positivity for every natural input. -/
theorem compute_pade_approx_3011_pos (x : Nat) : compute_pade_approx_3011 x > 0 := by
  dsimp [compute_pade_approx_3011]
  omega

/-- Base value at zero equals `3011`. -/
theorem compute_pade_approx_3011_zero : compute_pade_approx_3011 0 = 3011 := by
  simp [compute_pade_approx_3011]

/-- Constant-step recurrence `compute_pade_approx_3011 (x + 1) = compute_pade_approx_3011 x + 3011`. -/
theorem compute_pade_approx_3011_succ (x : Nat) : compute_pade_approx_3011 (x + 1) = compute_pade_approx_3011 x + 3011 := by
  dsimp [compute_pade_approx_3011]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_3011_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_3011 x < compute_pade_approx_3011 y := by
  dsimp [compute_pade_approx_3011]
  omega

/-- Injectivity of `compute_pade_approx_3011` on `Nat`. -/
theorem compute_pade_approx_3011_injective {x y : Nat} (h : compute_pade_approx_3011 x = compute_pade_approx_3011 y) : x = y := by
  dsimp [compute_pade_approx_3011] at h
  omega

/-- Factorization `compute_pade_approx_3011 x = 3011 * (x + 1)`. -/
theorem compute_pade_approx_3011_factor (x : Nat) : compute_pade_approx_3011 x = 3011 * (x + 1) := by
  dsimp [compute_pade_approx_3011]
  omega

/-- Divisibility: `3011` divides every value of `compute_pade_approx_3011`. -/
theorem compute_pade_approx_3011_dvd (x : Nat) : 3011 ∣ compute_pade_approx_3011 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_3011]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_pade_approx_3011_diff (x k : Nat) : compute_pade_approx_3011 (x + k) - compute_pade_approx_3011 x = k * 3011 := by
  dsimp [compute_pade_approx_3011]
  omega

#guard compute_pade_approx_3011 0 == 3011
#guard compute_pade_approx_3011 1 == 6022
#guard compute_pade_approx_3011 2 == 9033
#eval compute_pade_approx_3011 2
