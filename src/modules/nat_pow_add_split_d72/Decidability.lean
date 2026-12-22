namespace PowAddD72.Decidability
def powNat (b : Nat) : Nat -> Nat
  | 0 => 1
  | n + 1 => powNat b n * b
def benchBase : Nat := 3
theorem bench_split : powNat benchBase (2 + 3) = powNat benchBase 2 * powNat benchBase 3 := by decide
theorem bench_val : powNat benchBase 4 = 81 := by decide
end PowAddD72.Decidability
