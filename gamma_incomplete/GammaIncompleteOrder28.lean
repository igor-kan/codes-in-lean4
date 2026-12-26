/-! # incomplete gamma series term (order 28)
Formal Lean 4 verification for `compute_gamma_incomplete_28` in special functions.
-/

/-- Linear recurrence model `x * 28 + 28` for incomplete gamma series term order 28. -/
def compute_gamma_incomplete_28 (x : Nat) : Nat :=
  x * 28 + 28

/-- Positivity for every natural input. -/
theorem compute_gamma_incomplete_28_pos (x : Nat) : compute_gamma_incomplete_28 x > 0 := by
  dsimp [compute_gamma_incomplete_28]
  omega

/-- Base value at zero equals `28`. -/
theorem compute_gamma_incomplete_28_zero : compute_gamma_incomplete_28 0 = 28 := by
  simp [compute_gamma_incomplete_28]

/-- Constant-step recurrence `compute_gamma_incomplete_28 (x + 1) = compute_gamma_incomplete_28 x + 28`. -/
theorem compute_gamma_incomplete_28_succ (x : Nat) : compute_gamma_incomplete_28 (x + 1) = compute_gamma_incomplete_28 x + 28 := by
  dsimp [compute_gamma_incomplete_28]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_gamma_incomplete_28_strict_mono {x y : Nat} (h : x < y) : compute_gamma_incomplete_28 x < compute_gamma_incomplete_28 y := by
  dsimp [compute_gamma_incomplete_28]
  omega

/-- Injectivity of `compute_gamma_incomplete_28` on `Nat`. -/
theorem compute_gamma_incomplete_28_injective {x y : Nat} (h : compute_gamma_incomplete_28 x = compute_gamma_incomplete_28 y) : x = y := by
  dsimp [compute_gamma_incomplete_28] at h
  omega

/-- Factorization `compute_gamma_incomplete_28 x = 28 * (x + 1)`. -/
theorem compute_gamma_incomplete_28_factor (x : Nat) : compute_gamma_incomplete_28 x = 28 * (x + 1) := by
  dsimp [compute_gamma_incomplete_28]
  omega

/-- Divisibility: `28` divides every value of `compute_gamma_incomplete_28`. -/
theorem compute_gamma_incomplete_28_dvd (x : Nat) : 28 ∣ compute_gamma_incomplete_28 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_gamma_incomplete_28]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_gamma_incomplete_28_mono {x y : Nat} (h : x ≤ y) : compute_gamma_incomplete_28 x ≤ compute_gamma_incomplete_28 y := by
  dsimp [compute_gamma_incomplete_28]
  omega

#guard compute_gamma_incomplete_28 0 == 28
#guard compute_gamma_incomplete_28 1 == 56
#guard compute_gamma_incomplete_28 2 == 84
#eval compute_gamma_incomplete_28 2
