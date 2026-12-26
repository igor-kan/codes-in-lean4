/-! # Chebyshev collocation node (order 12002)
Formal Lean 4 verification for `compute_chebyshev_colloc_12002` in spectral collocation.
-/

/-- Linear recurrence model `x * 12002 + 12002` for Chebyshev collocation node order 12002. -/
def compute_chebyshev_colloc_12002 (x : Nat) : Nat :=
  x * 12002 + 12002

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_12002_pos (x : Nat) : compute_chebyshev_colloc_12002 x > 0 := by
  dsimp [compute_chebyshev_colloc_12002]
  omega

/-- Base value at zero equals `12002`. -/
theorem compute_chebyshev_colloc_12002_zero : compute_chebyshev_colloc_12002 0 = 12002 := by
  simp [compute_chebyshev_colloc_12002]

/-- Constant-step recurrence `compute_chebyshev_colloc_12002 (x + 1) = compute_chebyshev_colloc_12002 x + 12002`. -/
theorem compute_chebyshev_colloc_12002_succ (x : Nat) : compute_chebyshev_colloc_12002 (x + 1) = compute_chebyshev_colloc_12002 x + 12002 := by
  dsimp [compute_chebyshev_colloc_12002]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_12002_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_12002 x < compute_chebyshev_colloc_12002 y := by
  dsimp [compute_chebyshev_colloc_12002]
  omega

/-- Injectivity of `compute_chebyshev_colloc_12002` on `Nat`. -/
theorem compute_chebyshev_colloc_12002_injective {x y : Nat} (h : compute_chebyshev_colloc_12002 x = compute_chebyshev_colloc_12002 y) : x = y := by
  dsimp [compute_chebyshev_colloc_12002] at h
  omega

/-- Factorization `compute_chebyshev_colloc_12002 x = 12002 * (x + 1)`. -/
theorem compute_chebyshev_colloc_12002_factor (x : Nat) : compute_chebyshev_colloc_12002 x = 12002 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_12002]
  omega

/-- Divisibility: `12002` divides every value of `compute_chebyshev_colloc_12002`. -/
theorem compute_chebyshev_colloc_12002_dvd (x : Nat) : 12002 ∣ compute_chebyshev_colloc_12002 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_12002]
  omega

/-- Two-point sum linearity. -/
theorem compute_chebyshev_colloc_12002_sum (x y : Nat) : compute_chebyshev_colloc_12002 x + compute_chebyshev_colloc_12002 y = (x + y) * 12002 + 24004 := by
  dsimp [compute_chebyshev_colloc_12002]
  omega

#guard compute_chebyshev_colloc_12002 0 == 12002
#guard compute_chebyshev_colloc_12002 1 == 24004
#guard compute_chebyshev_colloc_12002 2 == 36006
#eval compute_chebyshev_colloc_12002 2
