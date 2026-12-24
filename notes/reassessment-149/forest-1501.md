# 第 1501 轮　用非零区的有限树代替整张零线图

[反号推广](signedcut-1501.md) · [切割主稿](cutpairs-1501.md) · [送审命题](../../experiments/danus/signed-runs/round1501-forest/proposal.json) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

这是切割的替代推导。可绕过真壁高阶压力零点分类、轴点高维强唯一延拓和全零图有限性。角点仍需局部首项。

## 一　拓扑计数

Let W be a compact connected smooth surface with nonempty boundary, E a real line bundle on W and u a continuous section. Mark P≥1 distinct boundary points where u is nonzero. Consider the N connected components of the relatively open set {u≠0} which contain at least one mark, allowing other components not counted by N. Partition each boundary circle carrying marks into consecutive closed intervals between marks in cyclic order (for a single mark, the one interval traverses the full circle). Let s count intervals whose endpoint values have opposite signs in a continuous trivialization pulled back to the parameter interval. Then 2N ≥ 2χ(W)+s. No finiteness of the zero graph or orientability of E is required.

Within each counted nonzero component draw an embedded finite tree joining all its marks. For a singleton one can use the marked vertex alone. Otherwise arrange that the tree touches the boundary only at those marks, each a leaf, and has no unmarked leaves. Indeed the component is relatively open and path connected, paths can be pushed slightly inside it off the boundary except at specified ends by boundary charts, and a finite collection of paths can be taken piecewise smooth in general position with short separate terminal segments. Subdivide at their finitely many intersections, pass to a spanning tree and prune unmarked leaves. Trees for different components are disjoint. Include the full boundary in the resulting embedded graph. Its Euler characteristic is N−P by additivity, also for singleton trees. Cut along it and call the compact surfaces with boundary thereby obtained faces. The Euler formula by triangulation is χ(W)=N−P+Σ χ(face). A face has Euler characteristic at most one, and contributes positively only for a disk.


Each disk uses at least one marked interval. Otherwise its single boundary must either run on an unmarked boundary circle alone or walk entirely in the interior forest. In the former case it fills W by connectedness since it has no cut edges, contrary to P≥1. In the latter case tracing the boundary of a face through each internal tree vertex exits by another edge, since every such vertex has degree at least two, and meeting a tree leaf on the boundary leads to a boundary interval. A nonempty closed walk without immediate reversals in a finite tree is impossible. Each marked interval occurs just once among face boundaries. A disk using just one interval cannot use a sign-changing one. Pull the bundle and section back under the natural map of the closed disk to W. The bundle is trivial on that disk, and the remainder of that boundary walk is entirely on a nonvanishing tree (or a single vertex), so the endpoints have equal signs also in any trivialization along the interval. Thus if d disks occur and d₁ use a single interval, 2d−d₁≤P and d₁≤P−s. Consequently χ(W)≤N−P+d≤N−s/2, as claimed.

## 二　对切开子午面的应用

在[主稿](cutpairs-1501.md)的每块 W 中，沿各交角切掉很小的不交角帽，得到同胚曲面。对某一固定大阶，角点的非零调和首项给出在每个新弧上按序 \(L_i+1\) 个符号交替的非零标记，故贡献至少 \(L_i\)。人工弧 C 每段按同阶变号根分开的各段选一点，贡献至少 t。所说符号仅需沿该弧读取。

此处必须保留 N 的上界。对固定 m 由角首项和简单角根，每个充分小角帽中零线为有限条角图，逐半径有同数的开扇区，且每片在新弧上接一条连通开弧。通过角帽的路径可沿同一扇区径向推向新弧，用各扇区到外弧的连续收缩。顶点零，不在路径上。因此非零分量不会因去帽增加。原块上的最大值原理给分量数至多 \(a+t\)，切线每份均连接到人工弧非零段。故
\[
                 2\chi(W)+L+t\le 2N\le2(a+t) .
\]
按两类分别取较强式，再对块求和，与主稿一致。没有标记的轴、真壁、未选取的零集无需任何分层或有限性。
