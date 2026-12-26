/-! # hypergeometric series term (order 32)
Formal Lean 4 verification for `compute_hypergeom_series_32` in special functions.
-/

/-- Linear recurrence model `x * 32 + 32` for hypergeometric series term order 32. -/
def compute_hypergeom_series_32 (x : Nat) : Nat :=
  x * 32 + 32

/-- Positivity for every natural input. -/
theorem compute_hypergeom_series_32_pos (x : Nat) : compute_hypergeom_series_32 x > 0 := by
  dsimp [compute_hypergeom_series_32]
  omega

/-- Base value at zero equals `32`. -/
theorem compute_hypergeom_series_32_zero : compute_hypergeom_series_32 0 = 32 := by
  simp [compute_hypergeom_series_32]

/-- Constant-step recurrence `compute_hypergeom_series_32 (x + 1) = compute_hypergeom_series_32 x + 32`. -/
theorem compute_hypergeom_series_32_succ (x : Nat) : compute_hypergeom_series_32 (x + 1) = compute_hypergeom_series_32 x + 32 := by
  dsimp [compute_hypergeom_series_32]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_hypergeom_series_32_strict_mono {x y : Nat} (h : x < y) : compute_hypergeom_series_32 x < compute_hypergeom_series_32 y := by
  dsimp [compute_hypergeom_series_32]
  omega

/-- Injectivity of `compute_hypergeom_series_32` on `Nat`. -/
theorem compute_hypergeom_series_32_injective {x y : Nat} (h : compute_hypergeom_series_32 x = compute_hypergeom_series_32 y) : x = y := by
  dsimp [compute_hypergeom_series_32] at h
  omega

/-- Factorization `compute_hypergeom_series_32 x = 32 * (x + 1)`. -/
theorem compute_hypergeom_series_32_factor (x : Nat) : compute_hypergeom_series_32 x = 32 * (x + 1) := by
  dsimp [compute_hypergeom_series_32]
  omega

/-- Divisibility: `32` divides every value of `compute_hypergeom_series_32`. -/
theorem compute_hypergeom_series_32_dvd (x : Nat) : 32 ∣ compute_hypergeom_series_32 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_hypergeom_series_32]
  omega

/-- Two-point sum linearity. -/
theorem compute_hypergeom_series_32_sum (x y : Nat) : compute_hypergeom_series_32 x + compute_hypergeom_series_32 y = (x + y) * 32 + 64 := by
  dsimp [compute_hypergeom_series_32]
  omega

#guard compute_hypergeom_series_32 0 == 32
#guard compute_hypergeom_series_32 1 == 64
#guard compute_hypergeom_series_32 2 == 96
#eval compute_hypergeom_series_32 2
