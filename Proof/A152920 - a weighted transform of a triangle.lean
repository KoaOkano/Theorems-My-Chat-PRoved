import OMAStatements.S_oeis_a152920
import Mathlib.Tactic

open OMA.S_oeis_a152920 Finset Polynomial

namespace WeightedTriangle

private def weight (p k : ℕ) : ℚ := 2^k * (Nat.choose (p+k) p : ℚ)

private lemma rectFormula (n p : ℕ) :
    rectangular n p = ∑ k ∈ range (n+1), weight p k := by
  unfold rectangular
  rw [finsetSum_coeff,show n+p+1=p+(n+1) by omega,sum_range_add]
  have zero : ∑ j ∈ range p, ((X+C (2:ℚ))^j).coeff p = 0 := by
    apply sum_eq_zero
    intro j hj
    simp [coeff_X_add_C_pow, Nat.choose_eq_zero_of_lt (mem_range.mp hj)]
  rw [zero,zero_add]
  apply sum_congr rfl
  intro k _
  simp [coeff_X_add_C_pow,weight]

private lemma step (p k : ℕ) :
    ((k:ℚ)+1)*weight p (k+1) = (2*p+k+2)*weight p k + (k:ℚ)*weight p k := by
  have h := Nat.choose_mul_succ_eq (p+k) p
  rw [show p+k+1-p=k+1 by omega] at h
  have q : (Nat.choose (p+k) p:ℚ) * ((p:ℚ)+k+1) =
      (Nat.choose (p+(k+1)) p:ℚ) * ((k:ℚ)+1) := by
    exact_mod_cast h
  unfold weight
  rw [pow_succ]
  linear_combination -(2*(2:ℚ)^k)*q

private lemma telescope (m p : ℕ) :
    ∑ k ∈ range m, (2*(p:ℚ)+2+k)*weight p k = (m:ℚ)*weight p m := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [sum_range_succ,ih]
    push_cast
    linarith only [step p m]

private lemma interiorSum (n p : ℕ) :
    ∑ k ∈ range (n+1), (Nat.choose (p+k) p:ℚ)*triangle (n+1) k =
        ((n:ℚ)+p+2)*(∑ k ∈ range (n+1), weight p k)
        - (∑ k ∈ range (n+1), (2*(p:ℚ)+2+k)*weight p k)/2 := by
  rw [mul_sum,sum_div,← sum_sub_distrib]
  apply sum_congr rfl
  intro k _
  unfold weight triangle
  push_cast
  ring

end WeightedTriangle

theorem OMA.solution : type_of% @OMA.S_oeis_a152920.main := by
  intro n p
  rw [weighted,sum_range_succ,WeightedTriangle.interiorSum,WeightedTriangle.telescope,
    WeightedTriangle.rectFormula]
  apply (div_eq_iff (by positivity)).mpr
  unfold triangle WeightedTriangle.weight
  push_cast
  ring
