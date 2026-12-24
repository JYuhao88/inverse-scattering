module

public import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Tactic.Linarith

/-! The final real inequalities for the screened single-layer estimate.
The variables x and y include the square roots of the masses of the two
measures. The kernel enclosures and the PDE estimates are separate inputs. -/

public section
set_option autoImplicit false

namespace InverseScattering.YukawaCapacity

theorem quadraticLoss (x y : ℝ) :
    (24455/100000) * x^2 + 2*(12375/100000)*x*y + (153/1000)*y^2 ≤
    (383/1000) * (x^2 / (129/100) + y^2 / (859/1000)) := by
  linarith only [sq_nonneg (200*x - 473*y), sq_nonneg x, sq_nonneg y]

theorem coercivity {E x y j h : ℝ}
    (hnorm : x^2 / (129/100) + y^2 / (859/1000) ≤ E)
    (hkernel : E - j - (357/800)*h ≤
        (24455/100000) * x^2 + 2*(12375/100000)*x*y + (153/1000)*y^2) :
    (617/1000) * E ≤ j + (357/800)*h := by
  linarith [quadraticLoss x y]

theorem capacityBound {E x y j h C : ℝ} (hE : 0 ≤ E)
    (hnorm : x^2 / (129/100) + y^2 / (859/1000) ≤ E)
    (hkernel : E - j - (357/800)*h ≤
        (24455/100000) * x^2 + 2*(12375/100000)*x*y + (153/1000)*y^2)
    (hplane : j^2 + h^2 ≤ (1855/1000) * E)
    (hdual : C^2 ≤ (2675/1000) * E) :
    C < 791/200 := by
  have hc := coercivity hnorm hkernel
  have hm := mul_nonneg (sub_nonneg.mpr hc)
    (show 0 ≤ j + (357/800)*h + (617/1000)*E by linarith)
  have hq : ((617/1000)*E)^2 ≤ (1+(357/800)^2)*(1855/1000)*E := by
    linarith only [hm, sq_nonneg (h - (357/800)*j), hplane]
  by_contra hnot
  have hC : 791/200 ≤ C := le_of_not_gt hnot
  have hb : (791/200 : ℝ)^2 ≤ (2675/1000) * E := by
    linarith only [hdual, mul_nonneg (sub_nonneg.mpr hC)
      (show 0 ≤ C + 791/200 by linarith)]
  have hp := mul_nonneg (sub_nonneg.mpr hb) hE
  linarith only [hp, hb, hq]

end InverseScattering.YukawaCapacity
