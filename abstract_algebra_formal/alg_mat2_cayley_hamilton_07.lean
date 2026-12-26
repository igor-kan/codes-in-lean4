/-! # alg_mat2_cayley_hamilton_07
2x2 Int matrix trace, determinant, and Cayley-Hamilton identity instance #7.
-/
structure Mat2_7 where
  a11 : Int
  a12 : Int
  a21 : Int
  a22 : Int
  deriving DecidableEq, Repr

def mat2Mul_7 (x y : Mat2_7) : Mat2_7 :=
  ⟨x.a11 * y.a11 + x.a12 * y.a21, x.a11 * y.a12 + x.a12 * y.a22,
   x.a21 * y.a11 + x.a22 * y.a21, x.a21 * y.a12 + x.a22 * y.a22⟩

def mat2Tr_7 (x : Mat2_7) : Int := x.a11 + x.a22
def mat2Det_7 (x : Mat2_7) : Int := x.a11 * x.a22 - x.a12 * x.a21

def sampleMat_7 : Mat2_7 := ⟨7, 1, 2, 9⟩

theorem mat2_7_trace_val : mat2Tr_7 sampleMat_7 = 16 := by decide
theorem mat2_7_det_val : mat2Det_7 sampleMat_7 = 61 := by decide

/-- Cayley-Hamilton: `M^2 - tr(M) * M + det(M) * I = 0`. -/
theorem mat2_7_cayley_hamilton :
    let m := sampleMat_7
    let m2 := mat2Mul_7 m m
    let tr := mat2Tr_7 m
    let dt := mat2Det_7 m
    (m2.a11 - tr * m.a11 + dt = 0) ∧
    (m2.a12 - tr * m.a12 = 0) ∧
    (m2.a21 - tr * m.a21 = 0) ∧
    (m2.a22 - tr * m.a22 + dt = 0) := by
  decide
