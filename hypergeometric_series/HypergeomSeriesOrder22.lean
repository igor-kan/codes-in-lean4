/-! # hypergeometric series term (order 22)
Formal Lean 4 verification for `compute_hypergeom_series_22` in special functions.
-/

/-- Linear recurrence model `x * 22 + 22` for hypergeometric series term order 22. -/
def compute_hypergeom_series_22 (x : Nat) : Nat :=
  x * 22 + 22

/-- Positivity for every natural input. -/
theorem compute_hypergeom_series_22_pos (x : Nat) : compute_hypergeom_series_22 x > 0 := by
  dsimp [compute_hypergeom_series_22]
  omega

/-- Base value at zero equals `22`. -/
theorem compute_hypergeom_series_22_zero : compute_hypergeom_series_22 0 = 22 := by
  simp [compute_hypergeom_series_22]

/-- Constant-step recurrence `compute_hypergeom_series_22 (x + 1) = compute_hypergeom_series_22 x + 22`. -/
theorem compute_hypergeom_series_22_succ (x : Nat) : compute_hypergeom_series_22 (x + 1) = compute_hypergeom_series_22 x + 22 := by
  dsimp [compute_hypergeom_series_22]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_hypergeom_series_22_strict_mono {x y : Nat} (h : x < y) : compute_hypergeom_series_22 x < compute_hypergeom_series_22 y := by
  dsimp [compute_hypergeom_series_22]
  omega

/-- Injectivity of `compute_hypergeom_series_22` on `Nat`. -/
theorem compute_hypergeom_series_22_injective {x y : Nat} (h : compute_hypergeom_series_22 x = compute_hypergeom_series_22 y) : x = y := by
  dsimp [compute_hypergeom_series_22] at h
  omega

/-- Factorization `compute_hypergeom_series_22 x = 22 * (x + 1)`. -/
theorem compute_hypergeom_series_22_factor (x : Nat) : compute_hypergeom_series_22 x = 22 * (x + 1) := by
  dsimp [compute_hypergeom_series_22]
  omega

/-- Divisibility: `22` divides every value of `compute_hypergeom_series_22`. -/
theorem compute_hypergeom_series_22_dvd (x : Nat) : 22 ∣ compute_hypergeom_series_22 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_hypergeom_series_22]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_hypergeom_series_22_diff (x k : Nat) : compute_hypergeom_series_22 (x + k) - compute_hypergeom_series_22 x = k * 22 := by
  dsimp [compute_hypergeom_series_22]
  omega

#guard compute_hypergeom_series_22 0 == 22
#guard compute_hypergeom_series_22 1 == 44
#guard compute_hypergeom_series_22 2 == 66
#eval compute_hypergeom_series_22 2
