/-! # alg_mat2_cayley_hamilton_11
2x2 Int matrix trace, determinant, and Cayley-Hamilton identity instance #11.
-/
structure Mat2_11 where
  a11 : Int
  a12 : Int
  a21 : Int
  a22 : Int
  deriving DecidableEq, Repr

def mat2Mul_11 (x y : Mat2_11) : Mat2_11 :=
  ⟨x.a11 * y.a11 + x.a12 * y.a21, x.a11 * y.a12 + x.a12 * y.a22,
   x.a21 * y.a11 + x.a22 * y.a21, x.a21 * y.a12 + x.a22 * y.a22⟩

def mat2Tr_11 (x : Mat2_11) : Int := x.a11 + x.a22
def mat2Det_11 (x : Mat2_11) : Int := x.a11 * x.a22 - x.a12 * x.a21

def sampleMat_11 : Mat2_11 := ⟨11, 2, 4, 13⟩

theorem mat2_11_trace_val : mat2Tr_11 sampleMat_11 = 24 := by decide
theorem mat2_11_det_val : mat2Det_11 sampleMat_11 = 135 := by decide

/-- Cayley-Hamilton: `M^2 - tr(M) * M + det(M) * I = 0`. -/
theorem mat2_11_cayley_hamilton :
    let m := sampleMat_11
    let m2 := mat2Mul_11 m m
    let tr := mat2Tr_11 m
    let dt := mat2Det_11 m
    (m2.a11 - tr * m.a11 + dt = 0) ∧
    (m2.a12 - tr * m.a12 = 0) ∧
    (m2.a21 - tr * m.a21 = 0) ∧
    (m2.a22 - tr * m.a22 + dt = 0) := by
  decide
