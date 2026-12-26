/-! # hypergeometric series term (order 7)
Formal Lean 4 verification for `compute_hypergeom_series_7` in special functions.
-/

/-- Linear recurrence model `x * 7 + 7` for hypergeometric series term order 7. -/
def compute_hypergeom_series_7 (x : Nat) : Nat :=
  x * 7 + 7

/-- Positivity for every natural input. -/
theorem compute_hypergeom_series_7_pos (x : Nat) : compute_hypergeom_series_7 x > 0 := by
  dsimp [compute_hypergeom_series_7]
  omega

/-- Base value at zero equals `7`. -/
theorem compute_hypergeom_series_7_zero : compute_hypergeom_series_7 0 = 7 := by
  simp [compute_hypergeom_series_7]

/-- Constant-step recurrence `compute_hypergeom_series_7 (x + 1) = compute_hypergeom_series_7 x + 7`. -/
theorem compute_hypergeom_series_7_succ (x : Nat) : compute_hypergeom_series_7 (x + 1) = compute_hypergeom_series_7 x + 7 := by
  dsimp [compute_hypergeom_series_7]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_hypergeom_series_7_strict_mono {x y : Nat} (h : x < y) : compute_hypergeom_series_7 x < compute_hypergeom_series_7 y := by
  dsimp [compute_hypergeom_series_7]
  omega

/-- Injectivity of `compute_hypergeom_series_7` on `Nat`. -/
theorem compute_hypergeom_series_7_injective {x y : Nat} (h : compute_hypergeom_series_7 x = compute_hypergeom_series_7 y) : x = y := by
  dsimp [compute_hypergeom_series_7] at h
  omega

/-- Factorization `compute_hypergeom_series_7 x = 7 * (x + 1)`. -/
theorem compute_hypergeom_series_7_factor (x : Nat) : compute_hypergeom_series_7 x = 7 * (x + 1) := by
  dsimp [compute_hypergeom_series_7]
  omega

/-- Divisibility: `7` divides every value of `compute_hypergeom_series_7`. -/
theorem compute_hypergeom_series_7_dvd (x : Nat) : 7 ∣ compute_hypergeom_series_7 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_hypergeom_series_7]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_hypergeom_series_7_mono {x y : Nat} (h : x ≤ y) : compute_hypergeom_series_7 x ≤ compute_hypergeom_series_7 y := by
  dsimp [compute_hypergeom_series_7]
  omega

#guard compute_hypergeom_series_7 0 == 7
#guard compute_hypergeom_series_7 1 == 14
#guard compute_hypergeom_series_7 2 == 21
#eval compute_hypergeom_series_7 2
