module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Tactic.Linarith

/-! # Trace moments for a local inward perturbation

The hypotheses below separate the comparison and Green estimates from
the linear algebra of observation. The filtration is on the three real
experiment parameters, pulled back from the receiver columns.
-/

public noncomputable section
set_option autoImplicit false
namespace InverseScattering

/-- The cubic barrier loses a constant on opposite signs and a quadratic
cross term. Positivity of the signed square test moves the latter to
the equal-sign part of the fourth moment. -/
theorem excavation_cubic (equal opposite crossEqual crossOpp total response : ℝ)
    (he : 0 ≤ equal)
    (ht : total = equal + opposite)
    (hpsd : 0 ≤ crossEqual - crossOpp)
    (ham : crossEqual ≤ equal)
    (hb : 140 / 1000 * total - 139 / 1000 * opposite -
      120 / 1000 * crossOpp ≤ response) :
    total / 1000 ≤ response := by
  linarith

/-- Mass at widely separated radii uses only half the second moment.
Retaining the rest suffices for the first-order signed test. -/
theorem excavation_first (far near xy test ε C : ℝ)
    (he : 0 < ε) (hf : far ≤ (far + near) / 2)
    (hn : ε * near ≤ xy) (hm : xy ≤ C * test) :
    ε * (far + near) ≤ 2 * C * test := by
  have h : far + near ≤ 2 * near := by linarith
  linarith only [mul_le_mul_of_nonneg_left h he.le, hn, hm]

/-- Selection of two real phases of the outgoing response. -/
theorem excavation_phase (a b : ℂ) (s t u v cost mass : ℝ)
    (ha : a.re = s + u) (hb : b.im = t + v)
    (he : |u| + |v| ≤ cost) (hl : mass ≤ s + t) :
    mass - cost ≤ ‖a‖ + ‖b‖ := by
  linarith only [ha, hb, he, hl, neg_le_abs u, neg_le_abs v,
    Complex.re_le_norm a, Complex.im_le_norm b]

/-- If there is no jump, the degree column survives passage to the
quotient by parameters and all lower-order columns. -/
theorem excavation_no_jump {X : Type*} [AddCommGroup X] [Module ℝ X]
    (V L T : Submodule ℝ X) (hlt : L ≤ T) (he : V ⊓ T ≤ L)
    {x : X} (h : x ∈ T) (hx : x ∈ V ⊔ L) : x ∈ L := by
  obtain ⟨v, hv, w, hw, rfl⟩ := Submodule.mem_sup.mp hx
  have hv' : v ∈ T := by
    simpa using T.sub_mem h (hlt hw)
  exact L.add_mem (he ⟨hv, hv'⟩) hw

/-- Three independent real experiment directions allow just two
filtration patterns, once the odd-degree jumps have been proved. -/
theorem excavation_grades {X : Type*} [AddCommGroup X] [Module ℝ X]
    [FiniteDimensional ℝ X] (hd : Module.finrank ℝ X = 3)
    (U : ℕ → Submodule ℝ X) (hm : Monotone U)
    (h1 : U 0 < U 1) (h3 : U 2 < U 3)
    (h5 : Module.finrank ℝ (U 0) = 0 → U 4 < U 5) :
    (Module.finrank ℝ (U 0) = 1 ∧ Module.finrank ℝ (U 1) = 2 ∧
     Module.finrank ℝ (U 2) = 2 ∧ U 3 = ⊤) ∨
    (Module.finrank ℝ (U 0) = 0 ∧ Module.finrank ℝ (U 1) = 1 ∧
     Module.finrank ℝ (U 2) = 1 ∧ Module.finrank ℝ (U 3) = 2 ∧
     Module.finrank ℝ (U 4) = 2 ∧ U 5 = ⊤) := by
  have a := Submodule.finrank_lt_finrank_of_lt h1
  have b := Submodule.finrank_mono (hm (show 1 ≤ 2 by decide))
  have c := Submodule.finrank_lt_finrank_of_lt h3
  have d := Submodule.finrank_mono (hm (show 3 ≤ 4 by decide))
  have e := Submodule.finrank_le (U 3)
  have f := Submodule.finrank_le (U 5)
  by_cases hz : Module.finrank ℝ (U 0) = 0
  · have g := Submodule.finrank_lt_finrank_of_lt (h5 hz)
    right
    refine ⟨hz, by omega, by omega, by omega, by omega, ?_⟩
    exact Submodule.eq_top_of_finrank_eq (by omega)
  · left
    refine ⟨by omega, by omega, by omega, ?_⟩
    exact Submodule.eq_top_of_finrank_eq (by omega)

/-- Distinct sites on a single old wall have disjoint finite jets. -/
theorem excavation_unique_site {X : Type*} [AddCommGroup X] [Module ℝ X]
    (V A B : Submodule ℝ X) (hV : V ≠ ⊥) (hAB : Disjoint A B)
    (ha : V ≤ A) : ¬ V ≤ B := by
  intro hb
  exact hV (le_bot_iff.mp ((le_inf ha hb).trans (disjoint_iff.mp hAB).le))

end InverseScattering
