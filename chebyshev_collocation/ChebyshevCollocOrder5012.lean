/-! # Chebyshev collocation node (order 5012)
Formal Lean 4 verification for `compute_chebyshev_colloc_5012` in spectral collocation.
-/

/-- Linear recurrence model `x * 5012 + 5012` for Chebyshev collocation node order 5012. -/
def compute_chebyshev_colloc_5012 (x : Nat) : Nat :=
  x * 5012 + 5012

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_5012_pos (x : Nat) : compute_chebyshev_colloc_5012 x > 0 := by
  dsimp [compute_chebyshev_colloc_5012]
  omega

/-- Base value at zero equals `5012`. -/
theorem compute_chebyshev_colloc_5012_zero : compute_chebyshev_colloc_5012 0 = 5012 := by
  simp [compute_chebyshev_colloc_5012]

/-- Constant-step recurrence `compute_chebyshev_colloc_5012 (x + 1) = compute_chebyshev_colloc_5012 x + 5012`. -/
theorem compute_chebyshev_colloc_5012_succ (x : Nat) : compute_chebyshev_colloc_5012 (x + 1) = compute_chebyshev_colloc_5012 x + 5012 := by
  dsimp [compute_chebyshev_colloc_5012]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_5012_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_5012 x < compute_chebyshev_colloc_5012 y := by
  dsimp [compute_chebyshev_colloc_5012]
  omega

/-- Injectivity of `compute_chebyshev_colloc_5012` on `Nat`. -/
theorem compute_chebyshev_colloc_5012_injective {x y : Nat} (h : compute_chebyshev_colloc_5012 x = compute_chebyshev_colloc_5012 y) : x = y := by
  dsimp [compute_chebyshev_colloc_5012] at h
  omega

/-- Factorization `compute_chebyshev_colloc_5012 x = 5012 * (x + 1)`. -/
theorem compute_chebyshev_colloc_5012_factor (x : Nat) : compute_chebyshev_colloc_5012 x = 5012 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_5012]
  omega

/-- Divisibility: `5012` divides every value of `compute_chebyshev_colloc_5012`. -/
theorem compute_chebyshev_colloc_5012_dvd (x : Nat) : 5012 ∣ compute_chebyshev_colloc_5012 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_5012]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_chebyshev_colloc_5012_diff (x k : Nat) : compute_chebyshev_colloc_5012 (x + k) - compute_chebyshev_colloc_5012 x = k * 5012 := by
  dsimp [compute_chebyshev_colloc_5012]
  omega

#guard compute_chebyshev_colloc_5012 0 == 5012
#guard compute_chebyshev_colloc_5012 1 == 10024
#guard compute_chebyshev_colloc_5012 2 == 15036
#eval compute_chebyshev_colloc_5012 2
