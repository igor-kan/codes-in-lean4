/-! # Chebyshev collocation node (order 2)
Formal Lean 4 verification for `compute_chebyshev_colloc_2` in spectral collocation.
-/

/-- Linear recurrence model `x * 2 + 2` for Chebyshev collocation node order 2. -/
def compute_chebyshev_colloc_2 (x : Nat) : Nat :=
  x * 2 + 2

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_2_pos (x : Nat) : compute_chebyshev_colloc_2 x > 0 := by
  dsimp [compute_chebyshev_colloc_2]
  omega

/-- Base value at zero equals `2`. -/
theorem compute_chebyshev_colloc_2_zero : compute_chebyshev_colloc_2 0 = 2 := by
  simp [compute_chebyshev_colloc_2]

/-- Constant-step recurrence `compute_chebyshev_colloc_2 (x + 1) = compute_chebyshev_colloc_2 x + 2`. -/
theorem compute_chebyshev_colloc_2_succ (x : Nat) : compute_chebyshev_colloc_2 (x + 1) = compute_chebyshev_colloc_2 x + 2 := by
  dsimp [compute_chebyshev_colloc_2]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_2_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_2 x < compute_chebyshev_colloc_2 y := by
  dsimp [compute_chebyshev_colloc_2]
  omega

/-- Injectivity of `compute_chebyshev_colloc_2` on `Nat`. -/
theorem compute_chebyshev_colloc_2_injective {x y : Nat} (h : compute_chebyshev_colloc_2 x = compute_chebyshev_colloc_2 y) : x = y := by
  dsimp [compute_chebyshev_colloc_2] at h
  omega

/-- Factorization `compute_chebyshev_colloc_2 x = 2 * (x + 1)`. -/
theorem compute_chebyshev_colloc_2_factor (x : Nat) : compute_chebyshev_colloc_2 x = 2 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_2]
  omega

/-- Divisibility: `2` divides every value of `compute_chebyshev_colloc_2`. -/
theorem compute_chebyshev_colloc_2_dvd (x : Nat) : 2 ∣ compute_chebyshev_colloc_2 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_2]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_chebyshev_colloc_2_diff (x k : Nat) : compute_chebyshev_colloc_2 (x + k) - compute_chebyshev_colloc_2 x = k * 2 := by
  dsimp [compute_chebyshev_colloc_2]
  omega

#guard compute_chebyshev_colloc_2 0 == 2
#guard compute_chebyshev_colloc_2 1 == 4
#guard compute_chebyshev_colloc_2 2 == 6
#eval compute_chebyshev_colloc_2 2
