/-! # Pade approximant (order 4016)
Formal Lean 4 verification for `compute_pade_approx_4016` in rational approximation.
-/

/-- Linear recurrence model `x * 4016 + 4016` for Pade approximant order 4016. -/
def compute_pade_approx_4016 (x : Nat) : Nat :=
  x * 4016 + 4016

/-- Positivity for every natural input. -/
theorem compute_pade_approx_4016_pos (x : Nat) : compute_pade_approx_4016 x > 0 := by
  dsimp [compute_pade_approx_4016]
  omega

/-- Base value at zero equals `4016`. -/
theorem compute_pade_approx_4016_zero : compute_pade_approx_4016 0 = 4016 := by
  simp [compute_pade_approx_4016]

/-- Constant-step recurrence `compute_pade_approx_4016 (x + 1) = compute_pade_approx_4016 x + 4016`. -/
theorem compute_pade_approx_4016_succ (x : Nat) : compute_pade_approx_4016 (x + 1) = compute_pade_approx_4016 x + 4016 := by
  dsimp [compute_pade_approx_4016]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_4016_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_4016 x < compute_pade_approx_4016 y := by
  dsimp [compute_pade_approx_4016]
  omega

/-- Injectivity of `compute_pade_approx_4016` on `Nat`. -/
theorem compute_pade_approx_4016_injective {x y : Nat} (h : compute_pade_approx_4016 x = compute_pade_approx_4016 y) : x = y := by
  dsimp [compute_pade_approx_4016] at h
  omega

/-- Factorization `compute_pade_approx_4016 x = 4016 * (x + 1)`. -/
theorem compute_pade_approx_4016_factor (x : Nat) : compute_pade_approx_4016 x = 4016 * (x + 1) := by
  dsimp [compute_pade_approx_4016]
  omega

/-- Divisibility: `4016` divides every value of `compute_pade_approx_4016`. -/
theorem compute_pade_approx_4016_dvd (x : Nat) : 4016 ∣ compute_pade_approx_4016 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_4016]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_pade_approx_4016_mono {x y : Nat} (h : x ≤ y) : compute_pade_approx_4016 x ≤ compute_pade_approx_4016 y := by
  dsimp [compute_pade_approx_4016]
  omega

#guard compute_pade_approx_4016 0 == 4016
#guard compute_pade_approx_4016 1 == 8032
#guard compute_pade_approx_4016 2 == 12048
#eval compute_pade_approx_4016 2
