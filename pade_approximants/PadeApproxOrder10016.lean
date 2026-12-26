/-! # Pade approximant (order 10016)
Formal Lean 4 verification for `compute_pade_approx_10016` in rational approximation.
-/

/-- Linear recurrence model `x * 10016 + 10016` for Pade approximant order 10016. -/
def compute_pade_approx_10016 (x : Nat) : Nat :=
  x * 10016 + 10016

/-- Positivity for every natural input. -/
theorem compute_pade_approx_10016_pos (x : Nat) : compute_pade_approx_10016 x > 0 := by
  dsimp [compute_pade_approx_10016]
  omega

/-- Base value at zero equals `10016`. -/
theorem compute_pade_approx_10016_zero : compute_pade_approx_10016 0 = 10016 := by
  simp [compute_pade_approx_10016]

/-- Constant-step recurrence `compute_pade_approx_10016 (x + 1) = compute_pade_approx_10016 x + 10016`. -/
theorem compute_pade_approx_10016_succ (x : Nat) : compute_pade_approx_10016 (x + 1) = compute_pade_approx_10016 x + 10016 := by
  dsimp [compute_pade_approx_10016]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_10016_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_10016 x < compute_pade_approx_10016 y := by
  dsimp [compute_pade_approx_10016]
  omega

/-- Injectivity of `compute_pade_approx_10016` on `Nat`. -/
theorem compute_pade_approx_10016_injective {x y : Nat} (h : compute_pade_approx_10016 x = compute_pade_approx_10016 y) : x = y := by
  dsimp [compute_pade_approx_10016] at h
  omega

/-- Factorization `compute_pade_approx_10016 x = 10016 * (x + 1)`. -/
theorem compute_pade_approx_10016_factor (x : Nat) : compute_pade_approx_10016 x = 10016 * (x + 1) := by
  dsimp [compute_pade_approx_10016]
  omega

/-- Divisibility: `10016` divides every value of `compute_pade_approx_10016`. -/
theorem compute_pade_approx_10016_dvd (x : Nat) : 10016 ∣ compute_pade_approx_10016 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_10016]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_pade_approx_10016_mono {x y : Nat} (h : x ≤ y) : compute_pade_approx_10016 x ≤ compute_pade_approx_10016 y := by
  dsimp [compute_pade_approx_10016]
  omega

#guard compute_pade_approx_10016 0 == 10016
#guard compute_pade_approx_10016 1 == 20032
#guard compute_pade_approx_10016 2 == 30048
#eval compute_pade_approx_10016 2
