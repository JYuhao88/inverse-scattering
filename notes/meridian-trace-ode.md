# A differential test for the actual meridional Neumann trace

Fix two strictly nested smooth sound-soft obstacles with connected exteriors, invariant under the same rotations about the $z$-axis and under $z\mapsto-z$. Use the same incident wave $e^{ikz}$, $k>0$. In this note the shell $\Omega=D_o\setminus\overline D_i$ is connected and the outer boundary $\Gamma=\partial D_o$ is connected and real analytic. A smooth proposed outer boundary with a nonanalytic point is already excluded by the [analytic-boundary test](analytic-boundary.md). Use the unit normal pointing out of $D_o$ on both sides of $\Gamma$.

For either mirror parity, let $T$ be the real outer normal-trace space of the axisymmetric real shell Dirichlet eigenfunctions at $k^2$, and let $m=\dim T$. The prescribed trace $g$ is the complex normal derivative of the outer total field for the corresponding real incident wave $\cos(kz)$ or $\sin(kz)$. The same axial measurement determines the two standing-field equalities by reflection and linearity. The physical real and imaginary components in each incidence sector are independent. Thus $m<2$ in either sector already excludes matching. The purpose of the test below is to check the actual trace at $m=2$ or higher. [Physical shell modes and the pointwise trace test](shell-matching.md)

## One analytic meridian arc suffices

Take a regular analytic parametrization $x(s)=(\rho(s),0,z(s))$ of a meridian arc with $\rho>0$, on a connected open interval $I$. Sweep it by the rotations to obtain an open patch in $\Gamma$. Choose a real basis $t_1,\ldots,t_m$ of $T$, and write $t_j(s),g(s)$ for their pullbacks to this arc. Both shell and exterior solutions have homogeneous analytic Dirichlet data on the analytic outer wall, so the traces are real analytic there, including for complex solutions componentwise. Analytic regularity at this wall is local and requires no analyticity of the inner boundary. [Morrey–Nirenberg, boundary analyticity for linear elliptic systems](https://doi.org/10.1002/cpa.3160100204)

The $t_j|_I$ are independent. A linear combination vanishing on the arc vanishes on the rotated patch by axial symmetry. The corresponding shell mode already has zero Dirichlet data. Extend it by zero across a small piece of that wall. Green's formula cancels both boundary terms because its Dirichlet and normal traces vanish. The extension solves the homogeneous Helmholtz equation in distributions. Interior elliptic regularity and continuation give zero in the connected shell. This argument also proves injectivity of the shell eigenfunction-to-trace map. The independence of the *physical* outer real and imaginary traces on an open patch follows by the same local Cauchy argument for the exterior and then by the standing-wave phase obstruction. [Physical independence and the Cauchy argument](uniqueness.md#finite-dimensional-trace-test-for-a-resonant-shell)

Put
\[
 W(s)=\det\bigl(t_j^{(i)}(s)\bigr)_{0\le i<m,\ 1\le j\le m},\qquad
 \mathcal D_T q(s)=W(t_1,\ldots,t_m,q)(s).
\]
The extended Wronskian has derivative rows of orders $0,\ldots,m$. Analytic independence implies that $W\not\equiv0$, so its zeros are isolated on $I$. For $m=0$ use $W=1$ and $\mathcal D_Tq=q$. For $m\ge1$, on every subinterval where $W\ne0$ the operator $\mathcal D_T/W$ is a real monic linear ODE of order $m$ with analytic coefficients. Its solution space is the constant-coefficient span of the $t_j$. One proof solves the $m\times m$ initial jet system at an ordinary point and uses uniqueness for the linear ODE to identify any solution with that combination. [Bostan–Dumas, analytic Wronskians, Theorem 1](https://arxiv.org/abs/1301.6598)

For an analytic real or complex trace $q$ on $\Gamma$ invariant under the rotations, the following conditions agree.

1. $q\in T$ for real $q$, or $q\in T\otimes_{\mathbb R}\mathbb C$ for complex $q$.
2. $\mathcal D_Tq\equiv0$ on the parametrized arc.
3. $q$ solves the monic ODE on some nonempty open subinterval on which $W\ne0$.

Membership gives the determinant identity by multilinearity. An ODE solution on one such subinterval has constant coefficients in the basis there, and rotation gives the same equality on an open surface patch. The scalar analytic difference between $q$ and this particular constant linear combination vanishes on the whole connected analytic manifold $\Gamma$ by the identity principle. Thus the coefficients obtained on the first subinterval also work through every Wronskian zero and on every other meridian chart. No gluing of possibly different ODE solutions across singular points is needed. A nonzero determinant using the jets through order $m$ at any point certifies nonmembership. If membership fails, the determinant is analytic and nonzero except at isolated points of the arc. On a disconnected outer boundary one must test the other components as well and verify a single common coefficient vector.

Equality of the two full axial far fields is equivalent to membership of $g$ in both complexified parity trace spaces. Necessity follows from exterior equality and the shell restriction of the inner field. For sufficiency, choose a shell eigenfunction in each complexified sector having the corresponding prescribed trace. Glue each function to the physical outer total standing field. Their zero Dirichlet values and their normal derivatives in the same orientation agree on all of $\Gamma$. Green's formula therefore makes the glued field a distributional Helmholtz solution in the entire inner exterior. It has zero inner boundary value, and its exterior part has the prescribed standing incidence and outgoing correction. Interior regularity and uniqueness of the direct inner problem identify it with the physical inner total standing field. Combining the two incidences gives exactly the same axial far field. [Colton–Kress, Green representation and exterior Dirichlet uniqueness](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf)

## The exact-double sector

When $m=2$, put $W=t_1t_2'-t_1't_2$. The test on $W\ne0$ is
\[
 q''-\frac{W'}Wq'+\frac{t_1't_2''-t_1''t_2'}Wq=0 .
\]
The signs follow by expanding the three-column determinant along the last column. One can test the complex $g$ directly or test its real and imaginary parts independently. If both physical components belong to $T$, independence gives a constant invertible real change of basis. Consequently
\[
 \operatorname{Im}(\overline g\, g')
 = W(\operatorname{Re}g,\operatorname{Im}g)
 = c W(t_1,t_2)\qquad(c\in\mathbb R\setminus\{0\}).
\]
A vanishing phase derivative at a nonzero $g$ where the shell Wronskian is nonzero, or a discrepancy between the orders of zeros of these two Wronskians anywhere on the analytic arc, is a fixed-pair obstruction. The proportionality condition uses only one of the ODE invariants. For instance $t_1=1,t_2=s,g=e^{is}$ gives identical Wronskians of the two real pairs and a nonzero ODE residual $g''$. Alternatively compare both coefficients of the monic ODE of the observed real pair and the shell basis on an ordinary subinterval. Equality of those coefficients implies the local solution spaces agree, hence gives global trace membership as above.

## Symmetry endpoints and reduced determinants

At a regular equatorial crossing take signed arclength $s$ centered at the crossing. Reflection reverses $s$, so normal derivatives of even modes are even in $s$, and those of odd modes are odd. At a regular axis pole use signed meridian radius $s$. Rotation by $\pi$ reverses $s$, so the traces in both sectors are even in this coordinate. In each of these settings, write
\[
 t_j(s)=s^\delta a_j(s^2),\qquad q(s)=s^\delta b(s^2),
 \qquad \delta=0\ \text{or}\ 1
\]
with the same parity factor for the prescribed trace and its comparison space. The $a_j,b$ are analytic at $x=s^2=0$. Changing variables and extracting the common scalar factor gives the exact identity
\[
 W_s(t_1,\ldots,t_m)
   =s^{m\delta}(2s)^{m(m-1)/2}W_x(a_1,\ldots,a_m)(s^2).
\]
Off $s=0$ triangular row operations expose the leading derivative coefficient in row $i$ as $s^\delta(2s)^i$. Analyticity extends the equality through zero. The augmented determinant has the same formula with $m+1$ columns and with $b$ appended. This gives an exact endpoint witness after removing the common parity factor.

For an exact-double sector, a nonzero determinant of the $3\times3$ endpoint matrix for $t_1,t_2,g$ with derivative rows $0,2,4$ certifies mismatch at an even equatorial crossing or at a pole. At an odd equatorial crossing the rows are $1,3,5$. The identity $a^{(j)}(0)=j! t^{(2j+\delta)}(0)/(2j+\delta)!$ shows that the factorials only scale rows. At a degenerate endpoint these particular determinants can vanish. If membership fails, there is still a finite reduced endpoint test using possibly higher rows. Indeed the infinite jet vectors of the basis and target are analytically independent on the germ, so some finite submatrix has rank $m+1$. To see that finite rank must detect independence, use the decreasing sequence of coefficient-vector nullspaces as rows are added. In a finite-dimensional coefficient space these stabilize, and their intersection is zero by analyticity. Analyticity and parity alone give no uniform finite jet order. For example, $q(s)=s^{2M+\delta}$ can agree with the zero element of the span of $s^\delta,s^{2+\delta},\ldots,s^{2(m-1)+\delta}$ in arbitrarily many initial derivatives by taking $M$ large.

### Pole normal jets can be checked on the axis

At a regular analytic pole $z=z_0$, write the outer wall as $z=z_0+H(s)$, $s=\rho^2$, $H(0)=0$. Each local axisymmetric Helmholtz field $u$ with homogeneous Dirichlet data on this wall has an analytic continuation across it, either by analytic boundary regularity or by the analytic Cauchy theorem with its analytic normal trace. Write $f(t)=u(0,z_0+t)$. Then
\[
 U(s,t)=u(\sqrt{s},z_0+t)
   =\sum_{a\ge0}\frac{(-1)^a s^a}{4^a(a!)^2}
        (\partial_t^2+k^2)^a f(t),\qquad
 U(s,H(s))=0 .
\]
This follows by substituting the analytic Taylor series into $4(sU_{ss}+U_s)+U_{tt}+k^2U=0$. If the odd derivatives $f^{(1)},f^{(3)},\ldots,f^{(2j-1)}$ at zero vanish, the Dirichlet relation forces every derivative below order $2j+1$ to vanish. In fact $f(0)=0$. Inductively, if the derivatives below $2\ell$ vanish, the coefficient of $s^\ell$ in $U(s,H(s))$ is $(-1)^\ell f^{(2\ell)}(0)/(4^\ell(\ell!)^2)$. Terms with $a<\ell$ have order at least $2\ell-a>\ell$ after substitution, because $H(s)=O(s)$. The coefficient must vanish, giving the next even derivative. [Analytic axis recurrence and Dirichlet pivot](equatorial-tests.md#a-six-derivative-test-and-an-order-ten-wronskian)

The common outward unit normal gives
\[
 g_u(s)=\epsilon\sqrt{1+4sH'(s)^2}\,U_t(s,H(s)),\qquad \epsilon\in\{1,-1\},
\]
with the same sign for all these fields. This uses the tangential identity $u_\rho+2\rho H'(\rho^2)u_z=0$ along the wall. Under the vanishing lower odd derivatives just described, the coefficient of $s^j$ in this normal trace is
\[
 [s^j]g_u(s)=
   \frac{\epsilon(-1)^j}{4^j(j!)^2}\,f^{(2j+1)}(0).
\]
Indeed $f'$ vanishes to order at least $2j$. When computing $s^j$ in $U_t(s,H(s))$, the term $a=j$ supplies the displayed derivative and every $a<j$ has higher order. Every coefficient of $U_t(s,H(s))$ below $j$ vanishes, so the analytic square-root factor contributes only its constant value one.

For an arbitrary field in the linear space of local axisymmetric Dirichlet solutions on this graph, the difference between the two sides of the coefficient identity vanishes on the common kernel of the lower odd derivative functionals. The difference therefore is a linear combination of those functionals. Thus reduced normal coefficients through order $m$ are obtained from the odd axial derivatives of orders $1,3,\ldots,2m+1$ by a common lower triangular matrix with nonzero diagonal. Its entries depend on the shared wall, the choice of normal and $k$. The same matrix applies to the shell basis and the physical exterior sector, since they solve the same local equation and have zero values on the same graph.

As a result, a nonzero augmented determinant using the odd axial derivatives of orders $1,3,\ldots,2m+1$ of the $m$ shell modes and the prescribed exterior standing field certifies mismatch. The determinant of the reduced normal coefficients equals the axial determinant times the product of the displayed diagonal factors. In the exact-double case the axial derivative orders are $1,3,5$. This checks the proposed pair at a known pole. It also works for any axisymmetric analytic wall chart at the pole, without a global star-shaped hypothesis.

The test supplies an exact differential reformulation and explicit fixed-pair witnesses. It requires a basis at the actual shell resonance and classical analytic traces. A numerical approximate eigenspace gives a diagnostic unless error bounds certify nonmembership. The argument does not give a universal reason that either parity residual is nonzero for every proposed pair with two independent shell modes in each sector.

## What local Cauchy data can impose

On an analytic wall patch the Cauchy–Kowalevski theorem permits arbitrary analytic normal data with zero Dirichlet values for Helmholtz. The normal second derivative has nonzero coefficient, so these data determine a unique analytic solution germ across the wall. At an axial pole an invariant trace is an analytic function of $\rho^2$; at a transverse equator its Taylor series has the required even or odd parity in $z$. Prescribe such data in a symmetry chart. Uniqueness gives the same rotational and reflection symmetries wherever the germs overlap. The physical radiation requirement and vanishing at the second wall are global restrictions. In particular a universal mismatch cannot be inferred solely from the value of the local Helmholtz operator and parity at an endpoint. The derivative test above compares traces already selected by the two global boundary problems. [Kowalevsky, analytic Cauchy problem](https://doi.org/10.1515/crll.1875.80.1) · [Lean test at one point](../InverseScattering/TraceODEWitness.lean)
