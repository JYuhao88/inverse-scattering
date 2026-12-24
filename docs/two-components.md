# One common reflector and two components

[中文说明](#两分量构造) · [Problem](../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [Manuscripts](papers.md) · [Research status](../CURRENT_STATE.md)

**Status.** These are AI-assisted proof drafts with internal cross-checks. They await independent mathematical review. The connected-obstacle question remains open.

For any prescribed $k>0$ and real unit direction $d$, the construction in [round 1006](../notes/reassessment-149/screen-1006.md) proposes three coaxial solid tori $I,O,C$ with real analytic boundaries. The inner torus lies strictly inside the outer one, and the reflector $C$ has positive distance from $\overline O$. Under the same plane wave $e^{ikd\cdot x}$ the proposed identity is

$$
a_{I\cup C}(\omega;d,k)=a_{O\cup C}(\omega;d,k)
\quad\text{for every }\omega\in S^2.
$$

The common pattern is nonzero. Each obstacle has a connected exterior and **two material components**. The original problem requires a single material component.

## How to check the construction

| Step | Source | What to verify |
| --- | --- | --- |
| Local matching | [Meridian coordinates, §§2–4](../notes/reassessment-149/meridian-proposal.md) | The linearized map for the two central walls must be invertible on the stated spaces. This preliminary note permits an auxiliary incident field. |
| Multiple reflectors | [Round 1004](../notes/reassessment-149/focus-1004.md) | Remote circular sections control the local field. Section 6 gives the three-dimensional limit shared with the one-reflector argument. |
| One reflector | [Round 1006](../notes/reassessment-149/screen-1006.md) | The remote screen must control both the incident field and the waves returning from the central component. Check the passage from an open screen to a solid torus and the final exact zero trace at finite parameters. |
| Minimum number of components | [Round 1036](../notes/reassessment-149/gap-1036.md) | For a specified range of parameters the draft claims that no one-component realization has **this same pattern**. Changing the data leaves a different question. |
| Review | [Round 1068](../notes/reassessment-149/restart-1068.md) | Review the [screen estimates](../notes/reassessment-149/audit-focus-1068.md), [central matching and lift](../notes/reassessment-149/audit-meridian-1068.md) and [component count](../notes/reassessment-149/audit-gap-1068.md) separately. |

For a comparison with Wu and Yang's [preprint](https://arxiv.org/abs/2612.38266v1), see the [round 1508 reading notes](../notes/reassessment-149/decision-1508.md). Their construction uses strictly convex central components and a separate reflector. The source notes in this repository use solid tori. The publication date of this snapshot is independent of the dates of the working notes.

## 两分量构造

[第 1006 轮](../notes/reassessment-149/screen-1006.md)的候选证明固定一束平面波，以共同的远端实心环调节局部场，再求解中心两张壁的零迹条件。目标是在有限几何参数下得到完全相同的全方向复远场。每组外域连通，实体各有两个分量。

[第 1036 轮](../notes/reassessment-149/gap-1036.md)进一步讨论这份特定数据能否由单个连通实体实现。“至少两个分量”的主张限于稿中给定的构造和参数范围。[第 1068 轮](../notes/reassessment-149/restart-1068.md)记录了内部复算及共同依赖。整条论证仍待同行独立核查。一般连通问题见[未决问题](../OPEN_GAPS.md)。
