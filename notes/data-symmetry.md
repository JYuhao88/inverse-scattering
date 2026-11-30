# Symmetry constraints from one complex far field

Let \(D\) be a nonempty bounded smooth sound-soft obstacle in \(\mathbb R^3\) with connected exterior. Fix \(k>0\) and a unit incident direction \(d\). Write \(A_D(\omega,e)\) for the far field for incidence \(e^{ike\cdot x}\), normalized by the outgoing factor \(e^{ikr}/r\), and put \(A(\omega)=A_D(\omega,d)\). All the constraints below use only this one complex observation function. They apply to each obstacle that produces it, whether or not the obstacles are nested.

## A common line for symmetries that preserve incidence

For the Euclidean isometry \(g(x)=Qx+b\), direct exterior uniqueness and the outgoing expansion give
\[
 A_{gD}(\omega,Qd)=
 e^{ik(Qd-\omega)\cdot b}A_D(Q^{-1}\omega,d).
 \tag{1}
\]
Indeed the scattered field of \(gD\) for incidence \(Qd\) is \(e^{ikQd\cdot b}u_D^s(Q^{-1}(x-b),d)\). For \(x=r\omega\), the shifted radius is \(r-\omega\cdot b+O(r^{-1})\), which gives the factor in (1).

Here \(A(d)\ne0\). The diagonal optical theorem gives
\[
 \operatorname{Im} A(d)=\frac{k}{4\pi}\int_{S^2}|A(\omega)|^2\,dS_\omega>0.
\]
A vanishing far field would give zero scattered field by Rellich, leaving the nowhere-zero plane wave on the Dirichlet wall. Define the data-derived transverse point
\[
 c=-\frac1k\operatorname{Im}\frac{\nabla_{S^2}A(d)}{A(d)}
 \in d^\perp .
\]
If \(gD=D\) and \(Qd=d\), differentiate (1) at \(\omega=d\). For any \(v\in d^\perp\), the derivative of the phase is \(-k\,v\cdot b\), and that of the pulled-back amplitude acts on \(Q^{-1}v\). Thus
\[
 c=Qc+\Pi_{d^\perp}b .
 \tag{2}
\]
Equivalently \(g\) preserves the line \(c+\mathbb Rd\) as a set. The same point and line apply to all incidence-preserving symmetries of every obstacle sharing \(A\). Formula (2) also holds for their compositions. In particular a composition with nonzero transverse translation and identity linear part is impossible. [Colton, Coyle and Monk, Eq. (4.7), p. 392](https://www.math.ucdavis.edu/~saito/data/scattering/colton-coyle-monk-inv-acoust-scat.pdf)

Several consequences follow directly.

- A body of revolution with axis parallel to \(d\) determines its axis line from \(c\). Two bodies with distinct axes parallel to \(d\) have different data at this incidence.
- Any reflection plane parallel to \(d\) must contain \(c+\mathbb Rd\). This excludes two displaced parallel planes, or a collection of such planes with no common line.
- An oblique revolution axis \(\ell\) has an incidence-preserving meridian reflection in the plane \(\ell+\mathbb Rd\). Two such axes with disjoint parallel meridian planes are excluded. If one revolution axis is parallel to \(d\), the meridian plane of any oblique comparison axis must contain that axial line. This excludes skew comparisons in that case.

The first-order calculation is checked with directional curves in [DataSymmetry.lean](../InverseScattering/DataSymmetry.lean). The physical covariance and the optical identity enter the paper argument.

## When the data's continuous rotational symmetry is inherited

Suppose \(A\) satisfies (1) for every rotation about \(L=c+\mathbb Rd\), for any obstacle \(D\) producing \(A\). The total field \(u_D\) is invariant under these rotations outside a common large ball by Rellich. To see what this forces on the obstacle, let \(X(x)\) be the infinitesimal rotational vector field about \(L\). The function \(X\cdot\nabla u_D\) solves the Helmholtz equation on the connected physical exterior. The Laplacian commutes with this Euclidean rotation generator. It vanishes on the exterior tail, so unique continuation makes it vanish everywhere in the exterior.

The trace \(u_D=0\) and smooth regularity give \(\nabla u_D=(\partial_\nu u_D)\nu\) on the wall. Boundary Cauchy uniqueness makes \(\partial_\nu u_D\) nonzero on a dense subset of the wall. Otherwise an open wall patch with both Cauchy traces zero would give zero total field by continuation, contradicting the incident plane wave at infinity. Taking the boundary trace of \(X\cdot\nabla u_D=0\) now gives \(X\cdot\nu=0\) on the wall. A smooth vector field tangent to the wall has its flow in the wall, and this rotation flow preserves the open obstacle as well. This proves inheritance of the continuous rotation group. [Colton, Coyle and Monk, boundary Cauchy uniqueness in the proof of Theorem 4.9](https://www.math.ucdavis.edu/~saito/data/scattering/colton-coyle-monk-inv-acoust-scat.pdf)

For example, remove the common translation phase by replacing \(A(\omega)\) with \(e^{-ik(d-\omega)\cdot c}A(\omega)\). Two incidence-preserving mirror planes through \(L\) making angle \(\alpha\) with \(\alpha/\pi\) irrational generate a dense group of rotations about \(L\). The rephased data are invariant under each of those rotations, and continuity gives invariance under the full rotation group. Both obstacles then inherit revolution symmetry about \(L\).

If an obstacle already has an oblique revolution axis, that axis and \(L\) lie in its incidence-preserving meridian plane and intersect. The two nonparallel rotation groups generate all rotations about the intersection, since their infinitesimal generators and their bracket span the Lie algebra of \(SO(3)\). A nonempty bounded connected smooth domain with connected exterior invariant under this group is a ball. Thus two oblique bodies with irrational angle between their \(d\)-meridian planes can match only if both are balls, and the existing two-ball theorem then identifies them. In the axial versus oblique case, the axial body's data already supply the full rotation group. An oblique comparison with a nonspherical body is therefore excluded even without the irrational-angle hypothesis. This reasoning uses continuous rotational invariance of the data. A finite rotation subgroup alone gives no infinitesimal generator. [Two-ball all-frequency comparison](sphere-all-frequency.md#an-all-frequency-spherical-continuation-obstruction)

## Discrete possible heights for mirrors perpendicular to incidence

A mirror at \(d\cdot x=h\) reverses the incidence. It therefore gives a different constraint from (2). Put \(R\omega=\omega-2(\omega\cdot d)d\), \(t=\omega\cdot d\) and \(B=A(-d)\). By (1) the column for the reversed incidence must be
\[
 A_D(\omega,-d)=e^{-2ikh(1+t)}A(R\omega).
 \tag{3}
\]
Two distinct perpendicular mirrors of two different obstacles act on different reversed-incidence columns. Their composition cannot be used as a translation symmetry of \(A\).

There is nonetheless a constraint using only \(A\). The sound-soft far-field operator \(F\) with kernel \(A_D(\omega,e)\) satisfies \(F-F^*=(ik/2\pi)F^*F\). The kernels are continuous, so the identity holds pointwise. Use output \(d\), input \(-d\), and (3), then multiply by \(e^{2ikh}\). Every possible mirror height is a zero of
\[
 f(h)=\operatorname{Im}(e^{-2ikh} B)
 -\frac{k}{4\pi}\int_{S^2}
   e^{-2ikh(\omega\cdot d)}\,\overline{A(\omega)}A(R\omega)\,dS_\omega .
 \tag{4}
\]
The integral is real for real \(h\) by the change of variables \(\omega\mapsto R\omega\). Both terms extend to entire functions of \(h\), using \((e^{-2ikh}B-e^{2ikh}\bar B)/(2i)\) for the first term. [Colton, Coyle and Monk, Eq. (4.7), p. 392](https://www.math.ucdavis.edu/~saito/data/scattering/colton-coyle-monk-inv-acoust-scat.pdf)

The function \(f\) is nonzero. In coordinates \((t,\phi)\) on the sphere away from the poles the integral is the Fourier transform of the \(L^1([-1,1])\) function
\[
 W(t)=\int_{0}^{2\pi}\overline{A(t,\phi)}A(-t,\phi)\,d\phi .
\]
If \(B\ne0\), the first term in (4) is a nonzero sinusoid and the Fourier transform tends to zero as \(|h|\to\infty\). If \(B=0\), let \(m\) be the smallest order for which the normal Taylor coefficient \(a_m(\phi)\) of \(A(t,\phi)\) at \(t=0\) is nonzero as a function on the equator. Such an \(m\) exists by angular real analyticity and \(A\not\equiv0\). Taylor expansion uniformly on the equator gives
\[
 W(t)=(-1)^m t^{2m}\int_{0}^{2\pi}|a_m(\phi)|^2\,d\phi+O(|t|^{2m+1}).
\]
Thus \(W\) is nonzero and Fourier injectivity gives \(f\not\equiv0\) in this case too.

Consequently the candidate heights are contained in a discrete subset of \(\mathbb R\), with finitely many in each bounded interval, including without any revolution symmetry. Two distinct perpendicular mirrors can share the one far field only if both heights pass (4). The equation is a necessary data test and can have multiple roots.

## At most two parallel oblique axis lines of known orientation

Suppose the possible obstacles are bodies of revolution with a fixed axis direction \(a\), where \(|a|=1\) and \(d\) is not parallel to \(a\), but the position of their axis line is unknown. All their incidence-preserving meridian planes have direction \(\operatorname{span}(a,d)\), and (2) forces the same plane for all of them. Put the origin on that plane, with the corresponding phase convention for \(A\). Set
\[
 s=|d-(d\cdot a)a|>0,\qquad
 u=(d-(d\cdot a)a)/s,\qquad n=a\times u .
\]
A candidate axis line is \(\beta u+\mathbb Ra\), with \(\beta\in\mathbb R\). Let \(Q_\tau\) be rotation by \(\tau\) around \(a\), \(e_\tau=Q_\tau d\), \(p_\tau=(1-Q_\tau)u\), and \(B_\tau=A(e_\tau)\). Reflection in the meridian plane gives \(A(Q_{-\tau}d)=B_\tau\) in these coordinates. Applying (1) to the rotation about the candidate axis determines the column at \(e_\tau\):
\[
 A_D(\omega,e_\tau)=e^{ik\beta(e_\tau-\omega)\cdot p_\tau}A(Q_{-\tau}\omega).
\]
Use the mixed optical identity at output \(d\), input \(e_\tau\). Multiply by \(e^{-ik\beta(e_\tau-d)\cdot p_\tau/2}\), and use \(e_\tau-d=-s p_\tau\) and \((e_\tau+d)\cdot p_\tau=0\). It follows that the real-valued identity
\[
 \operatorname{Im}\!\left(e^{-ik\beta s(1-\cos\tau)}B_\tau\right)
 =
 \frac{k}{4\pi}\operatorname{Re}\int_{S^2}
       e^{-ik\beta\,\omega\cdot p_\tau}
       \overline{A(\omega)} A(Q_{-\tau}\omega)\,dS_\omega
 \tag{5}
\]
holds for every \(\tau\) at a valid \(\beta\).

Take two derivatives with respect to \(\tau\) at zero. The left-hand side has degree at most one in \(\beta\) because \(1-\cos\tau\) vanishes to second order. On the right, only the squared first derivative of the exponent contributes a quadratic term in \(\beta\). Since \(p'_0=-n\), the twice-differentiated left-minus-right is a real quadratic in \(\beta\) with leading coefficient
\[
 \frac{k^3}{4\pi}\int_{S^2}(\omega\cdot n)^2|A(\omega)|^2\,dS_\omega>0 .
\]
Positivity follows from continuity and \(A\not\equiv0\), since the zero set of \(\omega\cdot n\) has empty interior. Thus at most two parallel oblique axis lines of this prescribed orientation can produce \(A\). This is an exact finite candidate test for an axis position using only the data at incidence \(d\). For the class covered by the same-axis oblique uniqueness theorem of Borges and Lai, there is at most one obstacle for each of the at most two lines. The quadratic condition does not show both roots are admissible or exclude two roots. [Borges–Lai, Theorems 3.1–3.3](https://arxiv.org/pdf/2005.01541#page=6)
