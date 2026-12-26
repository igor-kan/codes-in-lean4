/-! # Riemann zeta series component (order 14)
Formal Lean 4 verification for `compute_riemann_zeta_14` in analytic number theory.
-/

/-- Linear recurrence model `x * 14 + 14` for Riemann zeta series component order 14. -/
def compute_riemann_zeta_14 (x : Nat) : Nat :=
  x * 14 + 14

/-- Positivity for every natural input. -/
theorem compute_riemann_zeta_14_pos (x : Nat) : compute_riemann_zeta_14 x > 0 := by
  dsimp [compute_riemann_zeta_14]
  omega

/-- Base value at zero equals `14`. -/
theorem compute_riemann_zeta_14_zero : compute_riemann_zeta_14 0 = 14 := by
  simp [compute_riemann_zeta_14]

/-- Constant-step recurrence `compute_riemann_zeta_14 (x + 1) = compute_riemann_zeta_14 x + 14`. -/
theorem compute_riemann_zeta_14_succ (x : Nat) : compute_riemann_zeta_14 (x + 1) = compute_riemann_zeta_14 x + 14 := by
  dsimp [compute_riemann_zeta_14]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_riemann_zeta_14_strict_mono {x y : Nat} (h : x < y) : compute_riemann_zeta_14 x < compute_riemann_zeta_14 y := by
  dsimp [compute_riemann_zeta_14]
  omega

/-- Injectivity of `compute_riemann_zeta_14` on `Nat`. -/
theorem compute_riemann_zeta_14_injective {x y : Nat} (h : compute_riemann_zeta_14 x = compute_riemann_zeta_14 y) : x = y := by
  dsimp [compute_riemann_zeta_14] at h
  omega

/-- Factorization `compute_riemann_zeta_14 x = 14 * (x + 1)`. -/
theorem compute_riemann_zeta_14_factor (x : Nat) : compute_riemann_zeta_14 x = 14 * (x + 1) := by
  dsimp [compute_riemann_zeta_14]
  omega

/-- Divisibility: `14` divides every value of `compute_riemann_zeta_14`. -/
theorem compute_riemann_zeta_14_dvd (x : Nat) : 14 ∣ compute_riemann_zeta_14 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_riemann_zeta_14]
  omega

/-- Two-point sum linearity. -/
theorem compute_riemann_zeta_14_sum (x y : Nat) : compute_riemann_zeta_14 x + compute_riemann_zeta_14 y = (x + y) * 14 + 28 := by
  dsimp [compute_riemann_zeta_14]
  omega

#guard compute_riemann_zeta_14 0 == 14
#guard compute_riemann_zeta_14 1 == 28
#guard compute_riemann_zeta_14 2 == 42
#eval compute_riemann_zeta_14 2
