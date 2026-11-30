# When the common maximum occurs too late

Let the two bounded smooth sound-soft obstacles be strictly nested, with connected exteriors, a common rotation axis and a common equatorial mirror. Assume their outermost equatorial radius germs continue on the imaginary axial ray as complete positive real analytic algebraic functions \(F_j(h)\), \(h\ge0\). Write \(x_j=F_j-h\), \(y_j=F_j+h\), and \(E_j=F_j(0)\). The data are the full complex far field of one axial plane wave at a fixed \(k>0\).

## A necessary chronological and slope test

Equality of the data requires a **single choice** of positive critical values \(a<b\). The first forward even ramification of the common incoming field is at \(a<E_i\) and the next forward even ramification is at \(b\). On each wall these are attained as a strict minimum and a strict maximum, respectively. At least one wall reaches ordinate \(a\). On **every** wall that does so, let \(H\) be the first height with \(y_j(H)=a\). That wall has actual extremum heights \(A,B\) satisfying
\[
     0<A<B<H<a,\qquad x_j(A)=a,\qquad x_j(B)=b.
\]
Here \(A,B\) denote crossings on the forward route. If the other wall stays at ordinate above \(a\), the forward maximum still has to be crossed there, with no such contact deadline.

Indeed the [odd-ordinate construction](odd-ordinate-continuation.md) gives the incoming branch at \(a\) and \(\min_{j,h}y_j(h)\le a\). Since \(E_j>a\) and \(x_j(H)=a-2H<a\), there already exists a compact prefix ending strictly before \(H\) that reaches \(x_j<a\) with all ordinates above \(a\). On the normalized real route, ordinary points, odd crossings and reversals of previous edges cannot take that prefix to the left of \(a\) until it has crossed both forward even edges. The [second-crossing proof](double-critical-obstruction.md#conditional-extension-to-the-first-even-obstruction-after-odd-crossings) gives the same forward edge at \(b\) for either wall, using the common field germ on each incoming interval. Its two crossings occur in that order on the prefix. Finally \(a=H+F_j(H)>H\). If several local extrema have the same values, the test only asks for the existence of appropriate ordered crossings. Picking an arbitrary common local maximum can give a false exclusion.

There is also a quantitative cost. The mean value theorem between \(B\) and \(H\) gives a point \(\xi\) where
\[
   -F_j'(\xi)=\frac{b+B+H-a}{H-B}
      >\frac{b+B}{a-B}>\frac ba .
\]
The difference after cross multiplication in the first strict inequality is \((a-H)(b-a+2B)>0\). Thus an independently known bound \(F'_j\ge-M\) on that interval requires \(b+(M+1)B<Ma\). This test needs no numerical field differentiation. The [compact-prefix lemma](../InverseScattering/FutureMeridianFloor.lean) and the [mean-value and derivative bounds](../InverseScattering/FoldChronology.lean) are machine checked. The normalized-route argument is on paper.

## Nested algebraic walls with common extrema at different heights

There exist strictly nested, strictly star-shaped pairs sharing exactly one positive local-minimum value \(a\) and exactly one positive local-maximum value \(b>a\), with both extrema attained at **different heights** on the two walls. They satisfy \(\min y_j\le a<E_i\), yet have distinct axial far fields for every \(k>0\).

Use the [exactly isolated base profile](late-maximum-profile.md) for the inner wall and set \(P(t)=(1+t)J(t)^2\), so that \(F(h)=\sqrt{P(h^2)}\). Let \(A,B\) be the first minimum height and last maximum height. Their abscissas are \(a\in(0.910,0.911)\), \(b\in(1.985,1.986)\). There are six simple critical points with pairwise distinct values. We have \(y(1/2)<0.724<a<E_i\) and \(B>7/10>1/2\). In fact \(x=b\) is attained only at \(B\). Thus this inner wall alone misses the chronological deadline for these two values.

The following formulas specify outer walls. They work for a fixed sufficiently large positive integer \(C\) and all sufficiently small positive rational \(\epsilon\). For \(l=A,B\), write \(v_A=a,v_B=b\), \(q_l=l+\epsilon\), \(T_l=q_l^2\). Put
\[
    S(t)=(1+t^2)^3,\qquad L_\epsilon(t)=(t-T_A)^2(t-T_B)^2 .
\]
Define the cubic Hermite interpolant \(H_\epsilon\) by its values and first derivatives at the two distinct nodes:
\[
\begin{aligned}
    d_l&=(q_l+v_l)^2-P(T_l),\\
    H_\epsilon(T_l)&=S(T_l)d_l,\\
    H_\epsilon'(T_l)&=S'(T_l)d_l+S(T_l)\left((q_l+v_l)/q_l-P'(T_l)\right).
\end{aligned}
\]
Take
\[
 P_\epsilon=P+\frac{H_\epsilon+C\epsilon L_\epsilon}{S},\qquad
 F_\epsilon(h)=\sqrt{P_\epsilon(h^2)}.
\]
At \(q_l\) the radius is \(q_l+v_l\), and its derivative is exactly 1. Hence both prescribed critical values persist at the shifted heights. At \(\epsilon=0\) the interpolation data vanish since \(F'(l)=1\). The coefficients of \(H_\epsilon\) are analytic near zero: the nodes remain distinct and positive. In particular \(H_0=0\). All constants in this description are real algebraic for rational \(\epsilon\).

**Nesting and the two poles.** Choose \(\eta>0\) small enough that \(P'>0\) on \([-1-\eta,0]\), using the verified inequality on \([-1,0]\) and continuity. On this interval and at the squared heights of the other four critical points, \(L_0>0\). By compactness choose the same \(C\) so that \(\dot H_0+C L_0>0\) on this whole set, where the dot denotes the parameter derivative. Then \(P_\epsilon>P\) on the physical interval for every sufficiently small positive \(\epsilon\), uniformly by continuity of the first parameter derivative. The derivative \(P_\epsilon'\) stays positive there. Since \(P(-1-\eta)<0=P(-1)\), there is a unique simple real zero \(t_\epsilon\in(-1-\eta,-1)\) there. Use the solid with sections \(\rho^2<P_\epsilon(-z^2)\) for \(|z|<\sqrt{-t_\epsilon}\). Both poles of the closed inner solid lie strictly inside this outer solid, as does every intervening disk. Its regular poles, strict radial decrease with \(|z|\), and smooth equator give a strictly star-shaped surface with connected exterior. On \(t\ge0\), the unperturbed \(P\) is bounded below by \((1+t)/25\), and the rational perturbation tends uniformly to zero with \(\epsilon\). This gives the complete positive imaginary radius claimed above.

**Exhaustion of common critical values.** On any fixed compact height interval the profiles are \(C^2\)-close. Each simple critical point has exactly one nearby continuation of the same type, by the implicit function theorem and local strict monotonicity of the derivative. Away from their neighborhoods \(x'\) is bounded away from zero on the compact set. At infinity the rational correction to \(P(t)\) is \(O(\epsilon t^{-2})\) with derivative \(O(\epsilon t^{-3})\). The base has \(P(t)=t+1+O(t^{-1})\), with differentiated error \(O(t^{-2})\). Consequently \(x_\epsilon'(h)=-1/(2h^2)+O(h^{-4})\) uniformly for small \(\epsilon\), giving a common tail free of critical points. This accounts for all six. At each of the four unconstrained critical heights \(h\), writing \(t=h^2\), the critical value has initial parameter derivative
\[
    \frac{\dot H_0(t)+C L_0(t)}{2\sqrt{P(t)}\,S(t)}>0.
\]
The height-motion contribution vanishes because \(x'(h)=0\). All four values therefore separate from their old values for small positive \(\epsilon\), and cannot meet any other original value by the strict separation of the original six. The only shared minimum and maximum are now the prescribed \(a,b\). Their order on the inner wall rules out matching for the entire family independently of wavenumber and shell multiplicity.

The base brackets are exact rational certificates. The smallness range for the shifted outer family is supplied by continuity and the uniform tail estimate; a numerical upper endpoint for that range has not been computed.
