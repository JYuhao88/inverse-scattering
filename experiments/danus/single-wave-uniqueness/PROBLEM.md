# One incident plane wave for a three-dimensional sound-soft obstacle

固定一个波数和一个入射方向，用所有观测方向上的复远场唯一确定三维声软障碍物。持续迭代，直到完全解决。

Fix \(k>0\) and \(d\in S^2\). Let \(D\subset\mathbb R^3\) be a bounded smooth domain with connected exterior. Its physical total field \(u_D=e^{ik d\cdot x}+u_D^s\) solves \((\Delta+k^2)u_D=0\) outside \(\overline D\), vanishes on \(\partial D\), and has an outgoing scattered part. Write \(a_D(\omega;d,k)\) for the complex coefficient of \(e^{ikr}/r\) in \(u_D^s(r\omega)\).

Prove that for every such \(k,d,D_1,D_2\), equality of \(a_{D_1}(\omega;d,k)\) and \(a_{D_2}(\omega;d,k)\) for every \(\omega\in S^2\) implies \(D_1=D_2\), or give a rigorous counterexample with distinct admissible domains and exactly equal far fields for the same \(k,d\).

## Initial search directions

* For containment, investigate whether the physical field of the inner obstacle can vanish on an entire enclosing wall. Include the possibility of touching boundaries.
* For mutually noncontained obstacles, start on the unbounded common exterior. Account for which wall patches the physical equality reaches and for disjoint or intersecting configurations.
* Pursue exact counterexamples or a different proof strategy independently. A candidate inferred from numerical data needs an argument establishing equality in every direction.

The main agent can change this decomposition as evidence accumulates. Track each dependency with its hypotheses and evidence from a published theorem, a Lean check, a rigorous numerical enclosure, or a written derivation. A project milestone is a new justified implication that settles a previously unresolved case or removes an assumption. Completion requires a proof or counterexample with the quantifiers above.
