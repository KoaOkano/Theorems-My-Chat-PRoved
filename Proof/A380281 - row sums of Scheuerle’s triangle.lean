import OMAStatements.S_oeis_a380281
import Mathlib.Tactic

open OMA.S_oeis_a380281 Finset

namespace ScheuerleTriangle

private lemma odd_succ (k : ℕ) : oddProduct (k+1) = oddProduct k * (2*k+1) := by
  simp [oddProduct,prod_range_succ]

private lemma half (k : ℕ) : (2:ℝ)^k * halfRising k = oddProduct k := by
  induction k with
  | zero => norm_num [halfRising,oddProduct]
  | succ k ih =>
    rw [odd_succ,Nat.cast_mul,pow_succ]
    have S : halfRising (k+1) = halfRising k * ((k:ℝ)+1/2) := by
      simp [halfRising,prod_range_succ]
    rw [S,← ih]
    push_cast
    ring

private lemma evenFactorial (k : ℕ) :
    (2*k).factorial = oddProduct k * (2^k * k.factorial) := by
  induction k with
  | zero => norm_num [oddProduct]
  | succ k ih =>
    rw [show 2*(k+1)=2*k+1+1 by omega,Nat.factorial_succ (2*k+1),
      Nat.factorial_succ (2*k),ih,odd_succ,pow_succ,Nat.factorial_succ k]
    ring

private lemma coefficient (k t : ℕ) :
    Nat.choose (2*(k+t)+1) (2*k+1) * oddProduct t * oddProduct k * (2*k+1) =
      oddProduct (k+t+1) * Nat.choose (k+t) k := by
  have large := Nat.choose_mul_factorial_mul_factorial (show 2*k+1 ≤ 2*(k+t)+1 by omega)
  rw [show 2*(k+t)+1-(2*k+1) = 2*t by omega] at large
  have small := Nat.choose_mul_factorial_mul_factorial (show k ≤ k+t by omega)
  rw [show k+t-k=t by omega] at small
  apply Nat.eq_of_mul_eq_mul_right (show 0 < 2^(k+t)*k.factorial*t.factorial by positivity)
  calc
    _ = Nat.choose (2*(k+t)+1) (2*k+1) * (2*k+1).factorial * (2*t).factorial := by
      rw [Nat.factorial_succ (2*k),evenFactorial,evenFactorial,pow_add]
      ring
    _ = (2*(k+t)+1).factorial := large
    _ = _ := by
      rw [Nat.factorial_succ (2*(k+t)),evenFactorial,odd_succ,← small]
      ring

private lemma term (n k : ℕ) (hk : k≤n) :
    entry n k = (oddProduct (n+1):ℝ) * (Nat.choose n k:ℝ)/(2*k+1) := by
  obtain ⟨t,rfl⟩ := Nat.exists_eq_add_of_le hk
  rw [entry,show k+t-k=t by omega,pow_add]
  calc
    _ = (Nat.choose (2*(k+t)+1) (2*k+1):ℝ) *
        (2^t*halfRising t)*(2^k*halfRising k) := by ring
    _ = _ := by
      rw [half,half]
      apply (eq_div_iff (by positivity)).mpr
      exact_mod_cast coefficient k t

private lemma integration (n : ℕ) :
    (∫ x : ℝ in 0..1, (1+x^2)^n) =
      ∑ k ∈ range (n+1), (Nat.choose n k:ℝ)/(2*k+1) := by
  have expand (x : ℝ) : (1+x^2)^n =
      ∑ k ∈ range (n+1), x^(2*k)*(Nat.choose n k:ℝ) := by
    rw [add_comm (1:ℝ),add_pow]
    simp only [one_pow,mul_one,pow_mul]
  have integrable (k : ℕ) : IntervalIntegrable (fun x : ℝ => x^(2*k)*(Nat.choose n k:ℝ))
      MeasureTheory.volume 0 1 := (by fun_prop : Continuous _).intervalIntegrable _ _
  simp_rw [expand]
  rw [intervalIntegral.integral_finsetSum (fun k _ => integrable k)]
  apply sum_congr rfl
  intro k _
  rw [intervalIntegral.integral_mul_const,integral_pow]
  simp [div_eq_mul_inv,mul_comm]

end ScheuerleTriangle

theorem OMA.solution : type_of% @OMA.S_oeis_a380281.main := by
  intro n
  rw [ScheuerleTriangle.integration,mul_sum]
  apply sum_congr rfl
  intro k hk
  rw [ScheuerleTriangle.term n k (by have := mem_range.mp hk; omega)]
  ring
