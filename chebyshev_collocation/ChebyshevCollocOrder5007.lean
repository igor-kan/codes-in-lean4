/-! # Chebyshev collocation node (order 5007)
Formal Lean 4 verification for `compute_chebyshev_colloc_5007` in spectral collocation.
-/

/-- Linear recurrence model `x * 5007 + 5007` for Chebyshev collocation node order 5007. -/
def compute_chebyshev_colloc_5007 (x : Nat) : Nat :=
  x * 5007 + 5007

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_5007_pos (x : Nat) : compute_chebyshev_colloc_5007 x > 0 := by
  dsimp [compute_chebyshev_colloc_5007]
  omega

/-- Base value at zero equals `5007`. -/
theorem compute_chebyshev_colloc_5007_zero : compute_chebyshev_colloc_5007 0 = 5007 := by
  simp [compute_chebyshev_colloc_5007]

/-- Constant-step recurrence `compute_chebyshev_colloc_5007 (x + 1) = compute_chebyshev_colloc_5007 x + 5007`. -/
theorem compute_chebyshev_colloc_5007_succ (x : Nat) : compute_chebyshev_colloc_5007 (x + 1) = compute_chebyshev_colloc_5007 x + 5007 := by
  dsimp [compute_chebyshev_colloc_5007]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_5007_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_5007 x < compute_chebyshev_colloc_5007 y := by
  dsimp [compute_chebyshev_colloc_5007]
  omega

/-- Injectivity of `compute_chebyshev_colloc_5007` on `Nat`. -/
theorem compute_chebyshev_colloc_5007_injective {x y : Nat} (h : compute_chebyshev_colloc_5007 x = compute_chebyshev_colloc_5007 y) : x = y := by
  dsimp [compute_chebyshev_colloc_5007] at h
  omega

/-- Factorization `compute_chebyshev_colloc_5007 x = 5007 * (x + 1)`. -/
theorem compute_chebyshev_colloc_5007_factor (x : Nat) : compute_chebyshev_colloc_5007 x = 5007 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_5007]
  omega

/-- Divisibility: `5007` divides every value of `compute_chebyshev_colloc_5007`. -/
theorem compute_chebyshev_colloc_5007_dvd (x : Nat) : 5007 ∣ compute_chebyshev_colloc_5007 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_5007]
  omega

/-- Two-point sum linearity. -/
theorem compute_chebyshev_colloc_5007_sum (x y : Nat) : compute_chebyshev_colloc_5007 x + compute_chebyshev_colloc_5007 y = (x + y) * 5007 + 10014 := by
  dsimp [compute_chebyshev_colloc_5007]
  omega

#guard compute_chebyshev_colloc_5007 0 == 5007
#guard compute_chebyshev_colloc_5007 1 == 10014
#guard compute_chebyshev_colloc_5007 2 == 15021
#eval compute_chebyshev_colloc_5007 2
