# 第六轮　由真实内壁迹和外壁支撑差给出四维差项下界

[本轮报告](round-six.md) · [第三轮四维差项](round-three-gap.md) · [第五轮压力检验](round-five-gap.md) · [复轴截断](round-six-tube.md) · [Lean 标量步骤](../../InverseScattering/AxialSourceBarrier.lean)

## 1　不要求压力满秩的检验

固定 \(I\Subset O\)，沿用原题的几何假设。先容许入射为
\(p(x)=e^{ikz\cdot(x-x_0)}\)，\(z=X+iY,\ z\cdot z=1,\ x_0\in\bar I\)。
假设 \(I\) 外域的真实 Helmholtz 解 \(U\) 在两壁上都为零且 \(U-p\) 出射。这里的“真实”只说明方程与两壁、出射条件均精确满足。原题另要求 \(Y=0,\ X=d\)。记
\[
 \begin{split}
 D&=\operatorname{diam}\bar I,\qquad
 M_0=\frac1{4\pi}\int_{\partial I}|\partial_{\nu_I} U|\,dS,\qquad R=2\sqrt2 M_0,\\
 H&=\min_{e\in S^2}\max_{\substack{n\in S^2\\ n\perp e}}
                            (h_O(n)-h_I(n)),\qquad
 L(a)=\frac{a^3}{8\sqrt2(D+a)^2},\\
 b&=\frac{\max\{0,\min\{\log 2,\ \log(H/(\sqrt2 M_0))+kL(H)\}\}}{k(D+R)} .
 \end{split}
\]
支撑差至少为两壁距离，大圆上的最大值随方向连续，故 \(H>0\)。Cauchy 唯一性及入射沿 \(X\) 方向不衰减给 \(M_0>0\)。则
\[
                    |\Im z|\ge b.                                          \tag{1}
\]
若知道 \(X\) 的方向，可用该方向对应的横向最大支撑差 \(H_0\) 代替 \(H\)。

在完整夹层实重数 \(m=2\)、微分稳定维数 \(r=1\) 时，令 \(w_j\) 为同一对实夹层模态，\(F\) 为外壁 Neumann 迹的出射单层势行，\(c\) 为使 \(Fc\) 张成稳定线的任一非零系数。无需先提取指数方向，就能计算
\[
             M_0=\frac{\int_{\partial I}
                  |c_1\partial_{\nu_I}w_1+c_2\partial_{\nu_I}w_2|\,dS}
                             {4\pi |(Fc)(x_0)|}.
\]
稳定线给出纯指数，分母非零。两壁拼接给出上节的 \(U\)，在夹层恰为 \(c^T w/(Fc)(x_0)\)。分子使用**同一系数向量**。在选取 \(x_0\) 时可最大化 \(|Fc|\) 以减小 \(M_0\)。方向为实时归一化仅差单位相位。

用第三轮原记号 \(M\) 表示无迹、可逆的三阶实对称校准矩阵，\(\tau\) 为该轮非零标量，\(G_*\) 为四维半正定型 \(\mathfrak g\) 在单位球面的最大值。因 \(|X|^2=1+|Y|^2\)，由第三轮式和 (1)
\[
 \boxed{\displaystyle
         G_*\ge 2|\tau|\,b^2(1+b^2)
                           \frac{s_{\min}(M)^2}{\|M\|_F^2}.}              \tag{2}
\]
只在 \(H e^{kL(H)}>\sqrt2 M_0\) 时得到严格正性。此检验不需要压力矩阵可逆，也不要求两模态辐射独立。它不证明这些条件与受限的稳定线可以同时实现。没有找到一个原先未排除、又满足全部稳定线条件的具体双壁使右侧严格为正。

## 2　为何复方向不能直接用实入射的无界平面

取 \(e=X/|X|\)，则 \(Y\perp e\)。令 \(P\in e^\perp,\ \delta=\operatorname{dist}(P,\pi_e\bar I)\)，复轴参数 \(s+it\)。采用[实方向证明](round-six-tube.md)中的 \(K=\bar I\)、两种核符号、同一平方根和 \(\min|Q_y|\ge\delta^2/2\)。把两入射分别换成 \(p\) 和 \(e^{-ik\bar z\cdot(x-x_0)}\)。两者的大模长为
\[
                      \exp(k|X|\,|t|-kY\cdot(P-\pi_e x_0)).
\]
横向因子在无界平面上可以任意小，原论证的紧性丢失。只在 \(0<\delta\le R\) 上进行延拓。此时 \(|P-\pi_e x_0|\le D+R\)，置 \(A=e^{k|Y|(D+R)}\)。公共根必满足
\[
       1\le\frac{A}{4\pi}\int_{\partial I}
         \frac{e^{-k(|t|-|\Im r_y|)}}{|r_y|}\,|\partial_{\nu_I}U|\,dS .
\]
假设 (1) 用 \(H_0\) 时失败，则
\[
               A<2,\qquad \sqrt2 M_0 A < H_0 e^{k L(H_0)} .
\]
于是所有截断区公共根均有 \(\delta\le\sqrt2 M_0 A<R\)，特别是在外圈 \(\delta=R\) 连实零迹也不可能。由于 \(\pi_e\bar O\) 连通且包含 \(\pi_e\bar I\)，若达到或越过外圈，就在外圈有一条实直线，其上 \(\bar O\) 的最后一点产生正实根，矛盾。故整个投影均在圈内，\(H_0<R\)。

取最大化的 \(n\)，选略小于 \(H_0\) 的 \(a>0\) 保持 \(a e^{kL(a)}>\sqrt2 M_0 A\)。在
\[
                      n\cdot P>h_I(n)+a,\qquad \delta<R
\]
内，平方根截断面上的虚部损失至少为 \(L(\delta)\)，故截断等号仍不可能。选取包含外体该支撑点投影的连通分支。紧性和局部结式论证完全适用，因为此处横向参数有界，某个源点上 \(|r_y|\le M_0 A\) 也使轴参数有界。外体内部投影给出开集，同步根的投影必覆盖此分支。然而从支撑点投影沿 \(n\) 射出，在首次碰到外圈之前始终处于这个分支，\(\delta\) 可任意接近 \(R\)。这与统一的严格上界 \(\sqrt2 M_0 A<R\) 矛盾。由单调性降到 \(H\)。

## 3　缺口和形式化范围

若稳定指数实，则必要条件为 \(H e^{kL(H)}\le\sqrt2 M_0\)，变成指定方向时还可用 \(H_d\)。薄间隙下这很可能没有约束力。内壁总变差抹去了相消，[球面的截断面对照](round-six-tube.md#5零宽度推广的反驳)已经说明不能盲目外推。应检查能否沿真正到达截断面的公共零点保留两种符号的相位关系。

Lean 的 axialSource_imaginary_lower 只将外圈或支撑阈值失效的二选一转成对数下界，axialSource_gap_lower 只做非负乘积比较。归一化、双壁匹配、延拓、原第三轮的解析输入继续依赖书面证明。

[首次退回](../../experiments/danus/signed-runs/round6-imaginary/original/verification.json)指出送审稿误称三阶校准矩阵为二次求值映射，且混用了 \(T\)。[修订后的入图事实 e8bb99addeaeac56](../../experiments/danus/signed-runs/round6-imaginary/e8bb99addeaeac56.md)显式定义了原矩阵 \(M\)、边界算子 \(T\) 和完整二模态前提。[复核](../../experiments/danus/signed-runs/round6-imaginary/verification.json)已通过。入图稿的 \(G,m\) 分别对应本页的 \(G_*,M_0\)。
