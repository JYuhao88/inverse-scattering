module

public import InverseScattering.WeakShellZeroExtension
public import Mathlib.Analysis.Distribution.Distribution
import all InverseScattering.WeakShellZeroExtension
import all InverseScattering.DirichletEnergySpace
import Mathlib.Tactic.Abel
import Mathlib.Topology.Piecewise

/-! ## Project-local Mathlib supplement — Weak shell gluing

All fields below are actual representatives. The exterior Green identity and
zero-extension derivative identity are separate analytic inputs. No regularity
of the boundary of the shell, or strict separation of the obstacles, is used.
-/

public noncomputable section

open Set MeasureTheory Filter
open scoped ContDiff Distributions

namespace InverseScattering.WeakShellGluing

/-- Project-local Cartesian derivative notation for ambient tests and physical fields. -/
def coordDeriv (i : Fin 3) (f : Space3 → ℂ) (x : Space3) : ℂ :=
  fderiv ℝ f x (EuclideanSpace.basisFun (Fin 3) ℝ i)

/-- Project-local energy density with independent weak gradient representatives. -/
def density (k : ℝ) (u : Space3 → ℂ) (q : Fin 3 → Space3 → ℂ)
    (φ : Space3 → ℂ) (x : Space3) : ℂ :=
  (∑ i, q i x * star (coordDeriv i φ x)) - (k : ℂ) ^ 2 * u x * star (φ x)

/-- Project-local integral residual; integrability is established in the lemmas below. -/
def residual (E : Set Space3) (k : ℝ) (u : Space3 → ℂ)
    (q : Fin 3 → Space3 → ℂ) (φ : Space3 → ℂ) : ℂ :=
  ∫ x in E, density k u q φ x

/-- Project-local interface functional on all ambient compact tests, not only shell tests. -/
def interface {Ω : Set Space3} (k : ℝ) (Z : ShellEnergyData Ω) (φ : Space3 → ℂ) : ℂ :=
  residual Ω k Z.1 (fun i => Z.2 i) φ

/-- Project-local zero-inclusive variational core, without the nonzero-mass condition. -/
structure Core (k : ℝ) (Ω : Set Space3) (Z : ShellEnergyData Ω) : Prop where
  graph : Z ∈ dirichletEnergyGraphs Ω
  equation : ∀ Y ∈ dirichletEnergyGraphs Ω,
    shellGradientPairing Z Y = (k : ℂ) ^ 2 * shellMassPairing Z Y

/-- Project-local adapter from the existing nonzero variational shell modes. -/
theorem core_of_mode {k : ℝ} {Ω : Set Space3} {Z : ShellEnergyData Ω}
    (h : VariationalShellMode k Ω Z) : Core k Ω Z := ⟨h.zeroTrace, h.weakEquation⟩

/-- Project-local source space genuinely includes zero, unlike VariationalShellMode. -/
theorem core_zero (k : ℝ) (Ω : Set Space3) : Core k Ω (0 : ShellEnergyData Ω) := by
  refine ⟨subset_closure ?_, ?_⟩
  · apply mem_dirichletTestGraphs_iff.mpr
    refine ⟨0, contDiff_const, HasCompactSupport.zero, by simp, ?_⟩
    constructor
    · exact Lp.coeFn_zero ℂ 2 (volume.restrict Ω)
    · intro i
      filter_upwards [Lp.coeFn_zero ℂ 2 (volume.restrict Ω)] with x hx
      simpa using hx
  · intro Y _
    simp [shellGradientPairing, shellMassPairing]

private theorem pair_integrable {Ω : Set Space3} (f : ShellL2 Ω)
    {ψ : Space3 → ℂ} (hψ : Continuous ψ) (hc : HasCompactSupport ψ) :
    IntegrableOn (fun x => f x * star (ψ x)) Ω := by
  have hm : MemLp ψ 2 (volume.restrict Ω) := hψ.memLp_of_hasCompactSupport hc
  refine (L2.integrable_inner (𝕜 := ℂ) (hm.toLp ψ) f).congr ?_
  filter_upwards [hm.coeFn_toLp] with x hx
  simp only [RCLike.inner_apply, hx]
  rfl

/-- Project-local L² justification of every compact-test shell residual. -/
theorem density_integrable {Ω : Set Space3} {k : ℝ} (Z : ShellEnergyData Ω)
    {φ : Space3 → ℂ} (hφ : ContDiff ℝ 1 φ) (hc : HasCompactSupport φ) :
    IntegrableOn (density k Z.1 (fun i => Z.2 i) φ) Ω := by
  have hg (i : Fin 3) := pair_integrable (Z.2 i)
    ((hφ.continuous_fderiv one_ne_zero).clm_apply continuous_const)
    (hc.fderiv_apply ℝ (EuclideanSpace.basisFun (Fin 3) ℝ i))
  have hm := (pair_integrable Z.1 hφ.continuous hc).const_mul ((k : ℂ) ^ 2)
  exact ((integrable_finsetSum Finset.univ (fun i _ => hg i)).sub hm).congr
    (Eventually.of_forall fun x => by simp only [density, coordDeriv, Pi.sub_apply, ← mul_assoc])

/-- Project-local pairing identification needs no classical representative for Z. -/
theorem interface_eq_pairing {Ω : Set Space3} {k : ℝ} (Z Y : ShellEnergyData Ω)
    {φ : Space3 → ℂ} (hY : RepresentsShellEnergy Y φ) :
    interface k Z φ = shellGradientPairing Z Y - (k : ℂ)^2 * shellMassPairing Z Y := by
  have he : density k Z.1 (fun i => Z.2 i) φ =ᵐ[volume.restrict Ω]
      fun x => (∑ i, inner ℂ (Y.2 i x) (Z.2 i x)) -
        (k : ℂ)^2 * inner ℂ (Y.1 x) (Z.1 x) := by
    filter_upwards [hY.value, ae_all_iff.mpr hY.partial] with x hx hd
    simp only [density, coordDeriv, RCLike.inner_apply, hx, hd, mul_assoc]
    rfl
  unfold interface residual
  rw [integral_congr_ae he,
    integral_sub (integrable_finsetSum _ (fun i _ => L2.integrable_inner (Y.2 i) (Z.2 i)))
      ((L2.integrable_inner Y.1 Z.1).const_mul _), integral_const_mul,
    integral_finsetSum _ (fun i _ => L2.integrable_inner (Y.2 i) (Z.2 i))]
  simp only [shellGradientPairing, shellMassPairing, L2.inner_def]

/-- Project-local core equation kills only shell-supported tests. -/
theorem Core.interface_zero {Ω : Set Space3} {k : ℝ} {Z : ShellEnergyData Ω}
    (hZ : Core k Ω Z) {φ : Space3 → ℂ} (hφ : ContDiff ℝ ∞ φ)
    (hc : HasCompactSupport φ) (hs : tsupport φ ⊆ Ω) : interface k Z φ = 0 := by
  obtain ⟨Y, hY, hr⟩ := exists_dirichletTestGraph hφ hc hs
  rw [interface_eq_pairing Z Y hr, hZ.equation Y (subset_closure hY), sub_self]

/-- Project-local residuals are independent of a.e. value and gradient representatives. -/
theorem residual_congr_ae {E : Set Space3} {k : ℝ} {u v : Space3 → ℂ}
    {p q : Fin 3 → Space3 → ℂ} (hu : u =ᵐ[volume.restrict E] v)
    (hp : ∀ i, p i =ᵐ[volume.restrict E] q i) (φ : Space3 → ℂ) :
    residual E k u p φ = residual E k v q φ := by
  apply integral_congr_ae
  filter_upwards [hu, ae_all_iff.mpr hp] with x hx hd
  simp only [density, hx, hd]

private theorem density_indicator (E : Set Space3) (k : ℝ) (u : Space3 → ℂ)
    (p : Fin 3 → Space3 → ℂ) (φ : Space3 → ℂ) :
    density k (E.indicator u) (fun i => E.indicator (p i)) φ =
      E.indicator (density k u p φ) := by
  funext x
  by_cases hx : x ∈ E <;> simp [density, hx]

/-- Project-local restriction identity for the actual zero extension. -/
theorem residual_indicator {E Ω : Set Space3} (hΩ : MeasurableSet Ω) (hs : Ω ⊆ E)
    (k : ℝ) (u : Space3 → ℂ) (p : Fin 3 → Space3 → ℂ) (φ : Space3 → ℂ) :
    residual E k (Ω.indicator u) (fun i => Ω.indicator (p i)) φ = residual Ω k u p φ := by
  unfold residual
  rw [density_indicator, integral_indicator hΩ, Measure.restrict_restrict_of_subset hs]

private theorem density_add (k : ℝ) (u v : Space3 → ℂ)
    (p q : Fin 3 → Space3 → ℂ) (φ : Space3 → ℂ) :
    density k (u + v) (p + q) φ = density k u p φ + density k v q φ := by
  funext x
  simp only [density, Pi.add_apply, add_mul, mul_add, Finset.sum_add_distrib]
  abel

/-- Project-local integral additivity, justified by integrability of both actual densities. -/
theorem residual_add {E : Set Space3} {k : ℝ} {u v : Space3 → ℂ}
    {p q : Fin 3 → Space3 → ℂ} {φ : Space3 → ℂ}
    (hu : IntegrableOn (density k u p φ) E) (hv : IntegrableOn (density k v q φ) E) :
    residual E k (u + v) (p + q) φ = residual E k u p φ + residual E k v q φ := by
  unfold residual
  rw [density_add]
  exact integral_add hu hv

/-- Project-local transfer of shell L² classes to locally integrable explicit indicators. -/
theorem indicator_locallyIntegrable {Ω : Set Space3} (hΩ : MeasurableSet Ω) (f : ShellL2 Ω) :
    LocallyIntegrable (Ω.indicator (f : Space3 → ℂ)) volume := by
  have hm := (Lp.memLp (shellL2ZeroExtend hΩ f)).locallyIntegrable (by norm_num)
  simp only [Measure.restrict_univ] at hm
  have he := coe_shellL2ZeroExtend hΩ f
  simp only [Measure.restrict_univ] at he
  exact hm.congr he

/-- Project-local transfer of the graph weak derivative to actual indicator representatives. -/
theorem indicator_weakDerivative {Ω : Set Space3} (hΩ : MeasurableSet Ω)
    {Z : ShellEnergyData Ω} (hZ : Z ∈ dirichletEnergyGraphs Ω) (i : Fin 3)
    {φ : Space3 → ℂ} (hφ : ContDiff ℝ 1 φ) (hc : HasCompactSupport φ) :
    (∫ x, Ω.indicator (Z.2 i : Space3 → ℂ) x * star (φ x)) =
      -(∫ x, Ω.indicator (Z.1 : Space3 → ℂ) x * star (coordDeriv i φ x)) := by
  have h := shellEnergyGraphUniv_weakDerivative
    (shellEnergyZeroExtend_mem_energyGraphs hΩ hZ) i hφ hc
  have hv := coe_shellL2ZeroExtend hΩ Z.1
  have hd := coe_shellL2ZeroExtend hΩ (Z.2 i)
  simp only [Measure.restrict_univ, shellEnergyZeroExtend] at h hv hd
  have hleft := integral_congr_ae (hd.mul (EventuallyEq.rfl (f := fun x => star (φ x))))
  have hright := integral_congr_ae (hv.mul (EventuallyEq.rfl (f := fun x => star (coordDeriv i φ x))))
  exact hleft.symm.trans (h.trans (congrArg Neg.neg hright))

private theorem mul_test_integrable {E : Set Space3} {f ψ : Space3 → ℂ}
    (hf : LocallyIntegrableOn f E volume) (hψ : Continuous ψ)
    (hc : HasCompactSupport ψ) (hs : tsupport ψ ⊆ E) :
    Integrable (fun x => f x * ψ x) := by
  have h := (hf.integrableOn_compact_subset hs hc).mul_continuousOn hψ.continuousOn hc
  exact h.integrable_of_forall_notMem_eq_zero fun x hx => by
    rw [image_eq_zero_of_notMem_tsupport hx, mul_zero]

private theorem conjugate_support (φ : Space3 → ℂ) :
    tsupport (fun x => star (φ x)) ⊆ tsupport φ :=
  closure_mono (fun x hx h => hx (by simp [h]))

/-- Project-local compact-test integrability from local data only, including nondecaying totals. -/
theorem density_integrable_local {E : Set Space3} {k : ℝ} {u : Space3 → ℂ}
    {p : Fin 3 → Space3 → ℂ} (hu : LocallyIntegrableOn u E volume)
    (hp : ∀ i, LocallyIntegrableOn (p i) E volume) {φ : Space3 → ℂ}
    (hφ : ContDiff ℝ 1 φ) (hc : HasCompactSupport φ) (hs : tsupport φ ⊆ E) :
    Integrable (density k u p φ) := by
  have hm := mul_test_integrable hu hφ.continuous.star
    (hc.of_isClosed_subset isClosed_closure (conjugate_support φ)) ((conjugate_support φ).trans hs)
  have hg (i : Fin 3) : Integrable (fun x => p i x * star (coordDeriv i φ x)) :=
    mul_test_integrable (hp i)
      (((hφ.continuous_fderiv one_ne_zero).clm_apply continuous_const).star)
      ((hc.fderiv_apply ℝ _).of_isClosed_subset isClosed_closure (conjugate_support (coordDeriv i φ)))
      ((conjugate_support (coordDeriv i φ)).trans ((tsupport_fderiv_apply_subset ℝ _).trans hs))
  exact ((integrable_finsetSum Finset.univ (fun i _ => hg i)).sub
    (hm.const_mul ((k : ℂ)^2))).congr
      (Eventually.of_forall fun x => by simp only [density, Pi.sub_apply, ← mul_assoc])

/-- Project-local conjugation of compact smooth ambient tests stays within the same exterior. -/
def conjugateTest {E : TopologicalSpace.Opens Space3} (φ : 𝓓(E, ℂ)) : 𝓓(E, ℂ) :=
  ⟨fun x => star (φ x), (Complex.conjCLE : ℂ →L[ℝ] ℂ).contDiff.comp φ.contDiff,
    φ.hasCompactSupport.of_isClosed_subset isClosed_closure (conjugate_support φ),
    (conjugate_support φ).trans φ.tsupport_subset⟩

/-- Project-local derivative conversion between conjugated and bilinear test conventions. -/
theorem coordDeriv_conjugate {E : TopologicalSpace.Opens Space3} (φ : 𝓓(E, ℂ)) (i : Fin 3)
    (x : Space3) : coordDeriv i (conjugateTest φ) x = star (coordDeriv i φ x) := by
  let C : ℂ →L[ℝ] ℂ := Complex.conjCLE
  change fderiv ℝ (C ∘ φ) x _ = C (fderiv ℝ φ x _)
  rw [(C.hasFDerivAt.comp x (φ.contDiff.differentiable (by simp) x).hasFDerivAt).fderiv,
    ContinuousLinearMap.comp_apply]

/-- Project-local involution makes conjugation a bijection of the full exterior test space. -/
theorem conjugateTest_involutive {E : TopologicalSpace.Opens Space3} (φ : 𝓓(E, ℂ)) :
    conjugateTest (conjugateTest φ) = φ := by
  ext x
  exact star_star (φ x)

/-- Project-local explicit bilinear formula obtained by conjugating the test. -/
theorem density_conjugateTest {E : TopologicalSpace.Opens Space3} (k : ℝ)
    (u : Space3 → ℂ) (p : Fin 3 → Space3 → ℂ) (φ : 𝓓(E, ℂ)) (x : Space3) :
    density k u p (conjugateTest φ) x =
      (∑ i, p i x * coordDeriv i φ x) - (k : ℂ)^2 * u x * φ x := by
  simp only [density, coordDeriv_conjugate, star_star]
  change _ - _ * star (star (φ x)) = _
  rw [star_star]

/-- Project-local physical boundary flux uses the supplied surface-measure realization. -/
def flux (outer : Set Space3) (σ : Measure Space3) (g : Space3 → ℂ)
    (φ : Space3 → ℂ) : ℂ := ∫ x in frontier outer, g x * star (φ x) ∂σ

/-- Project-local normal-flux input ties boundary integration to the physical normal trace.
The measure and outward normal geometry must be supplied by a surface realization. -/
structure NormalFlux (E : TopologicalSpace.Opens Space3) (outer : Set Space3)
    (v : Space3 → ℂ) (σ : Measure Space3) (ν : Space3 → Space3) (g : Space3 → ℂ) : Prop where
  unit : ∀ x ∈ frontier outer, ‖ν x‖ = 1
  outward : ∀ x ∈ frontier outer, IsExteriorNormalRay (closure outer)ᶜ x (ν x)
  trace : ∀ x ∈ frontier outer, HasOuterNormalTrace v x (ν x) (g x)
  integrable : ∀ φ : 𝓓(E, ℂ), IntegrableOn (fun x => g x * star (φ x)) (frontier outer) σ

/-- Project-local all-test matching is equivalent in the sesquilinear and bilinear conventions. -/
theorem matching_iff_bilinear {E : TopologicalSpace.Opens Space3} {Ω outer : Set Space3}
    (k : ℝ) (Z : ShellEnergyData Ω) (σ : Measure Space3) (g : Space3 → ℂ) :
    (∀ φ : 𝓓(E, ℂ), interface k Z φ = flux outer σ g φ) ↔
    (∀ φ : 𝓓(E, ℂ),
      (∫ x in Ω, (∑ i, (Z.2 i : Space3 → ℂ) x * coordDeriv i φ x) -
        (k : ℂ)^2 * (Z.1 : Space3 → ℂ) x * φ x) =
      ∫ x in frontier outer, g x * φ x ∂σ) := by
  have he (φ : 𝓓(E, ℂ)) : interface k Z (conjugateTest φ) =
      ∫ x in Ω, (∑ i, (Z.2 i : Space3 → ℂ) x * coordDeriv i φ x) -
        (k : ℂ)^2 * (Z.1 : Space3 → ℂ) x * φ x := by
    simp only [interface, residual, density_conjugateTest]
  have hf (φ : 𝓓(E, ℂ)) : flux outer σ g (conjugateTest φ) =
      ∫ x in frontier outer, g x * φ x ∂σ := by
    simp [flux, conjugateTest]
  constructor
  · intro h φ
    rw [← he, ← hf]
    exact h (conjugateTest φ)
  · intro h φ
    have hh := h (conjugateTest φ)
    rw [← he, ← hf, conjugateTest_involutive] at hh
    exact hh

/-- Project-local sum of the physical outer and shell zero extensions. -/
def glued {Ω : Set Space3} (O : Set Space3) (v : Space3 → ℂ) (Z : ShellEnergyData Ω) :
    Space3 → ℂ := O.indicator v + Ω.indicator (Z.1 : Space3 → ℂ)

/-- Project-local separate gradient representatives for the actual glued field. -/
def gluedGradient {Ω : Set Space3} (O : Set Space3) (v : Space3 → ℂ)
    (Z : ShellEnergyData Ω) : Fin 3 → Space3 → ℂ :=
  (fun i => O.indicator (coordDeriv i v)) + (fun i => Ω.indicator (Z.2 i : Space3 → ℂ))

/-- Project-local cancellation of actual integrals against the outer Green defect. -/
theorem cancellation {E : TopologicalSpace.Opens Space3} {Ω O outer : Set Space3}
    (hΩ : MeasurableSet Ω) (hs : Ω ⊆ E) (k : ℝ) (Z : ShellEnergyData Ω)
    (v : Space3 → ℂ) (σ : Measure Space3) (g : Space3 → ℂ)
    (hv : LocallyIntegrableOn (O.indicator v) E volume)
    (hp : ∀ i, LocallyIntegrableOn (O.indicator (coordDeriv i v)) E volume)
    (hGreen : ∀ φ : 𝓓(E, ℂ), residual E k (O.indicator v)
      (fun i => O.indicator (coordDeriv i v)) φ = -flux outer σ g φ)
    (hMatch : ∀ φ : 𝓓(E, ℂ), interface k Z φ = flux outer σ g φ)
    (φ : 𝓓(E, ℂ)) : residual E k (glued O v Z) (gluedGradient O v Z) φ = 0 := by
  have hw : IntegrableOn (density k (Ω.indicator (Z.1 : Space3 → ℂ))
      (fun i => Ω.indicator (Z.2 i : Space3 → ℂ)) φ) E := by
    rw [density_indicator, IntegrableOn, integrable_indicator_iff hΩ, IntegrableOn,
      Measure.restrict_restrict_of_subset hs]
    exact density_integrable Z (φ.contDiff.of_le (by simp)) φ.hasCompactSupport
  have ho := (density_integrable_local (k := k) hv hp (φ.contDiff.of_le (by simp))
    φ.hasCompactSupport φ.tsupport_subset).integrableOn (s := (E : Set Space3))
  rw [glued, gluedGradient, residual_add ho hw, residual_indicator hΩ hs,
    hGreen, show residual Ω k Z.1 (fun i => Z.2 i) φ = interface k Z φ from rfl,
    hMatch, neg_add_cancel]

/-- Project-local pointwise exterior agreement, stronger than an a.e. assertion. -/
theorem glued_eq_outer {inner outer : Set Space3} (v : Space3 → ℂ)
    (Z : ShellEnergyData (obstacleShell inner outer)) :
    EqOn (glued (closure outer)ᶜ v Z) v (closure outer)ᶜ := by
  intro x hx
  have hn : x ∉ obstacleShell inner outer := fun hy => hx (subset_closure hy.1)
  simp [glued, hx, hn]

/-- Project-local far-field transfer for the explicit glued representative, independently of regularity. -/
theorem glued_farField {k R : ℝ} {d : UnitSphere3} {inner outer : Set Space3}
    {v sv : Space3 → ℂ} {a : UnitSphere3 → ℂ}
    (Z : ShellEnergyData (obstacleShell inner outer))
    (hR : 0 ≤ R) (ht : {x : Space3 | R < ‖x‖} ⊆ (closure outer)ᶜ)
    (hv : SoundSoftPlaneWaveField k d outer v sv a) :
    HasPhysicalFarField k (glued (closure outer)ᶜ v Z - planeWave k d) a := by
  apply (show HasFarField _ _ _ _ _ from hv.farField).congr_field
  have hr : ∀ᶠ p : ℝ × UnitSphere3 in atTop ×ˢ (⊤ : Filter UnitSphere3), R < p.1 :=
    tendsto_fst.eventually (eventually_gt_atTop R)
  filter_upwards [hr] with p hp
  have hx : p.1 • (p.2 : Space3) ∈ (closure outer)ᶜ := ht (by
    simpa only [mem_ofPred_eq, norm_radialPoint p.1 (hR.trans hp.le) p.2] using hp)
  simp only [Pi.sub_apply, glued_eq_outer v Z hx, hv.decomposition hx, Pi.add_apply, add_sub_cancel_left]

/-! ## Project-local Mathlib supplement — Distributional identification -/

/-- Project-local weak gradient tested on all compact smooth tests in an open region. -/
def WeakGradient (E : TopologicalSpace.Opens Space3) (u : Space3 → ℂ)
    (p : Fin 3 → Space3 → ℂ) : Prop :=
  ∀ i (φ : 𝓓(E, ℂ)), (∫ x, p i x * star (φ x)) =
    -(∫ x, u x * star (coordDeriv i φ x))

/-- Project-local zero extension of a Dirichlet graph has its indicated weak gradient. -/
theorem indicator_hasWeakGradient {E : TopologicalSpace.Opens Space3} {Ω : Set Space3}
    (hΩ : MeasurableSet Ω) {Z : ShellEnergyData Ω} (hZ : Z ∈ dirichletEnergyGraphs Ω) :
    WeakGradient E (Ω.indicator (Z.1 : Space3 → ℂ))
      (fun i => Ω.indicator (Z.2 i : Space3 → ℂ)) :=
  fun i φ => indicator_weakDerivative hΩ hZ i
    (φ.contDiff.of_le (by simp)) φ.hasCompactSupport

private theorem test_pair_integrable {E : TopologicalSpace.Opens Space3} {u : Space3 → ℂ}
    (hu : LocallyIntegrableOn u E volume) (φ : 𝓓(E, ℂ)) :
    Integrable (fun x => u x * star (φ x)) :=
  mul_test_integrable hu φ.continuous.star
    (φ.hasCompactSupport.of_isClosed_subset isClosed_closure (conjugate_support φ))
    ((conjugate_support φ).trans φ.tsupport_subset)

private theorem deriv_pair_integrable {E : TopologicalSpace.Opens Space3} {u : Space3 → ℂ}
    (hu : LocallyIntegrableOn u E volume) (φ : 𝓓(E, ℂ)) (i : Fin 3) :
    Integrable (fun x => u x * star (coordDeriv i φ x)) :=
  mul_test_integrable hu
    (((φ.contDiff.of_le (by simp) : ContDiff ℝ 1 φ).continuous_fderiv one_ne_zero).clm_apply
      continuous_const).star
    ((φ.hasCompactSupport.fderiv_apply ℝ _).of_isClosed_subset isClosed_closure
      (conjugate_support (coordDeriv i φ)))
    ((conjugate_support (coordDeriv i φ)).trans
      ((tsupport_fderiv_apply_subset ℝ _).trans φ.tsupport_subset))

/-- Project-local weak gradients add with all integrability obligations discharged locally. -/
theorem WeakGradient.add {E : TopologicalSpace.Opens Space3} {u v : Space3 → ℂ}
    {p q : Fin 3 → Space3 → ℂ} (hu : LocallyIntegrableOn u E volume)
    (hv : LocallyIntegrableOn v E volume) (hp : ∀ i, LocallyIntegrableOn (p i) E volume)
    (hq : ∀ i, LocallyIntegrableOn (q i) E volume)
    (hup : WeakGradient E u p) (hvq : WeakGradient E v q) :
    WeakGradient E (u + v) (p + q) := by
  intro i φ
  simp only [Pi.add_apply, add_mul]
  rw [integral_add (test_pair_integrable (hp i) φ) (test_pair_integrable (hq i) φ),
    integral_add (deriv_pair_integrable hu φ i) (deriv_pair_integrable hv φ i),
    hup i φ, hvq i φ, neg_add]

/-- Project-local weak-gradient gluing requires only the outer zero-trace extension bridge. -/
theorem glued_hasWeakGradient {E : TopologicalSpace.Opens Space3} {Ω O : Set Space3}
    (hΩ : MeasurableSet Ω) {Z : ShellEnergyData Ω} (hZ : Z ∈ dirichletEnergyGraphs Ω)
    {v : Space3 → ℂ} (hv : LocallyIntegrableOn (O.indicator v) E volume)
    (hp : ∀ i, LocallyIntegrableOn (O.indicator (coordDeriv i v)) E volume)
    (hd : WeakGradient E (O.indicator v) (fun i => O.indicator (coordDeriv i v))) :
    WeakGradient E (glued O v Z) (gluedGradient O v Z) :=
  hd.add hv ((indicator_locallyIntegrable hΩ Z.1).locallyIntegrableOn E) hp
    (fun i => (indicator_locallyIntegrable hΩ (Z.2 i)).locallyIntegrableOn E)
    (indicator_hasWeakGradient hΩ hZ)

private def realTest {E : TopologicalSpace.Opens Space3} (φ : 𝓓(E, ℝ)) : 𝓓(E, ℂ) :=
  TestFunction.postcompCLM Complex.ofRealCLM φ

private theorem coordDeriv_realTest {E : TopologicalSpace.Opens Space3}
    (φ : 𝓓(E, ℝ)) (i : Fin 3) (x : Space3) :
    coordDeriv i (realTest φ) x =
      ((TestFunction.lineDerivCLM ℝ (EuclideanSpace.basisFun (Fin 3) ℝ i) φ : 𝓓(E, ℝ)) x : ℂ) := by
  change fderiv ℝ (Complex.ofRealCLM ∘ φ) x _ = _
  rw [(Complex.ofRealCLM.hasFDerivAt.comp x
    (φ.contDiff.differentiable (by simp) x).hasFDerivAt).fderiv,
    ContinuousLinearMap.comp_apply]
  congr 1

/-- Project-local identification of first distributional derivatives uses local integrability. -/
theorem ofFun_coordDeriv {E : TopologicalSpace.Opens Space3} {u : Space3 → ℂ}
    {p : Fin 3 → Space3 → ℂ} (hu : LocallyIntegrableOn u E volume)
    (hp : ∀ i, LocallyIntegrableOn (p i) E volume) (hd : WeakGradient E u p) (i : Fin 3) :
    Distribution.lineDerivCLM (EuclideanSpace.basisFun (Fin 3) ℝ i)
      (Distribution.ofFun E u volume ⊤) = Distribution.ofFun E (p i) volume ⊤ := by
  ext φ
  rw [Distribution.lineDerivCLM_apply, Distribution.ofFun_apply hu,
    Distribution.ofFun_apply (hp i)]
  have h := (hd i (realTest φ)).symm
  simp only [coordDeriv_realTest] at h
  simpa only [realTest, TestFunction.postcompCLM_apply, Function.comp_apply,
    Complex.ofRealCLM_apply, Complex.star_def, Complex.conj_ofReal, Complex.real_smul,
    mul_comm] using h

/-- Project-local tests supported in E identify set and whole-space residual integrals. -/
theorem residual_eq_integral {E : TopologicalSpace.Opens Space3} (k : ℝ)
    (u : Space3 → ℂ) (p : Fin 3 → Space3 → ℂ) (φ : 𝓓(E, ℂ)) :
    residual E k u p φ = ∫ x, density k u p φ x := by
  apply setIntegral_eq_integral_of_forall_compl_eq_zero
  intro x hx
  have hz : φ x = 0 := φ.zero_on_compl hx
  have hd (i : Fin 3) : coordDeriv i φ x = 0 :=
    image_eq_zero_of_notMem_tsupport fun ht =>
      hx (φ.tsupport_subset ((tsupport_fderiv_apply_subset ℝ _ ) ht))
  simp only [density, hz, hd, star_zero, mul_zero, Finset.sum_const_zero, sub_self]

/-- Project-local Helmholtz operator on top-order distributions; differentiation is nondegenerate. -/
def helmholtz (E : TopologicalSpace.Opens Space3) (k : ℝ) (u : Space3 → ℂ) : 𝓓'(E, ℂ) :=
  (∑ i : Fin 3, Distribution.lineDerivCLM (EuclideanSpace.basisFun (Fin 3) ℝ i)
    (Distribution.lineDerivCLM (EuclideanSpace.basisFun (Fin 3) ℝ i)
      (Distribution.ofFun E u volume ⊤) : 𝓓'(E, ℂ))) +
    (k^2) • Distribution.ofFun E u volume ⊤

/-- Project-local conversion of actual zero energy residuals to the distributional Helmholtz PDE. -/
theorem helmholtz_eq_zero {E : TopologicalSpace.Opens Space3} {k : ℝ}
    {u : Space3 → ℂ} {p : Fin 3 → Space3 → ℂ}
    (hu : LocallyIntegrableOn u E volume) (hp : ∀ i, LocallyIntegrableOn (p i) E volume)
    (hd : WeakGradient E u p) (hzero : ∀ φ : 𝓓(E, ℂ), residual E k u p φ = 0) :
    helmholtz E k u = 0 := by
  ext φ
  have hr := hzero (realTest φ)
  rw [residual_eq_integral] at hr
  have hg (i : Fin 3) := deriv_pair_integrable (hp i) (realTest φ) i
  have hm := (test_pair_integrable hu (realTest φ)).const_mul ((k : ℂ)^2)
  unfold density at hr
  simp only [mul_assoc] at hr
  rw [integral_sub (integrable_finsetSum _ (fun i _ => hg i)) hm,
    integral_finsetSum _ (fun i _ => hg i), integral_const_mul] at hr
  simp only [helmholtz, add_apply, sum_apply, smul_apply,
    ofFun_coordDeriv hu hp hd, Distribution.lineDerivCLM_apply,
    Distribution.ofFun_apply hu, Distribution.ofFun_apply (hp _)]
  simp only [coordDeriv_realTest] at hr
  simp only [realTest, TestFunction.postcompCLM_apply,
    Function.comp_apply, Complex.ofRealCLM_apply, Complex.star_def, Complex.conj_ofReal] at hr
  simp only [Complex.real_smul, Complex.ofReal_pow, mul_comm, Finset.sum_neg_distrib]
  rw [sub_eq_zero] at hr
  rw [hr, neg_add_cancel]
  rfl

/-! ## Project-local Mathlib supplement — Conditional weak converse -/

/-- Project-local open exterior used by the compact-test and distribution spaces. -/
def exterior (D : Set Space3) : TopologicalSpace.Opens Space3 :=
  ⟨(closure D)ᶜ, isClosed_closure.isOpen_compl⟩

/-- Project-local nesting allows contact and reverses the inclusion of exteriors. -/
theorem exterior_antitone {inner outer : Set Space3} (h : inner ⊆ outer) :
    (exterior outer : Set Space3) ⊆ exterior inner :=
  compl_subset_compl.mpr (closure_mono h)

/-- Project-local outer zero extension is continuous, so its value needs no integrability input. -/
theorem outerValue_continuous {outer : Set Space3} {k : ℝ} {d : UnitSphere3}
    {v sv : Space3 → ℂ} {a : UnitSphere3 → ℂ} (hOuter : IsOpen outer)
    (hv : SoundSoftPlaneWaveField k d outer v sv a) :
    Continuous (((closure outer)ᶜ).indicator v) := by
  classical
  rw [← piecewise_eq_indicator]
  apply continuous_piecewise
  · intro x hx
    rw [frontier_compl] at hx
    exact hv.zeroBoundary (frontier_closure_subset hx)
  · exact hv.continuousUpTo.mono
      (closure_minimal (compl_subset_compl.mpr subset_closure) hOuter.isClosed_compl)
  · exact continuousOn_const

/-- Project-local analytic input: surface realization, actual normal trace, local integrability,
and the exterior Green formula. The independent first-derivative bridge is not included here.
The supplied measure σ must be realized as physical surface measure to interpret the flux physically. -/
structure OuterGreenData (E : TopologicalSpace.Opens Space3) (outer : Set Space3)
    (k : ℝ) (v : Space3 → ℂ) (σ : Measure Space3) (ν : Space3 → Space3)
    (g : Space3 → ℂ) : Prop where
  normalFlux : NormalFlux E outer v σ ν g
  gradient_local : ∀ i, LocallyIntegrableOn
    (((closure outer)ᶜ).indicator (coordDeriv i v)) E volume
  green : ∀ φ : 𝓓(E, ℂ), residual E k (((closure outer)ᶜ).indicator v)
    (fun i => ((closure outer)ᶜ).indicator (coordDeriv i v)) φ = -flux outer σ g φ

/-- Project-local conditional converse proves the actual energy cancellation, distributional
Helmholtz equation and scattered far field. It does not assert a Sobolev boundary trace
or identify a physical inner solution. -/
theorem conditional_converse {inner outer : Set Space3} {k R : ℝ} {d : UnitSphere3}
    {v sv g : Space3 → ℂ} {ν : Space3 → Space3} {a : UnitSphere3 → ℂ}
    {σ : Measure Space3} (hOuter : IsOpen outer) (hNested : inner ⊆ outer)
    (Z : ShellEnergyData (obstacleShell inner outer))
    (hZ : Core k (obstacleShell inner outer) Z)
    (hGreen : OuterGreenData (exterior inner) outer k v σ ν g)
    (hExtension : WeakGradient (exterior inner) (((closure outer)ᶜ).indicator v)
      (fun i => ((closure outer)ᶜ).indicator (coordDeriv i v)))
    (hMatch : ∀ φ : 𝓓(exterior inner, ℂ), interface k Z φ = flux outer σ g φ)
    (hv : SoundSoftPlaneWaveField k d outer v sv a)
    (hR : 0 ≤ R) (hTail : {x : Space3 | R < ‖x‖} ⊆ (closure outer)ᶜ) :
    let u := glued (closure outer)ᶜ v Z
    let p := gluedGradient (closure outer)ᶜ v Z
    (exterior outer : Set Space3) ⊆ exterior inner ∧
    LocallyIntegrableOn u (exterior inner) volume ∧
    (∀ i, LocallyIntegrableOn (p i) (exterior inner) volume) ∧
    WeakGradient (exterior inner) u p ∧
    (∀ φ : 𝓓(exterior inner, ℂ), residual (exterior inner) k u p φ = 0) ∧
    helmholtz (exterior inner) k u = 0 ∧
    HasPhysicalFarField k (u - planeWave k d) a := by
  dsimp only
  have hΩ := (isOpen_obstacleShell (inner := inner) hOuter).measurableSet
  have hvloc := ((outerValue_continuous hOuter hv).locallyIntegrable (μ := volume)).locallyIntegrableOn
    (exterior inner : Set Space3)
  have hu : LocallyIntegrableOn (glued (closure outer)ᶜ v Z) (exterior inner) volume :=
    hvloc.add ((indicator_locallyIntegrable hΩ Z.1).locallyIntegrableOn _)
  have hp (i : Fin 3) : LocallyIntegrableOn (gluedGradient (closure outer)ᶜ v Z i)
      (exterior inner) volume :=
    (hGreen.gradient_local i).add
      ((indicator_locallyIntegrable hΩ (Z.2 i)).locallyIntegrableOn _)
  have hd := glued_hasWeakGradient hΩ hZ.graph hvloc
    hGreen.gradient_local hExtension
  have hr := cancellation hΩ (show obstacleShell inner outer ⊆ exterior inner from fun _ hx => hx.2)
    k Z v σ g hvloc hGreen.gradient_local hGreen.green hMatch
  exact ⟨exterior_antitone hNested, hu, hp, hd, hr, helmholtz_eq_zero hu hp hd hr,
    glued_farField Z hR hTail hv⟩

/-- Project-local continuous representatives agree pointwise outside the outer obstacle;
this is the extra step required before transferring a.e. regularity to far fields. -/
theorem continuous_rep_eq_outer {inner outer : Set Space3} {v u sv : Space3 → ℂ}
    {k : ℝ} {d : UnitSphere3} {a : UnitSphere3 → ℂ}
    (Z : ShellEnergyData (obstacleShell inner outer))
    (hv : SoundSoftPlaneWaveField k d outer v sv a)
    (hu : ContinuousOn u (closure outer)ᶜ)
    (he : u =ᵐ[volume.restrict (closure outer)ᶜ] glued (closure outer)ᶜ v Z) :
    EqOn u v (closure outer)ᶜ := by
  apply Measure.eqOn_open_of_ae_eq (μ := volume) _ isClosed_closure.isOpen_compl hu
    (hv.continuousUpTo.mono (compl_subset_compl.mpr subset_closure))
  filter_upwards [he, self_mem_ae_restrict isClosed_closure.isOpen_compl.measurableSet]
    with x hx hm
  exact hx.trans (glued_eq_outer v Z hm)

/-- Project-local far-field transfer for a continuous exterior representative obtained a.e. -/
theorem continuous_rep_farField {inner outer : Set Space3} {v u sv : Space3 → ℂ}
    {k R : ℝ} {d : UnitSphere3} {a : UnitSphere3 → ℂ}
    (Z : ShellEnergyData (obstacleShell inner outer))
    (hv : SoundSoftPlaneWaveField k d outer v sv a)
    (hu : ContinuousOn u (closure outer)ᶜ)
    (he : u =ᵐ[volume.restrict (closure outer)ᶜ] glued (closure outer)ᶜ v Z)
    (hR : 0 ≤ R) (ht : {x : Space3 | R < ‖x‖} ⊆ (closure outer)ᶜ) :
    HasPhysicalFarField k (u - planeWave k d) a := by
  have hEq := continuous_rep_eq_outer Z hv hu he
  apply (show HasFarField _ _ _ _ _ from hv.farField).congr_field
  have hr : ∀ᶠ p : ℝ × UnitSphere3 in atTop ×ˢ (⊤ : Filter UnitSphere3), R < p.1 :=
    tendsto_fst.eventually (eventually_gt_atTop R)
  filter_upwards [hr] with p hp
  have hx : p.1 • (p.2 : Space3) ∈ (closure outer)ᶜ := ht (by
    simpa only [mem_ofPred_eq, norm_radialPoint p.1 (hR.trans hp.le) p.2] using hp)
  simp only [Pi.sub_apply, hEq hx, hv.decomposition hx, Pi.add_apply, add_sub_cancel_left]

end InverseScattering.WeakShellGluing
