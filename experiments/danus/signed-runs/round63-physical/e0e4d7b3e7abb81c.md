---
fact_id: e0e4d7b3e7abb81c
problem_id: single-wave-uniqueness
author: audit-physical-sixty-three
predecessors: [164b1d564352d659, 590d54138c739116, 185cc40f83751bc8]
glossary_introduces: {}
external_refs: []
---

## statement
Three-phase single-incidence exclusion by a reference wall and its radiated field. In R³ let D,O be different bounded connected smooth nonempty domains with connected exteriors. Use coordinates scaled by k>0 so k=1, fixed real unit d, p=exp(id·x), zero total Dirichlet boundary values and outgoing Sommerfeld corrections. Put U=p+s for D, q=∂ν U with obstacle outward normal ν, j=Im(conj(s)∇s), s(rω)~exp(ir)A(ω)/r. Define for compact L and unit a, h_L(v)=max_{x∈L}v·x,
 B(a,L)=2∫_{S²}h_L(ω−a)|A|² dSω −8π Re A(d)
       −∫_{∂D}(x·ν)|q|² +2∫_{∂D}((a−d)·x) j·ν .
Here j·ν=d·ν−Im(conj(p)q) on the wall. Choose ANY orthonormal frame n₁,n₂,n₃ with n_i·d=1/√3 and put a_i=d−2n_i/√3; let Bm(L) be the mean of the three B(a_i,L). Write c=8/5^(4/3) and
 H(R)=(4π/3)[8R²/(3√c)−4R/(3c)] .
If the full complex far fields match, let G be the unbounded common exterior component, K=R³ minus G, R=(3|K|/(4π))^(1/3), Q=int K minus cl D, and X=∫G |∇ min(1,|s|)|². Then
 Bm(K)≥2∫Q |U|²/3 +4∫Q |s|²/3 + X + (16/9)|K|²/(c R² X+4|K|/3).
The last two terms together are ≥H(R). In particular using only D and this one incident, set
 L_D={x: ∫_{∂D} |q(y)|/(4π|x−y|) dS_y ≥1},  V=4π⁴/3,
 R₀=(3(|D|+2.008V)/(4π))^(1/3).
If O is not contained in D, it is necessary that
             Bm(L_D) > H(R₀)+(28/15)V.
Thus failure excludes every protruding competitor, and when |D|≤2.008V gives uniqueness against every O. No assumption on multiplicity, wall contact angles, convexity or sign of x·ν is imposed.

## proof
By exterior Rellich and unique continuation U equals the second total field on G. Thus U vanishes continuously on ∂G, which lies on the physical walls. K is compact with null boundary and is the closure of its interior since at every frontier point at least one closed obstacle is present. U∈H¹_0(Q) by cutting off small values separately in each real component; U and the gradient are bounded on this bounded region. The two real phases are independent on every nonempty connected room of Q by propagation in the connected exterior of D and the oscillation of p along d at infinity.

The physical zero extension of U across D satisfies (Δ+1)U=q δ_{∂D} distributionally. The zero-extended total minus p is the negative outgoing single layer of q, by uniqueness of the full-space outgoing problem. Thus ∫_{∂D}conj(p)q=−4π A(d), and ∂G⊂L_D because |s|=1 there. The Newton potential defining L_D is continuous by local integrability on a smooth compact surface and decays. Its minimum on K is ≥1 by the minimum principle for superharmonic functions on int K (or by harmonicity off ∂D, where the layer already has modulus one). Thus K⊂L_D.

For a unit vector a let ψ(x)=min_{y∈K}(a·y+|x−y|). It is globally 1-Lipschitz and equals a·x on K. In G every differentiability point has |∇ψ|=1, by any minimizing cone touching from above. At infinity ψ(rω)=r−h_K(ω−a)+O(1/r) uniformly. The real vector field
 Z=2 Re[(x·∇conj(s)+conj(s)+iψ conj(s))∇s]−x(|∇s|²−|s|²)
has divergence |∇s|²+|s|²−2∇ψ·j=|∇(e^{−iψ}s)|² a.e. outside D, using Helmholtz, div j=0 and the unit gradient property on G and int K. At the outer sphere
 Z·ω=r|∂r s−is|²−r|∇tan s|²+2Re(conj(s)∂r s)+2(r−ψ)j·ω .
Here ∇tan is the spatial tangential gradient. By the outgoing expansion with first derivatives (also immediate from the single layer) only the last term survives integration in the limit, giving 2∫h_K(ω−a)|A|². On ∂D, s=−p, ∇s=qν−idp, hence
 Z·ν=(x·ν)|q|²−2 Re(conj(p) q)−2((a−d)·x) j·ν.
The divergence theorem on the physical truncated exterior, with inner normal −ν and Lipschitz ψ, gives
 B(a,K)=∫_{R³ minus cl D}|∇(e^{−iψ}s)|².
In Q, write M=∫Q|U|², I=∫Q conj(p)U. Testing the weak equation with U and x_j U and integrating by parts gives ∫Q|∇U|²=M, ∫Q conj(U)∇U=0 and ∫Q conj(p)∇U=id I. Thus ∫Q j=d(|Q|−2 Re I) and ∫Q(|∇s|²+|s|²)=2M+2(|Q|−2 Re I). For all three a_i, 1−a_i·d=2/3 and |a_i|=1. This gives exactly (2/3)M+(4/3)∫Q|s|² for the Q contribution, including empty Q.

On G take v_i=−e^{−iψ_i}s and on K put v_i=exp(i(2/√3)n_i·x). These functions are locally Lipschitz: the boundary values agree, exterior s has a smooth local extension at ∂D and is smooth elsewhere nearby on the exterior side. On a segment from one side to the other compare values at a crossing point. The modulus is common and decays, and the energies are finite by the identity just proved. Apply the pre-truncation conclusion of signed fact 164b1d564352d659 with b=2/√3. It gives the stated X bound on G and H(R) by AM-GM. The domains of integration partition the physical exterior up to null sets.

If O is not contained in D, it has an open part outside cl D by smooth regular openness, so Q contains a room. By signed fact 590d54138c739116 on the double Dirichlet eigenvalue its volume exceeds 2.008V. On the same room signed fact 185cc40f83751bc8 gives ∫|s|²>(7/5)V. Thus R>R₀>3, H is increasing there, and the Q cost exceeds 28V/15. The support functions increase on passing from K to L_D. If a different O is contained in D, reversing roles gives a nonempty room inside D, impossible when |D|≤2.008V.
