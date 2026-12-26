/-! # Pade approximant (order 8016)
Formal Lean 4 verification for `compute_pade_approx_8016` in rational approximation.
-/

/-- Linear recurrence model `x * 8016 + 8016` for Pade approximant order 8016. -/
def compute_pade_approx_8016 (x : Nat) : Nat :=
  x * 8016 + 8016

/-- Positivity for every natural input. -/
theorem compute_pade_approx_8016_pos (x : Nat) : compute_pade_approx_8016 x > 0 := by
  dsimp [compute_pade_approx_8016]
  omega

/-- Base value at zero equals `8016`. -/
theorem compute_pade_approx_8016_zero : compute_pade_approx_8016 0 = 8016 := by
  simp [compute_pade_approx_8016]

/-- Constant-step recurrence `compute_pade_approx_8016 (x + 1) = compute_pade_approx_8016 x + 8016`. -/
theorem compute_pade_approx_8016_succ (x : Nat) : compute_pade_approx_8016 (x + 1) = compute_pade_approx_8016 x + 8016 := by
  dsimp [compute_pade_approx_8016]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_8016_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_8016 x < compute_pade_approx_8016 y := by
  dsimp [compute_pade_approx_8016]
  omega

/-- Injectivity of `compute_pade_approx_8016` on `Nat`. -/
theorem compute_pade_approx_8016_injective {x y : Nat} (h : compute_pade_approx_8016 x = compute_pade_approx_8016 y) : x = y := by
  dsimp [compute_pade_approx_8016] at h
  omega

/-- Factorization `compute_pade_approx_8016 x = 8016 * (x + 1)`. -/
theorem compute_pade_approx_8016_factor (x : Nat) : compute_pade_approx_8016 x = 8016 * (x + 1) := by
  dsimp [compute_pade_approx_8016]
  omega

/-- Divisibility: `8016` divides every value of `compute_pade_approx_8016`. -/
theorem compute_pade_approx_8016_dvd (x : Nat) : 8016 ∣ compute_pade_approx_8016 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_8016]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_pade_approx_8016_mono {x y : Nat} (h : x ≤ y) : compute_pade_approx_8016 x ≤ compute_pade_approx_8016 y := by
  dsimp [compute_pade_approx_8016]
  omega

#guard compute_pade_approx_8016 0 == 8016
#guard compute_pade_approx_8016 1 == 16032
#guard compute_pade_approx_8016 2 == 24048
#eval compute_pade_approx_8016 2
