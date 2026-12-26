/-! # Chebyshev collocation node (order 7)
Formal Lean 4 verification for `compute_chebyshev_colloc_7` in spectral collocation.
-/

/-- Linear recurrence model `x * 7 + 7` for Chebyshev collocation node order 7. -/
def compute_chebyshev_colloc_7 (x : Nat) : Nat :=
  x * 7 + 7

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_7_pos (x : Nat) : compute_chebyshev_colloc_7 x > 0 := by
  dsimp [compute_chebyshev_colloc_7]
  omega

/-- Base value at zero equals `7`. -/
theorem compute_chebyshev_colloc_7_zero : compute_chebyshev_colloc_7 0 = 7 := by
  simp [compute_chebyshev_colloc_7]

/-- Constant-step recurrence `compute_chebyshev_colloc_7 (x + 1) = compute_chebyshev_colloc_7 x + 7`. -/
theorem compute_chebyshev_colloc_7_succ (x : Nat) : compute_chebyshev_colloc_7 (x + 1) = compute_chebyshev_colloc_7 x + 7 := by
  dsimp [compute_chebyshev_colloc_7]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_7_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_7 x < compute_chebyshev_colloc_7 y := by
  dsimp [compute_chebyshev_colloc_7]
  omega

/-- Injectivity of `compute_chebyshev_colloc_7` on `Nat`. -/
theorem compute_chebyshev_colloc_7_injective {x y : Nat} (h : compute_chebyshev_colloc_7 x = compute_chebyshev_colloc_7 y) : x = y := by
  dsimp [compute_chebyshev_colloc_7] at h
  omega

/-- Factorization `compute_chebyshev_colloc_7 x = 7 * (x + 1)`. -/
theorem compute_chebyshev_colloc_7_factor (x : Nat) : compute_chebyshev_colloc_7 x = 7 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_7]
  omega

/-- Divisibility: `7` divides every value of `compute_chebyshev_colloc_7`. -/
theorem compute_chebyshev_colloc_7_dvd (x : Nat) : 7 ∣ compute_chebyshev_colloc_7 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_7]
  omega

/-- Two-point sum linearity. -/
theorem compute_chebyshev_colloc_7_sum (x y : Nat) : compute_chebyshev_colloc_7 x + compute_chebyshev_colloc_7 y = (x + y) * 7 + 14 := by
  dsimp [compute_chebyshev_colloc_7]
  omega

#guard compute_chebyshev_colloc_7 0 == 7
#guard compute_chebyshev_colloc_7 1 == 14
#guard compute_chebyshev_colloc_7 2 == 21
#eval compute_chebyshev_colloc_7 2
