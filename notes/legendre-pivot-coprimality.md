# Finite Legendre coprimality and axial nodal sheets

Let \(P_m\) be the Legendre polynomial of degree \(m\). Define the parity-stripped polynomial \(Q_m\) by
\[
                P_m(s)=s^{m\bmod 2}Q_m(s^2).
\]
For every pair of distinct degrees \(1\le m,n\le256\), the polynomials \(Q_m,Q_n\) have no common complex root. In particular \(P_m,P_n\) have no common nonzero root. The computational statement concerns the indicated finite range.

## Exact modular certificate

Run [the script](../experiments/certify_legendre_pivot_coprimality.py) with \(\texttt{python-flint}\). It verifies the primality of \(p=1000000007\) by trial division and computes the Legendre recurrence over \(\mathbb F_p\):
\[
 P_0=1,\qquad P_1=s,\qquad
 (m+1)P_{m+1}=(2m+1)sP_m-mP_{m-1}.
\]
All denominators in the recurrence are units in the localization \(\mathbb Z_{(p)}\). Thus the computed polynomials are reductions of the rational polynomials. The script checks parity, preservation of the full degree, preservation of the stripped degree, and nonvanishing of the stripped constant terms. Over \(\mathbb F_p[t]\) it verifies a constant gcd for all \(32640\) pairs. [Legendre recurrence, DLMF 14.10.3](https://dlmf.nist.gov/14.10.E3)

For two nonconstant stripped polynomials, degree preservation means the determinant of their rational Sylvester matrix reduces to the determinant of the modular Sylvester matrix of the same size. The latter is nonzero by modular coprimality. A common complex root would make the rational resultant zero, which is impossible. The constant case is \(Q_1=1\). A single prime certifies the full range.

## Application to a common axial zero

Let \(p\) be on the rotation axis and in a region where real axisymmetric Helmholtz solutions \(u_1,\ldots,u_4\) are analytic. Assume the four germs are linearly independent and all vanish at \(p\). For the physical application the germs can be the real and imaginary parts of both standing fields, evaluated strictly outside the inner solid. At a nonzero germ of leading degree \(m\) the least homogeneous term is harmonic, by the Helmholtz equation, and axisymmetry makes it a nonzero multiple of
\[
                  |x-p|^m P_m\!\left(\frac{z-z_p}{|x-p|}\right).
\]
The harmonic axisymmetric leading space is one-dimensional at each degree. Canceling leading terms yields a basis of the four-dimensional space with four distinct finite leading orders. The number of these pivot orders at most \(256\) is the rank of the full Taylor jet through degree \(256\), because the leading terms at different degrees are independent. [Zonal spherical harmonics](https://dlmf.nist.gov/14.30)

At each limiting unit direction of common zeros approaching \(p\), the axial component \(\mu\) of the direction is a root of every pivot's \(P_m\), by rescaling the corresponding field by its leading homogeneous degree. A nonhorizontal direction thus requires \(t=\mu^2\in(0,1]\) to be a root of all four stripped polynomials. A degree-\(256\) jet of rank at least two already excludes this, since it supplies two distinct positive pivot degrees in the certified range.

Under that rank hypothesis \(p\) is either an isolated common zero or lies on exactly one smooth real-analytic rotational zero sheet locally. To prove the second alternative, suppose other common zeros approach \(p\). Their only possible limiting directions are horizontal. A pivot degree \(m\) must then be odd, and \(P_m(0)\) is a simple root. Indeed oddness gives the zero and the ordinary Legendre equation is regular at zero, so simultaneous zero value and derivative would make \(P_m\) identically zero. Use a signed transverse coordinate \(s\) on a fixed meridian through \(p\), and set \(z-z_p=s\eta\). The pivot divided by \(s^m\) after this substitution is analytic near \((s,\eta)=(0,0)\). At \(s=0\) its value as a function of \(\eta\) is a nonzero constant times \((1+\eta^2)^{m/2}P_m(\eta/\sqrt{1+\eta^2})\), whose derivative at zero is nonzero. The implicit function theorem gives a unique local analytic zero graph \(z-z_p=s\eta(s)\). Every sufficiently close common zero distinct from \(p\) is represented there after rotation, since all limiting directions are horizontal. The rotation through \(\pi\) in the signed meridian makes this height graph even in \(s\) by uniqueness, so the rotational graph is analytic in \(\rho^2\). Each of the other fields vanishes on this graph, since its analytic restriction has zeros at radii accumulating at zero. This proves the stated local alternative. The finite jet condition leaves points with fewer than two certified pivot degrees undecided.
