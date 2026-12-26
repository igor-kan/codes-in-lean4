/-! # Chebyshev collocation node (order 14022)
Formal Lean 4 verification for `compute_chebyshev_colloc_14022` in spectral collocation.
-/

/-- Linear recurrence model `x * 14022 + 14022` for Chebyshev collocation node order 14022. -/
def compute_chebyshev_colloc_14022 (x : Nat) : Nat :=
  x * 14022 + 14022

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_14022_pos (x : Nat) : compute_chebyshev_colloc_14022 x > 0 := by
  dsimp [compute_chebyshev_colloc_14022]
  omega

/-- Base value at zero equals `14022`. -/
theorem compute_chebyshev_colloc_14022_zero : compute_chebyshev_colloc_14022 0 = 14022 := by
  simp [compute_chebyshev_colloc_14022]

/-- Constant-step recurrence `compute_chebyshev_colloc_14022 (x + 1) = compute_chebyshev_colloc_14022 x + 14022`. -/
theorem compute_chebyshev_colloc_14022_succ (x : Nat) : compute_chebyshev_colloc_14022 (x + 1) = compute_chebyshev_colloc_14022 x + 14022 := by
  dsimp [compute_chebyshev_colloc_14022]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_14022_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_14022 x < compute_chebyshev_colloc_14022 y := by
  dsimp [compute_chebyshev_colloc_14022]
  omega

/-- Injectivity of `compute_chebyshev_colloc_14022` on `Nat`. -/
theorem compute_chebyshev_colloc_14022_injective {x y : Nat} (h : compute_chebyshev_colloc_14022 x = compute_chebyshev_colloc_14022 y) : x = y := by
  dsimp [compute_chebyshev_colloc_14022] at h
  omega

/-- Factorization `compute_chebyshev_colloc_14022 x = 14022 * (x + 1)`. -/
theorem compute_chebyshev_colloc_14022_factor (x : Nat) : compute_chebyshev_colloc_14022 x = 14022 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_14022]
  omega

/-- Divisibility: `14022` divides every value of `compute_chebyshev_colloc_14022`. -/
theorem compute_chebyshev_colloc_14022_dvd (x : Nat) : 14022 ∣ compute_chebyshev_colloc_14022 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_14022]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_chebyshev_colloc_14022_mono {x y : Nat} (h : x ≤ y) : compute_chebyshev_colloc_14022 x ≤ compute_chebyshev_colloc_14022 y := by
  dsimp [compute_chebyshev_colloc_14022]
  omega

#guard compute_chebyshev_colloc_14022 0 == 14022
#guard compute_chebyshev_colloc_14022 1 == 28044
#guard compute_chebyshev_colloc_14022 2 == 42066
#eval compute_chebyshev_colloc_14022 2
