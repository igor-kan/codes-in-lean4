/-! # hypergeometric series term (order 17)
Formal Lean 4 verification for `compute_hypergeom_series_17` in special functions.
-/

/-- Linear recurrence model `x * 17 + 17` for hypergeometric series term order 17. -/
def compute_hypergeom_series_17 (x : Nat) : Nat :=
  x * 17 + 17

/-- Positivity for every natural input. -/
theorem compute_hypergeom_series_17_pos (x : Nat) : compute_hypergeom_series_17 x > 0 := by
  dsimp [compute_hypergeom_series_17]
  omega

/-- Base value at zero equals `17`. -/
theorem compute_hypergeom_series_17_zero : compute_hypergeom_series_17 0 = 17 := by
  simp [compute_hypergeom_series_17]

/-- Constant-step recurrence `compute_hypergeom_series_17 (x + 1) = compute_hypergeom_series_17 x + 17`. -/
theorem compute_hypergeom_series_17_succ (x : Nat) : compute_hypergeom_series_17 (x + 1) = compute_hypergeom_series_17 x + 17 := by
  dsimp [compute_hypergeom_series_17]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_hypergeom_series_17_strict_mono {x y : Nat} (h : x < y) : compute_hypergeom_series_17 x < compute_hypergeom_series_17 y := by
  dsimp [compute_hypergeom_series_17]
  omega

/-- Injectivity of `compute_hypergeom_series_17` on `Nat`. -/
theorem compute_hypergeom_series_17_injective {x y : Nat} (h : compute_hypergeom_series_17 x = compute_hypergeom_series_17 y) : x = y := by
  dsimp [compute_hypergeom_series_17] at h
  omega

/-- Factorization `compute_hypergeom_series_17 x = 17 * (x + 1)`. -/
theorem compute_hypergeom_series_17_factor (x : Nat) : compute_hypergeom_series_17 x = 17 * (x + 1) := by
  dsimp [compute_hypergeom_series_17]
  omega

/-- Divisibility: `17` divides every value of `compute_hypergeom_series_17`. -/
theorem compute_hypergeom_series_17_dvd (x : Nat) : 17 ∣ compute_hypergeom_series_17 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_hypergeom_series_17]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_hypergeom_series_17_mono {x y : Nat} (h : x ≤ y) : compute_hypergeom_series_17 x ≤ compute_hypergeom_series_17 y := by
  dsimp [compute_hypergeom_series_17]
  omega

#guard compute_hypergeom_series_17 0 == 17
#guard compute_hypergeom_series_17 1 == 34
#guard compute_hypergeom_series_17 2 == 51
#eval compute_hypergeom_series_17 2
