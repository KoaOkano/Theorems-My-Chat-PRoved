import OMAStatements.S_oeis_a114278
import Mathlib.Tactic

open OMA.S_oeis_a114278 Finset Matrix

namespace InverseRowSums

private lemma firstEntry (n : ℕ) : entry n 0 = 1 := by simp [entry]

private lemma above (n k : ℕ) (h : n<k) : entry n k = 0 := by
  unfold entry
  apply sum_eq_zero
  intro j _
  simp [Nat.choose_eq_zero_of_lt (show n-j<k by omega)]

private lemma onDiag (k : ℕ) : entry k k = 1 := by
  unfold entry
  rw [sum_eq_single 0]
  · simp
  · intro j hj h
    have le := mem_range.mp hj
    simp [Nat.choose_eq_zero_of_lt (show k-j<k by omega)]
  · simp

private lemma determinant (n : ℕ) : (corner n).det=1 := by
  have tri : (corner n).IsLowerTriangular := by
    intro i j hij
    change i.val < j.val at hij
    change (entry i.val j.val:ℚ)=0
    rw [above _ _ hij]
    norm_num
  rw [det_of_isLowerTriangular _ tri]
  simp [corner,onDiag]

end InverseRowSums

theorem OMA.solution : type_of% @OMA.S_oeis_a114278.main := by
  intro n
  have unit : IsUnit (corner n).det := by rw [InverseRowSums.determinant]; exact isUnit_one
  have h := congrArg (fun B : Matrix (Fin (n+1)) (Fin (n+1)) ℚ => B (Fin.last n) 0)
    (nonsing_inv_mul (corner n) unit)
  change ∑ j : Fin (n+1), (corner n)⁻¹ (Fin.last n) j*(corner n) j 0 =
    (1 : Matrix (Fin (n+1)) (Fin (n+1)) ℚ) (Fin.last n) 0 at h
  have ones (j : Fin (n+1)) : corner n j 0 = 1 := by simp [corner,InverseRowSums.firstEntry]
  simp only [ones,mul_one,Matrix.one_apply] at h
  rw [h]
  cases n with
  | zero => simp
  | succ n => simp [Fin.ext_iff]
