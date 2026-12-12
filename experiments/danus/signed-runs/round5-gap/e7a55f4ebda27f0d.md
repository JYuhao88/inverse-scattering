---
fact_id: e7a55f4ebda27f0d
problem_id: single-wave-uniqueness
author: audit-physical-gap5
predecessors: [14d2e73fb69f63cf, c63da9488f6a20d4, 120ee383b81f6623]
glossary_introduces: {}
external_refs: []
---

## statement
A mode-data lower bound for the four-dimensional calibrated gap using the common force and torque, including a pressure-only version when the translation map is invertible.

Let k>0 and let I,O be nonempty bounded connected smooth sound-soft domains in R³ with connected exteriors, cl I in O, connected shell Q=O minus cl I. Let w=(w₁,w₂)^T be a real basis of the FULL Dirichlet eigenspace of Q at k², of dimension two. On Γ=∂O take q=∂_ν w, ν outward from O. Write F=(S⁺q₁,S⁺q₂)|_O, S⁺ the outgoing simple layer with kernel exp(ik|x−y|)/(4π|x−y|), E=span_C{F₁,F₂}. Assume the largest subspace of E invariant under all three spatial derivatives has dimension one. Use the calibrated maximum G, matrix M and nonzero scalar τ defined by c63da9488f6a20d4 with precisely this basis and k. Thus G is the maximum of the signed cross-wall quadratic difference on unit Frobenius norm symmetric 3×3 matrices orthogonal to M and the identity.

Use real Frobenius geometry on Sym₂. Define B(S)=∫Γ ν (q^T S q), C(S)=∫Γ (x×ν)(q^T S q). Use any fixed origin. Put L=||(B,C)||op, and for each real unit d set A_d(S)=((Id−dd^T)B(S),d·C(S)). Take any open ball compactly contained in O. Project in complex L² on this ball orthogonally onto the restrictions of E, writing the projector Π. Define
 D c=((1−Π) ∂_j(Fc))_{j=1,2,3},     κ=min_{real |a|=1}||Da|| / max_{real |a|=1}||Da||.
Then κ>0. Write u=κ/(1+κ²). For H in Sym₂ positive semidefinite with ||H||_F=1 and det H≥u²(tr H)² let P_H be the orthogonal projector onto H-perp. Define η as the minimum of ||A_d P_H||_HS over such H and real unit d. If L>0 then
 G ≥ 4 |τ| u² (η/L)² s_min(M)² / ||M||_F² .
These bounds require no knowledge of the stable exponential's coefficients or direction. In the case of invertible B one has the pressure-only alternative
 G ≥ (4 λ_min(W)² / |τ|) (s_min(B)/||B||op)² s_min(M)² / ||M||_F² >0,
where W_ij=Re∫_{S²} b_i conjugate(b_j), b_j(ω)=−(4π)^{-1}∫Γ exp(−ikω·x)q_j(x)dS. Here “pressure-only” refers to the directional obstruction, retaining the calibration τ,M and the two mode radiations. No universal positivity of η or universal invertibility of B is asserted.

## proof
Use the stable-line representation and the proof of c63da9488f6a20d4, including 120ee383b81f6623. There is a coefficient c=α+iβ with real independent α,β so that Fc=p_z=exp(ikz·x), z=X+iY, z·z=1 bilinear. Write δ=det[α,β]≠0. The exterior of O supports the outgoing sound-soft solution U=p_z+s with trace zero and normal trace c^T q, by the layer jump given there. A=Σ c_j b_j is its scattered far field. In particular τ=(∫|A|²)/δ and
 G≥2|τ||X|²|Y|² s_min(M)²/||M||_F².
Also M is invertible. The claim concerns real matched incidence only in its application, not in these identities for auxiliary z.

First, D c=0 but no nonzero real vector lies in its kernel. Indeed if one did, it would be complex linearly independent of c. Both basis directions would then have all derivatives in E on the ball, hence on O by analytic continuation, contradicting the specified largest invariant dimension. The two F columns are independent by injectivity of their layer map (zero interior value gives zero exterior trace, hence zero outgoing solution, and the jump and Cauchy uniqueness force zero mode). This proves κ>0. Change the scalar phase of c temporarily to make the real and imaginary parts orthogonal, by diagonalizing their two by two real Gram matrix by a rotation, and place the larger norm first. Since the images of the two parts under D have equal norm, the smaller norm is at least κ times the larger. The area |δ| and ||c||² are unchanged. Thus |δ|/||c||²≥u.

Next, B(cc^T) is parallel over C to z and z·C(cc^T)=0. This is the complex-direction extension needed here of the real generator argument in 14d2e73fb69f63cf. For any complex constant translation a orthogonal bilinearly to z, or the rotation vector field z×x, write Z for directional differentiation. It commutes with the Laplacian and kills p_z. Hence ZU=Zs is outgoing, by the exterior sphere representation (for rotations differentiate in angle, translations multiply the leading amplitude by ik a·ω). The flux ∫(U ∂_n ZU−ZU ∂_n U) across a centered enclosing sphere is zero: the outgoing-outgoing contribution vanishes by the radiation expansion; for p_z,Zs and a translation use that simultaneous translation of the sphere leaves the Green flux for p_z,s unchanged by the divergence theorem on a shell, then differentiate, using Zp_z=0. For the rotation differentiate simultaneous real rotations on this centered sphere and combine complex linearly, again using Zp_z=0. Moving the flux back to Γ gives the integral of minus the normal component of the vector field times (c^T q)². Vanishing for all such a and for the rotation proves the claims without evaluating a complex plane wave at real infinity.

Set d=X/|X|, so d·Y=0 and |X|²=1+|Y|². Even if B(cc^T)=0 we have
 ||A_d(cc^T)|| ≤ (|Y|/|X|) L ||c||².
Indeed the transverse projection of a complex multiple of z has norm at most |Y|/|X| times its full norm. For the torque use d·C=−iY·C/|X| on this input. The real operator norm is also the norm on complexifications and ||cc^T||_F=||c||².

Let J=[α,β] and take H proportional to (JJ^T)^{-1}, with unit Frobenius norm. It is admissible since det H/(tr H)²=δ²/||c||⁴. The two real matrices Re(cc^T),Im(cc^T) span H-perp since c^T H c=0 and any real unit combination of these two matrices has determinant −δ²: conjugate the corresponding traceless symmetric matrix [[a,b],[b,−a]] with a²+b²=1 by J and J^T. Each combination thus has Frobenius norm at least sqrt(2)|δ|. The column map of these matrices onto H-perp has least singular value at least that large. Consequently
 sqrt(2)|δ| η ≤ sqrt(2)|δ| ||A_d P_H||_HS ≤ ||A_d(cc^T)||,
where the last squared quantity is the sum of squares of the two column images. Combine the bounds and use |X|≥1 to get the first inequality for G.

Finally if B is invertible then W is positive definite. Otherwise a real nonzero vector a has zero radiated far field for its simple layer. Its exterior vanishes by Rellich, so its interior value is a Dirichlet solution in O with normal trace a^T q by the jump. Test against its three first derivatives by Green inside O to get B(aa^T)=0, impossible. Since b_j(−ω)=conjugate(b_j(ω)), the integrated complex Gram matrix is real and ∫|A|²=c*W c. Therefore |δ|/||c||²≥λ_min(W)/|τ|. In the preceding transverse argument discard the torque, replace L by ||B||op, and note that ||(Id−dd^T) B P_H||_HS≥s_min(B), since some real unit element of the two-plane H-perp has B-image orthogonal to d. This proves the last inequality.
