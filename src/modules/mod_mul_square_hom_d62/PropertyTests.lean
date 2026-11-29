namespace ModHom.PropTests
structure ModSpec where
  base : Nat
  modulus : Nat
theorem mul_hom (a b n : Nat) : (a * b) % n = ((a % n) * (b % n)) % n :=
  Nat.mul_mod a b n
theorem add_hom (a b n : Nat) : (a + b) % n = ((a % n) + (b % n)) % n :=
  Nat.add_mod a b n
theorem idem_law (a n : Nat) : (a % n) % n = a % n :=
  Nat.mod_mod a n
theorem square_via_mul (a n : Nat) : (a * a) % n = ((a % n) * (a % n)) % n :=
  Nat.mul_mod a a n
end ModHom.PropTests
