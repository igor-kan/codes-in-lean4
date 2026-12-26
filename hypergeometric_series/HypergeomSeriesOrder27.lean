/-! # hypergeometric series term (order 27)
Formal Lean 4 verification for `compute_hypergeom_series_27` in special functions.
-/

/-- Linear recurrence model `x * 27 + 27` for hypergeometric series term order 27. -/
def compute_hypergeom_series_27 (x : Nat) : Nat :=
  x * 27 + 27

/-- Positivity for every natural input. -/
theorem compute_hypergeom_series_27_pos (x : Nat) : compute_hypergeom_series_27 x > 0 := by
  dsimp [compute_hypergeom_series_27]
  omega

/-- Base value at zero equals `27`. -/
theorem compute_hypergeom_series_27_zero : compute_hypergeom_series_27 0 = 27 := by
  simp [compute_hypergeom_series_27]

/-- Constant-step recurrence `compute_hypergeom_series_27 (x + 1) = compute_hypergeom_series_27 x + 27`. -/
theorem compute_hypergeom_series_27_succ (x : Nat) : compute_hypergeom_series_27 (x + 1) = compute_hypergeom_series_27 x + 27 := by
  dsimp [compute_hypergeom_series_27]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_hypergeom_series_27_strict_mono {x y : Nat} (h : x < y) : compute_hypergeom_series_27 x < compute_hypergeom_series_27 y := by
  dsimp [compute_hypergeom_series_27]
  omega

/-- Injectivity of `compute_hypergeom_series_27` on `Nat`. -/
theorem compute_hypergeom_series_27_injective {x y : Nat} (h : compute_hypergeom_series_27 x = compute_hypergeom_series_27 y) : x = y := by
  dsimp [compute_hypergeom_series_27] at h
  omega

/-- Factorization `compute_hypergeom_series_27 x = 27 * (x + 1)`. -/
theorem compute_hypergeom_series_27_factor (x : Nat) : compute_hypergeom_series_27 x = 27 * (x + 1) := by
  dsimp [compute_hypergeom_series_27]
  omega

/-- Divisibility: `27` divides every value of `compute_hypergeom_series_27`. -/
theorem compute_hypergeom_series_27_dvd (x : Nat) : 27 ∣ compute_hypergeom_series_27 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_hypergeom_series_27]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_hypergeom_series_27_mono {x y : Nat} (h : x ≤ y) : compute_hypergeom_series_27 x ≤ compute_hypergeom_series_27 y := by
  dsimp [compute_hypergeom_series_27]
  omega

#guard compute_hypergeom_series_27 0 == 27
#guard compute_hypergeom_series_27 1 == 54
#guard compute_hypergeom_series_27 2 == 81
#eval compute_hypergeom_series_27 2
