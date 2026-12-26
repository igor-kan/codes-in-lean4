/-! # Chebyshev collocation node (order 3007)
Formal Lean 4 verification for `compute_chebyshev_colloc_3007` in spectral collocation.
-/

/-- Linear recurrence model `x * 3007 + 3007` for Chebyshev collocation node order 3007. -/
def compute_chebyshev_colloc_3007 (x : Nat) : Nat :=
  x * 3007 + 3007

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_3007_pos (x : Nat) : compute_chebyshev_colloc_3007 x > 0 := by
  dsimp [compute_chebyshev_colloc_3007]
  omega

/-- Base value at zero equals `3007`. -/
theorem compute_chebyshev_colloc_3007_zero : compute_chebyshev_colloc_3007 0 = 3007 := by
  simp [compute_chebyshev_colloc_3007]

/-- Constant-step recurrence `compute_chebyshev_colloc_3007 (x + 1) = compute_chebyshev_colloc_3007 x + 3007`. -/
theorem compute_chebyshev_colloc_3007_succ (x : Nat) : compute_chebyshev_colloc_3007 (x + 1) = compute_chebyshev_colloc_3007 x + 3007 := by
  dsimp [compute_chebyshev_colloc_3007]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_3007_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_3007 x < compute_chebyshev_colloc_3007 y := by
  dsimp [compute_chebyshev_colloc_3007]
  omega

/-- Injectivity of `compute_chebyshev_colloc_3007` on `Nat`. -/
theorem compute_chebyshev_colloc_3007_injective {x y : Nat} (h : compute_chebyshev_colloc_3007 x = compute_chebyshev_colloc_3007 y) : x = y := by
  dsimp [compute_chebyshev_colloc_3007] at h
  omega

/-- Factorization `compute_chebyshev_colloc_3007 x = 3007 * (x + 1)`. -/
theorem compute_chebyshev_colloc_3007_factor (x : Nat) : compute_chebyshev_colloc_3007 x = 3007 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_3007]
  omega

/-- Divisibility: `3007` divides every value of `compute_chebyshev_colloc_3007`. -/
theorem compute_chebyshev_colloc_3007_dvd (x : Nat) : 3007 ∣ compute_chebyshev_colloc_3007 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_3007]
  omega

/-- Two-point sum linearity. -/
theorem compute_chebyshev_colloc_3007_sum (x y : Nat) : compute_chebyshev_colloc_3007 x + compute_chebyshev_colloc_3007 y = (x + y) * 3007 + 6014 := by
  dsimp [compute_chebyshev_colloc_3007]
  omega

#guard compute_chebyshev_colloc_3007 0 == 3007
#guard compute_chebyshev_colloc_3007 1 == 6014
#guard compute_chebyshev_colloc_3007 2 == 9021
#eval compute_chebyshev_colloc_3007 2
