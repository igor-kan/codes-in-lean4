/-! # hypergeometric series term (order 12)
Formal Lean 4 verification for `compute_hypergeom_series_12` in special functions.
-/

/-- Linear recurrence model `x * 12 + 12` for hypergeometric series term order 12. -/
def compute_hypergeom_series_12 (x : Nat) : Nat :=
  x * 12 + 12

/-- Positivity for every natural input. -/
theorem compute_hypergeom_series_12_pos (x : Nat) : compute_hypergeom_series_12 x > 0 := by
  dsimp [compute_hypergeom_series_12]
  omega

/-- Base value at zero equals `12`. -/
theorem compute_hypergeom_series_12_zero : compute_hypergeom_series_12 0 = 12 := by
  simp [compute_hypergeom_series_12]

/-- Constant-step recurrence `compute_hypergeom_series_12 (x + 1) = compute_hypergeom_series_12 x + 12`. -/
theorem compute_hypergeom_series_12_succ (x : Nat) : compute_hypergeom_series_12 (x + 1) = compute_hypergeom_series_12 x + 12 := by
  dsimp [compute_hypergeom_series_12]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_hypergeom_series_12_strict_mono {x y : Nat} (h : x < y) : compute_hypergeom_series_12 x < compute_hypergeom_series_12 y := by
  dsimp [compute_hypergeom_series_12]
  omega

/-- Injectivity of `compute_hypergeom_series_12` on `Nat`. -/
theorem compute_hypergeom_series_12_injective {x y : Nat} (h : compute_hypergeom_series_12 x = compute_hypergeom_series_12 y) : x = y := by
  dsimp [compute_hypergeom_series_12] at h
  omega

/-- Factorization `compute_hypergeom_series_12 x = 12 * (x + 1)`. -/
theorem compute_hypergeom_series_12_factor (x : Nat) : compute_hypergeom_series_12 x = 12 * (x + 1) := by
  dsimp [compute_hypergeom_series_12]
  omega

/-- Divisibility: `12` divides every value of `compute_hypergeom_series_12`. -/
theorem compute_hypergeom_series_12_dvd (x : Nat) : 12 ∣ compute_hypergeom_series_12 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_hypergeom_series_12]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_hypergeom_series_12_diff (x k : Nat) : compute_hypergeom_series_12 (x + k) - compute_hypergeom_series_12 x = k * 12 := by
  dsimp [compute_hypergeom_series_12]
  omega

#guard compute_hypergeom_series_12 0 == 12
#guard compute_hypergeom_series_12 1 == 24
#guard compute_hypergeom_series_12 2 == 36
#eval compute_hypergeom_series_12 2
