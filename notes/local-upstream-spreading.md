# Local reflected-ray spreading at an exposed upstream point

Let \(D\subset\mathbb R^3\) be a bounded smooth obstacle, with outward normal \(\nu\) and shape operator \(S=D\nu\) on its tangent plane. Let \(d\) be the propagation direction of a unit incident plane wave. Suppose \(p_0\in\partial D\) has
\[
       d=-\nu(p_0),\qquad \operatorname{tr} S(p_0)>0,\qquad
       p_0-\ell d\notin\overline D\quad\text{for all }\ell>0 .
\]
Positive mean curvature here means \(\operatorname{tr} S>0\), independent of whether it is normalized by two. The third condition is a clear upstream half-ray. It holds at a global supporting upstream point. It also holds at an axial upstream pole of a strictly star-shaped body when the star center lies farther along that axis inside the body. Local mean curvature and the normal direction by themselves do not imply this ray clearance.

Then there is a cap about \(p_0\) and a short normal collar such that the principal reflected amplitude at each observer \(q+r\nu(q)\) satisfies
\[
                         |a_{\rm refl}(q,r)|\le 1-cr,\qquad 0\le r\le r_0 ,
\]
for some \(c,r_0>0\). The cap size, collar size and lower margin can be chosen uniformly over smooth sufficiently \(C^2\)-close walls to the reference. The estimate applies to the reflected branch selected by the near-normal phase-space test below.

## The oblique ray-tube Jacobian

At a reflection foot \(p\) set
\[
     \alpha=-d\cdot\nu(p)>0,\qquad \tau=d+\alpha\nu(p),
     \qquad \theta=d+2\alpha\nu(p)=\tau+\alpha\nu(p).
\]
Here \(\tau\) is tangential, \(\theta\) is the reflected unit direction, and \(\theta\cdot\nu=\alpha\). For \(v\in T_p\partial D\),
\[
      D_v\alpha=-\tau\cdot Sv,\qquad
      D_v\theta=2\alpha Sv-2(\tau\cdot Sv)\nu .
\]
Consider the ray map \(X(p,s)=p+s\theta(p)\), whose last derivative column is \(\theta\). Adding a multiple of \(\theta\) to either foot derivative column leaves the volume determinant unchanged. The tangential representative of \(D_v\theta\) obtained this way is
\[
       Bv= D_v\theta+\frac{2}{\alpha}(\tau\cdot Sv)\theta
          =2\alpha Sv+\frac{2}{\alpha}(\tau\cdot Sv)\tau .
\]
Using an oriented orthonormal tangent frame, the determinant of the three columns of \(DX\) is therefore
\[
      J_{\rm ray}(p,s)=\alpha\det(I+sB).
\]
In particular
\[
 \begin{aligned}
     \operatorname{tr}B
       &=2\alpha\operatorname{tr}S+\frac{2}{\alpha}\langle S\tau,\tau\rangle,\\
     \det B&=4\det S .
 \end{aligned}
\]
For the determinant identity, write \(B=(2/\alpha)(\alpha^2 I+\tau\otimes\tau^\flat)S\). The two eigenvalues of the factor in parentheses are \(\alpha^2\) and \(\alpha^2+|\tau|^2=1\), including the case \(\tau=0\).

The phase \(\phi(X(p,s))=d\cdot p+s\) has gradient \(\theta(p)\), since \(\theta\cdot D_v\theta=0\) and \(\theta\cdot v=d\cdot v\) for tangent \(v\). The incident flux through the wall, in a unit surface area, has magnitude \(\alpha\). The reflected Dirichlet principal coefficient has modulus one at \(s=0\). Along the reflected phase the transport equation is \(\operatorname{div}(|a|^2\nabla\phi)=0\) with \(\nabla\phi(X(p,s))=\theta(p)\). Thus \(|a(p,s)|^2 J_{\rm ray}(p,s)=\alpha\) as long as the short ray map is regular, and
\[
       |a(p,s)|
          =\big[1+s\,\operatorname{tr}B+s^2\det B\big]^{-1/2}.
\]
The oblique normal speed is already accounted for in the ratio of the ray-tube determinants. Multiplying by another incidence-angle factor would change the known unit amplitude at the wall. [Regular Dirichlet ray transport](normal-ray-gap.md)

At \(p_0\), \(\tau=0\) and \(\operatorname{tr}B=2\operatorname{tr}S(p_0)>0\). On the small cap we may impose \(\alpha\ge\alpha_0>0\), \(\operatorname{tr}B\ge\beta>0\) and \(|\det B|\le M\), uniformly for the nearby walls. For small \(s\ge0\), \(1+s\operatorname{tr}B+s^2\det B\ge1+\beta s/2\). This gives \(|a(p,s)|\le 1-c_1s\) on a fixed short interval by the scalar identity
\[
     1-(1+u)^{-1/2}=\frac{u}{\sqrt{1+u}\,(1+\sqrt{1+u})}.
\]
No positive lower bound for each individual principal curvature is needed.

In normal observer coordinates \(q+r\nu(q)\), the reflection foot generally differs from \(q\). The ray map is a local diffeomorphism at \(s=0\) since its determinant is \(\alpha\). Restricting to a slightly smaller cap, write the observer in this short ray map as \(X(p(q,r),s(q,r))\), where \(p(q,0)=q\) and \(s(q,0)=0\). Differentiating in \(r\) at zero and taking the normal component gives \(\partial_r s(q,0)=1/\alpha(q)\). Consequently \(s\ge r/2\) after uniformly shrinking the collar. Equivalently \(s\ge r\) whenever \(r\) is the distance to the boundary in the normal tubular neighborhood. This transfers the amplitude margin to the stated normal coordinates.

## Which ray is selected

The clear central half-ray implies a uniform exterior tube for the finite ray segments needed in this calculation. In a boundary chart near \(p_0\), transversality and the graph condition keep short outward segments near \(-d\) in the exterior. On a closed segment of the central half-ray bounded away from \(p_0\), the distance to \(\overline D\) has a positive minimum. This persists for nearby points and directions, and under sufficiently small perturbations of the wall. For sufficiently large ray parameter, boundedness of the obstacle guarantees clearance uniformly in the chosen neighborhoods. This proves the needed isolation even if other parts of the body are nonconvex, and even if a different point attains the same supporting height.

Use phase space at the observer, retaining covectors near \(d\) or \(-d\), with the position near the cap. The near-\(d\) trajectory traced backward goes straight to the incoming free region. The near-\(-d\) trajectory traced backward hits the cap transversely, obeys the specular law there, and continues backward to the same free region along the clear tube. There is no other reflection or glancing point on these backward trajectories. These assertions also hold when the observer is on a nearby normal graph whose tangent planes stay close to those of the cap. A tangential semiclassical cutoff to small tangential covectors on such a graph selects only these two characteristic roots, since at unit length the normal roots are \(\pm\sqrt{1-|\xi_{\mathrm{tan}}|^2}\). Other rays arriving at the same spatial points with tangential covectors outside that window have not been excluded geometrically, and the angular cutoff is needed to remove them.

Uniform stationary propagation for moving walls also uses polynomial bounds for the actual outgoing solutions and uniform transverse parametrices. A quantitatively strictly star-shaped smooth family supplies the usual resolvent input. Other families require an appropriate uniform resolvent or propagation hypothesis in addition to the local geometry. For a varying positive wall displacement, the [dual variable-graph Green test](variable-graph-green-test.md) estimates the divided error under its fixed-slab wavefront hypothesis. That is the step in which the displacement can be arbitrarily small.
