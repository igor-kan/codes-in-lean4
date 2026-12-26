/-! # Pade approximant (order 1016)
Formal Lean 4 verification for `compute_pade_approx_1016` in rational approximation.
-/

/-- Linear recurrence model `x * 1016 + 1016` for Pade approximant order 1016. -/
def compute_pade_approx_1016 (x : Nat) : Nat :=
  x * 1016 + 1016

/-- Positivity for every natural input. -/
theorem compute_pade_approx_1016_pos (x : Nat) : compute_pade_approx_1016 x > 0 := by
  dsimp [compute_pade_approx_1016]
  omega

/-- Base value at zero equals `1016`. -/
theorem compute_pade_approx_1016_zero : compute_pade_approx_1016 0 = 1016 := by
  simp [compute_pade_approx_1016]

/-- Constant-step recurrence `compute_pade_approx_1016 (x + 1) = compute_pade_approx_1016 x + 1016`. -/
theorem compute_pade_approx_1016_succ (x : Nat) : compute_pade_approx_1016 (x + 1) = compute_pade_approx_1016 x + 1016 := by
  dsimp [compute_pade_approx_1016]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_1016_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_1016 x < compute_pade_approx_1016 y := by
  dsimp [compute_pade_approx_1016]
  omega

/-- Injectivity of `compute_pade_approx_1016` on `Nat`. -/
theorem compute_pade_approx_1016_injective {x y : Nat} (h : compute_pade_approx_1016 x = compute_pade_approx_1016 y) : x = y := by
  dsimp [compute_pade_approx_1016] at h
  omega

/-- Factorization `compute_pade_approx_1016 x = 1016 * (x + 1)`. -/
theorem compute_pade_approx_1016_factor (x : Nat) : compute_pade_approx_1016 x = 1016 * (x + 1) := by
  dsimp [compute_pade_approx_1016]
  omega

/-- Divisibility: `1016` divides every value of `compute_pade_approx_1016`. -/
theorem compute_pade_approx_1016_dvd (x : Nat) : 1016 ∣ compute_pade_approx_1016 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_1016]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_pade_approx_1016_mono {x y : Nat} (h : x ≤ y) : compute_pade_approx_1016 x ≤ compute_pade_approx_1016 y := by
  dsimp [compute_pade_approx_1016]
  omega

#guard compute_pade_approx_1016 0 == 1016
#guard compute_pade_approx_1016 1 == 2032
#guard compute_pade_approx_1016 2 == 3048
#eval compute_pade_approx_1016 2
