# An optical match with no regular synthesis of atomic data

This is an operator-level obstruction to a fixed-pair approach. A pair of reciprocal unitary angular scattering operators can have an exact two-dimensional matching channel space in each of the even and odd sectors, give the same nonzero far field for a traveling axial atom, and still satisfy the physical impossibility of synthesizing that atom's far field by an \(L^2\) incident density. In fact each individual far-field operator in this construction is injective on the entire space of finite angular measures in its sector. The argument refines the [rank-two optical model](rank-two-optical-model.md), including its two independent trace-pattern quadratures modulo finite point multipoles. The operators here are abstract and no sound-soft obstacle realization is asserted.

## Angular normalization and the diagonal core

Use one parity sector on \([-1,1]\) with measure \(d\sigma=dt/2\), with \(H=L^2(d\sigma)\) of that parity and \(M\) the finite complex measures of the same parity. Identify \(H\) with its density measures in \(M\). Choose the real unit vector \(e_0=1\) in the even sector and \(e_0=\sqrt3\,t\) in the odd sector. Write \(f\) for the parity pole measure normalized by \(f(e_0)=1\), so \(f(g)=g(1)/e_0(1)\) on continuous functions of this parity. The original cosine and sine atomic inputs are nonzero scalar multiples of these normalized measures.

Take a real orthonormal polynomial basis \((e_n)_{n\ge1}\) for \(e_0^\perp\) as in the previous model, but choose the initial Gram–Schmidt sequence to span the entire real polynomial space of this parity with zero \(e_0\) moment and zero endpoint values. This is possible because that polynomial space is a countable union of finite-dimensional spaces and is dense in \(e_0^\perp\), by the endpoint corrections in the previous construction. Deleting dependent Gram–Schmidt steps preserves the algebraic span. For positive \(\epsilon_n<\pi/4\) define diagonal unitaries
\[
 S_i e_0=S_o e_0=i e_0,\qquad
 S_i e_n=e^{2i\epsilon_n}e_n,\quad S_o e_n=e^{i\epsilon_n}e_n\quad(n\ge1).
\]
Put \(D_j=S_j-\mathbf1\). Its smooth kernel acts on all \(M\), with
\[
       (D_j\mu)_n=d_{j,n}\mu(e_n),\qquad
       |d_{j,n}|\le 2\epsilon_n\quad(n\ge1),\qquad d_{j,0}=i-1 .
\]
The phases will be small enough that these kernels are entire of finite exponential type, as before.

We will use the exact diagonal kernel on measures. On the Banach space of continuous functions of the selected parity with the supremum norm, the span of \(e_0,e_1,\ldots\) is uniformly dense in the hyperplane
\[
    \left\{g:\frac{g(1)}{e_0(1)}=\int g e_0\,d\sigma\right\}.
\]
Indeed parity polynomials are uniformly dense. Given a polynomial approximation to a function in the hyperplane, subtract a multiple of one fixed parity polynomial on which the displayed linear constraint is nonzero. The correction tends to zero. The resulting polynomial is in the hyperplane, so subtracting its \(e_0\) projection leaves an endpoint-vanishing polynomial of zero \(e_0\) moment. It therefore belongs to the specified algebraic span. It follows that
\[
             \ker_{M}D_j=\mathbb C(f-e_0),\qquad
             \ker_{M}(D_i-D_o)=\operatorname{span}_{\mathbb C}\{f,e_0\}.
             \tag{1}
\]
For the second equality, the difference vanishes on the \(e_0\) coordinate and is nonzero on every other coordinate. A measure killing every \(e_n\), \(n\ge1\), becomes a measure in the first kernel after subtracting its \(e_0\) coefficient times \(e_0\).

## Choosing tails that cannot synthesize the mixing profiles

Take the previous model's two real orthonormal profiles \(h_1,h_2\) of the chosen parity. They vanish at the endpoints, extend to entire functions of finite exponential type, and decay rapidly along the real line. Their \(e_0\) components are both nonzero. Let \(W=\operatorname{span}_{\mathbb C}\{h_1,h_2\}\) and \(P=P_W\). No nonzero vector of \(W\) is a polynomial: equality to a polynomial on \([-1,1]\) extends to the real line, where the profiles decay. Hence projection of \(W\) to the tail with \(n\ge m\) is injective for every \(m\).

Choose disjoint consecutive finite index blocks \(I_b\subset\{1,2,\ldots\}\) exhausting the indices, each with
\[
        \gamma_b:=\inf_{\substack{w\in W\\ \|w\|_H=1}}
                          \Big(\sum_{n\in I_b}|w_n|^2\Big)^{1/2}>0 .
\]
To construct one block from any given initial index, the tail has a positive least singular value on \(W\), by injectivity and compactness of its unit sphere. Finite initial truncations within that tail converge in operator norm on the finite-dimensional \(W\). A sufficiently long finite block therefore has a positive lower bound. Start the next block at the next unused index.

In addition to the analyticity and exponential-type bounds, impose
\[
       \Big(\sum_{n\in I_b}(2\epsilon_n\|e_n\|_\infty)^2\Big)^{1/2}
                         \le 2^{-b}\gamma_b ,                         \tag{2}
\]
where the supremum is on the real interval. Each block is finite with \(\gamma_b>0\), so positive phases can be chosen to meet all the conditions. In particular any prescribed finite exponential type of the diagonal kernels is still possible by also imposing the earlier decay conditions on each phase.

For every \(\mu\in M\), if \(w=D_j\mu\in W\), then the coefficients on each block have norm at most \(2^{-b}\gamma_b\|\mu\|_{\mathrm{TV}}\). Thus \(\|w\|_H\le 2^{-b}\|\mu\|_{\mathrm{TV}}\) for every \(b\), proving
\[
                              W\cap D_j(M)=\{0\}.                      \tag{3}
\]

## The congruent pair and its individual kernels

Set \(V=\mathbf1+(i-1)P_{h_1}+(-i-1)P_{h_2}\). It is unitary and symmetric under transposition in the real basis. Its finite-rank smoothing part and inverse act on \(M\), and \(Vf=f\) because both profiles vanish at the endpoints. Moreover
\[
 V^{-2}=\mathbf1-2P,\qquad P f=0,\qquad P e_0\ne0 .
\]
Set \(S'_j=V S_j V\) and \(F'_j=(S'_j-\mathbf1)/(i\kappa)\) for the positive scattering normalization \(\kappa=k/(2\pi)\). Then as operators on \(M\),
\[
                              S'_j-\mathbf1=V(D_j+2P)V.                \tag{4}
\]
If \(F'_j\mu=0\), put \(w=V\mu\). Equation (4) gives \(D_jw=-2Pw\in W\), so (3) implies \(D_jw=0\) and \(Pw=0\). By (1) \(w\) is a multiple of \(f-e_0\), and \(P(f-e_0)\ne0\). Thus \(w=0\), and invertibility of \(V\) gives \(\mu=0\). [Lean kernel identity for a disjoint-range update](../InverseScattering/AtomicOpticalInjection.lean)

The relative kernel is unaffected by the extra phase decay. The two coincidence spaces are
\[
 \ker_H(F'_i-F'_o)=\mathbb C V^{-1}e_0,\qquad
 \ker_M(F'_i-F'_o)=\operatorname{span}_{\mathbb C}\{f,V^{-1}e_0\}.
 \tag{5}
\]
In fact \(F'_i-F'_o=V(D_i-D_o)V/(i\kappa)\); apply (1) and \(Vf=f\). The common measured amplitude is still
\[
                      F'_i f=F'_o f=\frac{1+i}{\kappa}V e_0 .
\]
The unchanged two mixing profiles make both quadrature classes independent modulo finite point multipoles, by the rapid-decay argument in the previous model. The unitarity, transpose reciprocity, finite-type analytic kernels and nonnegative real relative scattering form likewise follow from the same congruence identities. The physical angular conjugation on the odd sector differs by a sign from coordinate conjugation, which does not change those identities. The direct sum gives both standing matches and hence a traveling axial match.

## Why the cyclic argument still needs an additional PDE input

If \(F'_j f=F'_j h\) with \(h\in H\), injectivity on \(M\) gives \(f=h\), impossible because \(f\) is singular. Normality and injectivity also give infinitely many independent cyclic vectors from the pole: a finite-dimensional span of \((F'_j)^n f\), \(n\ge1\), would be invariant and \(F'_j\) would map it onto itself. In particular it would provide such an \(h\) there. Thus this model respects the non-synthesis and infinite cyclic conclusions of the [physical corrected-atom theorem](opposed-atomic-projection.md).

Even on the original pole the operators here fail the needed commutation. The vector \(V e_0\) does not lie on \(\mathbb C V^{-1}e_0\), since \(P e_0\ne0\), \(e_0\notin W\), and \(V^2 e_0=e_0-2P e_0\). Therefore \((F'_i-F'_o)F'_o f\ne0\) by (5), as required by the known cyclic obstruction to commuting matches. Optical identities, analytic kernels and non-synthesis of singular incident data are thus jointly compatible with the exact (2,2) matching channel dimensions. A physical exclusion must add a condition beyond these operator properties, for example a restriction on the trace realization on the two actual walls.
