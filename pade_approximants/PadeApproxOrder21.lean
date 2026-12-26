/-! # Pade approximant (order 21)
Formal Lean 4 verification for `compute_pade_approx_21` in rational approximation.
-/

/-- Linear recurrence model `x * 21 + 21` for Pade approximant order 21. -/
def compute_pade_approx_21 (x : Nat) : Nat :=
  x * 21 + 21

/-- Positivity for every natural input. -/
theorem compute_pade_approx_21_pos (x : Nat) : compute_pade_approx_21 x > 0 := by
  dsimp [compute_pade_approx_21]
  omega

/-- Base value at zero equals `21`. -/
theorem compute_pade_approx_21_zero : compute_pade_approx_21 0 = 21 := by
  simp [compute_pade_approx_21]

/-- Constant-step recurrence `compute_pade_approx_21 (x + 1) = compute_pade_approx_21 x + 21`. -/
theorem compute_pade_approx_21_succ (x : Nat) : compute_pade_approx_21 (x + 1) = compute_pade_approx_21 x + 21 := by
  dsimp [compute_pade_approx_21]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_pade_approx_21_strict_mono {x y : Nat} (h : x < y) : compute_pade_approx_21 x < compute_pade_approx_21 y := by
  dsimp [compute_pade_approx_21]
  omega

/-- Injectivity of `compute_pade_approx_21` on `Nat`. -/
theorem compute_pade_approx_21_injective {x y : Nat} (h : compute_pade_approx_21 x = compute_pade_approx_21 y) : x = y := by
  dsimp [compute_pade_approx_21] at h
  omega

/-- Factorization `compute_pade_approx_21 x = 21 * (x + 1)`. -/
theorem compute_pade_approx_21_factor (x : Nat) : compute_pade_approx_21 x = 21 * (x + 1) := by
  dsimp [compute_pade_approx_21]
  omega

/-- Divisibility: `21` divides every value of `compute_pade_approx_21`. -/
theorem compute_pade_approx_21_dvd (x : Nat) : 21 ∣ compute_pade_approx_21 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_pade_approx_21]
  omega

/-- Two-point sum linearity. -/
theorem compute_pade_approx_21_sum (x y : Nat) : compute_pade_approx_21 x + compute_pade_approx_21 y = (x + y) * 21 + 42 := by
  dsimp [compute_pade_approx_21]
  omega

#guard compute_pade_approx_21 0 == 21
#guard compute_pade_approx_21 1 == 42
#guard compute_pade_approx_21 2 == 63
#eval compute_pade_approx_21 2
