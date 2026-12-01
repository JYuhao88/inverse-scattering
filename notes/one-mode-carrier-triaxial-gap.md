# A triaxial data gap with one low mode in the comparison carrier

Let \(E\) be the sound-soft ellipsoid with semiaxes \(3,2,1\), and let
\(F=\{x_3=0,\ x_1^2/8+x_2^2/3\le1\}\) be its filled focal disk.
Fix \(k>0\) and a unit direction \(d=(d',d_3)\) with \(d'\ne0\) and
\(d_3\ne0\). Suppose \(K\) is a fixed compact convex carrier with
nonempty interior such that
\[
          F\not\subset K,\qquad \lambda_2(\operatorname{int}K)>k^2 .
\]
Here the Dirichlet eigenvalues are counted with multiplicity. Then
\[
 \inf_{\overline C\subset K}
   \|A_C(\cdot;k,d)-A_E(\cdot;k,d)\|_{L^2(S^2)}>0,
\]
where \(C\) ranges over smooth bounded sound-soft obstacles with connected
exterior. There is no required curvature, reach or shape-independent
direct resolvent estimate for \(C\). The theorem allows one carrier
Dirichlet eigenvalue at or below \(k^2\). The simpler
[first-level carrier result](subcritical-carrier-triaxial-gap.md) covers
all incident directions when \(\lambda_1>k^2\).

## Every real quadrature has a focal value jump

Let \(U\) be the triaxial reference total field continued off \(F\).
Its two open-disk face traces are real analytic and its continuation is
bounded near the rim. For any \(\lvert a\rvert=1\), suppose the two
traces of \(\operatorname{Re}(aU)\) agree on a relatively open interior
disk patch. Analytic continuation on the disk gives equality on the
whole interior. With \(S(x',z)=(x',-z)\), let
\[
          W(x)=\tfrac12\operatorname{Re}\bigl(a(U(x)-U(Sx))\bigr).
\]
Its value on the upper disk face is then zero. It also has zero value
on the plane away from the disk. Odd reflection across the plane yields
one homogeneous Helmholtz field through the plane off the rim. Across
every such patch the two normal derivatives of the odd reflection agree
because the ordinary derivatives of the signed local branches exist.
The continuation is bounded near the rim and the logarithmic cutoff
for a smooth curve removes the rim. Hence \(W\) is entire. On
\(\partial E\) it vanishes by the mirror invariance of \(E\).
[Signed chart and rim removal](triaxial-focal-disk.md#continuation-to-both-faces)

Write \(r\) for the signed confocal radial parameter, with wall at \(r=1\).
The radial mode equation and the angular form identities have the same
shape as in the [odd certificate](triaxial-core-k6-mirror.md#exact-tail-sign-at-k6)
with \(36\) replaced by \(k^2\) and \(864\) by \(24k^2\).
For a joint unit angular eigenmode \(Y\) with eigenvalues \(\tau,\eta\),
put \(s=\|\omega_3Y\|^2_{L^2(S^2)}\). Testing \(4T Y=4\tau Y\) against
\(\omega_3^2Y\) gives
\[
 -4\eta\ \ge\ 3+(12\tau-15k^2-9)s+24k^2s^2 .
\]
Indeed the weighted gradient energy is bounded below by
\(1+(4\tau+3k^2-3)s+8k^2s^2\), using the fourth-moment bound
\(\int\omega_3^4|Y|^2\ge s^2\), while the two horizontal rotation
generators dominate \(\omega_3^2|\nabla_{S^2}Y|^2\) pointwise in
squared norm. Thus for all sufficiently large \(\tau\) the radial
coefficient \(4r^2\tau-k^2 r^4-4\eta\) is positive on \([0,1]\).
The angular coefficient of \(W\) is zero at \(r=0\) by its
oddness and at \(r=1\) by the wall condition. Testing the
selfadjoint radial equation on \([0,1]\) against the coefficient
forces that coefficient to vanish. Radial initial-value uniqueness
continues the zero for all \(r>0\). The angular spectrum has compact
resolvent, so \(W\) lies in a fixed finite-dimensional angular span on
every confocal slice.

In the far zone the incident part of \(W\) has coefficients
\(a,\overline a,-a,-\overline a\), divided by four, at the distinct
directions \(d,-d,Sd,-Sd\). The remaining field is \(O(r^{-1})\)
uniformly on each large confocal slice. Those slices are parametrized
by \(X(r,\omega)=r\omega+O(r^{-1})\) uniformly in \(\omega\), so the
four-wave sum tends weakly to zero in \(L^2(S^2)\).
For a nonzero frequency vector, the Riemann–Lebesgue lemma applies
to the integral against a spherical test by using its directional
cosine as the integration variable. Applying it to the six unordered pairs
of distinct directions shows that the squared norms of the sum tend
to \(4\pi(4/16)=\pi\). The correction tends strongly to zero. This
contradicts the fixed finite-dimensional span. We have therefore
proved a nonzero value jump for every unit real quadrature on every
open focal disk patch. This finite angular argument is needed for a
real quadrature because its scattered correction can contain incoming
as well as outgoing spherical waves.

## Cancel one carrier mode in a compactness argument

Assume the data gap fails, so \(A_j=A_{C_j}\to A_E\) in \(L^2(S^2)\).
Take a real unit first Dirichlet eigenfunction \(\psi_1\) of
\(\operatorname{int}K\). Extend each physical total field \(u_j\) by
zero through its obstacle in a fixed enclosing ball. Choose \(|a_j|=1\)
so that the real quadrature \(v_j=\operatorname{Re}(a_j u_j)\) obeys
\(\int_K v_j\psi_1=0\). This cancels one real linear functional on the
two measured quadratures. Pass to a subsequence \(a_j\to a\).

For clarity, a uniformly bounded smooth incident lift gives the needed
real-quadrature energy estimate despite the incoming scattered part.
Put \(c_k=2\pi/(ik)\), let \(p=e^{ikd\cdot x}\), and set
\[
   h_j=\operatorname{Re}(a_jp)+H_{g_j},\qquad
   g_j(\theta)=-\overline{a_j A_j(-\theta)}/(2c_k),
   \qquad H_g(x)=\int_{S^2}e^{ik\theta\cdot x}g(\theta)\,dS_\theta .
\]
The incoming amplitude of \(H_{g_j}\) equals the incoming scattered
amplitude of \(v_j\), so \(v_j-h_j\) is outgoing with far field
\((a_jA_j(\omega)+\overline{a_jA_j(-\omega)})/2\). The \(h_j\) converge
in every \(C^m\) norm on fixed compact sets by differentiation of the
Herglotz integral. Choose a smooth cutoff \(\chi=1\) near \(K\) and
zero near the truncating sphere. The function
\(w_j=v_j-(1-\chi)h_j\) agrees with the zero extension of \(v_j\) near
\(K\), is outgoing near the truncating sphere, and has a uniformly
bounded volume source away from \(K\). Green's formula and the
nonpositive real part of the outgoing spherical DtN give
\[
             \|\nabla w_j\|^2-k^2\|w_j\|^2\le C\|w_j\|.
\]
[Real-quadrature radiation and the spherical DtN sign](core-farfield-gap.md#selecting-one-bounded-real-field)

If \(\|w_j\|_{H^1}\) is unbounded, divide by it. Along a subsequence
the normalized fields converge weakly in \(H^1\) and strongly in \(L^2\).
The normalized far fields tend to zero. Their values and normal
derivatives on an intermediate free sphere converge by interior
elliptic estimates. The outgoing exterior Green formula on that sphere
therefore gives an outgoing limit with zero far field, and Rellich and
continuation make the limit zero off \(K\). The limit is in
\(H^1_0(\operatorname{int}K)\) by zero extension across its Lipschitz
boundary. The orthogonality to \(\psi_1\) and the energy estimate give
\[
 \lambda_2(\operatorname{int}K)\|w\|^2
                   \le\|\nabla w\|^2\le k^2\|w\|^2.
\]
Thus the limit is zero. Strong \(L^2\) convergence and the energy
estimate contradict the unit \(H^1\) norms after normalization.

Now take a weak \(H^1\) limit of the bounded real fields \(v_j\).
The same enclosing-sphere argument, after subtracting the smooth
lift, identifies it with \(\operatorname{Re}(aU)\) in the far zone.
Both fields solve Helmholtz off \(K\cup F\), whose complement is
connected. Indeed, strictly separate a point in the complement from
each compact convex set, then take a ray perpendicular to both
separating normals. This ray stays in both exterior half-spaces and
connects to the common far region. Thus equality holds off \(K\cup F\).
Some open interior focal disk patch misses \(K\), and the limiting
\(H^1\) field across this patch has one value trace. The proven jump
for this unit phase contradicts equality on both sides.

The proof is uniform on every compact set of \(k,d\) with positive
\(k\), \(k^2<\lambda_2(\operatorname{int}K)\), \(d'\ne0\) and \(d_3\ne0\).
In a putative violating sequence these conditions hold at the limit
and the incident lifts, radiation formulas and energy estimate pass to
that limit on the fixed spheres. By direct far-field continuity the
gap persists for sufficiently small smooth perturbations of \(E\).

## A carrier at six with an actual low Dirichlet level

Take
\[
 K=[-29/10,13/5]\times[-9/5,9/5]\times[-7/40,9/25].
\]
The focal disk protrudes through the positive \(x_1\) face.
The box lengths are \(11/2,18/5,107/200\). Separation of variables
gives
\[
 \lambda_1=\pi^2\left((2/11)^2+(5/18)^2+(200/107)^2\right),\qquad
 \lambda_2=\lambda_1+3\pi^2(2/11)^2 .
\]
Using \(157/50<\pi<22/7\) yields \(\lambda_1<35.60\) and
\(\lambda_2>36.51\). In particular the first-level carrier criterion
does not certify this box at \(k=6\). The present result excludes
every smooth comparison in it at body-diagonal incidence, including
for sufficiently small affine-radial nonquadric perturbations of the
reference. After the established confinement to the confocal core of
radius \(9/25\), the box condition amounts to the two additional
cuts \(x_1\le13/5\) and \(x_3\ge-7/40\), since the whole core fits
within its other faces. The conclusion does not cover comparators
that require the entire core. [Affine confinement](affine-radial-confocal-depth.md)
