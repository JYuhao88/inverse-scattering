# 第 457 轮　修正实相与真正夹层辐射像相交的法导代价

[第 446 轮反查](false-446.md) · [第 445 轮临界圆](circles-445.md) · [第 443 轮](balance-443.md)

固定 \(k=1\)（空间已按波数缩放），球概率面积，实 \(d\) 单位，\(|\xi|=1\)，
\[
 h(x)=\Re(\xi e^{id\cdot x})+H_g(x),\qquad
 H_g(x)=\mathbb E\,g(\theta)e^{i\theta\cdot x},\qquad
 g(-\theta)=\overline{g(\theta)} .
\]
这是反足比例分支的一份实相。只对实际匹配的必要条件作反查。取 \(0<r_1<r_2\) 固定，严格嵌套 \(I\Subset O\)，原点在 \(I\)，两壁分别满足 \(||x|-r_i|\le\epsilon\)。不要求径向图、法向或面积控制。置
\[
   L_*=\log(1/\epsilon)/\log\log(1/\epsilon).
\]
结论中的极限沿 \(\epsilon\downarrow0\)，方向及相位均允许变动。

## 1　一壁零迹的球谱下界

任一壁上 \(h=0\) 即有
\[
                     \liminf \|g\|_2/L_*\ \ge 1/\sqrt2 .             \tag{1}
\]
证明。每条径向射线交壁，故在该半径 \(R=r_i\) 的球上
\(\|h(R\,\cdot)\|_\infty\le\epsilon(1+\|g\|_2)\)。用概率面积实正交归一球谐，记入射实相的角测度为
\(\alpha=(\xi\delta_d+\bar\xi\delta_{-d})/2\)。第 \(l\) 阶系数向量用下标 \(l\)，有
\[
 \| \alpha_l\|^2=(2l+1)
  \begin{cases}(\Re\xi)^2,&l\text{ 偶},\\(\Im\xi)^2,&l\text{ 奇}.\end{cases}
 \quad
 h(R\,\cdot)_l=i^l j_l(R)(\alpha_l+g_l).
\]
故 \(\|\alpha_{\le L}\|^2=L^2/2+O(L)\) 一致。固定 \(0<\eta<1\)，取 \(L=\lfloor(1-\eta)L_*\rfloor\)。由 [NIST 10.53.1](https://dlmf.nist.gov/10.53#E1) 和阶乘估计，充分大的固定 \(l_0\) 至 \(L\) 有
\(|j_l(R)|\ge\exp[-L\log L-O(L)]\ge\epsilon^{1-\eta/2}\)。
因此
\[
 \|g\|_2\ \ge\ L/\sqrt2-O(1)-\epsilon^{\eta/2}(1+\|g\|_2).
\]
整理后令 \(\eta\downarrow0\) 得 (1)。无需假设 \(g\) 的范数增长上限或固定的球内谱隙。

## 2　两壁同时取自一份壳模时的高阶消除

设 \(w\) 是夹层实 Dirichlet 临界模，两壁均按实体外向记 \(q_i=\partial_{\nu_i}w\)，置
\[
 Q=(\|q_1\|_{1}+\|q_2\|_1)/(4\pi),\qquad
 y=\widehat q_1/(4\pi)=\widehat q_2/(4\pi)
\]
于单位球。对一切充分大 \(l\) 一致有
\[
                 \|y_l\|_2\le \epsilon Q (C/l)^l .                    \tag{2}
\]
常数依赖两半径，不依赖形状复杂度。关键是同时使用两种径向解。记 \(b_l\) 为球 Neumann 函数（常记 \(y_l\)），\(Y_l\) 为球谐整列，\(U_i=(4\pi)^{-1}\int q_iY_l(\widehat x)\)。由 \(j_l Y_l,b_lY_l\) 在闭夹层邻域正则，用 Green 公式分别得到两壁加权积分相等。由 [NIST 10.53](https://dlmf.nist.gov/10.53) 的两份级数和[导数递推](https://dlmf.nist.gov/10.51)，在固定正紧区间内
\[
 j_l(t)=\frac{t^l}{(2l+1)!!}(1+O(1/l)),\qquad
 b_l(t)=-\frac{(2l-1)!!}{t^{l+1}}(1+O(1/l)).
\]
两函数的导数均至多 \(Cl\) 倍自身模。归一化第一等式除 \(j_l(r_2)\)，第二等式除 \(b_l(r_1)\)。以 \(O_v(s)\) 表示欧氏范数至多常数乘 \(s\) 的向量，得
\[
 \begin{split}
 U_2-\frac{j_l(r_1)}{j_l(r_2)}U_1&=O_v(\epsilon l^{3/2}e^{Cl\epsilon}Q),\\
 U_1-\frac{b_l(r_2)}{b_l(r_1)}U_2&=O_v(\epsilon l^{3/2}e^{Cl\epsilon}Q).
 \end{split}
\]
用到 \(|Y_l|=\sqrt{2l+1}\)，两非对角比均指数小。故 \(U_i\) 也服从同一余量界。用内壁 \(j_l\) 加权积分恢复远谱（相位 \((-i)^l\)），将多项式和指数因子吸收入 \(C^l\) 即得 (2)。不用把临界模随几何微分。

## 3　夹角、光学与法导的必要增长率

记 \(E\) 为夹层实临界空间，按体积 \(L^2\) 赋范，\(B=GE\) 为上述 \(w\mapsto y\) 的像，球谱取反足 Hermitian 实 Hilbert 空间。只要内壁 \(h=0\)，对 **全部** \(y\in B\) 有
\[
               \langle y,g\rangle=-\Re(\bar\xi y(d)).                 \tag{3}
\]
直接在该壁对 \(q_1 h\) 积分即可。若 \(g\in B\)，这包括光学等式。这里只检验像条件，不先假设另一相压力。

设沿某列 \(\|P_Bg\|\ge\gamma\|g\|\)，\(0<\gamma\le1\)。取 \(y=P_Bg/\|P_Bg\|\) 并任取原像 \(w\)。固定 \(0<\eta<\gamma\)，以 \(L=\lfloor(\gamma-\eta)L_*\rfloor\) 切谱。由 (3) 和 (1) 左边至少 \((\gamma/\sqrt2-o(1))L_*\)，右边低段模至多 \(\|\alpha_{\le L}\|\le L/\sqrt2+O(1)\)，由 (2) 右边高段模至多
\[
      \epsilon Q\sum_{l>L}\sqrt{2l+1}(C/l)^l
           \le \epsilon Q\exp(-L\log L+O(L)).
\]
故 \(\liminf\log Q/\log(1/\epsilon)\ge 1+\gamma\)，用到了 \(\eta\) 任意小。特别 \(g\in B\) 时下限至少 **2**，对单位像的所有原像均如此。直接取 \(Gw=g\) 也有同一下限，因 (1) 保证其范数最终大于一。

## 4　免面积控制与最小奇异值

在夹层 \(W\) 内有
\[
      4\pi Q\le\int_W|w|\le |W|^{1/2}\|w\|_{L^2(W)} .                \tag{4}
\]
对正则值 \(t\downarrow0\) 在 \(\{w>t\}\) 积分 \(-\Delta w=w\)，得 \(\int_{w=t}|\nabla w|=\int_{w>t}w\)。在壁上朝夹层的内导数至少 \(\delta>0\) 的紧集上，沿内法线取第一交点，紧性及隐函数定理给趋向原壁的 \(C^1\) 局部图，且在薄管内无重计。限制左边至这些图并取极限，再令 \(\delta\downarrow0\)，即控制正向部分。对 \(-w\) 重复即得 (4)。每个域单独取极限，无须统一管半径。

因此上一节原像的体积范数同样有指数下限 \(1+\gamma\)。设 \(s_+\) 为 \(G|_E\) 的最小正奇异值，零像时约定 \(+\infty\)。若 \(s_+\gtrsim\epsilon^a\)，取最小范数原像即得
\[
   \limsup\frac{\|P_Bg\|}{\|g\|}
           \le \min\{1,\max(0,a-1)\}.
\]
尤其降秩至一阶仍迫夹角趋于直角。增长条件是必要条件，小奇异值本身不给匹配。与[近球物理稳定性](rough-176.md)分开计数。本轮处理只满足一实相壁值和壳谱约束的放宽问题，无须散射解的先验界。任意固定远离双球的几何，及完整一般情形均未决。
