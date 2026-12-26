/-! # Chebyshev collocation node (order 9007)
Formal Lean 4 verification for `compute_chebyshev_colloc_9007` in spectral collocation.
-/

/-- Linear recurrence model `x * 9007 + 9007` for Chebyshev collocation node order 9007. -/
def compute_chebyshev_colloc_9007 (x : Nat) : Nat :=
  x * 9007 + 9007

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_9007_pos (x : Nat) : compute_chebyshev_colloc_9007 x > 0 := by
  dsimp [compute_chebyshev_colloc_9007]
  omega

/-- Base value at zero equals `9007`. -/
theorem compute_chebyshev_colloc_9007_zero : compute_chebyshev_colloc_9007 0 = 9007 := by
  simp [compute_chebyshev_colloc_9007]

/-- Constant-step recurrence `compute_chebyshev_colloc_9007 (x + 1) = compute_chebyshev_colloc_9007 x + 9007`. -/
theorem compute_chebyshev_colloc_9007_succ (x : Nat) : compute_chebyshev_colloc_9007 (x + 1) = compute_chebyshev_colloc_9007 x + 9007 := by
  dsimp [compute_chebyshev_colloc_9007]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_9007_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_9007 x < compute_chebyshev_colloc_9007 y := by
  dsimp [compute_chebyshev_colloc_9007]
  omega

/-- Injectivity of `compute_chebyshev_colloc_9007` on `Nat`. -/
theorem compute_chebyshev_colloc_9007_injective {x y : Nat} (h : compute_chebyshev_colloc_9007 x = compute_chebyshev_colloc_9007 y) : x = y := by
  dsimp [compute_chebyshev_colloc_9007] at h
  omega

/-- Factorization `compute_chebyshev_colloc_9007 x = 9007 * (x + 1)`. -/
theorem compute_chebyshev_colloc_9007_factor (x : Nat) : compute_chebyshev_colloc_9007 x = 9007 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_9007]
  omega

/-- Divisibility: `9007` divides every value of `compute_chebyshev_colloc_9007`. -/
theorem compute_chebyshev_colloc_9007_dvd (x : Nat) : 9007 ∣ compute_chebyshev_colloc_9007 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_9007]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_chebyshev_colloc_9007_mono {x y : Nat} (h : x ≤ y) : compute_chebyshev_colloc_9007 x ≤ compute_chebyshev_colloc_9007 y := by
  dsimp [compute_chebyshev_colloc_9007]
  omega

#guard compute_chebyshev_colloc_9007 0 == 9007
#guard compute_chebyshev_colloc_9007 1 == 18014
#guard compute_chebyshev_colloc_9007 2 == 27021
#eval compute_chebyshev_colloc_9007 2
