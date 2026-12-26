/-! # Chebyshev collocation node (order 3002)
Formal Lean 4 verification for `compute_chebyshev_colloc_3002` in spectral collocation.
-/

/-- Linear recurrence model `x * 3002 + 3002` for Chebyshev collocation node order 3002. -/
def compute_chebyshev_colloc_3002 (x : Nat) : Nat :=
  x * 3002 + 3002

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_3002_pos (x : Nat) : compute_chebyshev_colloc_3002 x > 0 := by
  dsimp [compute_chebyshev_colloc_3002]
  omega

/-- Base value at zero equals `3002`. -/
theorem compute_chebyshev_colloc_3002_zero : compute_chebyshev_colloc_3002 0 = 3002 := by
  simp [compute_chebyshev_colloc_3002]

/-- Constant-step recurrence `compute_chebyshev_colloc_3002 (x + 1) = compute_chebyshev_colloc_3002 x + 3002`. -/
theorem compute_chebyshev_colloc_3002_succ (x : Nat) : compute_chebyshev_colloc_3002 (x + 1) = compute_chebyshev_colloc_3002 x + 3002 := by
  dsimp [compute_chebyshev_colloc_3002]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_3002_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_3002 x < compute_chebyshev_colloc_3002 y := by
  dsimp [compute_chebyshev_colloc_3002]
  omega

/-- Injectivity of `compute_chebyshev_colloc_3002` on `Nat`. -/
theorem compute_chebyshev_colloc_3002_injective {x y : Nat} (h : compute_chebyshev_colloc_3002 x = compute_chebyshev_colloc_3002 y) : x = y := by
  dsimp [compute_chebyshev_colloc_3002] at h
  omega

/-- Factorization `compute_chebyshev_colloc_3002 x = 3002 * (x + 1)`. -/
theorem compute_chebyshev_colloc_3002_factor (x : Nat) : compute_chebyshev_colloc_3002 x = 3002 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_3002]
  omega

/-- Divisibility: `3002` divides every value of `compute_chebyshev_colloc_3002`. -/
theorem compute_chebyshev_colloc_3002_dvd (x : Nat) : 3002 ∣ compute_chebyshev_colloc_3002 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_3002]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_chebyshev_colloc_3002_mono {x y : Nat} (h : x ≤ y) : compute_chebyshev_colloc_3002 x ≤ compute_chebyshev_colloc_3002 y := by
  dsimp [compute_chebyshev_colloc_3002]
  omega

#guard compute_chebyshev_colloc_3002 0 == 3002
#guard compute_chebyshev_colloc_3002 1 == 6004
#guard compute_chebyshev_colloc_3002 2 == 9006
#eval compute_chebyshev_colloc_3002 2
