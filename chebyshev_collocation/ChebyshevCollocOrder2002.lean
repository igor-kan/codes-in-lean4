/-! # Chebyshev collocation node (order 2002)
Formal Lean 4 verification for `compute_chebyshev_colloc_2002` in spectral collocation.
-/

/-- Linear recurrence model `x * 2002 + 2002` for Chebyshev collocation node order 2002. -/
def compute_chebyshev_colloc_2002 (x : Nat) : Nat :=
  x * 2002 + 2002

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_2002_pos (x : Nat) : compute_chebyshev_colloc_2002 x > 0 := by
  dsimp [compute_chebyshev_colloc_2002]
  omega

/-- Base value at zero equals `2002`. -/
theorem compute_chebyshev_colloc_2002_zero : compute_chebyshev_colloc_2002 0 = 2002 := by
  simp [compute_chebyshev_colloc_2002]

/-- Constant-step recurrence `compute_chebyshev_colloc_2002 (x + 1) = compute_chebyshev_colloc_2002 x + 2002`. -/
theorem compute_chebyshev_colloc_2002_succ (x : Nat) : compute_chebyshev_colloc_2002 (x + 1) = compute_chebyshev_colloc_2002 x + 2002 := by
  dsimp [compute_chebyshev_colloc_2002]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_2002_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_2002 x < compute_chebyshev_colloc_2002 y := by
  dsimp [compute_chebyshev_colloc_2002]
  omega

/-- Injectivity of `compute_chebyshev_colloc_2002` on `Nat`. -/
theorem compute_chebyshev_colloc_2002_injective {x y : Nat} (h : compute_chebyshev_colloc_2002 x = compute_chebyshev_colloc_2002 y) : x = y := by
  dsimp [compute_chebyshev_colloc_2002] at h
  omega

/-- Factorization `compute_chebyshev_colloc_2002 x = 2002 * (x + 1)`. -/
theorem compute_chebyshev_colloc_2002_factor (x : Nat) : compute_chebyshev_colloc_2002 x = 2002 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_2002]
  omega

/-- Divisibility: `2002` divides every value of `compute_chebyshev_colloc_2002`. -/
theorem compute_chebyshev_colloc_2002_dvd (x : Nat) : 2002 ∣ compute_chebyshev_colloc_2002 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_2002]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_chebyshev_colloc_2002_mono {x y : Nat} (h : x ≤ y) : compute_chebyshev_colloc_2002 x ≤ compute_chebyshev_colloc_2002 y := by
  dsimp [compute_chebyshev_colloc_2002]
  omega

#guard compute_chebyshev_colloc_2002 0 == 2002
#guard compute_chebyshev_colloc_2002 1 == 4004
#guard compute_chebyshev_colloc_2002 2 == 6006
#eval compute_chebyshev_colloc_2002 2
