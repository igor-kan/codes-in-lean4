/-! # Chebyshev collocation node (order 9017)
Formal Lean 4 verification for `compute_chebyshev_colloc_9017` in spectral collocation.
-/

/-- Linear recurrence model `x * 9017 + 9017` for Chebyshev collocation node order 9017. -/
def compute_chebyshev_colloc_9017 (x : Nat) : Nat :=
  x * 9017 + 9017

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_9017_pos (x : Nat) : compute_chebyshev_colloc_9017 x > 0 := by
  dsimp [compute_chebyshev_colloc_9017]
  omega

/-- Base value at zero equals `9017`. -/
theorem compute_chebyshev_colloc_9017_zero : compute_chebyshev_colloc_9017 0 = 9017 := by
  simp [compute_chebyshev_colloc_9017]

/-- Constant-step recurrence `compute_chebyshev_colloc_9017 (x + 1) = compute_chebyshev_colloc_9017 x + 9017`. -/
theorem compute_chebyshev_colloc_9017_succ (x : Nat) : compute_chebyshev_colloc_9017 (x + 1) = compute_chebyshev_colloc_9017 x + 9017 := by
  dsimp [compute_chebyshev_colloc_9017]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_9017_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_9017 x < compute_chebyshev_colloc_9017 y := by
  dsimp [compute_chebyshev_colloc_9017]
  omega

/-- Injectivity of `compute_chebyshev_colloc_9017` on `Nat`. -/
theorem compute_chebyshev_colloc_9017_injective {x y : Nat} (h : compute_chebyshev_colloc_9017 x = compute_chebyshev_colloc_9017 y) : x = y := by
  dsimp [compute_chebyshev_colloc_9017] at h
  omega

/-- Factorization `compute_chebyshev_colloc_9017 x = 9017 * (x + 1)`. -/
theorem compute_chebyshev_colloc_9017_factor (x : Nat) : compute_chebyshev_colloc_9017 x = 9017 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_9017]
  omega

/-- Divisibility: `9017` divides every value of `compute_chebyshev_colloc_9017`. -/
theorem compute_chebyshev_colloc_9017_dvd (x : Nat) : 9017 ∣ compute_chebyshev_colloc_9017 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_9017]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_chebyshev_colloc_9017_diff (x k : Nat) : compute_chebyshev_colloc_9017 (x + k) - compute_chebyshev_colloc_9017 x = k * 9017 := by
  dsimp [compute_chebyshev_colloc_9017]
  omega

#guard compute_chebyshev_colloc_9017 0 == 9017
#guard compute_chebyshev_colloc_9017 1 == 18034
#guard compute_chebyshev_colloc_9017 2 == 27051
#eval compute_chebyshev_colloc_9017 2
