namespace DivCancelD71.Decidability
def benchDividend : Nat := 84
theorem bench_div_one : benchDividend / 1 = 84 := rfl
theorem bench_div_self : benchDividend / benchDividend = 1 := rfl
theorem bench_cancel : (benchDividend * 3) / 3 = 84 := rfl
end DivCancelD71.Decidability
