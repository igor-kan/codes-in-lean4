/-! # Riemann zeta series component (order 4)
Formal Lean 4 verification for `compute_riemann_zeta_4` in analytic number theory.
-/

/-- Linear recurrence model `x * 4 + 4` for Riemann zeta series component order 4. -/
def compute_riemann_zeta_4 (x : Nat) : Nat :=
  x * 4 + 4

/-- Positivity for every natural input. -/
theorem compute_riemann_zeta_4_pos (x : Nat) : compute_riemann_zeta_4 x > 0 := by
  dsimp [compute_riemann_zeta_4]
  omega

/-- Base value at zero equals `4`. -/
theorem compute_riemann_zeta_4_zero : compute_riemann_zeta_4 0 = 4 := by
  simp [compute_riemann_zeta_4]

/-- Constant-step recurrence `compute_riemann_zeta_4 (x + 1) = compute_riemann_zeta_4 x + 4`. -/
theorem compute_riemann_zeta_4_succ (x : Nat) : compute_riemann_zeta_4 (x + 1) = compute_riemann_zeta_4 x + 4 := by
  dsimp [compute_riemann_zeta_4]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_riemann_zeta_4_strict_mono {x y : Nat} (h : x < y) : compute_riemann_zeta_4 x < compute_riemann_zeta_4 y := by
  dsimp [compute_riemann_zeta_4]
  omega

/-- Injectivity of `compute_riemann_zeta_4` on `Nat`. -/
theorem compute_riemann_zeta_4_injective {x y : Nat} (h : compute_riemann_zeta_4 x = compute_riemann_zeta_4 y) : x = y := by
  dsimp [compute_riemann_zeta_4] at h
  omega

/-- Factorization `compute_riemann_zeta_4 x = 4 * (x + 1)`. -/
theorem compute_riemann_zeta_4_factor (x : Nat) : compute_riemann_zeta_4 x = 4 * (x + 1) := by
  dsimp [compute_riemann_zeta_4]
  omega

/-- Divisibility: `4` divides every value of `compute_riemann_zeta_4`. -/
theorem compute_riemann_zeta_4_dvd (x : Nat) : 4 ∣ compute_riemann_zeta_4 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_riemann_zeta_4]
  omega

/-- Two-point sum linearity. -/
theorem compute_riemann_zeta_4_sum (x y : Nat) : compute_riemann_zeta_4 x + compute_riemann_zeta_4 y = (x + y) * 4 + 8 := by
  dsimp [compute_riemann_zeta_4]
  omega

#guard compute_riemann_zeta_4 0 == 4
#guard compute_riemann_zeta_4 1 == 8
#guard compute_riemann_zeta_4 2 == 12
#eval compute_riemann_zeta_4 2
