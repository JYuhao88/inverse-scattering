module

public import InverseScattering.DifferentialCore

/-! # A single derivative test in two modes

Three derivatives in a complex plane admit a nonzero linear combination
annihilating the tested vector. Only common annihilators of the whole plane
must be excluded. The exclusion is an input from the physical problem.
-/

public section

set_option autoImplicit false

namespace InverseScattering

variable {W : Type*} [AddCommGroup W] [Module ℂ W]
  {D : Fin 3 → Module.End ℂ W} {E : Submodule ℂ W} [FiniteDimensional ℂ E]

/-- The parameter in the directional eigenvector relation can be taken
to be zero, even without commutation. -/
theorem twoMode_exists_annihilating_direction {f : W}
    (hDim : Module.finrank ℂ E = 2) (hDf : ∀ j, D j f ∈ E) :
    ∃ c : Fin 3 → ℂ, c ≠ 0 ∧ (∑ j, c j • D j) f = 0 := by
  let v : Fin 3 → E := fun j => ⟨D j f, hDf j⟩
  have hDep : ¬ LinearIndependent ℂ v := by
    intro h
    have hCard := h.fintype_card_le_finrank
    rw [Fintype.card_fin, hDim] at hCard
    omega
  obtain ⟨c, hSum, j, hj⟩ := Fintype.not_linearIndependent_iff.mp hDep
  refine ⟨c, fun h => hj (congrFun h j), ?_⟩
  have h := congrArg E.subtype hSum
  simpa only [map_sum, map_smul, map_zero, LinearMap.sum_apply, LinearMap.smul_apply,
    v, Submodule.subtype_apply] using h

/-- If the three derivatives of a nonzero f still belong to E, they are
all multiples of f. Commutation is used only on this one f. -/
theorem twoMode_jointEigenvector_of_first_step {f : W}
    (hDim : Module.finrank ℂ E = 2) (hf : f ∈ E) (hf0 : f ≠ 0)
    (hDf : ∀ j, D j f ∈ E) (hComm : ∀ i j, D i (D j f) = D j (D i f))
    (hNo : ∀ c : Fin 3 → ℂ, c ≠ 0 → ¬ ∀ x ∈ E, (∑ j, c j • D j) x = 0) :
    ∃ χ : Fin 3 → ℂ, ∀ j, D j f = χ j • f := by
  obtain ⟨c, hc, hcf⟩ := twoMode_exists_annihilating_direction hDim hDf
  let L := ∑ j, c j • D j
  let F := E ⊓ LinearMap.ker L
  have hFE : F < E := by
    refine lt_of_le_of_ne inf_le_left ?_
    intro h
    apply hNo c hc
    intro x hx
    exact LinearMap.mem_ker.mp (show x ∈ F from h.symm ▸ hx).2
  have hfF : f ∈ F := ⟨hf, LinearMap.mem_ker.mpr hcf⟩
  have hLower : 0 < Module.finrank ℂ F :=
    Module.finrank_pos_iff_exists_ne_zero.mpr ⟨⟨f, hfF⟩, fun h => hf0 (congrArg Subtype.val h)⟩
  have hUpper := Submodule.finrank_lt_finrank_of_lt hFE
  have hLine : F = ℂ ∙ f :=
    eq_span_singleton_of_mem_of_finrank_eq_one (by omega) hfF hf0
  have hProp (i : Fin 3) : D i f ∈ ℂ ∙ f := by
    rw [← hLine]
    refine ⟨hDf i, LinearMap.mem_ker.mpr ?_⟩
    have h := congrArg (D i) hcf
    simpa only [L, LinearMap.sum_apply, LinearMap.smul_apply, map_sum, map_smul,
      map_zero, hComm i] using h
  choose χ hχ using fun i => Submodule.mem_span_singleton.mp (hProp i)
  exact ⟨χ, fun i => (hχ i).symm⟩

/-- Thus the first test is the entire stable core. Commutation need only
hold on vectors which pass this test. -/
theorem twoMode_first_step_eq_differentialCore
    (hDim : Module.finrank ℂ E = 2)
    (hComm : ∀ f ∈ boundaryGeneratorSpace D E 1, ∀ i j, D i (D j f) = D j (D i f))
    (hNo : ∀ c : Fin 3 → ℂ, c ≠ 0 → ¬ ∀ x ∈ E, (∑ j, c j • D j) x = 0) :
    boundaryGeneratorSpace D E 1 = differentialCore D E := by
  refine le_antisymm ?_ (boundaryGeneratorSpace_antitone D E (by omega : 1 ≤ Module.finrank ℂ E))
  intro f hf
  by_cases h : f = 0
  · exact h.symm ▸ Submodule.zero_mem _
  obtain ⟨hfE, hDf⟩ := (mem_boundaryGeneratorSpace_succ D E 0 f).mp hf
  obtain ⟨χ, hEig⟩ := twoMode_jointEigenvector_of_first_step hDim hfE h hDf (hComm f hf) hNo
  exact mem_boundaryGeneratorSpace_of_joint_eigenvector D E hfE χ hEig _

end InverseScattering
