/-! # Chebyshev collocation node (order 5002)
Formal Lean 4 verification for `compute_chebyshev_colloc_5002` in spectral collocation.
-/

/-- Linear recurrence model `x * 5002 + 5002` for Chebyshev collocation node order 5002. -/
def compute_chebyshev_colloc_5002 (x : Nat) : Nat :=
  x * 5002 + 5002

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_5002_pos (x : Nat) : compute_chebyshev_colloc_5002 x > 0 := by
  dsimp [compute_chebyshev_colloc_5002]
  omega

/-- Base value at zero equals `5002`. -/
theorem compute_chebyshev_colloc_5002_zero : compute_chebyshev_colloc_5002 0 = 5002 := by
  simp [compute_chebyshev_colloc_5002]

/-- Constant-step recurrence `compute_chebyshev_colloc_5002 (x + 1) = compute_chebyshev_colloc_5002 x + 5002`. -/
theorem compute_chebyshev_colloc_5002_succ (x : Nat) : compute_chebyshev_colloc_5002 (x + 1) = compute_chebyshev_colloc_5002 x + 5002 := by
  dsimp [compute_chebyshev_colloc_5002]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_5002_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_5002 x < compute_chebyshev_colloc_5002 y := by
  dsimp [compute_chebyshev_colloc_5002]
  omega

/-- Injectivity of `compute_chebyshev_colloc_5002` on `Nat`. -/
theorem compute_chebyshev_colloc_5002_injective {x y : Nat} (h : compute_chebyshev_colloc_5002 x = compute_chebyshev_colloc_5002 y) : x = y := by
  dsimp [compute_chebyshev_colloc_5002] at h
  omega

/-- Factorization `compute_chebyshev_colloc_5002 x = 5002 * (x + 1)`. -/
theorem compute_chebyshev_colloc_5002_factor (x : Nat) : compute_chebyshev_colloc_5002 x = 5002 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_5002]
  omega

/-- Divisibility: `5002` divides every value of `compute_chebyshev_colloc_5002`. -/
theorem compute_chebyshev_colloc_5002_dvd (x : Nat) : 5002 ∣ compute_chebyshev_colloc_5002 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_5002]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_chebyshev_colloc_5002_mono {x y : Nat} (h : x ≤ y) : compute_chebyshev_colloc_5002 x ≤ compute_chebyshev_colloc_5002 y := by
  dsimp [compute_chebyshev_colloc_5002]
  omega

#guard compute_chebyshev_colloc_5002 0 == 5002
#guard compute_chebyshev_colloc_5002 1 == 10004
#guard compute_chebyshev_colloc_5002 2 == 15006
#eval compute_chebyshev_colloc_5002 2
