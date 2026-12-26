/-! # Chebyshev collocation node (order 10017)
Formal Lean 4 verification for `compute_chebyshev_colloc_10017` in spectral collocation.
-/

/-- Linear recurrence model `x * 10017 + 10017` for Chebyshev collocation node order 10017. -/
def compute_chebyshev_colloc_10017 (x : Nat) : Nat :=
  x * 10017 + 10017

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_10017_pos (x : Nat) : compute_chebyshev_colloc_10017 x > 0 := by
  dsimp [compute_chebyshev_colloc_10017]
  omega

/-- Base value at zero equals `10017`. -/
theorem compute_chebyshev_colloc_10017_zero : compute_chebyshev_colloc_10017 0 = 10017 := by
  simp [compute_chebyshev_colloc_10017]

/-- Constant-step recurrence `compute_chebyshev_colloc_10017 (x + 1) = compute_chebyshev_colloc_10017 x + 10017`. -/
theorem compute_chebyshev_colloc_10017_succ (x : Nat) : compute_chebyshev_colloc_10017 (x + 1) = compute_chebyshev_colloc_10017 x + 10017 := by
  dsimp [compute_chebyshev_colloc_10017]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_10017_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_10017 x < compute_chebyshev_colloc_10017 y := by
  dsimp [compute_chebyshev_colloc_10017]
  omega

/-- Injectivity of `compute_chebyshev_colloc_10017` on `Nat`. -/
theorem compute_chebyshev_colloc_10017_injective {x y : Nat} (h : compute_chebyshev_colloc_10017 x = compute_chebyshev_colloc_10017 y) : x = y := by
  dsimp [compute_chebyshev_colloc_10017] at h
  omega

/-- Factorization `compute_chebyshev_colloc_10017 x = 10017 * (x + 1)`. -/
theorem compute_chebyshev_colloc_10017_factor (x : Nat) : compute_chebyshev_colloc_10017 x = 10017 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_10017]
  omega

/-- Divisibility: `10017` divides every value of `compute_chebyshev_colloc_10017`. -/
theorem compute_chebyshev_colloc_10017_dvd (x : Nat) : 10017 ∣ compute_chebyshev_colloc_10017 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_10017]
  omega

/-- Two-point sum linearity. -/
theorem compute_chebyshev_colloc_10017_sum (x y : Nat) : compute_chebyshev_colloc_10017 x + compute_chebyshev_colloc_10017 y = (x + y) * 10017 + 20034 := by
  dsimp [compute_chebyshev_colloc_10017]
  omega

#guard compute_chebyshev_colloc_10017 0 == 10017
#guard compute_chebyshev_colloc_10017 1 == 20034
#guard compute_chebyshev_colloc_10017 2 == 30051
#eval compute_chebyshev_colloc_10017 2
