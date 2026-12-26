/-! # Chebyshev collocation node (order 3017)
Formal Lean 4 verification for `compute_chebyshev_colloc_3017` in spectral collocation.
-/

/-- Linear recurrence model `x * 3017 + 3017` for Chebyshev collocation node order 3017. -/
def compute_chebyshev_colloc_3017 (x : Nat) : Nat :=
  x * 3017 + 3017

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_3017_pos (x : Nat) : compute_chebyshev_colloc_3017 x > 0 := by
  dsimp [compute_chebyshev_colloc_3017]
  omega

/-- Base value at zero equals `3017`. -/
theorem compute_chebyshev_colloc_3017_zero : compute_chebyshev_colloc_3017 0 = 3017 := by
  simp [compute_chebyshev_colloc_3017]

/-- Constant-step recurrence `compute_chebyshev_colloc_3017 (x + 1) = compute_chebyshev_colloc_3017 x + 3017`. -/
theorem compute_chebyshev_colloc_3017_succ (x : Nat) : compute_chebyshev_colloc_3017 (x + 1) = compute_chebyshev_colloc_3017 x + 3017 := by
  dsimp [compute_chebyshev_colloc_3017]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_3017_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_3017 x < compute_chebyshev_colloc_3017 y := by
  dsimp [compute_chebyshev_colloc_3017]
  omega

/-- Injectivity of `compute_chebyshev_colloc_3017` on `Nat`. -/
theorem compute_chebyshev_colloc_3017_injective {x y : Nat} (h : compute_chebyshev_colloc_3017 x = compute_chebyshev_colloc_3017 y) : x = y := by
  dsimp [compute_chebyshev_colloc_3017] at h
  omega

/-- Factorization `compute_chebyshev_colloc_3017 x = 3017 * (x + 1)`. -/
theorem compute_chebyshev_colloc_3017_factor (x : Nat) : compute_chebyshev_colloc_3017 x = 3017 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_3017]
  omega

/-- Divisibility: `3017` divides every value of `compute_chebyshev_colloc_3017`. -/
theorem compute_chebyshev_colloc_3017_dvd (x : Nat) : 3017 ∣ compute_chebyshev_colloc_3017 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_3017]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_chebyshev_colloc_3017_mono {x y : Nat} (h : x ≤ y) : compute_chebyshev_colloc_3017 x ≤ compute_chebyshev_colloc_3017 y := by
  dsimp [compute_chebyshev_colloc_3017]
  omega

#guard compute_chebyshev_colloc_3017 0 == 3017
#guard compute_chebyshev_colloc_3017 1 == 6034
#guard compute_chebyshev_colloc_3017 2 == 9051
#eval compute_chebyshev_colloc_3017 2
