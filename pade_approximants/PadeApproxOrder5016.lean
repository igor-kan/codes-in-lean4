/-! # Pade approximant (order 5016)
Formal Lean 4 verification for `compute_pade_approx_5016` in rational approximation.
-/

/-- Linear recurrence model `x * 5016 + 5016` for Pade approximant order 5016. -/
def compute_pade_approx_5016 (x : Nat) : Nat :=
  x * 5016 + 5016

/-- Positivity for every natural input. -/
theorem compute_pade_approx_5016_pos (x : Nat) : compute_pade_approx_5016 x > 0 := by
  dsimp [compute_pade_approx_5016]
  omega

/-- Base value at zero equals `5016`. -/
theorem compute_pade_approx_5016_zero : compute_pade_approx_5016 0 = 5016 := by
  simp [compute_pade_approx_5016]

/-- Constant-step recurrence `compute_pade_approx_5016 (x + 1) = compute_pade_approx_5016 x + 5016`. -/
theorem compute_pade_approx_5016_succ (x : Nat) : compute_pade_approx_5016 (x + 1) = compute_pade_approx_5016 x + 5016 := by
  dsimp [compute_pade_approx_5016]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_5016_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_5016 x < compute_pade_approx_5016 y := by
  dsimp [compute_pade_approx_5016]
  omega

/-- Injectivity of `compute_pade_approx_5016` on `Nat`. -/
theorem compute_pade_approx_5016_injective {x y : Nat} (h : compute_pade_approx_5016 x = compute_pade_approx_5016 y) : x = y := by
  dsimp [compute_pade_approx_5016] at h
  omega

/-- Factorization `compute_pade_approx_5016 x = 5016 * (x + 1)`. -/
theorem compute_pade_approx_5016_factor (x : Nat) : compute_pade_approx_5016 x = 5016 * (x + 1) := by
  dsimp [compute_pade_approx_5016]
  omega

/-- Divisibility: `5016` divides every value of `compute_pade_approx_5016`. -/
theorem compute_pade_approx_5016_dvd (x : Nat) : 5016 ∣ compute_pade_approx_5016 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_5016]
  omega

/-- Two-point sum linearity. -/
theorem compute_pade_approx_5016_sum (x y : Nat) : compute_pade_approx_5016 x + compute_pade_approx_5016 y = (x + y) * 5016 + 10032 := by
  dsimp [compute_pade_approx_5016]
  omega

#guard compute_pade_approx_5016 0 == 5016
#guard compute_pade_approx_5016 1 == 10032
#guard compute_pade_approx_5016 2 == 15048
#eval compute_pade_approx_5016 2
