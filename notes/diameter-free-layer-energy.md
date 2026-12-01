# A diameter-free perturbation bound for the physical layer

Let \(D\subset\mathbb R^3\) be a bounded smooth sound-soft domain
with connected exterior. Normalize Newtonian capacity by
\(\operatorname{cap}(\overline B_a)=a\), and write
\(c=\operatorname{cap}(\overline D)>0\) and \(\beta=kc\).
For a finite complex measure \(\mu\) supported on \(\overline D\)
with finite absolute Newtonian energy, set
\[
 \Phi_0(x)=\frac{1}{4\pi|x|},\qquad
 G_0\mu=\Phi_0*\mu,\qquad
 \|\mu\|_{\mathcal E}=\|\nabla G_0\mu\|_{L^2(\mathbb R^3)} .
\]
Here finite absolute energy means that the double kernel
integral against \(d|\mu|(x)d|\mu|(y)\) is finite. In particular,
bounded densities on the smooth compact wall have this
property. Let
\[
 Q_k(x)=\frac{e^{ik|x|}-1}{4\pi|x|}
\]
with its continuous value \(ik/(4\pi)\) at zero. Then for
two such measures \(\mu,\nu\),
\[
 \left|\iint Q_k(x-y)\,d\mu(y)\,d\overline\nu(x)\right|
 \le (2\beta+6\beta^2+\beta^3)\,
                         \|\mu\|_{\mathcal E}\|\nu\|_{\mathcal E}.
 \tag{1}
\]
In addition,
\[
 \sup_{x\in\mathbb R^3}|(Q_k*\mu)(x)|
 \le\left(\frac{6k\sqrt c}{4\pi}
                 +\frac{6k^2c^{3/2}}{8\pi}\right)\|\mu\|_{\mathcal E}.
 \tag{2}
\]
The diameter and containing locations of the source set do
not enter these bounds.

## The equilibrium cutoff

Write \(V\) for the equilibrium potential of \(\overline D\)
for kernel \(1/|x-y|\), extended by one on the solid. It is
continuous, takes values in \([0,1]\), and solves
\(-\Delta V=4\pi\mu_{\rm eq}\), where \(\mu_{\rm eq}\) is
the positive equilibrium measure of total mass \(c\). Let
\[
 \eta=(2V-1)_+,\qquad S=\{V\ge1/2\}.
\]
The cutoff is continuous with compact support, equals one
on \(\overline D\), and takes values in \([0,1]\). The distinction
between equality on \(\overline D\) and equality on an open
neighborhood is harmless here, since the pairings are with
measures supported on \(\overline D\).

The equilibrium potential of \(S\) is \(\min(2V,1)\), so
\(\operatorname{cap}(S)=2c\). Indeed this truncation equals
one on \(S\), is harmonic off \(S\), and has the \(2c/|x|\)
coefficient at infinity. Equivalently its energy, computed
by testing \(-\Delta(2V)=8\pi\mu_{\rm eq}\) with the
truncation, is \(8\pi c\) and the truncation minimizes
Dirichlet energy for the \(S\)-constraint. This is the same
exact superlevel-capacity argument as for the
[filled envelope](filled-capacity-envelope.md#layer-bound-and-the-exact-envelope-capacity).
By isocapacitance and radial rearrangement of \(|x-y|^{-2}\),
\[
 |S|\le |B_{2c}|,\qquad
 \int_S |x-y|^{-2}\,dx\le
              \int_{B_{2c}(y)}|x-y|^{-2}\,dx=8\pi c
                   \quad (y\in\mathbb R^3).
 \tag{3}
\]
The rearrangement at a fixed \(y\) follows directly by
layer cake, since the superlevel sets of the kernel are balls
centered at \(y\). In particular it applies without connectedness
or any diameter bound on \(S\). [Newtonian isocapacitary
inequality](https://arxiv.org/pdf/1901.11309#page=2)

Test the equilibrium equation against \(\eta\) to get
\[
 2\int_{\{V>1/2\}}|\nabla V|^2=4\pi c .
\]
Thus, with \(A=\|\nabla\eta\|_2\) and \(B=\|\eta\|_2\),
\[
 A^2=8\pi c,\qquad A<6\sqrt c,\qquad B<6c^{3/2}.             \tag{4}
\]
All tests are legitimate in the homogeneous energy space:
the bounded wall density of the equilibrium measure has a
continuous trace pairing and \(V,\eta\) belong to that space.
One can also use smooth approximations of the truncation
and then pass to the limit by its Sobolev chain rule.

## Two integrations by parts in the layer difference

The identity
\[
 Q_k(r)=\frac{ik}{4\pi}\int_0^1 e^{iktr}\,dt
\]
gives the scalar radial bounds \(k/(4\pi),k^2/(8\pi)\),
\(k^3/(12\pi)\) for \(|Q_k|,|Q'_k|,|Q''_k|\),
respectively. The spatial Hessian has Frobenius norm
bounded by
\[
 \frac{k^3}{12\pi}+\frac{\sqrt2\,k^2}{8\pi r}.               \tag{5}
\]
The weak Hessian is given by the off-origin formula since
the first derivatives stay bounded near the origin and the
shrinking sphere has area tending to zero. The \(1/r\)
in (5) is locally square integrable in three dimensions.

Put \(F(x,y)=\eta(x)\eta(y)Q_k(x-y)\). Its mixed weak
first derivatives in each variable are jointly square
integrable on \(\mathbb R^3\times\mathbb R^3\).
The product rule, (3), and (5) give
\[
\begin{split}
 \|\nabla_x\nabla_yF\|_{L^2}
 &\le \frac{kA^2}{4\pi}+\frac{k^2 AB}{4\pi}
      +\frac{k^3B^2}{12\pi}
      +\frac{\sqrt2\,k^2 B}{8\pi}
           \sup_y\left(\int_S|x-y|^{-2}\,dx\right)^{1/2}\\
 &\le 2\beta+6\beta^2+\beta^3 .                             \tag{6}
\end{split}
\]
The norm on matrices in this formula is Frobenius. For the
last term, \(\eta(x)^2\le\mathbf 1_S(x)\), and the remaining
\(y\)-integral of \(\eta(y)^2\) is \(B^2\). The two cross
terms in the product rule contribute \(k^2AB/(4\pi)\)
together. Formula (4) evaluates the first term exactly,
and the next two quadratic coefficients are each bounded
by \(3\), using \(\pi>3\). The cubic coefficient is bounded
by one.

Use \(\mu=-\Delta G_0\mu\) and
\(\overline\nu=-\Delta \overline{G_0\nu}\) in the two
variables of the pairing with \(F\). After one integration
by parts in each variable, the result pairs the mixed
derivative tensor of \(F\) against the tensor product of
the two \(L^2\) gradients. For rigor, mollify the continuous
compactly supported \(F\) in both variables. The smooth
pairings converge by uniform approximation since the
measures are finite, and the mixed derivatives converge
in \(L^2\). As \(\eta=1\) on both source supports, this
calculation has the original \(Q_k\) pairing on the left.
Cauchy–Schwarz and (6) prove (1). Applying the same
duality only in \(y\) to \(\eta(y)Q_k(x-y)\), with the
gradient product rule and (4), proves (2).

## Consequence for the actual radiating density

For incident wave \(p=e^{ikd\cdot x}\), let
\(g=\partial_{\nu_D}u_D\) and put \(d\mu=g\,dS\) on
\(\partial D\). The physical outgoing single layer has
trace \(p\) on that wall, since
\(u_D=p-(\Phi_0+Q_k)*\mu\) in the exterior and the layer
is continuous. Polarization of the electrostatic energy
identity gives
\(\int (G_0\mu)\,d\overline\mu=\|\mu\|_{\mathcal E}^2\).
Pair the physical trace with \(\overline\mu\) and use
(1) and \(\eta p=p\) on the source support. If
\(a_\beta=2\beta+6\beta^2+\beta^3<1\), the result is
\[
 (1-a_\beta)\|\mu\|_{\mathcal E}^2
  \le\left|\int p\,d\overline\mu\right|
  \le\|\mu\|_{\mathcal E}\|\nabla(\eta p)\|_2
  \le (6+6\beta)\sqrt c\,\|\mu\|_{\mathcal E}.
\]
This uses the actual physical density and does not
assume invertibility of a Helmholtz single layer at the
given frequency. At \(\beta\le1/100\), in particular,
\[
 \|\nabla G_0\mu\|_2<7\sqrt c,\qquad
 \|Q_k*\mu\|_\infty<4\beta+2\beta^2<1/20 .                  \tag{7}
\]
[Physical layer and sign convention](capacity-obstruction.md#the-necessary-capacity-inequality)

For the global mass estimate, the elementary Sobolev bound
\(\|v\|_6\le(2/\sqrt3)\|\nabla v\|_2\) suffices. To see this
for compactly supported smooth \(v\), apply the one-dimensional
fundamental theorem from both ends of each coordinate line
to \(f=|v|^4\). The product bound and iterated Cauchy–Schwarz
give \(\|f\|_{3/2}\le
\tfrac12(\prod_i\|\partial_i f\|_1)^{1/3}\).
Hölder and AM–GM then give the displayed Sobolev bound,
which extends to the full homogeneous energy space.
Consequently \(\|G_0\mu\|_6<9\sqrt c\). Wherever the
scattered amplitude \(|u_D^s|>1/2\), (7) implies
\(|G_0\mu|>9/20\) and
\[
 (|u_D^s|^2-1/4)_+
 \le \tfrac14(20/9)^6|G_0\mu|^6<32\,|G_0\mu|^6 .
\]
Integration gives a global clipped scattered mass below
\(32\cdot9^6 c^3\). In particular its product with \(k^3\)
is less than \(32\cdot 9^6/100^3<18<2\pi^4/3\), the
[necessary discrepancy-chamber bound](traveling-chamber-scattered-mass.md#an-intrinsic-test-for-protruding-competitors).
