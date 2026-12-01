# One incident plane wave for a three-dimensional sound-soft obstacle

固定一个正波数和一个平面波入射方向，判断所有观测方向上的复远场能否唯一确定任意有界光滑、外域连通的三维声软障碍物。完成条件是给出覆盖整个类别的唯一性证明，或构造两个不同的合格障碍物并严格证明它们在同一束波下的复远场完全相等。持续推进直到问题得到判定。

Fix \(k>0\) and \(d\in S^2\). Let \(D\subset\mathbb R^3\) be a bounded smooth domain with connected exterior. Its physical total field \(u_D=e^{ik d\cdot x}+u_D^s\) solves \((\Delta+k^2)u_D=0\) outside \(\overline D\), vanishes on \(\partial D\), and has an outgoing scattered part. Write \(a_D(\omega;d,k)\) for the complex coefficient of \(e^{ikr}/r\) in \(u_D^s(r\omega)\).

Prove that for every such \(k,d,D_1,D_2\), equality of \(a_{D_1}(\omega;d,k)\) and \(a_{D_2}(\omega;d,k)\) for every \(\omega\in S^2\) implies \(D_1=D_2\), or give a rigorous counterexample with distinct admissible domains and exactly equal far fields for the same \(k,d\).

## Initial search directions

* For containment, investigate whether the physical field of the inner obstacle can vanish on an entire enclosing wall. Include the possibility of touching boundaries.
* For mutually noncontained obstacles, start on the unbounded common exterior. Account for which wall patches the physical equality reaches and for disjoint or intersecting configurations.
* Pursue exact counterexamples or a different proof strategy independently. A candidate inferred from numerical data needs an argument establishing equality in every direction.

The main agent can change this decomposition as evidence accumulates. Track each dependency with its hypotheses and evidence from a published theorem, a Lean check, a rigorous numerical enclosure, or a written derivation. A project milestone is a new justified implication that settles a previously unresolved case or removes an assumption. Completion requires a proof or counterexample with the quantifiers above.

## Current targets after the first reductions

For a distinct pair, settle strict containment or mutually noncontained crossing. In the former case establish a test that excludes the actual physical Neumann trace from the full shell eigentrace space, or realize membership for a concrete pair. In the latter case an accessible closed system of transverse intersection curves must separate both walls. Investigate whether the two physical exterior fields can realize the resulting zero Neumann data, constant rational angles and discrepancy-chamber resonances simultaneously. An exact construction in either case decides the problem.

The restricted analytic reference tests distinguish two different geometries. A polynomial change in confocal height admits a written full reference proof awaiting wider review. For the original affine-radial change with semiaxes \(3,2,1\) and \(k=5\), excluding an arbitrary nonsymmetric competitor inside a fixed compact core is still an open target. Test the signed continuation step or find a physical trace obstruction which does not require it. The running native project may revise its division of work as evidence arrives.
