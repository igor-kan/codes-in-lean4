/-! # Chebyshev collocation node (order 8012)
Formal Lean 4 verification for `compute_chebyshev_colloc_8012` in spectral collocation.
-/

/-- Linear recurrence model `x * 8012 + 8012` for Chebyshev collocation node order 8012. -/
def compute_chebyshev_colloc_8012 (x : Nat) : Nat :=
  x * 8012 + 8012

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_8012_pos (x : Nat) : compute_chebyshev_colloc_8012 x > 0 := by
  dsimp [compute_chebyshev_colloc_8012]
  omega

/-- Base value at zero equals `8012`. -/
theorem compute_chebyshev_colloc_8012_zero : compute_chebyshev_colloc_8012 0 = 8012 := by
  simp [compute_chebyshev_colloc_8012]

/-- Constant-step recurrence `compute_chebyshev_colloc_8012 (x + 1) = compute_chebyshev_colloc_8012 x + 8012`. -/
theorem compute_chebyshev_colloc_8012_succ (x : Nat) : compute_chebyshev_colloc_8012 (x + 1) = compute_chebyshev_colloc_8012 x + 8012 := by
  dsimp [compute_chebyshev_colloc_8012]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_8012_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_8012 x < compute_chebyshev_colloc_8012 y := by
  dsimp [compute_chebyshev_colloc_8012]
  omega

/-- Injectivity of `compute_chebyshev_colloc_8012` on `Nat`. -/
theorem compute_chebyshev_colloc_8012_injective {x y : Nat} (h : compute_chebyshev_colloc_8012 x = compute_chebyshev_colloc_8012 y) : x = y := by
  dsimp [compute_chebyshev_colloc_8012] at h
  omega

/-- Factorization `compute_chebyshev_colloc_8012 x = 8012 * (x + 1)`. -/
theorem compute_chebyshev_colloc_8012_factor (x : Nat) : compute_chebyshev_colloc_8012 x = 8012 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_8012]
  omega

/-- Divisibility: `8012` divides every value of `compute_chebyshev_colloc_8012`. -/
theorem compute_chebyshev_colloc_8012_dvd (x : Nat) : 8012 ∣ compute_chebyshev_colloc_8012 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_8012]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_chebyshev_colloc_8012_diff (x k : Nat) : compute_chebyshev_colloc_8012 (x + k) - compute_chebyshev_colloc_8012 x = k * 8012 := by
  dsimp [compute_chebyshev_colloc_8012]
  omega

#guard compute_chebyshev_colloc_8012 0 == 8012
#guard compute_chebyshev_colloc_8012 1 == 16024
#guard compute_chebyshev_colloc_8012 2 == 24036
#eval compute_chebyshev_colloc_8012 2
