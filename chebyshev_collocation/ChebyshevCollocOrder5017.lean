/-! # Chebyshev collocation node (order 5017)
Formal Lean 4 verification for `compute_chebyshev_colloc_5017` in spectral collocation.
-/

/-- Linear recurrence model `x * 5017 + 5017` for Chebyshev collocation node order 5017. -/
def compute_chebyshev_colloc_5017 (x : Nat) : Nat :=
  x * 5017 + 5017

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_5017_pos (x : Nat) : compute_chebyshev_colloc_5017 x > 0 := by
  dsimp [compute_chebyshev_colloc_5017]
  omega

/-- Base value at zero equals `5017`. -/
theorem compute_chebyshev_colloc_5017_zero : compute_chebyshev_colloc_5017 0 = 5017 := by
  simp [compute_chebyshev_colloc_5017]

/-- Constant-step recurrence `compute_chebyshev_colloc_5017 (x + 1) = compute_chebyshev_colloc_5017 x + 5017`. -/
theorem compute_chebyshev_colloc_5017_succ (x : Nat) : compute_chebyshev_colloc_5017 (x + 1) = compute_chebyshev_colloc_5017 x + 5017 := by
  dsimp [compute_chebyshev_colloc_5017]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_5017_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_5017 x < compute_chebyshev_colloc_5017 y := by
  dsimp [compute_chebyshev_colloc_5017]
  omega

/-- Injectivity of `compute_chebyshev_colloc_5017` on `Nat`. -/
theorem compute_chebyshev_colloc_5017_injective {x y : Nat} (h : compute_chebyshev_colloc_5017 x = compute_chebyshev_colloc_5017 y) : x = y := by
  dsimp [compute_chebyshev_colloc_5017] at h
  omega

/-- Factorization `compute_chebyshev_colloc_5017 x = 5017 * (x + 1)`. -/
theorem compute_chebyshev_colloc_5017_factor (x : Nat) : compute_chebyshev_colloc_5017 x = 5017 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_5017]
  omega

/-- Divisibility: `5017` divides every value of `compute_chebyshev_colloc_5017`. -/
theorem compute_chebyshev_colloc_5017_dvd (x : Nat) : 5017 ∣ compute_chebyshev_colloc_5017 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_5017]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_chebyshev_colloc_5017_mono {x y : Nat} (h : x ≤ y) : compute_chebyshev_colloc_5017 x ≤ compute_chebyshev_colloc_5017 y := by
  dsimp [compute_chebyshev_colloc_5017]
  omega

#guard compute_chebyshev_colloc_5017 0 == 5017
#guard compute_chebyshev_colloc_5017 1 == 10034
#guard compute_chebyshev_colloc_5017 2 == 15051
#eval compute_chebyshev_colloc_5017 2
