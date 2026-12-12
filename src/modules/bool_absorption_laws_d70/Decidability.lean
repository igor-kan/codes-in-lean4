namespace BoolAbsorbD70.Decidability
def benchEval : Bool := (true || (true && false))
theorem bench_and : (true && (true || false)) = true := rfl
theorem bench_eval : benchEval = true := rfl
end BoolAbsorbD70.Decidability
