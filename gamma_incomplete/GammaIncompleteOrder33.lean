/-! # incomplete gamma series term (order 33)
Formal Lean 4 verification for `compute_gamma_incomplete_33` in special functions.
-/

/-- Linear recurrence model `x * 33 + 33` for incomplete gamma series term order 33. -/
def compute_gamma_incomplete_33 (x : Nat) : Nat :=
  x * 33 + 33

/-- Positivity for every natural input. -/
theorem compute_gamma_incomplete_33_pos (x : Nat) : compute_gamma_incomplete_33 x > 0 := by
  dsimp [compute_gamma_incomplete_33]
  omega

/-- Base value at zero equals `33`. -/
theorem compute_gamma_incomplete_33_zero : compute_gamma_incomplete_33 0 = 33 := by
  simp [compute_gamma_incomplete_33]

/-- Constant-step recurrence `compute_gamma_incomplete_33 (x + 1) = compute_gamma_incomplete_33 x + 33`. -/
theorem compute_gamma_incomplete_33_succ (x : Nat) : compute_gamma_incomplete_33 (x + 1) = compute_gamma_incomplete_33 x + 33 := by
  dsimp [compute_gamma_incomplete_33]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_gamma_incomplete_33_strict_mono {x y : Nat} (h : x < y) : compute_gamma_incomplete_33 x < compute_gamma_incomplete_33 y := by
  dsimp [compute_gamma_incomplete_33]
  omega

/-- Injectivity of `compute_gamma_incomplete_33` on `Nat`. -/
theorem compute_gamma_incomplete_33_injective {x y : Nat} (h : compute_gamma_incomplete_33 x = compute_gamma_incomplete_33 y) : x = y := by
  dsimp [compute_gamma_incomplete_33] at h
  omega

/-- Factorization `compute_gamma_incomplete_33 x = 33 * (x + 1)`. -/
theorem compute_gamma_incomplete_33_factor (x : Nat) : compute_gamma_incomplete_33 x = 33 * (x + 1) := by
  dsimp [compute_gamma_incomplete_33]
  omega

/-- Divisibility: `33` divides every value of `compute_gamma_incomplete_33`. -/
theorem compute_gamma_incomplete_33_dvd (x : Nat) : 33 ∣ compute_gamma_incomplete_33 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_gamma_incomplete_33]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_gamma_incomplete_33_diff (x k : Nat) : compute_gamma_incomplete_33 (x + k) - compute_gamma_incomplete_33 x = k * 33 := by
  dsimp [compute_gamma_incomplete_33]
  omega

#guard compute_gamma_incomplete_33 0 == 33
#guard compute_gamma_incomplete_33 1 == 66
#guard compute_gamma_incomplete_33 2 == 99
#eval compute_gamma_incomplete_33 2
