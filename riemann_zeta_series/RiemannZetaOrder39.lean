/-! # Riemann zeta series component (order 39)
Formal Lean 4 verification for `compute_riemann_zeta_39` in analytic number theory.
-/

/-- Linear recurrence model `x * 39 + 39` for Riemann zeta series component order 39. -/
def compute_riemann_zeta_39 (x : Nat) : Nat :=
  x * 39 + 39

/-- Positivity for every natural input. -/
theorem compute_riemann_zeta_39_pos (x : Nat) : compute_riemann_zeta_39 x > 0 := by
  dsimp [compute_riemann_zeta_39]
  omega

/-- Base value at zero equals `39`. -/
theorem compute_riemann_zeta_39_zero : compute_riemann_zeta_39 0 = 39 := by
  simp [compute_riemann_zeta_39]

/-- Constant-step recurrence `compute_riemann_zeta_39 (x + 1) = compute_riemann_zeta_39 x + 39`. -/
theorem compute_riemann_zeta_39_succ (x : Nat) : compute_riemann_zeta_39 (x + 1) = compute_riemann_zeta_39 x + 39 := by
  dsimp [compute_riemann_zeta_39]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_riemann_zeta_39_strict_mono {x y : Nat} (h : x < y) : compute_riemann_zeta_39 x < compute_riemann_zeta_39 y := by
  dsimp [compute_riemann_zeta_39]
  omega

/-- Injectivity of `compute_riemann_zeta_39` on `Nat`. -/
theorem compute_riemann_zeta_39_injective {x y : Nat} (h : compute_riemann_zeta_39 x = compute_riemann_zeta_39 y) : x = y := by
  dsimp [compute_riemann_zeta_39] at h
  omega

/-- Factorization `compute_riemann_zeta_39 x = 39 * (x + 1)`. -/
theorem compute_riemann_zeta_39_factor (x : Nat) : compute_riemann_zeta_39 x = 39 * (x + 1) := by
  dsimp [compute_riemann_zeta_39]
  omega

/-- Divisibility: `39` divides every value of `compute_riemann_zeta_39`. -/
theorem compute_riemann_zeta_39_dvd (x : Nat) : 39 ∣ compute_riemann_zeta_39 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_riemann_zeta_39]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_riemann_zeta_39_mono {x y : Nat} (h : x ≤ y) : compute_riemann_zeta_39 x ≤ compute_riemann_zeta_39 y := by
  dsimp [compute_riemann_zeta_39]
  omega

#guard compute_riemann_zeta_39 0 == 39
#guard compute_riemann_zeta_39 1 == 78
#guard compute_riemann_zeta_39 2 == 117
#eval compute_riemann_zeta_39 2
