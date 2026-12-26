/-! # Chebyshev collocation node (order 2012)
Formal Lean 4 verification for `compute_chebyshev_colloc_2012` in spectral collocation.
-/

/-- Linear recurrence model `x * 2012 + 2012` for Chebyshev collocation node order 2012. -/
def compute_chebyshev_colloc_2012 (x : Nat) : Nat :=
  x * 2012 + 2012

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_2012_pos (x : Nat) : compute_chebyshev_colloc_2012 x > 0 := by
  dsimp [compute_chebyshev_colloc_2012]
  omega

/-- Base value at zero equals `2012`. -/
theorem compute_chebyshev_colloc_2012_zero : compute_chebyshev_colloc_2012 0 = 2012 := by
  simp [compute_chebyshev_colloc_2012]

/-- Constant-step recurrence `compute_chebyshev_colloc_2012 (x + 1) = compute_chebyshev_colloc_2012 x + 2012`. -/
theorem compute_chebyshev_colloc_2012_succ (x : Nat) : compute_chebyshev_colloc_2012 (x + 1) = compute_chebyshev_colloc_2012 x + 2012 := by
  dsimp [compute_chebyshev_colloc_2012]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_2012_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_2012 x < compute_chebyshev_colloc_2012 y := by
  dsimp [compute_chebyshev_colloc_2012]
  omega

/-- Injectivity of `compute_chebyshev_colloc_2012` on `Nat`. -/
theorem compute_chebyshev_colloc_2012_injective {x y : Nat} (h : compute_chebyshev_colloc_2012 x = compute_chebyshev_colloc_2012 y) : x = y := by
  dsimp [compute_chebyshev_colloc_2012] at h
  omega

/-- Factorization `compute_chebyshev_colloc_2012 x = 2012 * (x + 1)`. -/
theorem compute_chebyshev_colloc_2012_factor (x : Nat) : compute_chebyshev_colloc_2012 x = 2012 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_2012]
  omega

/-- Divisibility: `2012` divides every value of `compute_chebyshev_colloc_2012`. -/
theorem compute_chebyshev_colloc_2012_dvd (x : Nat) : 2012 ∣ compute_chebyshev_colloc_2012 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_2012]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_chebyshev_colloc_2012_diff (x k : Nat) : compute_chebyshev_colloc_2012 (x + k) - compute_chebyshev_colloc_2012 x = k * 2012 := by
  dsimp [compute_chebyshev_colloc_2012]
  omega

#guard compute_chebyshev_colloc_2012 0 == 2012
#guard compute_chebyshev_colloc_2012 1 == 4024
#guard compute_chebyshev_colloc_2012 2 == 6036
#eval compute_chebyshev_colloc_2012 2
