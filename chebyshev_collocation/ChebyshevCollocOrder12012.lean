/-! # Chebyshev collocation node (order 12012)
Formal Lean 4 verification for `compute_chebyshev_colloc_12012` in spectral collocation.
-/

/-- Linear recurrence model `x * 12012 + 12012` for Chebyshev collocation node order 12012. -/
def compute_chebyshev_colloc_12012 (x : Nat) : Nat :=
  x * 12012 + 12012

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_12012_pos (x : Nat) : compute_chebyshev_colloc_12012 x > 0 := by
  dsimp [compute_chebyshev_colloc_12012]
  omega

/-- Base value at zero equals `12012`. -/
theorem compute_chebyshev_colloc_12012_zero : compute_chebyshev_colloc_12012 0 = 12012 := by
  simp [compute_chebyshev_colloc_12012]

/-- Constant-step recurrence `compute_chebyshev_colloc_12012 (x + 1) = compute_chebyshev_colloc_12012 x + 12012`. -/
theorem compute_chebyshev_colloc_12012_succ (x : Nat) : compute_chebyshev_colloc_12012 (x + 1) = compute_chebyshev_colloc_12012 x + 12012 := by
  dsimp [compute_chebyshev_colloc_12012]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_12012_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_12012 x < compute_chebyshev_colloc_12012 y := by
  dsimp [compute_chebyshev_colloc_12012]
  omega

/-- Injectivity of `compute_chebyshev_colloc_12012` on `Nat`. -/
theorem compute_chebyshev_colloc_12012_injective {x y : Nat} (h : compute_chebyshev_colloc_12012 x = compute_chebyshev_colloc_12012 y) : x = y := by
  dsimp [compute_chebyshev_colloc_12012] at h
  omega

/-- Factorization `compute_chebyshev_colloc_12012 x = 12012 * (x + 1)`. -/
theorem compute_chebyshev_colloc_12012_factor (x : Nat) : compute_chebyshev_colloc_12012 x = 12012 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_12012]
  omega

/-- Divisibility: `12012` divides every value of `compute_chebyshev_colloc_12012`. -/
theorem compute_chebyshev_colloc_12012_dvd (x : Nat) : 12012 ∣ compute_chebyshev_colloc_12012 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_12012]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_chebyshev_colloc_12012_mono {x y : Nat} (h : x ≤ y) : compute_chebyshev_colloc_12012 x ≤ compute_chebyshev_colloc_12012 y := by
  dsimp [compute_chebyshev_colloc_12012]
  omega

#guard compute_chebyshev_colloc_12012 0 == 12012
#guard compute_chebyshev_colloc_12012 1 == 24024
#guard compute_chebyshev_colloc_12012 2 == 36036
#eval compute_chebyshev_colloc_12012 2
