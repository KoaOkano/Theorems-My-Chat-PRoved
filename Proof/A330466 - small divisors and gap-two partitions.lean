import OMAStatements.S_oeis_a330466
import Mathlib.Tactic

open OMA.S_oeis_a330466 Finset

namespace GapTwoParts

private lemma total (a k : ℕ) : partitionTotal a k = k*(a+k) := by
  induction k with
  | zero => simp [partitionTotal]
  | succ k ih =>
    unfold partitionTotal at ih ⊢
    rw [sum_range_succ,ih]
    ring

private lemma existsParts (n k : ℕ) (hn : 0<n) :
    (∃ a, partitionTotal a k=n) ↔ k∣n ∧ k≤n.sqrt := by
  rw [Nat.le_sqrt]
  constructor
  · rintro ⟨a,ha⟩
    rw [total] at ha
    rw [← ha]
    exact ⟨dvd_mul_right _ _,Nat.mul_le_mul_left _ (by omega)⟩
  · rintro ⟨⟨q,rfl⟩,h⟩
    have hk : 0<k := by by_contra! hz; simp [show k=0 by omega] at hn
    have le : k≤q := Nat.le_of_mul_le_mul_left h hk
    refine ⟨q-k,?_⟩
    rw [total,Nat.sub_add_cancel le]

end GapTwoParts

theorem OMA.solution : type_of% @OMA.S_oeis_a330466.main := by
  classical
  intro n hn
  let s := n.divisors.filter (fun k => k≤n.sqrt)
  have equivalent (k : ℕ) : (∃ a, partitionTotal a k=n) ↔ k∈s := by
    simpa [s,Nat.mem_divisors,hn.ne'] using GapTwoParts.existsParts n k hn
  have sub : s ⊆ range (n+1) := by
    intro k hk
    have hd := (Nat.mem_divisors.mp (mem_filter.mp hk).1).1
    exact mem_range.mpr (by have := Nat.le_of_dvd hn hd; omega)
  change ∑ k ∈ range (n+1), rowEntry n k = ∑ k ∈ s, k
  simp only [rowEntry,equivalent]
  rw [← sum_filter]
  have inter : (range (n+1)).filter (fun k => k∈s) = s := by
    ext k
    simp only [mem_filter]
    exact ⟨And.right,fun hk => ⟨sub hk,hk⟩⟩
  rw [inter]
