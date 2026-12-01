---
fact_id: 2d4fc7ecd322baec
problem_id: single-wave-uniqueness
author: high2
predecessors: [e377db8f0205219e, c595d892f496fc9c]
glossary_introduces:
  J_m: Integer-order Bessel function defined by its displayed power series
  L: Common axis of rotation of the two domains
  Q: Nonempty bounded rotation-invariant variational discrepancy open set supplied by the cited reduction
  R_phi: Rotation by phi about the common axis, represented as the z-axis
  delta: Positive magnitude of the component of d perpendicular to the common axis
  p_m: Azimuthal order-m projection of the incident plane wave
  phi_0: Azimuthal angle of the transverse component of d
  r_*: Positive radius at which the incident Bessel coefficient is nonzero
  s_m: Azimuthal order-m projection of the outgoing scattered field
  u_m: Azimuthal order-m projection of one physical total field on its whole connected exterior
external_refs: [{"key": "BL20Axisym", "authors": ["Carlos Borges", "Jun Lai"], "title": "Inverse scattering reconstruction of a three dimensional sound-soft axis-symmetric impenetrable object", "arxiv": "2005.01541", "year": 2020, "cited_for": "Theorem 1 (arXiv version), same-axis uniqueness for off-axis plane incidence; the azimuthal proof is reproduced with verified filled-union and weak-shell reductions."}]
---

## statement
Fix k>0 and d in S^2. Let D_1,D_2 be bounded connected C-infinity sound-soft domains in R^3 with connected exteriors, and assume both domains are invariant under every rotation about the same line L. If d is not parallel to L and their full complex far fields for the incident plane wave exp(ik d·x) are identical, then D_1=D_2. This includes proper containment with boundary contact and mutually noncontained configurations. The obstruction is explicit: a hypothetical distinct matching pair gives a nonempty bounded rotation-invariant open discrepancy set Q and one physical field u such that u|Q lies in H^1_0(Q) and solves Helmholtz. If R bounds the distance to L on Q, every azimuthal Fourier projection of u of integer order m with |m|>kR must vanish on Q and hence on the whole connected exterior of its obstacle. For an oblique incident plane wave this is impossible because its m-th incident projection has nonzero constant modulus along a suitable line parallel to L, while the projected scattered field decays there. No assertion is made for incidence parallel to L or for a pair lacking a common rotation axis.

## proof
This is a precise application of the azimuthal-mode mechanism in Borges and Lai, Inverse scattering reconstruction of a three dimensional sound-soft axis-symmetric impenetrable object, arXiv:2005.01541, Theorem 1 in the arXiv version (Theorem 3.1 in the journal version). Its statement is that two axisymmetric sound-soft scatterers with the same axis and equal measured scattered fields on an enclosing observation surface for one direction not parallel to that axis must coincide. We prove the result directly below from the verified discrepancy reductions. In particular we use equality only on the unbounded common exterior, rather than assuming equality in hidden bounded components.

Choose rigid Cartesian coordinates in which L is the z-axis. Translating the origin multiplies the incident field by a fixed nonzero constant, which can be divided out, so write the incidence as exp(ik d·x) with d=(delta cos(phi_0),delta sin(phi_0),d_z), delta>0 and delta^2+d_z^2=1. Let R_phi denote axial rotation and X_j=R^3\overline{D_j}. Each X_j is connected and rotation invariant. Write u_j=exp(ik d·x)+s_j for its physical total field, with s_j outgoing and uniformly O(1/|x|) at infinity.

Suppose equal far fields but D_1!=D_2. We first obtain a bounded invariant variational discrepancy domain without any unjustified continuation.

If one domain is properly contained in the other, label them D_i subset D_o. Fact e377db8f0205219e gives the nonempty bounded open set Q=D_o\overline{D_i} and u=u_i with u|Q in H^1_0(Q) solving (Delta+k^2)u=0 there. The predecessor explicitly allows boundary contact and does not require Q to be Lipschitz. Rotation invariance of both domains gives rotation invariance of Q.

If neither domain contains the other, let G be the unbounded component of X_1 intersection X_2, K=R^3\G and Q=(interior K)\overline{D_1}. Fact c595d892f496fc9c gives that Q is nonempty, bounded, a finite union of Lipschitz domains and that u=u_1 has restriction in H^1_0(Q) solving Helmholtz. Every axial rotation maps X_1 intersection X_2 to itself and preserves its unique unbounded component. Hence G,K,Q are rotation invariant. This is the only common-exterior equality used in obtaining the discrepancy eigenfunction; no bounded component is identified with G.

In either case there is thus an index j with connected rotation-invariant exterior X=X_j, a physical field u on X, and a nonempty bounded rotation-invariant open Q subset X, satisfying the stated variational eigenfunction property. Choose any R>0 with r=sqrt(x^2+y^2)<=R on Q.

For an integer m define on X
u_m(x)=(2pi)^{-1} integral_0^{2pi} e^{-im phi} u(R_phi x) dphi.
Rotations of points of X remain in X, so this defines a smooth Helmholtz field on the entire connected exterior X. Rotations preserve Q, its H^1_0 space and the Dirichlet weak equation. To justify the space assertion even for nonsmooth Q, rotate compact smooth approximants to u|Q and average: rotation is an isometry of H^1(Q), and a compact subset's rotation orbit is compact in Q. Riemann sums and H^1 convergence show u_m|Q is in H^1_0(Q). The same averaging of the weak equation shows it solves Helmholtz there.

By definition u_m(R_theta x)=e^{im theta}u_m(x). Differentiating at theta=0 gives
(-y partial_x+x partial_y)u_m=im u_m.
Consequently, almost everywhere on Q,
m^2 |u_m|^2 <= r^2 |grad u_m|^2 <= R^2 |grad u_m|^2.
This formula is valid also across the axis since it is a Cartesian identity; no division by r or singular coordinate estimate is required. Test the variational Helmholtz equation with the complex conjugate of u_m, justified by H^1_0 density, to obtain
integral_Q |grad u_m|^2=k^2 integral_Q |u_m|^2.
Combining the two formulas gives
(m^2/R^2-k^2) integral_Q |u_m|^2 <=0.
Thus u_m=0 on Q whenever |m|>kR. Analyticity of the Helmholtz solution u_m on the connected X now implies u_m=0 everywhere on X.

It remains to contradict this for one positive integer m>kR using the precise incident field, not an arbitrary chamber eigenfunction. The m-th projection p_m of p=exp(ik d·x) is
p_m(r,theta,z)=i^m exp(-im phi_0) exp(im theta) J_m(k delta r) exp(ik d_z z).
This identity follows by expanding the transverse exponential in its power series and integrating each angular Fourier coefficient. Here
J_m(t)=sum_{n>=0} (-1)^n (t/2)^{2n+m}/[n!(n+m)!],
so for delta>0 it is not identically zero as a function of r. Choose r_*>0 small enough that J_m(k delta r_*)!=0, and fix theta. Along (r_*,theta,z) as z tends to +infinity, the modulus of p_m is the fixed positive number |J_m(k delta r_*)|.

On the other hand s_m, the corresponding projection of the outgoing scattered field s, obeys
|s_m(r_*,theta,z)| <= sup_phi |s(R_phi(r_*,theta,z))|=O(1/|z|).
All these rotated points have the same distance sqrt(r_*^2+z^2) from the origin and are outside a containing ball for large z, so the uniform outgoing decay applies. Since u_m=p_m+s_m was proved identically zero on X, this constant positive incident modulus would have to tend to zero. This contradiction excludes every distinct matching pair and proves D_1=D_2.

The condition delta>0 is essential to this proof: for incidence parallel to L every nonzero azimuthal incident mode vanishes already, and no contradiction is obtained. The proof likewise requires rotation invariance of both obstacles to produce and project the discrepancy set. It does not provide an extension to arbitrary crossing systems.
