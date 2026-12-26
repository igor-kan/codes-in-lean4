/-! # Chebyshev collocation node (order 14012)
Formal Lean 4 verification for `compute_chebyshev_colloc_14012` in spectral collocation.
-/

/-- Linear recurrence model `x * 14012 + 14012` for Chebyshev collocation node order 14012. -/
def compute_chebyshev_colloc_14012 (x : Nat) : Nat :=
  x * 14012 + 14012

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_14012_pos (x : Nat) : compute_chebyshev_colloc_14012 x > 0 := by
  dsimp [compute_chebyshev_colloc_14012]
  omega

/-- Base value at zero equals `14012`. -/
theorem compute_chebyshev_colloc_14012_zero : compute_chebyshev_colloc_14012 0 = 14012 := by
  simp [compute_chebyshev_colloc_14012]

/-- Constant-step recurrence `compute_chebyshev_colloc_14012 (x + 1) = compute_chebyshev_colloc_14012 x + 14012`. -/
theorem compute_chebyshev_colloc_14012_succ (x : Nat) : compute_chebyshev_colloc_14012 (x + 1) = compute_chebyshev_colloc_14012 x + 14012 := by
  dsimp [compute_chebyshev_colloc_14012]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_14012_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_14012 x < compute_chebyshev_colloc_14012 y := by
  dsimp [compute_chebyshev_colloc_14012]
  omega

/-- Injectivity of `compute_chebyshev_colloc_14012` on `Nat`. -/
theorem compute_chebyshev_colloc_14012_injective {x y : Nat} (h : compute_chebyshev_colloc_14012 x = compute_chebyshev_colloc_14012 y) : x = y := by
  dsimp [compute_chebyshev_colloc_14012] at h
  omega

/-- Factorization `compute_chebyshev_colloc_14012 x = 14012 * (x + 1)`. -/
theorem compute_chebyshev_colloc_14012_factor (x : Nat) : compute_chebyshev_colloc_14012 x = 14012 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_14012]
  omega

/-- Divisibility: `14012` divides every value of `compute_chebyshev_colloc_14012`. -/
theorem compute_chebyshev_colloc_14012_dvd (x : Nat) : 14012 ∣ compute_chebyshev_colloc_14012 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_14012]
  omega

/-- Two-point sum linearity. -/
theorem compute_chebyshev_colloc_14012_sum (x y : Nat) : compute_chebyshev_colloc_14012 x + compute_chebyshev_colloc_14012 y = (x + y) * 14012 + 28024 := by
  dsimp [compute_chebyshev_colloc_14012]
  omega

#guard compute_chebyshev_colloc_14012 0 == 14012
#guard compute_chebyshev_colloc_14012 1 == 28024
#guard compute_chebyshev_colloc_14012 2 == 42036
#eval compute_chebyshev_colloc_14012 2
