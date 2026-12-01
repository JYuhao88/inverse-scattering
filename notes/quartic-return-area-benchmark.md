# How much can the global return-area comparison prove?

At the fixed outer quartic \(c=1,\ k=6\), consider any hypothetical strictly contained same-data comparison which avoids the nonnegative axis and has a positive star support margin \(h_0\). Either axial traveling incidence is allowed, one wave at a time. Let \(I=\{r^2+r+z<1\}\) be the auxiliary solid and \(F\subset\partial I\) the part of the north chamber's boundary where the comparison total \(U\) has nonzero trace. The [visible cap bound](quartic-visible-return.md) gives an upper bound for \(|F|\). The [global Poisson and physical-pressure calculation](quartic-poisson-trace-constants.md) gives a lower bound. This note evaluates their comparison and gives a limit on that particular method even with exact inputs.

## An explicit lower bound at support margin one quarter

Use \(h_0=1/4\) and the common observation ball and geometric sequence of balls in [conical quadrature propagation](conical-quadrature-propagation.md). The [physical two-height certificate](quartic-axial-phase-certificate.md) supplies \(Y=9/5,\ m=3/80\) for both incident signs. Put \(\lambda=\lambda_2(I)>36\), \(z_0=(\sqrt2-1)/2\), \(h_D=1+\sqrt2\), \(t=h_0/h_D,\ \delta=z_0t/4\), \(|V|=4\pi\delta^3/3\) and \(d_0=z_0-\delta>0\). The centered ball \(B_{2z_0}\) is contained in \(I\) and its north pole is on \(\partial I\), so \(d_0\) is the distance from \(\overline V\) to \(\partial I\). Let \(a_0\) be the explicit lower bound on the smaller of the two signed quadrature norms from the chain, and use the physical pressure bound \(G=8\pi h_D^3(1+24h_D)/h_0^2\). Take the conservative convex Poisson constants and define
\[
 c_0=\frac{a_0}{\sqrt{|V|}/(2\pi d_0^2)+16628},
 \qquad
 A_0=\left(\frac{\min(1,c_0)}{1+G/\sqrt{\pi}}\right)^2 .
\]
Then \(|F|\ge A_0>0\). Indeed the pressure estimate gives \(c_0\le |F|+(G/\sqrt\pi)\sqrt{|F|}\), and \(\sqrt{B^2+4c}+B\le2(B+1)\) for \(B\ge0\), \(0\le c\le1\). The [256-bit interval calculation](../experiments/certify_quartic_cone_return_area.py) uses 172 steps and gives
\[
                 53.3461<\log_{10}(-\log_{10} A_0)<53.3462 .
\]
In particular every such candidate would have return area larger than \(10^{-10^{54}}\). This number is a rigorous exclusion threshold for extremely small return sets. The much larger upper bound \(23\pi/36\) leaves room for a putative match. The calculation works in logarithms, and never rounds the positive bound to zero. [DevCloud output](../experiments/devcloud/20261201T203322Z-40feb90f/run.log)

## A ceiling even with the exact local amplitude

The following assertion concerns the same observation ball for **any** allowed \(h_0>0\). Write \(t=h_0/h_D\le1,\ \tan\theta=t\), and let \(a=\min(\|v_+\|_{L^2(V)},\|v_-\|_{L^2(V)})\) for the actual mean-zero physical quadrature. Let \(S\) be any valid constant in the three-dimensional zero-extension inequality \(\|w\|_6\le S\|\nabla w\|_2\), and \(P\) any valid norm bound for harmonic extension \(L^1(\partial I)\to L^{6/5}(I)\) on the entire boundary. The argument giving the global trace certificate has the form
\[
 c_{\rm tr}=\frac{a}{T+36 S P\sqrt{\lambda}/(\lambda-36)},
 \qquad
 A_{\rm cert}=
 \left(\frac{2c_{\rm tr}}{\sqrt{B^2+4c_{\rm tr}}+B}\right)^2,\qquad
 B=\frac{G\sqrt{L_I}}{2\pi},
\]
where \(T\ge0\) accounts for the observation term, \(G\ge\|\partial_\nu U\|_1\) and \(L_I\) bounds \(|\partial I\cap B_r(y)|/r^2\) at all centers and radii. Then **\(A_{\rm cert}<1/49\)** even if the local field, eigenvalue, pressure mass and all three global operator or geometry constants are known exactly.

1. At \(z=9/5\) the measured scattered field gives \(G>5\) for each axial incident sign. Indeed the outer wall has maximal height one, so the real single-layer kernel there is bounded by \(1/[4\pi(z-1)]\) in modulus. The [validated point measurement](quartic-axial-phase-certificate.md) gives \(4\pi(z-1)|U^s(ze_3)|>28/5\) or \(>987/100\) according to the sign. The [free cone](return-free-axial-cone.md) gives \(a\le M\sqrt{|V|}\) with \(M=1+G/(2\pi z_0\sin\theta)\). Therefore
   \[
   \frac{\sqrt{\pi}\,a}{G}
       \le \frac{\pi z_0^{3/2}t^{3/2}}{4\sqrt3\,G}
          +\frac{\sqrt{z_0t(1+t^2)}}{8\sqrt3}
       <\frac1{15}.
   \]
   In the first term use \(z_0<1/4\), \(\pi<22/7\), \(\sqrt3>3/2\) and \(G>5\), giving \(22/(7\cdot240)\). In the second use \(\sqrt{2/3}<5/6\), giving \(5/96\). Their sum is less than \(1/15\).
2. The [shifted balls](quartic-inner-unrestricted-at-six.md#shifted-balls-and-the-two-spectral-bounds) give \(B_{2/3}(-e_3/3)\subset I\Subset B_{3/4}(-e_3/3)\). Convex surface area is monotone by Cauchy's projection formula. Hence \(|I|\ge32\pi/81>1,\ |\partial I|\le9\pi/4<8\) and \(L_I\ge4\pi(8/9)^2\), by testing the larger ball and bounding the area of \(\partial I\) below by that of the smaller ball. Harmonic extension of the boundary function one gives \(P\ge |I|^{5/6}/|\partial I|>1/8\). The Sobolev test \((1-|x|)_+\) gives \(S>1/4\). Its \(L^6\) norm to the sixth power is \(\pi/63\) and its gradient energy is \(4\pi/3\). The sixth power of their norm ratio is \(3/(448\pi^2)>1/4^6\). This ratio is unchanged by translation and dilation to an arbitrarily small ball.
3. In the contained ball of radius \(R=2/3\) use two coordinate functions \(x_i(1-|x|^2/R^2)\), \(i=1,2\), in coordinates about its center. They have disjoint angular characters with zero mixed mass and energy. Each Rayleigh quotient is \(45/(2R^2)\): the negative Laplacian is \(10x_i/R^2\), and the radial quotient after testing is \((1/5-1/7)/(1/5-2/7+1/9)=9/4\). Extension by zero and min–max give \(36<\lambda\le405/8<51\). Since \(\sqrt\lambda/(\lambda-36)\) is decreasing on that interval, it exceeds \(7/15\). The denominator of \(c_{\rm tr}\) is thus bigger than \(36(1/4)(1/8)(7/15)=21/40\).
4. The inversion for \(A_{\rm cert}\) implies \(\sqrt{A_{\rm cert}}\le c_{\rm tr}/B\). Inserting these estimates gives
   \[
       \sqrt{A_{\rm cert}}
          <(9/8)(1/15)(40/21)=1/7 .
   \]
   All bounds have been made in the direction favorable to the certificate, including allowing \(T=0\).

Another conversion uses a uniform upper bound \(M_{\rm all}\) on the field throughout the entire exterior, giving the linear area lower bound \(c_{\rm tr}/M_{\rm all}\). Even if this supremum is sharp, \(a\le M_{\rm all}\sqrt{|V|}\). Since \(\delta<1/16\) and \(\sqrt{4\pi/3}<21/10\), the same denominator \(>21/40\) implies \(c_{\rm tr}/M_{\rm all}<1/16\). A pressure or field bound restricted to the truly reachable southern patch would no longer have to bound the amplitude on \(V\), and is outside this argument.

For comparison, the actual full visible cap from any axial weak star center \(-he_3\) with \(h\ge2\) has area greater than \(\pi/2\), including the limiting cap used for the whole class at \(h_D=1+\sqrt2\). The [visibility margin](quartic-visible-return.md) satisfies \(M_2(6/7)=-2/147\), it decreases strictly in radius, and its coefficient of \(h\) at \(6/7\) is negative. The whole band \(6/7\le r\le1\) belongs to that cap. The squared area density \(4r^2-2r^3+2r\) there is at least \(2r^2+2r>(7/4)^2\), so integration in \(r\) gives area greater than \(2\pi(1/7)(7/4)=\pi/2\).

Thus comparing this certificate with the **whole visible cap** cannot exclude the branch \(h\ge2\), and improving the numerical evaluation of the north amplitude alone cannot bridge the gap. The ceiling bounds the output of this proof method, not the area of an actual match. A return-localized Poisson or Neumann estimate changes the operators being tested. Controlling the reachable subset of the cap, or the actual physical integral on it, gives other ways to obtain a contradiction. The axis-reaching comparisons and the general smooth uniqueness question are still open here.


The native cold review verifies the ceiling and the visible-cap comparison conditional on the stated shifted balls, spectral gap and separately certified scattered-field measurements. The 172-step propagation estimate has its own DevCloud interval check. [Signed fact](../experiments/danus/signed-runs/quartic-return-area-ceiling/b99a6b2e799b531e.md) · [Verification report](../experiments/danus/signed-runs/quartic-return-area-ceiling/verification.json) · [Receipt](../experiments/danus/signed-runs/quartic-return-area-ceiling/receipt.json)

The [Lean ceiling and area lemmas](../InverseScattering/QuarticReturnAreaCeiling.lean) check the scalar ceiling with its prefactor hypotheses, the rear visibility margin, and the strict lower integral over the visible latitude band. The [paired-ring reduction](return-receiver-rings.md) retains the two physical values along a path from the measured exterior.
