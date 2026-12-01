module

public import InverseScattering.AxialInteriorAnalyticBound
public import InverseScattering.HelmholtzBallMean
public import InverseScattering.HelmholtzDirectionalDerivative
public import InverseScattering.MovingBallEstimate

/-! # Real analyticity on straight lines for classical exterior Helmholtz fields -/

public noncomputable section

open Metric Set MeasureTheory
open scoped ContDiff Topology

namespace InverseScattering

/-- Uniform first-derivative estimate with a ball contained in the PDE region.
The bound comes from actual reproducing ball averages of the field. -/
theorem SolvesHelmholtzOn.directionalDeriv_le_on_ball
    {k s M : ℝ} {U : Set Space3} {u : Space3 → ℂ} {x e : Space3}
    (hu : SolvesHelmholtzOn k u U) (hk : 0 < k) (hU : IsOpen U)
    (he : ‖e‖ = 1) (hs : 0 < s) (hkWidth : k * (s / 2) ≤ Real.pi / 3)
    (hsub : ball x s ⊆ U) (hbound : ∀ y ∈ ball x s, ‖u y‖ ≤ M) :
    ‖helmholtzDirectionalDeriv e u x‖ ≤ (24 / s) * M := by
  let b := s / 2
  have hb : 0 < b := half_pos hs
  have hx : x ∈ U := hsub (mem_ball_self hs)
  have hM : 0 ≤ M := (norm_nonneg _).trans (hbound x (mem_ball_self hs))
  have hull (q : Space3) (hq : q ∈ ball x b) : closedBall q b ⊆ U := by
    intro y hy
    apply hsub
    have hdist := dist_triangle y q x
    have hy' := mem_closedBall.mp hy
    have hq' := mem_ball.mp hq
    apply mem_ball.mpr
    dsimp [b] at hq' hy'
    linarith
  have hvol : volume.real (ball x b) = volume.real (ball (0 : Space3) b) := by
    simp [measureReal_def]
  have hmean := norm_deriv_le_of_reproducing_ball_means (p := x) (b := b)
    (c := helmholtzBallCoefficient k b) hb he hM
    (hvol ▸ helmholtzBallCoefficient_ge_half_volume hk.le hkWidth)
    (fun y hy => hbound y (by rwa [show 2*b = s by dsimp [b]; ring] at hy))
    (fun q hq => ((hu.continuousOn.mono (hull q hq)).integrableOn_compact
      (isCompact_closedBall q b)).mono_set ball_subset_closedBall)
    (fun q hq => hu.integral_ball_eq_smul hk (hull q hq))
  have hd := (hasDerivAt_normalRay ((hu.contDiffAt_interior hk hU hx).differentiableAt (by simp)).hasFDerivAt
    (n := e)).deriv
  change deriv (fun t : ℝ => u (x + t • e)) 0 = _ at hd
  rw [hd] at hmean
  calc
    _ ≤ 12 * M / b := hmean
    _ = _ := by dsimp [b]; ring

/-- On any open set in three dimensions, the restriction of a classical
Helmholtz solution to a unit-speed affine line is real analytic at each
parameter whose image lies in the open set. -/
theorem SolvesHelmholtzOn.analyticAt_normalRay
    {k : ℝ} {U : Set Space3} {u : Space3 → ℂ} (hu : SolvesHelmholtzOn k u U)
    (hk : 0 < k) (hU : IsOpen U) (p e : Space3) (he : ‖e‖ = 1)
    {t : ℝ} (ht : normalRay p e t ∈ U) : AnalyticAt ℝ (u ∘ normalRay p e) t := by
  let x := normalRay p e t
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp hU x ht
  let R := min (r/2) (Real.pi / (3*k))
  have hR : 0 < R := lt_min (half_pos hr) (by positivity)
  have hRU : closedBall x R ⊆ U := (closedBall_subset_ball
    ((min_le_left _ _).trans_lt (half_lt_self hr))).trans hball
  have hBU : ball x R ⊆ U := ball_subset_closedBall.trans hRU
  obtain ⟨M, hM⟩ := (isCompact_closedBall x R).exists_bound_of_continuousOn
    (hu.continuousOn.mono hRU)
  have hM0 : 0 ≤ M := (norm_nonneg _).trans (hM x (mem_closedBall_self hR.le))
  let g (j : ℕ) := helmholtzIteratedDirectionalDeriv e j u
  have hstep (j : ℕ) (q : Space3) (s A : ℝ) (hs : 0 < s)
      (hsub : ball q s ⊆ ball x R) (hb : ∀ y ∈ ball q s, ‖g j y‖ ≤ A) :
      ‖g (j+1) q‖ ≤ (24 / s) * A := by
    have hdiam := Metric.diam_mono hsub isBounded_ball
    rw [Metric.diam_ball_eq q hs.le, Metric.diam_ball_eq x hR.le] at hdiam
    have hRk : R ≤ Real.pi / (3*k) := min_le_right _ _
    have hRk' := (le_div_iff₀ (show 0 < 3*k by positivity)).mp hRk
    have hsmall : k * (s/2) ≤ Real.pi/3 := by
      have hsR : s ≤ R := by linarith
      nlinarith only [hRk', mul_le_mul_of_nonneg_left hsR hk.le, mul_pos hk hs]
    change ‖helmholtzIteratedDirectionalDeriv e (j+1) u q‖ ≤ _
    rw [helmholtzIteratedDirectionalDeriv_succ]
    exact (hu.iteratedDirectionalDeriv hk hU e j).directionalDeriv_le_on_ball
      hk hU he hs hsmall (hsub.trans hBU) hb
  have hray {y : ℝ} (hy : y ∈ ball t (R/2)) : normalRay p e y ∈ ball x (R/2) := by
    change dist (p + y • e) (p + t • e) < R/2
    simpa [dist_eq_norm, ← sub_smul, norm_smul, he] using
      (show ‖y-t‖ < R/2 from Metric.mem_ball.mp hy)
  have halfsub : ball x (R/2) ⊆ ball x R := ball_subset_ball (half_le_self hR.le)
  have hmargin : 0 < R-R/2 := sub_pos.mpr (half_lt_self hR)
  apply analyticAt_of_iteratedDeriv_norm_le_factorial (R := R/2) (M := M)
    (B := 24 / (R-R/2) * Real.exp 1) (half_pos hR) hM0 (by positivity)
  · intro y hy
    apply (hu.contDiffAt_interior hk hU (hBU (halfsub (hray hy)))).comp y
    change ContDiffAt ℝ ∞ (fun j : ℝ => p + j • e) y
    fun_prop
  · intro n y hy
    rw [iteratedDeriv_normalRay_eq_helmholtzIteratedDirectionalDeriv hu hk hU p e n
      (hBU (halfsub (hray hy)))]
    exact nestedBall_iterated_norm_le_factorial g (half_lt_self hR)
      (by norm_num : (0:ℝ) ≤ 24) hM0 (fun z hz => hM z (ball_subset_closedBall hz))
      hstep n (hray hy)

/-- Real analyticity of a physical solution on an unobstructed axial ray. -/
theorem SolvesHelmholtzOn.analyticOnNhd_ray
    {k : ℝ} {U : Set Space3} {u : Space3 → ℂ}
    (hu : SolvesHelmholtzOn k u U) (hk : 0 < k) (hU : IsOpen U)
    (e : UnitSphere3) {S : Set ℝ} (hline : ∀ t ∈ S, t • (e : Space3) ∈ U) :
    AnalyticOnNhd ℝ (fun t : ℝ => u (t • (e : Space3))) S := by
  intro t ht
  have he : ‖(e : Space3)‖ = 1 := by
    simp
  simpa [Function.comp_def, normalRay] using
    (hu.analyticAt_normalRay hk hU 0 e he (t := t) (by simpa [normalRay] using hline t ht))

end InverseScattering
