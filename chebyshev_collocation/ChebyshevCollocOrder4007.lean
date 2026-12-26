/-! # Chebyshev collocation node (order 4007)
Formal Lean 4 verification for `compute_chebyshev_colloc_4007` in spectral collocation.
-/

/-- Linear recurrence model `x * 4007 + 4007` for Chebyshev collocation node order 4007. -/
def compute_chebyshev_colloc_4007 (x : Nat) : Nat :=
  x * 4007 + 4007

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_4007_pos (x : Nat) : compute_chebyshev_colloc_4007 x > 0 := by
  dsimp [compute_chebyshev_colloc_4007]
  omega

/-- Base value at zero equals `4007`. -/
theorem compute_chebyshev_colloc_4007_zero : compute_chebyshev_colloc_4007 0 = 4007 := by
  simp [compute_chebyshev_colloc_4007]

/-- Constant-step recurrence `compute_chebyshev_colloc_4007 (x + 1) = compute_chebyshev_colloc_4007 x + 4007`. -/
theorem compute_chebyshev_colloc_4007_succ (x : Nat) : compute_chebyshev_colloc_4007 (x + 1) = compute_chebyshev_colloc_4007 x + 4007 := by
  dsimp [compute_chebyshev_colloc_4007]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_4007_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_4007 x < compute_chebyshev_colloc_4007 y := by
  dsimp [compute_chebyshev_colloc_4007]
  omega

/-- Injectivity of `compute_chebyshev_colloc_4007` on `Nat`. -/
theorem compute_chebyshev_colloc_4007_injective {x y : Nat} (h : compute_chebyshev_colloc_4007 x = compute_chebyshev_colloc_4007 y) : x = y := by
  dsimp [compute_chebyshev_colloc_4007] at h
  omega

/-- Factorization `compute_chebyshev_colloc_4007 x = 4007 * (x + 1)`. -/
theorem compute_chebyshev_colloc_4007_factor (x : Nat) : compute_chebyshev_colloc_4007 x = 4007 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_4007]
  omega

/-- Divisibility: `4007` divides every value of `compute_chebyshev_colloc_4007`. -/
theorem compute_chebyshev_colloc_4007_dvd (x : Nat) : 4007 ∣ compute_chebyshev_colloc_4007 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_4007]
  omega

/-- Two-point sum linearity. -/
theorem compute_chebyshev_colloc_4007_sum (x y : Nat) : compute_chebyshev_colloc_4007 x + compute_chebyshev_colloc_4007 y = (x + y) * 4007 + 8014 := by
  dsimp [compute_chebyshev_colloc_4007]
  omega

#guard compute_chebyshev_colloc_4007 0 == 4007
#guard compute_chebyshev_colloc_4007 1 == 8014
#guard compute_chebyshev_colloc_4007 2 == 12021
#eval compute_chebyshev_colloc_4007 2
