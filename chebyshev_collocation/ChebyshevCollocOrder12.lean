/-! # Chebyshev collocation node (order 12)
Formal Lean 4 verification for `compute_chebyshev_colloc_12` in spectral collocation.
-/

/-- Linear recurrence model `x * 12 + 12` for Chebyshev collocation node order 12. -/
def compute_chebyshev_colloc_12 (x : Nat) : Nat :=
  x * 12 + 12

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_12_pos (x : Nat) : compute_chebyshev_colloc_12 x > 0 := by
  dsimp [compute_chebyshev_colloc_12]
  omega

/-- Base value at zero equals `12`. -/
theorem compute_chebyshev_colloc_12_zero : compute_chebyshev_colloc_12 0 = 12 := by
  simp [compute_chebyshev_colloc_12]

/-- Constant-step recurrence `compute_chebyshev_colloc_12 (x + 1) = compute_chebyshev_colloc_12 x + 12`. -/
theorem compute_chebyshev_colloc_12_succ (x : Nat) : compute_chebyshev_colloc_12 (x + 1) = compute_chebyshev_colloc_12 x + 12 := by
  dsimp [compute_chebyshev_colloc_12]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_12_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_12 x < compute_chebyshev_colloc_12 y := by
  dsimp [compute_chebyshev_colloc_12]
  omega

/-- Injectivity of `compute_chebyshev_colloc_12` on `Nat`. -/
theorem compute_chebyshev_colloc_12_injective {x y : Nat} (h : compute_chebyshev_colloc_12 x = compute_chebyshev_colloc_12 y) : x = y := by
  dsimp [compute_chebyshev_colloc_12] at h
  omega

/-- Factorization `compute_chebyshev_colloc_12 x = 12 * (x + 1)`. -/
theorem compute_chebyshev_colloc_12_factor (x : Nat) : compute_chebyshev_colloc_12 x = 12 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_12]
  omega

/-- Divisibility: `12` divides every value of `compute_chebyshev_colloc_12`. -/
theorem compute_chebyshev_colloc_12_dvd (x : Nat) : 12 ∣ compute_chebyshev_colloc_12 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_12]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_chebyshev_colloc_12_mono {x y : Nat} (h : x ≤ y) : compute_chebyshev_colloc_12 x ≤ compute_chebyshev_colloc_12 y := by
  dsimp [compute_chebyshev_colloc_12]
  omega

#guard compute_chebyshev_colloc_12 0 == 12
#guard compute_chebyshev_colloc_12 1 == 24
#guard compute_chebyshev_colloc_12 2 == 36
#eval compute_chebyshev_colloc_12 2
