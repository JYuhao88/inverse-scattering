module

public import InverseScattering.ParityGeneratorPencil
public import Mathlib.Analysis.Complex.Basic

/-! # Matching in an injectively embedded parity pencil -/

public noncomputable section

set_option autoImplicit false

namespace InverseScattering

open Set

variable {X Y Z : Type*}
  [NormedAddCommGroup X] [InnerProductSpace ℂ X]
  [NormedAddCommGroup Y] [InnerProductSpace ℂ Y]
  [AddCommGroup Z] [Module ℂ Z]

/-- A nonnegative residual determines the contraction bound on the normalized
off-diagonal map, without an isometry requirement on the embedding. -/
theorem parityGenerator_norm_le_one_of_residual
    (C : Y →L[ℂ] X) (embed : X × Y →ₗ[ℂ] Z) (residual : Z → ℝ)
    (hnonneg : ∀ a b, 0 ≤ residual (embed (a, b)))
    (henergy : ∀ a b, residual (embed (a, b)) = parityGeneratorEnergy C a b) :
    ‖C‖ ≤ 1 :=
  (parityGeneratorEnergy_nonnegative_iff C).1 fun a b => henergy a b ▸ hnonneg a b

/-- A nonzero physical vector is in the embedded shell space exactly when
the normalized off-diagonal map attains the contraction threshold. The
ambient residual is only used on the embedded space. -/
theorem parityGenerator_mem_range_iff_norm_eq_one [FiniteDimensional ℂ Y] [Nontrivial Y]
    (C : Y →L[ℂ] X) (embed : X × Y →ₗ[ℂ] Z) (hembed : Function.Injective embed)
    (residual : Z → ℝ) (q : Z) (hq : q ≠ 0) (hC : ‖C‖ ≤ 1)
    (henergy : ∀ a b, residual (embed (a, b)) = parityGeneratorEnergy C a b)
    (hline : ∀ v : X × Y, residual (embed v) = 0 ↔ ∃ c : ℂ, embed v = c • q) :
    q ∈ range embed ↔ ‖C‖ = 1 := by
  constructor
  · rintro ⟨⟨a, b⟩, hv⟩
    have hzero : parityGeneratorEnergy C a b = 0 :=
      (henergy a b).symm.trans ((hline (a, b)).2 ⟨1, by simpa using hv⟩)
    obtain ⟨ha, hb⟩ := (parityGeneratorEnergy_eq_zero_iff C hC a b).1 hzero
    have hbne : b ≠ 0 := by
      intro hbzero
      subst b
      simp only [map_zero] at ha
      subst a
      exact hq (hv.symm.trans (embed.map_zero))
    have hnorm := C.le_opNorm b
    rw [hb] at hnorm
    apply le_antisymm hC
    have hbpos := norm_pos_iff.mpr hbne
    have hd := (div_le_iff₀ hbpos).2 hnorm
    simpa [hbpos.ne'] using hd
  · intro hnorm
    obtain ⟨a, b, hpos, hmin⟩ := parityGeneratorEnergy_exists_minimal_quotient C
    rw [hnorm, sub_self] at hmin
    have hzero : parityGeneratorEnergy C a b = 0 :=
      (div_eq_zero_iff.mp hmin).resolve_right hpos.ne'
    obtain ⟨c, hc⟩ := (hline (a, b)).1 ((henergy a b).trans hzero)
    have hcn : c ≠ 0 := by
      intro hc0
      have hv : (a, b) = (0 : X × Y) := hembed (by simpa [hc0] using hc)
      have ha : a = 0 := congrArg Prod.fst hv
      have hb : b = 0 := congrArg Prod.snd hv
      simp [ha, hb] at hpos
    refine ⟨c⁻¹ • (a, b), ?_⟩
    rw [map_smul, hc, smul_smul, inv_mul_cancel₀ hcn, one_smul]

/-- Any nonzero zero-energy vector spans all zero-energy vectors. This
conclusion does not need finite dimensionality or attainment. -/
theorem parityGenerator_zero_energy_vectors_eq_smul
    (C : Y →L[ℂ] X) (embed : X × Y →ₗ[ℂ] Z) (hembed : Function.Injective embed)
    (residual : Z → ℝ) (q : Z)
    (henergy : ∀ a b, residual (embed (a, b)) = parityGeneratorEnergy C a b)
    (hline : ∀ v : X × Y, residual (embed v) = 0 ↔ ∃ c : ℂ, embed v = c • q)
    (v w : X × Y) (hv : v ≠ 0)
    (hv0 : parityGeneratorEnergy C v.1 v.2 = 0)
    (hw0 : parityGeneratorEnergy C w.1 w.2 = 0) :
    ∃ c : ℂ, w = c • v := by
  obtain ⟨c, hc⟩ := (hline v).1 ((henergy v.1 v.2).trans hv0)
  obtain ⟨d, hd⟩ := (hline w).1 ((henergy w.1 w.2).trans hw0)
  have hcn : c ≠ 0 := by
    intro hc0
    exact hv (hembed (by simpa [hc0] using hc))
  refine ⟨d * c⁻¹, hembed ?_⟩
  rw [map_smul, hc, hd, smul_smul, mul_assoc, inv_mul_cancel₀ hcn, mul_one]

end InverseScattering
