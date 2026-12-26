/-! # lat_poset_galois_15
Galois connection and monotone adjunction laws module #15.
-/
/-- A monotone pair `(l, u)` forming a Galois connection on `Nat`. -/
def isGalois_15 (l u : Nat → Nat) : Prop :=
  ∀ a b, l a ≤ b ↔ a ≤ u b

/-- The lower adjoint `l` is always monotone. -/
theorem galois_15_lower_mono (l u : Nat → Nat) (hg : isGalois_15 l u)
    {a b : Nat} (h : a ≤ b) : l a ≤ l b := by
  have hb : b ≤ u (l b) := (hg b (l b)).1 (Nat.le_refl _)
  exact (hg a (l b)).2 (Nat.le_trans h hb)

/-- The upper adjoint `u` is always monotone. -/
theorem galois_15_upper_mono (l u : Nat → Nat) (hg : isGalois_15 l u)
    {a b : Nat} (h : a ≤ b) : u a ≤ u b := by
  have ha : l (u a) ≤ a := (hg (u a) a).2 (Nat.le_refl _)
  exact (hg (u a) b).1 (Nat.le_trans ha h)

/-- Unit law: `a ≤ u (l a)`. -/
theorem galois_15_unit (l u : Nat → Nat) (hg : isGalois_15 l u) (a : Nat) :
    a ≤ u (l a) := (hg a (l a)).1 (Nat.le_refl _)

/-- Counit law: `l (u b) ≤ b`. -/
theorem galois_15_counit (l u : Nat → Nat) (hg : isGalois_15 l u) (b : Nat) :
    l (u b) ≤ b := (hg (u b) b).2 (Nat.le_refl _)

/-- Concrete example: `(· - 15, · + 15)` is a Galois connection on `Nat`. -/
theorem galois_15_shift_example : isGalois_15 (fun x => x - 15) (fun y => y + 15) := by
  intro a b
  dsimp
  omega
