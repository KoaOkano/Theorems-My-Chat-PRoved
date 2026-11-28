import OMAStatements.S_oeis_a137777
import Mathlib.Tactic

open OMA.S_oeis_a137777 Finset Polynomial

namespace BernoulliDerivativeRows

private lemma coeffSum (m : ℕ) :
    ∑ k ∈ range (m+1), (Polynomial.bernoulli m).coeff k = bernoulli' m := by
  have deg : (Polynomial.bernoulli m).natDegree ≤ m := by
    apply natDegree_le_iff_coeff_eq_zero.mpr
    intro i hi
    simp [coeff_bernoulli,not_le.mpr hi]
  have h := Polynomial.eval_eq_sum_range' (p:=Polynomial.bernoulli m) (n:=m+1) (by omega) (1:ℚ)
  simpa only [bernoulli_eval_one,one_pow,mul_one] using h.symm

end BernoulliDerivativeRows

theorem OMA.solution : type_of% @OMA.S_oeis_a137777.main := by
  intro n
  unfold derivativeEntry
  rw [← mul_sum,BernoulliDerivativeRows.coeffSum]
  cases n with
  | zero => norm_num [targetSequence,bernoulli'_one,Nat.factorial_succ]
  | succ n =>
    rw [← bernoulli_eq_bernoulli'_of_ne_one (by omega : n+1+1≠1)]
    simp [targetSequence,show ¬(n+1+2≤2) by omega]
    <;> ring
