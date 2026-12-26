/-! # Chebyshev collocation node (order 9012)
Formal Lean 4 verification for `compute_chebyshev_colloc_9012` in spectral collocation.
-/

/-- Linear recurrence model `x * 9012 + 9012` for Chebyshev collocation node order 9012. -/
def compute_chebyshev_colloc_9012 (x : Nat) : Nat :=
  x * 9012 + 9012

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_9012_pos (x : Nat) : compute_chebyshev_colloc_9012 x > 0 := by
  dsimp [compute_chebyshev_colloc_9012]
  omega

/-- Base value at zero equals `9012`. -/
theorem compute_chebyshev_colloc_9012_zero : compute_chebyshev_colloc_9012 0 = 9012 := by
  simp [compute_chebyshev_colloc_9012]

/-- Constant-step recurrence `compute_chebyshev_colloc_9012 (x + 1) = compute_chebyshev_colloc_9012 x + 9012`. -/
theorem compute_chebyshev_colloc_9012_succ (x : Nat) : compute_chebyshev_colloc_9012 (x + 1) = compute_chebyshev_colloc_9012 x + 9012 := by
  dsimp [compute_chebyshev_colloc_9012]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_9012_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_9012 x < compute_chebyshev_colloc_9012 y := by
  dsimp [compute_chebyshev_colloc_9012]
  omega

/-- Injectivity of `compute_chebyshev_colloc_9012` on `Nat`. -/
theorem compute_chebyshev_colloc_9012_injective {x y : Nat} (h : compute_chebyshev_colloc_9012 x = compute_chebyshev_colloc_9012 y) : x = y := by
  dsimp [compute_chebyshev_colloc_9012] at h
  omega

/-- Factorization `compute_chebyshev_colloc_9012 x = 9012 * (x + 1)`. -/
theorem compute_chebyshev_colloc_9012_factor (x : Nat) : compute_chebyshev_colloc_9012 x = 9012 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_9012]
  omega

/-- Divisibility: `9012` divides every value of `compute_chebyshev_colloc_9012`. -/
theorem compute_chebyshev_colloc_9012_dvd (x : Nat) : 9012 ∣ compute_chebyshev_colloc_9012 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_9012]
  omega

/-- Two-point sum linearity. -/
theorem compute_chebyshev_colloc_9012_sum (x y : Nat) : compute_chebyshev_colloc_9012 x + compute_chebyshev_colloc_9012 y = (x + y) * 9012 + 18024 := by
  dsimp [compute_chebyshev_colloc_9012]
  omega

#guard compute_chebyshev_colloc_9012 0 == 9012
#guard compute_chebyshev_colloc_9012 1 == 18024
#guard compute_chebyshev_colloc_9012 2 == 27036
#eval compute_chebyshev_colloc_9012 2
