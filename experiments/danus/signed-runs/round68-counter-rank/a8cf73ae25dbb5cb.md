---
fact_id: a8cf73ae25dbb5cb
problem_id: single-wave-uniqueness
author: audit-high2
predecessors: [a4514a0d489c5f77, 7ee1e76b2ec7b3ee, 22ad8962e419e2f3]
glossary_introduces: {}
external_refs: []
---

## statement
Rank-one limiting pressure Hessian at a nonumbilic point: classification of the actual leading jet of the other phase for shrinking positive gaps. In R^3 let I_j be bounded connected nonempty smooth sound-soft obstacles with connected exteriors in a compact smooth normal-graph family, k_j in a compact positive interval, d_j real unit directions. Suppose arbitrary bounded smooth connected O_j with connected exteriors strictly enclose cl I_j, and for each j both obstacles have the same full complex scattered far field for the same single plane exp(i k_j d_j.x), with outgoing corrections. Suppose h_j=min distance between walls tends to zero and take any subsequence with inner data and nearest inner points converging. Let q be the exterior normal derivative of the limiting inner total field, and B its tangential Hessian at the limit point. Assume rank B=1 and the limiting inner wall is nonumbilic there. By a4514a0d489c5f77, tr B is nonzero and B/tr B is real positive semidefinite. Use orthonormal Euclidean tangent graph coordinates (x,y) along respectively its image and kernel. The FIRST nonzero homogeneous term of Im(6q/tr B) has one of just two forms, with a nonzero real constant c:
  c x^(3l-1), l>=2, or c y x^(3l-1), l>=1.
The latter is possible only when the x direction is principal for the limiting inner surface. In particular even in the principal nonumbilic case the leading term has degree at most one in the null coordinate y, order four is impossible and a cubic must be proportional to y x^2. No uniform bounds on O_j are required. These are necessary conditions and do not assert attainability.

## proof
Use the local positive-gap result a4514a0d489c5f77 and its proof. In convergent orthonormal frames at nearest inner points write unscaled Euclidean coordinates (X,z), X=(x,y), with positive exterior normal z-axis, and flatten by z=psi_j(X)+s, where psi_j(0)=0 and grad psi_j(0)=0. The inner totals in these charts converge smoothly up to s=0. Multiply by the same fixed complex constant 6/tr B throughout, denote the resulting real and imaginary fields by A_j,C_j, and their limits by A,C. Both fields vanish on the whole outer wall by Rellich uniqueness. Suppress the index on h_j.

Put F_j=A_j/s, with smooth one-sided values at the wall. The nearest-point calculation of a4514a0d489c5f77 gives
 F_j(0,0)=h^2+o(h^2), grad_X F_j(0,0)=O(h^2), Hess_X F_j(0,0) -> diag(6,0), (F_j)_{ss}(0,0) -> -2.
Indeed in normal coordinates the normal first derivative of the quotient at the wall is minus half the parallel mean curvature sum times the pressure, and the second derivative tends at the center to minus a third of the limiting pressure Laplacian. Vanishing of the quotient and both tangential derivatives at (0,h) gives the first two assertions by Taylor, using only the trace 6, not invertibility. At the origin the vertical line is the normal, and the wall value of the vertical quotient is the rescaled normal pressure's real part divided by sqrt(1+|grad psi_j|^2), preserving these conclusions.

Take small fixed s0>0 and then a sufficiently small fixed tangent disk. On its product with [0,s0], for all large j, (F_j)_{ss}<-1 and F_j(X,s0)<0 by the limiting Taylor data. On the connected wedge |y|<=|x| in the disk, including 0, F_j(X,0)>=c0(h^2+x^2) for some c0>0 by the displayed expansion, shrinking the disk to control the O(h^2)|X| and Taylor remainder. Hence there is a unique simple positive root of F_j below s0 on this wedge, varying continuously and taking value h at 0. Its entire graph belongs to the outer wall. Indeed the intersection is relatively closed and nonempty, and relatively open since the wall is contained in the regular real zero surface and has the same dimension. For every fixed nonzero X in the wedge the limiting quotient F=A/s has a unique simple positive root there by the same bounds. Passing to this limit gives zero of C on the limiting positive graph. This supplies both signs of x, without a uniform chart on the enclosing walls.

By a4514a0d489c5f77 the limiting imaginary pressure vanishes through order two. Its first nonzero order n is finite by the argument of 7ee1e76b2ec7b3ee: flat pressure and zero Dirichlet trace would give a flat projected field by Cauchy recursion, and odd reflection in normal coordinates with the divergence coefficients and volume density reflected evenly gives a Lipschitz uniformly elliptic equation with bounded potential. Strong unique continuation would force a zero real projection throughout the exterior, impossible for the nonzero plane incident wave plus a decaying correction. The factor converting normal to vertical pressure is 1 at 0. In the limiting flattened coordinates write psi=lim psi_j and T its quadratic term. Each field W=A,C satisfies
 Delta W=2 grad psi.grad W_s+(Delta_X psi) W_s-|grad psi|^2 W_ss-k^2 W
with tangential gradients. Therefore the lowest nonzero homogeneous terms are odd harmonic polynomials by Taylor recursion from zero trace and the leading pressure terms. Write at fixed bounded coordinates, as t tends to zero through positive values,
 t^(-3) A(tX,ts)=U+t A1+O(t^2), U=s(3x^2-s^2),
 t^(-n-1) C(tX,ts)=V+t C1+O(t^2),
where V has degree n+1 and A1,C1 are the next homogeneous terms. These are now fixed limiting fields, not the moving sequence.

For x nonzero and |y|<|x| the positive root of the first scaled field in the wedge tends to sqrt(3)|x| by simplicity and uniqueness. The second field vanishes there. Hence V vanishes on open parts of BOTH planes s=+-sqrt(3)x, thus on the full planes by polynomial identity. Since s divides V too, V=U R with R polynomial even in s. Subtract R times the first scaled field from the second at the common root, divide by t, and pass to the limit. C1-R A1 vanishes on both planes, so its even part in s vanishes there too.

For W=U,V the even part of the next term is W1+T W_s, where W1 is the even harmonic polynomial with trace -T W_s(X,0). Indeed the Laplacian of this even part must equal Delta(T W_s) by the flattened equation one order higher, with zero trace. On the planes V_s-R U_s=U R_s=0, whence V1=R U1 there. Use the algebraic formula in Step 3 of 22ad8962e419e2f3, with D=(Hess T):Hess_X:
 W1=-T W_s+s(grad T.grad W+(Delta_X T)W/2) - (s/2) integral_0^s u D W(X,u) du.
This follows by trace and Laplacian: the first two terms together have Laplacian 2s DW, canceled by the last using harmonicity. Thus on s^2=3x^2 the integral for V equals R times that for U, namely R s^3 D(3x^2)/3. Also integral_0^s u Delta_X V(X,u) du = -s V_s+V=2s^3 R there. Consequently
 integral_0^s u D0 V(X,u) du=0, D0=D-T_xx Delta_X=2b partial_xy+c0' partial_yy,
where b=T_xy, c0'=T_yy-T_xx are not both zero, and b=0 exactly in the principal case. Only the polynomial formula of the predecessor was needed, not any real seam hypothesis.

Expand V=sum_{m=0}^M y^m P_m(x,s), P_M nonzero. The top coefficient is planar homogeneous harmonic and odd in s, hence proportional to Im (x+i s)^L with L=n+1-M>=1. It vanishes on the planes so 3 divides L. For x>0 and s=sqrt(3)x write z=x+i s, with z^L real nonzero. If b is nonzero and M>=1, the y^(M-1) coefficient in the D0 integral forces integral_0^s u partial_x P_M(x,u) du=0. But up to its nonzero scalar this equals
 -s Re z^L+Im z^(L+1)/(L+1)=-L s Re z^L/(L+1) != 0.
If b=0 and M>=2, the y^(M-2) coefficient forces integral_0^s u P_M(x,u) du=0. Up to the same scalar this equals
 -s Re z^(L+1)/(L+1)+Im z^(L+2)/((L+1)(L+2))=-L x s Re z^L/((L+1)(L+2)) != 0.
Thus M=0 in the nonprincipal case and M<=1 in the principal case. All remaining coefficients are separately planar harmonic and vanish on the planes, so have degrees divisible by three when nonzero. Consecutive degrees cannot both do so. Differentiation at s=0 and n>=3 give the asserted two forms.
