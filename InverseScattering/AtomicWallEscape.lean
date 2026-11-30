module

public import InverseScattering.InterfaceSpectralBudget
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.Analysis.Normed.Module.Basic
import Mathlib.Topology.Order.OrderClosed

/-! # Radiation rank from an atomic term on a continued wall

The analytic input says that a standing combination whose radiation belongs to
the finite-source subspace must have zero atomic coefficient. The rank
conclusions apply in a shell space of any finite dimension.
-/

public section

set_option autoImplicit false

open Filter Topology

namespace InverseScattering

section LinearAlgebra

variable {K E Y : Type*} [Field K] [AddCommGroup E] [Module K E]
  [AddCommGroup Y] [Module K Y]

/-- If finite-source radiation forces the coefficient of the atomic mode to
vanish, any linear dependence of the two radiations is trivial provided the
second radiation is nonzero. -/
theorem linearIndependent_radiation_pair_of_atomic_exclusion
    (P : E →ₗ[K] Y) (F : Submodule K Y) {p q : E}
    (hAtomic : ∀ a b : K, P (a • p + b • q) ∈ F → a = 0)
    (hq : P q ≠ 0) : LinearIndependent K ![P p, P q] := by
  apply LinearIndependent.pair_iff.mpr
  intro a b h
  have hzero : P (a • p + b • q) = 0 := by simpa using h
  have ha := hAtomic a b (hzero ▸ F.zero_mem)
  refine ⟨ha, ?_⟩
  rw [ha, zero_smul, zero_add, smul_eq_zero] at h
  exact h.resolve_right hq

/-- If the second radiation is itself outside the finite-source subspace,
the two radiations are independent in the quotient by that subspace. -/
theorem linearIndependent_quotient_radiation_pair_of_atomic_exclusion
    (P : E →ₗ[K] Y) (F : Submodule K Y) {p q : E}
    (hAtomic : ∀ a b : K, P (a • p + b • q) ∈ F → a = 0)
    (hq : P q ∉ F) : LinearIndependent K ![F.mkQ (P p), F.mkQ (P q)] := by
  apply LinearIndependent.pair_iff.mpr
  intro a b h
  have hmem : P (a • p + b • q) ∈ F := by
    rw [← F.ker_mkQ, LinearMap.mem_ker]
    simpa using h
  have ha := hAtomic a b hmem
  refine ⟨ha, ?_⟩
  by_contra hb
  rw [ha, zero_smul, zero_add, map_smul] at hmem
  exact hq ((F.smul_mem_iff hb).mp hmem)

private theorem two_le_finrank_radiation_range [Module.Finite K E]
    (P : E →ₗ[K] Y) {p q : E} (h : LinearIndependent K ![P p, P q]) :
    2 ≤ Module.finrank K (LinearMap.range P) := by
  have hind : LinearIndependent K ![P.rangeRestrict p, P.rangeRestrict q] := by
    apply LinearIndependent.pair_iff.mpr
    intro a b hab
    apply (LinearIndependent.pair_iff.mp h) a b
    exact congrArg Subtype.val hab
  simpa using hind.fintype_card_le_finrank

/-- The physical radiating rank is at least two, with no bound on the number
of other shell modes. -/
theorem two_le_finrank_radiation_of_atomic_exclusion [Module.Finite K E]
    (P : E →ₗ[K] Y) (F : Submodule K Y) {p q : E}
    (hAtomic : ∀ a b : K, P (a • p + b • q) ∈ F → a = 0)
    (hq : P q ≠ 0) : 2 ≤ Module.finrank K (LinearMap.range P) :=
  two_le_finrank_radiation_range P
    (linearIndependent_radiation_pair_of_atomic_exclusion P F hAtomic hq)

/-- The lower bound also holds for the radiating rank in the finite-source
quotient when the second mode has nonzero quotient radiation. -/
theorem two_le_finrank_quotient_radiation_of_atomic_exclusion [Module.Finite K E]
    (P : E →ₗ[K] Y) (F : Submodule K Y) {p q : E}
    (hAtomic : ∀ a b : K, P (a • p + b • q) ∈ F → a = 0)
    (hq : P q ∉ F) : 2 ≤ Module.finrank K (LinearMap.range (F.mkQ.comp P)) :=
  two_le_finrank_radiation_range (F.mkQ.comp P)
    (linearIndependent_quotient_radiation_pair_of_atomic_exclusion P F hAtomic hq)

/-- For traveling incidence a wall argument can force both coefficients to
vanish. This gives quotient rank two without a separate nonvanishing premise. -/
theorem two_le_finrank_quotient_radiation_of_two_atomic_coefficients [Module.Finite K E]
    (P : E →ₗ[K] Y) (F : Submodule K Y) {p q : E}
    (hAtomic : ∀ a b : K, P (a • p + b • q) ∈ F → a = 0 ∧ b = 0) :
    2 ≤ Module.finrank K (LinearMap.range (F.mkQ.comp P)) := by
  apply two_le_finrank_quotient_radiation_of_atomic_exclusion P F
    (p := p) (q := q) (fun a b h => (hAtomic a b h).1)
  intro hq
  exact one_ne_zero ((hAtomic 0 1 (by simpa using hq)).2)

/-- A radiating standing pair consumes two dimensions of the strict outer spectral
count when the interface kernel embeds in the nonradiating shell kernel. -/
theorem finrank_split_add_two_le_of_atomic_exclusion
    {V X : Type*} [AddCommGroup V] [Module K V] [Module.Finite K V]
    [AddCommGroup X] [Module K X] [Module.Finite K X] [Module.Finite K E]
    (L : V × E →ₗ[K] X) (P : E →ₗ[K] Y)
    (J : LinearMap.ker L →ₗ[K] LinearMap.ker P) (hJ : Function.Injective J)
    (F : Submodule K Y) {p q : E}
    (hAtomic : ∀ a b : K, P (a • p + b • q) ∈ F → a = 0)
    (hq : P q ≠ 0) : Module.finrank K V + 2 ≤ Module.finrank K X :=
  (Nat.add_le_add_left (two_le_finrank_radiation_of_atomic_exclusion P F hAtomic hq) _).trans
    (finrank_split_add_radiatingRank_le L P J hJ)

/-- At exact double multiplicity the radiating pair rules out every
nonradiating shell mode. -/
theorem injective_radiation_of_finrank_two_of_atomic_exclusion [Module.Finite K E]
    (P : E →ₗ[K] Y) (F : Submodule K Y) {p q : E}
    (hAtomic : ∀ a b : K, P (a • p + b • q) ∈ F → a = 0)
    (hq : P q ≠ 0) (hDim : Module.finrank K E = 2) : Function.Injective P := by
  have hRank := two_le_finrank_radiation_of_atomic_exclusion P F hAtomic hq
  have hNullity := P.finrank_range_add_finrank_ker
  apply LinearMap.ker_eq_bot.mp
  apply Submodule.finrank_eq_zero.mp
  omega

end LinearAlgebra

/-- Along a continued wall branch, a positive normalized limit of the atomic
wave cannot balance two terms with zero normalized limits. -/
theorem atomic_coefficient_eq_zero_of_normalized_wall_limits
    {X V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    {l : Filter X} [l.NeBot] {I H M : X → V} {scale : X → ℝ} {a c : ℝ}
    (hc : 0 < c) (hs : ∀ᶠ x in l, 0 < scale x)
    (hI : Tendsto (fun x => ‖I x‖ / scale x) l (𝓝 c))
    (hH : Tendsto (fun x => ‖H x‖ / scale x) l (𝓝 0))
    (hM : Tendsto (fun x => ‖M x‖ / scale x) l (𝓝 0))
    (hWall : ∀ᶠ x in l, a • I x = H x + M x) : a = 0 := by
  have hleft : Tendsto (fun x => |a| * (‖I x‖ / scale x)) l (𝓝 (|a| * c)) :=
    tendsto_const_nhds.mul hI
  have hright : Tendsto (fun x => ‖H x‖ / scale x + ‖M x‖ / scale x) l (𝓝 0) := by
    simpa only [add_zero] using hH.add hM
  have hle : ∀ᶠ x in l, |a| * (‖I x‖ / scale x) ≤
      ‖H x‖ / scale x + ‖M x‖ / scale x := by
    filter_upwards [hs, hWall] with x hsx hx
    calc
      |a| * (‖I x‖ / scale x) = ‖a • I x‖ / scale x := by
        rw [norm_smul, Real.norm_eq_abs, mul_div_assoc]
      _ = ‖H x + M x‖ / scale x := by rw [hx]
      _ ≤ (‖H x‖ + ‖M x‖) / scale x :=
        div_le_div_of_nonneg_right (norm_add_le _ _) hsx.le
      _ = ‖H x‖ / scale x + ‖M x‖ / scale x := add_div _ _ _
  have hlim := le_of_tendsto_of_tendsto hleft hright hle
  by_contra ha
  exact (not_lt_of_ge hlim) (mul_pos (abs_pos.mpr ha) hc)

end InverseScattering
