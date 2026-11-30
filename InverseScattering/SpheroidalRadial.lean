module

public import Mathlib.Analysis.Calculus.Deriv.Basic
public import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Calculus.DerivativeTest
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Exclusion of high prolate spheroidal radial modes -/

public section

open Filter Set Topology

set_option autoImplicit false

namespace InverseScattering

/-- The normalized zeroth-order coefficient of the prolate radial equation. -/
@[expose] noncomputable def prolateRadialPotential (γ Λ x : ℝ) : ℝ :=
  (Λ - γ ^ 2 * x ^ 2) / (x ^ 2 - 1)

/-- The normalized first-derivative coefficient, positive for (x>1). -/
@[expose] noncomputable def prolateRadialFirstCoeff (x : ℝ) : ℝ :=
  (2 * x) / (x ^ 2 - 1)

/-- The radial equation (-((x^2-1)u')'+(lambda-gamma^2x^2)u=0)
in normal form, wherever the radial coordinate is greater than one. -/
@[expose] def SatisfiesProlateRadialODE
    {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    (γ Λ : ℝ) (u du : ℝ → F) (I : Set ℝ) : Prop :=
  ∀ x ∈ I, HasDerivAt u (du x) x ∧
    HasDerivAt du (prolateRadialPotential γ Λ x • u x - prolateRadialFirstCoeff x • du x) x

theorem SatisfiesProlateRadialODE.map
    {F G : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    [NormedAddCommGroup G] [NormedSpace ℝ G]
    {γ Λ : ℝ} {u du : ℝ → F} {I : Set ℝ}
    (h : SatisfiesProlateRadialODE γ Λ u du I) (L : F →L[ℝ] G) :
    SatisfiesProlateRadialODE γ Λ (L ∘ u) (L ∘ du) I := by
  intro x hx
  obtain ⟨hu, hdu⟩ := h x hx
  refine ⟨L.hasFDerivAt.comp_hasDerivAt x hu, ?_⟩
  simpa only [map_sub, map_smul, Function.comp_apply] using L.hasFDerivAt.comp_hasDerivAt x hdu

private theorem prolateRadial_denom_pos {x : ℝ} (hx : 1 < x) : 0 < x ^ 2 - 1 := by
  nlinarith [sq_nonneg (x - 1)]

/-- The divergence-form radial equation implies its normal form in the
regular prolate region. -/
theorem SatisfiesProlateRadialODE.of_flux
    {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    {γ Λ : ℝ} {u du : ℝ → F} {I : Set ℝ}
    (hI : ∀ x ∈ I, 1 < x) (hu : ∀ x ∈ I, HasDerivAt u (du x) x)
    (hFlux : ∀ x ∈ I, HasDerivAt (fun y : ℝ => (y ^ 2 - 1) • du y)
      ((Λ - γ ^ 2 * x ^ 2) • u x) x) :
    SatisfiesProlateRadialODE γ Λ u du I := by
  intro x hx
  refine ⟨hu x hx, ?_⟩
  have hp0 := (prolateRadial_denom_pos (hI x hx)).ne'
  have hp : HasDerivAt (fun y : ℝ => y ^ 2 - 1) (2 * x) x := by
    simpa [pow_one] using ((hasDerivAt_id' x).fun_pow 2).sub_const 1
  have hEq : du =ᶠ[𝓝 x] fun y : ℝ => (y ^ 2 - 1)⁻¹ • ((y ^ 2 - 1) • du y) := by
    filter_upwards [eventually_gt_nhds (hI x hx)] with y hy
    rw [smul_smul, inv_mul_cancel₀ (prolateRadial_denom_pos hy).ne', one_smul]
  have hDeriv := ((hp.inv hp0).fun_smul (hFlux x hx)).congr_of_eventuallyEq hEq
  have hPotential : (x ^ 2 - 1)⁻¹ * (Λ - γ ^ 2 * x ^ 2) = prolateRadialPotential γ Λ x := by
    rw [prolateRadialPotential, div_eq_mul_inv, mul_comm]
  have hFirst : (-(2 * x) / (x ^ 2 - 1) ^ 2) * (x ^ 2 - 1) = -prolateRadialFirstCoeff x := by
    unfold prolateRadialFirstCoeff
    field_simp [hp0]
  simp only [Pi.inv_apply, smul_smul] at hDeriv
  rwa [hPotential, hFirst, neg_smul, ← sub_eq_add_neg] at hDeriv

private theorem prolateRadial_potential_pos {γ Λ x b : ℝ}
    (hγ : 0 < γ) (hx : 1 < x) (hxb : x < b) (hΛ : γ ^ 2 * b ^ 2 ≤ Λ) :
    0 < prolateRadialPotential γ Λ x := by
  have hx₀ : 0 ≤ x := zero_le_one.trans hx.le
  have hsq : x ^ 2 < b ^ 2 := (sq_lt_sq₀ hx₀ (hx₀.trans hxb.le)).mpr hxb
  exact div_pos (sub_pos.mpr ((mul_lt_mul_of_pos_left hsq (sq_pos_of_pos hγ)).trans_le hΛ))
    (prolateRadial_denom_pos hx)

private theorem real_prolateRadial_nonpos_on_shell
    {γ Λ a b : ℝ} {u du : ℝ → ℝ}
    (ha : 1 < a) (hγ : 0 < γ) (hΛ : γ ^ 2 * b ^ 2 ≤ Λ)
    (hODE : SatisfiesProlateRadialODE γ Λ u du (Ioo a b))
    (hc : ContinuousOn u (Icc a b)) (hza : u a = 0) (hzb : u b = 0) :
    ∀ r ∈ Icc a b, u r ≤ 0 := by
  intro r hr
  by_contra! hpos
  obtain ⟨x, hx, hmax⟩ := isCompact_Icc.exists_isMaxOn ⟨r, hr⟩ hc
  have hxpos : 0 < u x := hpos.trans_le (hmax hr)
  have hxa : x ≠ a := by
    intro e
    rw [e, hza] at hxpos
    exact (lt_irrefl 0) hxpos
  have hxb : x ≠ b := by
    intro e
    rw [e, hzb] at hxpos
    exact (lt_irrefl 0) hxpos
  have hxI : x ∈ Ioo a b := ⟨lt_of_le_of_ne hx.1 hxa.symm, lt_of_le_of_ne hx.2 hxb⟩
  have hNear : ∀ᶠ y in 𝓝 x, y ∈ Ioo a b := isOpen_Ioo.eventually_mem hxI
  have hLocalMax := hmax.isLocalMax (hNear.mono fun _ hy => Ioo_subset_Icc_self hy)
  have hdx := hLocalMax.hasDerivAt_eq_zero (hODE x hxI).1
  have hD : deriv u =ᶠ[𝓝 x] du := hNear.mono fun y hy => (hODE y hy).1.deriv
  have hDD : 0 < deriv (deriv u) x := by
    rw [hD.deriv_eq, (hODE x hxI).2.deriv, hdx, smul_zero, sub_zero, smul_eq_mul]
    exact mul_pos (prolateRadial_potential_pos hγ (ha.trans hxI.1) hxI.2 hΛ) hxpos
  have hLocalMin := isLocalMin_of_deriv_deriv_pos hDD
    ((hODE x hxI).1.deriv.trans hdx) (hODE x hxI).1.continuousAt
  have hConst : u =ᶠ[𝓝 x] fun _ => u x := by
    filter_upwards [hLocalMax, hLocalMin] with y hymax hymin
    exact le_antisymm hymax hymin
  have hDDzero : deriv (deriv u) x = 0 := by
    simpa only [deriv_const', deriv_const] using hConst.deriv.deriv_eq
  exact hDD.ne' hDDzero

private theorem real_prolateRadial_eqOn_zero_shell
    {γ Λ a b : ℝ} {u du : ℝ → ℝ}
    (ha : 1 < a) (hγ : 0 < γ) (hΛ : γ ^ 2 * b ^ 2 ≤ Λ)
    (hODE : SatisfiesProlateRadialODE γ Λ u du (Ioo a b))
    (hc : ContinuousOn u (Icc a b)) (hza : u a = 0) (hzb : u b = 0) :
    EqOn u 0 (Icc a b) := by
  have hNeg := hODE.map (-(ContinuousLinearMap.id ℝ ℝ))
  have hNegODE : SatisfiesProlateRadialODE γ Λ (fun r => -u r) (fun r => -du r) (Ioo a b) := by
    simpa only [Function.comp_def, neg_apply, ContinuousLinearMap.id_apply] using hNeg
  have hpos := real_prolateRadial_nonpos_on_shell ha hγ hΛ hODE hc hza hzb
  have hneg := real_prolateRadial_nonpos_on_shell ha hγ hΛ hNegODE hc.neg
    (by simp [hza]) (by simp [hzb])
  intro r hr
  exact le_antisymm (hpos r hr) (neg_nonpos.mp (hneg r hr))

/-- A prolate radial mode above the shell's threshold with zero Dirichlet
data on both confocal spheroids vanishes throughout the closed shell. -/
theorem prolateRadial_eqOn_zero_shell
    {γ Λ a b : ℝ} {u du : ℝ → ℂ}
    (ha : 1 < a) (hγ : 0 < γ) (hΛ : γ ^ 2 * b ^ 2 ≤ Λ)
    (hODE : SatisfiesProlateRadialODE γ Λ u du (Ioo a b))
    (hc : ContinuousOn u (Icc a b)) (hza : u a = 0) (hzb : u b = 0) :
    EqOn u 0 (Icc a b) := by
  have hRe := real_prolateRadial_eqOn_zero_shell ha hγ hΛ
    (hODE.map Complex.reCLM) (Complex.continuous_re.comp_continuousOn hc)
    (by simp [hza]) (by simp [hzb])
  have hIm := real_prolateRadial_eqOn_zero_shell ha hγ hΛ
    (hODE.map Complex.imCLM) (Complex.continuous_im.comp_continuousOn hc)
    (by simp [hza]) (by simp [hzb])
  intro x hx
  exact Complex.ext
    (by simpa only [Function.comp_apply, Complex.reCLM_apply, Pi.zero_apply, Complex.zero_re]
      using hRe hx)
    (by simpa only [Function.comp_apply, Complex.imCLM_apply, Pi.zero_apply, Complex.zero_im]
      using hIm hx)

private theorem real_prolateRadial_eqOn_zero_of_initial_data
    {γ Λ c d : ℝ} {u du : ℝ → ℝ} (hc : 1 < c) (hcd : c ≤ d)
    (hODE : SatisfiesProlateRadialODE γ Λ u du (Icc c d)) (hu : u c = 0) (hdu : du c = 0) :
    EqOn u 0 (Icc c d) := by
  let e : ℝ → ℝ := fun x => u x ^ 2 + du x ^ 2
  let de : ℝ → ℝ := fun x => 2 * (1 + prolateRadialPotential γ Λ x) * u x * du x -
    2 * prolateRadialFirstCoeff x * du x ^ 2
  have hderiv (x : ℝ) (hx : x ∈ Icc c d) : HasDerivAt e (de x) x := by
    convert ((hODE x hx).1.fun_pow 2).add ((hODE x hx).2.fun_pow 2) using 1
    simp only [de, smul_eq_mul, Nat.cast_ofNat]
    ring
  have hCoeff : ContinuousOn (fun x : ℝ => |1 + prolateRadialPotential γ Λ x|) (Icc c d) := by
    apply ContinuousOn.abs
    apply continuousOn_const.add
    unfold prolateRadialPotential
    exact (by fun_prop : ContinuousOn (fun x : ℝ => Λ - γ ^ 2 * x ^ 2) (Icc c d)).div
      (by fun_prop) (fun x hx => (prolateRadial_denom_pos (hc.trans_le hx.1)).ne')
  obtain ⟨C, hC⟩ := isCompact_Icc.bddAbove_image hCoeff
  have hCN : 0 ≤ C := (abs_nonneg _).trans (hC ⟨c, ⟨le_rfl, hcd⟩, rfl⟩)
  have hBound (x : ℝ) (hx : x ∈ Icc c d) : de x ≤ C * e x := by
    have hDamp : 0 ≤ prolateRadialFirstCoeff x :=
      div_nonneg (mul_nonneg (by norm_num) (zero_le_one.trans (hc.trans_le hx.1).le))
        (prolateRadial_denom_pos (hc.trans_le hx.1)).le
    have hMix : |2 * u x * du x| ≤ e x := by
      rw [abs_le]
      constructor <;> dsimp only [e] <;> nlinarith [sq_nonneg (u x + du x), sq_nonneg (u x - du x)]
    have hprod :
        (1 + prolateRadialPotential γ Λ x) * (2 * u x * du x) ≤ C * e x := by
      calc
        _ ≤ |(1 + prolateRadialPotential γ Λ x) * (2 * u x * du x)| := le_abs_self _
        _ = |1 + prolateRadialPotential γ Λ x| * |2 * u x * du x| := abs_mul _ _
        _ ≤ _ := mul_le_mul (hC ⟨x, hx, rfl⟩) hMix (abs_nonneg _) hCN
    dsimp only [de]
    nlinarith [mul_nonneg hDamp (sq_nonneg (du x))]
  let weighted : ℝ → ℝ := fun x => Real.exp (-C * x) * e x
  have hW (x : ℝ) (hx : x ∈ Icc c d) :
      HasDerivAt weighted (Real.exp (-C * x) * (de x - C * e x)) x := by
    have hexp := ((hasDerivAt_id' x).const_mul (-C)).exp
    convert hexp.fun_mul (hderiv x hx) using 1
    ring
  have hmono : AntitoneOn weighted (Icc c d) := by
    refine antitoneOn_of_deriv_nonpos (convex_Icc c d)
      (fun x hx => (hW x hx).continuousAt.continuousWithinAt)
      (fun x hx => (hW x (interior_subset hx)).differentiableAt.differentiableWithinAt) ?_
    intro x hx
    rw [(hW x (interior_subset hx)).deriv]
    exact mul_nonpos_of_nonneg_of_nonpos (Real.exp_pos _).le
      (sub_nonpos.mpr (hBound x (interior_subset hx)))
  intro x hx
  have hstart : weighted c = 0 := by simp [weighted, e, hu, hdu]
  have hw : weighted x ≤ 0 := (hmono ⟨le_rfl, hcd⟩ hx hx.1).trans_eq hstart
  have he : e x ≤ 0 := nonpos_of_mul_nonpos_right hw (Real.exp_pos _)
  change u x = 0
  apply sq_eq_zero_iff.mp
  exact le_antisymm (le_trans (le_add_of_nonneg_right (sq_nonneg _)) he) (sq_nonneg _)

/-- Zero initial value and derivative for the prolate radial equation force
zero on every larger radius where the ODE holds. -/
theorem prolateRadial_eqOn_zero_of_initial_data
    {γ Λ c : ℝ} {u du : ℝ → ℂ} (hc : 1 < c)
    (hODE : SatisfiesProlateRadialODE γ Λ u du (Ici c)) (hu : u c = 0) (hdu : du c = 0) :
    EqOn u 0 (Ici c) := by
  intro x hx
  have hLocal : SatisfiesProlateRadialODE γ Λ u du (Icc c x) :=
    fun y hy => hODE y hy.1
  have hRe := real_prolateRadial_eqOn_zero_of_initial_data hc hx
    (hLocal.map Complex.reCLM) (by simp [hu]) (by simp [hdu])
  have hIm := real_prolateRadial_eqOn_zero_of_initial_data hc hx
    (hLocal.map Complex.imCLM) (by simp [hu]) (by simp [hdu])
  exact Complex.ext
    (by simpa only [Function.comp_apply, Complex.reCLM_apply, Pi.zero_apply, Complex.zero_re]
      using hRe ⟨hx, le_rfl⟩)
    (by simpa only [Function.comp_apply, Complex.imCLM_apply, Pi.zero_apply, Complex.zero_im]
      using hIm ⟨hx, le_rfl⟩)

/-- A high angular mode with zero Dirichlet data on the two confocal
boundaries vanishes throughout the shell and all larger radii. -/
theorem prolateRadial_eqOn_zero_of_shell_dirichlet
    {γ Λ a b : ℝ} {u du : ℝ → ℂ}
    (ha : 1 < a) (hab : a < b) (hγ : 0 < γ) (hΛ : γ ^ 2 * b ^ 2 ≤ Λ)
    (hODE : SatisfiesProlateRadialODE γ Λ u du (Ioi a))
    (hc : ContinuousOn u (Icc a b)) (hza : u a = 0) (hzb : u b = 0) :
    EqOn u 0 (Ici a) := by
  have hShell := prolateRadial_eqOn_zero_shell ha hγ hΛ (fun x hx => hODE x hx.1) hc hza hzb
  let c := (a + b) / 2
  have hac : a < c := by dsimp only [c]; linarith
  have hcb : c < b := by dsimp only [c]; linarith
  have hcz : u c = 0 := hShell ⟨hac.le, hcb.le⟩
  have hNear : u =ᶠ[𝓝 c] fun _ => (0 : ℂ) :=
    (isOpen_Ioo.eventually_mem (show c ∈ Ioo a b from ⟨hac, hcb⟩)).mono
      (fun x hx => hShell (Ioo_subset_Icc_self hx))
  have hdcz : du c = 0 := by
    simpa only [deriv_const] using ((hODE c hac).1.deriv.symm.trans hNear.deriv_eq)
  have hTail := prolateRadial_eqOn_zero_of_initial_data (ha.trans hac)
    (fun x hx => hODE x (hac.trans_le hx)) hcz hdcz
  intro x hx
  by_cases hcx : c ≤ x
  · exact hTail hcx
  · exact hShell ⟨hx, (lt_of_not_ge hcx).le.trans hcb.le⟩

end InverseScattering
