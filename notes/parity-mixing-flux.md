# A parity-mixing flux test for the physical two-wall match

Fix a positive wavenumber and a strictly nested smooth coaxial pair with a common equatorial mirror and connected exteriors. In the closed shell, take the four real quadratures \(U=(U_+,U_-)\) of the physical inner cosine and sine total fields. The fields vanish on the inner wall and solve the same real Helmholtz equation. The following test uses their values and normal derivatives on a prescribed candidate outer wall. It works before a match is assumed and imposes no upper bound on the shell multiplicities. Independent real changes of basis within either block are allowed. [Physical shell reduction](shell-matching.md) · [Standing quadrature independence](time-reversal.md)

Set \(A=|U|\), \(N=U/A\) off the common zero set, and \(s=|N_+|^2\in[0,1]\). Let \(P\) be the real orthogonal projection of the field-value space onto the even block. Define a nonnegative measure \(\mu\) and signed measures \(\beta,b\) on \(\mathbb R\), supported in \([0,1]\), by
\[
 \begin{split}
 \mu&=s_*(A^2|\nabla s|^2\,dx|_\Omega),\\
 \beta&=s_*\!\left(2A^2\bigl(|\nabla N_+|^2-s|\nabla N|^2\bigr)
                                      \,dx|_\Omega\right),\\
 b&=s_*\!\left(2A(PN-sN)\cdot\partial_{\nu_o}U\,dS|_{\Gamma_o}\right).
 \end{split}                                                     \tag{1}
\]
All densities are set to zero at \(U=0\). The derivative terms in the volume are bounded by constants times \(|\nabla U|^2\), since differentiating its radial normalization costs at most \(A^{-1}\). On the wall \(|PN-sN|^2=s(1-s)\le1/4\), so
\[
                    |b|(\mathbb R)
           \le \|U\|_{L^2(\Gamma_o)}\|\partial_{\nu_o}U\|_{L^2(\Gamma_o)} .
 \tag{2}
\]

## Transport in the amplitude fraction

For every smooth real test \(\psi\) on \([0,1]\),
\[
                       \int \psi'\,d\mu+\int\psi\,d\beta=\int\psi\,db .
 \tag{3}
\]
To prove (3), test the weak Green identity for each \(U_i\) against
\(2U_i(\mathbf 1_{i\in+}-s)\psi(s)\) and sum. These tests are Lipschitz compositions of \(U\): as maps of the field values they are homogeneous of degree one, with uniformly bounded derivatives off the origin. They have zero trace on the inner wall. The volume potential cancels since \(U\cdot(PU-sU)=0\). Off the common zero set,
\[
 \sum_i (\mathbf 1_{i\in+}-s) U_i\nabla U_i
                           =\tfrac12 A^2\nabla s .
\]
This gives the coefficient of \(\psi'\). In the coefficient of \(\psi\), use
\(\nabla U=N\nabla A+A\nabla N\). The \(|\nabla A|^2\) terms cancel, and the cross term \(A\nabla A\cdot\nabla s\) cancels against the term from differentiating \(-sU\). The remainder is precisely the integrand of \(\beta\). Sobolev locality makes the interior integrands zero almost everywhere on the common zero set, so no nodal-set smoothness hypothesis is needed.

In distributions (3) states \(D\mu=\beta-b\). Testing with a constant shows that \(\beta-b\) has total mass zero. Put
\[
                      W(r)=(\beta-b)((-\infty,r]).
\]
This right-continuous bounded-variation function vanishes outside \([0,1]\) and has distributional derivative \(\beta-b\). Thus \(\mu-W(r)\,dr\) is a constant distribution with compact support, hence zero. In particular \(W\ge0\) almost everywhere, and right continuity gives this inequality for every \(r\).

It follows that the negative part of any lower cumulative drift, or the positive part of any upper cumulative drift, is bounded by the same actual wall residual:
\[
 \max\left\{-\beta([0,r]),\,\beta((r,1]),\,0\right\}
 \ \le\ \|U\|_{L^2(\Gamma_o)}\|\partial_{\nu_o}U\|_{L^2(\Gamma_o)}
 \quad(0\le r\le1).
 \tag{4}
\]
The lower bound is \(W(r)\ge0\) after discarding \(b([0,r])\) of either sign. The upper bound uses the zero total mass of \(\beta-b\). At an exact match the right side of (4) vanishes, because the reference physical field has zero outer trace. Therefore a negative lower cumulative drift certifies nonmatching, even at exact \((2,2)\). In addition the cumulative drift at a match is the density of the mixing energy measure \(\mu\). If \(s\) has a regular interior level at a point with \(A>0\), local level coordinates and continuity give a strictly positive lower bound on this density on a small interval about that value. In a connected mirror shell meeting the equator, \(s\) cannot be constant: the odd block vanishes on the equator and the even block cannot vanish identically on an open equatorial patch by zero Cauchy data there. On a small ball about a point of that patch where the even block is nonzero, the total amplitude stays positive. The odd block cannot vanish on any open subset of that ball, so \(s\) is nonconstant there and its gradient is nonzero somewhere. Consequently the mixing occupation measure is nonzero.

## Smooth probes and the distinction from separate phase tests

It is also possible to avoid hard cutoffs. For any smooth nonincreasing \(0\le\psi\le1\), (3) and \(\mu\ge0\) imply
\[
                  -\int\psi\,d\beta
                       \le \|U\|_{L^2(\Gamma_o)}
                                    \|\partial_{\nu_o}U\|_{L^2(\Gamma_o)} .
 \tag{5}
\]
These are fixed bounded probes of the physical inner volume field in a prescribed shell. They provide a sufficient exclusion when their signed margin has been verified. They can be applied separately to every real invertible choice of basis preserving the two parity blocks. [Lean cutoff, cumulative inequality and boundary Cauchy estimate](../InverseScattering/ParityMixingFlux.lean)

The drift compares the two parity amplitudes, including their internal phases. Where \(0<s<1\), locally write
\(N=(\sqrt{s}\,(\cos\theta_+,\sin\theta_+),\sqrt{1-s}\,(\cos\theta_-,\sin\theta_-))\).
Then its scalar volume density equals
\[
  A^2\left[\frac{1-2s}{2s(1-s)}|\nabla s|^2+
          2s(1-s)(|\nabla\theta_+|^2-|\nabla\theta_-|^2)\right].
\]
Use (1) rather than this phase formula at a zero of an individual block. The separate phase flux laws involve the distribution of each \(\theta_\pm\). Formula (4) instead requires an ordering of the drift integrated over sublevel sets of the *relative amplitudes*. No sign of this drift for all hypothetical matches follows from positivity of energy alone. The test supplies a fixed-pair certificate at arbitrary shell multiplicity but does not establish that every physical pair violates it. [Separate phase-energy laws](two-wall-phase-energy.md)

A strictly negative smooth-probe margin in (5) is stable under small mirror-preserving smooth wall perturbations and small frequency changes. Pull back the domains by smooth normal-graph charts. The physical fields converge with their first derivatives up to the inner Dirichlet boundary by the continuous direct problem and local boundary regularity, and the shell Jacobians converge. The quadratic drift integrand times \(\psi(s)\) converges pointwise away from the common zero set of the limiting fields, which has volume measure zero since one nonzero real quadrature is real analytic in the interior. Its magnitude is dominated by a common multiple of the squared gradient bound. Dominated convergence gives continuity of the smooth-probe volume integral. Thus a positive certificate persists even if the shell eigenvalue multiplicities change under the perturbation. If the symmetry is broken, the four-field test requires both opposite traveling incidences to match. One traveling match without mirror symmetry gives only the two original real quadratures by this reasoning. [Direct solution continuity under smooth domain changes, Theorems 4.1 and 4.3](https://arxiv.org/pdf/2110.05393#page=11)
