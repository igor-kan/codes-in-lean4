namespace ModHom.UnitTests
structure ModSpec where
  base : Nat
  modulus : Nat
theorem mul_ground : (17 * 23) % 7 = 6 := by decide
theorem add_ground : (120 + 45) % 11 = 0 := by decide
theorem square_ground : (12 * 12) % 9 = 0 := by decide
theorem mod_cycle : (10 % 4) % 4 = 2 := by decide
end ModHom.UnitTests
