module

public import Mathlib.Topology.MetricSpace.Basic
public import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! A local growth step can be iterated without a lower bound on the initial
value. The second lemma converts the terminal amplitude to an interior ball.
The estimates for a real Helmholtz projection are inputs from the paper. -/

public section
set_option autoImplicit false

namespace InverseScattering.NodalGrowthChain

variable {X : Type*} [PseudoMetricSpace X]

theorem reach {H : Set X} {p x₀ : X} (g : X → ℝ)
    {s R C B q T : ℝ} (h₀ : x₀ ∈ H) (hx₀ : dist x₀ p < s) (hg₀ : 0 < g x₀)
    (hB : 0 ≤ B) (hC : 0 ≤ C) (hq : 1 < q) (hcost : C + B ≤ B * q)
    (hbudget : s + (C + B) * T ≤ R) (hT : 0 < T)
    (hstep : ∀ x ∈ H, dist x p < R → 0 < g x → g x < T →
      ∃ z ∈ H, dist z x ≤ C * g x ∧ q * g x ≤ g z) :
    ∃ x ∈ H, dist x p < R ∧ T ≤ g x := by
  by_contra h
  have hlt : ∀ x ∈ H, dist x p < R → g x < T := by
    intro x hx hd
    exact lt_of_not_ge (fun hge => h ⟨x, hx, hd, hge⟩)
  have hq₀ : 0 < q := lt_trans zero_lt_one hq
  have iter : ∀ n : ℕ, ∃ x ∈ H, dist x p < R ∧
      dist x p < s + B * g x ∧ q ^ n * g x₀ ≤ g x := by
    intro n
    induction n with
    | zero =>
      refine ⟨x₀, h₀, ?_, ?_, by simp⟩
      · have hn := mul_nonneg (add_nonneg hC hB) hT.le
        linarith
      · linarith [mul_nonneg hB hg₀.le]
    | succ n ih =>
      obtain ⟨x, hx, hr, hs, hl⟩ := ih
      have hp : 0 < g x := lt_of_lt_of_le (by positivity) hl
      have ht := hlt x hx hr
      obtain ⟨z, hz, hd, hqg⟩ := hstep x hx hr hp ht
      have hd' : dist z p < s + (C + B) * g x := by
        linarith [dist_triangle z x p]
      refine ⟨z, hz, ?_, ?_, ?_⟩
      · exact hd'.trans_le ((add_le_add_right
          (mul_le_mul_of_nonneg_left ht.le (add_nonneg hC hB)) s).trans hbudget)
      · have hbound : (C + B) * g x ≤ B * g z := by
          calc
            _ ≤ (B * q) * g x := mul_le_mul_of_nonneg_right hcost hp.le
            _ = B * (q * g x) := mul_assoc _ _ _
            _ ≤ B * g z := mul_le_mul_of_nonneg_left hqg hB
        linarith
      · rw [pow_succ', mul_assoc]
        exact (mul_le_mul_of_nonneg_left hl hq₀.le).trans hqg
  obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt (T / g x₀) hq
  obtain ⟨x, hx, hr, _, hl⟩ := iter n
  exact (hlt x hx hr).not_ge (((div_lt_iff₀ hg₀).mp hn).le.trans hl)

theorem innerBall {H : Set X} {p x : X} (f : X → ℝ) {R L δ : ℝ}
    (hd : dist x p + δ ≤ R) (hL : 0 ≤ L) (hbig : L * δ < f x)
    (hzero : ∀ z ∉ H, f z = 0)
    (hcontrol : ∀ z, dist z p < R → f x - f z ≤ L * dist z x) :
    Metric.ball x δ ⊆ H ∩ Metric.ball p R := by
  intro z hz
  have hδ : dist z x < δ := hz
  have hr : dist z p < R := by linarith [dist_triangle z x p]
  refine ⟨?_, hr⟩
  by_contra hn
  have ht := hcontrol z hr
  rw [hzero z hn] at ht
  linarith [mul_le_mul_of_nonneg_left hδ.le hL]

end InverseScattering.NodalGrowthChain
