/-! # Chebyshev collocation node (order 2007)
Formal Lean 4 verification for `compute_chebyshev_colloc_2007` in spectral collocation.
-/

/-- Linear recurrence model `x * 2007 + 2007` for Chebyshev collocation node order 2007. -/
def compute_chebyshev_colloc_2007 (x : Nat) : Nat :=
  x * 2007 + 2007

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_2007_pos (x : Nat) : compute_chebyshev_colloc_2007 x > 0 := by
  dsimp [compute_chebyshev_colloc_2007]
  omega

/-- Base value at zero equals `2007`. -/
theorem compute_chebyshev_colloc_2007_zero : compute_chebyshev_colloc_2007 0 = 2007 := by
  simp [compute_chebyshev_colloc_2007]

/-- Constant-step recurrence `compute_chebyshev_colloc_2007 (x + 1) = compute_chebyshev_colloc_2007 x + 2007`. -/
theorem compute_chebyshev_colloc_2007_succ (x : Nat) : compute_chebyshev_colloc_2007 (x + 1) = compute_chebyshev_colloc_2007 x + 2007 := by
  dsimp [compute_chebyshev_colloc_2007]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_2007_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_2007 x < compute_chebyshev_colloc_2007 y := by
  dsimp [compute_chebyshev_colloc_2007]
  omega

/-- Injectivity of `compute_chebyshev_colloc_2007` on `Nat`. -/
theorem compute_chebyshev_colloc_2007_injective {x y : Nat} (h : compute_chebyshev_colloc_2007 x = compute_chebyshev_colloc_2007 y) : x = y := by
  dsimp [compute_chebyshev_colloc_2007] at h
  omega

/-- Factorization `compute_chebyshev_colloc_2007 x = 2007 * (x + 1)`. -/
theorem compute_chebyshev_colloc_2007_factor (x : Nat) : compute_chebyshev_colloc_2007 x = 2007 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_2007]
  omega

/-- Divisibility: `2007` divides every value of `compute_chebyshev_colloc_2007`. -/
theorem compute_chebyshev_colloc_2007_dvd (x : Nat) : 2007 ∣ compute_chebyshev_colloc_2007 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_2007]
  omega

/-- Two-point sum linearity. -/
theorem compute_chebyshev_colloc_2007_sum (x y : Nat) : compute_chebyshev_colloc_2007 x + compute_chebyshev_colloc_2007 y = (x + y) * 2007 + 4014 := by
  dsimp [compute_chebyshev_colloc_2007]
  omega

#guard compute_chebyshev_colloc_2007 0 == 2007
#guard compute_chebyshev_colloc_2007 1 == 4014
#guard compute_chebyshev_colloc_2007 2 == 6021
#eval compute_chebyshev_colloc_2007 2
