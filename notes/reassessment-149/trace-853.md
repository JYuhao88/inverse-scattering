# 第 853 轮　单束真场的球迹失控必须激发首模以外的共振

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [642 形状常数](scale-642.md) · [643 小开口](second-643.md) · [851 真单束](array-851.md) · [852 两壁等复通量](equal-852.md)

**待审纸笔定理。** 先平移到任意指定中心，长度乘波数，场除掉常入射相位。以下 \(k=1\)，\(p=e^{id\cdot x},\ u=p+V\) 是合法 \(I\) 的真实总场，\(V\) 出射。给定 \(0<a<b<c,\ \eta>0\)。若
\[
 I\subset B_a,\qquad
 \inf_{j\ge2}|\lambda_j(B_c\setminus\bar I)-1|\ge\eta,             \tag{1}
\]
Dirichlet 根按重数计，则
\[
 \|u\|_{L^1(S_b)}+\sup_{|x|\ge2b}|x|\,|V(x)|\le C(a,b,c,\eta).   \tag{2}
\]
一致性涉及所有方向、拓扑、曲率和极细通道。首根任意贴近一或等于一均允许，(1) 甚至允许若干更高根低于 \(1-\eta\)。

## 一　外侧紧化只需绝对一次积分

设 \(t=\|u\|_{L^1(S_b)}\to\infty,\ U=u/t,\ f=U|_{S_b}\)。在球上记 \(T\) 为出射外解沿增径的 DtN，记 \(g=(\partial_r-T)p\)。这是固定球上的算子，\(g\) 一致光滑。因内壁真实零迹，Green 恒等式给
\[
 0=\Im\int_{S_b}\bar f(Tf+g/t),\qquad
 \sum_{\ell,m}\frac{|f_{\ell m}|^2}{b^2|h_\ell^{(1)}(b)|^2}
 \le \|g\|_\infty/t .                                          \tag{3}
\]
使用面积正交规范。乘子为 \(h_\ell^{(1)\prime}(b)/h_\ell^{(1)}(b)\)，虚部来自球 Bessel 的 Wronskian。每一件的球迹光滑，无需其高阶范数一致。固定球谐系数逐一趋零，而 \(\|f\|_1=1\)，故 \(f\,dS\rightharpoonup0\) 对所有连续测试成立，特别是常数测试。

外球 Dirichlet 解算子在任意远离球面的外紧集上对此收敛给出各阶一致收敛。具体地，出射 Green 表示对数据 \(F\) 使用 \(\partial_{\nu_y}\Phi(x,y)\) 与 \(\Phi(x,y)\) 配对 \(F,TF\)，后者把 \(T\) 转置到光滑核上。固定球乘子至多线性增长，故所得核及各阶 \(x\) 导数在这些紧集上构成 \(C(S_b)\) 的紧族。对 \(|x|\ge2b\)，核乘 \(|x|\) 后仍一致有界，因 \(|x|\Phi\) 的每个固定阶 \(y\) 导数都有界。取 \(F=f-p/t\)，得
\[
 U\longrightarrow0\quad\text{在 }b<|x|<\infty\text{ 局部 }C^\infty.
\]
同一表示直接给 \(\sup_{|x|\ge2b}|x|\,|V|\le C_b(1+t)\)。

## 二　首模不能独自隐去常数分量

选固定实截断 \(\chi\)，在 \(\bar B_{b+\delta}\) 上一，支撑紧含于 \(B_c\)。对 \(D=B_c\setminus\bar I\)，
\[
 v=\chi U\in H^1_0(D),\qquad
 R=(-\Delta-1)v=-2\nabla\chi\cdot\nabla U-(\Delta\chi)U=o_{L^2}(1).
\]
取实非负单位首模 \(\phi\)，写 \(v=z\phi+e,\ e\perp\phi\)。谱展开给
\[
 \|e\|_2\le\eta^{-1}\|R\|_2,\qquad
 \|(-\Delta-1)e\|_2\le\|R\|_2 .
\]
这里绝不需要界定 \(z\)。在 \(S_b\) 两侧的固定无障碍球领，内点 \(H^2\) 估计和迹定理给 \(\|e\|_{L^1(S_b)}=o(1)\)。但
\[
 1=\|f\|_1\le \|e\|_1+\|z\phi\|_1
   =\|e\|_1+\left|\int_{S_b}(f-e)\right|=o(1),
\]
范数均在球上。矛盾。此处选 \(L^1\) 归一化免去变域首模下界及 Harnack 常数。取稍小中间半径先作此证明再外推，还得原球上一切固定阶一致界。

## 三　两分支共有的推论

令 \(\alpha\in(\pi,3\pi/2)\) 满足 \(\tan\alpha=\alpha\)。球上分离变量给 \(\lambda_2(B_c)=(\alpha/c)^2\)，因为径向第二零点 \(2\pi\) 较大，首个一次角模的首根为 \(\alpha\)，更高角模的径向能量严格增加。故若 \(a<\alpha\)，取 \(a<b<c<\alpha\) 即由极小极大得 (1)。还原长度，对任意中心 \(y\) 有
\[
 k\sup_{x\in I}|x-y|\le a<\alpha,\qquad
 u_I^\infty=u_O^\infty
 \quad\Longrightarrow\quad
 k\sup_{x\in O}|x-y|\le C_*(a).
\]
取 \(O\) 最远点，如果它超出 \(2b\) 和 (2) 远区系数，则沿外径射线属于无界公共外域的闭包，另一场在此为零，故 \(|V|=1\)，矛盾。无需将等场延及口袋。更一般，任何有界归一半径 \(a\) 下，若同测另一件的归一半径发散，则对**每个固定** \(c>a\)，有 \(\inf_{j\ge2}|\lambda_j(B_c\setminus\bar I)-1|\to0\)。

[642](scale-642.md) 控制两固定相似类的直径比，大尺度用形状常数。[643](second-643.md) 对贴球且小开口的有界频带有更细的一侧首根窗。本轮允许与辅助外球完全分离，结论为真场远区一致界及同测最远点界，不给两件相近尺度时的排除，也不声称阈值最优。非真出射多极没有 (3) 的齐次内壁功率条件。两壁通量虽能按 852 精确相等，真场要在远处抵消整束却必须突破 (2)。

独立复核检查了以二次范数归一化再用固定球领 Harnack 链的版本。本稿改用一次范数，保留同一光滑核紧化和正首模论证。
