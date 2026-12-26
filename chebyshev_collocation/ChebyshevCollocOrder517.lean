/-! # Chebyshev collocation node (order 517)
Formal Lean 4 verification for `compute_chebyshev_colloc_517` in spectral collocation.
-/

/-- Linear recurrence model `x * 517 + 517` for Chebyshev collocation node order 517. -/
def compute_chebyshev_colloc_517 (x : Nat) : Nat :=
  x * 517 + 517

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_517_pos (x : Nat) : compute_chebyshev_colloc_517 x > 0 := by
  dsimp [compute_chebyshev_colloc_517]
  omega

/-- Base value at zero equals `517`. -/
theorem compute_chebyshev_colloc_517_zero : compute_chebyshev_colloc_517 0 = 517 := by
  simp [compute_chebyshev_colloc_517]

/-- Constant-step recurrence `compute_chebyshev_colloc_517 (x + 1) = compute_chebyshev_colloc_517 x + 517`. -/
theorem compute_chebyshev_colloc_517_succ (x : Nat) : compute_chebyshev_colloc_517 (x + 1) = compute_chebyshev_colloc_517 x + 517 := by
  dsimp [compute_chebyshev_colloc_517]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_517_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_517 x < compute_chebyshev_colloc_517 y := by
  dsimp [compute_chebyshev_colloc_517]
  omega

/-- Injectivity of `compute_chebyshev_colloc_517` on `Nat`. -/
theorem compute_chebyshev_colloc_517_injective {x y : Nat} (h : compute_chebyshev_colloc_517 x = compute_chebyshev_colloc_517 y) : x = y := by
  dsimp [compute_chebyshev_colloc_517] at h
  omega

/-- Factorization `compute_chebyshev_colloc_517 x = 517 * (x + 1)`. -/
theorem compute_chebyshev_colloc_517_factor (x : Nat) : compute_chebyshev_colloc_517 x = 517 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_517]
  omega

/-- Divisibility: `517` divides every value of `compute_chebyshev_colloc_517`. -/
theorem compute_chebyshev_colloc_517_dvd (x : Nat) : 517 ∣ compute_chebyshev_colloc_517 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_517]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_chebyshev_colloc_517_mono {x y : Nat} (h : x ≤ y) : compute_chebyshev_colloc_517 x ≤ compute_chebyshev_colloc_517 y := by
  dsimp [compute_chebyshev_colloc_517]
  omega

#guard compute_chebyshev_colloc_517 0 == 517
#guard compute_chebyshev_colloc_517 1 == 1034
#guard compute_chebyshev_colloc_517 2 == 1551
#eval compute_chebyshev_colloc_517 2
