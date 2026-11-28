import OMAStatements.S_oeis_a357583
import Mathlib.Tactic

open OMA.S_oeis_a357583 Finset Polynomial

namespace ConvolutionRow

variable {S : Type} [CommSemiring S] (w : ℕ → S)

private lemma vanishes (k i : ℕ) (hi : i<k) : convolution w k i=0 := by
  induction k generalizing i with
  | zero => omega
  | succ k ih =>
    rw [OMA.S_oeis_a357583.convolution]
    apply sum_eq_zero
    intro j hj
    rw [ih j (by have := mem_range.mp hj; omega),zero_mul]

private lemma padded (i n : ℕ) (hi : i≤n) :
    ∑ k ∈ range (n+1), C (convolution w k i)*X^k = rowPolynomial w i := by
  obtain ⟨t,rfl⟩ := Nat.exists_eq_add_of_le hi
  rw [show i+t+1=i+1+t by omega,sum_range_add]
  have tail : ∑ k ∈ range t, C (convolution w (i+1+k) i)*X^(i+1+k) = 0 := by
    apply sum_eq_zero
    intro k _
    simp [vanishes w _ _ (show i < i+1+k by omega)]
  rw [tail,add_zero]
  rfl

private lemma rowNext (n : ℕ) :
    rowPolynomial w (n+1) =
      X*∑ i ∈ range (n+1), rowPolynomial w i*C (w (n+1-i)) := by
  change (∑ k ∈ range (n+1+1), C (convolution w k (n+1))*X^k) = _
  rw [sum_range_succ' _ (n+1)]
  conv_lhs =>
    simp only [OMA.S_oeis_a357583.convolution,if_neg (Nat.succ_ne_zero n),map_zero,zero_mul,add_zero,
      map_sum,map_mul,sum_mul]
  rw [sum_comm,mul_sum]
  apply sum_congr rfl
  intro i hi
  have pad := padded w i n (by have := mem_range.mp hi; omega)
  rw [← pad,sum_mul,mul_sum]
  apply sum_congr rfl
  intro k _
  rw [pow_succ]
  ring

private lemma recursiveSum (m p : ℕ) :
    recursion w m p = ∑ i ∈ range (m+1), rowPolynomial w i*C (w (p+m+1-i)) := by
  induction m generalizing p with
  | zero => simp [recursion,rowPolynomial,OMA.S_oeis_a357583.convolution]
  | succ m ih =>
    have lastRow : X*recursion w m 0 = rowPolynomial w (m+1) := by
      rw [ih 0,rowNext]
      simp
    rw [recursion,lastRow,ih (p+1),sum_range_succ _ (m+1)]
    rw [show p+1+m+1=p+(m+1)+1 by omega,
      show p+(m+1)+1-(m+1)=p+1 by omega]

private lemma identity (m : ℕ) : rowPolynomial w (m+1) = X*recursion w m 0 := by
  rw [rowNext,recursiveSum]
  simp

end ConvolutionRow

theorem OMA.solution : type_of% @OMA.S_oeis_a357583.main := by
  exact ⟨ConvolutionRow.identity givenWeight,fun S _ w m => ConvolutionRow.identity w m⟩
