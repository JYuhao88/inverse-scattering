module

public import InverseScattering.LayerCapacity
public import InverseScattering.QuarticMeridianLayer
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity

/-! # The physical real-wall consequence of the quartic layer obstruction -/

public noncomputable section

open Filter MeasureTheory Set Topology
open scoped InnerProductSpace

set_option autoImplicit false

namespace InverseScattering

/-- The real chart on the positive-radius side of the quartic meridian. -/
@[expose] def quarticRealWallPoint (x : ℝ) : Space3 :=
  !₂[Real.sqrt (1 - x ^ 2 - x ^ 4), 0, x]

/-- The physical unit direction along the positive vertical axis. -/
@[expose] def quarticAxialDirection : UnitSphere3 :=
  ⟨EuclideanSpace.single 2 1, by simp⟩

/-- The real meridian chart and its holomorphic extension agree where the
quartic has positive squared radius. -/
theorem quarticMeridianChart_ofReal {x : ℝ} (hx : 0 < 1 - x ^ 2 - x ^ 4)
    (i : Fin 3) : quarticMeridianChart i (x : ℂ) = (quarticRealWallPoint x i : ℂ) := by
  have hrad : quarticMeridianRadius (x : ℂ) =
      (Real.sqrt (1 - x ^ 2 - x ^ 4) : ℂ) := by
    have hsq : (1 : ℂ) - (x : ℂ) ^ 2 - (x : ℂ) ^ 4 =
        (Real.sqrt (1 - x ^ 2 - x ^ 4) : ℂ) ^ 2 := by
      exact_mod_cast (Real.sq_sqrt hx.le).symm
    rw [quarticMeridianRadius, hsq, one_div, Complex.sq_cpow_two_inv]
    simpa only [Complex.ofReal_re] using Real.sqrt_pos.2 hx
  fin_cases i <;> simp [quarticMeridianChart, quarticRealWallPoint, hrad]

/-- On the physical chart, the bilinear squared distance is the square of
the ordinary positive Euclidean distance. -/
theorem squaredDistanceAlong_quartic_ofReal {A : Type*} (source : A → Space3)
    {x : ℝ} (hx : 0 < 1 - x ^ 2 - x ^ 4) (a : A) :
    squaredDistanceAlong quarticMeridianChart (fun b j => source b j) ((x : ℂ), a) =
      (dist (quarticRealWallPoint x) (source a) : ℂ) ^ 2 := by
  unfold squaredDistanceAlong
  simp_rw [quarticMeridianChart_ofReal hx, ← Complex.ofReal_sub, ← Complex.ofReal_pow,
    ← Complex.ofReal_sum]
  congr 1
  rw [dist_eq_norm, EuclideanSpace.real_norm_sq_eq]
  rfl

/-- The real restriction of the continued layer kernel is exactly the
physical Green kernel, with the \(4\pi\) factor in the density. -/
theorem quartic_real_kernel_mul_eq_acousticGreen
    (k : ℝ) {x : ℝ} (hx : 0 < 1 - x ^ 2 - x ^ 4)
    {A : Type*} (source : A → Space3) (a : A)
    (ha : quarticRealWallPoint x ≠ source a) (g : ℂ) :
    outgoingKernelOfSquaredDistance k
        (squaredDistanceAlong quarticMeridianChart (fun b j => source b j) ((x : ℂ), a)) *
        (g / (4 * (Real.pi : ℂ))) =
      acousticGreen k (quarticRealWallPoint x) (source a) * g := by
  have hdist : 0 < dist (quarticRealWallPoint x) (source a) := dist_pos.mpr ha
  rw [squaredDistanceAlong_quartic_ofReal source hx,
    outgoingKernelOfSquaredDistance_real_sq k hdist, acousticGreen]
  push_cast
  field_simp [Complex.ofReal_ne_zero.mpr hdist.ne', Complex.ofReal_ne_zero.mpr Real.pi_ne_zero]

/-- Positive axial incidence restricts to the complex exponential at the
height of the real meridian point. -/
theorem planeWave_quarticRealWallPoint (k x : ℝ) :
    planeWave k quarticAxialDirection (quarticRealWallPoint x) =
      Complex.exp ((k : ℂ) * (x : ℂ) * Complex.I) := by
  simp only [planeWave, quarticAxialDirection, EuclideanSpace.inner_single_left, map_one, one_mul]
  change Complex.exp (((k * x : ℝ) : ℂ) * Complex.I) = _
  push_cast
  rfl

private theorem eventually_quartic_real_radius_pos :
    ∀ᶠ x in 𝓝[>] (0 : ℝ), 0 < 1 - x ^ 2 - x ^ 4 := by
  have hOpen : IsOpen {x : ℝ | 0 < 1 - x ^ 2 - x ^ 4} :=
    isOpen_lt continuous_const (by fun_prop)
  have hzero : (0 : ℝ) ∈ {x : ℝ | 0 < 1 - x ^ 2 - x ^ 4} := by norm_num
  exact (hOpen.eventually_mem hzero).filter_mono nhdsWithin_le_nhds

/-- A continuous compact-source physical inner Green layer satisfying the
quartic support test cannot have the same far field as the outer field.
The outer frontier hypothesis specifies an actual quartic wall patch and
strict enclosure makes every point on that patch an inner exterior point. -/
theorem quartic_axial_farField_ne_of_physical_layer
    {A : Type*} [TopologicalSpace A] [CompactSpace A] [MeasurableSpace A]
    [OpensMeasurableSpace A] (μ : Measure A) [IsFiniteMeasure μ]
    {k R : ℝ} {Di Do : Set Space3} {u v si so : Space3 → ℂ} {ai ao : UnitSphere3 → ℂ}
    (hk : 0 < k) (hR : 0 ≤ R) (hOpen : IsOpen Do) (hNest : closure Di ⊆ Do)
    (hConn : IsPreconnected (closure Do)ᶜ) (hTail : {x | R < ‖x‖} ⊆ (closure Do)ᶜ)
    (hAccessible : frontier Do ⊆ closure (closure Do)ᶜ)
    (hu : SoundSoftPlaneWaveField k quarticAxialDirection Di u si ai)
    (hv : SoundSoftPlaneWaveField k quarticAxialDirection Do v so ao)
    {source : A → Space3} (hsource : Continuous source)
    (hsourceIn : ∀ a, source a ∈ closure Di) {g : A → ℂ} (hg : Continuous g)
    (hbox : ∀ a j, |source a j| ≤ 1) (hstart : ∀ a, source a 0 < 1)
    (hsupport : ∀ a, source a 0 ≤ 3 / 5 ∨ source a 2 ≤ 0 ∨
      source a 0 + 2 * source a 2 ≤ 1)
    (hPatch : ∀ᶠ x in 𝓝[>] (0 : ℝ), quarticRealWallPoint x ∈ frontier Do)
    (hRep : ∀ x ∈ (closure Di)ᶜ,
      si x = -(∫ a, acousticGreen k x (source a) * g a ∂μ)) : ai ≠ ao := by
  intro hEq
  subst ao
  have hWall := outer_zeroBoundary_of_same_farField hk hR hOpen (subset_closure.trans hNest)
    hConn hTail hAccessible hu hv
  have hcoord (j : Fin 3) : Continuous (fun a => source a j) := by fun_prop
  have hLayer := quartic_axial_layer_eventually_ne_on_real_wall μ hk.le
      (hg.div_const (4 * (Real.pi : ℂ))) hcoord hbox hstart hsupport
  have hFalse : ∀ᶠ _x : ℝ in 𝓝[>] (0 : ℝ), False := by
    filter_upwards [hLayer, hPatch, eventually_quartic_real_radius_pos] with x hNe hxWall hxRad
    have hxExt := outer_frontier_subset_inner_exterior hOpen hNest hxWall
    have hZero : u (quarticRealWallPoint x) = 0 := hWall hxWall
    have hDec : u (quarticRealWallPoint x) =
        planeWave k quarticAxialDirection (quarticRealWallPoint x) + si (quarticRealWallPoint x) :=
      hu.decomposition hxExt
    have hRealEq : (∫ a, acousticGreen k (quarticRealWallPoint x) (source a) * g a ∂μ) =
        planeWave k quarticAxialDirection (quarticRealWallPoint x) := by
      rw [hZero, hRep _ hxExt, ← sub_eq_add_neg] at hDec
      exact (sub_eq_zero.mp hDec.symm).symm
    apply hNe
    calc
      _ = ∫ a, acousticGreen k (quarticRealWallPoint x) (source a) * g a ∂μ := by
        apply integral_congr_ae
        filter_upwards with a
        exact quartic_real_kernel_mul_eq_acousticGreen k hxRad source a
          (fun h => hxExt (h ▸ hsourceIn a)) (g a)
      _ = _ := hRealEq.trans (planeWave_quarticRealWallPoint k x)
  exact hFalse.exists.elim (fun _ h => h)

/-- The quartic reference is the real sublevel of \(\|p\|^2+p_2^4\). -/
@[expose] def quarticReferenceLevel (p : Space3) : ℝ := ‖p‖ ^ 2 + (p 2) ^ 4

@[expose] def quarticReferenceObstacle : Set Space3 := {p | quarticReferenceLevel p < 1}

private theorem continuous_quarticReferenceLevel : Continuous quarticReferenceLevel := by
  unfold quarticReferenceLevel
  fun_prop

theorem isOpen_quarticReferenceObstacle : IsOpen quarticReferenceObstacle :=
  isOpen_lt continuous_quarticReferenceLevel continuous_const

private theorem quarticReferenceLevel_smul (s : ℝ) (p : Space3) :
    quarticReferenceLevel (s • p) = s ^ 2 * ‖p‖ ^ 2 + s ^ 4 * (p 2) ^ 4 := by
  simp [quarticReferenceLevel, norm_smul, Real.norm_eq_abs, mul_pow]

private theorem quarticReferenceLevel_ne_zero_point {p : Space3}
    (hp : quarticReferenceLevel p = 1) : p ≠ 0 := by
  intro hp0
  simp [hp0, quarticReferenceLevel] at hp

private theorem tendsto_quartic_smul_ray (p : Space3) (ε : ℝ) :
    Tendsto (fun t : ℝ => (1 + ε * t) • p) (𝓝[>] 0) (𝓝 p) := by
  have h : Continuous (fun t : ℝ => (1 + ε * t) • p) := by fun_prop
  have h' : Tendsto (fun t : ℝ => (1 + ε * t) • p) (𝓝 (0 : ℝ))
      (𝓝 ((1 + ε * 0) • p)) := h.continuousAt
  simpa only [mul_zero, add_zero, one_smul] using
    h'.mono_left (nhdsWithin_le_nhds (s := Ioi (0 : ℝ)))

theorem quarticReference_frontier_eq :
    frontier quarticReferenceObstacle = {p | quarticReferenceLevel p = 1} := by
  apply le_antisymm
  · exact frontier_lt_subset_eq continuous_quarticReferenceLevel continuous_const
  · intro p hp
    change quarticReferenceLevel p = 1 at hp
    rw [isOpen_quarticReferenceObstacle.frontier_eq]
    refine ⟨?_, by simp [quarticReferenceObstacle, hp]⟩
    refine mem_closure_of_tendsto (tendsto_quartic_smul_ray p (-1)) ?_
    have hNear : ∀ᶠ t in 𝓝 (0 : ℝ), t < 1 := Iio_mem_nhds (by norm_num)
    have hlt : ∀ᶠ t in 𝓝[>] (0 : ℝ), t < 1 := hNear.filter_mono nhdsWithin_le_nhds
    filter_upwards [self_mem_nhdsWithin, hlt] with t ht hlt
    change 0 < t at ht
    have h₀ : 0 ≤ 1 + (-1 : ℝ) * t := by linarith
    have h₁ : 1 + (-1 : ℝ) * t < 1 := by linarith
    have h₂ : (1 + (-1 : ℝ) * t) ^ 2 < 1 := by
      simpa using pow_lt_pow_left₀ h₁ h₀ (by decide : 2 ≠ 0)
    have h₄ : (1 + (-1 : ℝ) * t) ^ 4 ≤ 1 := by
      simpa using pow_le_pow_left₀ h₀ h₁.le 4
    have hn : 0 < ‖p‖ ^ 2 := pow_pos (norm_pos_iff.mpr (quarticReferenceLevel_ne_zero_point hp)) _
    change quarticReferenceLevel ((1 + (-1 : ℝ) * t) • p) < 1
    rw [quarticReferenceLevel_smul]
    calc
      _ < ‖p‖ ^ 2 + (p 2) ^ 4 := by
        simpa only [one_mul] using
          add_lt_add_of_lt_of_le (mul_lt_mul_of_pos_right h₂ hn)
            (mul_le_mul_of_nonneg_right h₄ (by positivity : 0 ≤ (p 2) ^ 4))
      _ = 1 := hp

theorem quarticRealWallPoint_mem_quarticReference_frontier {x : ℝ}
    (hx : 0 < 1 - x ^ 2 - x ^ 4) :
    quarticRealWallPoint x ∈ frontier quarticReferenceObstacle := by
  rw [quarticReference_frontier_eq]
  change quarticReferenceLevel (quarticRealWallPoint x) = 1
  rw [quarticReferenceLevel, EuclideanSpace.real_norm_sq_eq, Fin.sum_univ_three]
  change (Real.sqrt (1 - x ^ 2 - x ^ 4)) ^ 2 + 0 ^ 2 + x ^ 2 + x ^ 4 = 1
  rw [Real.sq_sqrt hx.le]
  ring

private theorem closure_quarticReferenceSubset_level :
    closure quarticReferenceObstacle ⊆ {p | quarticReferenceLevel p ≤ 1} :=
  closure_lt_subset_le continuous_quarticReferenceLevel continuous_const

theorem quarticReference_tail : {p : Space3 | 1 < ‖p‖} ⊆ (closure quarticReferenceObstacle)ᶜ := by
  intro p hp hpClose
  have h := closure_quarticReferenceSubset_level hpClose
  change quarticReferenceLevel p ≤ 1 at h
  change 1 < ‖p‖ at hp
  have hn : (1 : ℝ) < ‖p‖ ^ 2 := by
    simpa using pow_lt_pow_left₀ hp zero_le_one (by decide : 2 ≠ 0)
  exact (not_lt_of_ge h) (hn.trans_le (le_add_of_nonneg_right (by positivity)))

theorem quarticReference_frontier_accessible :
    frontier quarticReferenceObstacle ⊆ closure (closure quarticReferenceObstacle)ᶜ := by
  intro p hp
  rw [quarticReference_frontier_eq] at hp
  change quarticReferenceLevel p = 1 at hp
  refine mem_closure_of_tendsto (tendsto_quartic_smul_ray p 1) ?_
  filter_upwards [self_mem_nhdsWithin] with t ht
  change 0 < t at ht
  have h₁ : 1 < 1 + (1 : ℝ) * t := by linarith
  have h₂ : 1 < (1 + (1 : ℝ) * t) ^ 2 := by
    simpa using pow_lt_pow_left₀ h₁ zero_le_one (by decide : 2 ≠ 0)
  have h₄ : 1 ≤ (1 + (1 : ℝ) * t) ^ 4 := one_le_pow₀ h₁.le
  have hn : 0 < ‖p‖ ^ 2 := pow_pos (norm_pos_iff.mpr (quarticReferenceLevel_ne_zero_point hp)) _
  intro hClose
  have hLe := closure_quarticReferenceSubset_level hClose
  change quarticReferenceLevel ((1 + (1 : ℝ) * t) • p) ≤ 1 at hLe
  apply (not_lt_of_ge hLe)
  change 1 < quarticReferenceLevel ((1 + (1 : ℝ) * t) • p)
  rw [quarticReferenceLevel_smul]
  calc
    1 = ‖p‖ ^ 2 + (p 2) ^ 4 := hp.symm
    _ < _ := by
      simpa only [one_mul] using
        add_lt_add_of_lt_of_le (mul_lt_mul_of_pos_right h₂ hn)
          (mul_le_mul_of_nonneg_right h₄ (by positivity : 0 ≤ (p 2) ^ 4))

/-- Equality of the actual far fields forces at least one inner source to
meet all three quartic support tests. The classical Green representation
for the physical scattered field is an explicit hypothesis. -/
theorem exists_quartic_source_of_same_physical_farField
    {A : Type*} [TopologicalSpace A] [CompactSpace A] [MeasurableSpace A]
    [OpensMeasurableSpace A] (μ : Measure A) [IsFiniteMeasure μ]
    {k : ℝ} {Di : Set Space3} {u v si so : Space3 → ℂ} {a : UnitSphere3 → ℂ}
    (hk : 0 < k) (hNest : closure Di ⊆ quarticReferenceObstacle)
    (hConn : IsPreconnected (closure quarticReferenceObstacle)ᶜ)
    (hu : SoundSoftPlaneWaveField k quarticAxialDirection Di u si a)
    (hv : SoundSoftPlaneWaveField k quarticAxialDirection quarticReferenceObstacle v so a)
    {source : A → Space3} (hsource : Continuous source)
    (hsourceIn : ∀ b, source b ∈ closure Di) {g : A → ℂ} (hg : Continuous g)
    (hRep : ∀ x ∈ (closure Di)ᶜ,
      si x = -(∫ b, acousticGreen k x (source b) * g b ∂μ)) :
    ∃ b, 3 / 5 < source b 0 ∧ 0 < source b 2 ∧ 1 < source b 0 + 2 * source b 2 := by
  by_contra! hNo
  have hnorm (b : A) : ‖source b‖ < 1 := by
    have h := hNest (hsourceIn b)
    change ‖source b‖ ^ 2 + (source b 2) ^ 4 < 1 at h
    apply (sq_lt_sq₀ (norm_nonneg _) zero_le_one).mp
    simpa only [one_pow] using
      (lt_of_le_of_lt (le_add_of_nonneg_right (by positivity : 0 ≤ (source b 2) ^ 4)) h)
  have hbox (b : A) (j : Fin 3) : |source b j| ≤ 1 :=
    ((Real.norm_eq_abs _ ▸ PiLp.norm_apply_le (source b) j).trans_lt (hnorm b)).le
  have hstart (b : A) : source b 0 < 1 :=
    ((le_abs_self _).trans_lt ((Real.norm_eq_abs _ ▸
      PiLp.norm_apply_le (source b) 0).trans_lt (hnorm b)))
  have hsupport (b : A) : source b 0 ≤ 3 / 5 ∨ source b 2 ≤ 0 ∨
      source b 0 + 2 * source b 2 ≤ 1 := by
    by_cases h₁ : source b 0 ≤ 3 / 5
    · exact Or.inl h₁
    by_cases h₂ : source b 2 ≤ 0
    · exact Or.inr (Or.inl h₂)
    exact Or.inr (Or.inr (hNo b (lt_of_not_ge h₁) (lt_of_not_ge h₂)))
  exact quartic_axial_farField_ne_of_physical_layer μ hk zero_le_one
    isOpen_quarticReferenceObstacle hNest hConn quarticReference_tail
    quarticReference_frontier_accessible hu hv hsource hsourceIn hg hbox hstart hsupport
    (eventually_quartic_real_radius_pos.mono fun _ hx => quarticRealWallPoint_mem_quarticReference_frontier hx)
    hRep rfl

end InverseScattering
