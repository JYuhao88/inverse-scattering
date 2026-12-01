# Twelve axial wall intersections for an oblate inner spheroid

Let the inner solid be \(x^2+y^2+16z^2<1\), illuminate it by \(e^{12iz}\), and take the line \((2,0,z)\). In \(-1/10\le z\le1/10\) the total field has at most **eleven distinct zeros**. Every enclosing sound-soft obstacle whose boundary contains twelve distinct points of this segment therefore has different far-field data for this one plane wave. The test applies at shell resonances as well. Whether this particular frequency is resonant depends on the enclosing wall.

Write \(A=\operatorname{diag}(1,1,1/4)\), \(x=A\omega\), \(v=\omega_z\), and take the star center at the origin. The area factor is \(\det(A)|A^{-T}\omega|\), the support function \(w=x\cdot\nu=1/|A^{-T}\omega|\), and \(|A^{-T}\omega|^2=1+15v^2\). By symmetry the odd term in the weighted forcing integrates to zero. Also \(|x|^2+(d\cdot x)^2=1-7v^2/8\). The uniform sphere averages of \(v^2,v^4\) are \(1/3,1/5\). Thus the weighted mass bound gives
\[
 W=6\pi,\qquad B^2=\pi(6+37k^2/12),\qquad
 \|\partial_\nu u\|_1/(4\pi)\le\sqrt{W}B/(2\pi)=\sqrt{9+37k^2/8}.
\]
[Weighted star-combined estimate and its physical density](cylindrical-double-resonance-example.md#a-geometry-only-mass-bound-for-strictly-star-shaped-inner-walls)

Here \(\delta=1,\ U=1/4\). In the [lower-half-strip anchor test](clear-line-wall-samples.md#a-sharper-anchor-using-attenuation-below-the-real-axis) choose half-width \(h=17/20\), depth \(t=21/50\), and window \(Z=1/10\). Substitution at \(k=12\) gives the outward-rounded bounds \(m>0.2932\) and
\[
           11.83<\frac{\log(B_*/m)}{\log(1/\alpha_*)}<11.84 .
\]
Integer cardinality gives the claim. The same calculation with a single zero and its local analytic order bounds the multiplicity at any one height in this window by eleven. [Lean contact-order estimate](../InverseScattering/DiskContactOrder.lean)

For the twelve equally spaced heights \(z_j=-1/10+j/55,\ j=0,\ldots,11\), the interpolation bound gives \(\max_j|u(2,0,z_j)|>3.51\,10^{-15}\). Each sample can be displaced transversely by up to \(10^{-20}\). The wall amplitude lower bound is still \(3.50\,10^{-15}\). These small values describe the conditioning of this particular analytic certificate. For coaxial outer walls the ring observation then gives a positive distance from the full shell Neumann space. The calculation is reproducible with 192-bit Arb balls using exact rational inputs and assertions on interval endpoints. [Certificate script](../experiments/certify_clear_line_spheroid.py) · [Nonmatch from physical wall samples in Lean](../InverseScattering/ClearLineShellTest.lean)
