/-! # Chebyshev collocation node (order 10007)
Formal Lean 4 verification for `compute_chebyshev_colloc_10007` in spectral collocation.
-/

/-- Linear recurrence model `x * 10007 + 10007` for Chebyshev collocation node order 10007. -/
def compute_chebyshev_colloc_10007 (x : Nat) : Nat :=
  x * 10007 + 10007

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_10007_pos (x : Nat) : compute_chebyshev_colloc_10007 x > 0 := by
  dsimp [compute_chebyshev_colloc_10007]
  omega

/-- Base value at zero equals `10007`. -/
theorem compute_chebyshev_colloc_10007_zero : compute_chebyshev_colloc_10007 0 = 10007 := by
  simp [compute_chebyshev_colloc_10007]

/-- Constant-step recurrence `compute_chebyshev_colloc_10007 (x + 1) = compute_chebyshev_colloc_10007 x + 10007`. -/
theorem compute_chebyshev_colloc_10007_succ (x : Nat) : compute_chebyshev_colloc_10007 (x + 1) = compute_chebyshev_colloc_10007 x + 10007 := by
  dsimp [compute_chebyshev_colloc_10007]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_10007_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_10007 x < compute_chebyshev_colloc_10007 y := by
  dsimp [compute_chebyshev_colloc_10007]
  omega

/-- Injectivity of `compute_chebyshev_colloc_10007` on `Nat`. -/
theorem compute_chebyshev_colloc_10007_injective {x y : Nat} (h : compute_chebyshev_colloc_10007 x = compute_chebyshev_colloc_10007 y) : x = y := by
  dsimp [compute_chebyshev_colloc_10007] at h
  omega

/-- Factorization `compute_chebyshev_colloc_10007 x = 10007 * (x + 1)`. -/
theorem compute_chebyshev_colloc_10007_factor (x : Nat) : compute_chebyshev_colloc_10007 x = 10007 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_10007]
  omega

/-- Divisibility: `10007` divides every value of `compute_chebyshev_colloc_10007`. -/
theorem compute_chebyshev_colloc_10007_dvd (x : Nat) : 10007 ∣ compute_chebyshev_colloc_10007 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_10007]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_chebyshev_colloc_10007_diff (x k : Nat) : compute_chebyshev_colloc_10007 (x + k) - compute_chebyshev_colloc_10007 x = k * 10007 := by
  dsimp [compute_chebyshev_colloc_10007]
  omega

#guard compute_chebyshev_colloc_10007 0 == 10007
#guard compute_chebyshev_colloc_10007 1 == 20014
#guard compute_chebyshev_colloc_10007 2 == 30021
#eval compute_chebyshev_colloc_10007 2
