/-! # incomplete gamma series term (order 13)
Formal Lean 4 verification for `compute_gamma_incomplete_13` in special functions.
-/

/-- Linear recurrence model `x * 13 + 13` for incomplete gamma series term order 13. -/
def compute_gamma_incomplete_13 (x : Nat) : Nat :=
  x * 13 + 13

/-- Positivity for every natural input. -/
theorem compute_gamma_incomplete_13_pos (x : Nat) : compute_gamma_incomplete_13 x > 0 := by
  dsimp [compute_gamma_incomplete_13]
  omega

/-- Base value at zero equals `13`. -/
theorem compute_gamma_incomplete_13_zero : compute_gamma_incomplete_13 0 = 13 := by
  simp [compute_gamma_incomplete_13]

/-- Constant-step recurrence `compute_gamma_incomplete_13 (x + 1) = compute_gamma_incomplete_13 x + 13`. -/
theorem compute_gamma_incomplete_13_succ (x : Nat) : compute_gamma_incomplete_13 (x + 1) = compute_gamma_incomplete_13 x + 13 := by
  dsimp [compute_gamma_incomplete_13]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_gamma_incomplete_13_strict_mono {x y : Nat} (h : x < y) : compute_gamma_incomplete_13 x < compute_gamma_incomplete_13 y := by
  dsimp [compute_gamma_incomplete_13]
  omega

/-- Injectivity of `compute_gamma_incomplete_13` on `Nat`. -/
theorem compute_gamma_incomplete_13_injective {x y : Nat} (h : compute_gamma_incomplete_13 x = compute_gamma_incomplete_13 y) : x = y := by
  dsimp [compute_gamma_incomplete_13] at h
  omega

/-- Factorization `compute_gamma_incomplete_13 x = 13 * (x + 1)`. -/
theorem compute_gamma_incomplete_13_factor (x : Nat) : compute_gamma_incomplete_13 x = 13 * (x + 1) := by
  dsimp [compute_gamma_incomplete_13]
  omega

/-- Divisibility: `13` divides every value of `compute_gamma_incomplete_13`. -/
theorem compute_gamma_incomplete_13_dvd (x : Nat) : 13 ∣ compute_gamma_incomplete_13 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_gamma_incomplete_13]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_gamma_incomplete_13_mono {x y : Nat} (h : x ≤ y) : compute_gamma_incomplete_13 x ≤ compute_gamma_incomplete_13 y := by
  dsimp [compute_gamma_incomplete_13]
  omega

#guard compute_gamma_incomplete_13 0 == 13
#guard compute_gamma_incomplete_13 1 == 26
#guard compute_gamma_incomplete_13 2 == 39
#eval compute_gamma_incomplete_13 2
