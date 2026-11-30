module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
public import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-! # Integral comparison for the scalar folded-loop kernel -/

public noncomputable section

open MeasureTheory Set

set_option autoImplicit false

namespace InverseScattering

private theorem continuousOn_loop_primitive {g : ℝ → ℝ} {a b : ℝ}
    (hab : a ≤ b) (hg : ContinuousOn g (Icc a b)) :
    ContinuousOn (fun t => ∫ s in a..t, g s) (Icc a b) := by
  simpa only [uIcc_of_le hab] using
    (intervalIntegral.continuousOn_primitive_interval'
      (hg.intervalIntegrable_of_Icc hab) (left_mem_uIcc (a := a) (b := b)))

private theorem hasDerivAt_loop_primitive {g : ℝ → ℝ} {a b t : ℝ}
    (hg : ContinuousOn g (Icc a b)) (ht : t ∈ Ioo a b) :
    HasDerivAt (fun x => ∫ s in a..x, g s) (g t) t := by
  have hInt : IntervalIntegrable g volume a t :=
    (hg.mono (Icc_subset_Icc_right ht.2.le)).intervalIntegrable_of_Icc ht.1.le
  have hOpen : ContinuousOn g (Ioo a b) := hg.mono Ioo_subset_Icc_self
  exact intervalIntegral.integral_hasDerivAt_right hInt
    (ContinuousOn.stronglyMeasurableAtFilter isOpen_Ioo hOpen t ht)
    ((hOpen t ht).continuousAt (isOpen_Ioo.mem_nhds ht))

/-- A continuous integral subsolution with nonnegative continuous kernel is
bounded by an exponential of the actual integral of that kernel. -/
theorem foldLoopKernel_le_exp_integral {f q : ℝ → ℝ} {a b C t : ℝ}
    (ht : t ∈ Icc a b) (hf : ContinuousOn f (Icc a b))
    (hq : ContinuousOn q (Icc a b)) (hqNonneg : ∀ s ∈ Icc a b, 0 ≤ q s)
    (hSub : ∀ x ∈ Icc a b, f x ≤ C + ∫ s in a..x, q s * f s) :
    f t ≤ C * Real.exp (∫ s in a..t, q s) := by
  let Q := fun x => ∫ s in a..x, q s
  let G := fun x => C + ∫ s in a..x, q s * f s
  let W := fun x => Real.exp (-Q x) * G x
  have hab := ht.1.trans ht.2
  have hQ : ContinuousOn Q (Icc a b) := continuousOn_loop_primitive hab hq
  have hG : ContinuousOn G (Icc a b) :=
    continuousOn_const.add (continuousOn_loop_primitive hab (hq.mul hf))
  have hW : ContinuousOn W (Icc a b) := (Real.continuous_exp.comp_continuousOn hQ.neg).mul hG
  have hDeriv (x : ℝ) (hx : x ∈ interior (Icc a b)) :
      HasDerivAt W (Real.exp (-Q x) * (q x * f x - q x * G x)) x := by
    rw [interior_Icc] at hx
    have hExp : HasDerivAt (fun z => Real.exp (-Q z)) (Real.exp (-Q x) * (-q x)) x :=
      (Real.hasDerivAt_exp _).comp x (hasDerivAt_loop_primitive hq hx).neg
    have hG' : HasDerivAt G (q x * f x) x :=
      (hasDerivAt_loop_primitive (hq.mul hf) hx).const_add C
    apply (hExp.mul hG').congr_deriv
    ring
  have hAnti : AntitoneOn W (Icc a b) := by
    refine antitoneOn_of_hasDerivWithinAt_nonpos (convex_Icc _ _) hW
      (fun x hx => (hDeriv x hx).hasDerivWithinAt) ?_
    intro x hx
    apply mul_nonpos_of_nonneg_of_nonpos (Real.exp_pos _).le
    exact sub_nonpos.mpr (mul_le_mul_of_nonneg_left (hSub x (interior_subset hx))
      (hqNonneg x (interior_subset hx)))
  have hWa : W a = C := by simp [W, Q, G]
  have hBound : W t ≤ C :=
    hWa ▸ hAnti ⟨le_rfl, hab⟩ ht ht.1
  calc
    f t ≤ G t := hSub t ht
    _ = Real.exp (Q t) * W t := by simp [W, ← mul_assoc, ← Real.exp_add]
    _ ≤ Real.exp (Q t) * C := mul_le_mul_of_nonneg_left hBound (Real.exp_pos _).le
    _ = C * Real.exp (∫ s in a..t, q s) := mul_comm _ _

/-- A constant width multiplying the integral contributes exactly that
factor in the exponent of the scalar bound. -/
theorem foldLoopKernel_le_exp_width {f q : ℝ → ℝ} {a b C t width : ℝ}
    (ht : t ∈ Icc a b) (hf : ContinuousOn f (Icc a b))
    (hq : ContinuousOn q (Icc a b)) (hqNonneg : ∀ s ∈ Icc a b, 0 ≤ q s)
    (hWidth : 0 ≤ width)
    (hSub : ∀ x ∈ Icc a b, f x ≤ C + width * (∫ s in a..x, q s * f s)) :
    f t ≤ C * Real.exp (width * (∫ s in a..t, q s)) := by
  let qWidth := fun x => width * q x
  have hKernel : ContinuousOn qWidth (Icc a b) := continuousOn_const.mul hq
  have hNonneg : ∀ x ∈ Icc a b, 0 ≤ qWidth x :=
    fun x hx => mul_nonneg hWidth (hqNonneg x hx)
  have hWidthSub : ∀ x ∈ Icc a b, f x ≤ C + ∫ s in a..x, qWidth s * f s := by
    intro x hx
    simpa only [qWidth, mul_assoc, intervalIntegral.integral_const_mul] using hSub x hx
  simpa only [qWidth, intervalIntegral.integral_const_mul] using
    foldLoopKernel_le_exp_integral ht hf hKernel hNonneg hWidthSub

/-- Unit forcing, the common normalized form for the rectangular kernel. -/
theorem foldLoopKernel_le_exp {f q : ℝ → ℝ} {a b t : ℝ}
    (ht : t ∈ Icc a b) (hf : ContinuousOn f (Icc a b))
    (hq : ContinuousOn q (Icc a b)) (hqNonneg : ∀ s ∈ Icc a b, 0 ≤ q s)
    (hSub : ∀ x ∈ Icc a b, f x ≤ 1 + ∫ s in a..x, q s * f s) :
    f t ≤ Real.exp (∫ s in a..t, q s) := by
  simpa only [one_mul] using foldLoopKernel_le_exp_integral ht hf hq hqNonneg hSub

/-- A two-variable Duhamel solution in a forward strip is bounded by the
exponential of the vertical mass times the horizontal width. -/
theorem norm_foldLoopKernel_le_exp_mass
    {K J V B : ℝ → ℝ → ℂ} {f : ℝ → ℝ} {a c b Y M : ℝ}
    (hac : a ≤ c)
    (hK : ContinuousOn (fun p : ℝ × ℝ => K p.1 p.2) (Icc a c ×ˢ Icc b Y))
    (hf : ContinuousOn f (Icc b Y)) (hf₀ : ∀ t ∈ Icc b Y, 0 ≤ f t)
    (hfree : ∀ s t : ℝ, 0 ≤ s → 0 ≤ t → ‖J s t‖ ≤ 1)
    (hB : ∀ x ∈ Icc a c, ∀ y ∈ Icc b Y, ‖B x y‖ ≤ M)
    (hV : ∀ x ∈ Icc a c, ∀ y ∈ Icc b Y, ‖V x y‖ ≤ f y)
    (hDuhamel : ∀ x ∈ Icc a c, ∀ y ∈ Icc b Y,
      K x y = B x y + ∫ s in a..x, ∫ t in b..y, J (x - s) (y - t) * V s t * K s t) :
    ∀ x ∈ Icc a c, ∀ y ∈ Icc b Y,
      ‖K x y‖ ≤ M * Real.exp ((c - a) * (∫ t in b..y, f t)) := by
  let H := fun y => sSup ((fun x => ‖K x y‖) '' Icc a c)
  have ha : a ∈ Icc a c := ⟨le_rfl, hac⟩
  have hmax (y : ℝ) (hy : y ∈ Icc b Y) :
      ∃ x ∈ Icc a c, ‖K x y‖ = H y ∧ ∀ s ∈ Icc a c, ‖K s y‖ ≤ H y := by
    have hcont : ContinuousOn (fun x => ‖K x y‖) (Icc a c) :=
      hK.norm.comp (continuous_id.prodMk continuous_const).continuousOn (fun x hx => ⟨hx, hy⟩)
    obtain ⟨x, hx, hmx⟩ := isCompact_Icc.exists_isMaxOn ⟨a, ha⟩ hcont
    have hm : IsGreatest ((fun x => ‖K x y‖) '' Icc a c) ‖K x y‖ := by
      refine ⟨⟨x, hx, rfl⟩, ?_⟩
      rintro _ ⟨s, hs, rfl⟩
      exact hmx hs
    refine ⟨x, hx, hm.csSup_eq.symm, fun s hs => ?_⟩
    rw [show H y = ‖K x y‖ from hm.csSup_eq]
    exact hmx hs
  have hle (s t : ℝ) (hs : s ∈ Icc a c) (ht : t ∈ Icc b Y) : ‖K s t‖ ≤ H t :=
    (hmax t ht).choose_spec.2.2 s hs
  have hnonneg (t : ℝ) (ht : t ∈ Icc b Y) : 0 ≤ H t := (norm_nonneg _).trans (hle a t ha ht)
  have hH : ContinuousOn H (Icc b Y) := by
    apply Metric.continuousOn_iff.mpr
    intro y hy ε hε
    have hUniform := (isCompact_Icc.prod isCompact_Icc).uniformContinuousOn_of_continuous hK.norm
    obtain ⟨δ, hδ, hd⟩ := Metric.uniformContinuousOn_iff.mp hUniform ε hε
    refine ⟨δ, hδ, fun z hz hyz => ?_⟩
    obtain ⟨u, hu, hUy, _⟩ := hmax y hy
    obtain ⟨v, hv, hVz, _⟩ := hmax z hz
    have hdiff (p : ℝ) (hp : p ∈ Icc a c) : |‖K p z‖ - ‖K p y‖| < ε := by
      have hdist : dist (p, z) (p, y) < δ := by simpa [Prod.dist_eq] using hyz
      simpa only [Real.dist_eq] using hd (p, z) ⟨hp, hz⟩ (p, y) ⟨hp, hy⟩ hdist
    rw [Real.dist_eq, abs_lt]
    have hA := (abs_lt.mp (hdiff u hu)).1
    have hC := (abs_lt.mp (hdiff v hv)).2
    constructor
    · linarith only [hA, hUy, hle u z hu hz]
    · linarith only [hC, hVz, hle v y hv hy]
  have hbound (x y : ℝ) (hx : x ∈ Icc a c) (hy : y ∈ Icc b Y) :
      ‖K x y‖ ≤ M + (c - a) * (∫ t in b..y, f t * H t) := by
    have hsub : Icc b y ⊆ Icc b Y := Icc_subset_Icc_right hy.2
    have hi : IntervalIntegrable (fun t => f t * H t) volume b y :=
      ((hf.mul hH).mono hsub).intervalIntegrable_of_Icc hy.1
    have hinner (s : ℝ) (hs : s ∈ Icc a x) :
        ‖∫ t in b..y, J (x - s) (y - t) * V s t * K s t‖ ≤ ∫ t in b..y, f t * H t := by
      refine intervalIntegral.norm_integral_le_of_norm_le hy.1
        (Filter.Eventually.of_forall fun t ht => ?_) hi
      have ht' : t ∈ Icc b y := Ioc_subset_Icc_self ht
      have hs' : s ∈ Icc a c := Icc_subset_Icc_right hx.2 hs
      simp only [norm_mul]
      calc
        _ ≤ (1 * f t) * H t :=
          mul_le_mul
            (mul_le_mul (hfree _ _ (sub_nonneg.mpr hs.2) (sub_nonneg.mpr ht'.2))
              (hV s hs' t (hsub ht')) (norm_nonneg _) zero_le_one)
            (hle s t hs' (hsub ht')) (norm_nonneg _)
            (mul_nonneg zero_le_one (hf₀ t (hsub ht')))
        _ = _ := by rw [one_mul]
    rw [hDuhamel x hx y hy]
    apply (norm_add_le _ _).trans
    apply add_le_add (hB x hx y hy)
    calc
      _ ≤ ∫ s in a..x, (∫ t in b..y, f t * H t) :=
        intervalIntegral.norm_integral_le_of_norm_le hx.1
          (Filter.Eventually.of_forall fun s hs => hinner s (Ioc_subset_Icc_self hs))
          (continuous_const.intervalIntegrable _ _)
      _ = (x - a) * (∫ t in b..y, f t * H t) := by simp only [intervalIntegral.integral_const, smul_eq_mul]
      _ ≤ _ := mul_le_mul_of_nonneg_right (sub_le_sub_right hx.2 _)
        (intervalIntegral.integral_nonneg hy.1
          (fun t ht => mul_nonneg (hf₀ t (hsub ht)) (hnonneg t (hsub ht))))
  intro x hx y hy
  apply (hle x y hx hy).trans
  apply foldLoopKernel_le_exp_width hy hH hf hf₀ (sub_nonneg.mpr hac)
  intro z hz
  obtain ⟨s, hs, heq, _⟩ := hmax z hz
  rw [← heq]
  exact hbound s z hs hz

/-- The scattering potential has a finite vertical mass. On a strip entirely in
`x + y > 0`, taking `Y = y` in the forward estimate gives the same bound for
every height, including arbitrarily large ones. -/
theorem norm_foldLoopKernel_le_of_inverse_square
    {K J B : ℝ → ℝ → ℂ} {a c b Y M : ℝ}
    (hac : a ≤ c) (hab : 0 < a + b) (hM : 0 ≤ M)
    (hK : ContinuousOn (fun p : ℝ × ℝ => K p.1 p.2) (Icc a c ×ˢ Icc b Y))
    (hfree : ∀ s t : ℝ, 0 ≤ s → 0 ≤ t → ‖J s t‖ ≤ 1)
    (hB : ∀ x ∈ Icc a c, ∀ y ∈ Icc b Y, ‖B x y‖ ≤ M)
    (hDuhamel : ∀ x ∈ Icc a c, ∀ y ∈ Icc b Y,
      K x y = B x y + ∫ s in a..x, ∫ t in b..y,
        J (x - s) (y - t) * (-((1 / (4 * (s + t)^2) : ℝ) : ℂ)) * K s t) :
    ∀ x ∈ Icc a c, ∀ y ∈ Icc b Y,
      ‖K x y‖ ≤ M * Real.exp ((c - a) / (4 * (a + b))) := by
  let f := fun t : ℝ => (a + t)⁻¹ ^ 2 / 4
  let A := fun t : ℝ => ((a + b)⁻¹ - (a + t)⁻¹) / 4
  have hpos (t : ℝ) (ht : t ∈ Icc b Y) : 0 < a + t :=
    hab.trans_le (add_le_add_right ht.1 a)
  have hf : ContinuousOn f (Icc b Y) := by
    exact (((continuous_const.add continuous_id).continuousOn.inv₀
      fun t ht => (hpos t ht).ne').pow 2).div_const 4
  have hfd (t : ℝ) (ht : t ∈ Icc b Y) : HasDerivAt A (f t) t := by
    have hi := ((hasDerivAt_id t).const_add a).inv (hpos t ht).ne'
    have hd := (hi.const_sub (a + b)⁻¹).div_const 4
    simpa [A, f, div_eq_mul_inv, inv_pow] using hd
  intro x hx y hy
  refine (norm_foldLoopKernel_le_exp_mass hac hK hf
    (fun t _ => div_nonneg (sq_nonneg _) (by norm_num)) hfree hB ?_ hDuhamel x hx y hy).trans ?_
  · intro s hs t ht
    have hle : a + t ≤ s + t := add_le_add_left hs.1 t
    rw [norm_neg, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg
      (div_nonneg zero_le_one (mul_nonneg (by norm_num) (sq_nonneg _)))]
    unfold f
    rw [inv_pow, ← one_div, div_div, mul_comm ((a + t)^2) 4]
    exact one_div_le_one_div_of_le
      (mul_pos (by norm_num) (pow_pos (hpos t ht) _))
      (mul_le_mul_of_nonneg_left
        (pow_le_pow_left₀ (hpos t ht).le hle 2) (by norm_num))
  · refine mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr ?_) hM
    have hmass : (∫ t in b..y, f t) = A y := by
      rw [intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le hy.1
        (fun t ht => (hfd t (Icc_subset_Icc_right hy.2 ht)).continuousAt.continuousWithinAt)
        (fun t ht => hfd t (Icc_subset_Icc_right hy.2 (Ioo_subset_Icc_self ht)))
        ((hf.mono (Icc_subset_Icc_right hy.2)).intervalIntegrable_of_Icc hy.1)]
      simp [A]
    rw [hmass]
    have hA : A y ≤ (a + b)⁻¹ / 4 :=
      div_le_div_of_nonneg_right (sub_le_self _ (inv_nonneg.mpr (hpos y hy).le)) (by norm_num)
    calc
      _ ≤ (c - a) * ((a + b)⁻¹ / 4) :=
        mul_le_mul_of_nonneg_left hA (sub_nonneg.mpr hac)
      _ = _ := by field_simp [hab.ne']

end InverseScattering
