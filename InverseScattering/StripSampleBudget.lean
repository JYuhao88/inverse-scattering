module

public import Mathlib.Analysis.Complex.CanonicalDecomposition
public import Mathlib.Analysis.Complex.RemovableSingularity
public import Mathlib.Analysis.Complex.AbsMax
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Finite disk zero bounds for bounded holomorphic observations -/

public noncomputable section

set_option autoImplicit false

namespace InverseScattering

open Filter Metric Set
open scoped Topology ComplexConjugate BigOperators Classical

/-- The disk Blaschke factor with a zero at `a`, normalized to have
unit modulus on the circle of radius `R`. -/
@[expose] def stripDiskFactor (R : ℝ) (a z : ℂ) : ℂ :=
  (R : ℂ) * (z - a) / ((R : ℂ) ^ 2 - conj a * z)

private theorem stripDiskFactor_denom_ne {R : ℝ} {a z : ℂ}
    (ha : a ∈ ball 0 R) (hz : z ∈ closedBall 0 R) :
    (R : ℂ) ^ 2 - conj a * z ≠ 0 := by
  have ha' : ‖a‖ < R := mem_ball_zero_iff.mp ha
  have hz' : ‖z‖ ≤ R := mem_closedBall_zero_iff.mp hz
  have hR : 0 < R := (norm_nonneg a).trans_lt ha'
  have h : ‖conj a * z‖ < ‖(R : ℂ) ^ 2‖ := by
    rw [norm_mul, Complex.norm_conj, norm_pow, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hR,
      pow_two]
    exact (mul_le_mul_of_nonneg_left hz' (norm_nonneg a)).trans_lt
      (mul_lt_mul_of_pos_right ha' hR)
  exact sub_ne_zero.mpr fun heq => h.ne (congrArg norm heq.symm)

private theorem stripDiskFactor_norm_on_sphere {R : ℝ} {a z : ℂ}
    (ha : a ∈ ball 0 R) (hz : z ∈ sphere 0 R) : ‖stripDiskFactor R a z‖ = 1 := by
  rw [stripDiskFactor, ← inv_div, ← Complex.canonicalFactor_apply, norm_inv,
    Complex.norm_canonicalFactor_eval_circle_eq_one ha hz, inv_one]

/-- Removing one Blaschke zero preserves the norm bound on the closed disk.
The divided difference supplies the holomorphic value at the zero. -/
theorem stripDisk_remove_zero {R B : ℝ} {a : ℂ} {f : ℂ → ℂ}
    (ha : a ∈ ball 0 R) (hf : DifferentiableOn ℂ f (closedBall 0 R))
    (hB : ∀ z ∈ closedBall 0 R, ‖f z‖ ≤ B) (ha0 : f a = 0) :
    ∃ g : ℂ → ℂ, DifferentiableOn ℂ g (closedBall 0 R) ∧
      (∀ z ∈ closedBall 0 R, ‖g z‖ ≤ B) ∧
      (∀ z ∈ closedBall 0 R, f z = stripDiskFactor R a z * g z) := by
  let g : ℂ → ℂ := fun z => (((R : ℂ) ^ 2 - conj a * z) / (R : ℂ)) * dslope f a z
  have hR : 0 < R := pos_of_mem_ball ha
  have hRC : (R : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hR.ne'
  have hd : DifferentiableOn ℂ (dslope f a) (closedBall 0 R) :=
    (Complex.differentiableOn_dslope (closedBall_mem_nhds_of_mem ha)).2 hf
  have hg : DifferentiableOn ℂ g (closedBall 0 R) := by
    dsimp only [g]
    have hm : DifferentiableOn ℂ
        (fun z : ℂ => (((R : ℂ) ^ 2 - conj a * z) / (R : ℂ))) (closedBall 0 R) := by
      fun_prop
    exact hm.mul hd
  have hmul (z : ℂ) (hz : z ∈ closedBall 0 R) : f z = stripDiskFactor R a z * g z := by
    have hn := stripDiskFactor_denom_ne ha hz
    calc
      f z = (z - a) * dslope f a z := by
        simpa only [smul_eq_mul, ha0, sub_zero] using (sub_smul_dslope f a z).symm
      _ = stripDiskFactor R a z * g z := by
        dsimp only [stripDiskFactor, g]
        rw [← mul_assoc, div_mul_div_comm]
        congr 1
        apply (eq_div_iff (mul_ne_zero hn hRC)).2
        ring
  have hbound : ∀ z ∈ closedBall 0 R, ‖g z‖ ≤ B := by
    intro z hz
    apply Complex.norm_le_of_forall_mem_frontier_norm_le
      (U := ball 0 R) isBounded_ball (hg.diffContOnCl_ball subset_rfl) _ _
    · intro x hx
      have hxs := frontier_ball_subset_sphere hx
      have hxc : x ∈ closedBall 0 R := sphere_subset_closedBall hxs
      have hfct := stripDiskFactor_norm_on_sphere ha hxs
      simpa only [hmul x hxc, norm_mul, hfct, one_mul] using hB x hxc
    · rwa [closure_ball _ hR.ne']
  exact ⟨g, hg, hbound, hmul⟩

/-- Finite Blaschke bound at a fixed closed disk. No zero multiplicities
are assumed, so the nodes are represented by a finite set. -/
theorem stripDisk_norm_le_mul_prod {R B : ℝ} (s : Finset ℂ) {f : ℂ → ℂ} {w : ℂ}
    (hf : DifferentiableOn ℂ f (closedBall 0 R)) (hw : w ∈ closedBall 0 R)
    (hB : ∀ z ∈ closedBall 0 R, ‖f z‖ ≤ B)
    (hs : ∀ a ∈ s, a ∈ ball 0 R) (hzero : ∀ a ∈ s, f a = 0) :
    ‖f w‖ ≤ B * ∏ a ∈ s, ‖stripDiskFactor R a w‖ := by
  classical
  induction s using Finset.induction_on generalizing f with
  | empty => simpa using hB w hw
  | insert a s ha ih =>
    have haR : a ∈ ball 0 R := hs a (Finset.mem_insert_self a s)
    obtain ⟨g, hg, hgB, hmul⟩ :=
      stripDisk_remove_zero haR hf hB (hzero a (Finset.mem_insert_self a s))
    have hgs (b : ℂ) (hb : b ∈ s) : b ∈ ball 0 R := hs b (Finset.mem_insert_of_mem hb)
    have hgz (b : ℂ) (hb : b ∈ s) : g b = 0 := by
      have hab : b ≠ a := fun h => ha (h ▸ hb)
      have hbc := ball_subset_closedBall (hgs b hb)
      have hFactor : stripDiskFactor R a b ≠ 0 := by
        have hR : (R : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr (pos_of_mem_ball haR).ne'
        exact div_ne_zero (mul_ne_zero hR (sub_ne_zero.mpr hab))
          (stripDiskFactor_denom_ne haR hbc)
      have hz := hzero b (Finset.mem_insert_of_mem hb)
      rw [hmul b hbc] at hz
      exact (mul_eq_zero.mp hz).resolve_left hFactor
    rw [Finset.prod_insert ha, hmul w hw, norm_mul]
    exact (mul_le_mul_of_nonneg_left (ih hg hgB hgs hgz) (norm_nonneg _)).trans_eq
      (mul_left_comm _ _ _)

/-- Finite Blaschke bound on the open unit disk for a uniformly bounded
holomorphic observation. Each factor is the pseudohyperbolic distance to
a distinct zero. -/
theorem stripDisk_unit_norm_le_mul_prod (s : Finset ℂ) {B : ℝ} {f : ℂ → ℂ} {w : ℂ}
    (hf : DifferentiableOn ℂ f (ball 0 1)) (hw : w ∈ ball 0 1)
    (hB : ∀ z ∈ ball 0 1, ‖f z‖ ≤ B)
    (hs : ∀ a ∈ s, a ∈ ball 0 1) (hzero : ∀ a ∈ s, f a = 0) :
    ‖f w‖ ≤ B * ∏ a ∈ s, ‖stripDiskFactor 1 a w‖ := by
  have hlt (a : ℂ) (ha : a ∈ ball 0 1) :
      ∀ᶠ R : ℝ in 𝓝[<] 1, ‖a‖ < R :=
    mem_nhdsWithin_of_mem_nhds (Ioi_mem_nhds (mem_ball_zero_iff.mp ha))
  have hfactor (a : ℂ) (ha : a ∈ s) :
      ContinuousAt (fun R : ℝ => ‖stripDiskFactor R a w‖) 1 := by
    have hd : (1 : ℂ) ^ 2 - conj a * w ≠ 0 := by
      simpa only [Complex.ofReal_one] using stripDiskFactor_denom_ne (hs a ha)
        (ball_subset_closedBall hw)
    unfold stripDiskFactor
    exact ((Complex.continuous_ofReal.continuousAt.mul continuousAt_const).div
      ((Complex.continuous_ofReal.continuousAt.pow 2).sub continuousAt_const) (by simpa using hd)).norm
  have hlim : Tendsto (fun R : ℝ => B * ∏ a ∈ s, ‖stripDiskFactor R a w‖)
      (𝓝[<] 1) (𝓝 (B * ∏ a ∈ s, ‖stripDiskFactor 1 a w‖)) := by
    exact tendsto_const_nhds.mul (tendsto_finsetProd s fun a ha => (hfactor a ha).continuousWithinAt)
  apply ge_of_tendsto hlim
  filter_upwards [self_mem_nhdsWithin, hlt w hw,
    (eventually_all_finset s).2 (fun a ha => hlt a (hs a ha))] with R hR hRw hRs
  have hsub : closedBall (0 : ℂ) R ⊆ ball 0 1 := closedBall_subset_ball hR
  exact stripDisk_norm_le_mul_prod s (hf.mono hsub)
    (ball_subset_closedBall (mem_ball_zero_iff.mpr hRw)) (fun z hz => hB z (hsub hz))
    (fun a ha => mem_ball_zero_iff.mpr (hRs a ha)) hzero

/-- Uniformly small pseudohyperbolic distances give an exponential
penalty in the number of sampled zeros. -/
theorem stripDisk_unit_norm_le_mul_pow_card (s : Finset ℂ) {B θ : ℝ} {f : ℂ → ℂ} {w : ℂ}
    (hf : DifferentiableOn ℂ f (ball 0 1)) (hw : w ∈ ball 0 1)
    (hB : ∀ z ∈ ball 0 1, ‖f z‖ ≤ B)
    (hs : ∀ a ∈ s, a ∈ ball 0 1) (hzero : ∀ a ∈ s, f a = 0)
    (hθ : ∀ a ∈ s, ‖stripDiskFactor 1 a w‖ ≤ θ) :
    ‖f w‖ ≤ B * θ ^ s.card := by
  have hB0 := (norm_nonneg (f w)).trans (hB w hw)
  refine (stripDisk_unit_norm_le_mul_prod s hf hw hB hs hzero).trans
    (mul_le_mul_of_nonneg_left ?_ hB0)
  simpa only [Finset.prod_const] using
    (Finset.prod_le_prod₀ (f := fun a => ‖stripDiskFactor 1 a w‖) (g := fun _ => θ)
      (fun a _ => norm_nonneg _) hθ)

/-- A positive observation at the test point gives an explicit
logarithmic upper bound on the number of distinct sampled zeros. -/
theorem stripDisk_unit_card_le_log_ratio (s : Finset ℂ) {B m θ : ℝ} {f : ℂ → ℂ} {w : ℂ}
    (hf : DifferentiableOn ℂ f (ball 0 1)) (hw : w ∈ ball 0 1)
    (hB : ∀ z ∈ ball 0 1, ‖f z‖ ≤ B)
    (hs : ∀ a ∈ s, a ∈ ball 0 1) (hzero : ∀ a ∈ s, f a = 0)
    (hθ : ∀ a ∈ s, ‖stripDiskFactor 1 a w‖ ≤ θ)
    (hθ0 : 0 < θ) (hθ1 : θ < 1) (hm : 0 < m) (hobs : m ≤ ‖f w‖) :
    (s.card : ℝ) ≤ Real.log (B / m) / (-Real.log θ) := by
  have hB0 : 0 < B := hm.trans_le (hobs.trans (hB w hw))
  have hlog := Real.log_le_log hm
    (hobs.trans (stripDisk_unit_norm_le_mul_pow_card s hf hw hB hs hzero hθ))
  rw [Real.log_mul hB0.ne' (pow_pos hθ0 _).ne', Real.log_pow] at hlog
  apply (le_div_iff₀ (neg_pos.mpr (Real.log_neg hθ0 hθ1))).2
  rw [Real.log_div hB0.ne' hm.ne']
  linarith only [hlog]

private theorem stripDiskFactor_differentiableOn {a : ℂ} (ha : a ∈ ball 0 1) :
    DifferentiableOn ℂ (stripDiskFactor 1 a) (closedBall 0 1) := by
  unfold stripDiskFactor
  exact DifferentiableOn.div (by fun_prop) (by fun_prop) (fun z hz =>
    stripDiskFactor_denom_ne ha hz)

private theorem stripDiskFactor_norm_le_one {a z : ℂ} (ha : a ∈ ball 0 1)
    (hz : z ∈ ball 0 1) : ‖stripDiskFactor 1 a z‖ ≤ 1 := by
  exact Complex.norm_le_of_forall_mem_frontier_norm_le
    (U := ball 0 1) isBounded_ball
    ((stripDiskFactor_differentiableOn ha).diffContOnCl_ball subset_rfl)
    (fun x hx => (stripDiskFactor_norm_on_sphere ha (frontier_ball_subset_sphere hx)).le)
    (subset_closure hz)

/-- Pseudohyperbolic separation of one interpolation node from all the others. -/
@[expose] def stripDiskNodeGamma (s : Finset ℂ) (a : ℂ) : ℝ :=
  ∏ b ∈ s.erase a, ‖stripDiskFactor 1 b a‖

private theorem stripDiskFactor_unit_ne_zero {a z : ℂ}
    (ha : a ∈ ball 0 1) (hz : z ∈ ball 0 1) (hne : z ≠ a) :
    stripDiskFactor 1 a z ≠ 0 :=
  div_ne_zero (mul_ne_zero (by simp) (sub_ne_zero.mpr hne))
    (stripDiskFactor_denom_ne ha (ball_subset_closedBall hz))

/-- Distinct interpolation nodes in the open disk have strictly positive
pseudohyperbolic separation products. -/
theorem stripDiskNodeGamma_pos {s : Finset ℂ}
    (hs : ∀ a ∈ s, a ∈ ball 0 1) {a : ℂ} (ha : a ∈ s) :
    0 < stripDiskNodeGamma s a := by
  unfold stripDiskNodeGamma
  exact Finset.prod_pos fun b hb => norm_pos_iff.mpr
    (stripDiskFactor_unit_ne_zero (hs b (Finset.mem_of_mem_erase hb)) (hs a ha)
      (Finset.ne_of_mem_erase hb).symm)

private def stripDiskCardinal (s : Finset ℂ) (a z : ℂ) : ℂ :=
  (∏ b ∈ s.erase a, stripDiskFactor 1 b z) /
    (∏ b ∈ s.erase a, stripDiskFactor 1 b a)

private theorem stripDiskCardinal_eq_one {s : Finset ℂ}
    (hs : ∀ a ∈ s, a ∈ ball 0 1) {a : ℂ} (ha : a ∈ s) :
    stripDiskCardinal s a a = 1 := by
  unfold stripDiskCardinal
  apply div_self
  apply Finset.prod_ne_zero_iff.mpr
  intro b hb
  exact stripDiskFactor_unit_ne_zero (hs b (Finset.mem_of_mem_erase hb)) (hs a ha)
    (Finset.ne_of_mem_erase hb).symm

private theorem stripDiskCardinal_eq_zero {s : Finset ℂ} {a z : ℂ}
    (hz : z ∈ s) (hne : z ≠ a) : stripDiskCardinal s a z = 0 := by
  unfold stripDiskCardinal
  rw [Finset.prod_eq_zero (Finset.mem_erase.mpr ⟨hne, hz⟩), zero_div]
  simp [stripDiskFactor]

private theorem stripDiskCardinal_differentiableOn {s : Finset ℂ}
    (hs : ∀ a ∈ s, a ∈ ball 0 1) (a : ℂ) :
    DifferentiableOn ℂ (stripDiskCardinal s a) (ball 0 1) := by
  unfold stripDiskCardinal
  apply DifferentiableOn.div_const
  exact DifferentiableOn.fun_finsetProd fun b hb =>
    (stripDiskFactor_differentiableOn (hs b (Finset.mem_of_mem_erase hb))).mono
      ball_subset_closedBall

private theorem stripDiskCardinal_norm_le {s : Finset ℂ}
    (hs : ∀ a ∈ s, a ∈ ball 0 1) (a : ℂ) {z : ℂ} (hz : z ∈ ball 0 1) :
    ‖stripDiskCardinal s a z‖ ≤ (stripDiskNodeGamma s a)⁻¹ := by
  unfold stripDiskCardinal stripDiskNodeGamma
  rw [norm_div, Complex.norm_prod, Complex.norm_prod, ← one_div]
  apply div_le_div_of_nonneg_right _ (Finset.prod_nonneg fun _ _ => norm_nonneg _)
  simpa only [Finset.prod_const_one] using
    (Finset.prod_le_prod₀ (s := s.erase a)
      (g := fun _ => (1 : ℝ)) (fun _ _ => norm_nonneg _)
      (fun b hb => stripDiskFactor_norm_le_one (hs b (Finset.mem_of_mem_erase hb)) hz))

/-- Interpolating away small node values gives a stable finite Blaschke
bound, with an error controlled by the actual separation of the nodes. -/
theorem stripDisk_unit_norm_le_of_small_samples (s : Finset ℂ) {B ε : ℝ}
    {f : ℂ → ℂ} {w : ℂ} (hf : DifferentiableOn ℂ f (ball 0 1)) (hw : w ∈ ball 0 1)
    (hB : ∀ z ∈ ball 0 1, ‖f z‖ ≤ B) (hs : ∀ a ∈ s, a ∈ ball 0 1)
    (hε : 0 ≤ ε) (hsample : ∀ a ∈ s, ‖f a‖ ≤ ε) :
    ‖f w‖ ≤
      B * (∏ a ∈ s, ‖stripDiskFactor 1 a w‖) +
        ε * (1 + ∏ a ∈ s, ‖stripDiskFactor 1 a w‖) * ∑ a ∈ s, (stripDiskNodeGamma s a)⁻¹ := by
  let p : ℂ → ℂ := fun z => ∑ a ∈ s, f a * stripDiskCardinal s a z
  let err : ℝ := ε * ∑ a ∈ s, (stripDiskNodeGamma s a)⁻¹
  have hp : DifferentiableOn ℂ p (ball 0 1) :=
    DifferentiableOn.fun_sum fun a _ => (stripDiskCardinal_differentiableOn hs a).const_mul (f a)
  have hpval (a : ℂ) (ha : a ∈ s) : p a = f a := by
    dsimp only [p]
    rw [Finset.sum_eq_single_of_mem a ha, stripDiskCardinal_eq_one hs ha, mul_one]
    intro b _ hne
    rw [stripDiskCardinal_eq_zero ha hne.symm, mul_zero]
  have hpbound (z : ℂ) (hz : z ∈ ball 0 1) : ‖p z‖ ≤ err := by
    dsimp only [p, err]
    rw [Finset.mul_sum]
    refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun a ha => ?_)
    rw [norm_mul]
    exact mul_le_mul (hsample a ha) (stripDiskCardinal_norm_le hs a hz) (norm_nonneg _) hε
  have hrem := stripDisk_unit_norm_le_mul_prod s (hf.sub hp) hw
    (B := B + err)
    (fun z hz => (norm_sub_le _ _).trans (add_le_add (hB z hz) (hpbound z hz)))
    hs (fun a ha => sub_eq_zero.mpr (hpval a ha).symm)
  calc
    ‖f w‖ = ‖(f w - p w) + p w‖ := by rw [sub_add_cancel]
    _ ≤ ‖f w - p w‖ + ‖p w‖ := norm_add_le _ _
    _ ≤ (B + err) * (∏ a ∈ s, ‖stripDiskFactor 1 a w‖) + err :=
      add_le_add hrem (hpbound w hw)
    _ = _ := by dsimp only [err]; ring

/-- If every node lies within pseudohyperbolic distance `θ` of the
test point, the stable bound takes the explicit cardinality form. -/
theorem stripDisk_unit_norm_le_mul_pow_card_of_small_samples (s : Finset ℂ)
    {B ε θ : ℝ} {f : ℂ → ℂ} {w : ℂ}
    (hf : DifferentiableOn ℂ f (ball 0 1)) (hw : w ∈ ball 0 1)
    (hB : ∀ z ∈ ball 0 1, ‖f z‖ ≤ B) (hs : ∀ a ∈ s, a ∈ ball 0 1)
    (hε : 0 ≤ ε) (hsample : ∀ a ∈ s, ‖f a‖ ≤ ε)
    (hθ : ∀ a ∈ s, ‖stripDiskFactor 1 a w‖ ≤ θ) :
    ‖f w‖ ≤ B * θ ^ s.card +
      ε * (1 + θ ^ s.card) * ∑ a ∈ s, (stripDiskNodeGamma s a)⁻¹ := by
  have hprod : (∏ a ∈ s, ‖stripDiskFactor 1 a w‖) ≤ θ ^ s.card := by
    simpa only [Finset.prod_const] using
      (Finset.prod_le_prod₀ (g := fun _ => θ) (fun _ _ => norm_nonneg _) hθ)
  have hgamma : 0 ≤ ∑ a ∈ s, (stripDiskNodeGamma s a)⁻¹ :=
    Finset.sum_nonneg fun a ha => inv_nonneg.mpr (stripDiskNodeGamma_pos hs ha).le
  have hB0 := (norm_nonneg (f w)).trans (hB w hw)
  exact (stripDisk_unit_norm_le_of_small_samples s hf hw hB hs hε hsample).trans
    (add_le_add (mul_le_mul_of_nonneg_left hprod hB0)
      (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left (add_le_add_right hprod 1) hε) hgamma))

end InverseScattering
