/-! # Pade approximant (order 5026)
Formal Lean 4 verification for `compute_pade_approx_5026` in rational approximation.
-/

/-- Linear recurrence model `x * 5026 + 5026` for Pade approximant order 5026. -/
def compute_pade_approx_5026 (x : Nat) : Nat :=
  x * 5026 + 5026

/-- Positivity for every natural input. -/
theorem compute_pade_approx_5026_pos (x : Nat) : compute_pade_approx_5026 x > 0 := by
  dsimp [compute_pade_approx_5026]
  omega

/-- Base value at zero equals `5026`. -/
theorem compute_pade_approx_5026_zero : compute_pade_approx_5026 0 = 5026 := by
  simp [compute_pade_approx_5026]

/-- Constant-step recurrence `compute_pade_approx_5026 (x + 1) = compute_pade_approx_5026 x + 5026`. -/
theorem compute_pade_approx_5026_succ (x : Nat) : compute_pade_approx_5026 (x + 1) = compute_pade_approx_5026 x + 5026 := by
  dsimp [compute_pade_approx_5026]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_5026_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_5026 x < compute_pade_approx_5026 y := by
  dsimp [compute_pade_approx_5026]
  omega

/-- Injectivity of `compute_pade_approx_5026` on `Nat`. -/
theorem compute_pade_approx_5026_injective {x y : Nat} (h : compute_pade_approx_5026 x = compute_pade_approx_5026 y) : x = y := by
  dsimp [compute_pade_approx_5026] at h
  omega

/-- Factorization `compute_pade_approx_5026 x = 5026 * (x + 1)`. -/
theorem compute_pade_approx_5026_factor (x : Nat) : compute_pade_approx_5026 x = 5026 * (x + 1) := by
  dsimp [compute_pade_approx_5026]
  omega

/-- Divisibility: `5026` divides every value of `compute_pade_approx_5026`. -/
theorem compute_pade_approx_5026_dvd (x : Nat) : 5026 ∣ compute_pade_approx_5026 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_5026]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_pade_approx_5026_mono {x y : Nat} (h : x ≤ y) : compute_pade_approx_5026 x ≤ compute_pade_approx_5026 y := by
  dsimp [compute_pade_approx_5026]
  omega

#guard compute_pade_approx_5026 0 == 5026
#guard compute_pade_approx_5026 1 == 10052
#guard compute_pade_approx_5026 2 == 15078
#eval compute_pade_approx_5026 2
