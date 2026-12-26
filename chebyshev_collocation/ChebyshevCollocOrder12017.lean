/-! # Chebyshev collocation node (order 12017)
Formal Lean 4 verification for `compute_chebyshev_colloc_12017` in spectral collocation.
-/

/-- Linear recurrence model `x * 12017 + 12017` for Chebyshev collocation node order 12017. -/
def compute_chebyshev_colloc_12017 (x : Nat) : Nat :=
  x * 12017 + 12017

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_12017_pos (x : Nat) : compute_chebyshev_colloc_12017 x > 0 := by
  dsimp [compute_chebyshev_colloc_12017]
  omega

/-- Base value at zero equals `12017`. -/
theorem compute_chebyshev_colloc_12017_zero : compute_chebyshev_colloc_12017 0 = 12017 := by
  simp [compute_chebyshev_colloc_12017]

/-- Constant-step recurrence `compute_chebyshev_colloc_12017 (x + 1) = compute_chebyshev_colloc_12017 x + 12017`. -/
theorem compute_chebyshev_colloc_12017_succ (x : Nat) : compute_chebyshev_colloc_12017 (x + 1) = compute_chebyshev_colloc_12017 x + 12017 := by
  dsimp [compute_chebyshev_colloc_12017]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_12017_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_12017 x < compute_chebyshev_colloc_12017 y := by
  dsimp [compute_chebyshev_colloc_12017]
  omega

/-- Injectivity of `compute_chebyshev_colloc_12017` on `Nat`. -/
theorem compute_chebyshev_colloc_12017_injective {x y : Nat} (h : compute_chebyshev_colloc_12017 x = compute_chebyshev_colloc_12017 y) : x = y := by
  dsimp [compute_chebyshev_colloc_12017] at h
  omega

/-- Factorization `compute_chebyshev_colloc_12017 x = 12017 * (x + 1)`. -/
theorem compute_chebyshev_colloc_12017_factor (x : Nat) : compute_chebyshev_colloc_12017 x = 12017 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_12017]
  omega

/-- Divisibility: `12017` divides every value of `compute_chebyshev_colloc_12017`. -/
theorem compute_chebyshev_colloc_12017_dvd (x : Nat) : 12017 ∣ compute_chebyshev_colloc_12017 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_12017]
  omega

/-- Two-point sum linearity. -/
theorem compute_chebyshev_colloc_12017_sum (x y : Nat) : compute_chebyshev_colloc_12017 x + compute_chebyshev_colloc_12017 y = (x + y) * 12017 + 24034 := by
  dsimp [compute_chebyshev_colloc_12017]
  omega

#guard compute_chebyshev_colloc_12017 0 == 12017
#guard compute_chebyshev_colloc_12017 1 == 24034
#guard compute_chebyshev_colloc_12017 2 == 36051
#eval compute_chebyshev_colloc_12017 2
