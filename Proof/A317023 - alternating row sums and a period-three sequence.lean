import OMAStatements.S_oeis_a317023
import Mathlib.Tactic

open OMA.S_oeis_a317023 Finset

namespace AlternatingBinomialRows

private def diagonal (n : ℕ) : ℤ :=
  ∑ k ∈ range (n+1), (-1:ℤ)^k*(k.choose (n-k):ℤ)

private lemma collapse (n : ℕ) :
    ∑ k ∈ range (n+1+1), (-1:ℤ)^k*entry (n+1) k = diagonal n := by
  have full : ∑ k ∈ range (n+1+1), (-1:ℤ)^k*((n+1).choose k:ℤ) = 0 := by
    simpa using (add_pow (-1:ℤ) 1 (n+1)).symm
  unfold entry
  simp only [mul_sub,sum_sub_distrib,full,zero_sub]
  rw [sum_range_succ' _ (n+1)]
  simp only [add_tsub_cancel_right,Nat.succ_ne_zero,if_false,if_true,mul_zero,add_zero,
    Nat.add_sub_add_right]
  unfold diagonal
  rw [← sum_neg_distrib]
  apply sum_congr rfl
  intro k _
  rw [pow_succ]
  ring

private lemma recurrence (n : ℕ) : diagonal (n+2) = -diagonal (n+1)-diagonal n := by
  let term (r k : ℕ) : ℤ := (-1:ℤ)^k*(k.choose (r-k):ℤ)
  have split (k : ℕ) (hk : k≤n) :
      term (n+2) (k+1) = -term (n+1) k - term n k := by
    unfold term
    rw [show n+2-(k+1)=(n-k)+1 by omega, Nat.choose_succ_succ,
      show n+1-k=(n-k)+1 by omega,pow_succ]
    push_cast
    ring
  have interior : ∑ k ∈ range (n+1), term (n+2) (k+1) =
      -(∑ k ∈ range (n+1), term (n+1) k) - ∑ k ∈ range (n+1), term n k := by
    rw [← sum_neg_distrib,← sum_sub_distrib]
    exact sum_congr rfl (fun k hk => split k (by have := mem_range.mp hk; omega))
  have last (a : ℕ) : term a a = (-1:ℤ)^a := by simp [term]
  have zero : term (n+2) 0=0 := by simp [term]
  change (∑ k ∈ range (n+2+1), term (n+2) k) =
    -(∑ k ∈ range (n+1+1), term (n+1) k) - ∑ k ∈ range (n+1), term n k
  rw [sum_range_succ' _ (n+2),zero,add_zero,sum_range_succ _ (n+1),interior,
    sum_range_succ (term (n+1)) (n+1),last,last,pow_succ (-1:ℤ) (n+1)]
  ring

private lemma agrees (n : ℕ) : diagonal n = target (n+1) := by
  induction n using Nat.twoStepInduction with
  | zero => decide
  | one => decide
  | more n ih jh => rw [recurrence,target,ih,jh]

end AlternatingBinomialRows

theorem OMA.solution : type_of% @OMA.S_oeis_a317023.main := by
  intro n
  cases n with
  | zero => decide
  | succ n => exact (AlternatingBinomialRows.collapse n).trans (AlternatingBinomialRows.agrees n)
