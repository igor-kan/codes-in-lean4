/-! # Chebyshev collocation node (order 4002)
Formal Lean 4 verification for `compute_chebyshev_colloc_4002` in spectral collocation.
-/

/-- Linear recurrence model `x * 4002 + 4002` for Chebyshev collocation node order 4002. -/
def compute_chebyshev_colloc_4002 (x : Nat) : Nat :=
  x * 4002 + 4002

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_4002_pos (x : Nat) : compute_chebyshev_colloc_4002 x > 0 := by
  dsimp [compute_chebyshev_colloc_4002]
  omega

/-- Base value at zero equals `4002`. -/
theorem compute_chebyshev_colloc_4002_zero : compute_chebyshev_colloc_4002 0 = 4002 := by
  simp [compute_chebyshev_colloc_4002]

/-- Constant-step recurrence `compute_chebyshev_colloc_4002 (x + 1) = compute_chebyshev_colloc_4002 x + 4002`. -/
theorem compute_chebyshev_colloc_4002_succ (x : Nat) : compute_chebyshev_colloc_4002 (x + 1) = compute_chebyshev_colloc_4002 x + 4002 := by
  dsimp [compute_chebyshev_colloc_4002]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_4002_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_4002 x < compute_chebyshev_colloc_4002 y := by
  dsimp [compute_chebyshev_colloc_4002]
  omega

/-- Injectivity of `compute_chebyshev_colloc_4002` on `Nat`. -/
theorem compute_chebyshev_colloc_4002_injective {x y : Nat} (h : compute_chebyshev_colloc_4002 x = compute_chebyshev_colloc_4002 y) : x = y := by
  dsimp [compute_chebyshev_colloc_4002] at h
  omega

/-- Factorization `compute_chebyshev_colloc_4002 x = 4002 * (x + 1)`. -/
theorem compute_chebyshev_colloc_4002_factor (x : Nat) : compute_chebyshev_colloc_4002 x = 4002 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_4002]
  omega

/-- Divisibility: `4002` divides every value of `compute_chebyshev_colloc_4002`. -/
theorem compute_chebyshev_colloc_4002_dvd (x : Nat) : 4002 ∣ compute_chebyshev_colloc_4002 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_4002]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_chebyshev_colloc_4002_mono {x y : Nat} (h : x ≤ y) : compute_chebyshev_colloc_4002 x ≤ compute_chebyshev_colloc_4002 y := by
  dsimp [compute_chebyshev_colloc_4002]
  omega

#guard compute_chebyshev_colloc_4002 0 == 4002
#guard compute_chebyshev_colloc_4002 1 == 8004
#guard compute_chebyshev_colloc_4002 2 == 12006
#eval compute_chebyshev_colloc_4002 2
