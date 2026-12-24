# 第 1338 轮　固定外件向内截面上的两相响应、正测度与割线检验

[104 有限深度搜索](../audit-20261212/round-104.md) · [121 可见区](../audit-20261212/round-121-wall.md) · [201 内延拓](pass-201.md) · [549 两壁能量](index-549.md) · [1199 容量展开](bead-1199.md)

**纸笔推导，待独立复核。** 固定一件解析外体和真实纯束，取一张能圈住待查内件的辅助截面。若截面内部的 Dirichlet 首根严格高于 \(k^2\)，则只用外体读到的场和截面内部的无障碍方程，得到对所有待查内件同时成立的矩阵区间及严格不等式。矩阵中的未知量可减至同一份正测度和一个有界的半正定余项。另一个检验直接消去它们。无需已知一份匹配、内件小容量、夹层谱简单或任何变形族。

## 一　已知两列与可选试验

取原题固定外件 O、\(k>0,\ d\in S^2\)，假定外壁实解析。写 \(U_O,q_O=\partial_{\nu_O}U_O\) 为平面波入射的真实总场和压力，法向从材料指向流体。取光滑有界连通域 \(B\Subset O\)，\(\Sigma=\partial B\)，要求 \(O\setminus\bar B\) 连通及
\[
                         \lambda_1(B)>k^2.                          \tag{1}
\]
检验所有 \(\bar I\subset K\Subset B\) 的原题内件 I，K 是任给紧集。只用第三节时可直接检验任意 \(I\Subset B\)。

若 I 同测，外件场从外侧通过 \(\partial O\) 到 \(O\setminus\bar B\) 并在 \(\Sigma\) 附近有单值实解析延拓 V。它在这些地方等于 \(U_I\)，由 Rellich 引理与唯一延拓。故不存在这样的同支延拓即可排除。以下假定已取到它，用实二列记
\[
 f=(\Re V,\Im V)|_\Sigma,\qquad g=\partial_n(\Re V,\Im V)|_\Sigma ,
\]
n 为 B 外法向。若 f 恒零，\(B\setminus\bar I\) 内零迹和 (1) 迫两列全零，矛盾。

在 B 上令 \(\Lambda\) 为无障碍 Helmholtz 方程的内 Dirichlet 到 Neumann 算子，取
\[
 (\Delta+k^2)h=0,\qquad h|_\Sigma=1,\qquad a=h^2.
\]
由 (1) 可解，且 \(h\ge1\)，用 \(h-1\) 的负部测试即可。恒等式
\[
             -\operatorname{div}(a\nabla v)=h(-\Delta-k^2)(hv)
\]
将问题转成正权方程。以下称 \(\operatorname{div}(a\nabla v)=0\) 为加权调和。令 \(F=(F_1,F_2)\) 是 \(f/h\) 的加权调和延拓。对任意光滑到闭域的加权调和实二列 G，读数为
\[
 \mathcal L(G)=\int_\Sigma h G\cdot(g-\Lambda f)\,dS
     =\int_\Sigma \big[hG\cdot g-f\cdot\partial_n(hG)\big]\,dS .    \tag{2}
\]
若 \(hG\) 延为 O 上的光滑 Helmholtz 解，(2) 又等于
\(\int_{\partial O}hG\cdot(\Re q_O,\Im q_O)\,dS\)，由 \(O\setminus\bar B\) 上的 Green 公式。特别可以取实平面波对作试验。全部试验都只用同一束的外件解。

### 未知材料的确切能量式

对任意光滑实函数 H，记 \(Y_H\in H^1_0(B)\) 为在 I 上等于 H 且使 \(\int_B a|\nabla Y_H|^2\) 最小的函数。它在 \(B\setminus\bar I\) 加权调和。定义
\[
         D(H,J)=\int_B a\nabla Y_H\cdot\nabla Y_J,\qquad
         \mathcal L(G)=\sum_{i=1}^2 D(F_i,G_i).                     \tag{3}
\]
后一等号是同测的必要条件。确实 \(F_i-Y_{F_i}\) 在 I 内为零，外侧等于相应的 \(U_I\) 实列除以 h，因为外侧问题由正权能量唯一。在带内件与无内件两种情形，分别对 \(F_i-Y_{F_i},G_i-Y_{G_i}\) 以及 \(F_i,G_i\) 作能量配对，相减。两交叉项因加权调和及零外迹消失，留下 D。内壁零迹不给边项，外截面上的加权法导差恰是 \(h(g_i-\Lambda f_i)\)，故得 (3)。

## 二　同一正测度的矩阵区间

记 \(p=Y_1\)，\(\mu=-\operatorname{div}(a\nabla p)\) 在 B 内按分布取。它是支于 \(\partial I\) 的正测度，密度是从 I 向流体方向的 \(-a\partial_{\nu_I}p\)，处处严格正。这里 \(B\setminus\bar I\) 连通，因为 B 中的路若遇 I 可用 \(\partial I\) 的连通外领绕行。应用强极值原理和 Hopf 引理即得。写
\[
          c=\mu(\partial I)=\int_B a|\nabla p|^2>0.
\]
取任一 \(0\le\chi\in C_c^\infty(B)\) 在 K 的邻域等于一，则 \(c\le C_K:=\int_B a|\nabla\chi|^2\)。

取任意有限个实光滑函数 \(H_1,\ldots,H_m\)，前两个为 \(F_1,F_2\)。记列向量 \({\bf H}=(H_j)_j\)，矩阵 \({\bf D}_{ij}=D(H_i,H_j)\)，
\[
 M_{ij}(z)=\int_B a(x)\,\mathcal G(x,z)^2
                       \nabla H_i(x)\cdot\nabla H_j(x)\,dx ,
\]
\(\mathcal G\) 为 \(-\operatorname{div}(a\nabla)\) 在 B 的 Dirichlet Green 核。则有半正定次序下的必要条件
\[
 \boxed{\quad 0\preceq {\bf D}-\int_K{\bf H}{\bf H}^t\,d\mu
            \preceq c\int_K M\,d\mu
            \preceq C_K\int_K M\,d\mu .\quad}                      \tag{4}
\]
当 \(H_j\) 加权调和，第 1、2 行相应项由 (2) 读出，每次只开一个试验分量。特别 \(H_j=1\) 时余项的该列全零。单就加权调和函数张成的子空间，第一处差矩阵的核恰为其中的常数函数，允许函数间原有的线性依赖。

**证明。** 对实函数 H 有
\[
 \int_B a|\nabla Y_H|^2
   =\int_{\partial I} H^2\,d\mu+
                 \int_B a p^2|\nabla(Y_H/p)|^2 .                   \tag{5}
\]
在外截面 p 以一阶消失，\(Y_H\) 也取零迹，故商在外侧光滑至截面。在内壁两侧商连续且分片光滑。展开右端并用 \(Y_H^2/p\in H^1_0(B)\) 测试 p 的方程即证。在 I 内后一积分包含 \(\int_I a|\nabla H|^2\)，加权调和时等号的核结论由唯一延拓得到。反向以 \(pH\) 作为允许竞争者，同一恒等式给
\[
      D(H,H)-\int H^2\,d\mu\le \int_B a p^2|\nabla H|^2 .
\]
用 \(p(x)=\int_K\mathcal G(x,z)\,d\mu(z)\) 和 Cauchy 不等式，再取任意实线性组合即得 (4)。各核积分一致有限。事实上 \(\mathcal G(x,z)\) 是 \(-\Delta-k^2\) 的 Dirichlet 核除以 \(h(x)h(z)\)，在 \(z\in K\) 时，后一个算子的核是 \(\cos(k|x-z|)/(4\pi|x-z|)\) 加一致有界的齐次校正，由 (1) 和边界数据的一致光滑性得到。三维平方奇性可积。因此对给定试验表，余项还至多是常数乘 \(c^2\)，而 (4) 在容量不小时也有效。

使用 (4) 最右端时，可消去对未知材料的搜索，只问有无质量至多 \(C_K\) 的同一正测度及对称矩阵补行满足这些线性与半正定条件。若不可行即排除。对固定有限表，所有所用积分仅是 K 上有限维连续矩，连续性由上面的平方奇性一致可积和离对角连续性给出。以质量归一，凸包定理允许用至多实矩坐标数加一的原子代表，不表示物理压力是点荷。

## 三　无需补行的严格割线检验

给定两列 F、G，设在 K 上同时有
\[
 \begin{split}
 F(x)\cdot G(x)&\ge0,\\
 [F(x)-F(y)]\cdot [G(x)-G(y)]&\ge0\qquad (x,y\in K).
 \end{split}                                                        \tag{6}
\]
则
\[
    \mathcal L(G)\ge0,\quad
    \mathcal L(G)>0\ \text{若}\
    F(x)\cdot G(y)+F(y)\cdot G(x)\not\equiv0\quad\text{于 }B^2.       \tag{7}
\]
后一条件与 \(G\) 的零读数相遇即可排除 K 中的全部内件。条件 (6) 可以直接在 B 中要求，此时检验全部 \(I\Subset B\)。

**证明。** 在 I 内沿各坐标方向用割线取极限，得 \(\sum_i\nabla F_i\cdot\nabla G_i\ge0\)。在 \(B\setminus\bar I\) 解加权调和问题，外截面给零，内壁给实迹 b。以 T 记内壁向该流体域外的加权法导算子，即用 \(-\nu_I\) 取向。T 对称，\(T1=d\mu/dS>0\)。对固定 \(x\in\partial I\)，取
\[
               b_x(y)=[F(y)-F(x)]\cdot[G(y)-G(x)] .
\]
它非负，在 x 取零。故 \(Tb_x(x)\le0\)，若该迹不恒零则严格小于零。展开并沿 x 积分，用 T 的对称性得
\[
 0\ge \int_{\partial I} Tb_x(x)\,dS_x
   =2\int_{\partial I} F\cdot G\,d\mu
             -2\sum_i\int_{\partial I} F_i\,TG_i\,dS .
\]
最后一项所减去的是两倍的外侧能量配对。合并 I 内部项与 (3) 得
\(\mathcal L(G)\ge\int F\cdot G\,d\mu\ge0\)。

若等于零，内壁上 \(F\cdot G=0\)，且全部 \(b_x\) 恒零。严格性用上面的 Hopf 引理及关于 x 的连续性。于是 (7) 中的对称和在 \(\partial I\times\partial I\) 上恒零。先固定第二个变量在内壁，用第一个变量的加权调和性、I 上的零迹唯一性和 B 内唯一延拓，再交换变量，得它在 \(B^2\) 恒零，证毕。

## 四　一类可直接读的复矩

把两列 F 记为 \(Z=F_1+iF_2\)，任意复试验按实虚二列代入 (2)。若另有 \(\nabla Z\cdot\nabla Z=0\) 于 B（双线性点积），则所有多项式 \(\chi(Z)\) 都加权调和。令 \(R=\max_K|Z|\)，有匹配时 \(R>0,\ \mathcal L(Z)>0\)，并对每个 \(m\ge1\) 有
\[
 \boxed{\quad
 \sqrt{\mathcal L(Z^{m+1})^2+\mathcal L(iZ^{m+1})^2}
                    <(m+1)R^m\,\mathcal L(Z).\quad}                \tag{8}
\]
若不知 K，可用 \(\max_{\bar B}|Z|\)。证明取
\(\chi(z)=z+e^{i\alpha}z^{m+1}/((m+1)R^m)\)。在半径 R 的闭盘上 \(\Re\chi'\ge0\)，开盘内严格。沿任意弦积分，并将零点也作为一端，即得 (6)。有匹配时 I 开且 Z 不恒零，故其内某点 \(Z\ne0\)，取从零到该值的弦得 \(F\cdot G>0\) 于该点。(7) 对每个实 \(\alpha\) 都严格为正，最小化即得 (8)。\(\mathcal L(Z)>0\) 也直接由 (3) 和 f 非零得到。

**反查。** 仅作截面数据模型，取 \(B=\{|X|<b\}\)，\(kb<\pi/2\)，在上述推导中允许 h 为任意闭域上正的 Helmholtz 解（仍取 \(F|_\Sigma=f/h\)，不改变任何式子）。取 \(h=\cos(kx_3),\ Z=x_1+ix_2,\ f=hZ\)，给定
\[
               g=\Lambda f+\epsilon h(Z+M Z^2),\qquad\epsilon>0 .
\]
因方位正交，两个已知列在 (3) 的 \(2\times2\) 矩阵对任意实 M 都是同一正标量阵，而
\(\mathcal L(Z^2)=\epsilon M\int_\Sigma h^2|Z|^4\,dS\)。M 充分大即违反 (8)，甚至用 \(R=b\) 亦然。这些解析 Cauchy 数据只说明 (8) 对两列能量的增量，未声称来自某件平面波外场。

**边界。** 以上以已知外件的内延拓和一个固定内截面为输入。[104](../audit-20261212/round-104.md) 的搜索需要沿非零分支继续，本文不进入 B 内的未知物理解，B 上只解无障碍问题。与 [1199](bead-1199.md) 的小容量渐近不同，(4) 给出同频的正半定余项和同一组有限矩。仍需把全部待排内件圈入合格截面，例如由 [201](pass-201.md) 缩小其可能位置后选取。未证明任意外件都能这样选，也未判定一般固定同测对。
