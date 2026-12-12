# 第十三轮　从边界点奇性到任意光滑外壁下可实现的单波唯一性

[真实外场的一致估计](round-thirteen-large.md) · [小孔响应圆的独立审稿原文](../../experiments/danus/signed-runs/round13-hole/7e6a920f3a4256bf.md) · [可达相切定理](../../experiments/danus/single-wave-uniqueness/first-results/bc4270826eed634a.md)

**固定一张任意光滑外壁，允许其内部几乎全是空腔。** 在第一 Dirichlet 共振频率上，若给定入射在小孔中心的法向导数非零，则小孔响应圆上除至多有限个参数外，每一个都能由体积趋零的真实光滑障碍物实现为极限。在每一列这样的实现中，充分靠后的每个障碍物都由**一束指定平面波的全复远场**唯一确定。用于比较的另一障碍物可任意大，也无需满足小孔、对称、凸性或包含条件。

这里有限的是**可能逃过证明的极限参数**。排除结论直接作用于有限步的真实障碍物。没有断言例外参数一定产生反例，也没有覆盖任意未知参考体。尤其是一般形状的第一共振外壁及大段严格共面条件仍然是输入。

## 1　物理假设与准确量词

设 \(\Omega\subset\mathbb R^3\) 是有界连通光滑开域，边界 \(\Gamma\) 和外域 \(X=\mathbb R^3\setminus\overline\Omega\) 连通。取
\[
 k^2=\lambda_1(\Omega)>0,\quad y\in\Gamma,\quad d\in S^2.
\]
各障碍物均为非空有界连通光滑开域，外域连通，施加零 Dirichlet 总场条件，入射为 \(e^{ikd\cdot x}\)，散射修正出射，复远场按 \(e^{ikr}A(\omega,d)/r\) 归一化。记 \(U=U_\Omega(\cdot,d)\)，\(\nu\) 指向 \(X\)。令
\[
 q=\partial_\nu U(y),\qquad
 H(\omega)=\frac{\partial_\nu U_\Omega(y,-\omega)}{4\pi},
 \qquad M=\int_{S^2}|H|^2>0 .
\]
\(P=P_y\) 是 \(X\) 的出射 Dirichlet 泊松核在 \(y\) 的一列，边界值为单位点质量，远场为 \(H\)。这里 \(H\) 可由固定几何的直接问题计算，测量同数据只用 \(d\)。

取 \(q\ne0\)，定义复平面中的圆
\[
             \mathcal C=\{c:\ kM|c|^2=\operatorname{Im}(c\overline q)\}.
 \tag{1}
\]
存在只依赖 \(\Omega,y,d\) 的有限集 \(\mathcal B\subset\mathcal C\)，含 \(0\)，使下列结论成立。

- 固定 \(c\in\mathcal C\setminus\mathcal B\)。对**任意**满足
  \[
    D_j\subset\Omega,\qquad
    \Gamma\setminus B_{\epsilon_j}(y)\subset\partial D_j,\quad\epsilon_j\to0,
    \qquad A_{D_j}(\cdot,d)-A_\Omega(\cdot,d)\to c H
                          \ \text{于 }L^2(S^2)
    \tag{2}
  \]
  的序列，存在 \(j_0\)，使 \(j\ge j_0\) 时任何同波数同方向的不同光滑体都不能给出相同的全复远场。
- 每个这样的 \(c\) 均有满足 (2) 的真实序列，且 \(|D_j|\to0\)，\(\overline D_j\) 按 Hausdorff 距离趋于 \(\Gamma\)。这是[响应圆定理](../../experiments/danus/signed-runs/round13-hole/receipt.json) \(\texttt{7e6a920f3a4256bf}\) 的实现部分，参数取 \(C=c/q\)。式 (1) 恰给 \(kM|C|^2=\operatorname{Im}C\)。
- 任取紧子集 \(T\subset\mathcal C\setminus\mathcal B\)，存在 \(\epsilon>0\)，使得只要 \(D\subset\Omega,\ \Gamma\setminus B_\epsilon(y)\subset\partial D\)，且
  \[
       \operatorname{dist}_{L^2(S^2)}
          (A_D(\cdot,d)-A_\Omega(\cdot,d),\{cH:c\in T\})<\epsilon ,
  \]
  就能得出同样的精确唯一性。否则取 \(\epsilon\downarrow0\) 的反例序列，用 \(T\) 的紧性抽取子列即可反驳上一条序列结论。这里的间隔用于选择已知参考体的类别，没有证明带噪数据下竞争体的稳定性。

若 \(q=0\)，式 (1) 只有原点，此定理不给非零极限结论。给定 \(\Omega,d\) 时总能找到 \(q\ne0\) 的点。否则全壁 Cauchy 数据为零，与入射不衰减矛盾。

## 2　点源在外侧产生一片没有零点的区域

先只假定 (2) 对某个 \(c\ne0\) 成立。由 \(\texttt{7e6a920f3a4256bf}\) 的证明，总场在 \(\Gamma\) 上的迹 \(f_j\) 支撑在收缩小片中，总变差 \(\int_\Gamma|f_j|\) 一致有界，且 \(\int_\Gamma f_j\to c\)。固定外域泊松表示在离开 \(y\) 后连同各阶导数在闭外域紧集上光滑，故
\[
                 U_{D_j}\longrightarrow U_c=U+cP
       \quad\text{于 }\overline X\setminus\{y\}\text{ 的局部 } C^m ,
 \tag{3}
\]
其中在壁上从 \(X\) 侧取导数。零虚通量给
\[
                   \operatorname{Im}(\overline c q)+kM|c|^2=0 ,
 \tag{4}
\]
与 (1) 一致。

把 \(y\) 移到原点，\(\nu(y)=e_3\)。在缩放后拉平边界的坐标中，闭半环带 \(1\le|\xi|\le2\) 上有
\[
       r^2 P(r\xi)\longrightarrow \frac{\xi_3}{2\pi|\xi|^3}
                   \quad (r\downarrow0)
 \tag{5}
\]
的 \(C^1\) 收敛。这一步必须控制到边界。仅有外域内点收敛不能排除任意贴壁的零点。

为证 (5)，令 \(G_k(x,z)\) 为 \(X\) 上 \(-\Delta-k^2\) 的出射 Dirichlet 格林函数。其泊松核为 \(\partial_{\nu_z}G_k(x,z)|_{z=y}\)。正的 Yukawa 格林函数 \(G_i\) 由最大值原理满足
\[
                 0\le G_i(x,z)\le e^{-|x-z|}/(4\pi |x-z|).
\]
用固定截断 \(\chi\) 在 \(y\) 附近为一，则 \(G_k-\chi G_i\) 为零迹出射解，源为 \((k^2+1)\chi G_i\) 加截断导数项，对 \(z\) 靠近 \(y\) 在固定有界区域 \(L^2\) 一致有界。这里截断导数项远离极点，可用普通椭圆估计。[固定外域估计](round-thirteen-large.md)及局部 \(H^2\) 边界正则性给差函数的 \(C^0\) 界。因此在 \(y\) 附近有 \(|G_k(x,z)|\le C/|x-z|\)。

考察 \(rG_k(r\xi,r\zeta)\)。在离开对角的有界区域，两个变量可分别使用椭圆估计及零边界正则性，给出拉平曲面后的局部光滑紧性。第二个变量用格林对称性，在分离的图内，对另一变量微分后边界条件仍为零。极限是半空间上 \(-\Delta\) 的零迹格林函数。极点由 \(C/|\xi-\zeta|\) 控制，可在分布方程中过极限，保留单位源。同一上界给出无穷远衰减。减去半空间镜像基本解并用最大值原理，便知极限唯一。在 \(\zeta=0\) 沿 \(e_3\) 微分得到 (5)。

旋转常相位使 \(c\) 成为正实数。由 (5)，\(r^2U_c(r\xi)\) 旋转后的实部在半环带内部为正，在壁上沿入外域方向的导数严格为正，对所有充分小 \(r\) 成立。具体地，在薄边界层内用极限的法向导数正下界和实际零迹，离壁后用函数值正下界。故 \(U_c\) 在 \(y\) 的整个外侧小邻域无零，且法向导数在穿孔壁片上非零。对固定的一个充分小 \(r\)，(3) 使同一性质对充分大的 \(j\) 成立于
\[
                     S=X\cap\{r<|x-y|<2r\}.
\]
这个外侧半环带连通。每个小半径球上，局部光滑壁在赤道附近写成纬度关于经度的图，且各外球帽均含北极。外侧小球也因此连通。

## 3　如果第二障碍物存在，必须封住这片外域

取 \(\Omega\) 的光滑微小外移域 \(W\)，\(\overline\Omega\subset W\)，\(\lambda_2(W)>k^2\)。这是第一特征值单重与光滑域变化的直接结果。固定上节的 \(r\) 使 \(B_{3r}(y)\subset W\)。

令 \(E\ne D_j\) 为任意同数据体，\(G\) 为两体无界公共外域，\(K=\mathbb R^3\setminus G\)。断言对充分大的 \(j\) 和**所有**此类 \(E\)，
\[
                         B_r(y)\subset\operatorname{int}K .
 \tag{6}
\]
先反设有子列使 \(G\) 碰到 \(S\)。由 Rellich 与唯一延拓，\(U_{D_j}=U_E\) 于 \(G\)。在 \(D_j\) 的开外域中，\(\partial G\) 上的点必在 \(\partial E\)，由连续性 \(U_{D_j}=0\)。因 \(S\) 连通且无零，必有 \(S\subset G\)。

考察开集 \(Q=\operatorname{int}K\setminus\overline D_j\)。任何与 \(\Omega\) 或 \(B_r(y)\) 相交的连通分支，都只能位于 \(\Omega\cup B_{2r}(y)\)。沿分支内的路径穿过 \(\Gamma\) 只能走收缩孔片，因为其他位置在 \(\partial D_j\)。若走到 \(\Omega\) 外且距 \(y\) 超过 \(2r\)，路径必须穿过 \(S\)，矛盾。

所以这样的分支若存在便包含在 \(W\) 中。其边界在 \(\partial D_j\cup\partial G\) 上，\(U_{D_j}\) 连续为零。总场两实相限制到分支后均为 \(H^1_0\) 函数。对任一实相 \(u\) 先取 \(\operatorname{sgn}(u)(|u|-\epsilon)_+\)，再在分支内部磨光即可。截断后支撑紧，由梯度在零集上的局部性得 \(H^1\) 收敛，不用假定夹层光滑。两实相线性独立，否则关系从开分支延拓到 \(D_j\) 的整个连通外域，与平面波两相振荡和散射修正的衰减矛盾。零延拓至 \(W\) 便得到 Rayleigh 商恒为 \(k^2\) 的二维空间，违反 \(\lambda_2(W)>k^2\)。

由此 \(E\cap B_r(y)\subset D_j\)，因为 \(E\) 开且包含在 \(\operatorname{int}K\) 中，而 \(D_j\) 等于其闭包的内部。\(X\cap B_r(y)\) 与 \(S\) 连通，均在 \(G\)。若 \(\Gamma\cap B_r(y)\) 有点落在 \(\overline E\)，该点必同时在两壁上，从外侧可达，两体局部都在 \(\Omega\) 内，切平面均为 \(\Gamma\) 的切平面。[可达相切定理](../../experiments/danus/single-wave-uniqueness/first-results/bc4270826eed634a.md) \(\texttt{bc4270826eed634a}\) 迫使 \(E=D_j\)，矛盾。

因此在这一子列上，\(U_E\) 可解析穿过同一张固定小壁片，延拓领圈厚度允许随成员变化。取其中含 \(y\) 的开曲面圆盘 \(\Sigma\)。对每个 \(z\in\Sigma\setminus\{y\}\)，取子列中足够靠后的成员。此时 \(D_j\) 的壁在 \(z\) 附近与 \(\Gamma\) 重合，且由第 2 节其总场的法向导数非零。\(U_E\) 的某一实相为解析函数，在该壁片上为零且梯度非零，隐函数定理说明 \(\Gamma\) 在此解析。故**固定**的穿孔圆盘 \(\Sigma\setminus\{y\}\) 处处解析。

现在固定子列中任一足够靠后的成员。它的 \(U_E\) 在 \(\Sigma\) 去掉小孔后的开片上为零，由解析恒等定理沿连通的穿孔圆盘处处为零，连续性补上 \(y\)。从 \(X\) 侧逼近得 \(U_{D_j}\) 在 \(\Sigma\) 上为零。其余 \(\Gamma\) 本来就有零迹，故该成员远场等于 \(A_\Omega\)，与 (2) 中的非零极限矛盾。

这就排除了 \(G\) 接触 \(S\)。若 \(G\) 中有路径从 \(B_r(y)\) 去无穷远，同样只能从孔片离开 \(\Omega\)，必穿过 \(S\)。故 (6) 成立。

**几何含义。** (6) 约束的是填充体，不能直接推出 \(E\) 包含该球。若 \(y\) 是支撑点，支撑外法向为 \(n\)，则从 \(y\) 出发沿 \(n\cdot v>0\) 的每条单位方向射线都在距离至少 \(r\) 处碰到 \(\overline E\)。因为它始终在 \(\Omega\) 外而最后必须进入 \(G\)。在 \(B_r(y)\) 中严格位于支撑面上方取一固定开球。任一穿过该球的整直线，总有一侧从球中向外走时始终高于支撑面，因而必碰到 \(\overline E\)。所以每一个二维正交投影中，\(\overline E\) 的实际投影均覆盖这颗固定球的投影。

## 4　一条通路就足够，堵住通路要付出体积代价

令 \(L_c\) 为 \(X\) 中 \(U_c\ne0\) 且与第 2 节近 \(y\) 区域相连的分支。任一固定紧集 \(K_0\subset L_c\)，都能由有限个闭小球覆盖，并在 \(L_c\) 中以有限条紧路径连到近 \(y\) 区域。由 (3)，对充分大 \(j\)，\(U_{D_j}\) 在这些球和路径上无零。由于 \(X\) 中的 \(\partial G\) 只能含 \(U_{D_j}\) 的零点，(6) 推出所有这些紧集均在 \(\operatorname{int}K\)。另一方面，[一致外部估计](round-thirteen-large.md) \(\texttt{59712326e55bf102}\) 给所有同数据体统一包围球。因此只要 \(L_c\) 通到远区，就不可能有无穷多个 \(j\) 仍有不同的精确竞争体。

若 \(L_c\) 有界，取实函数
\[
                v=\operatorname{Im}(\overline c\,U_c).
\]
点源的虚部光滑到边界。具体说，出射 Dirichlet 格林函数满足
\[
 \begin{aligned}
 \operatorname{Im}G_k(x,z)&=k\int_{S^2}G_k^\infty(\omega,x)
                    \overline{G_k^\infty(\omega,z)}\,d\omega,\\
 G_k^\infty(\omega,x)&=U_\Omega(x,-\omega)/(4\pi).
 \end{aligned}
\]
前式来自两个极点挖小球后的厄米格林恒等式及格林函数的对称性。后式来自格林函数和总场的双线性格林公式。右端在固定光滑壁附近对两个空间变量光滑。由此 \(\operatorname{Im}P\) 的边界迹为零，在 \(y\) 点的法向导数为 \(kM\)。故 \(v\) 光滑到 \(\Gamma\)，且由 (4)
\[
         \partial_\nu v(y)=\operatorname{Im}(\overline c q)+|c|^2kM=0 .
\]
在 \(\partial L_c\cap X\) 上 \(U_c\) 为零，故 \(v\) 在整个边界连续为零。它不恒为零，否则由外域唯一延拓与不衰减的入射实相矛盾。第 3 节的截断论证给 \(v\in H^1_0(L_c)\)。若 \(v\) 单号，换号后为非负超调和函数，在 \(L_c\) 中为正。因近 \(y\) 处整个外侧都属于 \(L_c\)，Hopf 引理将给入 \(L_c\) 的严格正导数，与上式矛盾。

因此 \(v\) 在 \(L_c\) 变号。正部与负部在各自开符号域的 Dirichlet 商都为 \(k^2\)。用三维 Faber–Krahn 不等式得到**与 \(c\) 无关的体积下界**
\[
                         |L_c|\ \ge\ v_0=2|B_{\pi/k}|.
 \tag{7}
\]

## 5　用有限条折线同时控制整个响应圆

关键在于找一批固定路径，不需要为每个 \(c\) 单独猜测无零通路。

令 \(Y\) 为
\[
                    X\setminus\{x: U(x)=P(x)=0\}
\]
中含近 \(y\) 外侧区域的连通分支。由 (5)，在充分小的外侧区域 \(P\ne0\)。所有 \(c\ne0\) 的 \(L_c\) 都属于这同一个 \(Y\)。

**\(Y\) 通往无穷远。** 否则令 \(O=X\setminus\overline Y\)。它包含整个远区且离开 \(y\) 的一个邻域。\(P\) 在 \(\partial O\) 上连续为零，因为 \(\Gamma\setminus\{y\}\) 上其迹为零，\(X\) 内部的相对边界点则是公共零点。取实径向光滑截断 \(\chi\)，在大球内为一，在更大球外为零，过渡带完全位于远区。可用 \(\chi\overline P\) 测试方程。事实上再于 \(|P|\le\epsilon\) 截掉，\(|P|\ge2\epsilon\) 处恢复，梯度代价由 \(0<|P|<2\epsilon\) 上的 \(C|\nabla P|\) 控制。由局部性和磨光得 \(\chi P\in H^1_0(O)\)。取虚部得到
\[
 0=\int\chi'(s)\operatorname{Im}\int_{|x|=s}
             \overline P\,\partial_sP\,dS\,ds .
\]
壳内的球面通量恒为 \(kM\)，\(\int\chi'=-1\)，矛盾。这不要求节面光滑。

因 \(\mathcal C\) 有界且远区修正一致为 \(O(1/|x|)\)，可固定 \(R\) 使所有 \(U_c\) 在 \(B_R\) 外均不为零。整个远区都属于 \(Y\)。若 \(L_c\) 有界，则它包含在 \(Y\cap B_R\)，且按 (7) 体积至少为 \(v_0\)。

考虑一个与 \(c\) 无关的实解析标量
\[
                   S(x)=kM|U(x)|^2-
                     \operatorname{Im}\big(\overline{U(x)}P(x)q\big).
 \tag{8}
\]
只要 \(U(x)+cP(x)=0\) 且 \(c\in\mathcal C\)，就有
\(\operatorname{Im}(\overline U Pq)=-|P|^2\operatorname{Im}(\overline c q)
 =kM|cP|^2\)，即 \(S(x)=0\)。远处 \(S\to kM>0\)，故 \(S\) 不恒零，其零集在三维中为零测集。也可在每一点按最低非零导数降一阶，归入可数个正则超曲面片来说明这一点。

由测度内正则性，在 \(Y\cap B_R\cap\{S\ne0\}\) 中取一个紧集，使它在 \(Y\cap B_R\) 中的余集体积小于 \(v_0\)。取有限个闭包在 \(Y\cap\{S\ne0\}\) 中的开球覆盖此紧集。每个有界的 \(L_c\) 必碰到其中一颗球，且因整球无 \(U_c\) 零点，它必包含整颗球。

从每颗球的球心出发，在 \(Y\) 内取一条有限折线通到 \(B_R\) 以外的远处，终点取 \(S\ne0\)。可轻微移动中间顶点使它们都避开 \(S=0\)，由紧路径的正净距保持整条路径仍在 \(Y\)。每个闭线段上 \(S\) 在稍大的区间实解析，端点非零，故仅有有限个零点。路径在 \(Y\) 中，\(U,P\) 没有公共零，每个被列出的零点至多给一个参数 \(c=-U/P\)，若 \(P=0\) 就不给任何参数。

将这些落在 \(\mathcal C\) 上的有限个参数连同原点组成 \(\mathcal B\)。若 \(c\notin\mathcal B\) 而 \(L_c\) 有界，则 \(L_c\) 包含一个球心，也包含从该球心通到远处的整条无零折线，矛盾。由第 4 节可得第 1 节所说的真实障碍物唯一性。此法给出可能例外值的有限超集，尚无保证该超集最小的算法。

## 6　证据边界

第 2 至 4 节由 Danus 独立 AI 审稿通过，事实为 `ad2be7e0b9bbad98`，验证为 `957a304205927f12`（[回执](../../experiments/danus/signed-runs/round13-shield/receipt.json)）。使用响应圆 `7e6a920f3a4256bf`、外场估计 `59712326e55bf102` 和可达相切 `bc4270826eed634a`。这些正文是数学推导，没有在 Lean 内完成整条证明。

第 1 节的有限例外结论与第 5 节的证明在首次独立审稿中判为正确，网关报 HTTP 500，[该次未入图](../../experiments/danus/signed-runs/round13-finite/gateway-error/receipt.json)。同一提案再次独立审核通过并入图，事实为 `c12c797cbdff726d`，验证为 `be2bfab4456ebb7b`（[正式回执](../../experiments/danus/signed-runs/round13-finite/receipt.json)）。
