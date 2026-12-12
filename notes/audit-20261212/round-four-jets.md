# 第四轮主线　两壁未积分的全部微分迹

[第四轮研究报告](round-four.md) · [第三轮四维差项](round-three-gap.md) · [旋转与轴向微分](round-four-cylindrical.md) · [真实二重对照](round-four-control.md)

## 1　只用同一对相位

设 \(I\) 非空、有界、光滑、连通，外域 \(X\) 连通。令 \(k>0\)，\(z\in\mathbb C^3,\ z\cdot z=1\) 为双线性约束，\(U=e^{ikz\cdot x}+s\) 是 \(X\) 中的 Helmholtz 总场，散射部分出射，壁上总场为零。物理方向只指 \(z=d\in S^2\)。下文也测试复指数，因为若一种论证对两者同样成立，就不能用它直接区分第三轮的零型和秩一型。

令 \(L\subset X\) 是任一有界连通 Lipschitz 室，\(U|_{\partial L}=0\)，记 \(w=U|_L\)，\(m_L\) 为该室 \(H^1_0\) 中全部弱 Dirichlet 本征函数的复维数。严格嵌套取 \(L=O\setminus\bar I\)。横交时在[充填体的每一室](round-two-crossing.md)分别取相应障碍物的物理总场。这里没有对其他角点本征模态假定高阶可微。

设
\[
 R_N=\mathbb C[\xi_1,\xi_2,\xi_3]_{\le N}/
 \big((\xi\cdot\xi+k^2)\cap\mathbb C[\xi_1,\xi_2,\xi_3]_{\le N}\big),
 \quad
 B_N(P,Q)=\gamma_{\partial L}\{P(\partial)w+Q(\partial)\bar w\}.
\]
分母中的括号代表主理想。每个算子在体内作用，再取值。严格嵌套时 \(\gamma\) 同时收集两壁，保留每个点和每个分量。在光滑面上，法向坐标中的 Helmholtz 方程能解出二阶法向导数，反复求导即可从零迹和 Neumann 迹及其切向导数恢复一切阶。两端使用同一组系数。

**定理。** 对全部 \(N\ge0\)，
\[
 \operatorname{rank}_{\mathbb C} B_N\ge 2(N+1)^2-m_L,\qquad m_L\ge2.
\]
\(m_L=2\) 时等号成立，核恰为常数对，且可用该室任何实基代替 \(w,\bar w\)。在严格嵌套中，对每一张壁单独计算 \(P\mapsto\gamma P(\partial)w\)，核也恰为常数，后一句不限重数。高重数时必须测试物理相位平面，随意挑两个模态失败不足以排除匹配。

## 2　从无穷远到完整的核

若 \(P(\partial)w+Q(\partial)\bar w\) 在室中一小块为零，解析延拓使等式在 \(X\) 成立。先在无穷远分离入射项。写 \(z=a+ib\)，\(a\cdot b=0,\ |a|^2=1+|b|^2\)。取
\[
 \omega=(a-b)/|a-b|,\quad \lambda=ka\cdot\omega>0.
\]
共轭波和原波同乘 \(e^{-kr b\cdot\omega}\ge1\)。除去此因子，得到
\(P(ikz)e^{i\lambda r}+Q(-ik\bar z)e^{-i\lambda r}=O(1/r)\)。
沿 \(\lambda r=2\pi n\) 与 \(2\pi n+\pi/2\) 取极限，两个系数各自为零。首稿误把共轭当成了衰减方向相反的波，[首审退回](../../experiments/danus/signed-runs/round4-jets/original/verification.json)后已改正。

散射远场 \(A\) 在非空开片上非零，否则 Rellich、连通性及壁上指数非零给出矛盾。外球 Green 表示中去掉 \(e^{ikr}/r\) 的核在 \(1/r=0\) 附近光滑，任意固定次微分可逐项作首阶展开。余下等式乘 \(r\) 得
\[
 e^{ikr}P(ik\omega)A(\omega)+e^{-ikr}Q(-ik\omega)\overline{A(\omega)}
 =O(1/r).
\]
用频率 \(k\) 再做一次分离。由实解析性两个符号都在整张 \(ikS^2\) 上为零。按 \(\xi_3\) 除以首一的 Helmholtz 符号，余项 \(a_0(\xi_1,\xi_2)+\xi_3a_1(\xi_1,\xi_2)\) 在开圆盘上对应的两支都为零，所以两多项式为零。余项次数计数给 \(\dim R_N=(N+1)^2\)。

故体内合成映射单射。迹核经它嵌入 \(m_L\) 维本征空间，常数对已经占去两维。物理总场在自身光滑壁直至边界可微，限制到室内的每个固定阶导数都属 \(H^1\)，这里使用了 Lipschitz 零迹刻画。二重时换基只把符号对乘一个可逆常矩阵。单壁单相位的证明则从 \(P(\partial)U\) 减去 \(P(ikz)U\)，差为该壁外部的出射零迹解，故为零。再用合成单射即可。

## 3　如何读取结果

例如 \(m_L=2,N=1\)，在两壁同时观察的六列 \(\nu_j q_\ell\) 必线性无关，其中 \(q_\ell\) 是模式 \(\ell=1,2\) 的法向迹。反例搜索中，若两张壁上都满足
\[
 (a\cdot\nu)q_1+(b\cdot\nu)q_2=0
\]
且 \(a,b\) 不全为零，则排除匹配。\(N=2\) 的独立列数为 16。对一个固定候选，只需对它自身的 Cauchy 数据检查这些关系。很小的奇异值不能代替精确秩降。

本定理对复方向同样成立。因此在 \(m=2,r=1\) 时它本身已被稳定线的存在蕴含，不能再把它算成证明 \(\mathfrak g\ne0\) 的进展。[另一个检验](round-four-cylindrical.md)使用实入射模长一，适用边界不同。

[Danus 复审事实 7448d74a6d0b2930](../../experiments/danus/signed-runs/round4-jets/7448d74a6d0b2930.md) · [回执](../../experiments/danus/signed-runs/round4-jets/receipt.json) · [Lean 4 代码](../../InverseScattering/TwoWallDifferentialRank.lean) · [七项公理检查](../../experiments/devcloud/20261212T043022Z-0f681c0f/lean-target-axioms.log)。Lean 覆盖合成单射之后的核和秩，包括无限维中间空间。上述解析延拓、远场分离、商空间维数和迹正则性是书面证明。
