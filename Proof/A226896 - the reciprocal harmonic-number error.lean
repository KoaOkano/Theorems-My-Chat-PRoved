import OMAStatements.S_oeis_a226896
import Mathlib.Tactic

open Filter Topology Real Set

namespace HarmonicReciprocal

private noncomputable def poly (a x : ℝ) := x/2 - x^2/12 + a*x^3
private noncomputable def err (a x : ℝ) :=
  poly a x - poly a (x/(1+x)) - (Real.log (1+x)-x/(1+x))
private noncomputable def slope (a x : ℝ) :=
  x^3*(72*a+(108*a-1)*x+(72*a-1)*x^2+18*a*x^3)/(6*(1+x)^4)

private lemma dpoly (a x : ℝ) : HasDerivAt (poly a) (1/2-x/6+3*a*x^2) x := by
  have d := hasDerivAt_id x
  apply (((d.div_const 2).sub ((d.pow 2).div_const 12)).add ((d.pow 3).const_mul a)).congr_deriv
  try dsimp
  ring

private lemma derivative (a x : ℝ) (hx : 0≤x) : HasDerivAt (err a) (slope a x) x := by
  have d := hasDerivAt_id x
  have u := (hasDerivAt_const x (1:ℝ)).add d
  have den : 1+x≠0 := by linarith
  have q := d.div u den
  have f := ((dpoly a x).sub ((dpoly a _).comp x q)).sub ((u.log den).sub q)
  apply f.congr_deriv
  dsimp [slope]
  field_simp [den]
  <;> ring

private lemma bracket (x : ℝ) (hx : 0≤x) : err (-1) x ≤ 0 ∧ 0 ≤ err 1 x := by
  have cont (a : ℝ) : ContinuousOn (err a) (Ici 0) :=
    fun y hy => (derivative a y hy).continuousAt.continuousWithinAt
  have monot : MonotoneOn (err 1) (Ici 0) := by
    apply monotoneOn_of_hasDerivWithinAt_nonneg (convex_Ici 0) (cont 1)
      (f':=slope 1)
    · intro y hy
      exact (derivative 1 y (interior_subset hy)).hasDerivWithinAt
    · intro y hy
      have yp : (0:ℝ)≤y := interior_subset hy
      unfold slope
      norm_num
      positivity
  have anti : AntitoneOn (err (-1)) (Ici 0) := by
    apply antitoneOn_of_hasDerivWithinAt_nonpos (convex_Ici 0) (cont (-1))
      (f':=slope (-1))
    · intro y hy
      exact (derivative (-1) y (interior_subset hy)).hasDerivWithinAt
    · intro y hy
      have yp : (0:ℝ)≤y := interior_subset hy
      have E : slope (-1) y = -(y^3*(72+109*y+73*y^2+18*y^3)/(6*(1+y)^4)) := by
        unfold slope; ring
      rw [E]
      exact neg_nonpos.mpr (by positivity)
  have lo := anti (show (0:ℝ)∈Ici 0 by simp) hx hx
  have hi := monot (show (0:ℝ)∈Ici 0 by simp) hx hx
  simpa [err,poly] using And.intro lo hi

private noncomputable def D (n : ℕ) := (harmonic n:ℝ) - Real.log n
private noncomputable def adjusted (a : ℝ) (n : ℕ) := D n - poly a (1/(n:ℝ))
private noncomputable def delta (n : ℕ) := D n - Real.eulerMascheroniConstant

private lemma dstep (n : ℕ) (hn : 0<n) :
    D n-D (n+1) = Real.log (1+1/(n:ℝ)) - 1/((n:ℝ)+1) := by
  have pos : (0:ℝ)<n := by exact_mod_cast hn
  have logid : Real.log (1+1/(n:ℝ)) = Real.log ((n:ℝ)+1) - Real.log n := by
    rw [show 1+1/(n:ℝ)=((n:ℝ)+1)/n by field_simp,Real.log_div (by positivity) pos.ne']
  unfold D
  rw [harmonic_succ,logid]
  push_cast
  ring

private lemma step (n : ℕ) (hn : 0<n) :
    adjusted 1 n ≤ adjusted 1 (n+1) ∧ adjusted (-1) (n+1) ≤ adjusted (-1) n := by
  have pos : (0:ℝ)<n := by exact_mod_cast hn
  have h := bracket (1/(n:ℝ)) (by positivity)
  have E : (1/(n:ℝ))/(1+1/n)=1/((n:ℝ)+1) := by field_simp
  unfold err at h
  rw [E] at h
  have hd := dstep n hn
  unfold adjusted
  push_cast
  constructor <;> linarith [h.1,h.2]

private lemma adjustedLimit (a : ℝ) : Tendsto (adjusted a) atTop (𝓝 Real.eulerMascheroniConstant) := by
  have inv : Tendsto (fun n : ℕ => 1/(n:ℝ)) atTop (𝓝 0) := tendsto_one_div_atTop_nhds_zero_nat
  have p := (dpoly a 0).continuousAt.tendsto.comp inv
  have t := Real.tendsto_harmonic_sub_log.sub p
  change Tendsto (fun n : ℕ => (harmonic n:ℝ)-Real.log n-poly a (1/(n:ℝ))) atTop _
  simpa [Function.comp_def,poly] using t

private lemma estimates (n : ℕ) (hn : 0<n) :
    poly (-1) (1/(n:ℝ)) ≤ delta n ∧ delta n ≤ poly 1 (1/(n:ℝ)) := by
  have both (k : ℕ) (hk : n≤k) :
      adjusted 1 n ≤ adjusted 1 k ∧ adjusted (-1) k ≤ adjusted (-1) n := by
    induction k, hk using Nat.le_induction with
    | base => exact ⟨le_rfl,le_rfl⟩
    | succ k hk ih =>
      have S := step k (by omega)
      exact ⟨ih.1.trans S.1,S.2.trans ih.2⟩
  have hi : adjusted 1 n ≤ eulerMascheroniConstant := by
    apply le_of_tendsto_of_tendsto tendsto_const_nhds (adjustedLimit 1)
    filter_upwards [eventually_ge_atTop n] with k hk using (both k hk).1
  have lo : eulerMascheroniConstant ≤ adjusted (-1) n := by
    apply le_of_tendsto_of_tendsto (adjustedLimit (-1)) tendsto_const_nhds
    filter_upwards [eventually_ge_atTop n] with k hk using (both k hk).2
  unfold adjusted at hi lo
  unfold delta
  constructor <;> linarith

private noncomputable def second (n : ℕ) : ℝ := (n:ℝ)^2*(delta n-1/(2*(n:ℝ)))

private lemma scaledBound (n : ℕ) (hn : 0<n) :
    -(1:ℝ)/12-1/n ≤ second n ∧ second n ≤ -(1:ℝ)/12+1/n := by
  have nr : (0:ℝ)<n := by exact_mod_cast hn
  obtain ⟨lo,hi⟩ := estimates n hn
  have simplify (a : ℝ) :
      (n:ℝ)^2*(poly a (1/(n:ℝ)) - 1/(2*(n:ℝ))) = -1/12 + a/n := by
    unfold poly
    field_simp
    <;> ring
  have low := mul_le_mul_of_nonneg_left (sub_le_sub_right lo (1/(2*(n:ℝ)))) (sq_nonneg (n:ℝ))
  have high := mul_le_mul_of_nonneg_left (sub_le_sub_right hi (1/(2*(n:ℝ)))) (sq_nonneg (n:ℝ))
  rw [simplify] at low high
  unfold second
  constructor
  · calc
      -(1:ℝ)/12-1/n = -1/12+(-1)/n := by ring
      _ ≤ _ := low
  · exact high

private lemma secondLimit : Tendsto second atTop (𝓝 (-(1:ℝ)/12)) := by
  have inv : Tendsto (fun n : ℕ => 1/(n:ℝ)) atTop (𝓝 0) := tendsto_one_div_atTop_nhds_zero_nat
  have L : Tendsto (fun n : ℕ => -(1:ℝ)/12-1/n) atTop (𝓝 (-(1:ℝ)/12)) := by
    simpa using (tendsto_const_nhds (x:=-(1:ℝ)/12)).sub inv
  have H : Tendsto (fun n : ℕ => -(1:ℝ)/12+1/n) atTop (𝓝 (-(1:ℝ)/12)) := by
    simpa using inv.const_add (-(1:ℝ)/12)
  apply tendsto_of_tendsto_of_tendsto_of_le_of_le' L H
  · filter_upwards [eventually_gt_atTop 0] with n hn using (scaledBound n hn).1
  · filter_upwards [eventually_gt_atTop 0] with n hn using (scaledBound n hn).2

private lemma firstLimit : Tendsto (fun n : ℕ => (n:ℝ)*delta n) atTop (𝓝 ((1:ℝ)/2)) := by
  have inv : Tendsto (fun n : ℕ => 1/(n:ℝ)) atTop (𝓝 0) := tendsto_one_div_atTop_nhds_zero_nat
  have h := (secondLimit.mul inv).const_add ((1:ℝ)/2)
  apply (show Tendsto (fun n : ℕ => 1/2+second n*(1/(n:ℝ))) atTop (𝓝 ((1:ℝ)/2)) by simpa using h).congr'
  filter_upwards [eventually_gt_atTop 0] with n hn
  have nr : (0:ℝ)<n := by exact_mod_cast hn
  unfold second
  field_simp
  <;> ring

end HarmonicReciprocal

open HarmonicReciprocal

theorem OMA.solution : type_of% @OMA.S_oeis_a226896.main := by
  have t := (secondLimit.const_mul (-2)).div firstLimit (by norm_num)
  have conv : Tendsto (fun n : ℕ => (-2)*second n/((n:ℝ)*delta n)) atTop (𝓝 ((1:ℝ)/3)) := by
    norm_num [Pi.div_def] at t ⊢
    exact t
  apply conv.congr'
  have positive := firstLimit.eventually_const_lt (by norm_num : (0:ℝ)<1/2)
  filter_upwards [eventually_gt_atTop 0,positive] with n hn prodPos
  have nr : (0:ℝ)<n := by exact_mod_cast hn
  have dn : delta n ≠ 0 := by
    intro h
    change 0 < (n:ℝ)*delta n at prodPos
    simp [h] at prodPos
  have repl : (harmonic n:ℝ)-eulerMascheroniConstant-Real.log n = delta n := by unfold delta D; ring
  rw [repl]
  unfold second
  field_simp
  <;> ring
