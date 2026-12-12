# 第三十四轮附录　公开壁点的全部切向导数与隐藏例外数

[局部长度](round-thirty-three-length.md) · [可达相切排除](../../experiments/danus/single-wave-uniqueness/first-results/bc4270826eed634a.md) · [全阶有限例外集](../../experiments/danus/signed-runs/round34-sites/8cccfa5928c0a8d2.md)

[Danus 事实 71a47df86d883cb1](../../experiments/danus/signed-runs/round34-public/71a47df86d883cb1.md) · [核验 a0c41e3a89859a14](../../experiments/danus/signed-runs/round34-public/receipt.json)。正文定理由独立 AI 作文字审稿，未作 Lean 内核验证。第 3 节末同点双源的说明仅是半空间首项的书面对照。

## 1　结论及量词

设 \(D_1,D_2\subset\mathbb R^3\) 为两个不同的非空、有界、连通、光滑声软体，各自外域 \(X_i\) 连通。总场满足零 Dirichlet 壁值，散射修正满足 Sommerfeld 条件。假定同一束 \(e^{ik_0 d_0\cdot x}\) 的完整复散射远场相等，\(k_0>0\)，\(d_0\) 为实单位向量。公共外域的无界连通分量记为 \(G\)，\(K=\mathbb R^3\setminus G\)。公开点指 \(\partial D_i\cap\partial K\) 上的点，隐藏点指 \(\partial D_i\cap\operatorname{int}K\) 上的点。

在该匹配实验附近用实解析角坐标 \(y\)，写 \(z=(s,y)\)，\(s=k-k_0\)，\(z=0\) 对应原实验。\(F(z;\omega)\) 为两体复远场之差，观测片 \(W\subset S^2\) 非空开。在复解析函数芽环中记
\[
 R=\mathbb C\{s,y_1,y_2\},\quad M=(s,y_1,y_2),\quad
 I=(F(\cdot;\omega):\omega\in W),\quad
 \ell=\dim_{\mathbb C}R/I,\quad
 V=\{b(F):b\in(R/MI)^*\}.
\]
\(V\) 是观测方向上的函数空间。[前驱 6f7c0cfc0fd83ef8](../../experiments/danus/signed-runs/round33-length/6f7c0cfc0fd83ef8.md) 给出 \(\ell<\infty,\ s\in I,\ M^\ell\subset I\)。

令 \(q_i(x;k,d)\) 表示第 \(i\) 体物理总场沿实体外法向的导数。每个壁点选一套光滑局部坐标，定义
\[
 T_{i,p}=\operatorname{span}_{\mathbb C}
 \{\omega\mapsto\partial_x^\alpha q_i(p;k_0,-\omega):
             \alpha\in\mathbb N^2\}\big|_W .
\]
这里是所有阶的有限线性组合，不作任何拓扑闭包。尤其不要求 \(q_i(p;k_0,d_0)\ne0\)。

**定理。** 若某一壁上的有限组上述列之和落在 \(V\)，则每个公开点的全部系数均为零。若两壁同时选点，只要同一个几何点不在两壁上同时标记，公开点的系数也全部为零。因此，在严格嵌套情形下外壁没有任何例外，包括法向导数为零的点。

设
\[
 H=\left\lfloor\frac{\sqrt{1+8\ell}-1}{2}\right\rfloor .
\]
有 \(\dim V\le H+2\)。在一张指定壁 \(i\) 上，所有给出 \(V\) 内组合的有限支系数表构成一个维数至多 \(H+2\) 的空间。若另一侧
\[
                \operatorname{int}K\setminus\overline{D_{3-i}}\ne\varnothing,
\]
该上界改为 \(H+1\)。有真正公开横交时，两壁分别都满足后一条。因不同单点的非零系数表彼此独立，这些上界也控制满足 \(T_{i,p}\cap V\ne\{0\}\) 的**单点例外数**。多点混合关系的所有支点之并仍为有限集，但不能把同一数目上界直接套在该并集上。

## 2　从远场关系到公开锥中的有界性

由[参数方向与点列的前驱 d9fe48cc83cc172a](../../experiments/danus/signed-runs/round34-cone/d9fe48cc83cc172a.md)，若 \(b\) 消去 \(MI\)，则 \(sb=\lambda\operatorname{ev}_0\)，其中 \(\lambda=b(s)\)。令 \(v_i=b(U_i)\)，便有
\[
 (\Delta+k_0^2)v_i=-2k_0\lambda U_i(k_0,d_0),\qquad
 v_i|_{\partial D_i}=0 .
\]
各 \(v_i\) 在各自壁的外侧光滑。\(v_1-v_2\) 在 \(G\) 中是齐次出射场，远场为 \(b(F)\)。此处微分打到出射指数上的项由 \(Mb\) 消去 \(I\) 而消失。单个 \(v_i\) 无需出射。

取 \(-\Delta-k_0^2\) 的外域出射 Dirichlet Green 函数 \(G_i(x,y)\)。对壁上有限支分布 \(a_i\)，记
\[
 P_{i,a_i}(x)=(a_i)_y\big(\partial_{\nu_y} G_i(x,y)\big).
\]
[混合互易及单壁独立性 8cccfa5928c0a8d2](../../experiments/danus/signed-runs/round34-sites/8cccfa5928c0a8d2.md) 给它的远场为 \(a_i(q_i(\cdot;k_0,-\omega))/(4\pi)\)。将系数的符号和 \(4\pi\) 吸收入 \(a_i\)，远场关系由解析性、Rellich 和唯一延拓给出
\[
             Z_1=Z_2\text{ 于 }G,\qquad Z_i=v_i+P_{i,a_i}.
\]

若 \(p\) 是只标记在一张壁上的公开点，[真实匹配的相切排除 bc4270826eed634a](../../experiments/danus/single-wave-uniqueness/first-results/bc4270826eed634a.md) 与[横交局部几何 902e6ecd2a0d4c4d](../../experiments/danus/signed-runs/round31-phase/902e6ecd2a0d4c4d.md) 给从 \(p\) 出发进入 \(G\) 的一个开锥。在一张暴露壁上取外侧即可。在双壁公开点两壁横交，公共外域的局部楔形区连通且遇到 \(G\)，整个局部楔形区均在 \(G\) 中。所有其他点源的贡献在 \(p\) 旁有界，两个 \(v_i\) 也有界。因此该点的分布所产生的场必须在这个开锥中有界。

## 3　任意阶非零点源都在某条公开射线上发散

平移、转动到 \(p=0,\ \nu_i=e_3\)，用图 \(Y(t)=(t,\varphi(t))\) 表示该壁，\(\varphi(0)=0,\ \nabla\varphi(0)=0\)。非零点源的最高阶为 \(m\)，其最高阶齐次微分算子为 \(A_m(\partial_t)\ne0\)。换光滑坐标不会改变阶数或使首项消失。

在上述锥内固定 \(\xi=(\xi',\xi_3)\)，\(\xi_3>0\)，令 \(x=r\xi,\ x^*=r(\xi',-\xi_3)\)。对充分小的 \(r\)，像点 \(x^*\) 在实体内部。写
\[
 G_i(x,y)=\Phi(x-y)-\Phi(x^*-y)+R_r(y),\qquad
 \Phi(z)=\frac{e^{ik_0|z|}}{4\pi |z|}.
\]
余项在外域齐次出射。其壁值一致有界，因为在 \(Y(t)\) 上两距离均可与 \(r+|t|\) 比较，而距离平方差为 \(O(r|t|^2)\)，所以两基本解之差为 \(O(r|t|^2/(r+|t|)^3)\)。远离该点则两项各自有界。常数允许依赖固定的 \(\xi\)。

在缩放图 \(t=r\tau\) 上，\(\varphi(r\tau)/r=O(r)\) 在任意固定阶的局部 \(C^j\) 范数下成立。两个核的 \(r^{-1}\) 级壁值在切平面上精确抵消，故缩放后的余项壁值在每个固定阶均为 \(O(1)\)。固定光滑壁的组合层势把有界壁值送到一致局部有界的场。确切地说，连续密度由固定可逆积分方程控制，单层核局部可积，双层核绝对值可由平坦 Poisson 核和可积的逆距离误差控制。对缩放后的 \(R_r(r\,\cdot)\) 用局部 Dirichlet 边界估计，缩放图一致光滑，频率变为 \(rk_0\)，壁值有 \(C^{m+2}\) 界，故较小半邻域内有一致的 \(C^{m+1}\) 界。换回原变量，余项的一次法导再作 \(m\) 次壁上微分，至多为 \(O(r^{-m-1})\)。

对像差本身缩放，法向为 \(e_3+O(r)\)，在固定阶导数下同样成立。主项为半空间 Laplace Poisson 核，故该点的贡献等于
\[
 r^{-m-2}
 A_m(\partial_\tau)
 \left.\frac{\xi_3}{2\pi(|\tau-\xi'|^2+\xi_3^2)^{3/2}}\right|_{\tau=0}
 +O(r^{-m-1}).
\]
首项系数在 \(\xi_3>0\) 上实解析，不可能在开锥上恒零。固定正高度，对 \(\xi'\) 作 Fourier 变换，得到非零多项式 \(A_m(-i\eta)\) 乘原 Poisson 核的变换。后者在原点邻域非零，因为核可积且积分为 1。因此存在锥内某条射线使首项非零，和第 2 节的有界性矛盾。

这一步要求同一几何点只在一张壁上标记。若在两张横交壁上同时放置高阶点源，单看首项未必能分开它们。例如两法向互相垂直时，分别沿另一壁的法向作一次切向微分，半空间核给同一个混合二阶导数。

## 4　角变量的最低消失阶控制例外数

令 \(S=\mathbb C\{y_1,y_2\}\)，\(N=(y_1,y_2)\)，\(J=I|_{s=0}\)。因 \(s\in I\)，有 \(\dim S/J=\ell\)，且
\[
 \dim V=\dim I/MI\le 1+\dim J/NJ .
\]
其中等号来自 \(F(\cdot;\omega)\) 的类张成 \(I/MI\)，故 \(V\) 自然同构于 \((I/MI)^*\)。

令 \(h\) 为 \(J\) 中非零元素的最低消失阶。由 \(J\subset N^h\)，有 \(\ell\ge h(h+1)/2\)。作线性坐标变换，使某个阶为 \(h\) 的元素之首项在 \(y_1=0\) 直线上不恒零。于是 \(J\) 在该直线上的像恰为 \((y_2^h)\)，对 \(A=S/J\) 有
\[
             \dim\ker(y_1:A\to A)=\dim A/y_1A=h.
\]
模 \(NJ\)，\(J\) 的每个元素可以写成 \(y_2^h\) 的一个固定提升的常数倍，加上 \(y_1g\in J\)。后者只取决于 \(g\bmod J\)，其类在上述核中。故 \(\dim V\le h+2\le H+2\)。

## 5　另一侧有差室时再降一维

考虑只在第 \(i\) 壁上标记的关系，\(j=3-i\)。若另一侧有非空室 \(L\subset\operatorname{int}K\setminus\overline{D_j}\)，在这里取一个连通分量，则 \(v_j=Z_j\) 在该室内没有附加点源。它在本体壁为零，在其余边界点由 \(G\) 取极限也为零。那些点位于第 \(i\) 壁公开部分，已在第 3 节排除全部公开点源。用线性距离界和内边界层截断得 \(v_j\in H^1_0(L)\)。本次匹配的 \(w=U_j(k_0,d_0)|_L\) 是非零 Dirichlet 模态，与 \(v_j\) 的方程作弱配对得到
\[
                     -2k_0\lambda\|w\|^2_{L^2(L)}=0 .
\]
所以 \(\lambda=0\)。在 \(V\simeq(I/MI)^*\) 中，\(\lambda=b(s)\) 是非零线性泛函，因为 \(s\in I\)，但 \(s\notin MI\subset M^2\)。这恰好少掉一个可用维数。由单壁列映射的单射性，关系空间的维数及单点例外数都受此界控制。横交处的局部楔形区在每侧各给一个非空室。

本附录只定位和计数形变论证中可能发生的消去。它不推出原始未形变壁上的匹配不可能，也没有假定有多个实方向提供同一匹配。
