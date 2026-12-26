/-! # Bessel series expansion (order 4)
Formal Lean 4 verification for `evaluate_bessel_series_4` in special functions.
-/

/-- Linear recurrence model `x * 4 + 4` for Bessel series expansion order 4. -/
def evaluate_bessel_series_4 (x : Nat) : Nat :=
  x * 4 + 4

/-- Positivity for every natural input. -/
theorem evaluate_bessel_series_4_pos (x : Nat) : evaluate_bessel_series_4 x > 0 := by
  dsimp [evaluate_bessel_series_4]
  omega

/-- Base value at zero equals `4`. -/
theorem evaluate_bessel_series_4_zero : evaluate_bessel_series_4 0 = 4 := by
  simp [evaluate_bessel_series_4]

/-- Constant-step recurrence `evaluate_bessel_series_4 (x + 1) = evaluate_bessel_series_4 x + 4`. -/
theorem evaluate_bessel_series_4_succ (x : Nat) : evaluate_bessel_series_4 (x + 1) = evaluate_bessel_series_4 x + 4 := by
  dsimp [evaluate_bessel_series_4]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem evaluate_bessel_series_4_strict_mono {x y : Nat} (h : x < y) : evaluate_bessel_series_4 x < evaluate_bessel_series_4 y := by
  dsimp [evaluate_bessel_series_4]
  omega

/-- Injectivity of `evaluate_bessel_series_4` on `Nat`. -/
theorem evaluate_bessel_series_4_injective {x y : Nat} (h : evaluate_bessel_series_4 x = evaluate_bessel_series_4 y) : x = y := by
  dsimp [evaluate_bessel_series_4] at h
  omega

/-- Factorization `evaluate_bessel_series_4 x = 4 * (x + 1)`. -/
theorem evaluate_bessel_series_4_factor (x : Nat) : evaluate_bessel_series_4 x = 4 * (x + 1) := by
  dsimp [evaluate_bessel_series_4]
  omega

/-- Divisibility: `4` divides every value of `evaluate_bessel_series_4`. -/
theorem evaluate_bessel_series_4_dvd (x : Nat) : 4 ∣ evaluate_bessel_series_4 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [evaluate_bessel_series_4]
  omega

/-- Two-point sum linearity. -/
theorem evaluate_bessel_series_4_sum (x y : Nat) : evaluate_bessel_series_4 x + evaluate_bessel_series_4 y = (x + y) * 4 + 8 := by
  dsimp [evaluate_bessel_series_4]
  omega

#guard evaluate_bessel_series_4 0 == 4
#guard evaluate_bessel_series_4 1 == 8
#guard evaluate_bessel_series_4 2 == 12
#eval evaluate_bessel_series_4 2
