/-! # Chebyshev collocation node (order 8017)
Formal Lean 4 verification for `compute_chebyshev_colloc_8017` in spectral collocation.
-/

/-- Linear recurrence model `x * 8017 + 8017` for Chebyshev collocation node order 8017. -/
def compute_chebyshev_colloc_8017 (x : Nat) : Nat :=
  x * 8017 + 8017

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_8017_pos (x : Nat) : compute_chebyshev_colloc_8017 x > 0 := by
  dsimp [compute_chebyshev_colloc_8017]
  omega

/-- Base value at zero equals `8017`. -/
theorem compute_chebyshev_colloc_8017_zero : compute_chebyshev_colloc_8017 0 = 8017 := by
  simp [compute_chebyshev_colloc_8017]

/-- Constant-step recurrence `compute_chebyshev_colloc_8017 (x + 1) = compute_chebyshev_colloc_8017 x + 8017`. -/
theorem compute_chebyshev_colloc_8017_succ (x : Nat) : compute_chebyshev_colloc_8017 (x + 1) = compute_chebyshev_colloc_8017 x + 8017 := by
  dsimp [compute_chebyshev_colloc_8017]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_8017_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_8017 x < compute_chebyshev_colloc_8017 y := by
  dsimp [compute_chebyshev_colloc_8017]
  omega

/-- Injectivity of `compute_chebyshev_colloc_8017` on `Nat`. -/
theorem compute_chebyshev_colloc_8017_injective {x y : Nat} (h : compute_chebyshev_colloc_8017 x = compute_chebyshev_colloc_8017 y) : x = y := by
  dsimp [compute_chebyshev_colloc_8017] at h
  omega

/-- Factorization `compute_chebyshev_colloc_8017 x = 8017 * (x + 1)`. -/
theorem compute_chebyshev_colloc_8017_factor (x : Nat) : compute_chebyshev_colloc_8017 x = 8017 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_8017]
  omega

/-- Divisibility: `8017` divides every value of `compute_chebyshev_colloc_8017`. -/
theorem compute_chebyshev_colloc_8017_dvd (x : Nat) : 8017 ∣ compute_chebyshev_colloc_8017 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_8017]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_chebyshev_colloc_8017_mono {x y : Nat} (h : x ≤ y) : compute_chebyshev_colloc_8017 x ≤ compute_chebyshev_colloc_8017 y := by
  dsimp [compute_chebyshev_colloc_8017]
  omega

#guard compute_chebyshev_colloc_8017 0 == 8017
#guard compute_chebyshev_colloc_8017 1 == 16034
#guard compute_chebyshev_colloc_8017 2 == 24051
#eval compute_chebyshev_colloc_8017 2
