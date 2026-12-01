# A common source-free cone for star-shaped quartic comparisons

Fix \(c>0\), \(k>0\), and one axial traveling direction \(d=\pm e_3\). Write \(r=|x|\), \(z=x_3\) and \(\rho=|(x_1,x_2)|\), and put
\[
 D=\{r^2+z-c<r\},\qquad I=\{r^2+z-c<-r\},\qquad
 a=\sqrt{1+c}-1,\qquad h_D=1+\sqrt{1+c}.
\]
Assume \(\lambda_2(I)>k^2\) in the full Dirichlet spectrum, counting multiplicity. Consider any nonempty family of smooth bounded connected sound-soft domains \(C\) with connected exteriors, \(\overline C\subset D\), whose complex far fields match \(D\) for this experiment. Assume that each wall misses the nonnegative axis and that there is a common positive support margin \(h_0\):
\[
             (x-c_C)\cdot\nu_C(x)\ge h_0>0
                    \quad\text{for every }x\in\partial C
\]
at some center \(c_C\) for each candidate. No finiteness assumption on the family is needed below. The known axial inheritance and first transfer supply rotational invariance of each \(C\) and a physical nodal cap of its total field on \(\partial I\) through \(a e_3\). [Physical first transfer, signed fact 44da4a40bd3ba0e6](../experiments/danus/single-wave-uniqueness/quartic-inner-wall-transfer-review/44da4a40bd3ba0e6.md)

## A uniform cone and an explicit ball

Rotation of \(c_C\) by a half turn about the axis preserves the support inequalities at all wall points. Averaging the two centers gives the axial point \(b\) satisfying the same inequalities, since they are affine in the center. In fact for each \(w\) with \(|w-b|<h_0\) one has \((x-w)\cdot\nu_C(x)\ge h_0-|w-b|>0\) on \(\partial C\). This places \(w\) inside \(C\): if \(w\) is on the wall the scalar product vanishes at \(w\), and if it is outside the closed solid its nearest wall point has outward normal pointing toward \(w\). From an interior \(w\), every boundary crossing on a ray from \(w\) has strictly positive outward radial derivative, so the ray cannot re-enter after it exits. Thus such \(w\) see all of \(C\) by line segments and the open ball \(B_{h_0}(b)\) lies in its star kernel.

The nonnegative axis is exterior because it misses the wall and reaches infinity. Hence \(b=-He_3\) with \(H>0\), and containment in \(D\) gives \(H^2-2H-c<0\), so \(H<h_D\). Also \(h_0\le H\), since \(B_{h_0}(b)\subset C\) misses the origin. If \(y=(y_\perp,z)\in\overline C\) with \(z>0\) and \(\rho/z<h_0/H\), the point \(w=(-Hy_\perp/z,-H)\) is in \(B_{h_0}(b)\). The segment from \(w\) to \(y\) passes through the origin and is in \(\overline C\), also for a boundary endpoint \(y\) by approximation from \(C\). This is impossible. Consequently
\[
                     \mathcal K=\{z>0,\ \rho<h_0 z/h_D\}
                     \ \subset\ \mathbb R^3\setminus\overline C
                     \quad\text{for every candidate }C.
\]
The cone is connected and contains a positive axial ray to infinity. It therefore lies in the unbounded common exterior for every pair of candidates, even if the whole family is infinite. Their physical totals agree there by Rellich and unique continuation, since each has the same far field as \(D\). The intersection \(\partial I\cap\mathcal K\) is the radial image of an open spherical cap and hence connected. Restricting the real-analytic physical total to this analytic surface and using the transferred north nodal patch shows that the total vanishes on all of \(\partial I\cap\mathcal K\). Thus no nonzero return lies in that cap.

Use the common observation ball
\[
                   V=B_\delta\big((a/2)e_3\big),\qquad
                   \delta=\frac{a h_0}{8h_D}.
\]
In a nonempty class \(h_0<h_D\). On the closed ball \(z\ge3a/8\) and \(\rho\le\delta\), so it lies strictly in \(\mathcal K\). It also lies strictly in \(I\): \(r\le5a/8<a\), and \(r^2+r+z\le r^2+2r<c=a^2+2a\). The axial segment from the center of \(V\) towards \(a e_3\) lies in \(I\cap\mathcal K\) until the pole. Thus \(\overline V\) belongs to the component \(W_C\) of \(I\setminus\overline C\) adjacent to the physical nodal cap, for each \(C\).

## Uniform trace and area consequences

Choose a phase \(\xi\) of modulus one so that the real field \(v=\Re(\xi U_C)\) has zero mean on \(V\). All candidates have the same \(v\) there. Its two signs have positive \(L^2(V)\) norms by nontriviality and the mean-zero condition. For each \(C\), let \(F_C=\{x\in\partial W_C\cap\partial I\cap X_C:U_C(x)\ne0\}\), where \(X_C\) is its physical exterior. Equations (1) and (2) of the [signed boundary-return estimate](return-boundary-trace.md) give one common constant \(c_V>0\) and, with \(A_C=\mathcal H^2(F_C)\),
\[
 \int_{F_C}|v|\,dS\ge c_V,\qquad
 A_C\ge
 \left[\frac{2c_V}{\sqrt{\mathcal B^2+4c_V}+\mathcal B}\right]^2,\qquad
 \mathcal B=\frac{\sqrt{L_I}}{2\pi}\,
              \frac{8\pi h_D^3(1+4kh_D)}{h_0^2}.
\]
Indeed \(D\subset B_{h_D}\), since \(z\ge-r\) in its defining inequality. We may therefore take the volume bound \((4\pi/3)h_D^3\) and star-centered radius \(2h_D\) in that estimate. The sectional area-growth constant \(L_I\), the Poisson and Sobolev constants in \(c_V\), and the two sign norms on \(V\) have their meanings there. The ball is explicit in \(c,h_0\). This argument establishes positivity of the common trace and area thresholds without evaluating the common physical field on \(V\) or giving a numerical threshold.

The independent native review verified the uniform cone, observation ball, whole-cap zero trace, and common return-area bound. [Danus receipt](../experiments/danus/signed-runs/return-free-axial-cone/receipt.json)
