/-! # Chebyshev collocation node (order 4022)
Formal Lean 4 verification for `compute_chebyshev_colloc_4022` in spectral collocation.
-/

/-- Linear recurrence model `x * 4022 + 4022` for Chebyshev collocation node order 4022. -/
def compute_chebyshev_colloc_4022 (x : Nat) : Nat :=
  x * 4022 + 4022

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_4022_pos (x : Nat) : compute_chebyshev_colloc_4022 x > 0 := by
  dsimp [compute_chebyshev_colloc_4022]
  omega

/-- Base value at zero equals `4022`. -/
theorem compute_chebyshev_colloc_4022_zero : compute_chebyshev_colloc_4022 0 = 4022 := by
  simp [compute_chebyshev_colloc_4022]

/-- Constant-step recurrence `compute_chebyshev_colloc_4022 (x + 1) = compute_chebyshev_colloc_4022 x + 4022`. -/
theorem compute_chebyshev_colloc_4022_succ (x : Nat) : compute_chebyshev_colloc_4022 (x + 1) = compute_chebyshev_colloc_4022 x + 4022 := by
  dsimp [compute_chebyshev_colloc_4022]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_4022_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_4022 x < compute_chebyshev_colloc_4022 y := by
  dsimp [compute_chebyshev_colloc_4022]
  omega

/-- Injectivity of `compute_chebyshev_colloc_4022` on `Nat`. -/
theorem compute_chebyshev_colloc_4022_injective {x y : Nat} (h : compute_chebyshev_colloc_4022 x = compute_chebyshev_colloc_4022 y) : x = y := by
  dsimp [compute_chebyshev_colloc_4022] at h
  omega

/-- Factorization `compute_chebyshev_colloc_4022 x = 4022 * (x + 1)`. -/
theorem compute_chebyshev_colloc_4022_factor (x : Nat) : compute_chebyshev_colloc_4022 x = 4022 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_4022]
  omega

/-- Divisibility: `4022` divides every value of `compute_chebyshev_colloc_4022`. -/
theorem compute_chebyshev_colloc_4022_dvd (x : Nat) : 4022 ∣ compute_chebyshev_colloc_4022 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_4022]
  omega

/-- Two-point sum linearity. -/
theorem compute_chebyshev_colloc_4022_sum (x y : Nat) : compute_chebyshev_colloc_4022 x + compute_chebyshev_colloc_4022 y = (x + y) * 4022 + 8044 := by
  dsimp [compute_chebyshev_colloc_4022]
  omega

#guard compute_chebyshev_colloc_4022 0 == 4022
#guard compute_chebyshev_colloc_4022 1 == 8044
#guard compute_chebyshev_colloc_4022 2 == 12066
#eval compute_chebyshev_colloc_4022 2
