/-! # incomplete gamma series term (order 8)
Formal Lean 4 verification for `compute_gamma_incomplete_8` in special functions.
-/

/-- Linear recurrence model `x * 8 + 8` for incomplete gamma series term order 8. -/
def compute_gamma_incomplete_8 (x : Nat) : Nat :=
  x * 8 + 8

/-- Positivity for every natural input. -/
theorem compute_gamma_incomplete_8_pos (x : Nat) : compute_gamma_incomplete_8 x > 0 := by
  dsimp [compute_gamma_incomplete_8]
  omega

/-- Base value at zero equals `8`. -/
theorem compute_gamma_incomplete_8_zero : compute_gamma_incomplete_8 0 = 8 := by
  simp [compute_gamma_incomplete_8]

/-- Constant-step recurrence `compute_gamma_incomplete_8 (x + 1) = compute_gamma_incomplete_8 x + 8`. -/
theorem compute_gamma_incomplete_8_succ (x : Nat) : compute_gamma_incomplete_8 (x + 1) = compute_gamma_incomplete_8 x + 8 := by
  dsimp [compute_gamma_incomplete_8]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_gamma_incomplete_8_strict_mono {x y : Nat} (h : x < y) : compute_gamma_incomplete_8 x < compute_gamma_incomplete_8 y := by
  dsimp [compute_gamma_incomplete_8]
  omega

/-- Injectivity of `compute_gamma_incomplete_8` on `Nat`. -/
theorem compute_gamma_incomplete_8_injective {x y : Nat} (h : compute_gamma_incomplete_8 x = compute_gamma_incomplete_8 y) : x = y := by
  dsimp [compute_gamma_incomplete_8] at h
  omega

/-- Factorization `compute_gamma_incomplete_8 x = 8 * (x + 1)`. -/
theorem compute_gamma_incomplete_8_factor (x : Nat) : compute_gamma_incomplete_8 x = 8 * (x + 1) := by
  dsimp [compute_gamma_incomplete_8]
  omega

/-- Divisibility: `8` divides every value of `compute_gamma_incomplete_8`. -/
theorem compute_gamma_incomplete_8_dvd (x : Nat) : 8 ∣ compute_gamma_incomplete_8 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_gamma_incomplete_8]
  omega

/-- Two-point sum linearity. -/
theorem compute_gamma_incomplete_8_sum (x y : Nat) : compute_gamma_incomplete_8 x + compute_gamma_incomplete_8 y = (x + y) * 8 + 16 := by
  dsimp [compute_gamma_incomplete_8]
  omega

#guard compute_gamma_incomplete_8 0 == 8
#guard compute_gamma_incomplete_8 1 == 16
#guard compute_gamma_incomplete_8 2 == 24
#eval compute_gamma_incomplete_8 2
