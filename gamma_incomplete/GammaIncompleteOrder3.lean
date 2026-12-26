/-! # incomplete gamma series term (order 3)
Formal Lean 4 verification for `compute_gamma_incomplete_3` in special functions.
-/

/-- Linear recurrence model `x * 3 + 3` for incomplete gamma series term order 3. -/
def compute_gamma_incomplete_3 (x : Nat) : Nat :=
  x * 3 + 3

/-- Positivity for every natural input. -/
theorem compute_gamma_incomplete_3_pos (x : Nat) : compute_gamma_incomplete_3 x > 0 := by
  dsimp [compute_gamma_incomplete_3]
  omega

/-- Base value at zero equals `3`. -/
theorem compute_gamma_incomplete_3_zero : compute_gamma_incomplete_3 0 = 3 := by
  simp [compute_gamma_incomplete_3]

/-- Constant-step recurrence `compute_gamma_incomplete_3 (x + 1) = compute_gamma_incomplete_3 x + 3`. -/
theorem compute_gamma_incomplete_3_succ (x : Nat) : compute_gamma_incomplete_3 (x + 1) = compute_gamma_incomplete_3 x + 3 := by
  dsimp [compute_gamma_incomplete_3]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_gamma_incomplete_3_strict_mono {x y : Nat} (h : x < y) : compute_gamma_incomplete_3 x < compute_gamma_incomplete_3 y := by
  dsimp [compute_gamma_incomplete_3]
  omega

/-- Injectivity of `compute_gamma_incomplete_3` on `Nat`. -/
theorem compute_gamma_incomplete_3_injective {x y : Nat} (h : compute_gamma_incomplete_3 x = compute_gamma_incomplete_3 y) : x = y := by
  dsimp [compute_gamma_incomplete_3] at h
  omega

/-- Factorization `compute_gamma_incomplete_3 x = 3 * (x + 1)`. -/
theorem compute_gamma_incomplete_3_factor (x : Nat) : compute_gamma_incomplete_3 x = 3 * (x + 1) := by
  dsimp [compute_gamma_incomplete_3]
  omega

/-- Divisibility: `3` divides every value of `compute_gamma_incomplete_3`. -/
theorem compute_gamma_incomplete_3_dvd (x : Nat) : 3 ∣ compute_gamma_incomplete_3 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_gamma_incomplete_3]
  omega

/-- Two-point sum linearity. -/
theorem compute_gamma_incomplete_3_sum (x y : Nat) : compute_gamma_incomplete_3 x + compute_gamma_incomplete_3 y = (x + y) * 3 + 6 := by
  dsimp [compute_gamma_incomplete_3]
  omega

#guard compute_gamma_incomplete_3 0 == 3
#guard compute_gamma_incomplete_3 1 == 6
#guard compute_gamma_incomplete_3 2 == 9
#eval compute_gamma_incomplete_3 2
