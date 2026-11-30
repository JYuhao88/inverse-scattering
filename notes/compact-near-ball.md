# Near-ball uniqueness against a compact comparison family

Fix the closed ball \(B=\overline B_a(c)\), \(a>0\), and choose \(0<\alpha<1\). An admissible obstacle here is the closure of a nonempty bounded connected smooth domain with connected exterior. Use the \(C^{2,\alpha}\) embedding topology in local shape charts. In a chart at an admissible limit, the nearby boundaries are parametrized by embeddings of its boundary converging in \(C^{2,\alpha}\), with the domains given by the corresponding enclosed sides. Charts given by locally small ambient diffeomorphisms carrying the reference domain to nearby domains also satisfy this condition. Compactness of a comparison family \(\mathcal K\) includes admissibility of its limits.

**Theorem.** For any fixed compact comparison family \(\mathcal K\) in this topology, there is a neighborhood of \(B\) such that each admissible \(D\) in it is uniquely distinguished from every distinct \(C\in\mathcal K\) by the complete complex far field for a single plane wave, uniformly in the unit incidence direction and in \(0<ka\le20\). No nesting or symmetry is required.

For example, \(\mathcal K\) can consist of the domains of a compact \(C^{2,\alpha}\) set of smooth positive radial graphs on the sphere about \(c\), with their radii bounded above and bounded away from zero. This includes a compactly parametrized analytic graph family when its profile map is continuous in that norm. Analyticity or a uniform size bound alone supplies no shape compactness.

## A common thin spherical collar

A separate argument handles every finite frequency band and all convex comparisons, including sequences converging to a disk or line segment. The near-ball obstacle only needs the two set inclusions. [Thin neighborhoods of a ball](hausdorff-near-ball.md)

Put \(K=20/a\). Choose \(\epsilon=a/50000\), and write \(B_\pm=\overline B_{a\pm\epsilon}(c)\). The volume of this collar satisfies
\[
 |B_+\setminus B_-|
 =\frac{4\pi}{3}a^3\left(6\frac{\epsilon}{a}
                       +2\left(\frac{\epsilon}{a}\right)^3\right)
 <\frac{4\pi}{3}K^{-3}.
\]
This is within the hypothesis of Stefanov–Uhlmann's Theorem 1 at every \(0<k\le K\). Thus any two admissible obstacles between \(B_-\) and \(B_+\) that have the same full far field at the same \(k\) and direction must coincide. The volume bound is independent of the direction. It applies also to intersecting, nonsymmetric candidates. [Stefanov–Uhlmann, Theorem 1, PDF p. 2](https://www.math.purdue.edu/~stefanop/publications/obst.pdf#page=2)

Let \(\mathcal U_\epsilon\) consist of obstacles with \(B_-\subset\operatorname{int}(C)\) and \(C\subset\operatorname{int}(B_+)\). This is open in the stated shape charts because both inclusions have a positive separation margin. In particular it contains a neighborhood of \(B\).

## Uniform separation from comparisons outside the collar

By compactness choose one ball of radius \(R>a+\epsilon\) containing all of \(\mathcal K\) and \(B_+\). At frequencies \(0<k\le \kappa:=\pi/(2R)\), distinct obstacles in this ball already have different full far fields. In fact a distinct matching pair gives a nontrivial Dirichlet mode at \(k^2\) on a bounded discrepancy domain inside that ball, whereas the ball's first Dirichlet eigenvalue is \(\pi^2/R^2\). This is also the classical containing-ball criterion \(kR<\pi\). [Stefanov–Uhlmann, containing-ball criterion and proof of Proposition 1](https://www.math.purdue.edu/~stefanop/publications/obst.pdf#page=2)

Write \(A_C(k,d)\in C(S^2;\mathbb C)\) for the observation-direction far field. It depends continuously on the shape in the stated embedding charts and on positive \(k\) and \(d\), in the uniform observation norm. To apply the shape continuity theorem, pull the incident Dirichlet datum back to the reference boundary as \(-e^{ikd\cdot\phi(y)}\), where \(\phi\) is its moving embedding. This datum varies continuously in \(C^{1,\alpha}\). The far-field map for the outgoing Dirichlet problem is real analytic in those embedding and boundary-data variables near each reference with connected exterior. [Dalla Riva–Luzzini–Musolino, Theorem 4.5, PDF p. 12](https://arxiv.org/pdf/2110.05393#page=12)

The set \(\mathcal K\setminus\mathcal U_\epsilon\) is compact and avoids \(B\). If it is nonempty, compactness and the [ball uniqueness theorem through \(ka=20\)](sphere-inside-equator.md) give a positive gap
\[
 m=\min_{\substack{C\in\mathcal K\setminus\mathcal U_\epsilon\\
                  k\in[\kappa,K],\ d\in S^2}}
        \|A_C(k,d)-A_B(k,d)\|_\infty>0.
\]
The same ball theorem holds for every unit direction by rotational covariance about its center. Continuity and compactness of \([\kappa,K]\times S^2\) let us take \(D\) sufficiently near \(B\) that \(\sup_{k,d}\|A_D(k,d)-A_B(k,d)\|_\infty<m/2\) on that parameter band. For example, a sequence violating this uniform estimate would have a convergent subsequence of frequencies and directions, contradicting joint continuity at the ball. The triangle inequality then separates \(D\) from every \(C\in\mathcal K\setminus\mathcal U_\epsilon\) by at least \(m/2\). Comparisons in \(\mathcal K\cap\mathcal U_\epsilon\) are covered by the same collar argument as \(D\), and if the compact complement is empty only the collar and containing-ball arguments are needed.

The neighborhood and positive data gap may depend on the comparison family. The compactness proof gives no numerical value for the gap or for the size of the resulting shape neighborhood. In particular it gives no uniform exclusion over arbitrary smooth or analytic comparisons.
