import OMAStatements.S_oeis_a039692
import Mathlib.Tactic

open OMA.S_oeis_a039692 Finset

namespace JabotinskyRows

private lemma cycles (k : ℕ) : ∑ m ∈ range (k+1), Nat.stirlingFirst k m = k.factorial := by
  induction k with
  | zero => simp
  | succ k ih =>
    have left : ∑ m ∈ range (k+1), Nat.stirlingFirst k (m+1) + Nat.stirlingFirst k 0 =
        k.factorial := by
      rw [← sum_range_succ',sum_range_succ,Nat.stirlingFirst_eq_zero_of_lt (by omega : k < k+1),add_zero,ih]
    rw [sum_range_succ' _ (k+1),Nat.stirlingFirst_succ_zero,add_zero]
    simp only [Nat.stirlingFirst_succ_succ,sum_add_distrib,← mul_sum,ih,Nat.factorial_succ]
    cases k with
    | zero => decide
    | succ k =>
      rw [Nat.stirlingFirst_succ_zero,add_zero] at left
      rw [left]
      ring

private lemma padded (n k : ℕ) (hk : k≤n) :
    ∑ m ∈ range (n+1), Nat.stirlingFirst k m = k.factorial := by
  obtain ⟨t,rfl⟩ := Nat.exists_eq_add_of_le hk
  rw [show k+t+1=k+1+t by omega,sum_range_add,cycles]
  have z : ∑ m ∈ range t, Nat.stirlingFirst k (k+1+m) = 0 := by
    apply sum_eq_zero
    intro m _
    exact Nat.stirlingFirst_eq_zero_of_lt (by omega)
  rw [z,add_zero]

private lemma diagonal (n : ℕ) : ∑ k ∈ range (n+1), k.choose (n-k) = Nat.fib (n+1) := by
  rw [Nat.fib_succ_eq_sum_choose]
  exact (Nat.sum_antidiagonal_eq_sum_range_succ (fun a b => a.choose b) n).symm

end JabotinskyRows

theorem OMA.solution : type_of% @OMA.S_oeis_a039692.main := by
  intro n _
  unfold entry
  rw [← mul_sum,sum_comm]
  congr 1
  rw [← JabotinskyRows.diagonal]
  push_cast
  apply sum_congr rfl
  intro k hk
  rw [← sum_div,← sum_mul]
  have e : ∑ m ∈ range (n+1), (Nat.stirlingFirst k m:ℚ) = (k.factorial:ℚ) := by
    exact_mod_cast JabotinskyRows.padded n k (by have := mem_range.mp hk; omega)
  rw [e]
  field_simp
