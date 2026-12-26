/-! # Riemann zeta series component (order 24)
Formal Lean 4 verification for `compute_riemann_zeta_24` in analytic number theory.
-/

/-- Linear recurrence model `x * 24 + 24` for Riemann zeta series component order 24. -/
def compute_riemann_zeta_24 (x : Nat) : Nat :=
  x * 24 + 24

/-- Positivity for every natural input. -/
theorem compute_riemann_zeta_24_pos (x : Nat) : compute_riemann_zeta_24 x > 0 := by
  dsimp [compute_riemann_zeta_24]
  omega

/-- Base value at zero equals `24`. -/
theorem compute_riemann_zeta_24_zero : compute_riemann_zeta_24 0 = 24 := by
  simp [compute_riemann_zeta_24]

/-- Constant-step recurrence `compute_riemann_zeta_24 (x + 1) = compute_riemann_zeta_24 x + 24`. -/
theorem compute_riemann_zeta_24_succ (x : Nat) : compute_riemann_zeta_24 (x + 1) = compute_riemann_zeta_24 x + 24 := by
  dsimp [compute_riemann_zeta_24]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_riemann_zeta_24_strict_mono {x y : Nat} (h : x < y) : compute_riemann_zeta_24 x < compute_riemann_zeta_24 y := by
  dsimp [compute_riemann_zeta_24]
  omega

/-- Injectivity of `compute_riemann_zeta_24` on `Nat`. -/
theorem compute_riemann_zeta_24_injective {x y : Nat} (h : compute_riemann_zeta_24 x = compute_riemann_zeta_24 y) : x = y := by
  dsimp [compute_riemann_zeta_24] at h
  omega

/-- Factorization `compute_riemann_zeta_24 x = 24 * (x + 1)`. -/
theorem compute_riemann_zeta_24_factor (x : Nat) : compute_riemann_zeta_24 x = 24 * (x + 1) := by
  dsimp [compute_riemann_zeta_24]
  omega

/-- Divisibility: `24` divides every value of `compute_riemann_zeta_24`. -/
theorem compute_riemann_zeta_24_dvd (x : Nat) : 24 ∣ compute_riemann_zeta_24 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_riemann_zeta_24]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_riemann_zeta_24_mono {x y : Nat} (h : x ≤ y) : compute_riemann_zeta_24 x ≤ compute_riemann_zeta_24 y := by
  dsimp [compute_riemann_zeta_24]
  omega

#guard compute_riemann_zeta_24 0 == 24
#guard compute_riemann_zeta_24 1 == 48
#guard compute_riemann_zeta_24 2 == 72
#eval compute_riemann_zeta_24 2
