# Directional support from the physical current

Let \(u= e^{ikd\cdot x}+u^s\) be the physical traveling total field of a smooth bounded inner obstacle \(D_i\) with connected exterior \(X_i\), \(k>0\), \(d\in S^2\). Its current is \(J=\operatorname{Im}(\bar u\nabla u)\). Suppose a strictly enclosing smooth \(D_o\) with connected exterior has the same far field, so \(u=0\) on both walls of the shell \(\Omega=D_o\setminus\overline D_i\). The result below allows arbitrary shapes and does not require an equator or any spectral multiplicity bound. [Physical shell reduction](shell-matching.md)

Fix any unit vector \(n\) with \(n\cdot d>0\), and set \(J_n=n\cdot J\). Every open interval of heights \(t=n\cdot x\) met by the shell contains heights of points in \(\Omega\) with \(J_n<0\) and of points in \(\Omega\) with \(J_n>0\). Consequently, defining backflow in the **actual inner exterior** as \(B_n=\{x\in X_i:J_n(x)<0\}\), one has
\[
     \inf_{B_n} n\cdot x\ \le\ \inf_{\overline D_o}n\cdot x
       \ <\ \sup_{\overline D_o}n\cdot x\ \le\ \sup_{B_n}n\cdot x .  \tag{1}
\]
These are directional constraints on every realizing outer wall, even if another test already gives a containing ball. In particular, if the *inner* physical field satisfies \(J_n\ge0\) either on all of \(\{x\in X_i:\ n\cdot x>h_{\overline D_i}(n)\}\) or on all of \(\{x\in X_i:\ n\cdot x<-h_{\overline D_i}(-n)\}\), there is no strict enclosure with the same data. Here \(h_K(n)=\sup_{x\in K}n\cdot x\). The sign test can in principle be certified from the inner solution on a compact observation region, since its far-zone current is positive. This note does not verify that supporting-half-space sign for a new obstacle class.

Indeed, extend \(J|_\Omega\) by zero. Its divergence vanishes distributionally because both Helmholtz components have a real potential and the inner and outer Dirichlet traces give zero boundary current. Test against a function of \(n\cdot x\) times a transverse cutoff equal to one on the support. Integrating across the planes gives
\[
                       \int_{\Omega_t} J_n\,dS=0\quad\text{for a.e. }t,
       \qquad \Omega_t=\Omega\cap\{x:n\cdot x=t\}.                 \tag{2}
\]
In fact the zero-extended current is continuous with bounded support, so the slice integral is continuous and the equality holds at every \(t\). This is the [cross-section identity](current-obstruction.md#cross-sections-and-isolated-phase-vortices) after rotating the cutting direction.

If a height interval met by \(\Omega\) missed the negative current, (2) and continuity would force \(J_n=0\) on the nonempty open shell portion with heights in that interval. The same reasoning applies if positive current is missing. The scalar \(J_n\) is real analytic throughout the connected inner exterior, so it would vanish everywhere there. The differentiable outgoing asymptotic, or differentiation of the physical compact-wall layer, instead gives \(J_n=k(n\cdot d)+O(|x|^{-1})\). This proves the density statement. The infimum and supremum of the heights in the shell equal those on the outer solid, since every outer wall has an interior collar disjoint from the inner solid. Strict inclusion increases both supporting heights compared with the inner solid. This proves (1) and the half-space exclusion.

There is also a slice area budget independent of any fixed outer geometry. Suppose the actual inner field has \(J_n\ge b>0\) on \(X_i\setminus B_R\). Such \(b\) and \(R\) exist from the outgoing asymptotic. For every cut,
\[
   |\Omega_t\setminus B_R|_2
       \ \le\ b^{-1}\int_{\Omega_t\cap B_R} (J_n)_-\,dS
       \ \le\ b^{-1}\int_{X_i\cap B_R\cap\{n\cdot x=t\}} (J_n)_-\,dS .
                                                                    \tag{3}
\]
This follows directly from (2), by moving the contribution inside \(B_R\) to the right and using the positive lower bound outside. Therefore all height-weighted integrals of the remote shell area, with nonnegative weights, have a physical backflow budget from (3). For example the absolute value of any longitudinal Fourier moment of \(\mathbf 1_{\Omega\setminus B_R}\) is bounded by \(b^{-1}\int_{X_i\cap B_R}(J_n)_-\,dx\).

For the entire shell, multiplying (2) by \(e^{-i\tau t}\) gives the exact identity
\[
 k(n\cdot d)\widehat{\mathbf1_\Omega}(\tau n)
    =-\int_\Omega e^{-i\tau n\cdot x}\bigl(J_n-k(n\cdot d)\bigr)\,dx
       \quad (\tau\in\mathbb R).
\]
In particular its absolute value is bounded by the \(L^1\) current error on the candidate shell divided by \(k(n\cdot d)\). A strict violation of either this bound or (3) certifies nonmatching of the proposed walls.

For comparison, in the four-channel target stress one may set \(X_m(N)=(N_1+iN_3)^m\,J_{13}N\), interpreted using real and imaginary parts, with \(J_{13}\) the skew rotation sending coordinate \(1\) toward \(3\). This gives the ideal integrand \(imk^2 e^{imkz}\) for the incident profile alone, with \(d=e_z\). In the physical remote region its pointwise error is \(O_{m,k}(|x|^{-1})\), since the normalized vector and its gradient are uniformly close to the ideal ones. This yields longitudinal volume Fourier bounds after estimating the remaining near-shell term, but does not remove cancellation there. The direct current budget (3) has no factor depending on Fourier order and already implies the indicated bound using only the negative current. Neither constraint supplies a universal sign theorem for the physical current near the inner wall. [Four-channel tensor test](four-channel-phase-overlap.md)
