module

public import InverseScattering.PlaneWaveExterior
import InverseScattering.IncomingCoefficient
import all InverseScattering.Radiation
import Mathlib.Analysis.InnerProductSpace.Projection.FiniteDimensional
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Tactic.Ring

/-! # Independence of the real parts of physical standing modes -/

public section

open Filter Set Topology
open scoped Laplacian InnerProductSpace

set_option autoImplicit false

namespace InverseScattering

/-- A real-linear projection on the value space commutes with the real
coefficient Helmholtz equation. -/
theorem SolvesHelmholtzOn.comp_realCLM
    {k : ℝ} {U : Set Space3} {u : Space3 → ℂ}
    (hu : SolvesHelmholtzOn k u U) (L : ℂ →L[ℝ] ℂ) :
    SolvesHelmholtzOn k (L ∘ u) U := by
  intro x hx
  obtain ⟨hDiff, hEq⟩ := hu x hx
  refine ⟨L.contDiff.contDiffAt.comp x hDiff, ?_⟩
  have hMul (z : ℂ) : (k : ℂ) ^ 2 * z = (k ^ 2 : ℝ) • z := by
    simp [Complex.real_smul]
  rw [hDiff.laplacian_CLM_comp_left]
  change L (Δ u x) + (k : ℂ) ^ 2 * L (u x) = 0
  rw [hMul, ← L.map_smul, ← L.map_add, ← hMul, hEq, map_zero]

/-- A physical outgoing field that is real in the far zone has zero
far-field amplitude. Conjugation exchanges the two radial phases. -/
theorem physicalFarField_eq_zero_of_real_tail
    {k R : ℝ} {s : Space3 → ℂ} {a : UnitSphere3 → ℂ}
    (hk : 0 < k) (hFar : HasPhysicalFarField k s a)
    (hReal : ∀ x : Space3, R < ‖x‖ → (s x).im = 0) : a = 0 := by
  funext ω
  let out (r : ℝ) : ℂ := Complex.exp ((k * r : ℝ) * Complex.I)
  let inc (r : ℝ) : ℂ := inverseOutgoingPhase k r
  let v (r : ℝ) : ℂ := (r : ℂ) * s (r • (ω : Space3))
  have hSample : Tendsto (fun r : ℝ => (r, ω)) atTop
      (atTop ×ˢ (⊤ : Filter UnitSphere3)) := tendsto_id.prodMk tendsto_top
  have hRes : Tendsto (fun r => inc r * v r - a ω) atTop (𝓝 0) := by
    simpa only [Function.comp_def] using hFar.comp hSample
  have hProd (r : ℝ) : out r * inc r = 1 := by
    simp only [out, inc, inverseOutgoingPhase, Complex.ofReal_neg, neg_mul, Complex.exp_neg]
    exact mul_inv_cancel₀ (Complex.exp_ne_zero _)
  have hOut : Tendsto (fun r => v r - a ω * out r) atTop (𝓝 0) := by
    apply tendsto_zero_iff_norm_tendsto_zero.mpr
    refine (tendsto_zero_iff_norm_tendsto_zero.mp hRes).congr ?_
    intro r
    have he : v r - a ω * out r = out r * (inc r * v r - a ω) := by
      rw [mul_sub, ← mul_assoc, hProd, one_mul, mul_comm (out r) (a ω)]
    rw [he, norm_mul, show ‖out r‖ = 1 from Complex.norm_exp_ofReal_mul_I _, one_mul]
  have hIn : Tendsto (fun r => v r - star (a ω) * inc r) atTop (𝓝 0) := by
    have hCopied : Tendsto (fun r => star (v r - a ω * out r)) atTop (𝓝 0) := by
      simpa only [Function.comp_def, star_zero] using
        (continuous_star.continuousAt (x := (0 : ℂ))).tendsto.comp hOut
    refine hCopied.congr' ?_
    filter_upwards [eventually_gt_atTop (max R 0)] with r hr
    have hr' : 0 ≤ r := (le_max_right R 0).trans hr.le
    have hs : (s (r • (ω : Space3))).im = 0 := by
      apply hReal
      rw [norm_radialPoint r hr' ω]
      exact (le_max_left R 0).trans_lt hr
    have hv : star (v r) = v r := by
      simp only [v, star_mul', Complex.star_def, Complex.conj_ofReal]
      congr 1
      apply Complex.ext <;> simp [hs]
    have hp : star (out r) = inc r := by
      simp only [out, inc, inverseOutgoingPhase, Complex.star_def, ← Complex.exp_conj, map_mul,
        Complex.conj_ofReal, Complex.conj_I, mul_neg, Complex.ofReal_neg, neg_mul]
    calc
      _ = star (v r) - star (a ω * out r) := star_sub _ _
      _ = _ := by rw [hv, star_mul', hp]
  have hBoth := hIn.sub hOut
  rw [sub_zero] at hBoth
  have hPhases : Tendsto (fun r => a ω * out r + (-star (a ω)) * inc r) atTop (𝓝 0) :=
    hBoth.congr fun r => by ring
  exact (twoPhase_coefficients_eq_zero_of_tendsto_zero hk
    (A := a ω) (B := -star (a ω)) (by
      simpa only [out, inc, inverseOutgoingPhase] using hPhases)).1

/-- The far-field obstruction and exterior Rellich eliminate a real outgoing
Helmholtz solution on a connected exterior. -/
theorem eqOn_zero_of_real_outgoing_helmholtz
    {k R : ℝ} {U : Set Space3} {s : Space3 → ℂ} {a : UnitSphere3 → ℂ}
    (hk : 0 < k) (hR : 0 ≤ R) (hOpen : IsOpen U) (hConn : IsPreconnected U)
    (hTail : {x : Space3 | R < ‖x‖} ⊆ U)
    (hEq : SolvesHelmholtzOn k s U) (hFar : HasPhysicalFarField k s a)
    (hReal : ∀ x ∈ U, (s x).im = 0) : EqOn s 0 U := by
  have ha := physicalFarField_eq_zero_of_real_tail hk hFar (fun x hx => hReal x (hTail hx))
  have hZeroEq : SolvesHelmholtzOn k 0 U := fun _ _ =>
    ⟨contDiffAt_const, by simp [Pi.zero_def]⟩
  have hZeroFar : HasPhysicalFarField k 0 0 := by
    simpa [HasPhysicalFarField, HasFarField] using
      (tendsto_const_nhds (x := (0 : ℂ)) (f := atTop ×ˢ (⊤ : Filter UnitSphere3)))
  exact eqOn_of_same_physicalFarField hk hR hOpen hConn hTail hEq hZeroEq (ha ▸ hFar) hZeroFar


/-- The real and imaginary parts of a sound-soft standing total field admit
no nontrivial real relation on a nonempty open subset of its exterior.
The real incident field has a nonzero value on an accessible boundary point
and a nonzero limiting value along a sequence on one ray. -/
theorem standing_parts_coeff_eq_zero_on_open
    {k R c : ℝ} {U V : Set Space3} {u s : Space3 → ℂ}
    {incident : Space3 → ℝ} {far : UnitSphere3 → ℂ}
    {ω : UnitSphere3} {r : ℕ → ℝ} {xB : Space3} {a b : ℝ}
    (hk : 0 < k) (hR : 0 ≤ R) (hU : IsOpen U) (hConn : IsPreconnected U)
    (hTail : {x : Space3 | R < ‖x‖} ⊆ U)
    (hu : SolvesHelmholtzOn k u U) (hs : SolvesHelmholtzOn k s U)
    (hDecomp : EqOn u (fun x => (incident x : ℂ) + s x) U)
    (hFar : HasPhysicalFarField k s far)
    (hr : Tendsto r atTop atTop) (hc : c ≠ 0)
    (hIncLim : Tendsto (fun n => incident (r n • (ω : Space3))) atTop (𝓝 c))
    (hBClose : xB ∈ closure U) (hBVal : u xB = 0)
    (hUCont : ContinuousWithinAt u U xB)
    (hICont : ContinuousWithinAt (fun x => (incident x : ℂ)) U xB)
    (hIVal : incident xB ≠ 0)
    (hV : IsOpen V) (hVne : V.Nonempty) (hVU : V ⊆ U)
    (hRel : ∀ x ∈ V, a * (u x).re + b * (u x).im = 0) :
    a = 0 ∧ b = 0 := by
  let L : ℂ →L[ℝ] ℂ := Complex.ofRealCLM.comp (a • Complex.reCLM + b • Complex.imCLM)
  have hL (z : ℂ) : L z = ((a * z.re + b * z.im : ℝ) : ℂ) := by
    simp [L]
  obtain ⟨x₀, hx₀⟩ := hVne
  have hNear : ∀ᶠ x in 𝓝 x₀, (L ∘ u) x = 0 := by
    filter_upwards [hV.eventually_mem hx₀] with x hx
    simp [Function.comp_apply, hL, hRel x hx]
  have hExt := eqOn_zero_of_helmholtz_of_eventuallyEq_zero hk hU hConn
    (hu.comp_realCLM L) (hVU hx₀) hNear
  have hRay : ∀ᶠ n : ℕ in atTop, r n • (ω : Space3) ∈ U := by
    filter_upwards [hr.eventually (eventually_gt_atTop R)] with n hn
    apply hTail
    change R < ‖r n • (ω : Space3)‖
    rw [norm_radialPoint _ (hR.trans hn.le)]
    exact hn
  have hInc : Tendsto (fun n => (incident (r n • (ω : Space3)) : ℂ)) atTop (𝓝 (c : ℂ)) :=
    Complex.continuous_ofReal.continuousAt.tendsto.comp hIncLim
  have hTotal : Tendsto (fun n => u (r n • (ω : Space3))) atTop (𝓝 (c : ℂ)) := by
    have hh := hInc.add ((tendsto_scatter_along_ray hFar ω).comp hr)
    rw [add_zero] at hh
    exact hh.congr' (hRay.mono fun _ hn => (hDecomp hn).symm)
  have hLLim : Tendsto (fun n => L (u (r n • (ω : Space3)))) atTop (𝓝 (L (c : ℂ))) :=
    L.continuous.continuousAt.tendsto.comp hTotal
  have hLZero : L (c : ℂ) = 0 := by
    apply tendsto_nhds_unique hLLim
    apply tendsto_const_nhds.congr'
    exact hRay.mono fun _ hn => (hExt hn).symm
  have ha : a = 0 := by
    have hProd : a * c = 0 := by
      simpa [hL] using hLZero
    exact (mul_eq_zero.mp hProd).resolve_right hc
  refine ⟨ha, ?_⟩
  by_contra hb
  have hReal (x : Space3) (hx : x ∈ U) : (u x).im = 0 := by
    have hProd : b * (u x).im = 0 := by
      simpa [Function.comp_apply, hL, ha] using hExt hx
    exact (mul_eq_zero.mp hProd).resolve_left hb
  have hsReal (x : Space3) (hx : x ∈ U) : (s x).im = 0 := by
    simpa [hDecomp hx, Complex.add_im] using hReal x hx
  have hsZero := eqOn_zero_of_real_outgoing_helmholtz hk hR hU hConn hTail hs hFar hsReal
  have hEq : EqOn u (fun x => (incident x : ℂ)) U := by
    intro x hx
    have hsx : s x = 0 := hsZero hx
    simpa [hsx] using hDecomp hx
  have := mem_closure_iff_nhdsWithin_neBot.mp hBClose
  have hbEq : u xB = (incident xB : ℂ) :=
    tendsto_nhds_unique_of_eventuallyEq hUCont hICont
      (hEq.eventuallyEq_of_mem self_mem_nhdsWithin)
  exact hIVal (by simpa [hBVal] using hbEq.symm)

/-- Separating a relation into its even and odd parts gives linear
independence of the four real fields on the shell. The two sector
hypotheses are supplied by \`standing_parts_coeff_eq_zero_on_open\`. -/
theorem linearIndependent_four_standing_parts
    {V : Set Space3} {σ : Space3 → Space3} {even odd : Space3 → ℂ}
    (hV : MapsTo σ V V)
    (hEven : ∀ x ∈ V, even (σ x) = even x)
    (hOdd : ∀ x ∈ V, odd (σ x) = -odd x)
    (he : ∀ a b : ℝ, (∀ x ∈ V, a * (even x).re + b * (even x).im = 0) → a = 0 ∧ b = 0)
    (ho : ∀ a b : ℝ, (∀ x ∈ V, a * (odd x).re + b * (odd x).im = 0) → a = 0 ∧ b = 0) :
    LinearIndependent ℝ
      ![fun x : V => (even x).re, fun x : V => (even x).im,
        fun x : V => (odd x).re, fun x : V => (odd x).im] := by
  rw [Fintype.linearIndependent_iff]
  intro c hSum
  have hAt (x : Space3) (hx : x ∈ V) :
      c 0 * (even x).re + c 1 * (even x).im +
        (c 2 * (odd x).re + c 3 * (odd x).im) = 0 := by
    have hEval := congrArg (fun f : V → ℝ => f ⟨x, hx⟩) hSum
    simpa [Fin.sum_univ_four, Finset.sum_apply, smul_eq_mul, add_assoc] using hEval
  have hRef (x : Space3) (hx : x ∈ V) :
      c 0 * (even x).re + c 1 * (even x).im -
        (c 2 * (odd x).re + c 3 * (odd x).im) = 0 := by
    simpa [hEven x hx, hOdd x hx, sub_eq_add_neg, add_comm] using hAt (σ x) (hV hx)
  obtain ⟨h0, h1⟩ := he (c 0) (c 1) (fun x hx => by linarith [hAt x hx, hRef x hx])
  obtain ⟨h2, h3⟩ := ho (c 2) (c 3) (fun x hx => by linarith [hAt x hx, hRef x hx])
  intro i
  fin_cases i <;> assumption

/-- The real and imaginary standing incidences each attain one
along an unbounded sequence of points on the incident ray. -/
theorem exists_standing_incidence_ray_sequences
    {k : ℝ} (hk : 0 < k) (d : UnitSphere3) :
    ∃ rc rs : ℕ → ℝ, Tendsto rc atTop atTop ∧ Tendsto rs atTop atTop ∧
      (∀ n, (planeWave k d (rc n • (d : Space3))).re = 1) ∧
      (∀ n, (planeWave k d (rs n • (d : Space3))).im = 1) := by
  let step : ℝ := (2 * Real.pi) / k
  let shift : ℝ := (Real.pi / 2) / k
  let rc (n : ℕ) : ℝ := (n : ℝ) * step
  let rs (n : ℕ) : ℝ := rc n + shift
  have hStep : k * step = 2 * Real.pi :=
    (mul_comm _ _).trans (div_mul_cancel₀ _ hk.ne')
  have hShift : k * shift = Real.pi / 2 :=
    (mul_comm _ _).trans (div_mul_cancel₀ _ hk.ne')
  have hRc : Tendsto rc atTop atTop :=
    tendsto_natCast_atTop_atTop.atTop_mul_const (div_pos (mul_pos two_pos Real.pi_pos) hk)
  have hRs : Tendsto rs atTop atTop := tendsto_atTop_add_const_right _ shift hRc
  have hNorm : ‖(d : Space3)‖ = 1 := by
    simpa only [Metric.mem_sphere, dist_zero_right] using d.property
  have hPhase (r : ℝ) : planeWave k d (r • (d : Space3)) = Complex.exp ((k * r : ℝ) * Complex.I) := by
    rw [planeWave, real_inner_smul_right, real_inner_self_eq_norm_sq, hNorm]
    simp
  have hRcPhase (n : ℕ) : k * rc n = (n : ℝ) * (2 * Real.pi) := by
    change k * ((n : ℝ) * step) = _
    rw [mul_left_comm, hStep]
  have hRcExp (n : ℕ) : Complex.exp ((k * rc n : ℝ) * Complex.I) = 1 := by
    rw [hRcPhase]
    simpa only [Complex.ofReal_mul, Complex.ofReal_natCast, Complex.ofReal_ofNat, mul_assoc]
      using Complex.exp_nat_mul_two_pi_mul_I n
  refine ⟨rc, rs, hRc, hRs, fun n => ?_, fun n => ?_⟩
  · simp only [hPhase, hRcExp, Complex.one_re]
  · have hs : k * rs n = k * rc n + Real.pi / 2 := by
      change k * (rc n + shift) = _
      rw [mul_add, hShift]
    simp only [hPhase, hs, Complex.ofReal_add, add_mul, Complex.exp_add, hRcExp, one_mul,
      Complex.ofReal_div, Complex.ofReal_ofNat, Complex.exp_pi_div_two_mul_I, Complex.I_im]

/-- Both standing incidences are nonzero at some point of the boundary of
any bounded nonempty open obstacle. Find a nonnodal height in the interior
and follow an affine line perpendicular to the incidence axis to the boundary. -/
theorem exists_boundary_nonzero_standing_incidence
    {D : Set Space3} {k : ℝ} (hk : 0 < k) (d : UnitSphere3)
    (hD : IsOpen D) (hNonempty : D.Nonempty) (hBounded : Bornology.IsBounded D) :
    ∃ x ∈ frontier D, (planeWave k d x).re ≠ 0 ∧ (planeWave k d x).im ≠ 0 := by
  have hdNorm : ‖(d : Space3)‖ = 1 := by
    simpa only [Metric.mem_sphere, dist_zero_right] using d.property
  have hAxis : (d : Space3) ≠ 0 := by
    intro hz
    simp [hz] at hdNorm
  have hInterior : ∃ x ∈ D, Real.sin (2 * (k * ⟪(d : Space3), x⟫_ℝ)) ≠ 0 := by
    by_contra! h
    obtain ⟨x, hx⟩ := hNonempty
    let phase := 2 * (k * ⟪(d : Space3), x⟫_ℝ)
    let f (t : ℝ) := Real.sin (phase + (2 * k) * t)
    have hCont : Continuous (fun t : ℝ => x + t • (d : Space3)) :=
      continuous_const.add (continuous_id.smul continuous_const)
    have hMap : Tendsto (fun t : ℝ => x + t • (d : Space3)) (𝓝 0) (𝓝 x) := by
      simpa only [zero_smul, add_zero] using (hCont.continuousAt (x := 0)).tendsto
    have hZero : f =ᶠ[𝓝 (0 : ℝ)] (fun _ => (0 : ℝ)) := by
      filter_upwards [hMap.eventually (hD.eventually_mem hx)] with t ht
      have hs := h _ ht
      have hPhase : 2 * (k * ⟪(d : Space3), x + t • (d : Space3)⟫_ℝ) =
          phase + (2 * k) * t := by
        simp [phase, inner_add_right, real_inner_smul_right, hdNorm]
        ring
      rwa [hPhase] at hs
    have hLinear : HasDerivAt (fun t : ℝ => phase + (2 * k) * t) (2 * k) 0 := by
      simpa using ((hasDerivAt_id (0 : ℝ)).const_mul (2 * k)).const_add phase
    have hDiff : HasDerivAt f (Real.cos phase * (2 * k)) 0 := by
      simpa [f, Function.comp_def] using
        (Real.hasDerivAt_sin (phase + (2 * k) * 0)).comp 0 hLinear
    have hDiffZero : HasDerivAt f 0 0 :=
      (hasDerivAt_const (0 : ℝ) (0 : ℝ)).congr_of_eventuallyEq hZero
    have hCosZero : Real.cos phase = 0 :=
      (mul_eq_zero.mp (hDiff.deriv.symm.trans hDiffZero.deriv)).resolve_right
        (mul_ne_zero two_ne_zero hk.ne')
    have hSinZero : Real.sin phase = 0 := h x hx
    simpa [hCosZero, hSinZero] using Real.cos_sq_add_sin_sq phase
  obtain ⟨x, hx, hPhase⟩ := hInterior
  let _ : Fact (Module.finrank ℝ Space3 = 2 + 1) := ⟨by simp [Space3]⟩
  let W := (ℝ ∙ (d : Space3))ᗮ
  have hDim : Module.finrank ℝ W = 2 := Submodule.finrank_orthogonal_span_singleton hAxis
  obtain ⟨w, hw⟩ := (Module.finrank_pos_iff_exists_ne_zero (R := ℝ) (M := W)).mp
    (by rw [hDim]; decide)
  let v : Space3 := w
  have hv : v ≠ 0 := fun h => hw (Subtype.ext h)
  have hPerp : ⟪(d : Space3), v⟫_ℝ = 0 :=
    Submodule.mem_orthogonal_singleton_iff_inner_right.mp w.property
  let line (t : ℝ) := x + t • v
  have hLine : Continuous line := continuous_const.add (continuous_id.smul continuous_const)
  have hNonemptyLine : (line ⁻¹' D).Nonempty := ⟨0, by simpa [line] using hx⟩
  have hProperLine : line ⁻¹' D ≠ univ := by
    obtain ⟨R, hR, hRadius⟩ := hBounded.exists_pos_norm_lt
    let t := (R + ‖x‖ + 1) / ‖v‖
    have hvPos : 0 < ‖v‖ := norm_pos_iff.mpr hv
    have ht : 0 ≤ t := by
      dsimp [t]
      positivity
    have hNorm : ‖t • v‖ = R + ‖x‖ + 1 := by
      rw [norm_smul, Real.norm_of_nonneg ht]
      exact div_mul_cancel₀ _ hvPos.ne'
    intro hall
    have hIn : line t ∈ D := show t ∈ line ⁻¹' D from hall ▸ mem_univ t
    have hLe : ‖t • v‖ ≤ ‖line t‖ + ‖x‖ := by
      simpa [line, add_comm x] using norm_sub_le (line t) x
    linarith [hRadius (line t) hIn]
  obtain ⟨t, ht⟩ := nonempty_frontier_iff.mpr ⟨hNonemptyLine, hProperLine⟩
  have hWave : planeWave k d (line t) = planeWave k d x := by
    simp [planeWave, line, inner_add_right, real_inner_smul_right, hPerp]
  refine ⟨line t, hLine.frontier_preimage_subset D ht, ?_⟩
  rw [hWave]
  simp only [planeWave, Complex.exp_ofReal_mul_I_re, Complex.exp_ofReal_mul_I_im]
  rw [Real.sin_two_mul] at hPhase
  exact ⟨fun he => hPhase (by rw [he, mul_zero]),
    fun ho => hPhase (by rw [ho, mul_zero, zero_mul])⟩

/-- A standing total field with real incidence and its outgoing scattered part. -/
structure SoundSoftStandingField (k : ℝ) (D : Set Space3) (incident : Space3 → ℝ)
    (u s : Space3 → ℂ) (far : UnitSphere3 → ℂ) : Prop where
  equation : SolvesHelmholtzOn k u (closure D)ᶜ
  scatteredEquation : SolvesHelmholtzOn k s (closure D)ᶜ
  continuousUpTo : ContinuousOn u Dᶜ
  zeroBoundary : EqOn u 0 (frontier D)
  decomposition : EqOn u (fun x => (incident x : ℂ) + s x) (closure D)ᶜ
  farField : HasPhysicalFarField k s far

/-- The two physical standing wave sectors give four independent real
functions on every nonempty open reflection-invariant shell. An accessible
inner boundary and a far zone suffice for the geometric and radiation inputs. -/
theorem linearIndependent_four_physical_standing_parts
    {k R : ℝ} {D V : Set Space3} {σ : Space3 → Space3}
    {even odd se so : Space3 → ℂ} {ae ao : UnitSphere3 → ℂ}
    (hk : 0 < k) (hR : 0 ≤ R) (d : UnitSphere3)
    (hD : IsOpen D) (hDne : D.Nonempty) (hBounded : Bornology.IsBounded D)
    (hConn : IsPreconnected (closure D)ᶜ)
    (hTail : {x : Space3 | R < ‖x‖} ⊆ (closure D)ᶜ)
    (hAccessible : frontier D ⊆ closure (closure D)ᶜ)
    (hV : IsOpen V) (hVne : V.Nonempty) (hVU : V ⊆ (closure D)ᶜ)
    (hMap : MapsTo σ V V)
    (hEven : ∀ x ∈ V, even (σ x) = even x)
    (hOdd : ∀ x ∈ V, odd (σ x) = -odd x)
    (he : SoundSoftStandingField k D (fun x => (planeWave k d x).re) even se ae)
    (ho : SoundSoftStandingField k D (fun x => (planeWave k d x).im) odd so ao) :
    LinearIndependent ℝ
      ![fun x : V => (even x).re, fun x : V => (even x).im,
        fun x : V => (odd x).re, fun x : V => (odd x).im] := by
  obtain ⟨x, hx, hRe, hIm⟩ := exists_boundary_nonzero_standing_incidence hk d hD hDne hBounded
  obtain ⟨rc, rs, hRc, hRs, hCos, hSin⟩ := exists_standing_incidence_ray_sequences hk d
  have hOpen : IsOpen (closure D)ᶜ := isClosed_closure.isOpen_compl
  have hxDc : x ∈ Dᶜ := (hD.frontier_eq ▸ hx).2
  have hExtSub : (closure D)ᶜ ⊆ Dᶜ := compl_subset_compl.mpr subset_closure
  have hWave : Continuous (planeWave k d) := by
    unfold planeWave
    exact Complex.continuous_exp.comp
      ((Complex.continuous_ofReal.comp (continuous_const.mul
        (continuous_const.inner continuous_id))).mul continuous_const)
  refine linearIndependent_four_standing_parts hMap hEven hOdd ?_ ?_
  · intro a b h
    exact standing_parts_coeff_eq_zero_on_open hk hR hOpen hConn hTail
      he.equation he.scatteredEquation he.decomposition he.farField (ω := d) hRc one_ne_zero
      (tendsto_const_nhds.congr fun n => (hCos n).symm)
      (hAccessible hx) (he.zeroBoundary hx) ((he.continuousUpTo x hxDc).mono hExtSub)
      ((Complex.continuous_ofReal.comp (Complex.continuous_re.comp hWave)).continuousWithinAt)
      hRe hV hVne hVU h
  · intro a b h
    exact standing_parts_coeff_eq_zero_on_open hk hR hOpen hConn hTail
      ho.equation ho.scatteredEquation ho.decomposition ho.farField (ω := d) hRs one_ne_zero
      (tendsto_const_nhds.congr fun n => (hSin n).symm)
      (hAccessible hx) (ho.zeroBoundary hx) ((ho.continuousUpTo x hxDc).mono hExtSub)
      ((Complex.continuous_ofReal.comp (Complex.continuous_im.comp hWave)).continuousWithinAt)
      hIm hV hVne hVU h

end InverseScattering
