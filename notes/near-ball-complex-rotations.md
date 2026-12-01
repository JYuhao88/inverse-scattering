# Complex rotations control single-wave data for nonspherical radial walls

Fix \(a,K>0\). Put \(Q=\{\omega\in\mathbb C^3:\omega\cdot\omega=1\}\), with the complex bilinear dot product, and \(Q_M=\{\omega\in Q:\|\omega\|_{\mathbb C^3}<M\}\), with Hermitian norm. There are finite \(M>1\) and \(\epsilon>0\) such that the wall \(x=R(\omega)\omega\), \(\omega\in S^2\), where \(R\) is real positive on \(S^2\), holomorphic on \(Q_M\) and \(\sup_{Q_M}|R-a|<\epsilon\), is uniquely determined by its full complex far field for each individual \(0<k\le K,\ d\in S^2\). All bounded nonempty smooth sound-soft comparisons with connected exterior are allowed. For instance \(R=a+t(\omega_1^2-\omega_2^2)\) is triaxial for nonzero sufficiently small real \(t\); any single oblique incidence is covered. The shape neighborhood is in a complex angular norm. There is no lower bound on the regularity radius or curvature of a competing obstacle.

We show that these data obey the [weighted data criterion](weighted-ball-data-uniqueness.md). Let \(s=2a\) and first prescribe an arbitrarily large *finite* decay exponent \(\sigma>0\). All following neighborhood sizes may depend on it. It suffices to consider \(R_j\to a\) in the indicated norm, \(k_j\in(0,K]\) and \(d_j\in S^2\), discarding finitely many initial indices and passing to a subsequence with \(k_j\to k_*,d_j\to d_*\). In particular the observation sphere \(s S^2\) is in the physical exterior. Set \(h_j(\omega)=u^s_{R_j}(s\omega;k_j,d_j)\).

## A large angular strip from a small analytic shape change

Choose \(T>\sigma+2\). For each unit real axis \(v\), let \(g_v(t)\) denote rotation about \(v\) through angle \(t\), allowing complex \(t\) in the usual sine–cosine matrix. The images \(g_v(t)S^2\) for \(|\operatorname{Im}t|\le T\) form a compact subset of \(Q\) by periodicity and compactness of the real axes. Choose \(M\) large enough to include these images with a positive margin in \(Q_M\), including a little extra strip width. In finitely many holomorphic coordinate charts of \(Q\), Cauchy estimates then give uniform smallness in \(C^{1,\gamma}(S^2)\) of \(R_j\circ g_v(t)-a\), for fixed \(0<\gamma<1\). Indeed fixed complex angular neighborhoods of the real sphere map into \(Q_M\); the chain rule or chartwise Cauchy estimates bound two angular derivatives, uniformly in \(v,t\). The pullback depends holomorphically on \(t\) in this Banach norm by the same estimates.

The exterior Dirichlet solution, evaluated on \(sS^2\), depends analytically on the real embedding near the constant-radius graph and is complex linear in the prescribed pulled-back Dirichlet data. This solution operator extends holomorphically in the complexification of the radial parameter on a smaller Banach ball. To see operator-norm uniformity, one can complexify the local analytic combined-field inverse and the fixed-sphere layer evaluation, then compose. Equivalently, take the partial Fréchet derivative in the boundary-data variable at zero in the joint analytic solution map. For complex inputs this extension is used solely to continue a function of \(t\); its values at real embeddings are the physical solutions. Compactness supplies common neighborhoods and bounds over the real \(k\) band including zero. The fixed measurement sphere stays separated from the physical surfaces throughout the real neighborhood. [Dalla Riva, Luzzini and Musolino, Proposition 3.3 and Theorem 4.1](https://arxiv.org/abs/2110.05393)

For real \(t\), rotation covariance identifies \(h_j(g_v(t)\omega)\) with the scattered field at the **fixed** observation point \(s\omega\) for the radial shape \(R_j\circ g_v(t)\) and incident vector \(g_v(-t)d_j\). Apply the complexified operator to the datum
\[
      -\exp\!\big(i k_j R_j(g_v(t)\nu)\, \nu\cdot g_v(-t)d_j\big),
         \qquad \nu\in S^2 .
\]
Both the datum and the operator are holomorphic in \(t\) on the strip and uniformly bounded there. The vector \(g_v(-t)d_j\) stays in a fixed complex bounded set. Thus the physical trace along every real great circle extends to a uniformly bounded \(2\pi\)-periodic function on \(|\operatorname{Im}t|\le T\). The same applies to the exact ball traces for \(k_j,d_j\). On the real sphere the differences of these traces tend uniformly to zero by ordinary direct-problem continuity. All bounds in this argument are for the tail of the sequence.

## From rotated traces to measured spherical harmonics

For \(n\in S^2\) average \(h_j(\cos\theta\,n+\sin\theta\,u)\) over real unit \(u\perp n\) to obtain \(H_n(\theta)\). Each integrand is the just-continued trace along a great circle, using rotation about \(n\times u\). The average is even and \(2\pi\)-periodic. A contour shift gives Fourier coefficients bounded by \(C e^{-(\sigma+1)|m|}\) uniformly over \(j,n\). On the real interval \(x=\cos\theta\), pair the modes with opposite indices and use \(\cos(m\theta)=T_m(x)\). Truncating before \(m=\ell\ge1\) approximates \(H_n(\arccos x)\) by a polynomial of degree \(<\ell\) with error at most \(C'e^{-(\sigma+1)\ell}\), uniformly in \([-1,1]\). The spherical addition theorem gives
\[
  (\Pi_\ell h_j)(n)=\frac{2\ell+1}{2}
       \int_{-1}^{1}P_\ell(x)\,H_n(\arccos x)\,dx .
\]
The polynomial drops out by Legendre orthogonality, and \(|P_\ell|\le1\) on that interval. The resulting bound is \(C'(2\ell+1)e^{-(\sigma+1)\ell}\). The [Lean projection estimate](../InverseScattering/ChebyshevProjectionTail.lean) proves the error bound for the actual Chebyshev truncation and the projected estimate given the bounded orthogonal kernel. [Spherical harmonic addition formula](https://dlmf.nist.gov/14.30.E9)

The same bound holds for the difference from the ball with an enlarged constant. All sufficiently high degrees are therefore uniformly small even after multiplication by \(e^{\sigma\ell}\). The finitely many lower degrees converge to the corresponding ball coefficients in the real supremum norm. This proves
\[
  \sup_{\ell\ge0} e^{\sigma\ell}
       \|\Pi_\ell(h_j-h_{B_a}(k_j,d_j))\|_\infty\longrightarrow0 .
\]
On the physical receiver sphere the trace coefficients are exactly the \(v_\ell\) recovered from the far field. Taking the finite exponent required by the [data uniqueness theorem](weighted-ball-data-uniqueness.md) proves the assertion. This argument does not bound how rapidly the allowable \(\epsilon\) can shrink as \(K\) grows.
