/-! # Chebyshev collocation node (order 3012)
Formal Lean 4 verification for `compute_chebyshev_colloc_3012` in spectral collocation.
-/

/-- Linear recurrence model `x * 3012 + 3012` for Chebyshev collocation node order 3012. -/
def compute_chebyshev_colloc_3012 (x : Nat) : Nat :=
  x * 3012 + 3012

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_3012_pos (x : Nat) : compute_chebyshev_colloc_3012 x > 0 := by
  dsimp [compute_chebyshev_colloc_3012]
  omega

/-- Base value at zero equals `3012`. -/
theorem compute_chebyshev_colloc_3012_zero : compute_chebyshev_colloc_3012 0 = 3012 := by
  simp [compute_chebyshev_colloc_3012]

/-- Constant-step recurrence `compute_chebyshev_colloc_3012 (x + 1) = compute_chebyshev_colloc_3012 x + 3012`. -/
theorem compute_chebyshev_colloc_3012_succ (x : Nat) : compute_chebyshev_colloc_3012 (x + 1) = compute_chebyshev_colloc_3012 x + 3012 := by
  dsimp [compute_chebyshev_colloc_3012]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_3012_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_3012 x < compute_chebyshev_colloc_3012 y := by
  dsimp [compute_chebyshev_colloc_3012]
  omega

/-- Injectivity of `compute_chebyshev_colloc_3012` on `Nat`. -/
theorem compute_chebyshev_colloc_3012_injective {x y : Nat} (h : compute_chebyshev_colloc_3012 x = compute_chebyshev_colloc_3012 y) : x = y := by
  dsimp [compute_chebyshev_colloc_3012] at h
  omega

/-- Factorization `compute_chebyshev_colloc_3012 x = 3012 * (x + 1)`. -/
theorem compute_chebyshev_colloc_3012_factor (x : Nat) : compute_chebyshev_colloc_3012 x = 3012 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_3012]
  omega

/-- Divisibility: `3012` divides every value of `compute_chebyshev_colloc_3012`. -/
theorem compute_chebyshev_colloc_3012_dvd (x : Nat) : 3012 ∣ compute_chebyshev_colloc_3012 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_3012]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_chebyshev_colloc_3012_diff (x k : Nat) : compute_chebyshev_colloc_3012 (x + k) - compute_chebyshev_colloc_3012 x = k * 3012 := by
  dsimp [compute_chebyshev_colloc_3012]
  omega

#guard compute_chebyshev_colloc_3012 0 == 3012
#guard compute_chebyshev_colloc_3012 1 == 6024
#guard compute_chebyshev_colloc_3012 2 == 9036
#eval compute_chebyshev_colloc_3012 2
