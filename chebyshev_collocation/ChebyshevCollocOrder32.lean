/-! # Chebyshev collocation node (order 32)
Formal Lean 4 verification for `compute_chebyshev_colloc_32` in spectral collocation.
-/

/-- Linear recurrence model `x * 32 + 32` for Chebyshev collocation node order 32. -/
def compute_chebyshev_colloc_32 (x : Nat) : Nat :=
  x * 32 + 32

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_32_pos (x : Nat) : compute_chebyshev_colloc_32 x > 0 := by
  dsimp [compute_chebyshev_colloc_32]
  omega

/-- Base value at zero equals `32`. -/
theorem compute_chebyshev_colloc_32_zero : compute_chebyshev_colloc_32 0 = 32 := by
  simp [compute_chebyshev_colloc_32]

/-- Constant-step recurrence `compute_chebyshev_colloc_32 (x + 1) = compute_chebyshev_colloc_32 x + 32`. -/
theorem compute_chebyshev_colloc_32_succ (x : Nat) : compute_chebyshev_colloc_32 (x + 1) = compute_chebyshev_colloc_32 x + 32 := by
  dsimp [compute_chebyshev_colloc_32]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_32_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_32 x < compute_chebyshev_colloc_32 y := by
  dsimp [compute_chebyshev_colloc_32]
  omega

/-- Injectivity of `compute_chebyshev_colloc_32` on `Nat`. -/
theorem compute_chebyshev_colloc_32_injective {x y : Nat} (h : compute_chebyshev_colloc_32 x = compute_chebyshev_colloc_32 y) : x = y := by
  dsimp [compute_chebyshev_colloc_32] at h
  omega

/-- Factorization `compute_chebyshev_colloc_32 x = 32 * (x + 1)`. -/
theorem compute_chebyshev_colloc_32_factor (x : Nat) : compute_chebyshev_colloc_32 x = 32 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_32]
  omega

/-- Divisibility: `32` divides every value of `compute_chebyshev_colloc_32`. -/
theorem compute_chebyshev_colloc_32_dvd (x : Nat) : 32 ∣ compute_chebyshev_colloc_32 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_32]
  omega

/-- Two-point sum linearity. -/
theorem compute_chebyshev_colloc_32_sum (x y : Nat) : compute_chebyshev_colloc_32 x + compute_chebyshev_colloc_32 y = (x + y) * 32 + 64 := by
  dsimp [compute_chebyshev_colloc_32]
  omega

#guard compute_chebyshev_colloc_32 0 == 32
#guard compute_chebyshev_colloc_32 1 == 64
#guard compute_chebyshev_colloc_32 2 == 96
#eval compute_chebyshev_colloc_32 2
