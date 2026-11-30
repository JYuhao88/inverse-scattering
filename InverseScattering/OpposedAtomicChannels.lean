module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.LinearAlgebra.LinearIndependent.Lemmas
import Mathlib.Tactic.Module
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-! # Isolating a traveling atom from corrected wave channels -/

public section

set_option autoImplicit false

namespace InverseScattering

variable {V : Type*} [AddCommGroup V] [Module ℂ V]

/-- Two waves whose atomic coefficient matrix has nonzero determinant
isolate the first atom, up to another correction in the same submodule. -/
theorem corrected_first_atom_of_det_ne_zero
    (W Z : Submodule ℂ V) {u v h j : V} {a b c d : ℂ}
    (hh : h ∈ W) (hj : j ∈ W)
    (h₁ : a • u + b • v + h ∈ Z)
    (h₂ : c • u + d • v + j ∈ Z)
    (hdet : a * d - b * c ≠ 0) :
    ∃ z ∈ W, u + z ∈ Z := by
  let δ : ℂ := a * d - b * c
  have hcancel :
      d • (a • u + b • v + h) - b • (c • u + d • v + j) =
        δ • u + (d • h - b • j) := by
    dsimp [δ]
    module
  have hZ := Z.sub_mem (Z.smul_mem d h₁) (Z.smul_mem b h₂)
  rw [hcancel] at hZ
  refine ⟨δ⁻¹ • (d • h - b • j), W.smul_mem _ (W.sub_mem (W.smul_mem _ hh)
    (W.smul_mem _ hj)), ?_⟩
  have hδ : δ ≠ 0 := hdet
  simpa only [smul_add, smul_smul, inv_mul_cancel₀ hδ, one_smul] using Z.smul_mem δ⁻¹ hZ

/-- An opposed pair and its conjugate have a nonzero atomic determinant
whenever the two moduli differ. -/
theorem antipodal_det_ne_zero_of_norm_ne {a b : ℂ} (hab : ‖a‖ ≠ ‖b‖) :
    a * star a - b * star b ≠ 0 := by
  intro h
  have h' : ‖a‖ ^ 2 = ‖b‖ ^ 2 := by
    have hc := sub_eq_zero.mp h
    simp only [Complex.star_def, Complex.mul_conj'] at hc
    exact_mod_cast hc
  obtain heq | heq := sq_eq_sq_iff_eq_or_eq_neg.mp h'
  · exact hab heq
  · have hzero : ‖a‖ = ‖b‖ := by nlinarith [norm_nonneg a, norm_nonneg b]
    exact hab hzero

/-- A vanishing wave and its Schwarz conjugate isolate the forward atom
unless the opposed atomic weights have equal norm. -/
theorem corrected_traveling_atom_of_antipodal_norm_ne
    (W Z : Submodule ℂ V) {u v h j : V} {a b : ℂ}
    (hh : h ∈ W) (hj : j ∈ W)
    (h₁ : a • u + b • v + h ∈ Z)
    (h₂ : star b • u + star a • v + j ∈ Z)
    (hab : ‖a‖ ≠ ‖b‖) :
    ∃ z ∈ W, u + z ∈ Z :=
  corrected_first_atom_of_det_ne_zero W Z hh hj h₁ h₂ (antipodal_det_ne_zero_of_norm_ne hab)

/-- If a pure corrected traveling atom is forbidden, exposed opposed
atomic coefficients of a wave and its conjugate must be balanced. -/
theorem antipodal_norm_eq_of_no_corrected_traveling
    (W Z : Submodule ℂ V) {u v h j : V} {a b : ℂ}
    (hh : h ∈ W) (hj : j ∈ W)
    (h₁ : a • u + b • v + h ∈ Z)
    (h₂ : star b • u + star a • v + j ∈ Z)
    (hTravel : ¬ ∃ s ∈ W, u + s ∈ Z) :
    ‖a‖ = ‖b‖ := by
  by_contra hab
  exact hTravel (corrected_traveling_atom_of_antipodal_norm_ne W Z hh hj h₁ h₂ hab)

/-- Corrected cosine and sine channels in the same zero-trace subspace
produce a corrected traveling channel. -/
theorem corrected_traveling_of_corrected_standing
    (W Z : Submodule ℂ V) {uCos uSin hCos hSin : V}
    (hCosW : hCos ∈ W) (hSinW : hSin ∈ W)
    (hCosZ : uCos + hCos ∈ Z) (hSinZ : uSin + hSin ∈ Z) :
    ∃ h ∈ W, (uCos + Complex.I • uSin) + h ∈ Z := by
  refine ⟨hCos + Complex.I • hSin, W.add_mem hCosW (W.smul_mem _ hSinW), ?_⟩
  have hZ := Z.add_mem hCosZ (Z.smul_mem Complex.I hSinZ)
  simpa only [smul_add, add_assoc, add_left_comm, add_comm] using hZ

/-- If the second radiation vector is nonzero, a rank defect of a real
two-column radiation map gives a kernel vector with first coefficient one. -/
theorem exists_radiation_relation_of_not_linearIndependent
    {D : Type*} [AddCommGroup D] [Module ℝ D] {p q : D}
    (hq : q ≠ 0) (hdep : ¬ LinearIndependent ℝ ![p, q]) :
    ∃ c : ℝ, p + c • q = 0 := by
  by_contra h
  apply hdep
  rw [linearIndependent_fin2]
  change q ≠ 0 ∧ ∀ a : ℝ, a • q ≠ p
  refine ⟨hq, fun a ha ↦ h ⟨-a, ?_⟩⟩
  rw [neg_smul, ha, add_neg_cancel]

/-- Subject to the no-corrected-traveling input, at least one standing
parity has independent physical radiation quadratures. The two realization
hypotheses turn a normalized nonradiating combination into its corrected
entire standing field. -/
theorem opposed_standing_radiation_independent
    {D : Type*} [AddCommGroup D] [Module ℝ D]
    (W Z : Submodule ℂ V) {uCos uSin : V} {pCos qCos pSin qSin : D}
    (hqCos : qCos ≠ 0) (hqSin : qSin ≠ 0)
    (hCos : ∀ c : ℝ, pCos + c • qCos = 0 → ∃ h ∈ W, uCos + h ∈ Z)
    (hSin : ∀ c : ℝ, pSin + c • qSin = 0 → ∃ h ∈ W, uSin + h ∈ Z)
    (hTravel : ¬ ∃ h ∈ W, (uCos + Complex.I • uSin) + h ∈ Z) :
    LinearIndependent ℝ ![pCos, qCos] ∨ LinearIndependent ℝ ![pSin, qSin] := by
  by_contra h
  obtain ⟨a, ha⟩ := exists_radiation_relation_of_not_linearIndependent hqCos
    (fun hCosInd ↦ h (Or.inl hCosInd))
  obtain ⟨b, hb⟩ := exists_radiation_relation_of_not_linearIndependent hqSin
    (fun hSinInd ↦ h (Or.inr hSinInd))
  obtain ⟨v, hvW, hvZ⟩ := hCos a ha
  obtain ⟨w, hwW, hwZ⟩ := hSin b hb
  exact hTravel (corrected_traveling_of_corrected_standing W Z hvW hwW hvZ hwZ)

/-- The two traveling quadratures remain independent if projection onto
either reflection parity gives an independent standing pair. -/
theorem traveling_radiation_independent_of_standing
    {D : Type*} [AddCommGroup D] [Module ℝ D]
    (even odd : D →ₗ[ℝ] D) {pCos qCos pSin qSin : D}
    (he₁ : even pCos = pCos) (he₂ : even qCos = qCos)
    (he₃ : even pSin = 0) (he₄ : even qSin = 0)
    (ho₁ : odd pCos = 0) (ho₂ : odd qCos = 0)
    (ho₃ : odd pSin = pSin) (ho₄ : odd qSin = qSin)
    (h : LinearIndependent ℝ ![pCos, qCos] ∨ LinearIndependent ℝ ![pSin, qSin]) :
    LinearIndependent ℝ ![pCos - qSin, qCos + pSin] := by
  rw [linearIndependent_fin2]
  change qCos + pSin ≠ 0 ∧ ∀ a : ℝ, a • (qCos + pSin) ≠ pCos - qSin
  rcases h with hEven | hOdd
  · have he := linearIndependent_fin2.mp hEven
    change qCos ≠ 0 ∧ ∀ a : ℝ, a • qCos ≠ pCos at he
    constructor
    · intro hz
      exact he.1 (by simpa [he₂, he₃] using congrArg even hz)
    · intro a ha
      exact he.2 a (by simpa [he₁, he₂, he₃, he₄] using congrArg even ha)
  · have ho := linearIndependent_fin2.mp hOdd
    change qSin ≠ 0 ∧ ∀ a : ℝ, a • qSin ≠ pSin at ho
    constructor
    · intro hz
      have hz' : pSin = 0 := by simpa [ho₂, ho₃] using congrArg odd hz
      exact ho.2 0 (by simpa using hz'.symm)
    · intro a ha
      have ha' : a • pSin = -qSin := by
        simpa [ho₁, ho₂, ho₃, ho₄] using congrArg odd ha
      have hanz : a ≠ 0 := by
        intro ha0
        exact ho.1 (by simpa [ha0, eq_comm] using ha')
      have hb := congrArg (fun x : D ↦ a⁻¹ • x) ha'
      have hb' : pSin = -(a⁻¹ • qSin) := by
        simpa only [smul_smul, inv_mul_cancel₀ hanz, one_smul, smul_neg] using hb
      exact ho.2 (-a⁻¹) (by rw [neg_smul]; exact hb'.symm)

/-- At a match, a vanishing commutator puts the measured amplitude itself in
the common regular channel. Two receivers can rule this out at an exact double. -/
theorem commutator_on_atom_ne_of_receiver_minor
    {J : Type*} (inner outer : V →ₗ[ℂ] V) (observe : V →ₗ[ℂ] (J → ℂ))
    (regular : Submodule ℂ V) {f h : V} {a b : J}
    (hmatch : inner f = outer f) (hsmooth : outer f ∈ regular)
    (hline : ∀ v ∈ regular, inner v = outer v → ∃ c : ℂ, v = c • h)
    (hminor : observe (outer f) a * observe h b ≠ observe (outer f) b * observe h a) :
    inner (outer f) - outer (inner f) ≠ 0 := by
  intro hz
  have heq := sub_eq_zero.mp hz
  rw [hmatch] at heq
  obtain ⟨c, hc⟩ := hline (outer f) hsmooth heq
  apply hminor
  rw [hc, map_smul]
  change (c * observe h a) * observe h b = (c * observe h b) * observe h a
  ring

/-- In a definite mirror parity the reversed conjugate amplitude at any
receiver is its complex conjugate with a fixed sign. This determinant detects
two observations that cannot lie on a common real phase line. -/
theorem reversed_conjugate_minor_ne {z w s : ℂ} (hs : s ≠ 0)
    (hphase : (z * (star w)).im ≠ 0) :
    z * (s * star w) ≠ w * (s * star z) := by
  intro he
  have he' : s * (z * star w) = s * (w * star z) := by
    calc
      _ = z * (s * star w) := by ring
      _ = w * (s * star z) := he
      _ = _ := by ring
  have hc := mul_left_cancel₀ hs he'
  have him := congrArg Complex.im hc
  simp only [Complex.mul_im, Complex.star_def, Complex.conj_im, Complex.conj_re] at him hphase
  apply hphase
  linarith

end InverseScattering
