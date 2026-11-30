# A signed current on the incoming fold edge

Take one axial traveling-wave datum in the coaxial, equatorially symmetric sound-soft setting. Suppose its first positive even obstruction \(x=a>0\) has the incoming symmetric normalized square used for the [joint fold-height trace](fold-height-fiber.md). This square consists of the ordered real interval from \(a\) to a high exterior value \(Y\), with signed odd charts above \(a\) and the incoming half of the even chart at \(a\), in both coordinates. Write \(s,t\) for local coordinates on these axes and \(X(s),X(t)\) for their characteristic abscissas. A physical first-hit wall arc must be reached from its actual outermost equatorial point on this determination. Its endpoint is \((x,y)=(a,b)\), \(b=a+2h_b>a\). Take \(Y\) above the full finite arc.

Choose the complex gauged total field \(W\) for either standing incidence \(\cos(kz)\) or \(\sin(kz)\), obtained from the reflection of the same traveling datum. On the real normalized square write \(W=U+iV\) with \(U,V\) real. Put \(K(y)=W(a,y)\), using the attained incoming fold edge. Then every possible first-hit height satisfies
\[
             \mathcal A(b):=\int_{a}^{b}\operatorname{Im}(\overline K\,dK)=0.
\]
The integral is taken in increasing order along the normalized ordinate atlas. In particular it uses the regular root coordinate at a ramified level. Dividing by two gives the signed area of the complex edge trace up to \(b\), closed from \(K(b)=0\) back to \(K(a)\) by a straight segment. That segment contributes zero. For the odd standing wave \(K(a)=0\) also.

## Reality, parity and closure

On the real normalized square, \(U,V\) are real analytic and satisfy the same real mixed equation
\[
 U_{st}=\widetilde Q(s,t)U,\qquad V_{st}=\widetilde Q(s,t)V,\qquad
 \widetilde Q(s,t)=X'(s)X'(t)Q(X(s),X(t)).
\]
Both have the same reflection parity \(\tau\), where \(\tau=1\) for cosine and \(\tau=-1\) for sine. Indeed equatorial reflection interchanges \(x,y\), and a symmetric incoming atlas product preserves the identity \(W(t,s)=\tau W(s,t)\). Taking real and imaginary parts on the real slice preserves both that parity and the equation. [Symmetric incoming atlas construction](fold-height-fiber.md#one-vertical-trace-and-a-finite-height-set)

The two real functions so obtained need to be related to the real and imaginary parts of the **physical** standing field. Physical conjugation in the complexified \((\rho,z)\) coordinates sends the holomorphic field to \(W^\#(x,y)=\overline{W(\bar y,\bar x)}\). In the incoming symmetric charts this equals \(\tau\overline{W(\bar x,\bar y)}\), with the same conjugation in real root coordinates. Thus on the real normalized atlas the analytic continuations of the physical quadratures are \((U,V)\) in the even sector and \((iV,-iU)\) in the odd sector. The latter pair can be multiplied by a common nonzero factor and rotated by a fixed real change of basis to recover \((U,V)\). In particular no exterior independence assumption is lost by taking real and imaginary parts on this slice. [Physical standing-phase independence](mixed-parity-jet-rank.md#the-first-axial-derivative-cannot-interchange-the-scattered-parities)

Define the real one-form
\[
 \omega=A\,ds+B\,dt,\qquad A=UV_s-VU_s,\qquad B=VU_t-UV_t .
\]
The common mixed equation gives \(A_t=U_tV_s-V_tU_s=B_s\). The one-form agrees under coordinate changes, since its two terms are the horizontal and the negative vertical parts of \(U\,dV-V\,dU\). In particular this calculation holds in each root chart and its overlaps. The real square is topologically a closed rectangle, because the normalized coordinates project in one real order on each incoming axis. Thus \(\omega\) has a single-valued real potential, obtained by path integration on its simply connected interior and continued to the edges by their regular charts. This uses the real square only.

On the diagonal the form pulls back to zero. For the even wave, \(U_s=U_t\) and \(V_s=V_t\) there, hence \(A+B=0\). For the odd wave both field values already vanish there. The potential is therefore constant on the full diagonal, including the corner \((a,a)\). It is also constant on the lifted physical wall arc from the diagonal to \((a,b)\), where \(U=V=0\). To see that this is the wall of the same field, use its accessible compact prefix through its first hit of \(x=a\). It stays in \(x\ge a\) and its ordinate is bounded strictly above \(a\), since \(y_w=x+2h\) and the hit occurs at \(h_b>0\). Continuation in the common high strip identifies its physical lift with the incoming square on the branch actually followed. Equality descends on each vertical atlas interval to the actual zero wall. The arc starts at the real equator, which lies on the diagonal, so its constant agrees with the diagonal value. Integrating the form up the fold edge now gives zero. On that edge \(B\,dt=-\operatorname{Im}(\overline K\,dK)\), proving the signed-area test.

## Sign and multiplicity tests

For either actual nonzero standing incidence the edge current cannot vanish identically. If \(\operatorname{Im}(\overline K K_t)\equiv0\), take an interval where \(K\ne0\). There \(K_t/K\) is real, so the phase is constant. Analytic continuation along the ordered atlas then places \(K\) in one fixed real line throughout. A real combination of \(U,V\) consequently vanishes on \(x=a\). It has the same parity, so it vanishes on \(y=a\) as well. Uniqueness for the characteristic rectangle with these two zero edge data forces that combination to vanish on the full square, including the principal overlap. Analytic continuation back to the real exterior contradicts physical standing-phase independence. In particular the area primitive is nonconstant. This argument uses both reached incoming lower edges of the symmetric square, including the normalized corner.

It follows that a candidate height requires the current to take both signs between \(a\) and \(b\). If there are two distinct candidate heights, it must likewise take both signs between them. More precisely, every such interval has zero current integral, and a nonzero real analytic current on the connected atlas cannot vanish identically on an open subinterval. A single-signed interval therefore excludes those endpoint combinations. Each of the even and odd standing waves gives its own necessary test.

In a normalized coordinate \(t\) about a candidate \(b\), write \(K(t)=(t-t_b)^m L(t)\) with \(m\ge1\) and \(L(t_b)\ne0\). The term from differentiating the real factor has zero imaginary part, so
\[
 \operatorname{Im}(\overline K K_t)
   =(t-t_b)^{2m}\operatorname{Im}(\overline L L_t).
\]
Consequently \(\mathcal A\) vanishes to order at least \(2m+1\) at \(b\). On a compact normalized interval covering the physical candidate heights, the sum of their \(2m+1\) is bounded by the sum of the multiplicities of the real zeros of \(\mathcal A\). This latter sum is finite by analyticity and nonidentity. Such a compact interval is supplied by the high-\(y\) incident dominance for the complex traveling pair. This refines the simultaneous field-zero condition with an integral constraint involving the edge phase.

The conclusion uses a positive incoming fold with the specified symmetric square, the same parity for the two real fields, and a wall arc actually reaching that square on its incoming determination. Opposite parities need not give a constant diagonal potential. An unestablished sheet, a characteristic pole at the square's lower corner, or a wall arc outside the reached product would need a separate argument. The area condition does not force a sign for this current or exclude every pair of heights.

The [Lean current identities](../InverseScattering/FoldEdgeCurrent.lean) prove closure for actual mixed derivatives, rectangular circulation by integration, the single-signed integral test, and the phase-ratio derivative. Transport to the physical wall and comparison with the diagonal use the incoming square constructed above.
