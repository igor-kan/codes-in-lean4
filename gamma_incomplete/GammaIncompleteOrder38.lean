/-! # incomplete gamma series term (order 38)
Formal Lean 4 verification for `compute_gamma_incomplete_38` in special functions.
-/

/-- Linear recurrence model `x * 38 + 38` for incomplete gamma series term order 38. -/
def compute_gamma_incomplete_38 (x : Nat) : Nat :=
  x * 38 + 38

/-- Positivity for every natural input. -/
theorem compute_gamma_incomplete_38_pos (x : Nat) : compute_gamma_incomplete_38 x > 0 := by
  dsimp [compute_gamma_incomplete_38]
  omega

/-- Base value at zero equals `38`. -/
theorem compute_gamma_incomplete_38_zero : compute_gamma_incomplete_38 0 = 38 := by
  simp [compute_gamma_incomplete_38]

/-- Constant-step recurrence `compute_gamma_incomplete_38 (x + 1) = compute_gamma_incomplete_38 x + 38`. -/
theorem compute_gamma_incomplete_38_succ (x : Nat) : compute_gamma_incomplete_38 (x + 1) = compute_gamma_incomplete_38 x + 38 := by
  dsimp [compute_gamma_incomplete_38]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_gamma_incomplete_38_strict_mono {x y : Nat} (h : x < y) : compute_gamma_incomplete_38 x < compute_gamma_incomplete_38 y := by
  dsimp [compute_gamma_incomplete_38]
  omega

/-- Injectivity of `compute_gamma_incomplete_38` on `Nat`. -/
theorem compute_gamma_incomplete_38_injective {x y : Nat} (h : compute_gamma_incomplete_38 x = compute_gamma_incomplete_38 y) : x = y := by
  dsimp [compute_gamma_incomplete_38] at h
  omega

/-- Factorization `compute_gamma_incomplete_38 x = 38 * (x + 1)`. -/
theorem compute_gamma_incomplete_38_factor (x : Nat) : compute_gamma_incomplete_38 x = 38 * (x + 1) := by
  dsimp [compute_gamma_incomplete_38]
  omega

/-- Divisibility: `38` divides every value of `compute_gamma_incomplete_38`. -/
theorem compute_gamma_incomplete_38_dvd (x : Nat) : 38 ∣ compute_gamma_incomplete_38 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_gamma_incomplete_38]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_gamma_incomplete_38_mono {x y : Nat} (h : x ≤ y) : compute_gamma_incomplete_38 x ≤ compute_gamma_incomplete_38 y := by
  dsimp [compute_gamma_incomplete_38]
  omega

#guard compute_gamma_incomplete_38 0 == 38
#guard compute_gamma_incomplete_38 1 == 76
#guard compute_gamma_incomplete_38 2 == 114
#eval compute_gamma_incomplete_38 2
