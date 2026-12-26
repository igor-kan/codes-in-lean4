/-! # Chebyshev collocation node (order 12007)
Formal Lean 4 verification for `compute_chebyshev_colloc_12007` in spectral collocation.
-/

/-- Linear recurrence model `x * 12007 + 12007` for Chebyshev collocation node order 12007. -/
def compute_chebyshev_colloc_12007 (x : Nat) : Nat :=
  x * 12007 + 12007

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_12007_pos (x : Nat) : compute_chebyshev_colloc_12007 x > 0 := by
  dsimp [compute_chebyshev_colloc_12007]
  omega

/-- Base value at zero equals `12007`. -/
theorem compute_chebyshev_colloc_12007_zero : compute_chebyshev_colloc_12007 0 = 12007 := by
  simp [compute_chebyshev_colloc_12007]

/-- Constant-step recurrence `compute_chebyshev_colloc_12007 (x + 1) = compute_chebyshev_colloc_12007 x + 12007`. -/
theorem compute_chebyshev_colloc_12007_succ (x : Nat) : compute_chebyshev_colloc_12007 (x + 1) = compute_chebyshev_colloc_12007 x + 12007 := by
  dsimp [compute_chebyshev_colloc_12007]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_12007_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_12007 x < compute_chebyshev_colloc_12007 y := by
  dsimp [compute_chebyshev_colloc_12007]
  omega

/-- Injectivity of `compute_chebyshev_colloc_12007` on `Nat`. -/
theorem compute_chebyshev_colloc_12007_injective {x y : Nat} (h : compute_chebyshev_colloc_12007 x = compute_chebyshev_colloc_12007 y) : x = y := by
  dsimp [compute_chebyshev_colloc_12007] at h
  omega

/-- Factorization `compute_chebyshev_colloc_12007 x = 12007 * (x + 1)`. -/
theorem compute_chebyshev_colloc_12007_factor (x : Nat) : compute_chebyshev_colloc_12007 x = 12007 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_12007]
  omega

/-- Divisibility: `12007` divides every value of `compute_chebyshev_colloc_12007`. -/
theorem compute_chebyshev_colloc_12007_dvd (x : Nat) : 12007 ∣ compute_chebyshev_colloc_12007 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_12007]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_chebyshev_colloc_12007_diff (x k : Nat) : compute_chebyshev_colloc_12007 (x + k) - compute_chebyshev_colloc_12007 x = k * 12007 := by
  dsimp [compute_chebyshev_colloc_12007]
  omega

#guard compute_chebyshev_colloc_12007 0 == 12007
#guard compute_chebyshev_colloc_12007 1 == 24014
#guard compute_chebyshev_colloc_12007 2 == 36021
#eval compute_chebyshev_colloc_12007 2
