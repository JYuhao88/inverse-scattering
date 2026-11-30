# A uniform upstream estimate over the incident sphere

Let \(D\subset\mathbb R^3\) be a fixed bounded smooth strictly convex sound-soft obstacle with everywhere positive principal curvatures. For \(d\in S^2\), let \(p(d)\) minimize \(d\cdot y\) on \(\overline D\), and write \(u^s_{k,d}\) for its scattered field for the unit plane wave \(e^{ikd\cdot x}\). There is a single \(k_*(D)<\infty\) such that
\[
 |u^s_{k,d}(p(d)-sd)|<1
 \qquad (k\ge k_*(D),\ d\in S^2,\ s>0).
\]
In particular, at these frequencies no incidence direction can give matching full complex far fields for \(D\) and a smooth bounded strictly enclosing obstacle with connected exterior. This extends the [fixed-direction upstream estimate](high-frequency-upstream.md). The obstacle is fixed throughout the high-frequency estimates.

## Joint direction estimates for the wall density

Put \(A_{k,d}(y)=e^{-ikd\cdot y}\partial_\nu u_{k,d}(y)\), with the normal pointing out of the obstacle and \(u_{k,d}\) the total field. The following estimates are in wall seminorms, uniform on the indicated subsets of \(\partial D\times S^2\).

1. On \(d\cdot\nu\le-\epsilon<0\),
   \[
     A_{k,d}=2ik(d\cdot\nu)+O_{C_y^j}(1)
   \]
   for each fixed \(j\).
2. In a fixed neighborhood of \(d\cdot\nu=0\),
   \[
     |D_y^jA_{k,d}|\le C_j k^{1+j/3}.
   \]
3. On \(d\cdot\nu\ge\epsilon>0\), \(A_{k,d}=O_{C_y^j}(k^{-N})\) for every \(j,N\).

For the second estimate, Taylor's *Diffraction Effects in the Scattering of Waves*, Theorem 5.3, Eqs. (5.21)–(5.23), gives the demodulated scattered pressure \(K(y,k,\omega)\) in the symbol class \(S^1_{2/3,1/3}\) in the glancing charts. Set \(\omega=-d\) and change the sign of Taylor's solution, which has positive incident Dirichlet value. The total demodulated density is then \(ik d\cdot\nu-K(y,k,-d)\). The wall differentiations in the symbol class cost at most \(k^{1/3}\) each. The angular variable is part of the same construction: Eq. (4.9) and Proposition 4.1 treat \(\omega\) as a base variable of the fixed incoming Fourier integral operator with boundary kernel \(\delta(t-y\cdot\omega)\). In Eqs. (5.7)–(5.9) and (5.21)–(5.23), the incident phases and resulting coefficients depend on this variable. Equivalently, in a fixed glancing phase-space chart the incoming family \(y\cdot\omega-t\) is smooth jointly in \(\omega\), and the phase normalizations and symbol bounds apply on a smaller compact neighborhood of the pair \((y,\omega)\). The same fixed boundary operator and normal-form chart are used there. A finite cover of the compact joint glancing set gives the stated seminorm. This uses a joint symbol bound, independently of any pointwise-in-direction high-frequency threshold. [Taylor, §4, Eq. (4.9) and Proposition 4.1](https://mtaylor.web.unc.edu/wp-content/uploads/sites/16915/2018/04/diffscat.pdf#page=13) · [Taylor, Theorem 5.3](https://mtaylor.web.unc.edu/wp-content/uploads/sites/16915/2018/04/diffscat.pdf#page=20) · [Melrose–Taylor, corrected Kirchhoff expansion](https://doi.org/10.1016/0001-8708(85)90093-3)

The other two estimates also have local proofs uniform near each pair. In a transverse illuminated neighborhood, the reflected ray starts at \(y\) with vector \(d-2(d\cdot\nu)\nu\), with outward normal component bounded below. Thus the local reflected eikonal and transport solutions have bounded seminorms jointly in nearby \(d\); their construction uses a fixed short time, the transverse ray map and ordinary transport ODEs. The leading reflected amplitude is \(-1\) on the wall and higher amplitudes have zero trace. Adding the incident normal derivative gives the coefficient in (1). The passage to the exact field uses the fixed-reference transverse Dirichlet propagation argument: remote reflected trajectories miss a short collar by strict support, and the incident plus local reflected model has the same wall trace and incoming branch. These exclusions and the short ray construction persist for \(d\) in a neighborhood of the reference pair. [Ralston, *Diffraction by convex bodies*, Localization](https://www.numdam.org/article/SEDP_1978-1979____A23_0.pdf#page=4) · [Fixed-reference illuminated template derivation](shadow-supported-spheroid-perturbations.md#adding-a-reflected-mirror-patch)

In the deep-shadow region, at each pair \((y,d)\) with \(d\cdot\nu(y)>0\), a short backward segment in direction \(-d\) enters the obstacle. A ray reflected or grazing at a point \(y'\) with \(d\cdot\nu(y')\le0\) cannot reach the observer near \(y\), since \((y-y')\cdot\nu(y')<0\) by strict convexity. For a compact subset of the deep-shadow pairs these are uniform exclusions and persist in exterior collars. To verify the uniform asymptotic remainder, take a sequence \(h_i=1/k_i\to0\), \(d_i\to d_0\) if it failed. The stationary cutoff equation for \(u_{k_i,d_i}-\chi e^{id_i\cdot x/h_i}\) has a uniformly polynomial local Sobolev bound from the fixed-obstacle resolvent. The source wavefront in the cutoff annulus is confined to angular neighborhoods of \(d_0\), since derivatives of its smooth amplitude are uniformly bounded by powers of \(h_i^{-1}\) of fixed order and its phase is linear. Boundary propagation and the outgoing condition therefore exclude the source wavefront in the collar of the limiting shadow pair. The same sequence argument applies to the error of the illuminated template, by subtracting its jointly constructed local phases. Dirichlet elliptic regularity turns the microlocal remainders into all desired ordinary wall seminorms. This proves (1) and (3) with constants uniform on the compact transverse sets. [Fixed-obstacle stationary propagation argument](shadow-supported-spheroid-perturbations.md#a-shadow-collar-of-the-fixed-reference) · [Lafontaine, Proposition A.4 and stationary reduction (A.5)](https://arxiv.org/pdf/1709.03836#page=53)

## Uniform geometric and integral estimates

The Gauss map of the fixed wall is a diffeomorphism, and \(p(d)\) is its inverse at \(-d\). Its derivative is bounded because the least principal curvature \(\kappa_*\) on the wall is positive. In finitely many direction charts choose smooth orthonormal frames for \(d^\perp\), expressing the front cap as
\[
 y=p(d)+v\theta+f_d(v\theta)d,\qquad
 \theta\in S^1\subset d^\perp,quad f_d(0)=Df_d(0)=0 .
\]
The graph radii, seminorm bounds and positive Hessian lower bound can all be chosen common. Take a smaller common cap in which \(d\cdot\nu<-1/2\). The use of finitely many frames avoids a global choice of tangent frame on \(S^2\).

Write \(Y=y-p(d)\), \(z=d\cdot Y\), and \(R=|sd+Y|\). Demodulate at the observer and remove the constant incident phase:
\[
 B_{k,d}(s)=e^{-ik(s+d\cdot p(d))}u^s_{k,d}(p(d)-sd)
       =-\frac{1}{4\pi}\int_{\partial D} e^{ik(z+R-s)}
                     \frac{A_{k,d}(y)}{R}\,dS_y .
\]
This is the physical Green representation. It also gives \(B_{k,d}(0)=-1\) by continuity to the wall and the Dirichlet condition. [Colton–Kress, Theorem 2.6](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf#page=12)

On a bounded interval \(0\le s\le S\), off any fixed smaller front cap the phase is smooth because \(R^2=s^2+2sz+|Y|^2\) and \(z\ge0\). Its tangential gradient does not vanish on the illuminated and grazing side. Indeed stationarity forces the observation unit vector \((p(d)-sd-y)/R\) to be \(d\) or the reflection of \(d\) in the boundary tangent plane. The first is impossible since \(z>0\) away from the front point. In the second case with \(d\cdot\nu<0\), the gradient of the convex function \(y'\mapsto d\cdot y'+|p(d)-sd-y'|\) at \(y\) is a negative multiple of \(\nu(y)\). Thus \(y\) would be a global minimizer on the obstacle by the supporting plane inequality, whereas the value at \(p(d)\) is smaller by at least \(2z>0\). Grazing merges the two alternatives. Compactness in \((y,d,s)\) gives a uniform lower bound, which extends into a fixed thin collar on the shadow side.

At the far end make the same check on the compact interval \(a=1/s\in[0,1]\), where the exact phase and denominator are
\[
 z+\frac{2z+a|Y|^2}{|d+aY|+1},
 \qquad R^{-1}=\frac{a}{|d+aY|}.
\]
Here \(|d+aY|\ge1\). At \(a=0\) the phase is \(2z\), whose only critical points are the front and rear support points. The rear belongs to the deep-shadow set because its normal is \(d\). This gives a joint uniform nonstationary lower bound off the front cap on the closed illuminated side and a common shadow collar. Choose smooth cutoffs depending on \(|Y|^2\) and \(d\cdot\nu(y)\). The derivatives of the nonstationary integration vector field and the separated amplitudes are bounded on both compactified parameter sets. Each tangential integration by parts gains \(k^{-2/3}\), since one wall derivative of the density costs at most \(k^{1/3}\). The deep-shadow contribution is rapid directly. On bounded \(s\) one \(s\)-derivative can cost one extra \(k\), absorbed by more integrations by parts. The off-cap estimates are therefore \(O(k^{-N})\) in \(C_s^1[0,S]\) and \(O(k^{-N}/s)\) for \(s\ge1\), uniformly in \(d\).

For the front cap on \([0,S]\), set \(t=f_d(v\theta)+R-s\). The exact change from the fixed-direction calculation is
\[
 v^2=(2s+t)(t-2f_d(v\theta)),\qquad
 \frac{v\,dv}{R}=\frac{dt}{1+(2s+t)\partial_v f_d(v\theta)/v}.
\]
Its corner regularization has uniform constants. Indeed write \(v=rw\), \(r^2=t(2s+t)\), and solve \(w^2[1+2(2s+t)f_d(rw\theta)/(rw)^2]=1\) first in the independent variables \((r,t,s,d,\theta)\). The quotient extends by Taylor's integral formula, and the implicit derivative at \(r=t=0\) is \(2/w\), bounded away from zero. The signed-radius symmetry \((r,\theta)\mapsto(-r,-\theta)\) gives a smooth even angular integral with bounded derivatives after the substitution \(r^2=t(2s+t)\). A common sufficiently small \(t\)-cutoff is supported in the front graph since \(t\ge2f_d\gtrsim v^2\) there. Two integrations by parts in \(t\), with the illuminated density estimate and the common graph bounds, give
\[
 B_{k,d}(s)=-[(1+2s\kappa_1(p(d)))(1+2s\kappa_2(p(d)))]^{-1/2}
                + E_{k,d}(s),\qquad
 \|E_{k,d}\|_{C_s^1[0,S]}\le C_S/k .
\]
For clarity, the first endpoint term is the actual pole density \(-2ik+O(1)\) times the angular integral of \((1+2s\kappa(\theta))^{-1}\) with the usual Green prefactor. The effect of the \(O(1)\) error in the density is \(O_{C_s^1}(k^{-1})\). This is the same scalar endpoint evaluation as in the fixed-direction argument. [Front-cap change of variables and endpoint evaluation](high-frequency-upstream.md#uniformity-from-the-wall-into-the-exterior)

For the front cap on \(s\ge1\), the compactified phase has its unique critical point at \(v=0\) and Hessian \(2D^2 f_d(0)+aI\). This is uniformly positive for all \((a,d)\in[0,1]\times S^2\). Parameter-dependent two-dimensional stationary phase on the finitely many graph charts gives an integral of order \(k^{-1}\) after extracting the \(O(ka)\) amplitude and using (1). The uniform parameter bounds follow from the common positive Hessian and the bounded graph and amplitude seminorms on the compact chart families. Hence \(|B_{k,d}(s)|\le C/s\) with one constant for all directions, all \(s\ge1\), and sufficiently large \(k\).

Choose \(S>\max(1,2C)\). On \([0,S]\) the exact value at zero implies \(E_{k,d}(0)=0\), so \(|E_{k,d}(s)|\le C_Ss/k\) simultaneously for every \(d\). The absolute value of the leading term is bounded by \((1+2\kappa_*s)^{-1}\), giving the common gap
\[
 1-(1+2\kappa_*s)^{-1}\ge \frac{2\kappa_*}{1+2\kappa_*S}s .
\]
One sufficiently large \(k_*(D)\) makes the error smaller than this gap, and \(s\ge S\) is already controlled by the uniform tail. The physical field has no zeros on the open upstream ray because the incident wave has unit modulus. Equality of far fields with a strict enclosure would force a zero of the inner field where that ray first leaves the outer closure. [Escape-ray obstruction](escaping-ray.md)

Together with the [uniform low-frequency capacity obstruction for a fixed body](capacity-obstruction.md#low-frequency-for-a-fixed-inner-obstacle), this confines all possibly matching directions and frequencies for a fixed positive-curvature inner obstacle to one bounded frequency interval separated from zero. The threshold argument uses fixed-wall symbols and permits every direction simultaneously. The [moving-wall argument](moving-wall-upstream.md) gives a common high-frequency threshold on some smooth neighborhood of each fixed positive-curvature reference using a fixed auxiliary differential operator and lacunary Fourier extraction.
