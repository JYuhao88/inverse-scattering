# A two-moment equatorial test for the strict odd spectral index

Suppose two smooth strictly nested sound-soft bodies share a rotation axis and equatorial mirror and match for one axial plane wave at \(k>0\). Take a connected mirror-invariant shell component \(G\) meeting the equator. Suppose its upper off-axis meridian is a disk with the finite piecewise smooth closure used in the [global meridian index budget](meridian-global-index-budget.md), and its equatorial face is a single annulus \(I=(a,b)\), with \(\rho>0\) on \(I\). This covers nested positive radial graphs about a common center. Define \(r_-\) and \(m_-\) as the axisymmetric odd eigenvalue count strictly below \(k^2\) and the multiplicity at \(k^2\) on \(G\).

Choose two real linear combinations \(F_1,F_2\) of the actual even standing-wave equatorial trace. If
\[
 F_1(\rho)>0\quad(\rho\in I),\qquad
 \rho\longmapsto F_2(\rho)/F_1(\rho)\quad\text{is strictly monotone on } I,
 \tag{1}
\]
then necessarily
\[
                 r_-\ \ge\ \left\lceil\frac{m_-+1}{2}\right\rceil .
 \tag{2}
\]
In particular the physical doublet \(m_-\ge2\) implies \(r_-\ge2\), at least four odd and at least six even axisymmetric shell eigenvalues at or below \(k^2\). Thus (1) together with \(r_-=1\) excludes a match even if both sectors have the required multiplicities. No simplicity is needed at the matching energy.

## Two zero moments force two distinct sign changes

Let \(f\) be any nonzero odd axisymmetric shell eigenfunction at \(k^2\), and let \(H(\rho)=\partial_z f(\rho,0)\) on \(I\). This is allowed to be any resonant odd mode, including modes outside the physical two-dimensional odd pencil. Its restriction to the upper component is a Dirichlet mode. It is analytic across the interior equator, and \(H\) cannot vanish on an interval by Cauchy uniqueness, since the odd trace is already zero there. The physical real even fields supplying \(F_1,F_2\) are also shell eigenfunctions at a match. Green's identity on the upper half-shell gives
\[
            \int_a^b \rho F_1(\rho) H(\rho)\,d\rho
          = \int_a^b \rho F_2(\rho) H(\rho)\,d\rho=0 .
 \tag{3}
\]
The true walls contribute zero and the upper outward normal at the equator is \(-e_z\). The same identity holds for each chosen real combination of the actual even fields, and does not rely on orthogonality of Hermitian modes. [Half-shell Green identity](equatorial-tests.md#a-primitive-test-from-the-half-shell)

Use the sign of \(F_2\) to make \(F_2/F_1\) strictly increasing. Since \(\rho F_1>0\) and \(H\not\equiv0\), the first moment forces both signs of \(H\). If there is at most one sign-changing zero, let it be \(s\in I\). With the sign of \(H\) chosen to be nonpositive on the left and nonnegative on the right, the function
\[
 \rho\left(F_2(\rho)-\frac{F_2(s)}{F_1(s)}F_1(\rho)\right) H(\rho)
\]
is nonnegative everywhere and strictly positive on an open subinterval. Its integral is strictly positive, contrary to (3). This establishes at least two sign-changing zeros. The argument still works when the ratio has no finite limit at an annulus endpoint: the multiplier in the integral is a fixed linear combination of the original traces with finite coefficients. [Actual weighted integral sign implication in Lean](../InverseScattering/EquatorialChebyshev.lean)

Each sign-changing zero gives an interior nodal end incident on the equator. One can see this either from the local angular expansion or by writing \(f(\rho,z)/z\) as an analytic function through \(z=0\) with boundary value \(H\). Pick a short interval around a sign-changing zero containing no other zeros. At its two ends the signs of \(f/z\) remain opposite for sufficiently small positive \(z\), so each nearby horizontal line contains a nodal point. The local finite analytic nodal graph shows that at least one inward edge meets the chosen equatorial zero. The two sign changes used here produce distinct ends.

## Charging the remaining odd multiplicity at the physical wall

Choose \(m_--1\) distinct meridian points on an open portion of a true shell wall away from the equator and axis. Such a portion is available on the bounding walls of the disk under the stated shell assumptions. Equivalently one can assume explicitly that the chosen component is adjacent to an off-axis upper wall arc. Imposing zero outward normal derivative at these points gives at most \(m_--1\) homogeneous linear constraints on the \(m_-\)-dimensional real odd eigenspace. Some nonzero \(f\) satisfies them. This uses the actual eigenspace and allows the normal functionals to be dependent. For the physical doublet alone, only one wall point and one real phase choice are needed.

At each marked point, zero wall value and zero normal derivative imply vanishing order at least two. Boundary strong unique continuation, applied to the harmonic lift if necessary, gives a finite first nonzero Taylor order. The off-axis meridional leading term is planar harmonic and has a zero line tangent to the wall. In a flattened inward half-disk, its simple angular roots include at least one additional inward direction. The one-sided polar implicit-function argument therefore gives an inward nodal edge at the point. These \(m_--1\) ends are distinct and separate from the two equatorial ends supplied by (3). This step needs smooth boundary regularity from the shell side, with no continuation through the inner wall. [Boundary nodal-sector expansion](meridian-global-index-budget.md#finiteness-up-to-the-wall-and-axis) · [Kenig–Zhao boundary expansion](https://doi.org/10.4171/RMI/1380)

The disk Euler budget gives \(r_-\ge E_f/2\), where \(E_f\) counts all nodal ends of this \(f\), including those on an axis or any other wall. Combining the preceding two steps gives \(E_f\ge 2+(m_--1)=m_-+1\), hence (2). Strict parity comparison then adds \(r_-+m_-\) strictly lower even modes, and a physical match supplies the two even modes at \(k^2\). [Strict parity counts](parity-spectral-count.md#strict-comparison-and-index-count)

This test uses the full equatorial interval, both physical even traces, and the actual odd spectral constraints at a fixed pair. The lowest-index exclusion is conditional on (1). The two-moment argument does not force a monotone ratio for every inner total field. A cut with multiple annuli can place changes of sign between distinct intervals, which need not yield inward ends on either interval.

## The complementary even-trace alternative

Condition (1) is equivalent to the two-point determinant
\[
 F_1(s)F_2(t)-F_2(s)F_1(t)
\]
being nonzero for every two distinct points of \(I\), after allowing an invertible real change of basis of the two physical traces. Indeed a nonzero determinant for all such pairs implies that the projective direction of the trace vector is defined and injective. Its continuous angle lift modulo \(\pi\) is then strictly monotone, with total range at most \(\pi\). Since the interval is open, its middle direction defines a positive projection on the whole interval. In that basis the other coordinate divided by the positive one is strictly monotone. The converse follows directly by factoring out the two positive first coordinates.

If this property fails, some nonzero even physical projection has at least two distinct interior equatorial zeros. At each such zero the leading nonzero meridional harmonic term is even in \(z\), so its restriction to any small upper half-circle has at least one simple interior angular zero. This supplies an inward nodal end, even when the even trace does not change sign on the equator. The same strict nodal argument on the upper mixed form domain, with its Neumann condition at the equator, then gives \(r_+\ge1\) for the even strictly lower spectral count. This is weaker than the existing parity comparison \(r_+\ge r_-+m_-\). In particular one cannot add the wall marks used above to these even ends without an independent rank condition: the two equatorial zeros may already select the unique available projection of the two-dimensional physical even pencil. The unconditional alternative therefore does not give a stronger overall count by itself. At \(r_-=1\), its direct empirical content is that a match forces repetition of an even projective trace direction at two interior radii, or a simultaneous zero of the even trace vector.

## Higher-dimensional ordered determinant tests

Keep the same single-annulus and disk hypotheses. Let \(F_1,\ldots,F_p\) be continuous real traces on \(I\), with \(p\ge1\), each coming from a field that belongs to the real even axisymmetric shell eigenspace at \(k^2\) under the matching hypothesis. Suppose the chosen order has the following complete Chebyshev property. For every \(1\le j\le p\) and every \(a<t_1<\cdots<t_j<b\),
\[
                 \det\bigl(F_v(t_u)\bigr)_{1\le u,v\le j}\ne0 .
 \tag{4}
\]
This is a condition on all leading subfamilies of the chosen basis. The full \(p\)-point determinant alone does not supply the particular lower-order interpolation used below.

For any nonzero odd resonant shell eigenfunction, let \(H\) be its equatorial normal derivative up to the fixed normal sign. Green's identity gives \(\int_I\rho F_j H\,d\rho=0\) for every \(j\). As above, \(H\) is real analytic on the open interval and cannot be identically zero. Suppose it has only \(\ell<p\) sign-changing zeros, listed as \(s_1<\cdots<s_\ell\). Any remaining zeros are isolated and do not change its sign. The case of infinitely many sign changes already gives the desired count.

Form a test function \(D(t)\) by taking the determinant with columns \(F_1,\ldots,F_{\ell+1}\), with fixed evaluation rows at \(s_1,\ldots,s_\ell\), and with the final row evaluated at \(t\). For \(\ell=0\), this is just \(F_1(t)\). Expanding in the moving row shows that \(D\) is a fixed real linear combination of those traces. The determinant for increasing \((\ell+1)\)-tuples has constant strict sign by (4) and connectedness of the ordered simplex. If exactly \(h\) of the marked radii lie below \(t\), moving the last row to its ordered position uses \(\ell-h\) transpositions. Hence \(D\) changes sign at every \(s_j\) and has no other zeros on \(I\). After multiplying by a fixed sign, \(D(t)H(t)\ge0\) on \(I\), and the product is positive on some open subinterval. Since \(\rho>0\) there, its weighted integral is strictly positive. But the integral vanishes by the \(p\) Green moments and the fixed linear combination. This contradiction gives at least \(p\) sign-changing zeros of every odd \(H\).

Now impose the \(m_--1\) distinct true-wall normal marks on the odd eigenspace as above. The selected nonzero odd mode has at least \(p\) distinct equatorial ends and at least \(m_--1\) distinct ends on the marked wall arc. The disk graph budget therefore gives the necessary bound
\[
                    r_-\ \ge\ \left\lceil\frac{p+m_--1}{2}\right\rceil .
 \tag{5}
\]
In combination with strict parity ordering and the physical even doublet, this gives at least \(r_-+m_-+2\) even axisymmetric eigenvalues at or below \(k^2\). The bound is valid at arbitrary finite resonant multiplicities, conditional on the measured determinant property (4).

The traces can come entirely from even shell eigenfunctions of the candidate geometry. In that case the Green orthogonality and (5) are pure spectral compatibility statements, independent of any physical match. Alternatively one can test (4) using a mix of those computed traces and one or both real quadratures of the actual inner even total field. These physical traces are available before testing the match, from the inner field on the candidate equatorial annulus. They enter the even shell eigenspace and acquire the needed Green orthogonality only at a match, when the second Dirichlet wall trace is known to vanish. No independence between a computed basis and the physical fields is presumed. Condition (4) certifies independence of the selected traces, and forces \(p\le m_+\) at a match. The higher-order determinant argument is a paper extension of the [Lean-checked two-moment implication](../InverseScattering/EquatorialChebyshev.lean).
