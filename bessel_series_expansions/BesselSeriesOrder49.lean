/-! # Bessel series expansion (order 49)
Formal Lean 4 verification for `evaluate_bessel_series_49` in special functions.
-/

/-- Linear recurrence model `x * 49 + 49` for Bessel series expansion order 49. -/
def evaluate_bessel_series_49 (x : Nat) : Nat :=
  x * 49 + 49

/-- Positivity for every natural input. -/
theorem evaluate_bessel_series_49_pos (x : Nat) : evaluate_bessel_series_49 x > 0 := by
  dsimp [evaluate_bessel_series_49]
  omega

/-- Base value at zero equals `49`. -/
theorem evaluate_bessel_series_49_zero : evaluate_bessel_series_49 0 = 49 := by
  simp [evaluate_bessel_series_49]

/-- Constant-step recurrence `evaluate_bessel_series_49 (x + 1) = evaluate_bessel_series_49 x + 49`. -/
theorem evaluate_bessel_series_49_succ (x : Nat) : evaluate_bessel_series_49 (x + 1) = evaluate_bessel_series_49 x + 49 := by
  dsimp [evaluate_bessel_series_49]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem evaluate_bessel_series_49_strict_mono {x y : Nat} (h : x < y) : evaluate_bessel_series_49 x < evaluate_bessel_series_49 y := by
  dsimp [evaluate_bessel_series_49]
  omega

/-- Injectivity of `evaluate_bessel_series_49` on `Nat`. -/
theorem evaluate_bessel_series_49_injective {x y : Nat} (h : evaluate_bessel_series_49 x = evaluate_bessel_series_49 y) : x = y := by
  dsimp [evaluate_bessel_series_49] at h
  omega

/-- Factorization `evaluate_bessel_series_49 x = 49 * (x + 1)`. -/
theorem evaluate_bessel_series_49_factor (x : Nat) : evaluate_bessel_series_49 x = 49 * (x + 1) := by
  dsimp [evaluate_bessel_series_49]
  omega

/-- Divisibility: `49` divides every value of `evaluate_bessel_series_49`. -/
theorem evaluate_bessel_series_49_dvd (x : Nat) : 49 ∣ evaluate_bessel_series_49 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [evaluate_bessel_series_49]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem evaluate_bessel_series_49_mono {x y : Nat} (h : x ≤ y) : evaluate_bessel_series_49 x ≤ evaluate_bessel_series_49 y := by
  dsimp [evaluate_bessel_series_49]
  omega

#guard evaluate_bessel_series_49 0 == 49
#guard evaluate_bessel_series_49 1 == 98
#guard evaluate_bessel_series_49 2 == 147
#eval evaluate_bessel_series_49 2
