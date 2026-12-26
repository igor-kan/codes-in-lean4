/-! # Chebyshev collocation node (order 10012)
Formal Lean 4 verification for `compute_chebyshev_colloc_10012` in spectral collocation.
-/

/-- Linear recurrence model `x * 10012 + 10012` for Chebyshev collocation node order 10012. -/
def compute_chebyshev_colloc_10012 (x : Nat) : Nat :=
  x * 10012 + 10012

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_10012_pos (x : Nat) : compute_chebyshev_colloc_10012 x > 0 := by
  dsimp [compute_chebyshev_colloc_10012]
  omega

/-- Base value at zero equals `10012`. -/
theorem compute_chebyshev_colloc_10012_zero : compute_chebyshev_colloc_10012 0 = 10012 := by
  simp [compute_chebyshev_colloc_10012]

/-- Constant-step recurrence `compute_chebyshev_colloc_10012 (x + 1) = compute_chebyshev_colloc_10012 x + 10012`. -/
theorem compute_chebyshev_colloc_10012_succ (x : Nat) : compute_chebyshev_colloc_10012 (x + 1) = compute_chebyshev_colloc_10012 x + 10012 := by
  dsimp [compute_chebyshev_colloc_10012]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_10012_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_10012 x < compute_chebyshev_colloc_10012 y := by
  dsimp [compute_chebyshev_colloc_10012]
  omega

/-- Injectivity of `compute_chebyshev_colloc_10012` on `Nat`. -/
theorem compute_chebyshev_colloc_10012_injective {x y : Nat} (h : compute_chebyshev_colloc_10012 x = compute_chebyshev_colloc_10012 y) : x = y := by
  dsimp [compute_chebyshev_colloc_10012] at h
  omega

/-- Factorization `compute_chebyshev_colloc_10012 x = 10012 * (x + 1)`. -/
theorem compute_chebyshev_colloc_10012_factor (x : Nat) : compute_chebyshev_colloc_10012 x = 10012 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_10012]
  omega

/-- Divisibility: `10012` divides every value of `compute_chebyshev_colloc_10012`. -/
theorem compute_chebyshev_colloc_10012_dvd (x : Nat) : 10012 ∣ compute_chebyshev_colloc_10012 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_10012]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_chebyshev_colloc_10012_mono {x y : Nat} (h : x ≤ y) : compute_chebyshev_colloc_10012 x ≤ compute_chebyshev_colloc_10012 y := by
  dsimp [compute_chebyshev_colloc_10012]
  omega

#guard compute_chebyshev_colloc_10012 0 == 10012
#guard compute_chebyshev_colloc_10012 1 == 20024
#guard compute_chebyshev_colloc_10012 2 == 30036
#eval compute_chebyshev_colloc_10012 2
