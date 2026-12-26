/-! # hypergeometric series term (order 37)
Formal Lean 4 verification for `compute_hypergeom_series_37` in special functions.
-/

/-- Linear recurrence model `x * 37 + 37` for hypergeometric series term order 37. -/
def compute_hypergeom_series_37 (x : Nat) : Nat :=
  x * 37 + 37

/-- Positivity for every natural input. -/
theorem compute_hypergeom_series_37_pos (x : Nat) : compute_hypergeom_series_37 x > 0 := by
  dsimp [compute_hypergeom_series_37]
  omega

/-- Base value at zero equals `37`. -/
theorem compute_hypergeom_series_37_zero : compute_hypergeom_series_37 0 = 37 := by
  simp [compute_hypergeom_series_37]

/-- Constant-step recurrence `compute_hypergeom_series_37 (x + 1) = compute_hypergeom_series_37 x + 37`. -/
theorem compute_hypergeom_series_37_succ (x : Nat) : compute_hypergeom_series_37 (x + 1) = compute_hypergeom_series_37 x + 37 := by
  dsimp [compute_hypergeom_series_37]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_hypergeom_series_37_strict_mono {x y : Nat} (h : x < y) : compute_hypergeom_series_37 x < compute_hypergeom_series_37 y := by
  dsimp [compute_hypergeom_series_37]
  omega

/-- Injectivity of `compute_hypergeom_series_37` on `Nat`. -/
theorem compute_hypergeom_series_37_injective {x y : Nat} (h : compute_hypergeom_series_37 x = compute_hypergeom_series_37 y) : x = y := by
  dsimp [compute_hypergeom_series_37] at h
  omega

/-- Factorization `compute_hypergeom_series_37 x = 37 * (x + 1)`. -/
theorem compute_hypergeom_series_37_factor (x : Nat) : compute_hypergeom_series_37 x = 37 * (x + 1) := by
  dsimp [compute_hypergeom_series_37]
  omega

/-- Divisibility: `37` divides every value of `compute_hypergeom_series_37`. -/
theorem compute_hypergeom_series_37_dvd (x : Nat) : 37 ∣ compute_hypergeom_series_37 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_hypergeom_series_37]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_hypergeom_series_37_diff (x k : Nat) : compute_hypergeom_series_37 (x + k) - compute_hypergeom_series_37 x = k * 37 := by
  dsimp [compute_hypergeom_series_37]
  omega

#guard compute_hypergeom_series_37 0 == 37
#guard compute_hypergeom_series_37 1 == 74
#guard compute_hypergeom_series_37 2 == 111
#eval compute_hypergeom_series_37 2
