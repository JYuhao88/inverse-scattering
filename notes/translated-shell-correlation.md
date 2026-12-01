# Translated shell correlations and a cubic cross-parity wall test

Fix strictly nested smooth sound-soft obstacles \(D_i\Subset D_o\), both with connected exteriors, and a real wavenumber \(k>0\). Write \(\Omega=D_o\setminus\overline D_i\), with walls \(\Gamma_i,\Gamma_o\), and use their outward obstacle normals \(\nu_i,\nu_o\), so that the shell normal on the inner wall is \(-\nu_i\). An equality of the two far fields for one fixed plane wave makes the inner total field a Dirichlet shell mode, with outward-obstacle Neumann values equal to the two physical traces. For axial incidence and common equatorial mirror symmetry, the same holds for the real and imaginary quadratures of both physical standing waves. [Shell Cauchy matching](shell-matching.md)

## The full constant-coefficient family

Let \(v,w\) be two smooth Dirichlet shell modes at \(k^2\). For any constant-coefficient spatial differential operator \(P(\partial)\), it follows from commutation with \(\Delta+k^2\) and Green's identity that
\[
 \int_{\Gamma_o} (P(\partial)v)\overline{g_{o,w}}\,dS
   =\int_{\Gamma_i}(P(\partial)v)\overline{g_{i,w}}\,dS,
       \qquad g_{j,w}=\partial_{\nu_j}w|_{\Gamma_j}.
       \tag{1}
\]
No derivative of \(P(\partial)v\) on either wall is needed because \(w\) vanishes. At a physical match, the full boundary jets in (1) are those of the actual direct total field on each respective exterior side. This is immediate on the inner wall. Near the outer wall the inner total field is defined through the wall, and its equality with the outer total field on the outside identifies all exterior-side jets by continuity. A single certified nonzero difference in (1) therefore excludes the match at the prescribed frequency, without assuming small shell multiplicity. The first and second tests have separate [force and torque](shape-matching.md#common-translations-rotations-and-dilations) and [second-derivative](fixed-rotation-tests.md) forms.

## An explicit third-order opposite-parity test

Fix a real unit vector \(e\) and on either wall put
\[
 n=e\cdot\nu,\quad Y=e-n\nu,\quad S X=D_X\nu\ (X\text{ tangent}),\quad
 H=\operatorname{tr}S,\quad \mathrm{II}(X,Z)=\langle SX,Z\rangle .
\]
For a smooth Dirichlet Helmholtz field with wall trace \(g=\partial_\nu v\), its third constant-direction derivative is
\[
 \begin{aligned}
 (\partial_e^3 v)|_\Gamma &= \operatorname{div}_\Gamma(K\nabla_\Gamma g)+Vg,\\
 K &=3n\,Y\otimes Y-n^3 I_{T\Gamma},\\
 V &= n^3(H^2+|S|^2-k^2)+(\nabla_Y^\Gamma\mathrm{II})(Y,Y)
       -3n|SY|^2-3nH\,\mathrm{II}(Y,Y)-3n^2YH .
 \end{aligned}                                                       \tag{2}
\]
This is a real symmetric surface operator on a closed wall. For two real traces \(f,g\) define its pairing
\[
 {\cal B}_{e,\Gamma}(f,g)=
       \int_\Gamma\!\bigl(Vfg-\langle K\nabla_\Gamma f,\nabla_\Gamma g\rangle\bigr)dS .
\]
It uses at most first tangential derivatives of each measured Neumann trace. Under equatorial reflection, \(\partial_{d_0}^3\) reverses mirror parity, where \(d_0\) is the axial direction. Thus with \(e=d_0\), (1) gives a new fixed-frequency test between every even and odd standing quadrature \(v,w\):
\[
          {\cal B}_{e,\Gamma_o}(g_{o,v},g_{o,w})
             -{\cal B}_{e,\Gamma_i}(g_{i,v},g_{i,w})=0.              \tag{3}
\]
Equivalently the four real even–odd entries must all vanish. A nonzero entry for the direct solutions is an obstruction even if the actual shell has two or more eigenfunctions in both parities.

For the derivation, use the normal coordinates \(x=p+r\nu(p)\) and write \(v\) along a normal as
\[
          v(p,r)=r g(p)-\tfrac12r^2 H(p)g(p)
                    +\tfrac16r^3 q(p)+O(r^4).
\]
The parallel surface derivative of its normal is \(S_r=S(I+rS)^{-1}\), because the parallel map has tangent derivative \(I+rS\). The Laplacian in these coordinates is \(\partial_r^2+H_r\partial_r+\Delta_{\Gamma_r}\); in particular \(H'_0=-|S|^2\). Differentiate the Helmholtz equation once at \(r=0\) and use the zero boundary value to obtain
\[
                        q=(H^2+|S|^2-k^2)g-\Delta_\Gamma g .
\]
Only one-sided derivatives are needed in these identities. [Fermi-coordinate Laplacian](https://www.ucl.ac.uk/~ucahalk/DJRellich.pdf#page=6)

Along the straight line \(p+s e=p(s)+r(s)\nu(p(s))\), differentiation gives
\[
 \begin{aligned}
  r'(0)&=n,&p'(0)&=Y,\\
  r''(0)&=\mathrm{II}(Y,Y),&
  (\nabla^\Gamma_{p'}p')(0)&=-2nSY,\\
  r'''(0)&=(\nabla_Y^\Gamma\mathrm{II})(Y,Y)-3n|SY|^2 .
 \end{aligned}
\]
The second line follows by differentiating the parallel map twice and taking its normal and tangential parts. For the last line differentiate the signed-distance Hessian \(S_r\) on tangential vectors. The radial derivative contributes \(-n|SY|^2\); the two tangential projections of \(e\) contribute \(-2n|SY|^2\) since \(\nabla_Y^\Gamma Y=-nSY\) on the wall. Substituting the line derivatives into the normal Taylor formula yields the second-order coefficients \(3n\nabla_\Gamma^2g(Y,Y)-n^3\Delta_\Gamma g\), and first-order coefficient
\[
        3\bigl(\mathrm{II}(Y,Y)-n^2H\bigr)Y-6n^2SY.
\]
This is \(\operatorname{div}_\Gamma K\) because \(\nabla_\Gamma n=SY\) and \(\operatorname{div}_\Gamma Y=-nH\). The remaining terms are \(Vg\) in (2). A Taylor extension with the same one-sided jets verifies the chain rule even when the chosen straight line locally goes to the opposite side.

## Independence of the cubic identity at the level of trace algebra

Take concentric spherical walls of radii \(R_i<R_o\) and separately prescribe the formal wall traces \(g_E=1\) and \(g_O=P_3(\mu)\) on each, where \(\mu=z/R\) and \(P_3(\mu)=(5\mu^3-3\mu)/2\). These traces have actual local Helmholtz Cauchy lifts in collars of each sphere, by separation in degrees zero and three. The lower-order constant-coefficient cross pairings in either order vanish on each wall. For even differential orders zero and two this follows by spatial inversion. For first order, the weight is \(e\cdot\nu\), a degree-one harmonic orthogonal to \(P_3\). The second-order same-trace pairings vanish by the skew form of that wall operator, and the first-order same-trace ones by inversion.

For \(g_E\), the local radial lift \(f(r)\) has \(f(R)=0\), \(f'(R)=1\). The radial equation gives \(f''(R)=-2/R\) and \(f'''(R)=6/R^2-k^2\). Differentiating in \(z\) gives
\[
       \partial_z^3 f|_\Gamma=(15/R^2-k^2)\mu^3-9\mu/R^2 .
\]
Since \(\mu^3=(2P_3+3\mu)/5\) and \(\int_{-1}^1P_3^2\,d\mu=2/7\), the pairing in (3) on this sphere is
\[
                         \frac{8\pi}{35}(15-k^2R^2).
\]
It differs on the two radii for every \(k>0\). Thus the constant-coefficient wall constraints of orders at most two alone do not imply (3), even with valid local Helmholtz boundary jets on each wall. These assigned traces are illustrative Cauchy data, with no assertion that a physical single-wave solution or a common shell mode has those values.

## An exact finite-displacement companion

Extend each mode by zero to \(V,W\in H^1(\mathbb R^3)\). For the sign convention \(L=-\Delta-k^2\), their distributional source measures are
\[
 q_V=LV=g_{o,v}\,\delta_{\Gamma_o}-g_{i,v}\,\delta_{\Gamma_i},
 \qquad
 q_W=LW=g_{o,w}\,\delta_{\Gamma_o}-g_{i,w}\,\delta_{\Gamma_i}.
\]
The sign follows from the first Green identity in the shell. Let \(U\) be a rigid-motion pullback on all of \(\mathbb R^3\), acting unitarily on \(L^2\) and \(H^1\). Since it commutes with \(L\), the symmetric weak form gives
\[
 \langle q_V,UW\rangle
             =\overline{\langle q_W,U^{-1}V\rangle}.                \tag{4}
\]
Here the pairing is linear in the source, and evaluating the right-hand test function on the walls is legitimate by the \(H^1\) trace theorem. In this case the zero extensions are also continuous. Identity (4) tests transformed wall values from the actual inner fields restricted to the shell, together with actual normal traces from the two direct problems, under the hypothesis that they match. It remains exact for finite displacements and rotations, even when the translated shell meets an original wall.

For \(U_aW(x)=W(x+a)\) and Fourier transform \(\widehat V(\xi)=\int e^{-ix\cdot\xi}V(x)\,dx\), the left-hand side is
\[
       (2\pi)^{-3}\int_{\mathbb R^3} (|\xi|^2-k^2)
                    \widehat V(\xi)\,\overline{\widehat W(\xi)}
                    e^{-ia\cdot\xi}\,d\xi .
\]
The integral is absolutely convergent by \(V,W\in H^1\). If \(V\) is even and \(W\) odd under reflection perpendicular to \(d_0\), the product including \( |\xi|^2-k^2\) is odd in \(\xi\cdot d_0\). For \(a\) parallel to \(d_0\), only the sine part remains. Equivalently, for real modes,
\[
        \langle q_V,U_aW\rangle+\langle q_W,U_aV\rangle=0 .
\]
This provides a translated cross test without computing high wall derivatives. It uses clipped volume values, while (3) is wholly a wall test. The zero extensions can have derivative jumps at the walls, so (1) does not follow by blindly differentiating (4) to arbitrary order. Both identities give necessary tests and no universal lower bound for the physical residual is proved here.

[TranslatedShellCorrelation](../InverseScattering/TranslatedShellCorrelation.lean) checks the two actual Legendre interval integrals, the cubic spherical pairing, and its strict decrease with positive radius at nonzero frequency. The boundary jet and rigid-motion weak-form arguments above are paper proofs.

## A strict Gaussian-average sign

Let \(V\ne0\) be the zero extension of a shell mode and \(q_V=LV\) as above. For every \(\tau>0\),
\[
                         \langle q_V,e^{\tau\Delta}V\rangle<0 .       \tag{5}
\]
The heat operator on the full space is Gaussian convolution, so this averages finite translations of \(V\). Parseval and the shell energy identity give, with \(s=|\xi|^2\),
\[
 \begin{aligned}
 \langle q_V,e^{\tau\Delta}V\rangle
 &=\frac1{(2\pi)^3}
       \int(s-k^2)\bigl(e^{-\tau s}-e^{-\tau k^2}\bigr)
                                  |\widehat V(\xi)|^2\,d\xi .
 \end{aligned}
\]
The constant term was subtracted using
\(\int(s-k^2)|\widehat V|^2=0\). The integrand is nonpositive and strictly negative where \(\widehat V\ne0\) off the single sphere \(s=k^2\). That sphere has Lebesgue measure zero, while \(V\ne0\) in \(L^2\), proving strictness. All pairings are finite by \(V\in H^1\). In particular the real Gaussian matrix \((\langle q_{V_i},e^{\tau\Delta}V_j\rangle)_{ij}\) is symmetric negative definite for any linearly independent finite family of real shell modes. In each standing parity the two independent physical real quadratures are such a family at a match. The radial kernel makes the cross-parity entries vanish.

For a fixed candidate pair one can form (5) from the actual boundary traces and the clipped inner total field used in (4). If its real part is nonnegative, the prescribed plane wave cannot match. Unlike a high derivative wall moment, this uses only the values in the clipped volume and one smooth positive convolution. The sign is a necessary condition for matching. It yields no geometric claim that the actual two-wall field must violate it.
