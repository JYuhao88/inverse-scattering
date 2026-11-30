# A meridian pole preserving equatorial jets and exact resonances

Suppose \(O\) is a bounded real analytic body of revolution with equatorial reflection and connected exterior. Choose an outermost equatorial circle of positive radius \(a\), and put its height at zero. In a meridian chart write the wall as \(\rho=f(z)\) with \(f(0)=a\). The normal is radial by the reflection and the circle is regular, so \(f\) is real, positive and even on the real germ. Fix a positive integer \(q\). Define the ambient map (with positive root on real space)
\[
 \Phi_N(x_\perp,z)=\bigl(b_N(z)x_\perp,z\bigr),\qquad
 b_N(z)=\sqrt{1+\frac{e^{-\sqrt N}(Nz)^{4q}}{1+N^2 z^2}},
 \qquad O_N=\Phi_N(O).
\]
This is real analytic, axisymmetric, and a diffeomorphism with explicit inverse. It converges to the identity in every smooth seminorm on compact sets, since differentiation at any fixed order incurs only polynomial losses in \(N\). It preserves the jets through order \(4q-1\) at the equator. For algebraic reference surfaces given semialgebraically, the images are again semialgebraic real analytic surfaces (the coefficients are real constants). One can take \(q\) as large as desired before taking \(N\) large.

Fix a compact inner clearance from the chosen equatorial wall and strict enclosure. More precisely, for the slice version suppose \(\overline D\cap\{z=0\}\) lies in \(\{\rho\le a-\delta\}\) for some \(\delta>0\), and \(\overline D\subset O_N\). For all sufficiently large \(N\) depending on \(f,\delta,q\), for any such smooth inner \(D\) with connected exterior and every \(k>0\), the two far fields differ under **any incident finite complex angular measure with at least one atom**. This includes every nonzero finite coherent superposition of plane waves. It also holds after adding an arbitrary atomless angular measure to the illuminating beam. For each fixed measure this compares the full complex far fields for that same illumination. The [Laplace and Abel argument](equatorial-pole-incoming-jets.md#general-finite-angular-measures-when-exact-separation-holds-in-every-azimuth) below the jet calculation extends this to every nonzero finite angular measure, even without atoms. A [different analytic deformation](equatorial-essential-resonance.md) applies to every nonzero entire incident wave.

## Two accessible horizontal tails

For \(z=\pm ih,\ 0\le h<1/N\), the continued transverse coordinate \(t=f(ih)b_N(ih)\) is real positive. Evenness and analyticity give \(t\ge a-C/N^2\), since the square-root factor is at least one on these paths. It diverges at \(h=1/N\). For sources \(y\) in the equatorial plane the real squared distance from \(te\) is at least \((t-a+\delta)^2>h^2\) for \(N\) sufficiently large. For \(y_z\ne0\) and \(h>0\) the bilinear squared distance \(Q_y=(te\pm ihd_0-y)^2\) has nonzero imaginary part. At \(h=0\) strict enclosure gives ordinary positive distance. The inner physical layer therefore continues on the same branch, from the real wall germ all the way to each finite parameter on either tail. Compactness gives uniform holomorphy on neighborhoods of finite pieces for each fixed \(D\). These continuation tests use only the equatorial slice. [Single-layer continuation](equatorial-section-escape.md)

At \(z_\pm=\pm i/N\) the function \(f(z)^2 b_N(z)^2\) has a simple pole because \(f(z_\pm)\ne0\). Inverting its reciprocal there gives heights \(Z_\pm(t^{-2})\) analytic in \(t^{-2}\) for every sufficiently large transverse radius \(t\), with \(Z_\pm(0)=z_\pm\). The kernel of each compact inner source at \(X=te+Z_\pm(t^{-2})d_0\) has the exact form
\[
       \frac{e^{ikt}}t\,c_y(t^{-1}),
\]
where \(c_y\) is holomorphic near zero on a common disk for all sources, bounded there uniformly. Indeed \(Q_y/t^2=1+O(t^{-1})\) uniformly, and \(t(\sqrt{Q_y/t^2}-1)\) is analytic in \(1/t\). The root is the physical principal one for large positive \(t\). Thus the scattered field has this same outgoing form. In particular its modulus tends to zero on the real positive tail. A match implies the incident field tends to zero there as well.

## Isolating each angular atom on the two tails

Let \(d\mu\) be the angular measure, \(v=\omega_\perp\) its horizontal projection, and \(w=\omega_z\). For each real equatorial unit \(e\), write
\[
 I_\mu(te+Z_\pm(t^{-2})d_0)
      =\int_{S^2} e^{ikt e\cdot v}e^{ik Z_\pm(t^{-2})w}\,d\mu(\omega).
\]
Replacing \(Z_\pm(t^{-2})\) by \(z_\pm\) incurs an error tending uniformly to zero inside this integral against a finite measure. Fix the transverse projection \(v_0\) of a proposed atom. Multiply by \(e^{-ikt e\cdot v_0}\), then average over \(t\) in a growing real interval \([T_0,T]\). The average of a scalar exponential tends to zero at each nonzero frequency and to one at zero. Bounded convergence therefore gives
\[
        \int_{e\cdot(v-v_0)=0} e^{ikz_\pm w}\,d\mu=0.
\]
Choose \(e\) so the fiber in this expression carries no total variation from \(v\ne v_0\). Such \(e\) have full circle measure by Fubini: for every \(v\ne v_0\) only two directions \(e\) are perpendicular to \(v-v_0\). Consequently both identities involve just the at most two atoms over \(v_0\). At \(|v_0|=1\) the single weight is one. Otherwise \(w=\pm\sqrt{1-|v_0|^2}\), and the \(2\times2\) matrix with rows \((e^{ikz_+w},e^{-ikz_+w})\), \((e^{ikz_-w},e^{-ikz_-w})\) has nonzero determinant for \(k>0,\ w>0\), since \(z_\pm=\pm i/N\). Both coefficients vanish. This proves the exclusion.

## An explicit quartic outer wall

In dimensionless coordinates take the solid with \(|z|<2\) and
\[
              (1+z^2)\rho^2 < (4-z^2)(2+z^2).
\]
It is a bounded smooth body of revolution: the squared radius is positive in the open interval and has simple zeros at both tips. Its real equatorial radius is \(2\sqrt2\). Every smooth strictly enclosed \(D\) with connected exterior and equatorial slice of radius at most \(13/5\) has a different far field for every \(k>0\) and **every nonzero finite complex angular measure**, including singular continuous illuminations. Indeed, at \(z=\pm ih,\ 0\le h<1\), the radius satisfies
\[
 t(h)^2=\frac{(4+h^2)(2-h^2)}{1-h^2},\qquad
 (1-h^2)\big[t(h)^2-(2+h)^2\big]=(2-h)^2+4h^3>0 .
\]
In fact \(t-h>13/5\). Put \(P_b=(4+h^2)(2-h^2)-(1-h^2)(b+h)^2\). Then
\[
 4P_{5/2}=(h-2/5)^2(20h+29)+59/25.
\]
The loss \(P_{5/2}-P_{13/5}=(1-h^2)(51/100+h/5)\) is at most \(51/100+h/5-h^2/2\le53/100\). Hence \(P_{13/5}\ge 3/50>0\) on the entire stem. The two simple poles of the squared radius are at \(z=\pm i\); their heights at transverse infinity are analytic in \(t^{-2}\). The preceding slit test and exact separation below apply, followed by the [finite-measure uniqueness argument](equatorial-pole-incoming-jets.md#general-finite-angular-measures-when-exact-separation-holds-in-every-azimuth). The constants in this example are explicit. [Lean verification of the quartic inequalities](../InverseScattering/EquatorialSectionEscape.lean)

## A further consequence of the square root in the deformation

The incoming and outgoing radial factors can also be separated **exactly**. Suppose more generally that an entire Helmholtz incidence matches. For each \(e\), one of the two heights suffices here. The equality on its positive real tail identifies the entire incident field restricted to \(te+Z_\pm(t^{-2})d_0\) with \(e^{ikt}c_e(1/t)/t\), where \(c_e\) is holomorphic at zero and absorbs the sign. Both sides are holomorphic on a full punctured neighborhood of \(1/t=0\) and hence agree there. Replacing \(t\) by \(-t\) leaves the height exactly unchanged. At that point the identity obtained independently in direction \(-e\), with positive radial parameter, gives
\[
             c_e(-s)=-e^{2ik/s}c_{-e}(s).
\]
Two holomorphic germs can satisfy this identity only when both vanish identically, by the essential singularity at zero of the exponential and the finite vanishing order of a nonzero holomorphic germ. The [opposite-phase identity in Lean](../InverseScattering/PolePhaseSeparation.lean) also proves this using just positive real parameters. Thus the incident field and inner scattered field separately vanish on the tail. Continuing back makes their traces vanish on the real equatorial wall patch. If the analytic outer wall is connected, real analytic continuation on it gives zero incident trace everywhere. The outgoing inner scattered field has zero exterior Dirichlet trace and so vanishes outside \(O_N\), and then in the entire connected exterior of \(D\). Both obstacles, individually, must therefore be non-scattering for that incidence. Conversely a joint non-scattering incidence certainly matches. This conclusion works for entire waves without an angular density assumption. The above argument with two heights still rules out joint non-scattering for any measure with an atom, even without connectedness of the outer wall. [Further restrictions on smooth incident densities from both tails](equatorial-pole-incoming-jets.md)

For a compact class of inner obstacles strictly enclosed by a reference \(O\), and with a uniform equatorial margin, one construction works simultaneously and gives positive trace-distance margins on parameter subsets where the physical maps and norms vary continuously and the far-field residual has a positive minimum. For an exact resonant pair, retuning the finite spectral constraints before applying this meridian construction is justified by the [regular resonance argument](equatorial-essential-resonance.md#retaining-the-specified-shell-eigenvalue). The arguments here impose no common bound on the holomorphic extension radius of the new walls as \(N\) increases.
