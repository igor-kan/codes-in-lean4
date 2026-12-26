/-! # Chebyshev collocation node (order 1012)
Formal Lean 4 verification for `compute_chebyshev_colloc_1012` in spectral collocation.
-/

/-- Linear recurrence model `x * 1012 + 1012` for Chebyshev collocation node order 1012. -/
def compute_chebyshev_colloc_1012 (x : Nat) : Nat :=
  x * 1012 + 1012

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_1012_pos (x : Nat) : compute_chebyshev_colloc_1012 x > 0 := by
  dsimp [compute_chebyshev_colloc_1012]
  omega

/-- Base value at zero equals `1012`. -/
theorem compute_chebyshev_colloc_1012_zero : compute_chebyshev_colloc_1012 0 = 1012 := by
  simp [compute_chebyshev_colloc_1012]

/-- Constant-step recurrence `compute_chebyshev_colloc_1012 (x + 1) = compute_chebyshev_colloc_1012 x + 1012`. -/
theorem compute_chebyshev_colloc_1012_succ (x : Nat) : compute_chebyshev_colloc_1012 (x + 1) = compute_chebyshev_colloc_1012 x + 1012 := by
  dsimp [compute_chebyshev_colloc_1012]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_1012_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_1012 x < compute_chebyshev_colloc_1012 y := by
  dsimp [compute_chebyshev_colloc_1012]
  omega

/-- Injectivity of `compute_chebyshev_colloc_1012` on `Nat`. -/
theorem compute_chebyshev_colloc_1012_injective {x y : Nat} (h : compute_chebyshev_colloc_1012 x = compute_chebyshev_colloc_1012 y) : x = y := by
  dsimp [compute_chebyshev_colloc_1012] at h
  omega

/-- Factorization `compute_chebyshev_colloc_1012 x = 1012 * (x + 1)`. -/
theorem compute_chebyshev_colloc_1012_factor (x : Nat) : compute_chebyshev_colloc_1012 x = 1012 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_1012]
  omega

/-- Divisibility: `1012` divides every value of `compute_chebyshev_colloc_1012`. -/
theorem compute_chebyshev_colloc_1012_dvd (x : Nat) : 1012 ∣ compute_chebyshev_colloc_1012 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_1012]
  omega

/-- Two-point sum linearity. -/
theorem compute_chebyshev_colloc_1012_sum (x y : Nat) : compute_chebyshev_colloc_1012 x + compute_chebyshev_colloc_1012 y = (x + y) * 1012 + 2024 := by
  dsimp [compute_chebyshev_colloc_1012]
  omega

#guard compute_chebyshev_colloc_1012 0 == 1012
#guard compute_chebyshev_colloc_1012 1 == 2024
#guard compute_chebyshev_colloc_1012 2 == 3036
#eval compute_chebyshev_colloc_1012 2
