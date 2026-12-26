/-! # Chebyshev collocation node (order 4012)
Formal Lean 4 verification for `compute_chebyshev_colloc_4012` in spectral collocation.
-/

/-- Linear recurrence model `x * 4012 + 4012` for Chebyshev collocation node order 4012. -/
def compute_chebyshev_colloc_4012 (x : Nat) : Nat :=
  x * 4012 + 4012

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_4012_pos (x : Nat) : compute_chebyshev_colloc_4012 x > 0 := by
  dsimp [compute_chebyshev_colloc_4012]
  omega

/-- Base value at zero equals `4012`. -/
theorem compute_chebyshev_colloc_4012_zero : compute_chebyshev_colloc_4012 0 = 4012 := by
  simp [compute_chebyshev_colloc_4012]

/-- Constant-step recurrence `compute_chebyshev_colloc_4012 (x + 1) = compute_chebyshev_colloc_4012 x + 4012`. -/
theorem compute_chebyshev_colloc_4012_succ (x : Nat) : compute_chebyshev_colloc_4012 (x + 1) = compute_chebyshev_colloc_4012 x + 4012 := by
  dsimp [compute_chebyshev_colloc_4012]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_4012_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_4012 x < compute_chebyshev_colloc_4012 y := by
  dsimp [compute_chebyshev_colloc_4012]
  omega

/-- Injectivity of `compute_chebyshev_colloc_4012` on `Nat`. -/
theorem compute_chebyshev_colloc_4012_injective {x y : Nat} (h : compute_chebyshev_colloc_4012 x = compute_chebyshev_colloc_4012 y) : x = y := by
  dsimp [compute_chebyshev_colloc_4012] at h
  omega

/-- Factorization `compute_chebyshev_colloc_4012 x = 4012 * (x + 1)`. -/
theorem compute_chebyshev_colloc_4012_factor (x : Nat) : compute_chebyshev_colloc_4012 x = 4012 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_4012]
  omega

/-- Divisibility: `4012` divides every value of `compute_chebyshev_colloc_4012`. -/
theorem compute_chebyshev_colloc_4012_dvd (x : Nat) : 4012 ∣ compute_chebyshev_colloc_4012 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_4012]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_chebyshev_colloc_4012_diff (x k : Nat) : compute_chebyshev_colloc_4012 (x + k) - compute_chebyshev_colloc_4012 x = k * 4012 := by
  dsimp [compute_chebyshev_colloc_4012]
  omega

#guard compute_chebyshev_colloc_4012 0 == 4012
#guard compute_chebyshev_colloc_4012 1 == 8024
#guard compute_chebyshev_colloc_4012 2 == 12036
#eval compute_chebyshev_colloc_4012 2
