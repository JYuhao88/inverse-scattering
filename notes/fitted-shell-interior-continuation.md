# An interior continuation separator for the frozen fitted walls

The [finite-ball argument](polynomial-radius-solid-extension.md) excludes a nonradiating shell mode when the outer solid contains \(B_{19.322}\) and the inner wall is the [frozen fitted inner](../experiments/baseline/refined_pair.json). The actual fitted outer does not contain that ball. The calculation below proves that replacing the ball by Green continuation along paths in the whole complexified inner wall, while keeping the integration surface on the real outer wall, encounters a geometric obstruction. The result concerns the continuation method at every \(k>0\). Whether the actual shell has a nonradiating mode remains open under this test.

## Geometry of the full complex separator

Use \(X=R_i(\mu)\omega\), \(\omega\cdot\omega=1\), \(\mu=\omega_z\). In the rational meridian coordinates
\[
 \mu=\tfrac12(t+t^{-1}),\qquad \sigma=\tfrac1{2i}(t-t^{-1}),
 \qquad L(t)=R_i(\mu(t)),\qquad f(t)=tL(t).
\]
A general point over \(\mu\ne\pm1\) has \(\omega=(\sigma\cos\phi,\sigma\sin\phi,\mu)\) for some complex \(\phi\). This parametrizes all transverse coordinates with \(\omega_x^2+\omega_y^2=\sigma^2\), since \((\omega_x+i\omega_y)/\sigma\ne0\). Real rotations reduce the calculation to \(\phi=i\xi\) with \(\xi\in\mathbb R\).

For \(X=x+iy\) with real \(x,y\), the real points \(a\) satisfying \((X-a)\cdot(X-a)=0\) form the characteristic circle \(a=x+w\), \(w\perp y\), \(|w|=|y|\). If \(y=0\) this is the singleton \(a=x\). The maximum and minimum squared radii of the circle are
\[
 |X|^2\pm\sqrt{|X|^4-|X\cdot X|^2}.
\]
Indeed the extrema of \(x\cdot w\) are \(\pm|y|\,|\operatorname{proj}_{y^\perp}x|\). At \(\xi=0\) and \(|t|=s\ge1\), the maximum is attained at the meridian point with transverse and axial coordinates \((\operatorname{Im} f,\operatorname{Re} f)\). The maximum radius is \(|f|\) and the minimum radius is \(|f|/s^2\). For instance with \(L\sigma=a+ib\) and \(L\mu=c+id\), the meridian endpoints are \((a+d,c-b)\) and \((a-d,c+b)\). The maximum and minimum formulas also follow from \(|X|^2=|L|^2(s^2+s^{-2})/2\) at \(\xi=0\).

At fixed \(t\), giving \(\phi\) an imaginary part leaves \(X\cdot X=L^2\) fixed and increases
\[
 |X|^2=|L\mu|^2+|L\sigma|^2\cosh(2\xi).
\]
It therefore increases the maximum circle radius and decreases the minimum. The maximum absolute axial ordinate also increases. Its formula is
\[
 |\operatorname{Re}X_z|+|\operatorname{Im}X_{\perp}|
 =|c|+\sqrt{b^2\cosh^2\xi+a^2\sinh^2\xi}.
\]
At \(\xi=0\) it is at least \(|\operatorname{Re} f|=|c-b|\).

Set \(s=147/100\) and \(q=\cos(2\arg t)\) on \(|t|=s\). The exact [rational checker](../experiments/certify_fitted_shell_separator.py) proves the following inequalities for the frozen decimal coefficients.

- The real outer solid contains \(B_{13}\), lies inside \(B_{20}\), and has \(|z|<19\).
- On the full circle \(|t|=s\), \(\operatorname{Re} L>13\) and \(|f|/s^2<13\).
- If \(q\le9/10\), then \(|f|>20\). If \(q\ge9/10\), then \(|\operatorname{Re}f|>19\).

The checker expresses \(\operatorname{Re}L\), \(|f|^2\), and \((\operatorname{Re}f)^2\) as real polynomials in \(q\). The first uses even Chebyshev harmonics. For the last, \(f\) has only odd Laurent powers, so \(\operatorname{Re}f\) factors as \(\cos(\arg t)\) times a polynomial in \(q\). Strict positivity on each prescribed interval follows from four exact rational Bernstein panels. Reproduce from the repository root.

```sh
python experiments/certify_fitted_shell_separator.py
```

At every point of this complex latitude separator, including every complex azimuth, the characteristic circle has an interior point of the real outer solid by its minimum radius. One point lies outside that solid, by the maximum radius or the maximum absolute axial ordinate according to the split above. The connected circle therefore intersects the real outer wall.

## Why every radial collapse crosses the separator

The roots \(t,t^{-1}\) associated with \(\mu\) give a continuous quantity
\[
 s(\mu)=\max(|t|,|t|^{-1})
\]
on the complex \(\mu\)-plane, including the double roots at \(\pm1\). It equals one on the real latitude interval \([-1,1]\). On both boundaries of the annulus \(s^{-1}\le |t|\le s\), \(\operatorname{Re} L>13\) by reciprocal symmetry. The minimum principle for harmonic functions gives this same lower bound throughout the annulus. Thus every zero of \(R_i(\mu)\) lies beyond \(s(\mu)=147/100\). Every path in the affine quadric from the real sphere to one of those zeros crosses the separator.

The analytically continued Green representation on the fixed real outer wall requires the bilinear squared distances \((X-a)\cdot(X-a)\) to stay nonzero for all wall points \(a\) along a direct path. The separator blocks every such path to \(X=0\), independently of square-root choices. It also blocks the same strategy using a union of holomorphic extensions from real balls inside the outer solid. For a real-centered ball, membership in its open Lie ball says exactly that the characteristic circle is contained in the real ball, by the maximum-radius formula after translating the center.

A representation with a deformed complex integration surface can have a larger continuation domain. The real-wall intersection proved here gives no singularity claim for such a continuation or for a particular eigenfunction.
