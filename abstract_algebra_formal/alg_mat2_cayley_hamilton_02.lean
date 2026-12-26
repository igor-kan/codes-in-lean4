/-! # alg_mat2_cayley_hamilton_02
2x2 Int matrix trace, determinant, and Cayley-Hamilton identity instance #2.
-/
structure Mat2_2 where
  a11 : Int
  a12 : Int
  a21 : Int
  a22 : Int
  deriving DecidableEq, Repr

def mat2Mul_2 (x y : Mat2_2) : Mat2_2 :=
  ⟨x.a11 * y.a11 + x.a12 * y.a21, x.a11 * y.a12 + x.a12 * y.a22,
   x.a21 * y.a11 + x.a22 * y.a21, x.a21 * y.a12 + x.a22 * y.a22⟩

def mat2Tr_2 (x : Mat2_2) : Int := x.a11 + x.a22
def mat2Det_2 (x : Mat2_2) : Int := x.a11 * x.a22 - x.a12 * x.a21

def sampleMat_2 : Mat2_2 := ⟨2, 5, 2, 4⟩

theorem mat2_2_trace_val : mat2Tr_2 sampleMat_2 = 6 := by decide
theorem mat2_2_det_val : mat2Det_2 sampleMat_2 = -2 := by decide

/-- Cayley-Hamilton: `M^2 - tr(M) * M + det(M) * I = 0`. -/
theorem mat2_2_cayley_hamilton :
    let m := sampleMat_2
    let m2 := mat2Mul_2 m m
    let tr := mat2Tr_2 m
    let dt := mat2Det_2 m
    (m2.a11 - tr * m.a11 + dt = 0) ∧
    (m2.a12 - tr * m.a12 = 0) ∧
    (m2.a21 - tr * m.a21 = 0) ∧
    (m2.a22 - tr * m.a22 + dt = 0) := by
  decide
