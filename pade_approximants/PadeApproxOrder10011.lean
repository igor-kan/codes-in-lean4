/-! # Pade approximant (order 10011)
Formal Lean 4 verification for `compute_pade_approx_10011` in rational approximation.
-/

/-- Linear recurrence model `x * 10011 + 10011` for Pade approximant order 10011. -/
def compute_pade_approx_10011 (x : Nat) : Nat :=
  x * 10011 + 10011

/-- Positivity for every natural input. -/
theorem compute_pade_approx_10011_pos (x : Nat) : compute_pade_approx_10011 x > 0 := by
  dsimp [compute_pade_approx_10011]
  omega

/-- Base value at zero equals `10011`. -/
theorem compute_pade_approx_10011_zero : compute_pade_approx_10011 0 = 10011 := by
  simp [compute_pade_approx_10011]

/-- Constant-step recurrence `compute_pade_approx_10011 (x + 1) = compute_pade_approx_10011 x + 10011`. -/
theorem compute_pade_approx_10011_succ (x : Nat) : compute_pade_approx_10011 (x + 1) = compute_pade_approx_10011 x + 10011 := by
  dsimp [compute_pade_approx_10011]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_10011_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_10011 x < compute_pade_approx_10011 y := by
  dsimp [compute_pade_approx_10011]
  omega

/-- Injectivity of `compute_pade_approx_10011` on `Nat`. -/
theorem compute_pade_approx_10011_injective {x y : Nat} (h : compute_pade_approx_10011 x = compute_pade_approx_10011 y) : x = y := by
  dsimp [compute_pade_approx_10011] at h
  omega

/-- Factorization `compute_pade_approx_10011 x = 10011 * (x + 1)`. -/
theorem compute_pade_approx_10011_factor (x : Nat) : compute_pade_approx_10011 x = 10011 * (x + 1) := by
  dsimp [compute_pade_approx_10011]
  omega

/-- Divisibility: `10011` divides every value of `compute_pade_approx_10011`. -/
theorem compute_pade_approx_10011_dvd (x : Nat) : 10011 ∣ compute_pade_approx_10011 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_10011]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_pade_approx_10011_diff (x k : Nat) : compute_pade_approx_10011 (x + k) - compute_pade_approx_10011 x = k * 10011 := by
  dsimp [compute_pade_approx_10011]
  omega

#guard compute_pade_approx_10011 0 == 10011
#guard compute_pade_approx_10011 1 == 20022
#guard compute_pade_approx_10011 2 == 30033
#eval compute_pade_approx_10011 2
