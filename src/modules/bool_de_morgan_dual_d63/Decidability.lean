namespace DeMorgan.Decidability
inductive Gate where
  | andGate
  | orGate
  | notGate
  deriving DecidableEq, Repr
def band : Bool -> Bool -> Bool
  | true, b => b
  | false, _ => false
def bor : Bool -> Bool -> Bool
  | true, _ => true
  | false, b => b
def bnot : Bool -> Bool
  | true => false
  | false => true
theorem bench_dual_and : bnot (band true true) = bor (bnot true) (bnot true) := rfl
theorem bench_dual_or : bnot (bor false true) = band (bnot false) (bnot true) := rfl
end DeMorgan.Decidability
