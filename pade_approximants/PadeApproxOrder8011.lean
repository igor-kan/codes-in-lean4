/-! # Pade approximant (order 8011)
Formal Lean 4 verification for `compute_pade_approx_8011` in rational approximation.
-/

/-- Linear recurrence model `x * 8011 + 8011` for Pade approximant order 8011. -/
def compute_pade_approx_8011 (x : Nat) : Nat :=
  x * 8011 + 8011

/-- Positivity for every natural input. -/
theorem compute_pade_approx_8011_pos (x : Nat) : compute_pade_approx_8011 x > 0 := by
  dsimp [compute_pade_approx_8011]
  omega

/-- Base value at zero equals `8011`. -/
theorem compute_pade_approx_8011_zero : compute_pade_approx_8011 0 = 8011 := by
  simp [compute_pade_approx_8011]

/-- Constant-step recurrence `compute_pade_approx_8011 (x + 1) = compute_pade_approx_8011 x + 8011`. -/
theorem compute_pade_approx_8011_succ (x : Nat) : compute_pade_approx_8011 (x + 1) = compute_pade_approx_8011 x + 8011 := by
  dsimp [compute_pade_approx_8011]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_8011_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_8011 x < compute_pade_approx_8011 y := by
  dsimp [compute_pade_approx_8011]
  omega

/-- Injectivity of `compute_pade_approx_8011` on `Nat`. -/
theorem compute_pade_approx_8011_injective {x y : Nat} (h : compute_pade_approx_8011 x = compute_pade_approx_8011 y) : x = y := by
  dsimp [compute_pade_approx_8011] at h
  omega

/-- Factorization `compute_pade_approx_8011 x = 8011 * (x + 1)`. -/
theorem compute_pade_approx_8011_factor (x : Nat) : compute_pade_approx_8011 x = 8011 * (x + 1) := by
  dsimp [compute_pade_approx_8011]
  omega

/-- Divisibility: `8011` divides every value of `compute_pade_approx_8011`. -/
theorem compute_pade_approx_8011_dvd (x : Nat) : 8011 ∣ compute_pade_approx_8011 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_8011]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_pade_approx_8011_diff (x k : Nat) : compute_pade_approx_8011 (x + k) - compute_pade_approx_8011 x = k * 8011 := by
  dsimp [compute_pade_approx_8011]
  omega

#guard compute_pade_approx_8011 0 == 8011
#guard compute_pade_approx_8011 1 == 16022
#guard compute_pade_approx_8011 2 == 24033
#eval compute_pade_approx_8011 2
