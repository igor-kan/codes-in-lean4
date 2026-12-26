/-! # Chebyshev collocation node (order 27)
Formal Lean 4 verification for `compute_chebyshev_colloc_27` in spectral collocation.
-/

/-- Linear recurrence model `x * 27 + 27` for Chebyshev collocation node order 27. -/
def compute_chebyshev_colloc_27 (x : Nat) : Nat :=
  x * 27 + 27

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_27_pos (x : Nat) : compute_chebyshev_colloc_27 x > 0 := by
  dsimp [compute_chebyshev_colloc_27]
  omega

/-- Base value at zero equals `27`. -/
theorem compute_chebyshev_colloc_27_zero : compute_chebyshev_colloc_27 0 = 27 := by
  simp [compute_chebyshev_colloc_27]

/-- Constant-step recurrence `compute_chebyshev_colloc_27 (x + 1) = compute_chebyshev_colloc_27 x + 27`. -/
theorem compute_chebyshev_colloc_27_succ (x : Nat) : compute_chebyshev_colloc_27 (x + 1) = compute_chebyshev_colloc_27 x + 27 := by
  dsimp [compute_chebyshev_colloc_27]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_27_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_27 x < compute_chebyshev_colloc_27 y := by
  dsimp [compute_chebyshev_colloc_27]
  omega

/-- Injectivity of `compute_chebyshev_colloc_27` on `Nat`. -/
theorem compute_chebyshev_colloc_27_injective {x y : Nat} (h : compute_chebyshev_colloc_27 x = compute_chebyshev_colloc_27 y) : x = y := by
  dsimp [compute_chebyshev_colloc_27] at h
  omega

/-- Factorization `compute_chebyshev_colloc_27 x = 27 * (x + 1)`. -/
theorem compute_chebyshev_colloc_27_factor (x : Nat) : compute_chebyshev_colloc_27 x = 27 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_27]
  omega

/-- Divisibility: `27` divides every value of `compute_chebyshev_colloc_27`. -/
theorem compute_chebyshev_colloc_27_dvd (x : Nat) : 27 ∣ compute_chebyshev_colloc_27 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_27]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_chebyshev_colloc_27_diff (x k : Nat) : compute_chebyshev_colloc_27 (x + k) - compute_chebyshev_colloc_27 x = k * 27 := by
  dsimp [compute_chebyshev_colloc_27]
  omega

#guard compute_chebyshev_colloc_27 0 == 27
#guard compute_chebyshev_colloc_27 1 == 54
#guard compute_chebyshev_colloc_27 2 == 81
#eval compute_chebyshev_colloc_27 2
