/-! # Chebyshev collocation node (order 1007)
Formal Lean 4 verification for `compute_chebyshev_colloc_1007` in spectral collocation.
-/

/-- Linear recurrence model `x * 1007 + 1007` for Chebyshev collocation node order 1007. -/
def compute_chebyshev_colloc_1007 (x : Nat) : Nat :=
  x * 1007 + 1007

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_1007_pos (x : Nat) : compute_chebyshev_colloc_1007 x > 0 := by
  dsimp [compute_chebyshev_colloc_1007]
  omega

/-- Base value at zero equals `1007`. -/
theorem compute_chebyshev_colloc_1007_zero : compute_chebyshev_colloc_1007 0 = 1007 := by
  simp [compute_chebyshev_colloc_1007]

/-- Constant-step recurrence `compute_chebyshev_colloc_1007 (x + 1) = compute_chebyshev_colloc_1007 x + 1007`. -/
theorem compute_chebyshev_colloc_1007_succ (x : Nat) : compute_chebyshev_colloc_1007 (x + 1) = compute_chebyshev_colloc_1007 x + 1007 := by
  dsimp [compute_chebyshev_colloc_1007]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_1007_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_1007 x < compute_chebyshev_colloc_1007 y := by
  dsimp [compute_chebyshev_colloc_1007]
  omega

/-- Injectivity of `compute_chebyshev_colloc_1007` on `Nat`. -/
theorem compute_chebyshev_colloc_1007_injective {x y : Nat} (h : compute_chebyshev_colloc_1007 x = compute_chebyshev_colloc_1007 y) : x = y := by
  dsimp [compute_chebyshev_colloc_1007] at h
  omega

/-- Factorization `compute_chebyshev_colloc_1007 x = 1007 * (x + 1)`. -/
theorem compute_chebyshev_colloc_1007_factor (x : Nat) : compute_chebyshev_colloc_1007 x = 1007 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_1007]
  omega

/-- Divisibility: `1007` divides every value of `compute_chebyshev_colloc_1007`. -/
theorem compute_chebyshev_colloc_1007_dvd (x : Nat) : 1007 ∣ compute_chebyshev_colloc_1007 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_1007]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_chebyshev_colloc_1007_mono {x y : Nat} (h : x ≤ y) : compute_chebyshev_colloc_1007 x ≤ compute_chebyshev_colloc_1007 y := by
  dsimp [compute_chebyshev_colloc_1007]
  omega

#guard compute_chebyshev_colloc_1007 0 == 1007
#guard compute_chebyshev_colloc_1007 1 == 2014
#guard compute_chebyshev_colloc_1007 2 == 3021
#eval compute_chebyshev_colloc_1007 2
