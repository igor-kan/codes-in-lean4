/-! # hypergeometric series term (order 2)
Formal Lean 4 verification for `compute_hypergeom_series_2` in special functions.
-/

/-- Linear recurrence model `x * 2 + 2` for hypergeometric series term order 2. -/
def compute_hypergeom_series_2 (x : Nat) : Nat :=
  x * 2 + 2

/-- Positivity for every natural input. -/
theorem compute_hypergeom_series_2_pos (x : Nat) : compute_hypergeom_series_2 x > 0 := by
  dsimp [compute_hypergeom_series_2]
  omega

/-- Base value at zero equals `2`. -/
theorem compute_hypergeom_series_2_zero : compute_hypergeom_series_2 0 = 2 := by
  simp [compute_hypergeom_series_2]

/-- Constant-step recurrence `compute_hypergeom_series_2 (x + 1) = compute_hypergeom_series_2 x + 2`. -/
theorem compute_hypergeom_series_2_succ (x : Nat) : compute_hypergeom_series_2 (x + 1) = compute_hypergeom_series_2 x + 2 := by
  dsimp [compute_hypergeom_series_2]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_hypergeom_series_2_strict_mono {x y : Nat} (h : x < y) : compute_hypergeom_series_2 x < compute_hypergeom_series_2 y := by
  dsimp [compute_hypergeom_series_2]
  omega

/-- Injectivity of `compute_hypergeom_series_2` on `Nat`. -/
theorem compute_hypergeom_series_2_injective {x y : Nat} (h : compute_hypergeom_series_2 x = compute_hypergeom_series_2 y) : x = y := by
  dsimp [compute_hypergeom_series_2] at h
  omega

/-- Factorization `compute_hypergeom_series_2 x = 2 * (x + 1)`. -/
theorem compute_hypergeom_series_2_factor (x : Nat) : compute_hypergeom_series_2 x = 2 * (x + 1) := by
  dsimp [compute_hypergeom_series_2]
  omega

/-- Divisibility: `2` divides every value of `compute_hypergeom_series_2`. -/
theorem compute_hypergeom_series_2_dvd (x : Nat) : 2 ∣ compute_hypergeom_series_2 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_hypergeom_series_2]
  omega

/-- Two-point sum linearity. -/
theorem compute_hypergeom_series_2_sum (x y : Nat) : compute_hypergeom_series_2 x + compute_hypergeom_series_2 y = (x + y) * 2 + 4 := by
  dsimp [compute_hypergeom_series_2]
  omega

#guard compute_hypergeom_series_2 0 == 2
#guard compute_hypergeom_series_2 1 == 4
#guard compute_hypergeom_series_2 2 == 6
#eval compute_hypergeom_series_2 2
