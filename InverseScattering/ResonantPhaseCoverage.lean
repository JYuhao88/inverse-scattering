module

public import InverseScattering.VerticalSlabEnergy
import Mathlib.Algebra.Order.Floor.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp

/-! # Periodic plane coverage forced by a resonant shell -/

public section

open Set Topology

set_option autoImplicit false

namespace InverseScattering

private theorem exists_between_shifted_grid {t shift step : ℝ} (hStep : 0 < step)
    (hAvoid : ∀ n : ℤ, t ≠ shift + (n : ℝ) * step) :
    ∃ n : ℤ, shift + (n : ℝ) * step < t ∧
      t < shift + ((n + 1 : ℤ) : ℝ) * step := by
  let n : ℤ := ⌊(t - shift) / step⌋
  have hlo : (n : ℝ) ≤ (t - shift) / step := Int.floor_le _
  have hhi : (t - shift) / step < ((n + 1 : ℤ) : ℝ) := by
    simpa only [Int.cast_add, Int.cast_one] using Int.lt_floor_add_one ((t - shift) / step)
  refine ⟨n, lt_of_le_of_ne ?_ (hAvoid n).symm, ?_⟩
  · linarith only [(le_div_iff₀ hStep).mp hlo]
  · linarith only [(div_lt_iff₀ hStep).mp hhi]

/-- A nonzero bounded Dirichlet mode meets the family of planes of spacing
π/k in every coordinate, for any shift. Compactness gives a strictly
narrower slab if the component closure avoids both adjacent planes. -/
theorem ClassicalDirichletMode.exists_closure_on_periodic_plane
    {k : ℝ} {W : Set Space3} {u : Space3 → ℂ}
    (hu : ClassicalDirichletMode k W u) (hk : 0 < k) (hW : IsOpen W)
    (hCompact : IsCompact (closure W)) (i : Fin 3) (shift : ℝ) :
    ∃ x ∈ closure W, ∃ n : ℤ, x i = shift + (n : ℝ) * (Real.pi / k) := by
  classical
  by_contra! hAvoid
  let h := EuclideanSpace.proj (𝕜 := ℝ) i
  let p := Real.pi / k
  have hp : 0 < p := div_pos Real.pi_pos hk
  obtain ⟨x, hx, hux⟩ := hu.nontrivial
  let C := connectedComponentIn W x
  have hxC : x ∈ C := mem_connectedComponentIn hx
  have hCW : C ⊆ W := connectedComponentIn_subset _ _
  have hCC : IsCompact (closure C) :=
    hCompact.of_isClosed_subset isClosed_closure (closure_mono hCW)
  have hPre : IsPreconnected (closure C) := isPreconnected_connectedComponentIn.closure
  obtain ⟨n, hn₁, hn₂⟩ := exists_between_shifted_grid (t := h x) (shift := shift) hp
    (hAvoid x (subset_closure hx))
  let lo := shift + (n : ℝ) * p
  let hi := shift + ((n + 1 : ℤ) : ℝ) * p
  have hmid (y : Space3) (hy : y ∈ closure C) : lo < h y ∧ h y < hi := by
    refine ⟨hPre.lt_of_ne h.continuous.continuousOn ?_ ⟨x, subset_closure hxC, hn₁⟩ hy,
      hPre.gt_of_ne h.continuous.continuousOn ?_ ⟨x, subset_closure hxC, hn₂⟩ hy⟩
    · exact fun z hz => hAvoid z (closure_mono hCW hz) n
    · exact fun z hz => hAvoid z (closure_mono hCW hz) (n + 1)
  obtain ⟨ylo, hylo, hmin⟩ := hCC.exists_isMinOn ⟨x, subset_closure hxC⟩ h.continuous.continuousOn
  obtain ⟨yhi, hyhi, hmax⟩ := hCC.exists_isMaxOn ⟨x, subset_closure hxC⟩ h.continuous.continuousOn
  let a := (lo + h ylo) / 2
  let b := (hi + h yhi) / 2
  have hab (y : Space3) (hy : y ∈ closure C) : a < h y ∧ h y < b := by
    have h₁ : h ylo ≤ h y := hmin hy
    have h₂ : h y ≤ h yhi := hmax hy
    exact ⟨by dsimp [a]; linarith only [h₁, (hmid ylo hylo).1],
      by dsimp [b]; linarith only [h₂, (hmid yhi hyhi).2]⟩
  have hlt : a < b := (hab x (subset_closure hxC)).1.trans (hab x (subset_closure hxC)).2
  have hPeriod : hi - lo = p := by
    dsimp [hi, lo]
    push_cast
    ring
  have hWidth : b - a < Real.pi / k := by
    change b - a < p
    dsimp [a, b]
    linarith only [hPeriod, (hmid ylo hylo).1, (hmid yhi hyhi).2]
  have hFreq : k < Real.pi / (b - a) :=
    (lt_div_iff₀ (sub_pos.mpr hlt)).mpr (by
      simpa only [mul_comm] using (lt_div_iff₀ hk).mp hWidth)
  have hGap : k ^ 2 < (Real.pi / (b - a)) ^ 2 := pow_lt_pow_left₀ hFreq hk.le (by decide)
  have huC : ClassicalDirichletMode k C u :=
    ⟨hu.equation.mono hCW, hu.continuousUpTo.mono (closure_mono hCW),
      hu.zeroBoundary.mono (frontier_open_chamber_component_subset hW hx), ⟨x, hxC, hux⟩⟩
  exact huC.not_of_nodalChamber_energy_gap hW.connectedComponentIn hCC
    (isOpen_Ioo.preimage h.continuous).measurableSet
    (fun y hy => hab y (subset_closure hy)) hGap
    (fun φ hφ hφc hs => coordinateSlabDirichletGap_real i hlt φ hφ hφc hs)

/-- Every coordinate level in the closure of a bounded open solid occurs
on its wall. A whole affine plane cannot lie inside a bounded solid. -/
theorem exists_frontier_with_same_coordinate_of_mem_closure
    {D : Set Space3} (hD : IsOpen D) (hBound : Bornology.IsBounded D)
    (i : Fin 3) {x : Space3} (hx : x ∈ closure D) :
    ∃ y ∈ frontier D, y i = x i := by
  classical
  by_contra! hNo
  let h := EuclideanSpace.proj (𝕜 := ℝ) i
  let F : Set Space3 := {y | h y = h x}
  have hConvex : Convex ℝ F := by
    intro y hy z hz a b _ _ hab
    change h y = h x at hy
    change h z = h x at hz
    change h (a • y + b • z) = h x
    rw [map_add, map_smul, map_smul, hy, hz, smul_eq_mul, smul_eq_mul, ← add_mul, hab, one_mul]
  have hCover : F ⊆ D ∪ (closure D)ᶜ := by
    intro y hy
    by_cases hyD : y ∈ D
    · exact Or.inl hyD
    · exact Or.inr (fun hyCl => hNo y (hD.frontier_eq ▸ ⟨hyCl, hyD⟩) hy)
  have hxD : x ∈ D := by
    rcases hCover (show x ∈ F from rfl) with h | h
    · exact h
    · exact False.elim (h hx)
  have hAll : F ⊆ D := hConvex.isPreconnected.subset_left_of_subset_union hD
    isClosed_closure.isOpen_compl
    (disjoint_left.mpr fun _ hy hz => hz (subset_closure hy)) hCover ⟨x, rfl, hxD⟩
  obtain ⟨r, hR⟩ := hBound.subset_closedBall x
  let j := i.succAbove (0 : Fin 2)
  let e := EuclideanSpace.basisFun (Fin 3) ℝ j
  have hji : j ≠ i := Fin.succAbove_ne i 0
  have heNorm : ‖e‖ = 1 := (EuclideanSpace.basisFun (Fin 3) ℝ).orthonormal.norm_eq_one j
  have hHorizontal : h e = 0 := by
    simp [h, e, EuclideanSpace.basisFun_apply, Ne.symm hji]
  let t := max r 0 + 1
  have ht : 0 ≤ t := by dsimp [t]; positivity
  have hF : x + t • e ∈ F := by
    change h (x + t • e) = h x
    simp [hHorizontal]
  have hFar := hR (hAll hF)
  rw [Metric.mem_closedBall, dist_eq_norm, add_sub_cancel_left, norm_smul,
    Real.norm_of_nonneg ht, heNorm, mul_one] at hFar
  exact (not_le_of_gt (show r < t by dsimp [t]; linarith only [le_max_left r 0])) hFar

/-- In particular the outer wall of a resonant shell meets every shifted
family of coordinate planes of spacing π/k. -/
theorem ClassicalDirichletMode.exists_outer_frontier_on_periodic_plane
    {k : ℝ} {W D : Set Space3} {u : Space3 → ℂ} (hu : ClassicalDirichletMode k W u)
    (hk : 0 < k) (hW : IsOpen W) (hD : IsOpen D) (hBound : Bornology.IsBounded D)
    (hWD : W ⊆ D) (i : Fin 3) (shift : ℝ) :
    ∃ x ∈ frontier D, ∃ n : ℤ, x i = shift + (n : ℝ) * (Real.pi / k) := by
  obtain ⟨x, hx, n, hn⟩ := hu.exists_closure_on_periodic_plane hk hW
    (hBound.subset hWD).isCompact_closure i shift
  obtain ⟨y, hy, heq⟩ := exists_frontier_with_same_coordinate_of_mem_closure
    hD hBound i (closure_mono hWD hx)
  exact ⟨y, hy, n, heq.trans hn⟩

/-- The outer wall of a resonant shell contains a point where the odd
standing incident wave attains unit modulus. -/
theorem ClassicalDirichletMode.exists_outer_frontier_sin_antinode
    {k : ℝ} {W D : Set Space3} {u : Space3 → ℂ} (hu : ClassicalDirichletMode k W u)
    (hk : 0 < k) (hW : IsOpen W) (hD : IsOpen D) (hBound : Bornology.IsBounded D)
    (hWD : W ⊆ D) (i : Fin 3) :
    ∃ x ∈ frontier D, |Real.sin (k * x i)| = 1 := by
  obtain ⟨x, hx, n, hn⟩ := hu.exists_outer_frontier_on_periodic_plane
    hk hW hD hBound hWD i (Real.pi / (2 * k))
  refine ⟨x, hx, ?_⟩
  have hPhase : k * x i = (n : ℝ) * Real.pi + Real.pi / 2 := by
    rw [hn]
    field_simp
    ring
  rw [hPhase, Real.sin_add_pi_div_two, Real.abs_cos_int_mul_pi]

end InverseScattering
