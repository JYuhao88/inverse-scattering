# 第九轮　固定频率的正谱子空间怎样识别单束入射

[早期的原子通道变频律](../atomic-relative-phase-rate.md) · [反足方向与角导数计数](../antipodal-incidence-jet-budget.md) · [正谱双重渐近的 Danus 事实](../../experiments/danus/signed-runs/round9-double/003838bd0c9534cb.md)

固定一对严格嵌套障碍物和一个波数，只解内障碍物的正向散射问题。把内总场落在夹层中的能量作为正项，把它在外壁的非零迹作为惩罚，得到球面上的紧自伴算子。在完整二重共振时，假设真有某束平面波匹配，则随惩罚增强，两个正谱值必须以相同的对数尺度下降，正谱部分在算子范数意义下集中到一对指定的反足核。复方向指数有不同的指数级衰减律。对于任意夹层重数，可以另取正谱子空间在固定有限阶球谐上的像，读出全部**有向**匹配方向，并估计误差。

这些都是给定一对模型的数学检验。构造原始算子需要对整个球面测试空间的 Herglotz 入射作辅助近场计算，读出内障碍物总场在夹层观测区及外壁上的值。它不能直接从一束波的远场测量得到。原命题仍只假设同一束实平面波的远场相同。下文没有为任意固定模型排除全部实方向，也没有构造匹配实例。

## 1　几何、算子和二重共振的结论

取非空光滑有界连通声软域 \(I,O\subset\mathbb R^3\)，各自外域连通，\(\overline I\subset O\)，夹层 \(\Omega=O\setminus\overline I\) 连通。坐标原点在 \(I\) 内。取任意固定 \(k>0\)。记完整夹层 Dirichlet 模态复空间为 \(\mathcal H\)，其维数 \(m\) 等于实重数。取任意非空开集 \(B\subseteq\Omega\)，允许 \(B=\Omega\)。用标准面积元 \(dS\)，令
\[
 H_g(x)=\int_{S^2}e^{ik\omega\cdot x}g(\omega)\,dS_\omega,\qquad
 \langle g,D_\varepsilon g\rangle
 =\|u_g\|_{L^2(B)}^2-\varepsilon^{-1}\|u_g\|_{L^2(\partial O)}^2 ,
\]
其中 \(u_g\) 是 \(I\) 的物理总场，入射为 \(H_g\)，散射部分出射，内积第一项共轭线性。固定有界区域上的入射映射紧到任一固定阶光滑范数。外域 Dirichlet 解连续依赖于迹，故 \(D_\varepsilon\) 紧自伴。这里可在固定大球上用精确出射 DtN 截断，静态主部在内壁零迹空间强制，质量项和球面 DtN 的低阶差紧，由唯一性及 Fredholm 择一定理得到有界逆。双重命题的前驱为 `38a289491f02e7c9` 和 `a7bf8f97a992c45a`。

记 \(p_z=e^{ikz\cdot x}\)，允许辅助复方向 \(z\cdot z=1\)（双线性平方）。**匹配**指两散射体对该入射的完整复散射远场相同。实单位方向 \(z=d\) 对应原题。定义
\[
 A=\log(1/\varepsilon),\qquad L=\frac{A}{2\log A},\qquad
 V_\varepsilon=\operatorname{ran}\mathbf1_{(0,\infty)}(D_\varepsilon).
\]
\(\Pi_N\) 表示截至 \(N\) 阶的球谐正交投影，可按有限个系数作用于分布。先取 \(m=2\)，并假设存在一个匹配 \(z\)。令 \(U\) 为 \(I\) 对单位系数 \(p_z\) 的总场，\(U_1=U,\ U_2=\overline U\)，记
\[
 M_{ij}=\int_B\overline{U_i}U_j\,dx .
\]
当 \(\varepsilon\) 充分小时 \(D_\varepsilon\) 恰有两个正特征值 \(\mu_1\ge\mu_2>0\)，按重数计。

**实方向。** 令 \(E_L\) 为从 \(\mathbb C^2\) 至 \(L^2(S^2)\) 的两列算子
\[
 E_L=\frac{\sqrt{4\pi}}{L}
     [\,\Pi_{\lfloor L\rfloor}\delta_d,\ \Pi_{\lfloor L\rfloor}\delta_{-d}\,].
\]
则
\[
 \boxed{\ \big\| L^2(D_\varepsilon)_+-4\pi E_L M E_L^*\big\|_{\rm op}\longrightarrow0,\qquad
 L^2\mu_j\longrightarrow 4\pi\lambda_j(M)>0.\ } \tag{1}
\]
\(V_\varepsilon\) 与 \(\operatorname{ran} E_L\) 的正交投影之差在算子范数下趋零。这个移动的二维目标与 \(B\) 无关。即使 \(\int_B U^2=0\)、两个极限特征值相同，也无需选择单独特征向量。

**非实方向。** 当 \(\Im z\ne0\)，
\[
 \boxed{\quad \lim_{\varepsilon\downarrow0}\frac{\log\mu_j}{L}
                 =-2\operatorname{arsinh}|\Im z|,\qquad j=1,2 .\quad} \tag{2}
\]

若此前稳定核分支给出 \(c^TF=Cp_z\)，须先除去 \(C\ne0\)，再用对应模态计算 \(M\)。任意改变 \(U\) 的模长会改掉 (1) 中的常数。这里的 \(F\) 在下一节定义。非零稳定核包含共同导数特征向量，因而给出某个 \(p_z\) 的物理实现。故在 \(m=2\) 且稳定核维数为一的分支，(1) 与 (2) 提供了两种互不相容的检验。前提中不加轴对称、实镜面对称或额外光滑入射的匹配。

## 2　层势实现与夹层投影

\(S_I^+,S_O^+\) 分别表示两壁上核为 \(e^{ik|x-y|}/(4\pi|x-y|)\) 的单层势，\(S^-\) 改用负指数。法向均从相应实体向外。对 \(w\in\mathcal H\)，以 \(q_I(w),q_O(w)\) 记该法向导数。Green 表示给出
\[
 S_O^+q_O(w)-S_I^+q_I(w)=w\,\mathbf1_\Omega,\qquad
 F_w=(S_O^+q_O(w))|_I=(S_I^+q_I(w))|_I,\qquad E=\{F_w:w\in\mathcal H\}.
 \tag{3}
\]
\(w\mapsto F_w\) 单射。若 \(F_w=0\)，内壁单层势在 \(I\) 中为零，又由出射唯一性在外域为零，跳跃给 \(q_I(w)=0\)，Cauchy 唯一性给 \(w=0\)。

若 \(F_w\) 等于某个整 Helmholtz 解 \(p\) 在 \(I\) 上的限制，则外壁单层势在整个 \(O\) 中等于 \(p\)。由 (3)，\(p-S_I^+q_I(w)\) 是对应内总场，在夹层等于 \(w\)，在 \(O\) 外等于 \(p-S_O^+q_O(w)\)，恰给出匹配。反之，匹配使出射差经 Rellich 和唯一延拓在 \(O\) 外为零。内总场在外壁为零，限制到夹层给某个 \(w\)，且 \(p|_I=F_w\)。同样的表示适用于任意 \(u_g\)，在 \(I\) 中有 \(H_g=S_I^+\partial_{\nu_I}u_g\)。

令 \(w\) 为 \(u_g|_\Omega\) 在 \(\mathcal H\) 上的正交投影，\(e=u_g-w\)。对任何 \(m\)，
\[
 \|e\|_{L^2(\Omega)}\le C\|u_g\|_{L^2(\partial O)}. \tag{4}
\]
在完整模态空间的正交补上求解 \((-\Delta-k^2)v=e\)，两壁零迹。由固定谱隙和 Dirichlet 正则性，\(\|v\|_{H^2}\le C\|e\|_2\)。以齐次解 \(e\) 测试 Green 恒等式，内壁零迹，剩余边界项至多为 \(C\|u_g\|_{L^2(\partial O)}\|e\|_2\)，即得 (4)。在 \(V_\varepsilon\) 上，\(\|u_g\|_{L^2(\partial O)}\le\sqrt\varepsilon\|u_g\|_{L^2(B)}\)，非零向量时严格。吸收小项得
\[
 \|e\|_{L^2(\Omega)}\le C\sqrt\varepsilon\|w\|_{L^2(\Omega)},\qquad
 \langle g,D_\varepsilon g\rangle\le\|w\|_{L^2(B)}^2+
                C\sqrt\varepsilon\|w\|_{L^2(\Omega)}^2 . \tag{5}
\]
故 \(g\mapsto w\) 在该正谱空间上单射，\(\dim V_\varepsilon\le m\)。

## 3　双重分支的两侧球谐估计

匹配时 \(U\) 和 \(\overline U\) 在夹层线性独立。否则 \(U\) 经常数旋相后实值，唯一延拓至 \(I\) 的整个外域。沿射线 \(x=t\Re z\)，因 \(\Re z\perp\Im z,\ |\Re z|^2\ge1\)，有
\(U=e^{ikt|\Re z|^2}+O(t^{-1})\)，矛盾。故 \(m=2\) 时两者张满 \(\mathcal H\)，任意非空开集上的 \(M\) 均正定。

置 \(q=\partial_{\nu_I}U\)。由 \(U=p_z-S_I^+ q\) 知 \(\overline U\) 的出射表示对应整入射
\[
 p_{-\bar z}+(S_I^+-S_I^-)\bar q=p_{-\bar z}+H_h,\qquad
 h(\omega)=\frac{ik}{8\pi^2}\int_{\partial I} e^{-ik\omega\cdot y}\bar q(y)\,dS_y .
 \tag{6}
\]
系数来自球面积分 \(4\pi\sin(kr)/(kr)\)。\(h\) 光滑，且非零。否则 \(S_I^+q\) 的远场为零，内总场在外域即 \(p_z\)，不可能在内壁取零。

对 \(b\in\mathbb C^2\)，置
\[
 U_b=b_1U_1+b_2U_2,\qquad
 \rho_b=b_1\operatorname{ev}_z+b_2(\operatorname{ev}_{-\bar z}+h) ,
\]
相应整入射为 \(p_b\)。非实点的评价只作用在球面多项式的全纯延拓及显式指数核上，未假设在实球面上存在这样的分布。取实正交归一球谐 \(Y_{\ell a}\)，用同名齐次调和多项式延拓。定义 \(\Pi_N\rho\) 的系数为 \(\rho(Y_{\ell a})\)。由球谐加法公式，
\[
 a_N^2=\|\Pi_N\operatorname{ev}_z\|^2
    =\sum_{\ell=0}^N \frac{2\ell+1}{4\pi}P_\ell(z\cdot\bar z),\qquad
 \left\langle\Pi_N\operatorname{ev}_z,\Pi_N\operatorname{ev}_{-\bar z}\right\rangle
          =\frac{(-1)^N(N+1)}{4\pi}.
\]
后一式用的是 \(\bar z\cdot(-\bar z)=-1\)。加法公式按各变量解析延拓，亦可把虚部逐渐缩到零并调整实部长度。在实点 \(a_N=(N+1)/\sqrt{4\pi}\)。若 \(\sigma=\operatorname{arsinh}|\Im z|>0\)，则 \(z\cdot\bar z=\cosh(2\sigma)\)，且
\[
 P_\ell(\cosh u)=\frac1\pi\int_0^\pi
         (\cosh u+\sinh u\cos t)^\ell\,dt .
\]
将几何级数代入积分可得 Legendre 生成函数。\(u>0\) 时由被积函数的上界 \(e^{\ell u}\) 及 \(t=0\) 附近任意短固定区间的下界，得 \(\log a_N/N\to\sigma\)。光滑项截断后范数有界，故两种情形均有
\[
 \|\Pi_N\rho_b\|=(1+o(1))a_N |b| \quad\text{对所有 }b\text{ 一致}. \tag{7}
\]

两条互补估计为
\[
\begin{aligned}
 \|u_{\Pi_N\rho_b}-U_b\|_{L^2(B)}+
 \|u_{\Pi_N\rho_b}-U_b\|_{L^2(\partial O)}
      &\le e^{-N\log N+O(N)} |b|, \tag{8}\\
 \|\Pi_N(g-\rho_b)\|_2
      &\le e^{N\log N+O(N)}\|u_g-U_b\|_{L^2(\Omega)} . \tag{9}
\end{aligned}
\]
(8) 在包住两壁的大球上对指数核作 Taylor 展开。到 \(N\) 阶为止角多项式作用完全相同，尾项受阶乘控制。复点评价每阶至多付出固定指数代价，(7) 中截断密度增长也是至多指数级。固定阶空间导数同样成立，结合内障碍物外域解连续性即可。

(9) 记右侧场差范数为 \(\eta\)。内壁领圈内场差满足齐次方程和零迹，局部边界正则性给出内法向导数 \(L^2\) 范数至多 \(C\eta\)。由内壁单层表示，原点周围固定小球上 \(H_g-p_b=O(\eta)\)。其四维调和提升 \(e^{kt}(H_g-p_b)\) 用内点估计给出 \(\ell\) 阶偏导上界 \(C^{\ell+1}\ell!\eta\)。作用 \(Y_{\ell a}(\partial)\) 时得到相应角系数差乘 \((ik)^\ell\)。这里多项式系数绝对值和至多 \(C^{\ell+1}\)。事实上加法公式给球面上确界 \(O(\sqrt{\ell+1})\)，实极化公式给相应对称多线性型在单位向量组的上界为该确界乘 \(\ell^\ell/\ell!\)，多项式系数再乘的多项式展开系数之和为 \(3^\ell\)。对各项求和即得 (9)。

## 4　两个谱值与整个正谱部分

取 \(N_\pm\) 为距 \((1\pm1/\sqrt{\log A})L\) 最近的整数。由 \(\log L=\log A-\log(2\log A)\) 可知 (8) 中 \(N_+\) 的因子为 \(o(\sqrt\varepsilon)\)，(9) 中 \(N_-\) 的因子乘 \(\sqrt\varepsilon\) 为 \(o(1)\)。

用试探向量 \(g=\Pi_{N_+}\rho_b\) 和外壁零迹，得
\[
 \langle g,D_\varepsilon g\rangle=b^*Mb+o(1)|b|^2 .
\]
这给一个严格正的二维空间，由 (5) 正谱秩恰为二。反向取 \(g\in V_\varepsilon\)，把 \(w\) 写成 \(U_b\)，用 (5)、(9)、(7) 得
\(\|g\|_2\ge(1-o(1))a_{N_-}|b|\)。极小极大原理于是给出
\[
 \frac{\lambda_j(M)-o(1)}{a_{N_+}^2}
 \le\mu_j\le
 \frac{\lambda_j(M)+o(1)}{a_{N_-}^2},\qquad j=1,2.
\]
较小谱值的上界可取 \(b\) 垂直于 \(M\) 的一个最大特征向量。上式证明了 (2) 和 (1) 中两个谱值的极限。

实方向时，试探列 \(X=(\sqrt{4\pi}/L)\Pi_{N_+}(\rho_1,\rho_2)\) 与 \(E_L\) 的算子范数差为 \(o(1)\)，这里 \(\rho_1,\rho_2\) 表示两项基数据。只需用加法公式计算两种次数之间的球谐带能量，光滑修正经除以 \(L\) 后消失。\(E_L^*E_L\to I_2\)。置 \(P=L^2(D_\varepsilon)_+\)，有 \(\operatorname{tr}P\to4\pi\operatorname{tr}M\)。正部支配原算子，故由试探下界 \(E_L^*P E_L\ge4\pi M-o(1)I_2\)。换成 \(E_L\) 的正交归一化只损失 \(o(1)\)。总迹约束使该二维压缩趋于 \(4\pi M\)，其正交补上的压缩之迹趋零。正形式的 Cauchy–Schwarz 不等式给混合块范数趋零，从而得到 (1)。第二谱值极限严格为正，故两投影之差趋零。

过去的[原子通道变频律](../atomic-relative-phase-rate.md)在轴对称且有赤道镜面的分支改变频率，关注一个原子通道和一个光滑通道共存时的较小谱值。本节固定 \(k\) 与两壁，处理完整夹层重数二的两个奇异入射方向及整个正谱部分，算子的构造也不同。

## 5　任意重数的正谱秩与固定阶球谐像

本节起不假设有匹配，也不限定 \(m\)。结论与证明见[高重数 Danus 事实](../../experiments/danus/signed-runs/round9-high/f3149cdc4a3ff5c9.md)。

**正谱秩恰为 \(m\)。** 上界已由 (5) 给出。下界需要同时逼近夹层场和外壁迹。对任何 \(w\in\mathcal H\)，
\[
 (w,0)\in\overline{\{(u_g|_\Omega,u_g|_{\partial O}):g\in L^2(S^2)\}}
          ^{\,L^2(\Omega)\times L^2(\partial O)}. \tag{10}
\]
取按双线性积分消去右侧所有数据的 \((f,h)\)，在 \(I\) 外解
\[
 (-\Delta-k^2)v=f\mathbf1_\Omega+h\,dS_{\partial O},\qquad
 v|_{\partial I}=0,\qquad v\text{ 出射}.
\]
用体势、外壁单层势和使内壁为零的出射修正即可构造。体势局部 \(H^2\)，外壁上 \(v\) 的值迹连续，内减外法向导数跳跃为 \(h\)。对内障碍物在实方向 \(\xi\) 的单位平面波总场 \(u_\xi\)，Green 公式给
\[
 \int_\Omega f u_\xi\,dx+\int_{\partial O}h u_\xi\,dS=4\pi v^\infty(-\xi).
\]
事实上大球边界项为 \(v\partial_\nu u_\xi-u_\xi\partial_\nu v\) 的积分，两个出射场的配对消失，平面波配对给右侧。可先对光滑源证明，再用势的连续性传至 \(L^2\) 源。左侧对所有密度 \(g(\xi)\) 积分为零，由连续性处处为零。Rellich 给 \(v=0\) 于 \(O\) 外。其夹层两壁值迹均为零，在夹层中用任一 \(w\) 作 Green 测试得 \(\int_\Omega f w=0\)，证明 (10)。固定 \(\varepsilon\) 后同时逼近一组模态基。极限二次型在该基上为 \(B\) 中的正定 Gram 型，因此逼近充分好时得到 \(m\) 维严格正空间。结合上界，对充分小的 \(\varepsilon\) 有 \(\dim V_\varepsilon=m\)，包含 \(m=0\) 情形。

定义
\[
 \begin{split}
 T_N F&=\big((ik)^{-\ell}Y_{\ell a}(\partial)F(0)\big)_{\ell\le N},\qquad
 v_N(z)=\big(Y_{\ell a}(z)\big)_{\ell\le N},\\
 X&=E+\partial_1E+\partial_2E+\partial_3E .
 \end{split}
\]
取**任意使 \(T_{N-1}\) 在 \(X\) 上单射的固定 \(N\ge1\)**。这样的 \(N\) 存在。每个多项式都是齐次调和多项式乘若干次坐标平方和的线性组合。可在单项式正交、平方范数为 \(\alpha!\) 的内积下，逐次分解成 Laplace 算子的核与其伴随即乘以坐标平方和的像。在 Helmholtz 解上 \(\Delta=-k^2\)，所以全部球谐矩决定原点的全部偏导，进而决定 \(I\) 中的解。有限维空间 \(X\) 上取有限多个矩即足够。

在球谐系数空间中以 \(P_Y\) 表示到子空间 \(Y\) 的正交投影。则
\[
 \boxed{\quad \|P_{\Pi_N V_\varepsilon}-P_{T_N E}\|_{\rm op}
                          \le C_N\sqrt\varepsilon .\quad} \tag{11}
\]
事实上由 (5)、内壁法向导数估计和 (3) 中的内壁表示，对 \(g\in V_\varepsilon\) 有
\[
 \|\Pi_N g-T_N F_w\|\le C_N\sqrt\varepsilon\|w\|_{L^2(\Omega)} .
\]
这里 \(T_N H_g=\Pi_N g\)，只需在 \(I\) 的固定小球中比较 \(H_g\) 与 \(F_w\)。正谱秩恰为 \(m\)，故 \(g\mapsto w\) 是同构。取固定的 \(w\) 基参数化，这两组列向量对应的矩阵相差 \(O_N(\sqrt\varepsilon)\)，极限矩阵满列秩。套用投影公式 \(A(A^*A)^{-1}A^*\) 即得 (11)。\(m=0\) 时投影皆零。

这里用的是**截断后的像空间重新取正交投影**。直接压缩原投影 \(\Pi_N P_{V_\varepsilon}\Pi_N\) 会保留列长衰减，两种操作不可交换。亦不能先截断输入，再声称 (10) 仍适用。

## 6　恢复全部有向方向及误差界

定义归一化残差
\[
 R_\varepsilon(z)=
 \operatorname{dist}\left(\frac{v_N(z)}{\|v_N(z)\|},\,\Pi_N V_\varepsilon\right),
 \qquad
 R_0(z)=
 \operatorname{dist}\left(\frac{v_N(z)}{\|v_N(z)\|},\,T_N E\right).
\]
由 (11)，\(|R_\varepsilon-R_0|\le C_N\sqrt\varepsilon\) 在整个复二次曲面上一致。\(R_0\) 的零点集 \(Z\) 恰为全部匹配方向，且有限。离开各零点的任意给定邻域，\(R_0\) 有一致正下界，包含无穷远处。每个 \(z_0\in Z\) 附近存在整数 \(1\le s(z_0)\le\lfloor m/2\rfloor\)，使
\[
 \boxed{\quad c|z-z_0|^{s(z_0)}\le R_0(z)\le C|z-z_0|.\quad} \tag{12}
\]

**零点的辨认。** 令 \(B_j=(ik)^{-1}\partial_j\)，则 \(\sum_j B_j^2=1\)。对次数至多 \(N-1\) 的调和基元 \(Y\)，把 \(t_jY(t)\) 在 \(t\cdot t=1\) 上展开。由上节多项式分解，该系数行作用于 \(T_N F\) 得到 \(T_{N-1}(B_jF)\) 的对应分量，作用于 \(v_N(z)\) 得 \(z_jY(z)\)。故 \(T_N F=v_N(z)\) 且 \(F\in E\) 蕴含 \(T_{N-1}(B_jF-z_jF)=0\)。由单射性 \(B_jF=z_jF\)。最低次系数给 \(F(0)=1\)，因而 \(F=p_z\)。逆向显然，用 (3) 即得到匹配的充要性。

**稳定核的单块大小。** 置 \(E_0=E\)，递推
\[
 E_{a+1}=\{F\in E_a:B_jF\in E_a,\ j=1,2,3\}.
\]
有限步稳定在最大导数不变空间 \(E_\infty\)。在它上面，各 \(B_j\) 对易，依次分解成广义特征空间即可得共同广义特征块。每个非空块含共同特征向量，其特征值向量 \(z_0\) 满足 \(z_0\cdot z_0=1\)，特征函数与 \(p_{z_0}\) 成比例。反之每个匹配方向都给这样的特征向量。因此全部块参数恰为有限集 \(Z\)。

令 \(s(z_0)=s\) 为该块维数。其上 \((B_j-(z_0)_j)^s=0\)，故场都为 \(p_{z_0}P(x)\)，其中 \(P\) 为多项式。去掉指数因子后每个坐标的 \(s\) 阶导数均为零，局部 Taylor 展开给出多项式，再延拓到 \(I\) 即可。它们是整 Helmholtz 解，由 (3) 均给物理匹配的整入射。对应夹层模态子空间与自身共轭交为零。否则由唯一延拓到整个 \(I\) 的外域，两个非零模态的入射部分满足
\[
 P_1(x)e^{ikz_0\cdot x}-\overline{P_2(x)}e^{-ik\bar z_0\cdot x}
               =O(|x|^{-1}) \qquad (x\in\mathbb R^3,\ |x|\to\infty).
\]
取实单位射线 \(n\)，满足 \(\Re z_0\cdot n\ne0\)，虚部非零时还要求 \(\Im z_0\cdot n<0\)，并避开两个多项式最高齐次项的零点。可用的射线含开片。沿射线除以共同的实增长因子及两多项式最高次数对应的幂，得到一或两个不同实频率的非零振荡和趋于零，长区间均方与此矛盾。于是 \(2s\le m\)。这里单独比较一个广义块及其共轭，未对所有互为反足的块同时作维数翻倍。

**局部幂界。** 固定 \(X\) 上的范数。上界由归一化测试向量的光滑性得出。取 \(F\in E\) 使 \(T_NF\) 是 \(v_N(z)\) 的最佳逼近。\(z_0\) 邻域中未归一化的向量有界，故误差为 \(O(R_0(z))\)。由常数项及单射性，\(\|F\|\) 有上界并远离零。上一段的移位公式给
\[
 \|(B_j-z_j)F\|\le C R_0(z) .
\]
对 \(a\) 归纳有 \(\operatorname{dist}(F,E_a)\le C_a R_0(z)\)。若已经到 \(E_a\)，取其中最近的 \(F_a\)。因 \(z\) 有界、各 \(B_j:E\to X\) 有界，三个 \(B_j F_a\) 到 \(E_a\) 的距离均为 \(O(R_0(z))\)。固定映射 \(E_a\to(X/E_a)^3\) 的核为 \(E_{a+1}\)，这就给出下一步估计。故可把 \(F\) 换成 \(E_\infty\) 中范数仍远离零、误差同阶的近似特征向量。在其余每个广义块上，至少有一个 \(B_j-z_j\) 在此邻域一致可逆。用固定的分块投影可知这些分量为 \(O(R_0(z))\)。剩余 \(z_0\) 块上的分量 \(G\) 范数远离零。用
\[
 (B_j-(z_0)_j)^s-(z_j-(z_0)_j)^s
\]
作幂差分解，首项在该块为零，分解中含 \(B_j-z_j\)，其余因子有界。故 \(|z_j-(z_0)_j|^s\|G\|\le C R_0(z)\)，证明 (12)。

**无穷远分离。** 将各 \(t_j^N\) 展开为至多 \(N\) 阶球谐，得 \(\|v_N(z)\|\ge c_N|z|^N\)。当 \(|z|\to\infty\)，归一化向量在截至 \(N-1\) 阶的投影趋零。由 \(T_{N-1}\) 的单射性，\(T_N E\) 的单位球面没有这样的极限点，有限维紧性给出无穷远分离。余下有界区域离开零点邻域后同样由紧性得到结论。

因此在任一给定模型上，若取充分大的固定 \(C'\)，阈值 \(R_\varepsilon\le C'\sqrt\varepsilon\) 保留所有真正的方向，每个保留下来的候选都在某个真实零点 \(z_0\) 的 \(O(\varepsilon^{1/(2s(z_0))})\) 邻域中。只在实球面上检验则只保留实匹配方向。没有实匹配方向时，实球面残差有一致正下界。

## 7　双重分支中的有向恢复与证据范围

若 \(m=2\) 且存在实匹配 \(d\)，第 3 节给 \(E\) 的两列整入射为 \(p_d\) 与 \(p_{-d}+H_h\)。其中 \(h\ne0\)。任何另一个实单位方向 \(e\) 若也匹配，须有
\[
       \delta_e\in\operatorname{span}\{\delta_d,\delta_{-d}+h\}.
\]
理由是整入射相同使全部球谐矩相同，进而有限测度相同。光滑项与原子项分离，第二列系数只能为零，故 \(e=d\)。第一节的移动核只定位了无向轴，第 6 节的固定次数投影还保留了光滑修正的方向信息。因 \(s(d)=1\)，实方向上有
\[
 R_\varepsilon(d)\le C\sqrt\varepsilon,\qquad
 R_\varepsilon(e)\ge c|e-d|-C\sqrt\varepsilon \quad(e\in S^2).
\]
故取任意极小点即可给出 \(O(\sqrt\varepsilon)\) 的有向误差界，不依赖两个主谱值是否相等。这是上面两项结论的书面推论，未另作独立审稿。

第 1 至 4 节的[审稿回执](../../experiments/danus/signed-runs/round9-double/receipt.json)和第 5 至 6 节的[审稿回执](../../experiments/danus/signed-runs/round9-high/receipt.json)均为 Danus 的独立 AI 审稿，分别为 `088f576b97cb5f90` 与 `44ff8244b8145a61`，未作 Lean 内核验证。次数 \(N\) 由固定模型决定，文中没有统一的几何无关界，亦未控制从有限精度观测中提取全部正谱空间的条件数。已知正谱秩本身不能推出匹配。要据此排除原题中的严格嵌套反例，仍须证明对一切允许的共振模型，实球面上不存在残差零点，或者另行找到与 (1) 必然冲突的物理约束。
