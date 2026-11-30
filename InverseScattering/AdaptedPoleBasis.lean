module

public import InverseScattering.PoleJets
public import InverseScattering.PoleHelmholtz
import Mathlib.LinearAlgebra.LinearIndependent.Lemmas

/-! # Selecting an adapted jet basis and changing Wronskian coordinates -/

public section

open Set PowerSeries
open scoped PowerSeries

set_option autoImplicit false

namespace InverseScattering

/-- Choose independent vectors from the smallest spaces first. The dimension
bounds alone suffice, so this also applies to a nested flag with repetitions. -/
theorem exists_linearIndependent_of_submodule_finrank_bounds
    {K V : Type*} [DivisionRing K] [AddCommGroup V] [Module K V] [FiniteDimensional K V]
    {n : ℕ} (W : Fin n → Submodule K V)
    (hRank : ∀ j, n - j.val ≤ Module.finrank K (W j)) :
    ∃ v : Fin n → V, LinearIndependent K v ∧ ∀ j, v j ∈ W j := by
  induction n with
  | zero =>
    exact ⟨Fin.elim0, linearIndependent_empty_type, fun j => Fin.elim0 j⟩
  | succ n ih =>
    have hTail : ∀ j : Fin n, n - j.val ≤ Module.finrank K (W j.succ) := by
      intro j
      simpa only [Fin.val_succ, Nat.succ_sub_succ_eq_sub] using hRank j.succ
    obtain ⟨v, hv, hMem⟩ := ih (fun j => W j.succ) hTail
    have hSpan : Module.finrank K (Submodule.span K (range v)) = n := by
      simpa only [Fintype.card_fin] using finrank_span_eq_card hv
    obtain ⟨x, hx, hOutside⟩ : ∃ x ∈ W 0, x ∉ Submodule.span K (range v) := by
      by_contra! hNone
      have hle : W 0 ≤ Submodule.span K (range v) := fun x hx => hNone x hx
      have hDim := Submodule.finrank_mono hle
      have hFirst : n + 1 ≤ Module.finrank K (W 0) := by simpa using hRank 0
      omega
    refine ⟨Fin.cons x v, hv.finCons hOutside, ?_⟩
    intro j
    refine Fin.cases ?_ (fun i => ?_) j
    · simpa using hx
    · simpa using hMem i

/-- If every even jet vanishes when all lower jets do, killing the first j
odd jets in the jth basis direction gives order at least 2*j+1. -/
theorem exists_basis_adapted_to_even_jet_recurrence
    {V : Type*} [AddCommGroup V] [Module ℝ V] [FiniteDimensional ℝ V]
    {n : ℕ} (hDim : Module.finrank ℝ V = n) (c : ℕ → V →ₗ[ℝ] ℝ)
    (hEven : ∀ x l, l < n → (∀ i < 2*l, c i x = 0) → c (2*l) x = 0) :
    ∃ B : Module.Basis (Fin n) ℝ V, ∀ j k, k < 2*j.val+1 → c k (B j) = 0 := by
  let oddMap (j : Fin n) := LinearMap.pi (fun i : Fin j.val => c (2*i.val+1))
  let W (j : Fin n) := LinearMap.ker (oddMap j)
  have hRank (j : Fin n) : n - j.val ≤ Module.finrank ℝ (W j) := by
    have hNullity := (oddMap j).finrank_range_add_finrank_ker
    have hRange : Module.finrank ℝ (LinearMap.range (oddMap j)) ≤ j.val := by
      simpa only [Module.finrank_fintype_fun_eq_card, Fintype.card_fin] using
        (LinearMap.range (oddMap j)).finrank_le
    change n - j.val ≤ Module.finrank ℝ (LinearMap.ker (oddMap j))
    omega
  obtain ⟨v, hv, hMem⟩ := exists_linearIndependent_of_submodule_finrank_bounds W hRank
  let B := basisOfLinearIndependentOfCardEqFinrank' (K := ℝ) v hv (by
    simpa only [Fintype.card_fin] using hDim.symm)
  refine ⟨B, ?_⟩
  have hB : (B : Fin n → V) = v := coe_basisOfLinearIndependentOfCardEqFinrank' v hv _
  rw [hB]
  intro j k hk
  have hOdd (i : Fin j.val) : c (2*i.val+1) (v j) = 0 := by
    exact congrFun (LinearMap.mem_ker.mp (hMem j)) i
  induction k using Nat.strong_induction_on with
  | h k ih =>
    by_cases hParity : k % 2 = 0
    · have hIndex : 2*(k/2) = k := by omega
      rw [← hIndex]
      exact hEven (v j) (k/2) (by omega) (fun i hi => ih i (by omega) (by omega))
    · let i : Fin j.val := ⟨k/2, by omega⟩
      simpa only [show 2*i.val+1 = k by dsimp [i]; omega] using hOdd i

/-- Applying a constant real matrix to the series columns multiplies their
Wronskian by the constant series of the matrix determinant. -/
theorem axialWronskian_linearCombination {n : ℕ} (f : Fin n → PowerSeries ℝ)
    (A : Matrix (Fin n) (Fin n) ℝ) :
    axialWronskian (fun j => ∑ k, A k j • f k) = axialWronskian f * C A.det := by
  classical
  let D : Module.End ℝ (PowerSeries ℝ) := PowerSeries.derivative.toLinearMap
  let W : Matrix (Fin n) (Fin n) (PowerSeries ℝ) :=
    Matrix.of fun i j => (d⁄dX^[i.val]) (f j)
  have hm : (Matrix.of fun i j : Fin n => (d⁄dX^[i.val]) (∑ k, A k j • f k)) =
      W * A.map C := by
    apply Matrix.ext
    intro i j
    change (d⁄dX^[i.val]) (∑ k, A k j • f k) = _
    rw [Matrix.mul_apply]
    have hMap := map_sum (D ^ i.val) (fun k : Fin n => A k j • f k) Finset.univ
    simp only [map_smul, Module.End.pow_apply] at hMap
    change (d⁄dX^[i.val]) (∑ k, A k j • f k) = _ at hMap
    rw [hMap]
    apply Finset.sum_congr rfl
    intro k _
    change A k j • ((d⁄dX^[i.val]) (f k)) = ((d⁄dX^[i.val]) (f k)) * C (A k j)
    rw [PowerSeries.smul_eq_C_mul, mul_comm]
  unfold axialWronskian
  rw [hm, Matrix.det_mul]
  change W.det * (C.mapMatrix A).det = W.det * C A.det
  rw [← RingHom.map_det]

/-- The order-ten result holds in any coordinate basis, provided each even
jet is implied by the lower jets in every coefficient direction. -/
theorem poleWronskian_ten_dvd_of_even_jet_recurrence
    {V : Type*} [AddCommGroup V] [Module ℝ V] [FiniteDimensional ℝ V]
    (b : Module.Basis (Fin 4) ℝ V) (L : V →ₗ[ℝ] PowerSeries ℝ)
    (hEven : ∀ x j, j ≤ 3 → (∀ i < 2*j, coeff i (L x) = 0) → coeff (2*j) (L x) = 0) :
    (X : PowerSeries ℝ)^10 ∣ axialWronskian (fun j => L (b j)) := by
  let c (n : ℕ) : V →ₗ[ℝ] ℝ := (coeff n).comp L
  have hDim : Module.finrank ℝ V = 4 := by
    simpa only [Fintype.card_fin] using Module.finrank_eq_card_basis b
  obtain ⟨B, hB⟩ := exists_basis_adapted_to_even_jet_recurrence hDim c
    (fun x j hj => hEven x j (by omega))
  have hAdapted : (X : PowerSeries ℝ)^10 ∣ axialWronskian (fun j => L (B j)) :=
    poleWronskian_ten_dvd _ (fun j => X_pow_dvd_iff.mpr (hB j))
  let A : Matrix (Fin 4) (Fin 4) ℝ := Matrix.of fun i j => B.repr (b j) i
  have hOriginal : (fun j => L (b j)) = fun j => ∑ i, A i j • L (B i) := by
    funext j
    have h := congrArg L (B.sum_repr (b j))
    simpa only [A, Matrix.of_apply, map_sum, map_smul] using h.symm
  rw [hOriginal, axialWronskian_linearCombination]
  exact dvd_mul_of_dvd_left hAdapted _

/-- The formal PDE and graph boundary condition propagate from coordinate
directions to every linear combination for the even-jet recurrence. -/
theorem pole_even_jet_recurrence_of_formal_pde_on_basis
    {V : Type*} [AddCommGroup V] [Module ℝ V] {n : ℕ}
    (b : Module.Basis (Fin n) ℝ V) (U : V →ₗ[ℝ] PowerSeries (PowerSeries ℝ))
    {k : ℝ} {H : PowerSeries ℝ} (hH : H.constantCoeff = 0)
    (hPde : ∀ i, SolvesFormalPoleHelmholtz k (U (b i)))
    (hGraph : ∀ i, formalPoleGraphRestriction (U (b i)) H = 0)
    (x : V) (j : ℕ) (hLow : ∀ i < 2*j, coeff i (coeff 0 (U x)) = 0) :
    coeff (2*j) (coeff 0 (U x)) = 0 := by
  let K (a : ℕ) : V →ₗ[ℝ] PowerSeries ℝ := ((coeff a).restrictScalars ℝ).comp U
  have hK (a : ℕ) (y : V) : K a y = coeff a (U y) := rfl
  let D : Module.End ℝ (PowerSeries ℝ) := PowerSeries.derivative.toLinearMap
  let P : Module.End ℝ (PowerSeries ℝ) := D ^ 2 + k ^ 2 • 1
  have hP (f : PowerSeries ℝ) : P f = poleAxialHelmholtz k f := by
    rw [poleAxialHelmholtz]
    simp only [P, pow_two, LinearMap.add_apply, Module.End.mul_apply,
      LinearMap.smul_apply, Module.End.one_apply, D]
    rfl
  have hRec (a : ℕ) (y : V) :
      (4 * ((a : ℝ)+1)^2) • K (a+1) y = -poleAxialHelmholtz k (K a y) := by
    let R := (4 * ((a : ℝ)+1)^2) • K (a+1) + P.comp (K a)
    have hR (z : V) : R z = (4 * ((a : ℝ)+1)^2) • K (a+1) z +
        poleAxialHelmholtz k (K a z) := by simp only [R, LinearMap.add_apply,
          LinearMap.smul_apply, LinearMap.comp_apply, hP]
    have hZero : R = 0 := by
      apply b.ext
      intro i
      rw [hR, hK, hK, (hPde i).radial_recurrence a, neg_add_cancel, LinearMap.zero_apply]
    exact eq_neg_iff_add_eq_zero.mpr (by rw [← hR, hZero, LinearMap.zero_apply])
  let S : PowerSeries ℝ →ₗ[ℝ] PowerSeries ℝ :=
    (substAlgHom (HasSubst.of_constantCoeff_zero' hH)).toLinearMap
  have hS (f : PowerSeries ℝ) : S f = f.subst H :=
    congrFun (coe_substAlgHom (HasSubst.of_constantCoeff_zero' hH)) f
  let G : V →ₗ[ℝ] ℝ := ∑ a ∈ Finset.range (j+1),
    (coeff j).comp ((LinearMap.mulLeft ℝ (X ^ a)).comp (S.comp (K a)))
  have hG (y : V) : G y = coeff j (formalPoleGraphRestriction (U y) H) := by
    simp only [G, LinearMap.sum_apply, LinearMap.comp_apply, LinearMap.mulLeft_apply, hS, hK,
      formalPoleGraphRestriction, coeff_mk, map_sum]
  have hGraphZero : G = 0 := by
    apply b.ext
    intro i
    rw [hG, hGraph i, map_zero, LinearMap.zero_apply]
  apply pole_even_coefficient_eq_zero_of_radial_recurrence (g := fun a => K a x)
    (fun a => hRec a x) hH hLow
  have h := congrArg (fun Q : V →ₗ[ℝ] ℝ => Q x) hGraphZero
  simpa only [hG, formalPoleGraphRestriction, coeff_mk, LinearMap.zero_apply, hK] using h

/-- The Wronskian of the four original axial Taylor series vanishes to
order at least ten for a shared formal rotational Dirichlet graph. -/
theorem poleWronskian_ten_dvd_of_four_formal_pde
    (f : Fin 4 → PowerSeries (PowerSeries ℝ)) {k : ℝ} {H : PowerSeries ℝ}
    (hH : H.constantCoeff = 0)
    (hPde : ∀ i, SolvesFormalPoleHelmholtz k (f i))
    (hGraph : ∀ i, formalPoleGraphRestriction (f i) H = 0) :
    (X : PowerSeries ℝ)^10 ∣ axialWronskian (fun j => coeff 0 (f j)) := by
  let b := Pi.basisFun ℝ (Fin 4)
  let U := b.constr ℝ f
  let L := ((coeff 0).restrictScalars ℝ).comp U
  have hU (i : Fin 4) : U (b i) = f i := Module.Basis.constr_basis b ℝ f i
  have hL (i : Fin 4) : L (b i) = coeff 0 (f i) := by
    change coeff 0 (U (b i)) = _
    rw [hU]
  have h := poleWronskian_ten_dvd_of_even_jet_recurrence b L (fun x j _ hLow =>
    pole_even_jet_recurrence_of_formal_pde_on_basis b U hH
      (fun i => by rw [hU]; exact hPde i) (fun i => by rw [hU]; exact hGraph i) x j hLow)
  simpa only [hL] using h

/-- A shared formal rotational Dirichlet graph also forces a nonzero
coefficient direction in the kernel of the axial jet through degree six. -/
theorem exists_nonzero_sixJet_kernel_of_formal_pde_on_four_basis
    {V : Type*} [AddCommGroup V] [Module ℝ V]
    (b : Module.Basis (Fin 4) ℝ V) (U : V →ₗ[ℝ] PowerSeries (PowerSeries ℝ))
    {k : ℝ} {H : PowerSeries ℝ} (hH : H.constantCoeff = 0)
    (hPde : ∀ i, SolvesFormalPoleHelmholtz k (U (b i)))
    (hGraph : ∀ i, formalPoleGraphRestriction (U (b i)) H = 0) :
    ∃ x : V, x ≠ 0 ∧ ∀ n ≤ 6, coeff n (coeff 0 (U x)) = 0 := by
  let : Module.Finite ℝ V := b.finiteDimensional_of_finite
  let c (n : ℕ) : V →ₗ[ℝ] ℝ := (coeff n).comp (((coeff 0).restrictScalars ℝ).comp U)
  have hDim : 3 < Module.finrank ℝ V := by
    rw [Module.finrank_eq_card_basis b, Fintype.card_fin]
    decide
  exact exists_nonzero_sixJet_kernel hDim c (fun x j _ =>
    pole_even_jet_recurrence_of_formal_pde_on_basis b U hH hPde hGraph x j)

end InverseScattering
