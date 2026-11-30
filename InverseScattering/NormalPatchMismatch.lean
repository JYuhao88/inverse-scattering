module

public import InverseScattering.PositiveOrbitPolynomial
public import InverseScattering.ShellMatching

/-! # Monodromy along fibers over an open spatial patch -/

public section

open Set

set_option autoImplicit false

namespace InverseScattering

/-- A complex disk continuation of a real spatial fiber. The real window
records where the continued function represents the physical field. The
orbit condition only asks for zeros obtained from a zero trace on the wall. -/
structure PositiveOrbitWallFiber (u : Space3 → ℂ) (wall : Set Space3) where
  fiber : ℝ → Space3
  window : Set ℝ
  continuation : ℂ → ℂ
  center : ℂ
  orbitCenter : ℂ
  radius : ℝ
  a : ℝ
  b : ℝ
  β : ℝ
  m : ℕ
  l : ℕ
  analytic : AnalyticOnNhd ℂ continuation (Metric.ball center radius)
  windowInDisk : ∀ t ∈ window, (t : ℂ) ∈ Metric.ball center radius
  agrees : ∀ t ∈ window, continuation (t : ℂ) = u (fiber t)
  a_pos : 0 < a
  b_pos : 0 < b
  m_pos : 0 < m
  irrational : Irrational β
  orbitInSmallerBall : dist orbitCenter center + (a + b) < radius
  orbitZeros : EqOn u 0 wall → ∀ n : ℕ,
    continuation (orbitCenter + ((a : ℂ) * (radialMonodromyMultiplier β ^ n) ^ m +
      (b : ℂ) * (radialMonodromyMultiplier β ^ n) ^ l)) = 0

/-- A zero wall trace gives a zero field on the fitted part of the fiber by
the complex identity theorem on its disk. -/
theorem PositiveOrbitWallFiber.eqOn_zero_image_window
    {u : Space3 → ℂ} {wall : Set Space3} (F : PositiveOrbitWallFiber u wall)
    (hWall : EqOn u 0 wall) : EqOn u 0 (F.fiber '' F.window) := by
  have hZero := eqOn_zero_of_positive_two_term_irrational_orbit F.analytic F.a_pos F.b_pos
    F.m_pos F.irrational F.orbitInSmallerBall (F.orbitZeros hWall)
  rintro x ⟨t, ht, rfl⟩
  exact (F.agrees t ht).symm.trans (hZero (F.windowInDisk t ht))

/-- If matching far fields would produce positive orbit zeros on fibers
covering an open patch of the inner exterior, the fields cannot match.
No individual fiber needs to escape to infinity or stay in the exterior
outside its fitted window. -/
theorem farField_ne_of_outer_wall_positive_two_term_irrational_orbit_on_patch
    {k R : ℝ} {d : UnitSphere3} {Di Do P : Set Space3}
    {u v si so : Space3 → ℂ} {ai ao : UnitSphere3 → ℂ}
    (hk : 0 < k) (hR : 0 ≤ R) (hOpen : IsOpen Do) (hInclude : Di ⊆ Do)
    (hConnIn : IsPreconnected (closure Di)ᶜ)
    (hConnOut : IsPreconnected (closure Do)ᶜ)
    (hTail : {x | R < ‖x‖} ⊆ (closure Do)ᶜ)
    (hAccessible : frontier Do ⊆ closure (closure Do)ᶜ)
    (hu : SoundSoftPlaneWaveField k d Di u si ai)
    (hv : SoundSoftPlaneWaveField k d Do v so ao)
    (hPopen : IsOpen P) (hPnonempty : P.Nonempty) (hPext : P ⊆ (closure Di)ᶜ)
    (hCover : ∀ x ∈ P, ∃ F : PositiveOrbitWallFiber u (frontier Do),
      x ∈ F.fiber '' F.window) :
    ai ≠ ao := by
  intro hEq
  subst ao
  have hWall := outer_zeroBoundary_of_same_farField hk hR hOpen hInclude
    hConnOut hTail hAccessible hu hv
  have hTailIn := hTail.trans (compl_subset_compl.mpr (closure_mono hInclude))
  obtain ⟨x, hxP, hxNonzero⟩ := exists_ne_zero_on_open_of_totalPlaneWave hk
    isClosed_closure.isOpen_compl hConnIn hTailIn hu.equation hu.decomposition hu.farField
    hPopen hPnonempty hPext
  obtain ⟨F, hxFiber⟩ := hCover x hxP
  exact hxNonzero (F.eqOn_zero_image_window hWall hxFiber)

end InverseScattering
