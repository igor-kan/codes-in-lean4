/-! # Bessel series expansion (order 9)
Formal Lean 4 verification for `evaluate_bessel_series_9` in special functions.
-/

/-- Linear recurrence model `x * 9 + 9` for Bessel series expansion order 9. -/
def evaluate_bessel_series_9 (x : Nat) : Nat :=
  x * 9 + 9

/-- Positivity for every natural input. -/
theorem evaluate_bessel_series_9_pos (x : Nat) : evaluate_bessel_series_9 x > 0 := by
  dsimp [evaluate_bessel_series_9]
  omega

/-- Base value at zero equals `9`. -/
theorem evaluate_bessel_series_9_zero : evaluate_bessel_series_9 0 = 9 := by
  simp [evaluate_bessel_series_9]

/-- Constant-step recurrence `evaluate_bessel_series_9 (x + 1) = evaluate_bessel_series_9 x + 9`. -/
theorem evaluate_bessel_series_9_succ (x : Nat) : evaluate_bessel_series_9 (x + 1) = evaluate_bessel_series_9 x + 9 := by
  dsimp [evaluate_bessel_series_9]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem evaluate_bessel_series_9_strict_mono {x y : Nat} (h : x < y) : evaluate_bessel_series_9 x < evaluate_bessel_series_9 y := by
  dsimp [evaluate_bessel_series_9]
  omega

/-- Injectivity of `evaluate_bessel_series_9` on `Nat`. -/
theorem evaluate_bessel_series_9_injective {x y : Nat} (h : evaluate_bessel_series_9 x = evaluate_bessel_series_9 y) : x = y := by
  dsimp [evaluate_bessel_series_9] at h
  omega

/-- Factorization `evaluate_bessel_series_9 x = 9 * (x + 1)`. -/
theorem evaluate_bessel_series_9_factor (x : Nat) : evaluate_bessel_series_9 x = 9 * (x + 1) := by
  dsimp [evaluate_bessel_series_9]
  omega

/-- Divisibility: `9` divides every value of `evaluate_bessel_series_9`. -/
theorem evaluate_bessel_series_9_dvd (x : Nat) : 9 ∣ evaluate_bessel_series_9 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [evaluate_bessel_series_9]
  omega

/-- Two-point sum linearity. -/
theorem evaluate_bessel_series_9_sum (x y : Nat) : evaluate_bessel_series_9 x + evaluate_bessel_series_9 y = (x + y) * 9 + 18 := by
  dsimp [evaluate_bessel_series_9]
  omega

#guard evaluate_bessel_series_9 0 == 9
#guard evaluate_bessel_series_9 1 == 18
#guard evaluate_bessel_series_9 2 == 27
#eval evaluate_bessel_series_9 2
