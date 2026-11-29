namespace ModHom.Core
structure ModSpec where
  base : Nat
  modulus : Nat
theorem modMulHom (a b n : Nat) : (a * b) % n = ((a % n) * (b % n)) % n :=
  Nat.mul_mod a b n
theorem modSquareHom (a n : Nat) : (a * a) % n = ((a % n) * (a % n)) % n :=
  Nat.mul_mod a a n
theorem modAddHom (a b n : Nat) : (a + b) % n = ((a % n) + (b % n)) % n :=
  Nat.add_mod a b n
theorem modIdem (a n : Nat) : (a % n) % n = a % n :=
  Nat.mod_mod a n
theorem modMulSquareLink (a n : Nat) : (a * a) % n = (a % n * (a % n)) % n := by
  exact Nat.mul_mod a a n
example : (17 * 23) % 7 = 6 := by decide
example : (120 + 45) % 11 = 0 := by decide
end ModHom.Core
