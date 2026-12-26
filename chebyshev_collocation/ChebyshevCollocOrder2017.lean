/-! # Chebyshev collocation node (order 2017)
Formal Lean 4 verification for `compute_chebyshev_colloc_2017` in spectral collocation.
-/

/-- Linear recurrence model `x * 2017 + 2017` for Chebyshev collocation node order 2017. -/
def compute_chebyshev_colloc_2017 (x : Nat) : Nat :=
  x * 2017 + 2017

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_2017_pos (x : Nat) : compute_chebyshev_colloc_2017 x > 0 := by
  dsimp [compute_chebyshev_colloc_2017]
  omega

/-- Base value at zero equals `2017`. -/
theorem compute_chebyshev_colloc_2017_zero : compute_chebyshev_colloc_2017 0 = 2017 := by
  simp [compute_chebyshev_colloc_2017]

/-- Constant-step recurrence `compute_chebyshev_colloc_2017 (x + 1) = compute_chebyshev_colloc_2017 x + 2017`. -/
theorem compute_chebyshev_colloc_2017_succ (x : Nat) : compute_chebyshev_colloc_2017 (x + 1) = compute_chebyshev_colloc_2017 x + 2017 := by
  dsimp [compute_chebyshev_colloc_2017]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_2017_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_2017 x < compute_chebyshev_colloc_2017 y := by
  dsimp [compute_chebyshev_colloc_2017]
  omega

/-- Injectivity of `compute_chebyshev_colloc_2017` on `Nat`. -/
theorem compute_chebyshev_colloc_2017_injective {x y : Nat} (h : compute_chebyshev_colloc_2017 x = compute_chebyshev_colloc_2017 y) : x = y := by
  dsimp [compute_chebyshev_colloc_2017] at h
  omega

/-- Factorization `compute_chebyshev_colloc_2017 x = 2017 * (x + 1)`. -/
theorem compute_chebyshev_colloc_2017_factor (x : Nat) : compute_chebyshev_colloc_2017 x = 2017 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_2017]
  omega

/-- Divisibility: `2017` divides every value of `compute_chebyshev_colloc_2017`. -/
theorem compute_chebyshev_colloc_2017_dvd (x : Nat) : 2017 ∣ compute_chebyshev_colloc_2017 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_2017]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_chebyshev_colloc_2017_mono {x y : Nat} (h : x ≤ y) : compute_chebyshev_colloc_2017 x ≤ compute_chebyshev_colloc_2017 y := by
  dsimp [compute_chebyshev_colloc_2017]
  omega

#guard compute_chebyshev_colloc_2017 0 == 2017
#guard compute_chebyshev_colloc_2017 1 == 4034
#guard compute_chebyshev_colloc_2017 2 == 6051
#eval compute_chebyshev_colloc_2017 2
