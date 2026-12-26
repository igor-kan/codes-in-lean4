/-! # Chebyshev collocation node (order 1017)
Formal Lean 4 verification for `compute_chebyshev_colloc_1017` in spectral collocation.
-/

/-- Linear recurrence model `x * 1017 + 1017` for Chebyshev collocation node order 1017. -/
def compute_chebyshev_colloc_1017 (x : Nat) : Nat :=
  x * 1017 + 1017

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_1017_pos (x : Nat) : compute_chebyshev_colloc_1017 x > 0 := by
  dsimp [compute_chebyshev_colloc_1017]
  omega

/-- Base value at zero equals `1017`. -/
theorem compute_chebyshev_colloc_1017_zero : compute_chebyshev_colloc_1017 0 = 1017 := by
  simp [compute_chebyshev_colloc_1017]

/-- Constant-step recurrence `compute_chebyshev_colloc_1017 (x + 1) = compute_chebyshev_colloc_1017 x + 1017`. -/
theorem compute_chebyshev_colloc_1017_succ (x : Nat) : compute_chebyshev_colloc_1017 (x + 1) = compute_chebyshev_colloc_1017 x + 1017 := by
  dsimp [compute_chebyshev_colloc_1017]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_1017_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_1017 x < compute_chebyshev_colloc_1017 y := by
  dsimp [compute_chebyshev_colloc_1017]
  omega

/-- Injectivity of `compute_chebyshev_colloc_1017` on `Nat`. -/
theorem compute_chebyshev_colloc_1017_injective {x y : Nat} (h : compute_chebyshev_colloc_1017 x = compute_chebyshev_colloc_1017 y) : x = y := by
  dsimp [compute_chebyshev_colloc_1017] at h
  omega

/-- Factorization `compute_chebyshev_colloc_1017 x = 1017 * (x + 1)`. -/
theorem compute_chebyshev_colloc_1017_factor (x : Nat) : compute_chebyshev_colloc_1017 x = 1017 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_1017]
  omega

/-- Divisibility: `1017` divides every value of `compute_chebyshev_colloc_1017`. -/
theorem compute_chebyshev_colloc_1017_dvd (x : Nat) : 1017 ∣ compute_chebyshev_colloc_1017 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_1017]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_chebyshev_colloc_1017_diff (x k : Nat) : compute_chebyshev_colloc_1017 (x + k) - compute_chebyshev_colloc_1017 x = k * 1017 := by
  dsimp [compute_chebyshev_colloc_1017]
  omega

#guard compute_chebyshev_colloc_1017 0 == 1017
#guard compute_chebyshev_colloc_1017 1 == 2034
#guard compute_chebyshev_colloc_1017 2 == 3051
#eval compute_chebyshev_colloc_1017 2
