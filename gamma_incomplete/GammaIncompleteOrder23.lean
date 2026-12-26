/-! # incomplete gamma series term (order 23)
Formal Lean 4 verification for `compute_gamma_incomplete_23` in special functions.
-/

/-- Linear recurrence model `x * 23 + 23` for incomplete gamma series term order 23. -/
def compute_gamma_incomplete_23 (x : Nat) : Nat :=
  x * 23 + 23

/-- Positivity for every natural input. -/
theorem compute_gamma_incomplete_23_pos (x : Nat) : compute_gamma_incomplete_23 x > 0 := by
  dsimp [compute_gamma_incomplete_23]
  omega

/-- Base value at zero equals `23`. -/
theorem compute_gamma_incomplete_23_zero : compute_gamma_incomplete_23 0 = 23 := by
  simp [compute_gamma_incomplete_23]

/-- Constant-step recurrence `compute_gamma_incomplete_23 (x + 1) = compute_gamma_incomplete_23 x + 23`. -/
theorem compute_gamma_incomplete_23_succ (x : Nat) : compute_gamma_incomplete_23 (x + 1) = compute_gamma_incomplete_23 x + 23 := by
  dsimp [compute_gamma_incomplete_23]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_gamma_incomplete_23_strict_mono {x y : Nat} (h : x < y) : compute_gamma_incomplete_23 x < compute_gamma_incomplete_23 y := by
  dsimp [compute_gamma_incomplete_23]
  omega

/-- Injectivity of `compute_gamma_incomplete_23` on `Nat`. -/
theorem compute_gamma_incomplete_23_injective {x y : Nat} (h : compute_gamma_incomplete_23 x = compute_gamma_incomplete_23 y) : x = y := by
  dsimp [compute_gamma_incomplete_23] at h
  omega

/-- Factorization `compute_gamma_incomplete_23 x = 23 * (x + 1)`. -/
theorem compute_gamma_incomplete_23_factor (x : Nat) : compute_gamma_incomplete_23 x = 23 * (x + 1) := by
  dsimp [compute_gamma_incomplete_23]
  omega

/-- Divisibility: `23` divides every value of `compute_gamma_incomplete_23`. -/
theorem compute_gamma_incomplete_23_dvd (x : Nat) : 23 ∣ compute_gamma_incomplete_23 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_gamma_incomplete_23]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_gamma_incomplete_23_diff (x k : Nat) : compute_gamma_incomplete_23 (x + k) - compute_gamma_incomplete_23 x = k * 23 := by
  dsimp [compute_gamma_incomplete_23]
  omega

#guard compute_gamma_incomplete_23 0 == 23
#guard compute_gamma_incomplete_23 1 == 46
#guard compute_gamma_incomplete_23 2 == 69
#eval compute_gamma_incomplete_23 2
