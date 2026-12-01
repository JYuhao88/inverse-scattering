# A fixed focal-slit test at six

Let \(E\) have semiaxes \(3,2,1\), let \(k=6\), and use the single incident direction \(d=(1,1,1)/\sqrt3\). Put \(F=\{(x_1,x_2,0):x_1^2/8+x_2^2/3\le1\}\) and let \(B\) be the open confocal core with radial parameter \(r_0=9/25\), whose squared semiaxes are \((8+r_0^2,3+r_0^2,r_0^2)\). This test treats smooth sound-soft comparators with connected exterior, confined to the measuring core, whose closures contain all of \(F\). It uses the original traveling-wave data and requires no comparison symmetry.

## The slit has a strict first-level gap

Write \(G=B\setminus F\). Above a point \(x'\) in the disk, each of the two open vertical fibers of \(G\) has length at most \(r_0\). If \(x'\) lies outside the disk, then
\[
 \frac{x_1^2}{8+r_0^2}+\frac{x_2^2}{3+r_0^2}
 \ge \frac{3}{3+r_0^2}\left(\frac{x_1^2}{8}+\frac{x_2^2}{3}\right)
 \ge \frac{3}{3+r_0^2}.
\]
The full vertical fiber then has length at most \(2r_0^2/\sqrt{3+r_0^2}<r_0\). The interval Dirichlet inequality on each component, integrated over \(x'\) for compact tests and then extended by density, gives
\[
                  \lambda_1(G)\ge \pi^2/r_0^2>36.
\]
The open slit core need not be a Lipschitz domain at the rim for this argument. For smooth data on \(\partial B\), first use a smooth lift supported in an outer collar disjoint from \(F\). The free homogeneous Helmholtz filling in \(G\), with zero Dirichlet traces on both faces, then exists uniquely by the coercive form on \(H^1_0(G)\).

Suppose the prescribed datum is realized by a smooth \(C\Subset B\) with \(F\subset\overline C\). Write \((f,g)\) for the measured Cauchy data on \(\partial B\) of any real phase of the physical total field and \(v\) for its free filling in \(G\). The comparison field \(u\) after zero extension is an admissible filling with those Dirichlet data: after subtracting the outer lift it lies in the zero extension of \(H^1_0(B\setminus\overline C)\) into \(H^1_0(G)\), since \(B\setminus\overline C\subset G\). In particular \(u-v\in H^1_0(G)\). Green's formula for the candidate and the free variational equation give
\[
 \langle g-\partial_\nu v,f\rangle_{\partial B}
   =\int_G\bigl(|\nabla(u-v)|^2-36|u-v|^2\bigr)\ge0 .
\]
Only the outer conormal occurs here. For the free filling the outer pairing can be defined through the volume form against the smooth lift, which avoids any rim boundary term. Thus the slit Dirichlet-to-Neumann defect matrix of the physical real and imaginary quadratures must be positive semidefinite.

## Modal sign and interval reduction

Use the joint angular eigenmodes \(Y\) for the confocal operators \(T,H\) at six. The confocal chart is a regular coordinate system for positive radial parameter \(r\), and its radial Dirichlet energy is
\[
        \int_0^{r_0}\sqrt{D(r)}\,\|\partial_r v(r,\cdot)\|_{L^2(S^2)}^2\,dr,
        \qquad D(r)=(r^2+8)(r^2+3).
\]
The radial part is bounded by the full physical energy because the confocal radial coordinate is orthogonal to the slices. It gives a strong \(L^2(S^2)\) trace at \(r=0\) by integrating the angular-valued derivative from a positive slice. The local chart near each point off the angular equator is regular up to the appropriate slit face. Thus the Sobolev trace there is zero, and the angular trace is zero on the sphere since the angular equator has measure zero. Each angular projection therefore uses the branch \(R_D(0)=0,\ R_D'(0)=1\), **in every parity**. A nonzero \(R_D(r_0)\) identifies the projection with the corresponding multiple of \(R_D\). Equivalently, the Sturm estimate for \(\tau<38\) rules out a second zero between zero and \(r_0\), and the positive radial coefficient for \(\tau\ge38\) rules it out for the tail. [Sturm estimate](triaxial-core-k6-index.md#the-exact-count-on-the-measuring-core) · [High-mode positivity](triaxial-core-k6-mirror.md#exact-tail-sign-at-k6)

Let \(S(1)=0\), \(S'(1)=1\) be the wall-normalized radial solution, and let \(a_Y=I'_Y(1)-(O'_Y(1)/O_Y(1))I_Y(1)\) be the actual traveling-wave wall coefficient. Set \(c_Y=(\Re a_Y,\Im a_Y)^\mathsf{T}\). The exact defect matrix is the sum of terms
\[
  \sqrt{D(r_0)}\,S(r_0)
      \left(S'(r_0)-S(r_0)\frac{R_D'(r_0)}{R_D(r_0)}\right)c_Yc_Y^\mathsf{T}.
\]
The factor \(\sqrt{D(r_0)}\) is the conormal area conversion. At \(\tau\ge38\) the radial potential in the coercive form is positive on \([0,1]\), so \(S(r_0)<0<S'(r_0)\), and \(R_D(r_0),R_D'(r_0)>0\). Every omitted term is therefore negative semidefinite. The series can be paired in the physical trace spaces, or evaluated on finite angular boundary projections, which converge in \(H^{1/2}(\partial B)\) by angular elliptic regularity and the smooth continued outer data. The free variational Dirichlet-to-Neumann map is continuous in those trace spaces. [Pairing and coefficient formula](triaxial-core-modal-tail.md)

The [interval driver](../experiments/certify_triaxial_core_k6_slit.py) reuses the validated angular count and outgoing transfer at \(k=6\) and evaluates every exact mode with \(\tau<38\). Its only change to the free radial branch is using \(R_D\) regardless of reflection parity.

With round degree 44 and 128-bit Arb precision, the angular count is 561 and the retained count is 416. The entries of the finite upper matrix are enclosed by the printed balls
\[
     -713.53309\pm3.51\cdot10^{-6},\qquad
     3.69448\pm6.60\cdot10^{-6},\qquad
     -736.8782\pm4.42\cdot10^{-5}.
\]
The Arb Gershgorin upper bound is less than \(-709.83860\). The driver checks the rational threshold \(-709\) for the largest eigenvalue of the finite upper matrix, which is also an upper bound for the full defect. Thus the measured defect is strictly negative in **every** unit real phase. This excludes an exact match for every \(C\Subset B\) with \(F\subset\overline C\). The Cauchy data on \(\partial B\) converge for the affine-radial perturbation of \(E\), and a distinct same-data comparison lies compactly inside the measuring core for sufficiently small perturbations. The coercive free filling is fixed and continuous in its boundary data, so the strict measured inequality persists. [Affine-radial continuation and confinement](affine-radial-confocal-depth.md)

The run used Python 3.12.3, python-flint 0.9.0, NumPy 2.3.5 and SciPy 1.17.0.

    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 uv run --offline --python 3.12 \
      --with python-flint --with numpy --with scipy \
      python experiments/certify_triaxial_core_k6_slit.py

## Comparators with a small physical trace on the focal disk

Fix a strictly smaller confocal core \(B_*\Subset B\), for example the radius \(357/1000\). Write \(\widetilde u_C\) for the physical total field extended by zero through \(C\). There exist \(\epsilon,c>0\) such that every smooth comparator with connected exterior and \(\overline C\subseteq\overline B_*\) satisfies
\[
           \|A_C-A_E\|_{L^2(S^2)}\ge\epsilon
           \quad\hbox{or}\quad
           \|\widetilde u_C|_F\|_{L^2(F)}\ge c .
\]
The disk trace is the single Sobolev trace of the zero-extended \(H^1\) field. Thus the result also excludes a sequence of comparisons that leave part of the disk geometrically uncovered but have vanishing physical trace on it. The conclusion transfers to reference far fields sufficiently close to \(A_E\) by decreasing \(\epsilon\).

Suppose both terms tend to zero. On a larger fixed truncating sphere use the usual incident lift, equal to the original incident wave near \(B\) and zero near the sphere, to produce the outgoing-DtN energy inequality for the zero-extended fields. In a hypothetical diverging \(H^1\) sequence, normalize as in the [subcritical carrier proof](subcritical-carrier-triaxial-gap.md). The normalized far fields vanish. Passage to the outgoing exterior Green representation on an intermediate free sphere and Rellich give a zero limit outside \(\overline B_*\). The normalized trace on \(F\) tends to zero by hypothesis, so the weak limit is supported in \(\overline B_*\) and has zero trace on \(F\). It lies in \(H^1_0(G)\): first truncate in magnitude to reduce to bounded functions, remove the rim by logarithmic cutoffs of vanishing Dirichlet energy, then use the zero-trace characterization in the flat half-neighborhoods of the remaining disk. The cutoffs converge in \(H^1\) for bounded functions by their vanishing energy and shrinking support. The remainder is supported away from the rim, so a partition of unity and local zero-trace approximation on each half-neighborhood give smooth approximants supported away from the disk. The same characterization applies to functions of zero outer trace without the strictly smaller support. [Rim cutoff](triaxial-focal-disk.md#no-interior-patch-admits-one-extension-from-both-faces)

The normalized limit has nonpositive energy by the same spherical DtN estimate and weak lower semicontinuity. Coercivity on \(G\) forces it to vanish. Strong \(L^2\) convergence and the energy inequality contradict unit normalized \(H^1\) norm. The original sequence is therefore bounded. Its weak limit has zero trace on \(F\), and convergence in the free collar of \(\partial B\) gives the actual reference Cauchy data there. Use the real quadrature, for which Green's identity on each perforated core gives energy \(\langle g_j,f_j\rangle\). Strong \(L^2\) convergence and weak lower semicontinuity bound the limit energy above by \(\langle g,f\rangle\). The limit is an admissible slit filling by the same trace characterization, so its energy is at least that of the free slit filling. This makes the measured real-quadrature defect nonnegative, contradicting the certificate.
