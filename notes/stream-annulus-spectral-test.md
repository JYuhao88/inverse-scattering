# Phase winding as a quantitative shell spectral test

Consider a strictly nested smooth axisymmetric and equatorially symmetric sound-soft pair at a fixed positive wavenumber \(k\), with one axial plane wave. Under a putative match let \(O\) be the physical odd standing total field. On the upper half of the selected shell component \(G^+\) it is a complex axisymmetric Dirichlet eigenfunction at \(\lambda=k^2\). Its real and imaginary parts are independent on every open subset of the connected physical exterior. Let \(M\) be the part of its upper meridian with \(\rho>0\). Use the ordinary shell topology in which the meridional stream \(\Psi\) is continuous and zero on the full boundary of the bounded meridian \(M\). This holds when the physical boundary arcs, equator and axis form a single boundary curve. The annulus test below only needs the selected stream levels to stay in the interior and away from the axis, so it also works when boundary constants differ. [Physical standing modes](uniqueness.md#axial-incidence-with-a-common-mirror-plane) · [Meridional stream and its boundary normalization](current-obstruction.md)

Write \(J=\operatorname{Im}(\bar O\nabla O)\), so \(\nabla\Psi=(\rho J_z,-\rho J_\rho)\). Set
\[
          A=\rho |O|^2 .
\]
The identities below use the actual inner field in the shell. They give necessary bounds at arbitrary shell eigenvalue multiplicity and require no analytic continuation of either wall. They do not assert that the measured stream must violate one of those bounds.

## Quantized phase energy on each level loop

At any regular value \(t\ne0\) with a nonempty level set, that set is a compact smooth one-manifold in \(M\) and is disjoint from \(O=0\), since \(O=0\) implies \(\nabla\Psi=0\). Every component \(\gamma\) is a circle. With \(\phi\) a local argument of \(O\),
\[
                   A^{-1}\nabla\Psi=(\phi_z,-\phi_\rho).
\]
Orienting \(\gamma\) as the boundary of \(\{\Psi>t\}\), including the appropriate reversed orientation for hole boundaries, gives \(\partial_\tau\phi=-|\nabla\Psi|/A\) at every point. The phase is strictly monotone along that oriented loop. Consequently
\[
     \int_\gamma \frac{|\nabla\Psi|}{A}\,ds
           = 2\pi\,|\deg_\gamma(O/|O|)|\ge2\pi .                        \tag{1}
\]
The degree comes from the covering \(e^{i\phi}\) or by summing local argument increments. Equation (1) makes no assumption about whether the enclosed zero set consists of isolated vortices.

For almost every real \(t\ne0\) let \(N(t)\) be the sum of the absolute degrees on its level loops, with \(N(t)=0\) for an empty level. Sard's theorem makes the exceptional critical values negligible. Coarea and (1) give
\[
    \int_{M}\frac{|\nabla\Psi|^2}{A}\,d\rho\,dz
         = 2\pi\int_{\mathbb R} N(t)\,dt .                             \tag{2}
\]
The left integrand is read as zero where \(O=0\). Its value equals \(\rho(|\nabla O|^2-|\nabla|O||^2)\) almost everywhere. This follows from the phase formula off the zero set and the almost-everywhere vanishing of Sobolev gradients on a zero level. It is integrable. Coarea can first be used on compact strips of nonzero levels and then passed to the full stream range. The gradient also vanishes almost everywhere on \(\{\Psi=0\}\).

The odd restriction to \(G^+\) has a positive lowest eigenfunction and the scalar \(|O|\) belongs to its Dirichlet form domain. Let \(\lambda_1^-\) be its lowest axisymmetric Dirichlet eigenvalue. Rayleigh's inequality and the original eigenfunction equality imply
\[
   (k^2-\lambda_1^-)\int_M A\,d\rho\,dz
                 \ \ge\ 2\pi\int_{\mathbb R} N(t)\,dt
                 \ \ge\ 2\pi(\max_{\overline M}\Psi-\min_{\overline M}\Psi).
                                                                        \tag{3}
\]
Indeed the connected stream range is an interval and every regular interior level in it has a loop. The 3D angular factor \(2\pi\) is common to the eigenfunction and Rayleigh energies and is divided out before using (2). The stream is nonconstant, since otherwise \(J\) vanishes and the two physical quadratures have a nontrivial real relation by continuation. This gives an explicit stream-dependent refinement of the strict ground-state gap. A count of level loops already gives a lower bound on \(N\), even without evaluating their multiplicities. The analogous even-sector inequality uses the even extension of the upper amplitude, with its natural equatorial Neumann form domain.

## Exact test functions from the stream

Let \(F\) be a real smooth function of compact support in nonzero interior stream levels. Put \(v=|O|F(\Psi)\), extended by zero outside the chosen compact stream range. Write the shifted axisymmetric energy per unit azimuthal factor as
\[
                    Q_\rho(v)=\int_M \rho (|\nabla v|^2-k^2|v|^2).
\]
Testing the equation for \(O\) with \(O F^2\) gives \(Q_\rho(OF)=\int_M A|\nabla F(\Psi)|^2\). Subtracting the phase energy of \(OF\) gives the exact one-dimensional form
\[
 \begin{aligned}
    Q_\rho(|O|F(\Psi))
       &=\int_{\mathbb R}\bigl(P(t)|F'(t)|^2-2\pi N(t)|F(t)|^2\bigr)\,dt,\\
 P(t)&=\sum_{\gamma\subset\{\Psi=t\}}\int_\gamma A|\nabla\Psi|\,ds .
 \end{aligned}                                                          \tag{4}
\]
At critical levels this is an almost-everywhere formula. The same argument works for functions supported on a particular connected interior collection of level components, when they vanish at its artificial boundary. Value cutoffs or ordinary zero extension at regular stream levels justify the Dirichlet form test.

The negative index of this one-dimensional form is a lower bound for the number \(r_-\) of odd axisymmetric eigenvalues **strictly below** \(k^2\), by min–max and the trial map \(F\mapsto |O|F(\Psi)\). A negative-definite trial subspace maps injectively by (4). Independent tests on disjoint stream bands have disjoint physical support. This counts strict lower modes separately from the double or higher multiplicity at \(k^2\).

## The full product form on a regular stream annulus

Let \(I=(t_0,t_1)\) be bounded away from zero, \([t_0,t_1]\) regular interior levels, and select a single connected component \(C\) of the band. Following \(\nabla\Psi/|\nabla\Psi|^2\) over this compact band identifies \(C\) with \(I\times S^1\), one circle at each level. Its common absolute phase degree is some integer \(j\ge1\). Since the fundamental group of the annulus is generated by a level loop, \(O/|O|\) has a smooth \(j\)-th root on \(C\). Write that root locally as \(e^{i\vartheta}\). It gives a global circle coordinate \(\vartheta\), with degree \(1\) or \(-1\) on each level and a nonzero derivative of constant sign there by (1). Hence \((t,\vartheta)=(\Psi,\vartheta)\) is a diffeomorphism onto \(I\times S^1\). Its derivatives satisfy
\[
 \nabla t\perp\nabla\vartheta,\qquad
 |\nabla\vartheta|=\frac{|\nabla t|}{j A},\qquad
 |\det D(t,\vartheta)|=\frac{|\nabla t|^2}{j A}.
\]

For any real \(G(t,\vartheta)\) with Dirichlet ends at \(t=t_0,t_1\), apply the same physical multiplier identity to \(OG\). In the product coordinates it yields
\[
   Q_\rho(|O|G)
       =j\int_I\int_{S^1}
          \left(A(t,\vartheta)^2|\partial_t G|^2
                  +j^{-2}|\partial_\vartheta G|^2-|G|^2\right)
                         d\vartheta\,dt .                              \tag{5}
\]
The formula follows first for smooth compactly supported tests and extends to the Dirichlet form domain on the compact regular annulus. Its image is extended by zero across the level boundaries and used in \(G^+\). The nonzero amplitude and regular diffeomorphism make this trial map injective.

In particular take \(A_*\ge\sup_C A\) and \(L=t_1-t_0\). Every pair \((n,m)\), \(n=1,2,\ldots\), \(m\in\mathbb Z\), satisfying
\[
                        A_*^2(n\pi/L)^2+m^2/j^2<1                     \tag{6}
\]
contributes one real strict lower odd mode in the min–max estimate. Use the product sine modes in \(t\), the constant mode for \(m=0\) and the sine and cosine for the two signs of each \(m\ne0\). The form with \(A^2\) replaced by \(A_*^2\) is larger and diagonal on these products. Therefore their whole span is negative for (5). The counts add over disjoint regular annuli. If the resulting lower bound on \(r_-\) exceeds the actual odd count, matching is impossible. A sufficient simple case for one direction is \(L>\pi A_*\); high winding can give several directions on a single annulus. This test needs neither isolated vortex detection nor an upper bound on the resonant multiplicities. It leaves open whether every physical matched pair has regular stream bands strong enough to contradict its spectrum.
