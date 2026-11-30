namespace DeMorgan.Core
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
theorem deMorganAnd (a b : Bool) : bnot (band a b) = bor (bnot a) (bnot b) := by
  cases a <;> cases b <;> rfl
theorem deMorganOr (a b : Bool) : bnot (bor a b) = band (bnot a) (bnot b) := by
  cases a <;> cases b <;> rfl
theorem doubleNeg (a : Bool) : bnot (bnot a) = a := by cases a <;> rfl
theorem bandComm (a b : Bool) : band a b = band b a := by cases a <;> cases b <;> rfl
example : bnot (band true false) = true := rfl
example : bnot (bor false false) = true := rfl
end DeMorgan.Core
