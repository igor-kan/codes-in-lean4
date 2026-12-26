/-! # Pade approximant (order 1011)
Formal Lean 4 verification for `compute_pade_approx_1011` in rational approximation.
-/

/-- Linear recurrence model `x * 1011 + 1011` for Pade approximant order 1011. -/
def compute_pade_approx_1011 (x : Nat) : Nat :=
  x * 1011 + 1011

/-- Positivity for every natural input. -/
theorem compute_pade_approx_1011_pos (x : Nat) : compute_pade_approx_1011 x > 0 := by
  dsimp [compute_pade_approx_1011]
  omega

/-- Base value at zero equals `1011`. -/
theorem compute_pade_approx_1011_zero : compute_pade_approx_1011 0 = 1011 := by
  simp [compute_pade_approx_1011]

/-- Constant-step recurrence `compute_pade_approx_1011 (x + 1) = compute_pade_approx_1011 x + 1011`. -/
theorem compute_pade_approx_1011_succ (x : Nat) : compute_pade_approx_1011 (x + 1) = compute_pade_approx_1011 x + 1011 := by
  dsimp [compute_pade_approx_1011]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_1011_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_1011 x < compute_pade_approx_1011 y := by
  dsimp [compute_pade_approx_1011]
  omega

/-- Injectivity of `compute_pade_approx_1011` on `Nat`. -/
theorem compute_pade_approx_1011_injective {x y : Nat} (h : compute_pade_approx_1011 x = compute_pade_approx_1011 y) : x = y := by
  dsimp [compute_pade_approx_1011] at h
  omega

/-- Factorization `compute_pade_approx_1011 x = 1011 * (x + 1)`. -/
theorem compute_pade_approx_1011_factor (x : Nat) : compute_pade_approx_1011 x = 1011 * (x + 1) := by
  dsimp [compute_pade_approx_1011]
  omega

/-- Divisibility: `1011` divides every value of `compute_pade_approx_1011`. -/
theorem compute_pade_approx_1011_dvd (x : Nat) : 1011 ∣ compute_pade_approx_1011 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_1011]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_pade_approx_1011_diff (x k : Nat) : compute_pade_approx_1011 (x + k) - compute_pade_approx_1011 x = k * 1011 := by
  dsimp [compute_pade_approx_1011]
  omega

#guard compute_pade_approx_1011 0 == 1011
#guard compute_pade_approx_1011 1 == 2022
#guard compute_pade_approx_1011 2 == 3033
#eval compute_pade_approx_1011 2
