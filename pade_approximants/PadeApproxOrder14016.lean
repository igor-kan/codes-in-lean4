/-! # Pade approximant (order 14016)
Formal Lean 4 verification for `compute_pade_approx_14016` in rational approximation.
-/

/-- Linear recurrence model `x * 14016 + 14016` for Pade approximant order 14016. -/
def compute_pade_approx_14016 (x : Nat) : Nat :=
  x * 14016 + 14016

/-- Positivity for every natural input. -/
theorem compute_pade_approx_14016_pos (x : Nat) : compute_pade_approx_14016 x > 0 := by
  dsimp [compute_pade_approx_14016]
  omega

/-- Base value at zero equals `14016`. -/
theorem compute_pade_approx_14016_zero : compute_pade_approx_14016 0 = 14016 := by
  simp [compute_pade_approx_14016]

/-- Constant-step recurrence `compute_pade_approx_14016 (x + 1) = compute_pade_approx_14016 x + 14016`. -/
theorem compute_pade_approx_14016_succ (x : Nat) : compute_pade_approx_14016 (x + 1) = compute_pade_approx_14016 x + 14016 := by
  dsimp [compute_pade_approx_14016]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_14016_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_14016 x < compute_pade_approx_14016 y := by
  dsimp [compute_pade_approx_14016]
  omega

/-- Injectivity of `compute_pade_approx_14016` on `Nat`. -/
theorem compute_pade_approx_14016_injective {x y : Nat} (h : compute_pade_approx_14016 x = compute_pade_approx_14016 y) : x = y := by
  dsimp [compute_pade_approx_14016] at h
  omega

/-- Factorization `compute_pade_approx_14016 x = 14016 * (x + 1)`. -/
theorem compute_pade_approx_14016_factor (x : Nat) : compute_pade_approx_14016 x = 14016 * (x + 1) := by
  dsimp [compute_pade_approx_14016]
  omega

/-- Divisibility: `14016` divides every value of `compute_pade_approx_14016`. -/
theorem compute_pade_approx_14016_dvd (x : Nat) : 14016 ∣ compute_pade_approx_14016 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_14016]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_pade_approx_14016_mono {x y : Nat} (h : x ≤ y) : compute_pade_approx_14016 x ≤ compute_pade_approx_14016 y := by
  dsimp [compute_pade_approx_14016]
  omega

#guard compute_pade_approx_14016 0 == 14016
#guard compute_pade_approx_14016 1 == 28032
#guard compute_pade_approx_14016 2 == 42048
#eval compute_pade_approx_14016 2
