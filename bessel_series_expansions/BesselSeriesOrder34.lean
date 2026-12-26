/-! # Bessel series expansion (order 34)
Formal Lean 4 verification for `evaluate_bessel_series_34` in special functions.
-/

/-- Linear recurrence model `x * 34 + 34` for Bessel series expansion order 34. -/
def evaluate_bessel_series_34 (x : Nat) : Nat :=
  x * 34 + 34

/-- Positivity for every natural input. -/
theorem evaluate_bessel_series_34_pos (x : Nat) : evaluate_bessel_series_34 x > 0 := by
  dsimp [evaluate_bessel_series_34]
  omega

/-- Base value at zero equals `34`. -/
theorem evaluate_bessel_series_34_zero : evaluate_bessel_series_34 0 = 34 := by
  simp [evaluate_bessel_series_34]

/-- Constant-step recurrence `evaluate_bessel_series_34 (x + 1) = evaluate_bessel_series_34 x + 34`. -/
theorem evaluate_bessel_series_34_succ (x : Nat) : evaluate_bessel_series_34 (x + 1) = evaluate_bessel_series_34 x + 34 := by
  dsimp [evaluate_bessel_series_34]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem evaluate_bessel_series_34_strict_mono {x y : Nat} (h : x < y) : evaluate_bessel_series_34 x < evaluate_bessel_series_34 y := by
  dsimp [evaluate_bessel_series_34]
  omega

/-- Injectivity of `evaluate_bessel_series_34` on `Nat`. -/
theorem evaluate_bessel_series_34_injective {x y : Nat} (h : evaluate_bessel_series_34 x = evaluate_bessel_series_34 y) : x = y := by
  dsimp [evaluate_bessel_series_34] at h
  omega

/-- Factorization `evaluate_bessel_series_34 x = 34 * (x + 1)`. -/
theorem evaluate_bessel_series_34_factor (x : Nat) : evaluate_bessel_series_34 x = 34 * (x + 1) := by
  dsimp [evaluate_bessel_series_34]
  omega

/-- Divisibility: `34` divides every value of `evaluate_bessel_series_34`. -/
theorem evaluate_bessel_series_34_dvd (x : Nat) : 34 ∣ evaluate_bessel_series_34 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [evaluate_bessel_series_34]
  omega

/-- Difference identity across `k` steps. -/
theorem evaluate_bessel_series_34_diff (x k : Nat) : evaluate_bessel_series_34 (x + k) - evaluate_bessel_series_34 x = k * 34 := by
  dsimp [evaluate_bessel_series_34]
  omega

#guard evaluate_bessel_series_34 0 == 34
#guard evaluate_bessel_series_34 1 == 68
#guard evaluate_bessel_series_34 2 == 102
#eval evaluate_bessel_series_34 2
