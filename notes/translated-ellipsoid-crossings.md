# Exposed crossings of ellipsoids with distinct centers

Let $A,B$ be real symmetric positive definite $3\times3$ matrices and let $w\ne0$. Consider the sound-soft solids
\[
 D_A=\{x:(x-w)^TA(x-w)<1\},\qquad D_B=\{x:x^TBx<1\}.
\]
Suppose the two real boundaries meet transversely and the scheme-theoretic intersection of their homogeneous quadrics is a smooth complex projective curve. If the squared normal form $g=x^TB^2x$ has eight simple zeros on that curve, equality of the full complex far fields at any common positive wavenumber and incident direction would force the real intersection angle to be a right angle. In that case $A$ and $B$ commute, $w$ is a common eigenvector, and both centers are strictly outside the other closed ellipsoid. In particular, a failure of any of these three necessary geometric conditions certifies different data. The conclusion concerns crossing walls and leaves open the orthogonal configurations that meet those conditions. [Smooth-wall crossing angle theorem](exposed-crossing-angle.md)

## Projective identity and the squared normal forms

Use homogeneous coordinates $[x:s]$ and put
\[
\begin{aligned}
 Q_A&=(x-sw)^TA(x-sw)-s^2, & Q_B&=x^TBx-s^2,\\
 f&=(x-sw)^TA^2(x-sw), & g&=x^TB^2x,\qquad
 h=(A(x-sw))\cdot Bx.
\end{aligned}
\]
The complex dot product is bilinear. Write $V=\{Q_A=Q_B=0\}\subset\mathbf P^3_{\mathbb C}$. The quadrics have no common factor and the intersection is a complete intersection of degree four. Smoothness and connectedness give irreducibility. For connectedness, the Koszul sequence $0\to\mathcal O(-4)\to\mathcal O(-2)^2\to\mathcal I_V\to0$ and vanishing of intermediate cohomology on $\mathbf P^3$ give $H^0(V,\mathcal O_V)=\mathbb C$. The same sequence twisted by two shows that any homogeneous quadratic vanishing on $V$ is a linear combination of $Q_A,Q_B$. The coefficients are real for a real quadratic because the two generators are real and linearly independent. [Koszul regularity](https://stacks.math.columbia.edu/tag/07CY) · [Cohomology of projective space, Lemma 30.8.1](https://stacks.math.columbia.edu/tag/01XS)

At a real transverse crossing the local common exterior wedge is exposed. A vector positively paired with both outward normals supplies an escaping ray in their common supporting half-spaces. By the smooth-wall angle theorem, the normals make a constant angle on a small connected crossing arc if the far fields agree. Let $C$ be its squared cosine, so $0\le C<1$. The squared normal lengths are $f,g>0$ on the real affine arc. The arc gives the identity
\[
                       h^2=C f g \quad\text{on } V
\]
by the holomorphic identity theorem in local trivializations of $\mathcal O_V(4)$ and connectedness.

Suppose $C>0$. At a simple zero of $g$, the even order of $h^2$ implies that $f$ vanishes there and $h$ does too. The sections $f,g,h$ of $\mathcal O_V(2)$ are nonzero on the real arc, and each has zero divisor of degree eight. Thus all three have the same divisor. The ratios $f/g$ and $h/g$ are constant on the compact connected complex curve. Consequently there are real constants such that
\[
 f=\lambda g+\sigma Q_A+\tau Q_B,\qquad
 h=\gamma g+\alpha Q_A+\beta Q_B,\qquad
 C=\gamma^2/\lambda .
\]
In particular $\lambda>0$. Coefficients of $sx$ give $A^2w=\sigma Aw$, $BAw=2\alpha Aw$. Hence $Aw=aw$, $Bw=bw$, with $a=\sigma>0$, $b=2\alpha>0$.

The $s^2$ coefficient of $f$ gives $\tau=-a$; comparison of $x^2$ along $w$ then gives $\lambda=a/b=:r$. Comparison of $x^2$ along $w$ in the identity for $h$ gives $\beta=b(r/2-\gamma)$. Comparing the remaining $x$-quadratic forms and setting $X=2B/b-I$, $Y=2A/b-rI$ yields
\[
     Y^2=rX^2+r(r-1)I,\qquad
     \tfrac12(XY+YX)=\gamma X^2+(r-\gamma)I.
\]
These identities work even when the two symmetric matrices do not initially commute.

For a unit eigenvector $v$ of $X$ with eigenvalue $x_0$, set $t=x_0^2$. The mixed identity gives $x_0\langle Yv,v\rangle=\gamma t+r-\gamma$, while $\|Yv\|^2=rt+r(r-1)$. Cauchy–Schwarz therefore gives
\[
 0\le t\|Yv\|^2-(\gamma t+r-\gamma)^2
       =(t-1)\big[(r-\gamma^2)t+(r-\gamma)^2\big].
\]
If $t=0$, the mixed identity gives $\gamma=r$. Then $C=r<1$, making $\|Yv\|^2=r(r-1)<0$, a contradiction. For $t>0$ the bracket is strictly positive since $r-\gamma^2=r(1-C)>0$. Thus $t\ge1$. Positive definiteness of $B$ gives $x_0>-1$, so $x_0\ge1$. The identity for $Y^2$ shows that $Y$ commutes with $X^2$. As $X$ is positive definite, the eigenspaces of $X^2$ and $X$ are identical. Now choose simultaneous eigenvectors of $X,Y$. Cauchy–Schwarz is equality there, giving $t=1$. It follows that $X=I$, $Y=rI$, hence $A=aI$ and $B=bI$. But on $V$ this gives $g=b s^2$ by $Q_B=0$, incompatible with eight simple zeros. Thus $C>0$ is excluded.

## The orthogonal case

The conclusion here only needs smoothness of $V$, without the simple-zero condition. If $C=0$, then $h=0$ on $V$ and $h=\alpha Q_A+\beta Q_B$ as a quadratic. Comparing coefficients gives
\[
 BAw=2\alpha Aw,\qquad
 \beta=\alpha(w^TAw-1),\qquad
 \tfrac12(AB+BA)=\alpha A+\beta B .
\]
Since $v=Aw\ne0$, positive definiteness of $B$ gives $\alpha>0$. Taking the quadratic form of the third equality on $v$ yields
\[
               \beta=\frac{v^TA v}{2\|v\|^2}>0.
\]
In an orthonormal $B$-eigenbasis with eigenvalues $b_i$, the diagonal equations are $(b_i-\alpha)A_{ii}=\beta b_i$. They imply $b_i>\alpha$ for every $i$. Then every off-diagonal equation has the nonzero factor $(b_i+b_j)/2-\alpha$, so $A$ is diagonal in this basis and acts as $2\beta I$ on the $2\alpha$ eigenspace of $B$. That eigenspace contains $Aw$, hence also $w$. Therefore
\[
   Aw=2\beta w,\qquad Bw=2\alpha w,\qquad
   w^TAw=1+\beta/\alpha>1,\qquad w^TBw=1+\alpha/\beta>1.
\]
For practical exclusion without all eight simple zeros, a single simple zero of $g$ where $f\ne0$ already rules out $C>0$ by the same order test. A nonzero value of $h$ anywhere on $V$ rules out $C=0$, even off the real locus. In particular, at a simple zero of $g$, a nonzero $h$ rules out both cases immediately.

## An exact crossing example and an orthogonal example

Take $A=\operatorname{diag}(2,3,12)$, $B=\operatorname{diag}(1,4,9)$, $w=(1/5,1/7,1/9)$. The exact certificate verifies that the pencil determinant has four distinct complex roots. To check smoothness, consider a singular base point. At such a point $[v]$ a pencil matrix would have $v$ in its kernel. A pencil matrix of corank at least two gives zero determinant derivative. At corank one its adjugate is a multiple of $vv^T$, and the determinant derivative also vanishes since $v$ lies on both quadrics. In this example $Q_B$ is nonsingular, so no pencil root lies at parameter infinity. The signs of $Q_A$ at B-wall points $(-1,0,0)$ and $(0,1/2,0)$ are opposite, giving a real crossing, transverse by projective smoothness. The certificate verifies eight simple zeros of $g$ and no zeros of $h$ at any of them. The line $\mathbb Rw$ fails the common-eigenvector condition because the three eigenvalues of $B$ are distinct. The full complex far fields differ for every common positive wavenumber and incident direction. [Exact rational certificate](../experiments/certify_translated_ellipsoid_crossing.py)

The orthogonal alternative can occur geometrically even with the same smoothness and simple-zero assumptions. Take $A=\operatorname{diag}(2,3/2,4/3)$, $B=\operatorname{diag}(2,3,4)$, $w=(1,0,0)$. Direct substitution gives $h=Q_A+Q_B$. The determinant of the symmetric pencil $Q_A+\ell Q_B$ is $-4(2\ell+1)(3\ell+1)(\ell^2+1)$, with distinct roots and nonsingular $Q_B$. To see the eight simple zeros of $g$, write $x=(x_1,x_2,x_3)$. The equations $Q_B=g=0$ give
\[
 x_2^2=\tfrac43(s^2-x_1^2),\qquad
 x_3^2=\tfrac12 x_1^2-\tfrac34s^2.
\]
The remaining equation reduces to $x_1^2-6sx_1+3s^2=0$. There are no projective solutions at $s=0$, and on $s=1$ the two roots $3\pm\sqrt6$ yield nonzero $x_2^2,x_3^2$. The two independent square-root signs give four simple points at each root, since $x_2,x_3\ne0$ and the reduced quadratic has nonzero derivative there. A real intersection is obtained with $x_3=0$, $x_1=2-\sqrt{5/2}$ and $x_2=\sqrt{(1-2x_1^2)/3}$. The normals are orthogonal along the rim. This example exhibits the part left open by this angle test, without asserting equality of its physical far fields.
