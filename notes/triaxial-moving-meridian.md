# Moving meridians for a triaxial reference

Let \(a_1<a_2<a_3\), \(\lambda_b>a_3\), and take the reference sound-soft ellipsoid
\[
 D_b=\left\{x:\ \sum_{j=1}^3\frac{x_j^2}{\lambda_b-a_j}<1\right\}.
\]
Fix \(k>0\) and a real unit incident direction \(d\). The reference is centered here. A common real translation and rotation of the coordinate system preserves equality of the two complex far fields, since translation introduces the same unit phase \(e^{ik(d-\widehat x)\cdot p}\) into both measured amplitudes.

The theorem below uses three analytic inputs from the reference problem.

1. The physical reference total field continues as a real-analytic Helmholtz solution on \(\mathbb R^3\setminus K\), where \(K\) is the closed focal disk
   \[
   K=\left\{x_3=0,\ \frac{x_1^2}{a_3-a_1}+\frac{x_2^2}{a_3-a_2}\le1\right\}.
   \]
2. On each complex moving meridian defined below, the scattered part \(V_e(q,t)\) is holomorphic for \(|q|>1\) and \(t\in\mathbb C^*\). It agrees on the real physical chart with the continued scattered field. For each \(q_0>1\) it satisfies, for \(|q|\ge q_0\),
   \[
      |V_e(q,t)|\le \frac{C}{|q|}
        \exp\bigl(-k\Im r(q)+C(1+|t|+|t|^{-1})\bigr).                 \tag{1}
   \]
   The constants may depend on the reference, the beam and the chosen meridian, and on \(q_0\). No uniformity in the meridian angle is needed.
3. The only real confocal surface of level \(\lambda>a_3\) on which the continued physical total field vanishes everywhere is the reference surface at level \(\lambda_b\).

**Theorem.** Under these inputs, every bounded nonempty smooth sound-soft obstacle with connected exterior and the same full complex far field for the specified plane wave equals \(D_b\). The comparison solid itself may be disconnected. Neither nesting nor symmetry is assumed. The analytic continuation and bound (1) are supplied by the [triaxial mode argument](triaxial-complex-modes.md). The [confocal radial energy argument](confocal-scattering-commutation.md#direct-shell-proof) applies to any pair of distinct nodal levels of this same continued reference field.

## A whole meridian with a zero-free phase coefficient

Write \(c_j=\sqrt{a_3-a_j}\), so \(c_1>c_2>c_3=0\). Use the signed radial variable \(r=\sqrt{\lambda-a_3}\) and its slit exterior
\[
 \mathcal R=\mathbb C\setminus[-ic_1,ic_1],
 \qquad r=r(q)=\frac{c_1}2(q-q^{-1}),\qquad |q|>1.
\]
This is the exterior Joukowski uniformization of the vertical slit. The positive real \(q\)-axis part \(q>1\) runs through exactly the positive real \(r\)-axis. For every \(0\le c\le c_1\), take the root
\[
 p_c(r)=r\sqrt{1+c^2/r^2}
\]
with the principal square root. The argument of that root misses the nonpositive real axis on \(\mathcal R\), and \(r=0\) is also excluded. Thus \(p_c\) is holomorphic, nowhere zero, tends to \(r(1+O(r^{-2}))\) at infinity, and is positive on \(r>0\). It commutes with complex conjugation. Let \(P=\operatorname{diag}(p_{c_1},p_{c_2},p_{c_3})\); the confocal chart is \(X=P(r)\omega\), with \(\omega\cdot\omega=1\). All dot products used in this complex chart are bilinear.

Define
\[
 c_d^2=\sum_j d_j^2 c_j^2,\qquad
 \chi(r)=p_{c_d}(r),\qquad n(r)=P(r)d/\chi(r).
\]
Then \(n\cdot n=1\) and \(\chi\) is nowhere zero. Given a real unit vector \(e\perp d\), put \(v_e(r)=P(r)^{-1}e\). We have \(n\cdot v_e=0\) and
\[
 v_e(r)\cdot v_e(r)=\sum_j\frac{e_j^2}{r^2+c_j^2}.
\]
For nonreal \(r^2\), every summand with \(e_j\ne0\) has imaginary part with the same strict sign. For real \(r^2\) off \([-c_1^2,0]\) all nonzero summands have the same strict sign. This proves nonvanishing. The square root can be chosen explicitly. With \(u=r^2\), the sum is a monic quadratic in \(u\) divided by \(\prod_j(u+c_j^2)\). Both roots of its numerator belong to \([-c_1^2,0]\) by the nonvanishing just proved, including possible canceled denominator roots. Write them as \(-b_1^2,-b_2^2\), counting repetitions, with \(b_j\ge0\). The quotient
\[
   \zeta_e(r)=\frac{p_{b_1}(r)p_{b_2}(r)}
                    {p_{c_1}(r)p_{c_2}(r)p_{c_3}(r)}
\]
is the required holomorphic, nonzero square root. It is positive on the real \(r>0\) axis and satisfies \(\zeta_e\sim1/r\) at infinity. Thus \(m_e=v_e/\zeta_e\) is a holomorphic unit transverse vector, tends to \(e\), and is real for real positive \(r\).

For \(t\in\mathbb C^*\), set
\[
 \omega_e(q,t)=n(r)\frac{t+t^{-1}}2+
                m_e(r)\frac{t-t^{-1}}{2i},\qquad
 w(q,t)=r-\chi(r)\frac{t+t^{-1}}2 .
\]
The first expression has \(\omega_e\cdot\omega_e=1\), and \(d\cdot P(r)\omega_e=\chi(r)(t+t^{-1})/2=r-w\). Its real meridian uses real \(q>1\) and \(|t|=1\). At each fixed real \(r\), the map \(e\mapsto m_e(r)\) is a diffeomorphism of the unit circle in \(d^\perp\) onto the one in \(n(r)^\perp\). In fact \(P(r)^{-1}\) is an invertible real linear map between the underlying planes and division by \(\zeta_e(r)=\|P(r)^{-1} e\|\) is its positive normalization on the circle.

The total field on this meridian is
\[
 U_e(q,t)=e^{ik(r-w)}+V_e(q,t).
\]
Define its Schwarz reflected function by \(U_e^\#(q,t)=\overline{U_e(\bar q,1/\bar t)}\). The reflected argument sends \(w\) to \(\bar w\) and \(r\) to \(\bar r\); this uses the real branches above and the identity
\(\omega_e(\bar q,1/\bar t)=\overline{\omega_e(q,t)}\).
In particular \(U_e^\#=\overline{U_e}\) on the physical real meridian.

## Positive envelopes over the phase plane

The key compactness holds for **all** radial compact subsets of \(\{|q|>1\}\). A fixed \(w\) is described by
\[
                    t^2-2(r-w)t/\chi(r)+1=0 .                       \tag{2}
\]
The quadratic is monic with constant term one, and its middle coefficient is holomorphic because \(\chi\) never vanishes. If \(w\) and \(q\) stay compactly in their respective domains, the two roots have moduli bounded above and bounded away from zero, by their sum and reciprocal product. For large \(|q|\), \(r\) and \(\chi(r)\) are asymptotically proportional to \(q\), so
\[
                 |t|+|t|^{-1}\le C_1(1+|w|/|q|).                   \tag{3}
\]
For example, apply \(t+t^{-1}=2(r-w)/\chi\) first to \(|t|\ge1\) and then to \(|t|^{-1}\ge1\). This estimate also holds on each \(|q|\ge q_0>1\) after enlargement of the constant, by compactness and nonvanishing of \(\chi\). The angular coordinate moves with the radial coordinate precisely to secure this global nonvanishing.

Let \(\mathcal C\) be any closed irreducible one-dimensional component of \(\{U_e=U_e^\#=0\}\). The set has local dimension at most one because \(U_e\) is nonzero on the real meridian at sufficiently large radius. If \(w\) is constant on \(\mathcal C\) and \(q\) is nonconstant, projection to the radial domain is proper by (2): over a compact set of \(q\)'s the root moduli stay bounded and bounded away from zero. It is also open, by the open mapping theorem on the normalization. A nonconstant projection cannot be constant on any local normalized branch by the identity theorem there. Its image is therefore closed and open in the connected radial domain, and contains large positive real \(q\). At those points (3) and (1) make \(V_e=O(|q|^{-1})\), whereas the modulus of the incident term is the fixed positive number \(e^{k\Im w}\). This is impossible. If \(q\) and \(w\) were both constant, (2) would leave only finitely many \(t\)'s, which cannot give a curve. Thus \(w\) is nonconstant.

At a common zero, use (1) at the two reflected points and take absolute values of their incident factors. Since the outgoing radial exponential is \(e^{ikr}\), the two inequalities give
\[
        \log |q|+k|\Im w|\le C_2(2+|w|/|q|), \qquad |q|\ge q_0.     \tag{4}
\]
It follows that \(|q|\le C_3+|w|\) on \(\mathcal C\). Indeed if \(|q|\ge q_0\) and \(|q|>|w|\), the right side in (4) is bounded. It also follows that \(|q|\le C_4\) whenever \(w\) is imaginary, since for \(|q|\ge\max(q_0,C_2/k)\) the term \(C_2|w|/|q|\) is absorbed by \(k|\Im w|\).

Choose \(R>\max(1,C_4)\). For each \(w\in\mathbb C\) define
\[
 V(w)=\sup\bigl(\{0\}\cup
    \{\log(|q|/R): (q,t)\in\mathcal C,\ w(q,t)=w\}\bigr).
\]
On a compact set of \(w\)'s, the \(q\)'s contributing positive values are bounded and bounded away from the boundary \(|q|=1\). Equation (2) supplies compactness in \(t\) as well. Therefore \(V\) is upper semicontinuous and every positive supremum is attained. At a maximizing fiber point use a local normalized parameter \(\zeta\) on \(\mathcal C\), with \(w=w_0+\zeta^\ell\) for some \(\ell\ge1\). The function \(\log(|q(\zeta)|/R)\) is harmonic there and agrees with \(V\) at the center. Its mean on a small parameter circle is bounded by the mean of \(V\) over the corresponding base circle, counted \(\ell\) times. At points where \(V=0\) the submean bound follows from nonnegativity. Hence \(V\) is subharmonic on the plane.

This envelope is zero on the imaginary axis and is \(O(\log(2+|w|))\). On right half disks the harmonic function \(\epsilon\Re\sqrt{1+w}\) dominates its boundary values for large radii, since on the semicircle the barrier is bounded below by a positive multiple of \(\epsilon\sqrt{|w|}\). Let the radii tend to infinity and then \(\epsilon\downarrow0\). Apply the same argument after reflection in the left half-plane. Thus \(V\equiv0\) and \(|q|\le R\) on \(\mathcal C\).

Now replace the envelope by the supremum of \(\{1\}\cup\{|q|:(q,t)\in\mathcal C,\ w(q,t)=w\}\). At values above \(1\), a maximizing sequence is again separated from \(|q|=1\). Equation (2) still keeps \(t\) in a compact subset of \(\mathbb C^*\). The same normalization argument with the subharmonic function \(|q(\zeta)|\) proves the submean bound there, and the lower cutoff treats the other points. The envelope is bounded and hence constant by subharmonic Liouville. The constant exceeds \(1\) because the component is nonempty. Consequently the modulus of \(q\) attains its maximum on the normalization of \(\mathcal C\), forcing \(q\) to be constant. Thus every such common nodal curve lies at a fixed radial level.

## From moving slices to a smooth real nodal wall

In the real confocal chart off \(\omega=\pm n(r)\), local coordinates are \(q>1\), the angle of \(t\) on the unit circle with \(0<\arg(t)<\pi\), and the angle \(\phi\) of \(e\) in the fixed plane \(d^\perp\). The diffeomorphism of transverse unit circles above proves that these are smooth local coordinates. The two polar curves \(\omega=\pm n(r)\) cannot contain an open piece of a smooth wall.

A smooth wall patch on which the continued field vanishes cannot have \(\phi\) locally constant. Such an open piece would have open real image in the two coordinates \(q,\arg(t)\) of a single meridian. Holomorphic identity in the two variables would then force \(U_e\) to vanish identically, contrary to its real tail. Points where the differential of \(\phi\) restricted to the wall is nonzero are therefore dense. Indeed, on any connected patch where the differential vanished everywhere, \(\phi\) would be constant. This density argument needs no generic choice of a regular value.

At each point with nonzero differential, the local level set of \(\phi\) cuts an actual smooth real curve in the wall, so the corresponding meridian common zero is nonisolated. By local analytic decomposition it lies on a one-dimensional complex common-zero component, and hence has constant radial value \(q_*\). One-variable identity in \(t\) gives \(U_e(q_*,1)=0\). For real \(q>1\) the value at \(t=1\) is the field at \(\omega=n(r)\) and is independent of \(e\). The holomorphic functions of \(q\) for different \(e\) therefore agree by the identity theorem. Thus \(q_*\) belongs to the discrete zero set of the same holomorphic one-variable function \(q\mapsto U_e(q,1)\), nontrivial on the positive real tail. On a sufficiently small connected regular patch, continuity consequently makes \(q_*\) the same at all points. The patch lies in one real confocal ellipsoid and is relatively open there by its dimension and smoothness. Real-analytic continuation along that connected ellipsoid gives the full zero trace. Input 3 then gives \(q_*=q_b\). The conclusion extends to the remaining wall points by density and continuity. Every smooth nodal wall patch off the focal disk therefore lies on the reference boundary.

## The arbitrary-comparison topology

The real map \(x\mapsto(\lambda,\omega)\) exists at every \(x\notin K\). The equation \(\sum_j x_j^2/(\lambda-a_j)=1\) has a unique root \(\lambda>a_3\) by strict decrease and the endpoint limits. When \(x_3=0\), the left limit at \(a_3\) exceeds one exactly outside the indicated focal disk. If \(x_3\ne0\) it is infinite. The angular coordinates follow by division by \(\sqrt{\lambda-a_j}\).

For a comparison \(D\), let \(E\) be the component containing infinity of \(\mathbb R^3\setminus(\overline D\cup K)\). Equality of the far fields, Rellich and unique continuation give equality of its physical total field and the continued reference field on \(E\), because both agree on the far tail. At any \(x\in\partial E\setminus K\), one has \(x\in\partial D\), by local connectedness of the open complement away from its wall. In a small smooth boundary chart disjoint from \(K\), the connected exterior flank meets \(E\), hence lies in \(E\). Its interface with \(D\) is an open smooth zero wall patch for the reference continuation. The nodal-wall result therefore gives \(\partial E\subseteq\partial D_b\cup K\).

The connected exterior of \(D_b\), which meets the far tail, misses \(\partial E\) and is thus entirely in \(E\). Also \(D_b\setminus K\) is connected. Indeed, outward rays from its center avoid \(K\) after their starting point and reach a connected interior collar of \(\partial D_b\) disjoint from \(K\). This connected set either lies entirely in \(E\) or misses \(E\), since it too avoids \(\partial E\). The former would confine the nonempty open solid \(D\) to \(\partial D_b\cup K\), a set with empty interior. The open set \(E\) also cannot contain a point of \(\partial D_b\), since any neighborhood of such a point meets \(D_b\setminus K\). Hence \(E=\mathbb R^3\setminus\overline{D_b}\), which implies \(\partial D_b\subseteq\partial D\) and \(D\subseteq D_b\). If the connected exterior of \(D\) had a point in \(D_b\), an exterior path to infinity would cross \(\partial D_b\subseteq\partial D\). Thus \(D_b\subseteq\overline D\). Smoothness gives \(D=\operatorname{int}\overline D\), completing the proof. This uses the connected exterior of the comparison, while allowing multiple solid components.
