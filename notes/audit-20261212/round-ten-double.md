# 第十轮　真实双壁上的原子谱值与反足弱集中可以同时出现

[第九轮固定频率谱检验](round-nine-double.md) · [早期带光滑修正的驻波](../standing-corrected-nodes.md) · [原题与纯指数实现](pure-wave.md)

**本轮反驳的是一个中间推断。** 有一族固定的、严格嵌套的非球形解析严格凸声软障碍物，完整夹层重数为二，两列辐射非零且独立。对这样的几何，第九轮角算子的两个正谱值都能具有原子入射的精确主尺度和归一化常数。正谱空间中每个单位向量的角能量还都弱集中在同一对反足方向。然而这对障碍物对任意单束平面波均不匹配，连非实方向指数也不匹配。

构造中确有两束有界整入射分别给出两壁完全相同的散射远场，但它们的球面角数据是奇异分布，均非单束旅行波。因此没有得到原题的反例。这个例子区分了角能量的弱极限和球谐列空间的强逼近。它的稳定核维数 \(r=0\)，不能据此判定尚未解决的 \(m=2,r=1\) 分支。

## 1　具体结论

取 \(k=1\)。下文构造有界光滑连通实体 \(I\Subset O\)，各自外域连通，夹层 \(\Omega=O\setminus\overline I\) 连通。取任意非空开集 \(B\subseteq\Omega\)。对 \(g\in L^2(S^2,dS)\)，令 \(u_g\) 为 \(I\) 的物理总场，入射为 \(\int_{S^2}e^{i\omega\cdot x}g(\omega)dS\)，散射部分满足 Sommerfeld 出射条件。沿用第九轮原始算子及其正谱空间
\[
 \langle g,D_\varepsilon g\rangle
    =\|u_g\|_{L^2(B)}^2-\varepsilon^{-1}\|u_g\|_{L^2(\partial O)}^2,\qquad
 V_\varepsilon=\operatorname{ran}\mathbf1_{(0,\infty)}(D_\varepsilon),\qquad
 L=\frac{\log(1/\varepsilon)}{2\log\log(1/\varepsilon)} .
\]
算子仍由整个球面测试空间的**辅助近场计算**形成。下文构造的有界整入射只用于证明这些真实算子的性质，不要求把角奇异分布当成 \(L^2\) 向量。

有两个复共轭物理总场 \(U_+,U_-\) 同时在两壁取零，并张满夹层的完整复 Dirichlet 特征空间。以 \(M\) 记这两列在 \(B\) 上的 \(L^2\) Gram 矩阵。固定几何后令 \(\varepsilon\downarrow0\)，则恰有两个正谱值，降序满足
\[
 \boxed{\quad L^2\mu_j(D_\varepsilon)\longrightarrow4\pi\lambda_j(M)>0,\qquad
 j=1,2 .\quad} \tag{1}
\]
选择不同 \(B\) 可以使两极限相同或不同。任取 \(g_\varepsilon\in V_\varepsilon,\ \|g_\varepsilon\|_2=1\)，都有测度弱收敛
\[
 |g_\varepsilon|^2 dS\rightharpoonup\tfrac12(\delta_{e_3}+\delta_{-e_3}). \tag{2}
\]
但若 \(\Pi_N\) 是截至 \(N\) 阶的球谐投影，\(P_Y\) 表示到空间 \(Y\) 的正交投影，令
\[
 \mathcal A_N(d)=\operatorname{span}\{\Pi_N\delta_d,\Pi_N\delta_{-d}\},
\]
则
\[
 \boxed{\quad
 \inf_{d\in S^2}\|P_{V_\varepsilon}-P_{\mathcal A_{\lfloor L\rfloor}(d)}\|_{\rm op}
      \longrightarrow 1 .\quad} \tag{3}
\]
即使让候选轴随 \(\varepsilon\) 漂移，也无法满足第九轮真匹配所需的投影逼近。

## 2　有界整解的角数据

令 \(\omega=(\sin\theta\cos\phi,\sin\theta\sin\phi,t)\)，\(t=\cos\theta\)，\(c_1(\phi)=\cos\phi,\ c_2(\phi)=\sin\phi\)。对 \(a=1,2\) 定义
\[
 \rho_a=\frac{-i c_a(\phi)}{2\pi(1-t^2)},\qquad
 G_a(x)=\rho_a(e^{i\omega\cdot x}).
\]
分布作用时，先在各纬圈减去测试函数的方位平均，再按 \(dt\,d\phi\) 积分。差值至多为 \(C\sin\theta\) 乘测试函数的 \(C^1\) 范数，故定义良好，阶数至多一。离开两极时是普通函数，其绝对值不可积，因此不是有限测度。因 \(\rho_a(-\omega)=\overline{\rho_a(\omega)}\)，\(G_a\) 是实值整 Helmholtz 解。

写 \(x=(R\cos\psi,R\sin\psi,Z)\)，有
\[
 G_a(x)=c_a(\psi)\int_0^\pi e^{iZ\cos\theta}
                  \frac{J_1(R\sin\theta)}{\sin\theta}\,d\theta,\qquad
 J_1(s)=\frac{1}{2\pi i}\int_0^{2\pi}\cos\phi\,e^{is\cos\phi}\,d\phi .
\]
小 \(s>0\) 时从指数中减去一，得 \(O(s)\) 界。\(s\ge1\) 时去掉 \(0,\pi\) 两个驻点周长 \(O(s^{-1/2})\) 的邻域，在余下弧上分部积分，边界项和 \(\int|(\cot\phi)'|/s\) 都是 \(O(s^{-1/2})\)。故 \(|J_1(s)|\le C\min(s,s^{-1/2})\)。\(R\ge1\) 时在 \([0,\pi/2]\) 以 \(1/R\) 为界分段积分，用 \(\sin\theta\asymp\theta\) 即得一致上界。另一半相同。\(R<1\) 直接用线性界。因此 \(G_a\) 在整个实空间有界。

对 \(x\ne0\)，写 \(r=|x|,\ n=x/r,\ \mu=n_3\)。两列在横向 \(O(2)\) 下按向量变换，对 \(x_3\) 为偶函数，故有共同的解析函数 \(g\) 使
\[
 G_a(x)=n_a g(r,\mu),\qquad r>0,\quad -1\le\mu\le1 .
\]
在通过轴的平面上，横向分量对有符号横向半径为奇函数，另一分量为零。除以半径后得偶解析函数，近轴可用半径平方为变量，故上式延伸到两极。

### 精确球谐系数

取实归一球谐基中方位次数一的两列
\[
 Y_{\ell,a}(\omega)=C_\ell c_a(\phi)\sqrt{1-t^2}\,P'_\ell(t),\qquad
 C_\ell=\sqrt{\frac{2\ell+1}{2\pi\ell(\ell+1)}} .
\]
其中 \(P_\ell(1)=1\)，归一化由 Legendre 方程及正交性得到。每个 \(\rho_a\) 只有对应列、奇次数 \(\ell=2j+1\) 的系数非零，
\[
 \rho_a(Y_{\ell,a})=-\frac{i C_\ell}{2}I_\ell,\qquad
 I_\ell=\int_0^\pi P'_\ell(\cos\theta)\,d\theta
        =\pi\left(\frac{(3/2)_j}{j!}\right)^2\sim 2\ell .
\]
这里 \((3/2)_j\) 为升阶乘。Legendre 生成函数对 \(t\) 微分后成为
\(s(1-se^{i\theta})^{-3/2}(1-se^{-i\theta})^{-3/2}\)。在 \([0,\pi]\) 积分相当于取常 Fourier 项乘 \(\pi\)，展开即得公式。再由
\((3/2)_j/j!=(2j+1)\binom{2j}{j}/4^j\) 和 Stirling 公式得渐近。每一列因而满足
\[
 \|\Pi_N\rho_a\|^2\sim\sum_{\ell\le N,\ \ell\ \mathrm{奇}}\frac{\ell}{\pi}
       \sim\frac{N^2}{4\pi},\qquad
 \langle\Pi_N\rho_1,\Pi_N\rho_2\rangle=0 . \tag{4}
\]
这个精确主系数和单个球面原子相同，但每一列都没有球面原子。

## 3　同一对真实零壁与两列独立出射

取球 Bessel 函数 \(j_1\) 的两个连续正零点 \(a_0<b_0\)。固定充分小的正数 \(\eta\)，令
\[
 W_a=\eta^{-2}j_1(r)n_a+\eta^{-1} j_3(r)n_a(5\mu^2-1)
                       +y_1(r)n_a+G_a(x),\qquad a=1,2 .
\]
这里 \(y_1\) 是球 Neumann 函数，\(h_1=j_1+i y_1\) 为出射球 Hankel 函数。两个角因子的齐次延拓分别为 \(x_a\) 和 \(x_a(5x_3^2-|x|^2)\)，均调和。\(W_a\) 在 \(r>0\) 满足方程，且由 \(y_1=-ih_1+ij_1\) 得到有界整入射与出射修正
\[
 H_a=G_a+(\eta^{-2}+i)j_1(r)n_a+\eta^{-1}j_3(r)n_a(5\mu^2-1),
 \qquad W_a-H_a=-i h_1(r)n_a . \tag{5}
\]
正常球波是有限阶光滑球谐密度的 Herglotz 波，可由对球面平均 \(\sin r/r\) 施加调和多项式微分得到。两列散射远场非零且线性独立。

把 \(W_a\) 乘以 \(\eta^2\)，去掉公共表达中的 \(n_a\)，余下同一标量因子
\[
 j_1(r)+\eta j_3(r)(5\mu^2-1)+\eta^2\big(y_1(r)+g(r,\mu)\big).
\]
在 \(\eta=0\) 处，两个半径 \(R=a_0,b_0\) 均为简单根。由解析隐函数定理和纬度参数的紧性，有两张严格有序的解析径向图
\[
 R_\eta(n)=R+\eta\frac5R(5\mu^2-1)+O(\eta^2). \tag{6}
\]
一阶项由 \(j_1'(R)=j_0(R)\)、\(j_3(R)=-5j_0(R)/R\) 得到，余项在每个固定阶光滑范数中成立。两图因 \(C^2\) 收敛到球面而严格凸，中心反演对称且半径不恒定，因而不是球面。令它们围成的域为 \(I,O\)。两 \(W_a\) 在两壁上均为零。原点唯一的奇性藏于 \(I\)，由外域出射唯一性，(5) 给出对两体共同的真实散射解。取
\[
 U_\pm=(W_1\pm i W_2)/\sqrt2 .
\]
对应整入射也作同样组合。两列仍有独立的非零出射远场，且 \(U_-=\overline{U_+}\)。

## 4　为何完整重数恰为二且没有纯指数

先看 \(\eta=0\) 的球壳。特征值 1 的空间恰为三列 \(j_1(r)n_j\)，\(j=1,2,3\)。方位总次数一时，径向解乘 \(r\) 在 \((a_0,b_0)\) 无内部零点，故是径向算子 \(-\partial_r^2+2/r^2\) 的 Dirichlet 基态。更高球谐次数严格抬高势，不能再给特征值 1。次数零则需要 \(b_0-a_0\in\pi\mathbb Z\)，与 \(\tan R=R\) 在两个不同端点成立矛盾。

若沿 \(\eta\downarrow0\) 仍有额外模态，取两列 \(W_1,W_2\) 正交补上的实单位模态 \(w_\eta\)。用两张图之间的径向线性插值拉回固定球壳，映射在各固定光滑范数中趋于恒等。拉回算子一致椭圆且系数各固定阶范数一致有界。由零迹椭圆估计和紧嵌入，子列在 \(C^1\) 中收敛到单位球壳模态。又 \(\eta^2 W_a\to j_1(r)n_a\)，所以极限必为 \(Cj_1(r)\mu\)，其中 \(C\ne0\)。

在真实变形夹层用 \(j_1(r)\mu\) 对 \(w_\eta\) 作 Green 测试，得
\[
 0=\int_{\partial\Omega} j_1(r)\mu\,\partial_{\nu_\Omega}w_\eta\,dS .
\]
除以 \(\eta\)，由 (6) 与 \(C^1\) 收敛得
\[
 0=5C\big[b_0 j_1'(b_0)^2-a_0 j_1'(a_0)^2\big]\!
                       \int_{S^2}\mu^2(5\mu^2-1)\,dS .
\]
积分为正，而 \(Rj_1'(R)^2=R/(1+R^2)\) 在 \(R>1\) 严格下降，矛盾。因此充分小正 \(\eta\) 的完整重数恰为二。从现在起任选一个这样的 \(\eta\) 固定下来，不再让几何随谱惩罚参数变化。

由[双壁层势实现](round-nine-double.md)，夹层全部模态的入射像 \(E\) 在 \(I\) 上恰为 \(\operatorname{span}\{H_1,H_2\}\)。两列在原点都取零，而每个 \(e^{iz\cdot x}\) 在原点都取一。故所有纯平面指数均不可能匹配。导数不变核如非零，三个对易导数必有共同特征向量，从而给出某个这样的指数。故 \(r=0\)。

## 5　为什么两根都有原子衰减律

为清楚起见，给出第九轮论证适用于此处非平面入射的具体步骤。令 \(\rho_\pm=(\rho_1\pm i\rho_2)/\sqrt2\)。令 \(\sigma_\pm\) 为 \(U_\pm\) 对应的实际角数据，即 \(\rho_\pm\) 加上 (5) 的有限阶光滑修正。对 \(b=(b_+,b_-)\in\mathbb C^2\)，记 \(\sigma_b=b_+\sigma_++b_-\sigma_-\)，\(U_b=b_+U_++b_-U_-\)。由 (4) 对所有 \(b\) 一致有
\[
 \|\Pi_N \sigma_b\|=(1+o(1))\frac{N}{\sqrt{4\pi}}|b| .
\]
注意 \(\eta\) 已固定，有限阶修正虽然可能很大，其范数不随 \(N\) 增长。两条对应的估计为
\[
\begin{aligned}
 \|u_{\Pi_N\sigma_b}-U_b\|_{L^2(B)}+
 \|u_{\Pi_N\sigma_b}-U_b\|_{L^2(\partial O)}
 &\le e^{-N\log N+O(N)}|b|,\\
 \|\Pi_N(g-\sigma_b)\|_2
 &\le e^{N\log N+O(N)}\|u_g-U_b\|_{L^2(\Omega)} .
\end{aligned} \tag{7}
\]
第一条在固定大球上展开平面波核。到 \(N\) 阶的多项式矩相同，余项取角变量 \(C^1\) 范数只多付 Taylor 阶数的多项式因子，足以作用于一阶分布。固定阶空间导数同理，结合内障碍物出射正问题的连续性即可。第二条在内壁领圈由局部零迹正则性控制法向导数差，再以内壁单层表示控制原点固定邻域内的入射差。作用 \(Y_{\ell a}(\partial)\) 恰得角系数差乘 \(i^\ell\)。调和提升给出 \(C^{\ell+1}\ell!\) 的导数界，实极化公式给出齐次调和多项式系数的指数界，见[第九轮第 3 节](round-nine-double.md)。此处不需要预设角数据为测度。

令 \(A=\log(1/\varepsilon)\)，取 \(N_\pm\) 为距 \((1\pm1/\sqrt{\log A})L\) 最近的整数。由 (7)，在 \(g=\Pi_{N_+}\sigma_b\) 上场误差为 \(o(\sqrt\varepsilon)|b|\)，故
\[
 \langle g,D_\varepsilon g\rangle=b^*Mb+o(1)|b|^2.
\]
反向，正谱空间 \(V_\varepsilon\) 经夹层正交投影 \(g\mapsto U_b\) 同构到全部模态，且场误差至多 \(C\sqrt\varepsilon |b|\)。这是[任意重数正谱秩定理](../../experiments/danus/signed-runs/round9-high/f3149cdc4a3ff5c9.md)，无需有匹配平面波。再用 (7) 在 \(N_-\) 阶给
\[
 \|g\|_2\ge(1-o(1))\frac{L}{\sqrt{4\pi}}|b|,
 \qquad
 \langle g,D_\varepsilon g\rangle
       \le b^*Mb+O(\sqrt\varepsilon)|b|^2.
\]
两边用二维极小极大原理便得 (1)。\(M\) 由唯一延拓正定，由两列共轭而对角元相同。\(B=\Omega\) 时方位积分使非对角元为零，若在 \(U_+\) 某个非零点周围取充分小的球，非对角元则非零。

定义
\[
 X_L=\frac{\sqrt{4\pi}}{L}\Pi_{\lfloor L\rfloor}(\rho_+,\rho_-).
\]
两列正交且范数趋一。由 (4)，它们与按同样比例缩放的 \(N_+\) 阶试探列之差为 \(o(1)\)。正算子 \(L^2(D_\varepsilon)_+\) 的迹趋于 \(4\pi\operatorname{tr}M\)。由试探下界，它在 \(X_L\) 两列归一化后的压缩支配 \(4\pi M-o(1)I_2\)。总迹使此压缩趋于 \(4\pi M\)，正交补上的压缩迹趋零，正形式 Cauchy–Schwarz 不等式使混合块范数趋零。第二个正谱值极限严格为正，从而
\[
           \|P_{V_\varepsilon}-P_{\operatorname{ran}X_L}\|_{\rm op}=o(1). \tag{8}
\]

## 6　弱集中与强投影的相反结论

对每一横向列，乘以 \(t=\omega_3\) 的 Legendre 递推为
\[
 tY_{\ell,a}=\alpha_\ell Y_{\ell+1,a}+\alpha_{\ell-1}Y_{\ell-1,a},
 \qquad
 \alpha_\ell=\sqrt{\frac{\ell(\ell+2)}{(2\ell+1)(2\ell+3)}}\longrightarrow\frac12 .
\]
奇数阶系数相位相同，模长渐近为 \(\sqrt{\ell/\pi}\)。故在每个 \(2\le j\le N-1\) 的偶数阶，\(t\Pi_N\rho_a\) 的系数模长随 \(j\) 增大渐近为 \(\sqrt{j/\pi}\)。累加后用 \(|t|\le1\) 给反向上界，得
\[
                \frac{\|t\Pi_N\rho_a\|_2}{\|\Pi_N\rho_a\|_2}\longrightarrow1 .
\]
乘以 \(t\) 保持两横向列正交，所以该结论在其张成空间上一致。这说明单位向量能量乘 \(1-t^2\) 后的积分趋零，只能集中在两极。每一列只含奇次数，故任意线性组合的模方在反足映射下为偶函数，两极各占一半。结合 (8)，便得 (2)。

对任意 \(d\)，\(\Pi_{\lfloor L\rfloor}(\delta_d+\delta_{-d})\) 有非零常数项且只有偶次数。将其单位化就得到 \(\mathcal A_{\lfloor L\rfloor}(d)\) 中与 \(\operatorname{ran}X_L\) 正交的单位向量。故这两个正交投影的范数差为一，用 (8) 对所有方向一致得到 (3)。

**仍须保留哪项信息。** 此例排除了仅从双壁本征重数、独立出射、两正谱尺度和反足弱集中推断真单波匹配的做法。反过来，也不能单凭这些几何与出射条件证明原子尺度或反足弱集中必然不可能。真实单波匹配还要求截断角核的**整个列空间**逼近，以及第九轮的有向低阶残差为零。至今没有推出这些条件在 \(m=2,r=1\) 时必然冲突。

**证据。** 本文依据 Danus 前驱 `003838bd0c9534cb`、`f3149cdc4a3ff5c9`，本轮[事实 fb3809c8ef8b2e0f](../../experiments/danus/signed-runs/round10-double/fb3809c8ef8b2e0f.md)的[审稿回执 1701f25345508466](../../experiments/danus/signed-runs/round10-double/receipt.json)为独立 AI 审稿通过。未作 Lean 内核验证或浮点实验。
