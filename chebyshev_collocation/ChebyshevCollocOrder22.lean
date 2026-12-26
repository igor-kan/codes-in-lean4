/-! # Chebyshev collocation node (order 22)
Formal Lean 4 verification for `compute_chebyshev_colloc_22` in spectral collocation.
-/

/-- Linear recurrence model `x * 22 + 22` for Chebyshev collocation node order 22. -/
def compute_chebyshev_colloc_22 (x : Nat) : Nat :=
  x * 22 + 22

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_22_pos (x : Nat) : compute_chebyshev_colloc_22 x > 0 := by
  dsimp [compute_chebyshev_colloc_22]
  omega

/-- Base value at zero equals `22`. -/
theorem compute_chebyshev_colloc_22_zero : compute_chebyshev_colloc_22 0 = 22 := by
  simp [compute_chebyshev_colloc_22]

/-- Constant-step recurrence `compute_chebyshev_colloc_22 (x + 1) = compute_chebyshev_colloc_22 x + 22`. -/
theorem compute_chebyshev_colloc_22_succ (x : Nat) : compute_chebyshev_colloc_22 (x + 1) = compute_chebyshev_colloc_22 x + 22 := by
  dsimp [compute_chebyshev_colloc_22]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_22_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_22 x < compute_chebyshev_colloc_22 y := by
  dsimp [compute_chebyshev_colloc_22]
  omega

/-- Injectivity of `compute_chebyshev_colloc_22` on `Nat`. -/
theorem compute_chebyshev_colloc_22_injective {x y : Nat} (h : compute_chebyshev_colloc_22 x = compute_chebyshev_colloc_22 y) : x = y := by
  dsimp [compute_chebyshev_colloc_22] at h
  omega

/-- Factorization `compute_chebyshev_colloc_22 x = 22 * (x + 1)`. -/
theorem compute_chebyshev_colloc_22_factor (x : Nat) : compute_chebyshev_colloc_22 x = 22 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_22]
  omega

/-- Divisibility: `22` divides every value of `compute_chebyshev_colloc_22`. -/
theorem compute_chebyshev_colloc_22_dvd (x : Nat) : 22 ∣ compute_chebyshev_colloc_22 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_22]
  omega

/-- Two-point sum linearity. -/
theorem compute_chebyshev_colloc_22_sum (x y : Nat) : compute_chebyshev_colloc_22 x + compute_chebyshev_colloc_22 y = (x + y) * 22 + 44 := by
  dsimp [compute_chebyshev_colloc_22]
  omega

#guard compute_chebyshev_colloc_22 0 == 22
#guard compute_chebyshev_colloc_22 1 == 44
#guard compute_chebyshev_colloc_22 2 == 66
#eval compute_chebyshev_colloc_22 2
