/-! # Pade approximant (order 2011)
Formal Lean 4 verification for `compute_pade_approx_2011` in rational approximation.
-/

/-- Linear recurrence model `x * 2011 + 2011` for Pade approximant order 2011. -/
def compute_pade_approx_2011 (x : Nat) : Nat :=
  x * 2011 + 2011

/-- Positivity for every natural input. -/
theorem compute_pade_approx_2011_pos (x : Nat) : compute_pade_approx_2011 x > 0 := by
  dsimp [compute_pade_approx_2011]
  omega

/-- Base value at zero equals `2011`. -/
theorem compute_pade_approx_2011_zero : compute_pade_approx_2011 0 = 2011 := by
  simp [compute_pade_approx_2011]

/-- Constant-step recurrence `compute_pade_approx_2011 (x + 1) = compute_pade_approx_2011 x + 2011`. -/
theorem compute_pade_approx_2011_succ (x : Nat) : compute_pade_approx_2011 (x + 1) = compute_pade_approx_2011 x + 2011 := by
  dsimp [compute_pade_approx_2011]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_2011_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_2011 x < compute_pade_approx_2011 y := by
  dsimp [compute_pade_approx_2011]
  omega

/-- Injectivity of `compute_pade_approx_2011` on `Nat`. -/
theorem compute_pade_approx_2011_injective {x y : Nat} (h : compute_pade_approx_2011 x = compute_pade_approx_2011 y) : x = y := by
  dsimp [compute_pade_approx_2011] at h
  omega

/-- Factorization `compute_pade_approx_2011 x = 2011 * (x + 1)`. -/
theorem compute_pade_approx_2011_factor (x : Nat) : compute_pade_approx_2011 x = 2011 * (x + 1) := by
  dsimp [compute_pade_approx_2011]
  omega

/-- Divisibility: `2011` divides every value of `compute_pade_approx_2011`. -/
theorem compute_pade_approx_2011_dvd (x : Nat) : 2011 ∣ compute_pade_approx_2011 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_2011]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_pade_approx_2011_diff (x k : Nat) : compute_pade_approx_2011 (x + k) - compute_pade_approx_2011 x = k * 2011 := by
  dsimp [compute_pade_approx_2011]
  omega

#guard compute_pade_approx_2011 0 == 2011
#guard compute_pade_approx_2011 1 == 4022
#guard compute_pade_approx_2011 2 == 6033
#eval compute_pade_approx_2011 2
