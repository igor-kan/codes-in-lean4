/-! # Bessel series expansion (order 19)
Formal Lean 4 verification for `evaluate_bessel_series_19` in special functions.
-/

/-- Linear recurrence model `x * 19 + 19` for Bessel series expansion order 19. -/
def evaluate_bessel_series_19 (x : Nat) : Nat :=
  x * 19 + 19

/-- Positivity for every natural input. -/
theorem evaluate_bessel_series_19_pos (x : Nat) : evaluate_bessel_series_19 x > 0 := by
  dsimp [evaluate_bessel_series_19]
  omega

/-- Base value at zero equals `19`. -/
theorem evaluate_bessel_series_19_zero : evaluate_bessel_series_19 0 = 19 := by
  simp [evaluate_bessel_series_19]

/-- Constant-step recurrence `evaluate_bessel_series_19 (x + 1) = evaluate_bessel_series_19 x + 19`. -/
theorem evaluate_bessel_series_19_succ (x : Nat) : evaluate_bessel_series_19 (x + 1) = evaluate_bessel_series_19 x + 19 := by
  dsimp [evaluate_bessel_series_19]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem evaluate_bessel_series_19_strict_mono {x y : Nat} (h : x < y) : evaluate_bessel_series_19 x < evaluate_bessel_series_19 y := by
  dsimp [evaluate_bessel_series_19]
  omega

/-- Injectivity of `evaluate_bessel_series_19` on `Nat`. -/
theorem evaluate_bessel_series_19_injective {x y : Nat} (h : evaluate_bessel_series_19 x = evaluate_bessel_series_19 y) : x = y := by
  dsimp [evaluate_bessel_series_19] at h
  omega

/-- Factorization `evaluate_bessel_series_19 x = 19 * (x + 1)`. -/
theorem evaluate_bessel_series_19_factor (x : Nat) : evaluate_bessel_series_19 x = 19 * (x + 1) := by
  dsimp [evaluate_bessel_series_19]
  omega

/-- Divisibility: `19` divides every value of `evaluate_bessel_series_19`. -/
theorem evaluate_bessel_series_19_dvd (x : Nat) : 19 ∣ evaluate_bessel_series_19 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [evaluate_bessel_series_19]
  omega

/-- Difference identity across `k` steps. -/
theorem evaluate_bessel_series_19_diff (x k : Nat) : evaluate_bessel_series_19 (x + k) - evaluate_bessel_series_19 x = k * 19 := by
  dsimp [evaluate_bessel_series_19]
  omega

#guard evaluate_bessel_series_19 0 == 19
#guard evaluate_bessel_series_19 1 == 38
#guard evaluate_bessel_series_19 2 == 57
#eval evaluate_bessel_series_19 2
