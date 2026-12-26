/-! # Riemann zeta series component (order 29)
Formal Lean 4 verification for `compute_riemann_zeta_29` in analytic number theory.
-/

/-- Linear recurrence model `x * 29 + 29` for Riemann zeta series component order 29. -/
def compute_riemann_zeta_29 (x : Nat) : Nat :=
  x * 29 + 29

/-- Positivity for every natural input. -/
theorem compute_riemann_zeta_29_pos (x : Nat) : compute_riemann_zeta_29 x > 0 := by
  dsimp [compute_riemann_zeta_29]
  omega

/-- Base value at zero equals `29`. -/
theorem compute_riemann_zeta_29_zero : compute_riemann_zeta_29 0 = 29 := by
  simp [compute_riemann_zeta_29]

/-- Constant-step recurrence `compute_riemann_zeta_29 (x + 1) = compute_riemann_zeta_29 x + 29`. -/
theorem compute_riemann_zeta_29_succ (x : Nat) : compute_riemann_zeta_29 (x + 1) = compute_riemann_zeta_29 x + 29 := by
  dsimp [compute_riemann_zeta_29]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_riemann_zeta_29_strict_mono {x y : Nat} (h : x < y) : compute_riemann_zeta_29 x < compute_riemann_zeta_29 y := by
  dsimp [compute_riemann_zeta_29]
  omega

/-- Injectivity of `compute_riemann_zeta_29` on `Nat`. -/
theorem compute_riemann_zeta_29_injective {x y : Nat} (h : compute_riemann_zeta_29 x = compute_riemann_zeta_29 y) : x = y := by
  dsimp [compute_riemann_zeta_29] at h
  omega

/-- Factorization `compute_riemann_zeta_29 x = 29 * (x + 1)`. -/
theorem compute_riemann_zeta_29_factor (x : Nat) : compute_riemann_zeta_29 x = 29 * (x + 1) := by
  dsimp [compute_riemann_zeta_29]
  omega

/-- Divisibility: `29` divides every value of `compute_riemann_zeta_29`. -/
theorem compute_riemann_zeta_29_dvd (x : Nat) : 29 ∣ compute_riemann_zeta_29 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_riemann_zeta_29]
  omega

/-- Two-point sum linearity. -/
theorem compute_riemann_zeta_29_sum (x y : Nat) : compute_riemann_zeta_29 x + compute_riemann_zeta_29 y = (x + y) * 29 + 58 := by
  dsimp [compute_riemann_zeta_29]
  omega

#guard compute_riemann_zeta_29 0 == 29
#guard compute_riemann_zeta_29 1 == 58
#guard compute_riemann_zeta_29 2 == 87
#eval compute_riemann_zeta_29 2
