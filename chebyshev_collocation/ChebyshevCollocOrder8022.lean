/-! # Chebyshev collocation node (order 8022)
Formal Lean 4 verification for `compute_chebyshev_colloc_8022` in spectral collocation.
-/

/-- Linear recurrence model `x * 8022 + 8022` for Chebyshev collocation node order 8022. -/
def compute_chebyshev_colloc_8022 (x : Nat) : Nat :=
  x * 8022 + 8022

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_8022_pos (x : Nat) : compute_chebyshev_colloc_8022 x > 0 := by
  dsimp [compute_chebyshev_colloc_8022]
  omega

/-- Base value at zero equals `8022`. -/
theorem compute_chebyshev_colloc_8022_zero : compute_chebyshev_colloc_8022 0 = 8022 := by
  simp [compute_chebyshev_colloc_8022]

/-- Constant-step recurrence `compute_chebyshev_colloc_8022 (x + 1) = compute_chebyshev_colloc_8022 x + 8022`. -/
theorem compute_chebyshev_colloc_8022_succ (x : Nat) : compute_chebyshev_colloc_8022 (x + 1) = compute_chebyshev_colloc_8022 x + 8022 := by
  dsimp [compute_chebyshev_colloc_8022]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_8022_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_8022 x < compute_chebyshev_colloc_8022 y := by
  dsimp [compute_chebyshev_colloc_8022]
  omega

/-- Injectivity of `compute_chebyshev_colloc_8022` on `Nat`. -/
theorem compute_chebyshev_colloc_8022_injective {x y : Nat} (h : compute_chebyshev_colloc_8022 x = compute_chebyshev_colloc_8022 y) : x = y := by
  dsimp [compute_chebyshev_colloc_8022] at h
  omega

/-- Factorization `compute_chebyshev_colloc_8022 x = 8022 * (x + 1)`. -/
theorem compute_chebyshev_colloc_8022_factor (x : Nat) : compute_chebyshev_colloc_8022 x = 8022 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_8022]
  omega

/-- Divisibility: `8022` divides every value of `compute_chebyshev_colloc_8022`. -/
theorem compute_chebyshev_colloc_8022_dvd (x : Nat) : 8022 ∣ compute_chebyshev_colloc_8022 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_8022]
  omega

/-- Two-point sum linearity. -/
theorem compute_chebyshev_colloc_8022_sum (x y : Nat) : compute_chebyshev_colloc_8022 x + compute_chebyshev_colloc_8022 y = (x + y) * 8022 + 16044 := by
  dsimp [compute_chebyshev_colloc_8022]
  omega

#guard compute_chebyshev_colloc_8022 0 == 8022
#guard compute_chebyshev_colloc_8022 1 == 16044
#guard compute_chebyshev_colloc_8022 2 == 24066
#eval compute_chebyshev_colloc_8022 2
