# A vortex-link budget for nested matches

Fix a smooth bounded sound-soft obstacle $D$ with connected exterior $X$ and the actual total field $u=e^{ikd\cdot x}+u^s$ of one plane wave, with $k>0$. On the nonzero set write $P=u^2/|u|^2$. Call a zero *phase-removable* if $P$ extends continuously through the zeros in a neighborhood of that point in $X$. The extension is unique since the nonzero set is dense by unique continuation.

Suppose every zero in $X$ is phase-removable or is a regular common zero, meaning that $(\operatorname{Re}u,\operatorname{Im}u)$ has derivative of real rank two there. Assume also that the complex normal derivative on $\partial D$ is nowhere zero. Let $W$ be the set of regular common zeros of $u$ in $X$. Then $W$ is a finite union of disjoint smooth oriented circles, possibly empty.

Suppose
\[
\overline D=\overline{D_0}\subset D_1,\qquad
\overline{D_j}\subset D_{j+1}\quad(1\le j<N)
\]
is a strict nesting chain of smooth obstacles with connected exteriors and the same far field as $D$ for this wave. If each open shell $D_{j+1}\setminus\overline{D_j}$ is simply connected, then $N$ is at most the number of components of $W$. In particular, if $W$ is empty there is no strictly enclosing equal-data comparison with a simply connected shell. An individual such comparison must enclose at least one **whole** component of $W$ in its shell. For example, the test excludes every such comparison in a prescribed region that contains no whole component.

## From physical zeros to a compact link

A regular common zero is not phase-removable. On a sufficiently small positively oriented circle in a transverse disk about the zero, $u/|u|$ has degree one, where the normal disk is oriented by $(\operatorname{Re}u,\operatorname{Im}u)$. Hence $P$ has degree two there. By the hypothesis on zeros, $W$ is exactly the failure set of local continuous extension. This set is relatively closed in $X$, because the points admitting a local extension form an open set, including nonzero points. The implicit function theorem makes $W$ an embedded one-dimensional manifold without boundary. The ordered pair of real gradients gives its normal orientation.

For signed outward normal distance $t$ close to $\partial D$, $u/t$ extends smoothly to the complex normal trace. Compactness and the assumed nonvanishing of that trace give a full exterior collar without zeros. In the far field, $u^s=O(|x|^{-1})$ and the incident wave has modulus one, so there are no zeros outside a sufficiently large ball. The relative closedness above now gives compactness of $W$. A finite cover by connected manifold charts shows there are only finitely many components, each an oriented circle.

## Each simply connected matched shell uses a link component

By Rellich and exterior unique continuation, the reference field agrees with the field of $D_j$ in the entire exterior of $D_j$. Continuity gives $u=0$ on its wall. For $j\ge 1$, this is an interior wall for the reference field. Its two real tangential derivatives vanish there, so the derivative of $(\operatorname{Re}u,\operatorname{Im}u)$ has rank at most one and $W$ cannot meet the wall. Our hypothesis therefore makes its phase locally removable there, including at points where its normal trace might vanish.

Fix a shell $\Omega=D_{j+1}\setminus\overline{D_j}$. Unique continuation ensures that $u\ne0$ at some point in the shell. Its component in the nonzero set of $X$ stays in $\Omega$, because both wall traces vanish, and is bounded. There is a piecewise smooth loop $\gamma$ in that component with nonzero winding of $u/|u|$ by the divergence-free current test. [Physical phase-winding theorem](chamber-phase-winding.md)

The unique local extensions of $P$ glue on $\Omega\setminus W$. If that set were all of $\Omega$, its continuous circle-valued function would have zero winding on every loop by simple connectivity, contrary to the winding of $P$ along $\gamma$, which is twice the winding of $u/|u|$. Thus $W$ meets the shell, and a connected component of $W$ meeting it stays wholly in it since $W$ is disjoint from both walls. Distinct shells use distinct components.

There is also a signed version. Fill $\gamma$ by a smooth disk map in $\Omega$, after smoothing the loop if necessary, and perturb the interior of the disk map to be transverse to $W$. Remove small disjoint disks around the finitely many preimages of $W$. On the resulting punctured disk the extension of $P$ is continuous, so its boundary degrees sum to zero. At each puncture the degree is twice the local oriented intersection number, since $u$ has rank two there. Dividing by two shows that the original physical winding equals the sum of the intersection numbers, or the sum of the linking numbers of $\gamma$ with the vortex circles in the shell. At least one of those linking numbers is nonzero.

The criterion depends on the physical reference zero set. It requires control of singular phase defects, which can occur at zeros of rank below two. A smooth common wall with nonzero normal trace is phase-removable by division by its normal coordinate. Smooth sound-soft geometry alone does not imply removability at a singular common zero, and the argument gives no general bound on the number of vortex circles in terms of the wall shapes. The winding example with smooth distributed Herglotz illumination in the linked note illustrates why a nonzero link budget need not itself imply separation.

## A reflected pair of vortices for the even standing wave

Suppose the chain shares a reflection plane perpendicular to the beam. Reflection covariance gives equal far fields for the reflected beam, so the physical even standing total field \(E\), obtained by taking the half-sum of the two traveling total fields, vanishes on all matched walls. Its real and imaginary parts are independent on every open subset of the reference exterior. [Standing-wave independence](uniqueness.md#axial-incidence-with-a-common-mirror-plane)

Choose a fixed bounded neighborhood of the comparison region and assume that each zero of \(E\) there, in the reference exterior, is phase-removable or rank two. Assume the complex normal trace of \(E\) on the reference wall is nowhere zero. The same shell proof applies to \(E\). The winding proof only uses the bounded chamber, the zero boundary trace and local real-linear independence, so no far-zone nonvanishing assumption for the standing wave is needed. A link component confined to a shell remains compact, since it cannot meet a wall and phase defects are relatively closed. The link components confined to the fixed bounded region are finite if its closure lies in the neighborhood where the zero hypotheses hold. This follows from a finite manifold-chart cover of the closed rank-two set there, after discarding the zero-free collar of the reference wall.

At the reflection plane, the normal derivative of \(E\) to that plane is zero. In three dimensions its two tangential derivatives might still have rank two. If the obstacles are also axisymmetric about the beam, the azimuthal derivative is zero, making the rank at most one on the reflection plane. This also holds where the axis meets the plane by rotational invariance. Thus no rank-two zero of \(E\) is on the plane in the axisymmetric case. Each confined link component belongs to one open half-space and has a distinct reflected partner in the same shell. Consequently each such matched shell consumes at least **two** circles of the even standing field. The available budget can equivalently be counted in just one half-space.
