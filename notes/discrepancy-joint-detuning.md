# Frequency and direction near a one-wave match with arbitrary sealed pockets

Take two fixed distinct bounded connected smooth sound-soft obstacles with connected exteriors \(X_1,X_2\). Let \(G\) be the unbounded component of \(X_1\cap X_2\) and \(K=\mathbb R^3\setminus G\). At \(k_0>0,d_0\in S^2\), suppose the complex patterns agree in all outgoing directions. Write \(D(k,d)\) for the difference of patterns. Choose a nonempty connected component \(W\) of \(\operatorname{int}K\setminus\overline D_i\) on either physical side \(i\), where \(D_i\) denotes the corresponding solid. Such a chamber exists by distinctness and regular openness. Write \(m_W\) for the real Dirichlet multiplicity of \(k_0^2\) in \(W\), and \(p=\lfloor\min_W m_W/2\rfloor\). Every \(m_W\ge2\).

On any fixed nonempty open observation aperture \(O\subset S^2\), some \(C>0\) and some neighborhood of this match satisfy
\[
 \|D(k,d)\|_{L^2(O)}\ \ge\ C\bigl(|k-k_0|+|d-d_0|^p\bigr).
\]
These are fixed-pair, local constants. The statement holds also when different fields may occur in bounded components of \(X_1\cap X_2\). It extends the [joint estimate for strictly nested walls](joint-incidence-frequency-isolation.md). In particular a fixed pair has finitely many matching frequency–direction pairs on a compact positive frequency band. This is compatible with one isolated exact counterexample.

## Propagating Taylor coefficients from infinity

Use \(\lambda=k^2\), a local analytic directional chart \(d(\alpha)\), and an analytic parameter arc \((\lambda(t),\alpha(t))\) based at the match. Take Taylor coefficients with factorials included, so that a product has the usual convolution of coefficients. For fixed smooth walls the total fields on compact sets up to the wall, their boundary data and the far fields depend analytically on these parameters. One obtains the needed up-to-wall bounds by differentiating the fixed-surface direct problem with smooth data. [Dalla Riva, Luzzini and Musolino, Theorems 4.3–4.5](https://arxiv.org/abs/2110.05393)

If the far difference vanishes through order \(h\), then the physical total differences of all orders \(j\le h\) vanish on \(G\). The zeroth assertion is Rellich and interior continuation. For induction, on a large enclosing sphere both Cauchy traces of every lower difference vanish. In Green's representation outside that sphere, all differentiated free kernels multiply lower zero traces. The surviving coefficient is the outgoing layer at the base wavenumber formed with the \(j\)-th difference traces. The same argument for its far amplitude gives precisely the \(j\)-th far coefficient. Rellich kills the outgoing field outside the sphere. On \(G\) the coefficient solves the homogeneous Helmholtz equation since all lower differences vanish there, so unique continuation gives the claim. The incidence cancels when taking the difference. If a coefficient initially vanishes only as an \(L^2(O)\) function, its analyticity in observation direction extends that identity to the whole sphere.

For every \(j\le h\), the \(i\)-th physical coefficient \(v_j\) restricts to \(H^1_0(W)\). Its continuous boundary values vanish on its own wall. Any other boundary point of \(W\) is on \(\partial G\cap X_i\) and on the other wall; approach it from \(G\) and use the zero coefficients of that wall's Dirichlet data. Smoothness up to the fixed physical wall bounds the gradients on this bounded window. Positive and negative value truncations of the real and imaginary parts are compactly supported inside \(W\) and converge in \(H^1\). This needs no regular boundary for \(W\) and makes no field identification inside a pocket. [Filled-chamber trace construction](physical-current-trapping.md)

If \(r<\infty\) is the first nonzero order of \(\lambda(t)-\lambda_0\) and \(h\ge r\), the equation on \(W\) gives
\[
 (-\Delta-\lambda_0)v_r=\lambda_r v_0,\qquad
 (-\Delta-\lambda_0)v_0=0.
\]
Testing against \(v_0\) using the two zero Dirichlet traces gives \(0=\lambda_r\|v_0\|_{L^2(W)}^2\), an impossibility. The physical field cannot vanish on a nonempty open subset of its connected exterior.

## The angular order and a finite set of receivers

Let \(q\) be the order of the nonconstant directional chart coordinate along the arc, allowing \(+\infty\) for a constant coordinate. If the claimed norm estimate fails, apply real analytic curve selection to the strict inequality
\[
  \|D(\sqrt\lambda,d(\alpha))\|_{L^2(O)}^2
    <\epsilon^2\big((\lambda-\lambda_0)^2+|\alpha|^{2p}\big)
\]
with \(\epsilon>0\) and the base point excluded. The squared norm is real analytic by continuity of the Hilbert inner product. On the resulting nonconstant arc with \(\epsilon\to0\), the far coefficients through \(h=\min(r,pq)\) vanish. The previous paragraph excludes \(r\le pq\). [Real analytic curve selection, Appendix Lemma 5.1](https://arxiv.org/pdf/1410.3312#page=28)

For \(r>pq\), use the parameters at fixed \(k_0\) up to order \(pq\). Write \(d(t)=d_0+t^q b+O(t^{q+1})\), \(b\ne0\). The coefficients of the physical total of orders \(jq\), \(0\le j\le p\), solve the homogeneous equation and have zero trace in each chamber. The incident polynomial multiplying \(e^{ik_0d_0\cdot x}\) has exact degree \(j\) and top term \((ik_0 b\cdot x)^j/j!\). These \(p+1\) coefficients and their conjugates are independent as complex fields on \(W\). A relation would propagate to \(X_i\). On a ray \(x=sv\) with \(b\cdot v\ne0\) and \(d_0\cdot v\ne0\), the incident terms become \(e^{i\omega s}P(s)+e^{-i\omega s}Q(s)=O(1/s)\), \(\omega=k_0d_0\cdot v\). Sequences with \(e^{2i\omega s}=1,-1\) give \(P+Q=P-Q=0\); distinct leading degrees eliminate every coefficient. Taking a chamber attaining the minimum multiplicity now contradicts \(m_W<2(p+1)\). This proves the estimate. Isolation on a compact band follows by compactness and closedness of the set of matches.

The same local lower bound holds using finitely many fixed receivers in any prescribed open aperture. In the Taylor expansion keep the first \(\lambda\)-derivative and the angular derivatives of degrees \(1,\ldots,p\) at fixed \(\lambda_0\). The remaining terms are \(o(|\lambda-\lambda_0|+|\alpha|^p)\) in the uniform norm. Their retained coefficient functions span a finite-dimensional space of analytic functions, on which a finite set of evaluations in the aperture is injective by successively choosing a point where a nonzero kernel element is nonzero. Equivalence of norms on that space gives the bound for the maximum of these evaluations.

## No coherent incident correction cancels frequency detuning

Let \(F_i(k_0)\) act on complex distributions of incident directions, using the smooth scattering kernel and the entire incident field obtained by pairing against \(e^{ik_0\theta\cdot x}\). At the matched wave,
\[
  \left.\partial_\lambda D(\sqrt\lambda,d_0)\right|_{\lambda_0}
        \notin \operatorname{ran}\big(F_1(k_0)-F_2(k_0)\big)
\]
even with this distributional domain. If the derivative equaled the far difference for one such density, subtract the two associated total fields on each side from the frequency derivatives of the original totals. The corrected difference on \(G\) is homogeneous, outgoing outside a sphere by the zeroth-order equality, and has zero far amplitude. Its two corrected physical fields thus agree on \(G\). Their individual wall traces vanish, and restriction to \(W\) gives a zero-trace solution of \((-\Delta-\lambda_0)v=u_i(k_0,d_0)\). Testing against \(u_i(k_0,d_0)\) gives the same positive mass contradiction. The statement is about exact range membership. Estimating the distance to the closure of this range for an interlocking pair is an additional question.

Native Danus reviewed the arbitrary-pocket extension including the Taylor coefficients, finite receivers and distributional range statement. [Signed review](../experiments/danus/signed-runs/discrepancy-joint-detuning/receipt.json)
