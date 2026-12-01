# An explicit contracted focal pin at six

Keep the confocal measuring core \(B\) of radius \(r_0=9/25\), the
reference ellipse disk \(F\), \(k=6\), and the body-diagonal
incidence of the [full focal-slit test](triaxial-core-k6-focal-slit.md).
For a positive contraction \(\epsilon\), write \(P_\epsilon=(1-\epsilon)F\).
The estimate below transports that test to a fixed proper subset
\(P_\epsilon\) of \(F\). It reuses the finite angular and radial
enclosures for the original slit. The new form and deformation
estimates do not solve an angular boundary problem for the contracted
pin.

## Changing the pin by a diffeomorphism

Let
\[
 \sigma(x)=\frac{x_1^2}{8+r_0^2}+\frac{x_2^2}{3+r_0^2}
                         +\frac{x_3^2}{r_0^2}.
\]
Take \(\chi=1\) for \(\sigma\le99/100\) and \(\chi=0\) for
\(\sigma\ge199/200\). On the intervening interval use
\(1-3t^2+2t^3\), with \(t\) the affine coordinate taking the two
endpoints to 0 and 1. It is \(C^1\), has values in \([0,1]\), and its
derivative with respect to \(\sigma\) has modulus at most 300.
Define
\[
 \Phi_\epsilon(x)=x-\epsilon\chi(\sigma(x))(x_1,x_2,0).
\]
Throughout \(F\), \(\sigma\le8/(8+r_0^2)<99/100\), so
\(\Phi_\epsilon(F)=P_\epsilon\). The map is the identity near and
outside \(\partial B\). On the support of its perturbation,
\(\lvert x'\rvert<3\) and \(\lvert\nabla\sigma\rvert\le2/r_0\),
so \(\|D\Phi_\epsilon-I\|\le6000\epsilon=:\vartheta\). When
\(\vartheta<1\), the inverse exists globally by the contraction
mapping theorem and the map restricts to a bi-Lipschitz
diffeomorphism of \(B\) onto itself.

Use the trace-zero affine classes and minimum energies \(m_F,m_{P_\epsilon}\)
from the [pinned core test](pinned-core-energy.md). Pullback by
\(\Phi_\epsilon\) identifies the class for \(P_\epsilon\) with the one
for \(F\), including the same outer trace \(f\). Denote the pulled-back
form by \(q_\epsilon\) and the original shifted energy by \(q\).
For \(0\le\vartheta\le1/10\), the eigenvalues of the pulled-back
gradient coefficient matrix lie between
\((1-\vartheta)^3/(1+\vartheta)^2\) and
\((1+\vartheta)^3/(1-\vartheta)^2\), within \(7\vartheta\) of 1.
The volume factor lies within \(4\vartheta\) of 1. It follows that
\[
 |(q_\epsilon-q)(v,w)|
       \le\delta\|v\|_{H^1(B)}\|w\|_{H^1(B)},\qquad
                   \delta=144(6000\epsilon).
\]
Here \(36\cdot4=144\) bounds the change to the mass part. The original
slit has \(\lambda_1\ge\pi^2/r_0^2>76\), so \(q(v)\ge
\tfrac12\|v\|_{H^1}^2\) on the zero-outer-trace pinned space.
For \(\delta<1/20\) the pulled-back form is also coercive.
For the full-slit minimizer \(V_F\) and a homogeneous
pinned test \(w\), \(q(V_F,w)=0\). Thus
\[
 \begin{split}
 q_\epsilon(V_F+w) \ \ge\ m_F(f)-\delta\|V_F\|_{H^1}^2
  -2\delta\|V_F\|_{H^1}\|w\|_{H^1}
                  +(1/2-\delta)\|w\|_{H^1}^2 .
 \end{split}
\]
Minimizing the scalar quadratic gives
\[
 m_{P_\epsilon}(f)\ge m_F(f)-2\delta\|V_F\|_{H^1}^2 .
\]

## Let the negative tail pay for its deformation

For each real unit phase, split the full-slit solution into
\(V_F=V_{\rm lo}+V_{\rm hi}\) at \(\tau=38\). Use the same split
of its measured scalar defect \(Q_F=Q_{\rm lo}+Q_{\rm hi}\).
In the high block the radial shifted potential
\(4r^2\tau-36r^4-4\eta\) is positive. Integration by parts in the
radial equation gives
\[
 q(V_{\rm hi})\ge
      \int_0^{r_0}\sqrt{D(r)}
               \|\partial_rV_{\rm hi}(r,\cdot)\|_2^2\,dr,\qquad
 D(r)=(r^2+8)(r^2+3).
\]
In detail, for a separated branch \(v\) the boundary quantity
\(\sqrt D(r_0)v(r_0)v'(r_0)\) equals the sum of this radial
energy and the integral of its nonnegative potential
\((4r^2\tau-36r^4-4\eta)|v|^2/\sqrt D\). The outer conormal
diagonalizes that boundary quantity, so the inequality holds on
finite sums. The full high-block inequality follows by convergence
of the projected slit solutions in \(H^1\), using smooth boundary
data and coercivity as in the [slit calculation](triaxial-core-k6-focal-slit.md#modal-sign-and-interval-reduction).
The actual physical boundary flux in this block is nonpositive
because its wall-started branch \(S\) has \(S(r_0)<0<S'(r_0)\).
Consequently \(q(V_{\rm hi})\le -Q_{\rm hi}\).

The confocal volume Jacobian is
\[
 r^2\sqrt {D(r)}
 \left(\frac{\omega_1^2}{r^2+8}+
       \frac{\omega_2^2}{r^2+3}+\frac{\omega_3^2}{r^2}\right)\le6 .
\]
Use the zero angular trace at \(r=0\), Cauchy–Schwarz in \(r\), and
\(\sqrt D\ge4\). The volume mass of the high filling is bounded
by \(3r_0^2/4<1/10\) times its radial energy. Hence
\[
 \|V_{\rm hi}\|_{H^1}^2
     =q(V_{\rm hi})+37\|V_{\rm hi}\|_2^2
     \le5(-Q_{\rm hi}).
\]
If the low block has squared \(H^1\) norm at most \(L\) in every
phase, then
\(\|V_F\|_{H^1}^2\le2L+10(-Q_{\rm hi})\). Substitution leaves
\[
 Q_{P_\epsilon}\le
 Q_{\rm lo}+4\delta L+(1-20\delta)Q_{\rm hi}
 \le Q_{\rm lo}+4\delta L .
\]
Thus the uncomputed tail does not enter the final deformation
budget.

## A finite low-block budget

For a low mode put \(p_Y(r)=36r^4-4\tau r^2+4\eta\).
The angular bounds give \(-99\le\tau<38\). The slit zero-count
argument gives \(R_D(r)>0\) for \(0<r\le r_0\). In the increasing
coordinate \(t=\int_0^r D^{-1/2}\), the equation is
\(R_{D,tt}+p_Y R_D=0\), with initial derivative \(\sqrt{24}\).
Use the following pointwise bounds on
\(\lvert R_D(r)/R_D(r_0)\rvert\).

- For \(\eta\le-14\), \(p_Y\le36r_0^4+396r_0^2-56<0\).
  The branch is increasing, giving the bound \(M_Y=1\).
- For \(\eta\ge5\), \(p_Y\ge20-152r_0^2>0\).
  The branch is concave in \(t\), so \(R_D(r)\le\sqrt{24}\,t\le r_0\).
  Use \(M_Y=r_0/R_D(r_0)\).
- The remaining tests in the checker enclose \(-15<\eta<6\).
  Then \(\lvert p_Y\rvert<120\) and \(D\ge24\). In the first-order
  system for \((R_D,R_D'/3)\), the row sums in modulus are at most
  \(3\), since \(\lvert D'/(2D)\rvert<1\) and \(\lvert p_Y\rvert/D<5\).
  The initial state is \((0,1/3)\), so Grönwall gives
  \(\lvert R_D(r)\rvert\le e^{3r_0}/3<3\), using \(e<3\).
  Use \(M_Y=3/R_D(r_0)\).

If \(b_Y\) is the complex physical core trace coefficient of that
mode, its real unit phase has modulus at most \(\lvert b_Y\rvert\).
The volume Jacobian bound and angular orthonormality give
\[
 \|V_{\rm lo}\|_2^2\le6r_0\sum_Y |b_Y|^2 M_Y^2.
\]
Use the diagonal outer normal pairing for \(q(V_{\rm lo})\) and
\(\sqrt D(r_0)<6\). An upper budget for \(\|V_{\rm lo}\|_{H^1}^2\)
is therefore
\[
 L=\sum_{\tau<38}|b_Y|^2
      \left(6\left|\frac{R_D'(r_0)}{R_D(r_0)}\right|
                           +222r_0M_Y^2\right).
\]
All quantities in this finite expression are already enclosed
by the low-mode slit transfer. The only added arithmetic is the
sum for \(L\). Arb gives \(L<39708\) and
\(\lambda_{\max}(Q_{\rm lo})<-709.8386\). The default contraction
\(\epsilon=1/250000000=4\cdot10^{-9}\) gives the certified
phase-uniform shifted defect \(Q_{P_\epsilon}<-150\) (the direct
upper enclosure is below \(-160.92\)).

    python experiments/certify_triaxial_core_k6_partial_slit.py

By the measured core test this rules out a comparator containing
the contracted disk. The strict sign persists for the sufficiently small
affine-radial deformations because the measuring-core Cauchy data
converge and the pinned filling is fixed and bounded. It also gives
a positive-data-margin conclusion
under the approximate vertical coverage hypotheses of the
[pinned core theorem](pinned-core-energy.md#approximate-pins-by-vertical-coverage).
The contraction is small and explicit. This argument gives no
numerical sign for a macroscopic disk contraction.
