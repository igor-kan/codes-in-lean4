/-! # Chebyshev collocation node (order 5022)
Formal Lean 4 verification for `compute_chebyshev_colloc_5022` in spectral collocation.
-/

/-- Linear recurrence model `x * 5022 + 5022` for Chebyshev collocation node order 5022. -/
def compute_chebyshev_colloc_5022 (x : Nat) : Nat :=
  x * 5022 + 5022

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_5022_pos (x : Nat) : compute_chebyshev_colloc_5022 x > 0 := by
  dsimp [compute_chebyshev_colloc_5022]
  omega

/-- Base value at zero equals `5022`. -/
theorem compute_chebyshev_colloc_5022_zero : compute_chebyshev_colloc_5022 0 = 5022 := by
  simp [compute_chebyshev_colloc_5022]

/-- Constant-step recurrence `compute_chebyshev_colloc_5022 (x + 1) = compute_chebyshev_colloc_5022 x + 5022`. -/
theorem compute_chebyshev_colloc_5022_succ (x : Nat) : compute_chebyshev_colloc_5022 (x + 1) = compute_chebyshev_colloc_5022 x + 5022 := by
  dsimp [compute_chebyshev_colloc_5022]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_5022_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_5022 x < compute_chebyshev_colloc_5022 y := by
  dsimp [compute_chebyshev_colloc_5022]
  omega

/-- Injectivity of `compute_chebyshev_colloc_5022` on `Nat`. -/
theorem compute_chebyshev_colloc_5022_injective {x y : Nat} (h : compute_chebyshev_colloc_5022 x = compute_chebyshev_colloc_5022 y) : x = y := by
  dsimp [compute_chebyshev_colloc_5022] at h
  omega

/-- Factorization `compute_chebyshev_colloc_5022 x = 5022 * (x + 1)`. -/
theorem compute_chebyshev_colloc_5022_factor (x : Nat) : compute_chebyshev_colloc_5022 x = 5022 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_5022]
  omega

/-- Divisibility: `5022` divides every value of `compute_chebyshev_colloc_5022`. -/
theorem compute_chebyshev_colloc_5022_dvd (x : Nat) : 5022 ∣ compute_chebyshev_colloc_5022 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_5022]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_chebyshev_colloc_5022_diff (x k : Nat) : compute_chebyshev_colloc_5022 (x + k) - compute_chebyshev_colloc_5022 x = k * 5022 := by
  dsimp [compute_chebyshev_colloc_5022]
  omega

#guard compute_chebyshev_colloc_5022 0 == 5022
#guard compute_chebyshev_colloc_5022 1 == 10044
#guard compute_chebyshev_colloc_5022 2 == 15066
#eval compute_chebyshev_colloc_5022 2
