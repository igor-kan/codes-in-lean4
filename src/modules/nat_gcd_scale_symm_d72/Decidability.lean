namespace GcdSymmD72.Decidability
theorem bench_gcd : Nat.gcd 84 36 = 12 := by decide
theorem bench_scale : Nat.gcd (3 * 14) (3 * 6) = 3 * Nat.gcd 14 6 := by decide
end GcdSymmD72.Decidability
