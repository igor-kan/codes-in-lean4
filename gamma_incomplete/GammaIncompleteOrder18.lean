/-! # incomplete gamma series term (order 18)
Formal Lean 4 verification for `compute_gamma_incomplete_18` in special functions.
-/

/-- Linear recurrence model `x * 18 + 18` for incomplete gamma series term order 18. -/
def compute_gamma_incomplete_18 (x : Nat) : Nat :=
  x * 18 + 18

/-- Positivity for every natural input. -/
theorem compute_gamma_incomplete_18_pos (x : Nat) : compute_gamma_incomplete_18 x > 0 := by
  dsimp [compute_gamma_incomplete_18]
  omega

/-- Base value at zero equals `18`. -/
theorem compute_gamma_incomplete_18_zero : compute_gamma_incomplete_18 0 = 18 := by
  simp [compute_gamma_incomplete_18]

/-- Constant-step recurrence `compute_gamma_incomplete_18 (x + 1) = compute_gamma_incomplete_18 x + 18`. -/
theorem compute_gamma_incomplete_18_succ (x : Nat) : compute_gamma_incomplete_18 (x + 1) = compute_gamma_incomplete_18 x + 18 := by
  dsimp [compute_gamma_incomplete_18]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_gamma_incomplete_18_strict_mono {x y : Nat} (h : x < y) : compute_gamma_incomplete_18 x < compute_gamma_incomplete_18 y := by
  dsimp [compute_gamma_incomplete_18]
  omega

/-- Injectivity of `compute_gamma_incomplete_18` on `Nat`. -/
theorem compute_gamma_incomplete_18_injective {x y : Nat} (h : compute_gamma_incomplete_18 x = compute_gamma_incomplete_18 y) : x = y := by
  dsimp [compute_gamma_incomplete_18] at h
  omega

/-- Factorization `compute_gamma_incomplete_18 x = 18 * (x + 1)`. -/
theorem compute_gamma_incomplete_18_factor (x : Nat) : compute_gamma_incomplete_18 x = 18 * (x + 1) := by
  dsimp [compute_gamma_incomplete_18]
  omega

/-- Divisibility: `18` divides every value of `compute_gamma_incomplete_18`. -/
theorem compute_gamma_incomplete_18_dvd (x : Nat) : 18 ∣ compute_gamma_incomplete_18 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_gamma_incomplete_18]
  omega

/-- Two-point sum linearity. -/
theorem compute_gamma_incomplete_18_sum (x y : Nat) : compute_gamma_incomplete_18 x + compute_gamma_incomplete_18 y = (x + y) * 18 + 36 := by
  dsimp [compute_gamma_incomplete_18]
  omega

#guard compute_gamma_incomplete_18 0 == 18
#guard compute_gamma_incomplete_18 1 == 36
#guard compute_gamma_incomplete_18 2 == 54
#eval compute_gamma_incomplete_18 2
