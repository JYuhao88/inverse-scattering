# Finite azimuthal content forces an axisymmetric obstacle

Fix an axis in \(\mathbb R^3\), choose an origin on it, and write \(z\) for height along it. Let \(D\) be a nonempty bounded smooth regular-open sound-soft solid with connected exterior \(\mathcal X=\mathbb R^3\setminus\overline D\). Use any fixed \(k>0\) and the nonzero axial incident field
\[
                     I(z)=\alpha e^{ikz}+\beta e^{-ikz},
                     \qquad (\alpha,\beta)\ne(0,0).
\]
Let \(A\) be its complex scattered far field. If \(A\) has only finitely many azimuthal Fourier orders about this axis, then \(D\) is invariant under every rotation about it and \(A\) has only order zero. In particular this applies to a single traveling plane wave \(I=e^{ikz}\), and separately to cosine and sine incidence. Neither equatorial symmetry nor any bound on the spherical harmonic degrees within a single azimuthal order is assumed.

## Propagating the finite angular decomposition

Write \(R_t\) for rotation through \(t\) about the axis and \(X=x_1\partial_{x_2}-x_2\partial_{x_1}\) for its generator. Choose a ball centered on the axis containing \(\overline D\). On its exterior the Fourier projection
\[
           \Pi_m v(x)=\frac1{2\pi}\int_0^{2\pi}e^{-imt}v(R_t x)\,dt
\]
commutes with Helmholtz, preserves outgoing waves, and projects the far field to the corresponding order. All scattered projections outside the finite occupied set are zero there by Rellich. The scattered field equals the sum of the remaining projections, also by Rellich applied to the remainder. For the total field \(u=I+u^s\), include zero in the set \(S\) of orders regardless of whether \(\Pi_0 A\) vanishes. Then \(\prod_{m\in S}(X-im)u=0\) outside the ball. The generator commutes with \(\Delta+k^2\), since rotations do. So this identity holds throughout the connected \(\mathcal X\) by unique continuation. [Rellich lemma, Colton–Kress, Lemma 2.2](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf#page=8)

Define globally on \(\mathcal X\)
\[
                   u_m=\prod_{j\in S\setminus\{m\}}
                              \frac{X-ij}{im-ij}\,u .
\]
The Lagrange polynomials in this formula sum to one. Multiplying the \(m\)-th polynomial by \(X-im\) yields the annihilating polynomial times a constant. Thus \(\sum_{m\in S}u_m=u\) and \(Xu_m=im u_m\). These fields are real analytic, and on the original exterior of the ball they equal the ordinary total-field Fourier projections. In portions of \(\mathcal X\) that are not rotation invariant, this differential definition still makes sense.

## A rotation into the solid would impose a global resultant identity

Assume \(D\) is not rotation invariant. Then some rotation \(R_{t_0}\) maps an exterior point into \(D\). Indeed two distinct regular-open sets cannot both be contained in the closures of one another. For a rotation that changes \(D\), apply this to \(D\) and its image, using the rotation or its inverse as appropriate. By openness the same rotation maps every point of a small exterior neighborhood into \(D\). From each such point \(x\), follow \(R_t x\) from time zero toward \(t_0\) up to its first exit from \(\mathcal X\). The exit lies on the wall, and the part before it stays in \(\mathcal X\). The first-order identities for the \(u_m\) give
\[
                   u(R_t x)=\sum_{m\in S}u_m(x)e^{imt}
\]
along that exterior arc. Continuity of the total field and its zero Dirichlet value at the endpoint therefore give a unit-circle root of the Laurent polynomial \(L_x(T)=\sum_{m\in S}u_m(x)T^m\). No extension of the individual projections across the wall is needed. If \(S=\{0\}\), the same argument makes \(u=0\) on the open exterior neighborhood, contradicting unique continuation and the nonzero incidence at infinity.

Otherwise put \(M=\max S\), \(N=-\min S\), and \(d=M+N>0\). Define the padded polynomials
\[
 P_x(T)=T^N L_x(T),\qquad Q_x(T)=\sum_{m\in S}\overline{u_m(x)}T^{M-m}.
\]
They have degree at most \(d\), and away from \(T=0\) satisfy \(Q_x(T)=T^d\overline{P_x(1/\overline T)}\). In particular a unit-circle root of \(P_x\) is a common root of \(P_x,Q_x\). Consider the determinant of the square linear map
\[
    (B,C)\longmapsto B P_x+C Q_x,
    \qquad \mathbb C[T]_{<d}\oplus\mathbb C[T]_{<d}
                   \longrightarrow \mathbb C[T]_{<2d} .
\]
A common root makes its image vanish under evaluation at that root, so the determinant is zero throughout this open exterior neighborhood. It is a real-analytic function of \(x\), including its conjugated coefficients. Hence it vanishes everywhere in \(\mathcal X\). Where both polynomials have degree \(d\), a zero determinant conversely forces a common root. Indeed a nonzero pair in the kernel would otherwise have \(P_x\mid C\) and \(Q_x\mid B\) by coprimality, impossible at degrees below \(d\). This argument handles degree changes on that neighborhood without asserting existence of a common finite root there from a vanishing padded determinant.

## The incident and radial phases contradict the identity at infinity

Use spherical coordinates \((r,\mu,\varphi)\), with \(\mu=z/r\). Let \(a_m(\mu)\) be the coefficient of \(e^{im\varphi}\) in \(A\). Each occupied coefficient is analytic and nontrivial on \((-1,1)\). For example, the compact-wall layer writes \(A\), up to a constant, as the Fourier transform of the physical normal density evaluated at \(k\omega\). The local analytic chart \((\sqrt{1-\mu^2}\cos\varphi,\sqrt{1-\mu^2}\sin\varphi,\mu)\) has a uniform complex neighborhood in \(\mu\) on every compact subinterval of \((-1,1)\), so the azimuthal integral preserves analyticity there. Pick a nonzero rational \(\mu=p/q\in(-1,1)\) where each occupied nonzero extremal coefficient is nonzero. This is possible because the finite union of their zero sets is closed with empty interior on the interval. The real ray with this \(\mu\) and \(\varphi=0\) has, by projection of the outgoing expansion,
\[
 u_0(r)=I(\mu r)+O(r^{-1}),\qquad
 u_m(r)=r^{-1}e^{ikr}\bigl(a_m(\mu)+O(r^{-1})\bigr)\quad(m\ne0).
\]
The expansion is uniform on the real sphere before projection. [Compact-wall far-field formula, Colton–Kress, Theorem 2.6](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf#page=12)

For a real phase \(\theta\) take \(r_n=(2\pi q n+\theta)/k\), with \(q>0\). The incident value is fixed along this sequence:
\[
                   I_0(\theta)=\alpha e^{i\mu\theta}+\beta e^{-i\mu\theta} .
\]
Choose \(\theta\) with \(I_0(\theta)\ne0\). On this tail both padded polynomials have full degree and nonzero constants, by the choice of \(\mu\), the nonzero incident value and the projected far-field expansion. The resultant identity gives a root pair \(T_n,1/\overline T_n\) of \(P_{x_n}\), with \(|T_n|\ge1\) after exchanging the two roots if needed. On each fixed compact annulus the Laurent polynomials tend to \(I_0(\theta)\) uniformly. Hence \(|T_n|\to\infty\). If \(M=0\), the order-zero term dominates the Laurent polynomial uniformly on \(|T|\ge1\) for large \(n\). If \(N=0\), it dominates on \(|T|\le1\) and excludes the reciprocal member. Thus \(M,N>0\).

Divide the Laurent equation at \(T_n\) by \(T_n^M\) and multiply by \(r_n\). Every nonzero order below \(M\) tends to zero after that scaling. Use the zero-order value \(u_0(r_n)\to I_0(\theta)\) to conclude
\[
              r_n T_n^{-M}\longrightarrow -\frac{e^{i\theta}a_M}{I_0(\theta)}.
\]
For the reciprocal member, conjugate its Laurent equation to obtain \(\sum_m\overline{u_m(r_n)}T_n^{-m}=0\). Division by \(T_n^N\) now gives
\[
              r_n T_n^{-N}\longrightarrow -\frac{e^{-i\theta}\overline{a_{-N}}}
                                                        {\overline{I_0(\theta)}}.
\]
Both limits are nonzero. Their modulus ratio stays finite and positive, and \(|T_n|\to\infty\), so \(M=N\). The two left-hand sequences are now identical, requiring
\[
                 e^{2i\theta}\overline{I_0(\theta)}a_M
                           =I_0(\theta)\overline{a_{-N}}.             \tag{1}
\]
The resultant identity would force (1) for every \(\theta\) with \(I_0(\theta)\ne0\). On an interval of such phases, the left side is a linear combination of exponentials of frequencies \(2-\mu,2+\mu\), while the right side uses \(\mu,-\mu\). These four frequencies are pairwise distinct since \(0<|\mu|<1\). The exponentials are independent on any interval, by differentiating through order three at any one point and using the Vandermonde determinant. Since \((\alpha,\beta)\ne(0,0)\) and \(a_M\ne0\), at least one of the two coefficients on the left is nonzero. This contradicts (1). In the traveling case alone one can instead use any good \(\mu\in(-1,1)\) and pick the tail to prescribe the relative phase \(k(1-\mu)r_n\) modulo \(2\pi\).

Thus the assumption that a rotation changes \(D\) is impossible. Forward uniqueness for the rotation-invariant incident field makes the total field and its far field rotation invariant. Hence the finite support consists of order zero alone.

## What the datum distinguishes

If one solid has axisymmetric traveling-wave data about a known axis, every other smooth solid with the same data must have that symmetry as well. Conversely, every nonaxisymmetric smooth solid produces infinitely many occupied azimuthal orders for every nonzero coherent axial input in the statement. These are conclusions for an exact complex far field with respect to a specified geometrical axis. A finite numerical truncation, experimental near-symmetry, or knowledge of intensity alone does not give the hypothesis. If the direction of the axis is fixed but its position is unknown, there is at most one parallel line about which the appropriately recentered data have finite azimuthal support. Otherwise the solid would be invariant under half-turns about two different parallel axes. Their composition is a nonzero translation, impossible for a nonempty bounded solid. The argument identifies a symmetry class and does not distinguish two arbitrary solids in that class for a common axial beam. The proof is on paper. The rotation-to-the-wall step uses pointwise continuity of the total field and regular openness. The smoothness hypothesis ensures the classical scattering and boundary traces used here.


## Finitely many missing nonzero azimuthal orders

Suppose an axisymmetric reference has traveling-wave data \(A^*\) and the measured angular coefficients of another realization agree with its coefficients outside a specified **finite** set \(F\subset\mathbb Z\setminus\{0\}\). Equality here means the complete coefficient as a function of polar angle. Then the realization's support is contained in \(\{0\}\cup F\), so the theorem forces every one of its orders in \(F\) to vanish. Since the zero order was retained, its full far field equals \(A^*\). Thus any complete-row uniqueness criterion for that reference, for example the [weighted cylindrical certificate](cylinder-side-mie.md), also applies after these omissions. For two mirror-symmetric solids the same implication applies to the odd standing data extracted by reflection from the single axial input: if the reference odd row is zonal and the other odd row agrees outside \(F\), all its missing orders vanish, so the [odd-only uniqueness test](odd-weyl-antinode-data.md) can use the recovered row. No extra incident direction is measured in this mirror case. [Lean escape and reciprocal-power estimates](../InverseScattering/AzimuthRootSeparation.lean)
