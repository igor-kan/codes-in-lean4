/-! # Chebyshev collocation node (order 14017)
Formal Lean 4 verification for `compute_chebyshev_colloc_14017` in spectral collocation.
-/

/-- Linear recurrence model `x * 14017 + 14017` for Chebyshev collocation node order 14017. -/
def compute_chebyshev_colloc_14017 (x : Nat) : Nat :=
  x * 14017 + 14017

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_14017_pos (x : Nat) : compute_chebyshev_colloc_14017 x > 0 := by
  dsimp [compute_chebyshev_colloc_14017]
  omega

/-- Base value at zero equals `14017`. -/
theorem compute_chebyshev_colloc_14017_zero : compute_chebyshev_colloc_14017 0 = 14017 := by
  simp [compute_chebyshev_colloc_14017]

/-- Constant-step recurrence `compute_chebyshev_colloc_14017 (x + 1) = compute_chebyshev_colloc_14017 x + 14017`. -/
theorem compute_chebyshev_colloc_14017_succ (x : Nat) : compute_chebyshev_colloc_14017 (x + 1) = compute_chebyshev_colloc_14017 x + 14017 := by
  dsimp [compute_chebyshev_colloc_14017]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_14017_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_14017 x < compute_chebyshev_colloc_14017 y := by
  dsimp [compute_chebyshev_colloc_14017]
  omega

/-- Injectivity of `compute_chebyshev_colloc_14017` on `Nat`. -/
theorem compute_chebyshev_colloc_14017_injective {x y : Nat} (h : compute_chebyshev_colloc_14017 x = compute_chebyshev_colloc_14017 y) : x = y := by
  dsimp [compute_chebyshev_colloc_14017] at h
  omega

/-- Factorization `compute_chebyshev_colloc_14017 x = 14017 * (x + 1)`. -/
theorem compute_chebyshev_colloc_14017_factor (x : Nat) : compute_chebyshev_colloc_14017 x = 14017 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_14017]
  omega

/-- Divisibility: `14017` divides every value of `compute_chebyshev_colloc_14017`. -/
theorem compute_chebyshev_colloc_14017_dvd (x : Nat) : 14017 ∣ compute_chebyshev_colloc_14017 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_14017]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_chebyshev_colloc_14017_diff (x k : Nat) : compute_chebyshev_colloc_14017 (x + k) - compute_chebyshev_colloc_14017 x = k * 14017 := by
  dsimp [compute_chebyshev_colloc_14017]
  omega

#guard compute_chebyshev_colloc_14017 0 == 14017
#guard compute_chebyshev_colloc_14017 1 == 28034
#guard compute_chebyshev_colloc_14017 2 == 42051
#eval compute_chebyshev_colloc_14017 2
