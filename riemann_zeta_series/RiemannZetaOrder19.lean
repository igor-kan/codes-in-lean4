/-! # Riemann zeta series component (order 19)
Formal Lean 4 verification for `compute_riemann_zeta_19` in analytic number theory.
-/

/-- Linear recurrence model `x * 19 + 19` for Riemann zeta series component order 19. -/
def compute_riemann_zeta_19 (x : Nat) : Nat :=
  x * 19 + 19

/-- Positivity for every natural input. -/
theorem compute_riemann_zeta_19_pos (x : Nat) : compute_riemann_zeta_19 x > 0 := by
  dsimp [compute_riemann_zeta_19]
  omega

/-- Base value at zero equals `19`. -/
theorem compute_riemann_zeta_19_zero : compute_riemann_zeta_19 0 = 19 := by
  simp [compute_riemann_zeta_19]

/-- Constant-step recurrence `compute_riemann_zeta_19 (x + 1) = compute_riemann_zeta_19 x + 19`. -/
theorem compute_riemann_zeta_19_succ (x : Nat) : compute_riemann_zeta_19 (x + 1) = compute_riemann_zeta_19 x + 19 := by
  dsimp [compute_riemann_zeta_19]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_riemann_zeta_19_strict_mono {x y : Nat} (h : x < y) : compute_riemann_zeta_19 x < compute_riemann_zeta_19 y := by
  dsimp [compute_riemann_zeta_19]
  omega

/-- Injectivity of `compute_riemann_zeta_19` on `Nat`. -/
theorem compute_riemann_zeta_19_injective {x y : Nat} (h : compute_riemann_zeta_19 x = compute_riemann_zeta_19 y) : x = y := by
  dsimp [compute_riemann_zeta_19] at h
  omega

/-- Factorization `compute_riemann_zeta_19 x = 19 * (x + 1)`. -/
theorem compute_riemann_zeta_19_factor (x : Nat) : compute_riemann_zeta_19 x = 19 * (x + 1) := by
  dsimp [compute_riemann_zeta_19]
  omega

/-- Divisibility: `19` divides every value of `compute_riemann_zeta_19`. -/
theorem compute_riemann_zeta_19_dvd (x : Nat) : 19 ∣ compute_riemann_zeta_19 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_riemann_zeta_19]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_riemann_zeta_19_diff (x k : Nat) : compute_riemann_zeta_19 (x + k) - compute_riemann_zeta_19 x = k * 19 := by
  dsimp [compute_riemann_zeta_19]
  omega

#guard compute_riemann_zeta_19 0 == 19
#guard compute_riemann_zeta_19 1 == 38
#guard compute_riemann_zeta_19 2 == 57
#eval compute_riemann_zeta_19 2
