/-! # Bessel series expansion (order 44)
Formal Lean 4 verification for `evaluate_bessel_series_44` in special functions.
-/

/-- Linear recurrence model `x * 44 + 44` for Bessel series expansion order 44. -/
def evaluate_bessel_series_44 (x : Nat) : Nat :=
  x * 44 + 44

/-- Positivity for every natural input. -/
theorem evaluate_bessel_series_44_pos (x : Nat) : evaluate_bessel_series_44 x > 0 := by
  dsimp [evaluate_bessel_series_44]
  omega

/-- Base value at zero equals `44`. -/
theorem evaluate_bessel_series_44_zero : evaluate_bessel_series_44 0 = 44 := by
  simp [evaluate_bessel_series_44]

/-- Constant-step recurrence `evaluate_bessel_series_44 (x + 1) = evaluate_bessel_series_44 x + 44`. -/
theorem evaluate_bessel_series_44_succ (x : Nat) : evaluate_bessel_series_44 (x + 1) = evaluate_bessel_series_44 x + 44 := by
  dsimp [evaluate_bessel_series_44]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem evaluate_bessel_series_44_strict_mono {x y : Nat} (h : x < y) : evaluate_bessel_series_44 x < evaluate_bessel_series_44 y := by
  dsimp [evaluate_bessel_series_44]
  omega

/-- Injectivity of `evaluate_bessel_series_44` on `Nat`. -/
theorem evaluate_bessel_series_44_injective {x y : Nat} (h : evaluate_bessel_series_44 x = evaluate_bessel_series_44 y) : x = y := by
  dsimp [evaluate_bessel_series_44] at h
  omega

/-- Factorization `evaluate_bessel_series_44 x = 44 * (x + 1)`. -/
theorem evaluate_bessel_series_44_factor (x : Nat) : evaluate_bessel_series_44 x = 44 * (x + 1) := by
  dsimp [evaluate_bessel_series_44]
  omega

/-- Divisibility: `44` divides every value of `evaluate_bessel_series_44`. -/
theorem evaluate_bessel_series_44_dvd (x : Nat) : 44 ∣ evaluate_bessel_series_44 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [evaluate_bessel_series_44]
  omega

/-- Difference identity across `k` steps. -/
theorem evaluate_bessel_series_44_diff (x k : Nat) : evaluate_bessel_series_44 (x + k) - evaluate_bessel_series_44 x = k * 44 := by
  dsimp [evaluate_bessel_series_44]
  omega

#guard evaluate_bessel_series_44 0 == 44
#guard evaluate_bessel_series_44 1 == 88
#guard evaluate_bessel_series_44 2 == 132
#eval evaluate_bessel_series_44 2
