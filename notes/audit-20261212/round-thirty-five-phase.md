# 第三十五轮　单相壁点源至少额外占用一个实模态

[局部长度](round-thirty-three-length.md) · [公开点全阶排除](round-thirty-four-public.md) · [内壁简单复零点的可达残差](round-thirty-four-criterion.md) · [同号法向图](round-thirty-five-inner.md)

[Danus 事实 1d8c5a7eba2a7ee0](../../experiments/danus/signed-runs/round35-phase/1d8c5a7eba2a7ee0.md) · [核验 45837b2858a46583](../../experiments/danus/signed-runs/round35-phase/receipt.json)。这份独立 AI 回执核验了书面推导，未作 Lean 内核验证。

## 1　原几何与结论

固定两个不同的有界、非空、连通光滑三维声软体 \(D_i,D_j\)，各自外域 \(X_i,X_j\) 连通。假定同一束 \(e^{ik_0d_0\cdot x}\) 的完整复远场相同，其中 \(k_0>0\)，\(d_0\) 为实单位向量，总场在各自壁上为零，散射修正满足 Sommerfeld 条件。以 \(G\) 表示公共外域的无界连通分量，\(K=\mathbb R^3\setminus G\)。在任一侧 \(a=i,j\)，取
\[
 L_a\text{ 为 }\operatorname{int}K\setminus\overline{D_a}\text{ 的任一非空连通分量},
 \qquad
 m_a=\dim_{\mathbb C}\ker(-\Delta_{L_a}^{\rm Dir}-k_0^2)
\]
并用 \(H^1_0(L_a)\) 定义 Dirichlet 问题。某侧不存在这样的室时，不对该侧作断言。

选定壁 \(i\)，用 \(F=A_i-A_j\) 表示复远场差，归一因子取 \(e^{ikR}/R\)。在 \(d_0\) 周围用实角坐标 \(\theta\)，记原匹配处的微分为
\[
 J(\lambda,\eta)=4\pi(\lambda F_k+\eta\cdot F_\theta),
 \qquad J_{\rm ang}(\eta)=J(0,\eta),\qquad
                  \lambda\in\mathbb C,\quad\eta\in\mathbb C^2 .
\]
这里只把实参数微分作复线性延拓。实际调参时 \((\lambda,\eta)\) 仍为实数。

令 \(q_i(y;k,d)\) 为实体外法向上的物理总场法导。对于选定壁上的有限支复分布 \(a\) 定义
\[
 C_i(a)(\omega)=a_y\big(q_i(y;k_0,-\omega)\big),\qquad
 T_l(p)=\{C_i(a): \operatorname{supp}a\subset\{p\},\
                         \operatorname{ord}a\le l\}.
\]
\(a\) 是有限多个点上有限阶切向微分的组合。分布的实部和虚部分别指在实测试函数上的实部和虚部。允许只在任意非空开观测片上比较这些观测函数。

**定理。** 设 \(U\subset\mathbb C^2\) 是复维数 \(u\) 的子空间，满足对每个 \(\eta\in U\)，都有
\[
                    J_{\rm ang}(\eta)=C_i(a_\eta).
                    \tag{1}
\]
分布 \(a_\eta\) 唯一且关于 \(\eta\) 复线性。以 \(r\) 为这些分布的实部与虚部合在一起的实张成维数。对各侧每个非空室有
\[
                    \boxed{m_i\ge2+2u-r,\qquad m_j\ge2+2u.}
                    \tag{2}
\]
因此，若选定侧有一个室的重数为 2，任何非零角微分都不能产生一个实点分布的复倍数，包括零分布。若另一侧有一个室的重数至多为 3，任何非零角微分都不能产生选定壁上的有限支分布响应，不限阶数。

这里的模态占用来自原始未形变的物理场。定理并未假设有第二束实际匹配的平面波。

## 2　实点源的虚部为何能消去整处奇性

[单壁列独立性 8cccfa5928c0a8d2](../../experiments/danus/signed-runs/round34-sites/8cccfa5928c0a8d2.md)给出 \(C_i\) 的单射性；观测解析性允许从开片延至全球。因此 \(a_\eta\) 复线性，取 \(U\) 的基便知所有分布只使用固定有限个点和有界阶数。[公开点结论 71a47df86d883cb1](../../experiments/danus/signed-runs/round34-public/71a47df86d883cb1.md)说明这些点全部隐藏在 \(\operatorname{int}K\)。确实，匹配处的任一一阶微分都消去参数极大理想与远场理想之积，故属于该结论所用的观测空间。

以 \(G_i(x,y)\) 表示 \(-\Delta-k_0^2\) 的外域出射 Dirichlet Green 函数。由同一单壁结论，边界数据 \(a\) 产生的出射场为
\[
 P_a(x)=a_y\big(\partial_{\nu_y}G_i(x,y)\big),\qquad
                           P_a^\infty=\frac1{4\pi}C_i(a).
\]

若 \(a\) 为**实分布**，则 \(\Im P_a\) 直到整张壁都光滑，而且壁值为零。不能直接把有高阶奇性的 \(P_a\) 当作有限能量函数。取实光滑壁数据 \(a_n\) 近似 \(a\)，例如在各点用实磨光核及相应导数。其出射解 \(P_n\) 在 \(X_i\) 的每个紧子集上光滑收敛到 \(P_a\)，因为 Green 核在这些点对上远离对角。远场 \(A_n\) 则在球面上光滑收敛到 \(C_i(a)/(4\pi)\)，这是由固定壁的混合互易公式和壁、角混合导数光滑性得到的。

现在 \(\Im P_n\) 的壁值为零，入射球波的系数为 \(-\overline{A_n}/(2i)\)。取 Herglotz 密度
\[
                      g_n(\theta)=\frac{k_0}{4\pi}\,
                                      \overline{A_n(-\theta)} .
\]
相应 Herglotz 波的入射球波系数正是 \(-2\pi g_n(-\omega)/(ik_0)\)，故物理总场与 \(\Im P_n\) 相减是零壁值的出射场，必恒零。对固定壁可直接对光滑平面波总场作角积分，因此这些总场在包含壁面的紧集上光滑收敛。结论随即传给 \(\Im P_a\)。

## 3　实维数的来源

记 \(v_a(\eta)=\eta\cdot\partial_\theta U_a\)。这两个角导数场均为齐次 Helmholtz 解，并各自在自己的壁上为零。两入射导数抵消，结合 (1)，在 \(G\) 内有
\[
                       v_i(\eta)-P_{a_\eta}=v_j(\eta).
                       \tag{3}
\]
这是从远场相等用 Rellich 和唯一延拓得到的等式，没有把公共外域的有界分支并入 \(G\)。

把 \(U\) 视作实向量空间，令 \(U_0=\{\eta\in U:\Im a_\eta=0\}\)。因为 \(\Im a_{\mathrm i\eta}=\Re a_\eta\)，有 \(\dim_{\mathbb R} U_0=2u-r\)。

* 在选定侧，对每个 \(\eta\in U_0\) 取 \(f_i(\eta)=\Im(v_i(\eta)-P_{a_\eta})\)。由第 2 节它在自身壁上光滑且为零。在 \(L_i\) 边界其余各处，由 (3) 从 \(G\) 取极限，得到另一体的零壁值。
* 在另一侧，对全部 \(\eta\in U\) 取 \(f_j(\eta)=\Im v_j(\eta)\)。在 \(L_j\) 边界的非自身壁部分，(3) 右端等于选定壁公开部分的极限。所有点源均隐藏，故该处既没有点源奇性，也没有非零 Dirichlet 值。

两种情形都给出了室中的实本征函数。自身壁的零延拓局部 Lipschitz，给出至室边界的线性距离界；在室内切去趋零的边界层即可证明函数属于 \(H^1_0(L_a)\)，不要求额外的室边界正则性。

在每个相应的 \(X_a\) 中，\(\Re U_a,\Im U_a\) 的室内限制独立，否则延拓到整个外域会与平面波的振荡相位矛盾。新增的实场 \(f_a(\eta)\) 在模去这两维后仍为实线性单射。若有关系，它也会延至整个 \(X_a\)。但角微分的入射是
\[
                     ik_0(b\cdot x)e^{ik_0 d_0\cdot x},
                 \qquad b=D_\theta d(0)\,\eta .
\]
对 \(\eta\ne0\)，复切向量 \(b\ne0\)。选实射线 \(x=t\xi\) 使 \(d_0\cdot\xi\ne0,\ b\cdot\xi\ne0\)，则该入射的虚部沿某个序列无界。所有固定频率的散射角导、点源场都衰减，原两相均有界，故不可能抵消。实 Dirichlet 问题的实维数等于复化后的复维数，(2) 得证。

## 4　严格嵌套的零阶与一阶排除

现在假设 \(\overline{D_i}\subset D_j\)，夹层 \(\Omega\) 连通，重数为 \(m\)，选定的是内壁。置 \(w=U_i|_{\Omega}\)，\(q=q_i(\cdot;k_0,d_0)\)。由[双壁 Gram 矩阵 b3b90cb1c25ec52b](../../experiments/danus/signed-runs/round34-gram/b3b90cb1c25ec52b.md)，可选两个固定测试
\[
 g=\delta_{d_0},\qquad
 g_*=\delta_{-d_0}-\frac{ik_0}{2\pi}
                     \overline{A_i(-\,\cdot\,;k_0,d_0)}\,dS .
\]
第二个测试在原频率给出共轭总场。它们在两体上都匹配，故互易性消去原频率的全部角导差；频导则可由夹层 Green 公式计算。设
\(L_g(A)=\int A(-\theta)\,g(d\theta)\)，这里采用双线性配对。若 \(J(\lambda,\eta)=C_i(a)\)，分别测试得到
\[
 2k_0\lambda\int_\Omega w^2=a(q),\qquad
 2k_0\lambda\int_\Omega |w|^2=a(\bar q).
 \tag{4}
\]
这一步只用原匹配、共轭入射及频率微分恒等式，不需要线性孤立。

对于 \(a=c\delta_p\)，右端两式模长相同，而两实相独立给出
\(|\int_\Omega w^2|<\int_\Omega |w|^2\)。因此 \(\lambda=0\)，其余关系若来自非零 \(\eta\)，由 (2) 至少需 \(m\ge3\)。这里也包括 \(q(p)=0\)。

在 \(\lambda=0\) 时，若 \(a\) 至多一阶，(4) 表明它同时消去 \(\Re q,\Im q\) 的实一阶 Taylor 数据。若 \(q(p)=0\) 且两个实切向微分独立，则两项一阶导数的系数都必须为零，只剩零阶点源。更一般地，若含函数值在内的两份实一阶数据独立，它们的共同核在三个实系数中只有一维，故复系数只能是一个实分布的复倍数。仍至少需 \(m\ge3\)。

因此在 \(m=2\) 时，**每个内壁点**的 \(T_0(p)\) 都与原参数微分像只有零交。简单复零点处，\(T_1(p)\) 与实微分像的交至多为实一维，非零时必须带频率方向。这排除交维数在阶数 \(0,1,3\) 分别增加一次的候选情形。对于 \(1,3,5\) 的候选，若两个独立纯角方向均有点源表示，则它们的实部和虚部合计必须张成四个实分布方向。这一必要条件来自 (2)，尚未排除该情形，也未排除原始单平面波匹配。
