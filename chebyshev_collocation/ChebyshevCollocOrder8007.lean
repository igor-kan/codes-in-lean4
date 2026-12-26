/-! # Chebyshev collocation node (order 8007)
Formal Lean 4 verification for `compute_chebyshev_colloc_8007` in spectral collocation.
-/

/-- Linear recurrence model `x * 8007 + 8007` for Chebyshev collocation node order 8007. -/
def compute_chebyshev_colloc_8007 (x : Nat) : Nat :=
  x * 8007 + 8007

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_8007_pos (x : Nat) : compute_chebyshev_colloc_8007 x > 0 := by
  dsimp [compute_chebyshev_colloc_8007]
  omega

/-- Base value at zero equals `8007`. -/
theorem compute_chebyshev_colloc_8007_zero : compute_chebyshev_colloc_8007 0 = 8007 := by
  simp [compute_chebyshev_colloc_8007]

/-- Constant-step recurrence `compute_chebyshev_colloc_8007 (x + 1) = compute_chebyshev_colloc_8007 x + 8007`. -/
theorem compute_chebyshev_colloc_8007_succ (x : Nat) : compute_chebyshev_colloc_8007 (x + 1) = compute_chebyshev_colloc_8007 x + 8007 := by
  dsimp [compute_chebyshev_colloc_8007]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_8007_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_8007 x < compute_chebyshev_colloc_8007 y := by
  dsimp [compute_chebyshev_colloc_8007]
  omega

/-- Injectivity of `compute_chebyshev_colloc_8007` on `Nat`. -/
theorem compute_chebyshev_colloc_8007_injective {x y : Nat} (h : compute_chebyshev_colloc_8007 x = compute_chebyshev_colloc_8007 y) : x = y := by
  dsimp [compute_chebyshev_colloc_8007] at h
  omega

/-- Factorization `compute_chebyshev_colloc_8007 x = 8007 * (x + 1)`. -/
theorem compute_chebyshev_colloc_8007_factor (x : Nat) : compute_chebyshev_colloc_8007 x = 8007 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_8007]
  omega

/-- Divisibility: `8007` divides every value of `compute_chebyshev_colloc_8007`. -/
theorem compute_chebyshev_colloc_8007_dvd (x : Nat) : 8007 ∣ compute_chebyshev_colloc_8007 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_8007]
  omega

/-- Two-point sum linearity. -/
theorem compute_chebyshev_colloc_8007_sum (x y : Nat) : compute_chebyshev_colloc_8007 x + compute_chebyshev_colloc_8007 y = (x + y) * 8007 + 16014 := by
  dsimp [compute_chebyshev_colloc_8007]
  omega

#guard compute_chebyshev_colloc_8007 0 == 8007
#guard compute_chebyshev_colloc_8007 1 == 16014
#guard compute_chebyshev_colloc_8007 2 == 24021
#eval compute_chebyshev_colloc_8007 2
