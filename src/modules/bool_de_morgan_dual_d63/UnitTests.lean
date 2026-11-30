namespace DeMorgan.UnitTests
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
theorem nand_ground : bnot (band true false) = true := rfl
theorem nor_ground : bnot (bor false false) = true := rfl
theorem double_neg_ground : bnot (bnot true) = true := rfl
theorem and_ground : band true true = true := rfl
end DeMorgan.UnitTests
