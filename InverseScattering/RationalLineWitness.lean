module

public import InverseScattering.NonanalyticWallExposure
import Mathlib.Order.Interval.Set.Infinite
import Mathlib.Topology.Algebra.Order.Archimedean

/-! # Rational coordinate lines detect a patch with open projection -/

public section

open Set
set_option autoImplicit false

namespace InverseScattering

@[expose] def rationalCoordinatePair (q : ℚ × ℚ) : ℝ × ℝ :=
  ((q.1 : ℝ), (q.2 : ℝ))

@[expose] def wallCoordinatePair (i j : Fin 3) (x : Space3) : ℝ × ℝ :=
  (x i, x j)

/-- An open part of the projected patch contains arbitrarily many distinct
rational pairs. Their lifts belong to distinct fibers and are distinct sites. -/
theorem exists_distinct_rational_fiber_sites
    {X : Type*} {S : Set X} (proj : X → ℝ × ℝ) {V : Set (ℝ × ℝ)}
    (hV : IsOpen V) (hNonempty : V.Nonempty) (hProj : V ⊆ proj '' S) (n : ℕ) :
    ∃ q : Fin n ↪ ℚ × ℚ, ∃ x : Fin n ↪ X,
      ∀ t, x t ∈ S ∧ proj (x t) = rationalCoordinatePair (q t) := by
  classical
  obtain ⟨⟨p₁, p₂⟩, hp⟩ := hNonempty
  obtain ⟨U, W, hU, hW, hp₁, hp₂, hRect⟩ := isOpen_prod_iff.mp hV p₁ p₂ hp
  obtain ⟨ε, hε, hBall⟩ := Metric.isOpen_iff.mp hU p₁ hp₁
  obtain ⟨a, ha₁, ha₂⟩ := exists_rat_btwn (sub_lt_self p₁ hε)
  obtain ⟨b, hb₁, hb₂⟩ := exists_rat_btwn (lt_add_of_pos_right p₁ hε)
  obtain ⟨s, hsW, ⟨r₂, hr₂⟩⟩ :=
    Rat.denseRange_cast.inter_open_nonempty W hW ⟨p₂, hp₂⟩
  have hab : a < b := by exact_mod_cast ha₂.trans hb₁
  let e := (Set.Ioo_infinite hab).natEmbedding
  let q : Fin n ↪ ℚ × ℚ :=
    ⟨fun t => ((e t).1, r₂), fun i j h =>
      Fin.val_injective (e.injective (Subtype.ext (congrArg Prod.fst h)))⟩
  have hq : ∀ t, rationalCoordinatePair (q t) ∈ V := by
    intro t
    have hat : (a : ℝ) < ((e t).1 : ℝ) := by exact_mod_cast (e t).2.1
    have htb : ((e t).1 : ℝ) < (b : ℝ) := by exact_mod_cast (e t).2.2
    apply hRect
    constructor
    · apply hBall
      change ((e t).1 : ℝ) ∈ Metric.ball p₁ ε
      rw [Metric.mem_ball, Real.dist_eq, abs_lt]
      constructor <;> linarith
    · change (r₂ : ℝ) ∈ W
      rwa [hr₂]
  choose x hx hxp using fun t => hProj (hq t)
  refine ⟨q, ⟨x, ?_⟩, fun t => ⟨hx t, hxp t⟩⟩
  intro i j h
  apply q.injective
  have heq : rationalCoordinatePair (q i) = rationalCoordinatePair (q j) :=
    (hxp i).symm.trans ((congrArg proj h).trans (hxp j))
  apply Prod.ext
  · have hFirst := congrArg Prod.fst heq
    change ((q i).1 : ℝ) = ((q j).1 : ℝ) at hFirst
    exact_mod_cast hFirst
  · have hSecond := congrArg Prod.snd heq
    change ((q i).2 : ℝ) = ((q j).2 : ℝ) at hSecond
    exact_mod_cast hSecond

/-- One nonvanishing observation at every rational fiber site rules out a
whole zero patch with nonempty open projection. -/
theorem not_eqOn_zero_of_rational_fiber_nonzero
    {X A : Type*} [Zero A] {f : X → A} {S : Set X} (proj : X → ℝ × ℝ)
    {V : Set (ℝ × ℝ)} (hV : IsOpen V) (hNonempty : V.Nonempty)
    (hProj : V ⊆ proj '' S)
    (hNonzero : ∀ x ∈ S, ∀ q : ℚ × ℚ, proj x = rationalCoordinatePair q → f x ≠ 0) :
    ¬ EqOn f 0 S := by
  intro hz
  obtain ⟨q, x, hx⟩ := exists_distinct_rational_fiber_sites proj hV hNonempty hProj 1
  exact hNonzero (x 0) (hx 0).1 (q 0) (hx 0).2 (hz (hx 0).1)

/-- Four-site detection on the physical wall. The graph-patch projection and
the absence of four simultaneous zeros on distinct rational coordinate lines
are explicit hypotheses. Equality of the actual far fields implies inclusion. -/
theorem subset_of_same_farField_of_no_four_rational_line_zeros
    {k R : ℝ} {d : UnitSphere3} {D C : Set Space3} {base : Space3}
    {u v su sv : Space3 → ℂ} {a : UnitSphere3 → ℂ}
    (hk : 0 < k) (hR : 0 ≤ R) (hD : IsOpen D)
    (hRegC : interior (closure C) = C) (hConn : IsPreconnected (closure C)ᶜ)
    (hb : base ∈ (closure C)ᶜ ∩ (closure D)ᶜ)
    (hTail : {x | R < ‖x‖} ⊆ connectedComponentIn ((closure C)ᶜ ∩ (closure D)ᶜ) base)
    (hCharts : HasConnectedExteriorCharts D)
    (hAccess : frontier D ⊆ closure (closure D)ᶜ)
    (hu : SoundSoftPlaneWaveField k d D u su a) (hv : SoundSoftPlaneWaveField k d C v sv a)
    (hProjection : ∀ p ∈ frontier D, ∀ W : Set Space3, IsOpen W → p ∈ W →
      W ⊆ (closure C)ᶜ → ∃ i j : Fin 3, i ≠ j ∧
      ∃ V : Set (ℝ × ℝ), IsOpen V ∧ V.Nonempty ∧ V ⊆ wallCoordinatePair i j '' (frontier D ∩ W))
    (hNoFour : ∀ i j : Fin 3, i ≠ j → ∀ (q : Fin 4 ↪ ℚ × ℚ) (x : Fin 4 ↪ Space3),
      ¬ ∀ t, x t ∈ (closure C)ᶜ ∧
        wallCoordinatePair i j (x t) = rationalCoordinatePair (q t) ∧ v (x t) = 0) :
    D ⊆ C := by
  apply subset_of_same_farField_of_no_local_nodal_patch hk hR hD hRegC hConn hb hTail
    hCharts hAccess hu hv
  intro p hp W hW hpW hWC hz
  obtain ⟨i, j, hij, V, hV, hNe, hProj⟩ := hProjection p hp W hW hpW hWC
  obtain ⟨q, x, hx⟩ := exists_distinct_rational_fiber_sites (wallCoordinatePair i j) hV hNe hProj 4
  exact hNoFour i j hij q x (fun t => ⟨hWC (hx t).1.2, (hx t).2, hz (hx t).1⟩)

end InverseScattering
