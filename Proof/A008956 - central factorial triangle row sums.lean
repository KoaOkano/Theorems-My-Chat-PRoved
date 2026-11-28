import OMAStatements.S_oeis_a008956
import Mathlib.Tactic

open OMA.S_oeis_a008956 Finset

namespace CentralFactorialRows

private lemma outside (n k : ℕ) (hk : n<k) : entry n k=0 := by
  induction n generalizing k with
  | zero => cases k with
    | zero => omega
    | succ k => rfl
  | succ n ih =>
    cases k with
    | zero => omega
    | succ k => simp [entry,ih k (by omega),ih (k+1) (by omega)]

private lemma first (n : ℕ) : entry n 0 = 1 := by cases n <;> rfl

end CentralFactorialRows

theorem OMA.solution : type_of% @OMA.S_oeis_a008956.main := by
  intro n
  induction n with
  | zero => simp [entry,absOddCoefficient]
  | succ n ih =>
    have shifted : ∑ k ∈ range (n+1), entry n (k+1) + 1 =
        ∑ k ∈ range (n+1), entry n k := by
      have a := sum_range_succ' (entry n) (n+1)
      have b := sum_range_succ (entry n) (n+1)
      rw [CentralFactorialRows.first n] at a
      rw [CentralFactorialRows.outside n (n+1) (by omega),add_zero] at b
      exact a.symm.trans b
    have prod : absOddCoefficient (n+1) = absOddCoefficient n*((2*n+1)^2+1) := by
      simp [absOddCoefficient,prod_range_succ]
    rw [sum_range_succ' _ (n+1),prod]
    simp only [entry,sum_add_distrib,← mul_sum]
    rw [Nat.add_assoc,shifted,ih]
    ring
