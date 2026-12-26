/-! # Chebyshev collocation node (order 14007)
Formal Lean 4 verification for `compute_chebyshev_colloc_14007` in spectral collocation.
-/

/-- Linear recurrence model `x * 14007 + 14007` for Chebyshev collocation node order 14007. -/
def compute_chebyshev_colloc_14007 (x : Nat) : Nat :=
  x * 14007 + 14007

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_14007_pos (x : Nat) : compute_chebyshev_colloc_14007 x > 0 := by
  dsimp [compute_chebyshev_colloc_14007]
  omega

/-- Base value at zero equals `14007`. -/
theorem compute_chebyshev_colloc_14007_zero : compute_chebyshev_colloc_14007 0 = 14007 := by
  simp [compute_chebyshev_colloc_14007]

/-- Constant-step recurrence `compute_chebyshev_colloc_14007 (x + 1) = compute_chebyshev_colloc_14007 x + 14007`. -/
theorem compute_chebyshev_colloc_14007_succ (x : Nat) : compute_chebyshev_colloc_14007 (x + 1) = compute_chebyshev_colloc_14007 x + 14007 := by
  dsimp [compute_chebyshev_colloc_14007]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_14007_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_14007 x < compute_chebyshev_colloc_14007 y := by
  dsimp [compute_chebyshev_colloc_14007]
  omega

/-- Injectivity of `compute_chebyshev_colloc_14007` on `Nat`. -/
theorem compute_chebyshev_colloc_14007_injective {x y : Nat} (h : compute_chebyshev_colloc_14007 x = compute_chebyshev_colloc_14007 y) : x = y := by
  dsimp [compute_chebyshev_colloc_14007] at h
  omega

/-- Factorization `compute_chebyshev_colloc_14007 x = 14007 * (x + 1)`. -/
theorem compute_chebyshev_colloc_14007_factor (x : Nat) : compute_chebyshev_colloc_14007 x = 14007 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_14007]
  omega

/-- Divisibility: `14007` divides every value of `compute_chebyshev_colloc_14007`. -/
theorem compute_chebyshev_colloc_14007_dvd (x : Nat) : 14007 ∣ compute_chebyshev_colloc_14007 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_14007]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_chebyshev_colloc_14007_mono {x y : Nat} (h : x ≤ y) : compute_chebyshev_colloc_14007 x ≤ compute_chebyshev_colloc_14007 y := by
  dsimp [compute_chebyshev_colloc_14007]
  omega

#guard compute_chebyshev_colloc_14007 0 == 14007
#guard compute_chebyshev_colloc_14007 1 == 28014
#guard compute_chebyshev_colloc_14007 2 == 42021
#eval compute_chebyshev_colloc_14007 2
