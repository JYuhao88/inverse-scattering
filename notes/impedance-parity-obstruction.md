# The projected impedance relation permits an abstract parity match

The actual outer Neumann traces of the cosine and sine incidences can be tested together by the [mixed impedance relation](impedance-trace-distance.md). If a mirror-axial traveling wave matches, its two standing channels must both land in the vertical parts of the corresponding shell relations. The [measured radiation Gram matrices](measured-radiation-rank.md) can have rank two in both sectors. The following construction isolates what additional information is needed. It extends the [rank-two optical model](rank-two-optical-model.md) to an abstract interface with Green factorization, outgoing flux, an elliptically scaled positive form and a selfadjoint projected Dirichlet-to-Neumann relation. It has both standing matches and rejects non-scattering corrections to either individual standing atom. Its operators are synthetic. In particular its boundary relation is an operator relation on a sequence space, without a Helmholtz domain realizing it.

## Fitting an interface to one parity sector

Use one of the two parity sectors of the optical model. Use inner products linear in the first slot. Its angular Hilbert space is \(\mathcal H\). Let \(e_0,e_1,\ldots\) be the real polynomial orthonormal basis there. The polynomials \(e_n\), \(n\ge1\), vanish at the endpoints \(1,-1\); \(e_0(1)\ne0\). The two real test profiles \(h_1,h_2\) vanish at the endpoints and have \((e_0,h_j)\ne0\). The unitary \(V\) acts on their orthogonal lines by \(i,-i\), respectively, and is the identity on their orthogonal complement. Let \(\delta\) be the parity standing atom. Work in angular coordinates where the time-reversal conjugation is ordinary conjugation, absorbing the constant phase of odd data into that coordinate change. Let \(S'_i,S'_o\) be the congruent unitary scattering matrices of the optical model. Write \(W=V S_o^{1/2}\), using the diagonal half phases of the original \(S_o\), and put \(f_n=W e_n\). The relative operator is still diagonal in this basis, since these phases only rotate the individual eigenvectors. Then
\[
 B=(F'_i-F'_o)(S'_o)^*,\qquad
 Bf_0=0,\quad Bf_n=b_nf_n,\quad
 b_n=\frac{e^{i\epsilon_n}-1}{i\kappa},\qquad \kappa=\frac{k}{2\pi}.
\]
In particular \(\operatorname{Im} b_n=\kappa |b_n|^2/2\), \(\operatorname{Re} b_n>0\), and \(\arg b_n=\epsilon_n/2\). Choose the already small positive \(\epsilon_n\) to tend to zero fast enough for the analytic kernel series below.

Take a new boundary Hilbert space \(\mathcal M=\mathbb C^2\oplus \ell^2(\mathbb N_{>0})\); call its first two coordinates \(r,s\) and denote their span by \(Z\). Let \(d_n=(1+n)^{-1}\), set \(s_n=(|b_n|/(4\pi d_n))^{1/2}\), and choose a real parity polynomial \(h\perp e_0\) with \(h(1)\ne0\). For example one may take \(t^2-\tfrac13\) in the even sector and \(t^3-\tfrac35 t\) in the odd sector. Define the Green and boundary operators on coordinate vectors by
\[
 \begin{array}{c|ccc}
   &e_r&e_s&e_n^{\mathcal M}\ (n\ge1)\\ \hline
  G&f_0&Wh&s_n f_n\\
  A&0&0&a_n e_n^{\mathcal M},\qquad a_n=b_n/(4\pi s_n^2).
 \end{array}
\]
The tail of \(G\) converges uniformly on the angular compact interval for every \(\ell^2\) input, by Cauchy–Schwarz and a choice of \(\epsilon_n\) with \(\sum_n s_n^2\|f_n\|_\infty^2<\infty\). It also defines an entire angular map of finite exponential type if the \(\epsilon_n\) decay as in the optical model with one extra polynomial factor to absorb \(d_n^{-1}\). Each tail term vanishes at the endpoints because \(e_n,h_1,h_2\) do. Because \(h\perp e_0\), the series for \((S_o^{1/2}-I)h\) converges uniformly to an endpoint-vanishing function. Thus \(Wh\) has the same nonzero endpoint value as \(h\) and is orthogonal to \(f_0\). If a boundary input has \(G p=0\), first pair with \(f_0\) to eliminate its \(r\) coefficient, then evaluate at \(1\) to eliminate \(s\); orthogonality of the \(f_n\) eliminates the tail. Thus \(G\) is injective and has dense range since its columns include every \(f_n\) up to a nonzero factor.

By construction the exact relative factorization and flux identities hold:
\[
            B=4\pi G A G^*,\qquad
            \operatorname{Im} A=k A^*G^*G A .
\]
For the second identity the compression of \(G^*G\) to \(Z^\perp\) is diagonal with entries \(s_n^2\), and the identity on that block is \(\operatorname{Im}a_n=k s_n^2|a_n|^2\). Also \(\ker A=\ker A^*=Z\) and \(\operatorname{Re}a_n=d_n\cos(\epsilon_n/2)\). Thus in the scale \(X\) with tail norm squared \(\sum_n d_n|p_n|^2\) and its dual \(X'\) with weights \(d_n^{-1}\), \(A:X\to X'\) has a coercive real part on the complement of its two-dimensional kernel. This is diagonal order-one scaling in an abstract basis, rather than locality in coordinates of a physical wall.

The half phases also preserve the wave-level reality identity. In these angular coordinates, \(S'_o\overline{W\xi}=W\overline{\xi}\), because \(V^T=V\) and \(S_o\overline{S_o^{1/2}\xi}=S_o^{1/2}\overline{\xi}\). All input profiles \(e_0,h,e_n\) of \(W\) are real, so \(S'_o\overline{Gp}=G\bar p\). Thus the Neumann operator below transports corrected time reversal to ordinary conjugation on the boundary.

Apply \(G^*\) to atomic data using evaluation of the angular functions in its columns, and define \(Q_o=4\pi G^*S'_o\). All the displayed factorizations then have the expected meaning for the atom as well. The regular matched input \((V^T)^{-1}e_0\) is sent by \(S'_o\) to \(iVe_0\), a nonzero multiple of \(f_0\), so its \(Q_o\) image is a nonzero \(r\)-coordinate. The atom \(\delta\) is sent by \(S'_o\) to itself plus a multiple of \(f_0\). Its \(Q_o\) image lies in \(Z\), since the \(f_n\) vanish at the endpoints, and its \(s\)-coordinate is nonzero by the endpoint value of \(Wh\). In the coordinates with a real standing atom, the latter component is real and the \(r\) component has phase \(e^{i\pi/4}\) times the nonzero real \(e_0\)-moment. The real and imaginary Neumann quadratures therefore span the real vertical space, and the two matched Cauchy data span its complexification. In fact \(Q_o\) is injective on the expanded angular space. If \(G^*(a\delta+g)=0\) with \(g\in\mathcal H\), pair with the tail columns to get \(g\in\mathbb C f_0\), then use the \(Wh\) column to get \(a=0\) and the \(f_0\) column to get \(g=0\). Invertibility of \(S'_o\) extends to this expanded space by the smoothing identity for its inverse.

## A selfadjoint Dirichlet-to-Neumann relation with the exact vertical part

Let \(D^{-1}\) be diagonal multiplication by \(d_n^{-1}\) on the tail, with zero action on \(Z\). Define the synthetic exterior Dirichlet-to-Neumann operator \(\Lambda_o=-\tfrac12D^{-1}+ik G^*G\). It has negative first-order real scaling and the outgoing imaginary flux \(kG^*G\). Interpret \(A^{-1}\) as the inverse linear relation on \(\mathcal M\), so its value at an \(f\in \operatorname{ran}A\) consists of the tail vector with coordinates \(f_n/a_n\), plus the full vertical space \(Z\). The relation
\[
                         \Lambda_\Omega=A^{-1}+\Lambda_o
\]
has the same vertical space and is selfadjoint. Indeed \(\operatorname{Im}(1/a_n)=-k s_n^2\), so its projected operator part on \(Z^\perp\) is just real diagonal multiplication by \(\operatorname{Re}(1/a_n)-1/(2d_n)=(\cos(\epsilon_n/2)-1/2)/d_n\). Its natural square-summability domain is the same as that of \(1/a_n\), since \(\cos(\epsilon_n/2)-1/2\) is bounded below by a positive constant. The component of \(\Lambda_o f\) in \(Z\) can be absorbed into the vertical space. The operator part is therefore a selfadjoint diagonal operator plus the usual vertical relation, and the flux-correct decomposition \(A=(\Lambda_\Omega-\Lambda_o)^{-1}\) holds exactly.

For every positive scalar impedance parameter \(\tau\), the trace under impedance data \(q\) is consequently \((S-i\tau)^{-1}P_{Z^\perp}q\), where \(S\) is that diagonal selfadjoint part. Its squared trace norm, multiplied by \(\tau^2\), increases to \(\|P_{Z^\perp}q\|^2\). The vanishing residual also persists under all volume-lift observations that factor through this same projected resolvent, as in the [large-impedance shell mass formula](large-impedance-mass.md). The Robin Dirichlet values for both physical-analogue channels above remain zero for every \(\tau\). The same is true of arbitrary bounded impedance multipliers whenever the mixed relation is invertible, because a vertical vector has zero first coordinate.

## The individual optical operators reject a corrected atom

The synthetic pair can retain a further physical necessary condition. For either \(j=i,o\), no nonzero atomic incidence \(a\delta\) can be made non-scattering by adding a regular \(L^2\) correction \(g\) in the same parity sector. To see this, let \(w=V(a\delta+g)\); its atom is still \(a\delta\). The equation \(F'_j(a\delta+g)=0\) gives
\[
                (S_j-V^{*2})w=0,\qquad
                S_j-V^{*2}=(S_j-I)+2(P_{h_1}+P_{h_2}).
\]
Here \(S_j\) is the original diagonal unitary before congruence. Take the imaginary part of the quadratic pairing with \(w\); it is valid for the measure because both terms on the right have smooth kernels. The projection term is real. The imaginary quadratic form of \(S_j-I\) is the sum of positive weights times squared moments in the \(e_n\), including \(e_0\), because all the chosen phases are in \((0,\pi)\). Hence all these moments vanish. With the endpoint values of the \(e_n\), this forces the regular part of \(w\) to be a multiple of \(e_0\) canceling precisely the nonzero \(e_0\)-moment of the atom. Then \((S_j-I)w=0\), and the original equation gives \(P_{h_1}w=P_{h_2}w=0\). But the \(h_j\) have zero endpoint value and nonzero overlaps with \(e_0\). The multiple of \(e_0\), and therefore the atom and the whole \(w\), must be zero. Taking the even and odd direct sum also rules out a corrected traveling atom in this model.

The direct sum has an abstract match in both standing sectors, exact two-dimensional vertical parts, and rank-two measured radiation in both sectors, as proved by the optical construction. Thus the rank-two Gram tests, projected impedance form, and positivity of the Green flux alone are compatible with the full pair of formal matches. The example does not impose the metric and differential restrictions of an actual shared shell. A fixed-frequency exclusion from the mixed relation would need an additional constraint on its physical realization, for example a geometric estimate on the images of its vertical vectors under angular reconstruction. No such estimate is supplied here. The [tuned double-ring construction](double-ring-physical-traces.md) provides genuine exact-double geometry where direct trace estimates supply that further information.
