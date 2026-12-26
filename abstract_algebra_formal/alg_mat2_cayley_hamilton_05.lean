/-! # alg_mat2_cayley_hamilton_05
2x2 Int matrix trace, determinant, and Cayley-Hamilton identity instance #5.
-/
structure Mat2_5 where
  a11 : Int
  a12 : Int
  a21 : Int
  a22 : Int
  deriving DecidableEq, Repr

def mat2Mul_5 (x y : Mat2_5) : Mat2_5 :=
  ⟨x.a11 * y.a11 + x.a12 * y.a21, x.a11 * y.a12 + x.a12 * y.a22,
   x.a21 * y.a11 + x.a22 * y.a21, x.a21 * y.a12 + x.a22 * y.a22⟩

def mat2Tr_5 (x : Mat2_5) : Int := x.a11 + x.a22
def mat2Det_5 (x : Mat2_5) : Int := x.a11 * x.a22 - x.a12 * x.a21

def sampleMat_5 : Mat2_5 := ⟨5, 4, 1, 7⟩

theorem mat2_5_trace_val : mat2Tr_5 sampleMat_5 = 12 := by decide
theorem mat2_5_det_val : mat2Det_5 sampleMat_5 = 31 := by decide

/-- Cayley-Hamilton: `M^2 - tr(M) * M + det(M) * I = 0`. -/
theorem mat2_5_cayley_hamilton :
    let m := sampleMat_5
    let m2 := mat2Mul_5 m m
    let tr := mat2Tr_5 m
    let dt := mat2Det_5 m
    (m2.a11 - tr * m.a11 + dt = 0) ∧
    (m2.a12 - tr * m.a12 = 0) ∧
    (m2.a21 - tr * m.a21 = 0) ∧
    (m2.a22 - tr * m.a22 + dt = 0) := by
  decide
