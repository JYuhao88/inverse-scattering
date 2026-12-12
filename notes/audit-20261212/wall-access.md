# 从无界非零分支到物理壁

[Danus 44c0176e56f5fafb](../../experiments/danus/signed-runs/round1-wall-access/44c0176e56f5fafb.md) · [审稿](../../experiments/danus/signed-runs/round1-wall-access/verification.json) · [Lean 物理可达性](../../InverseScattering/WallAccess.lean) · [进一步的加权电导](conductance.md)

在[审计的原量词](README.md)下固定参考体 \(D\)、物理场 \(u\) 和同数据体 \(C\)。记 \(X=X_D\)，非零集合 \(N=\{x\in X:u(x)\ne0\}\) 的无界分支为 \(\Omega\)，有界分支为 \(N_i\)。前者唯一，后者有限，见 d8352ab801b2abc0。令 \(G_C\) 为两物体无界公共外域。其在 \(X\) 内的边界上 \(u=0\)，因为它落在比较壁上，且两物理场在 \(G_C\) 上相同。每个非零分支或含于 \(G_C\)，或与它不交。因此 \(\Omega\subset G_C\)，交换两物体可知 **\(\Omega,u|_\Omega\) 对整个同数据族相同**。

## 1　局部计数

称 \(W\) 为探查区域，若它是 \(X\) 的连通开子集，包含整个远区，且 \(\partial D\subset\overline W\)。令 \(I(W)=\{i:N_i\cap W\ne\varnothing\}\)。对所有 \(C\nsubseteq D\)，向量
\[
   (1_{N_i\cap G_C=\varnothing})_{i\in I(W)}
\]
线性无关。因而这些比较体至多有 \(\min_W|I(W)|\) 个。若 \(D\) 是同数据族的包含极小元，全族个数再加一即可。这个界按需要访问的分支数计，比按全部分支的子集计数更细。

任取这类比较体中非空有限一组。由严格嵌套或可达横交二分，每个内部都含 \(\partial D\) 的非空开片，故均与 \(W\) 相交。两两可达接触只在有限条光滑闭曲线上。在 \(W\) 中取从远处到组内任一实体内部的路径，避开全部这些曲线。具体地，取相交开球链及避开曲线的中间点，在每个球中经第三点用两条线段相连。对固定端点 \(a\)，坏的第三点包含于 \(a+s(z-a)\) 的像，\(z\) 在曲线上且 \(s\ge1\)。可数个紧参数片的 Lipschitz 像三维体积为零。

路径第一次碰到这组闭实体时恰好碰到一个 \(C_0\)，否则此前的路径见证了两者可达接触。取该点在 \(W\) 内的小球避开其他闭实体。对每个其他 \(C\)，球与路径前段相交且整个球属于 \(G_C\)。球内与 \(C_0\) 相交的开集含 \(u\ne0\) 的点，由此得到一行在本组中只在 \(C_0\) 上取一。逐个剥离，任何线性关系的系数均为零。此论证依赖几何二分与可达相切刚性，未把封闭共外腔中的场强行认同。

## 2　可达性的壁面压力判据

向实体内零延拓 \(\sigma=|u|^2\)，得全空间 \(C^1\) 函数。令 \(B_R\) 包含实体且其外 \(|u|\ge1/2\)，\(E_t=\{x\in X:\operatorname{dist}(x,\partial D)<t\}\)，\(b_t=3t^{-3}\sigma 1_{E_t}\)。对足够小的 \(t>0\)，
\[
 H(t)=\inf_{\Phi\in C_c^\infty(\mathbb R^3;\mathbb R^3)}
 \int_{B_R}(b_t+\operatorname{div}(\sigma\Phi))_+
 =\int_{E_t\setminus\Omega} b_t .
\]
在每个有界分支上以 \(\chi(\sigma/\epsilon)\) 截断，\(\chi=0\) 于 \([0,1]\)，在 \([2,\infty)\) 等于一。导数误差由 \(0<\sigma<2\epsilon\) 上的常数倍 \(|\nabla\sigma||\Phi|\) 积分控制，趋于零。故散度在每个分支上积分为零，给出下界。反向在 \(E_t\cap\Omega\) 取光滑紧支的 \(0\le\psi\le b_t\) 逼近其质量，在球外 \(\Omega\) 取等质量紧支正光滑凸起函数 \(\eta\)。在连通开集 \(\Omega\) 内紧支求解 \(\operatorname{div}Y=\eta-\psi\)。可用有限个相交长方体覆盖支撑，沿重叠图生成树传递质量，使每个盒内源积分为零。每盒逐坐标减去边际积分乘单位光滑凸起函数再取原函数，最后一维靠总积分为零收尾。取 \(\Phi=Y/\sigma\) 并零延拓即可。这里必须允许测试穿过人工外球。

记 \(q=\partial_\nu u\)。法向坐标中 \(u(y+s\nu)=s q(y)+O(s^2)\)，体积雅可比为 \(1+O(s)\)。每个 \(q\ne0\) 点外侧都有同属一个分支的薄领，该分支为 \(\Omega\) 当且仅当该点在 \(\overline\Omega\) 中。在 \(q=0\) 点权重极限为零。以 \(s=tr\) 代入并用控制收敛，得到
\[
 H(0+)=\int_{\partial D\setminus\overline\Omega}|q|^2\,dS .
\]
零 Dirichlet 与零 Neumann 数据不能同时在开片上成立，否则局部零延拓、唯一延拓与远区非零矛盾。因此
\[
 H(0+)=0\iff\partial D\subset\overline\Omega\iff\min_W|I(W)|=0.
\]
最后一步用非零点稠密和 \(W=\Omega\)。对任一 \(C\nsubseteq D\)，有 \(H(0+)\ge\int_{\partial D\cap C}|q|^2>0\)。若 \(\overline D\subset C\)，更有整个薄领与 \(\Omega\) 正距离分离，故某个 \(t>0\) 满足 \(H(t)=\int b_t\)。

反过来，若某个小 \(t\) 取上述饱和值，\(\partial D\) 到 \(\Omega\) 的距离为正。令 \(F=\overline D\cup\bigcup_i\overline{N_i}\)，则 \(\overline D\subset\operatorname{int}F\)。若再有 \(\nabla u\ne0\) 在 \(\partial F\) 上处处成立，取一个非临界实相位为坐标，局部零面两侧一侧在 \(F\) 内、一侧在外，故 \(F\) 光滑。由 6a870807afdd4259 取含 \(\overline D\) 的分量内部，得到严格外包的同数据体。这里去掉了原壁 \(q\) 处处非零的要求，仍保留新前沿的正则性。没有实际单波饱和例子。

## 3　证据边界

Lean 在真实远场相同的输入下，证明无界无零连通集的闭包与比较体内部不交、落入比较体的参考非零点必在有界分支、可达壁排除相交比较体伸出、双侧可达且实体有交时相等。最后一条的交集假设仍在 Lean 签名中。上面的几何二分、局部计数和压力变分公式为书面证明，分别有 Danus 来源或本轮模型复核。任何一个参考的壁面可达都仍允许更小的同数据实现。对全部物理实验的普遍可达性是充分条件，尚未证成，也未证明其为唯一性的必要条件。
