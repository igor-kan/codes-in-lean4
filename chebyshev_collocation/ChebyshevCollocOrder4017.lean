/-! # Chebyshev collocation node (order 4017)
Formal Lean 4 verification for `compute_chebyshev_colloc_4017` in spectral collocation.
-/

/-- Linear recurrence model `x * 4017 + 4017` for Chebyshev collocation node order 4017. -/
def compute_chebyshev_colloc_4017 (x : Nat) : Nat :=
  x * 4017 + 4017

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_4017_pos (x : Nat) : compute_chebyshev_colloc_4017 x > 0 := by
  dsimp [compute_chebyshev_colloc_4017]
  omega

/-- Base value at zero equals `4017`. -/
theorem compute_chebyshev_colloc_4017_zero : compute_chebyshev_colloc_4017 0 = 4017 := by
  simp [compute_chebyshev_colloc_4017]

/-- Constant-step recurrence `compute_chebyshev_colloc_4017 (x + 1) = compute_chebyshev_colloc_4017 x + 4017`. -/
theorem compute_chebyshev_colloc_4017_succ (x : Nat) : compute_chebyshev_colloc_4017 (x + 1) = compute_chebyshev_colloc_4017 x + 4017 := by
  dsimp [compute_chebyshev_colloc_4017]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_4017_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_4017 x < compute_chebyshev_colloc_4017 y := by
  dsimp [compute_chebyshev_colloc_4017]
  omega

/-- Injectivity of `compute_chebyshev_colloc_4017` on `Nat`. -/
theorem compute_chebyshev_colloc_4017_injective {x y : Nat} (h : compute_chebyshev_colloc_4017 x = compute_chebyshev_colloc_4017 y) : x = y := by
  dsimp [compute_chebyshev_colloc_4017] at h
  omega

/-- Factorization `compute_chebyshev_colloc_4017 x = 4017 * (x + 1)`. -/
theorem compute_chebyshev_colloc_4017_factor (x : Nat) : compute_chebyshev_colloc_4017 x = 4017 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_4017]
  omega

/-- Divisibility: `4017` divides every value of `compute_chebyshev_colloc_4017`. -/
theorem compute_chebyshev_colloc_4017_dvd (x : Nat) : 4017 ∣ compute_chebyshev_colloc_4017 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_4017]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_chebyshev_colloc_4017_mono {x y : Nat} (h : x ≤ y) : compute_chebyshev_colloc_4017 x ≤ compute_chebyshev_colloc_4017 y := by
  dsimp [compute_chebyshev_colloc_4017]
  omega

#guard compute_chebyshev_colloc_4017 0 == 4017
#guard compute_chebyshev_colloc_4017 1 == 8034
#guard compute_chebyshev_colloc_4017 2 == 12051
#eval compute_chebyshev_colloc_4017 2
