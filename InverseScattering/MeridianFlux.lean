module

public import Mathlib.MeasureTheory.Integral.DivergenceTheorem
public import Mathlib.Analysis.Calculus.FDeriv.Congr
import Mathlib.Analysis.Calculus.FDeriv.Mul
import Mathlib.Tactic.Ring

/-! # Conservation of the cross-sectional flux in a bounded meridian shell -/

public section

open Set MeasureTheory Topology Filter

set_option autoImplicit false

namespace InverseScattering

/-- A field with zero value and zero derivative from within the boundary
extends by zero with the same interior derivative. Values on the other side
of the original representative play no role. -/
theorem hasFDerivAt_indicator_of_zero_boundary_jet
    {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F]
    {s : Set E} (hs : IsOpen s) {f : E → F} {df : E → E →L[ℝ] F}
    (hD : ∀ x ∈ s, HasFDerivAt f (df x) x)
    (hJ : ∀ x ∈ frontier s, f x = 0 ∧ HasFDerivWithinAt f (0 : E →L[ℝ] F) s x) (x : E) :
    HasFDerivAt (s.indicator f) (s.indicator df x) x := by
  classical
  by_cases hx : x ∈ s
  · rw [indicator_of_mem hx]
    exact (hD x hx).congr_of_eventuallyEq ((hs.eventually_mem hx).mono
      fun y hy => indicator_of_mem hy f)
  rw [indicator_of_notMem hx]
  by_cases hcl : x ∈ closure s
  · have hfr : x ∈ frontier s := hs.frontier_eq.symm ▸ ⟨hcl, hx⟩
    obtain ⟨hval, hd⟩ := hJ x hfr
    have hIn : HasFDerivWithinAt (s.indicator f) (0 : E →L[ℝ] F) s x := hd.congr
      (fun _ hy => indicator_of_mem hy f) (by rw [indicator_of_notMem hx, hval])
    have hOut : HasFDerivWithinAt (s.indicator f) (0 : E →L[ℝ] F) sᶜ x :=
      (hasFDerivWithinAt_const (0 : F) x sᶜ).congr
        (fun _ hy => indicator_of_notMem hy f) (indicator_of_notMem hx f)
    simpa only [union_compl_self, hasFDerivWithinAt_univ] using hIn.union hOut
  · exact (hasFDerivAt_const (0 : F) x).congr_of_eventuallyEq
      ((isClosed_closure.isOpen_compl.eventually_mem hcl).mono
        fun _ hy => indicator_of_notMem (fun h => hy (subset_closure h)) f)

/-- On a Dirichlet arc two field gradients are multiples of the same normal
covector. The Wronskian and its entire first derivative then vanish there,
including when either scalar normal derivative is zero. -/
theorem zero_boundary_jet_of_normal_gradients
    {s : Set (ℝ × ℝ)} {p e : ℝ × ℝ} {u v ue ve : ℝ × ℝ → ℝ}
    {n duₑ dvₑ : ℝ × ℝ →L[ℝ] ℝ} {a b : ℝ}
    (hu : HasFDerivWithinAt u (a • n) s p) (hv : HasFDerivWithinAt v (b • n) s p)
    (hue : HasFDerivWithinAt ue duₑ s p) (hve : HasFDerivWithinAt ve dvₑ s p)
    (hu0 : u p = 0) (hv0 : v p = 0) (hu1 : ue p = a * n e) (hv1 : ve p = b * n e) :
    let J := fun x : ℝ × ℝ => x.1 * (u x * ve x - v x * ue x)
    J p = 0 ∧ HasFDerivWithinAt J (0 : ℝ × ℝ →L[ℝ] ℝ) s p := by
  dsimp only
  have hW := (hu.mul hve).sub (hv.mul hue)
  have hJ := (ContinuousLinearMap.fst ℝ ℝ ℝ).hasFDerivAt.hasFDerivWithinAt.mul hW
  refine ⟨by simp [hu0, hv0], hJ.congr_fderiv ?_⟩
  apply DFunLike.ext
  intro y
  simp only [add_apply, sub_apply,
    smul_apply, zero_apply, Pi.mul_apply, Pi.sub_apply,
    smul_eq_mul, hu0, hv0, hu1, hv1]
  ring

/-- In meridian coordinates (radius,height), divergence-free flux with
zero radial flux on the axis and zero exterior extension has zero total
axial flux across *every* horizontal cut. The open domain need not be a
radial graph or admit separated angular modes. -/
theorem integral_axial_flux_eq_zero
    {s : Set (ℝ × ℝ)} (hs : IsOpen s) {L T z : ℝ} (hL : 0 ≤ L) (hz : z ≤ T)
    (hBound : ∀ p ∈ s, p.1 < L ∧ p.2 < T)
    {A B : ℝ × ℝ → ℝ} {dA dB : ℝ × ℝ → (ℝ × ℝ →L[ℝ] ℝ)}
    (hA : ∀ p ∈ s, HasFDerivAt A (dA p) p)
    (hB : ∀ p ∈ s, HasFDerivAt B (dB p) p)
    (hJA : ∀ p ∈ frontier s, A p = 0 ∧ HasFDerivWithinAt A (0 : ℝ × ℝ →L[ℝ] ℝ) s p)
    (hJB : ∀ p ∈ frontier s, B p = 0 ∧ HasFDerivWithinAt B (0 : ℝ × ℝ →L[ℝ] ℝ) s p)
    (hDiv : ∀ p ∈ s, 0 ≤ p.1 → dA p (1, 0) + dB p (0, 1) = 0)
    (hAxis : ∀ t : ℝ, A (0,t) = 0) :
    (∫ r in 0..L, s.indicator B (r,z)) = 0 := by
  classical
  have hDa := hasFDerivAt_indicator_of_zero_boundary_jet hs hA hJA
  have hDb := hasFDerivAt_indicator_of_zero_boundary_jet hs hB hJB
  have hZero : EqOn (fun p => s.indicator dA p (1, 0) + s.indicator dB p (0, 1)) 0
      (Icc (0, z) (L, T)) := by
    intro p hp
    by_cases hps : p ∈ s
    · simpa only [indicator_of_mem hps, Pi.zero_apply] using hDiv p hps hp.1.1
    · simp only [indicator_of_notMem hps, zero_apply, add_zero, Pi.zero_apply]
  have hInt : IntegrableOn (fun p => s.indicator dA p (1, 0) + s.indicator dB p (0, 1))
      (Icc (0, z) (L, T)) :=
    (integrableOn_congr_fun hZero measurableSet_Icc).mpr integrableOn_zero
  have hrect := integral_divergence_prod_Icc_of_hasFDerivAt_of_le
    (s.indicator A) (s.indicator B) (s.indicator dA) (s.indicator dB) (0,z) (L,T)
    ⟨hL, hz⟩ (fun p _ => (hDa p).continuousAt.continuousWithinAt)
    (fun p _ => (hDb p).continuousAt.continuousWithinAt)
    (fun p _ => hDa p) (fun p _ => hDb p) hInt
  have ht (r : ℝ) : s.indicator B (r,T) = 0 :=
    indicator_of_notMem (fun h => (lt_irrefl T) (hBound _ h).2) _
  have hr (t : ℝ) : s.indicator A (L,t) = 0 :=
    indicator_of_notMem (fun h => (lt_irrefl L) (hBound _ h).1) _
  have h0 (t : ℝ) : s.indicator A (0,t) = 0 := by
    by_cases hm : (0,t) ∈ s <;> simp [Set.indicator, hm, hAxis]
  rw [setIntegral_congr_fun measurableSet_Icc hZero, Pi.zero_def, MeasureTheory.integral_zero] at hrect
  simp only [ht, hr, h0, intervalIntegral.integral_zero, sub_zero, add_zero, zero_sub] at hrect
  exact neg_eq_zero.mp hrect.symm

end InverseScattering
