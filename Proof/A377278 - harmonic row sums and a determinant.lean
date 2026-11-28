import OMAStatements.S_oeis_a377278
import Mathlib.Tactic

open OMA.S_oeis_a377278 Finset

namespace HarmonicRowSum

private lemma dpos (k : ℕ) (hk : 0<k) : 0 < rowDivisor k := by
  unfold rowDivisor
  have h := one_lt_pow₀ (by norm_num : (1:ℚ)<2) (Nat.ne_of_gt hk)
  linarith

private lemma step (k : ℕ) :
    1/(rowDivisor (k+1)*rowDivisor (k+2)) + 1/rowDivisor (k+2) =
      1/rowDivisor (k+1) - 1/rowDivisor (k+2) := by
  have r : rowDivisor (k+2)=2*rowDivisor (k+1)+1 := by unfold rowDivisor; rw [pow_succ (2:ℚ) (k+1)]; ring
  have a := (dpos (k+1) (by omega)).ne'
  have b := (dpos (k+2) (by omega)).ne'
  field_simp
  linarith

private lemma sumRow (r : ℕ) : row r = 1-∑ j ∈ range r, 1/rowDivisor (j+2) := by
  induction r with
  | zero => norm_num [row,rowDivisor]
  | succ r ih =>
    have nextRow : row (r+1) = row r - 1/rowDivisor (r+2) := by
      unfold row
      rw [sum_range_succ]
      linarith only [step r]
    rw [nextRow,ih,sum_range_succ]
    ring

-- The Schur complement evaluates the determinant of the original principal matrix.
open Matrix in
private lemma determinant (r : ℕ) :
    (principal r).det = twoFactorial r*(1-∑ i : Fin r, 1/rowDivisor (i.val+2)) := by
  classical
  let d (i : Fin r) := rowDivisor (i.val+2)
  let e (i : Fin r) := (d i)⁻¹
  have pos (i : Fin r) : d i ≠ 0 := (dpos _ (by omega)).ne'
  letI : Invertible (diagonal d) :=
    ⟨diagonal e,by
      rw [diagonal_mul_diagonal]
      ext i j
      by_cases h : i=j <;> simp [diagonal,e,h,Matrix.one_apply,pos],
    by
      rw [diagonal_mul_diagonal]
      ext i j
      by_cases h : i=j <;> simp [diagonal,e,h,Matrix.one_apply,pos]⟩
  have inverse : ⅟(diagonal d) = diagonal e := rfl
  let a : Matrix (Fin 1) (Fin 1) ℚ := Matrix.of fun _ _ => 1
  let b : Matrix (Fin 1) (Fin r) ℚ := Matrix.of fun _ _ => 1
  let c : Matrix (Fin r) (Fin 1) ℚ := Matrix.of fun _ _ => 1
  calc
    (principal r).det = (diagonal d).det * (a - b * ⅟(diagonal d) * c).det :=
      det_fromBlocks₂₂ a b c (diagonal d)
    _ = _ := ?_
  rw [inverse,det_diagonal,det_fin_one]
  simp [a,b,c,Matrix.sub_apply,Matrix.mul_apply,diagonal,e,d,twoFactorial,one_div]

end HarmonicRowSum

theorem OMA.solution : type_of% @OMA.S_oeis_a377278.main := by
  intro r
  rw [HarmonicRowSum.determinant,HarmonicRowSum.sumRow,
    Fin.sum_univ_eq_sum_range (fun j => 1/rowDivisor (j+2))]
  have nonzero : twoFactorial r ≠ 0 := prod_ne_zero_iff.mpr (fun i _ => (HarmonicRowSum.dpos _ (by omega)).ne')
  field_simp
