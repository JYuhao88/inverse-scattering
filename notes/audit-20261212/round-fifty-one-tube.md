# 第五十一轮　逐高度的实功分配与稀疏直管的单波唯一性

[本轮报告](round-fifty-one.md) · [第 49 轮的隐藏场代价](round-forty-nine-oscillation.md) · [第 46 轮的短程强制性](round-forty-six-channel.md) · [依赖图](index.html#f81f2533f1a61180)

## 1　定理

两体都是三维非空有界连通光滑域，各自外域连通。取任意给定的 \(k>0\)，以下长度都已乘 \(k\)。对同一束 \(p=e^{id\cdot x}\)，\(d\) 为实单位向量，两总场均有零 Dirichlet 迹，散射修正满足 Sommerfeld 条件。设已知两个复远场在全部观测方向相同。

给定 \(B>0\)，有仅依赖于 \(B\) 的 \(c\in(0,1/2),\eta_0>0\)。若在某组直角坐标 \(x=(X,t)\in\mathbb R^2\times\mathbb R\) 中，参考体 \(D\) 的轴向跨度为 \(L\)，并且
\[
 \bar D\subset\{|X|\le B\},\qquad
 \operatorname{cap}(\partial D\cap\{|t-m|\le2\})\le\eta\le\eta_0
 \quad(m\in\mathbb Z),\qquad \eta>0 ,
\]
其中容量采用牛顿核 \(1/r\)，则
\[
 \boxed{\quad b^2 L\le e^{c/\eta}(2+L)^c,\qquad b=|d'|,\quad d=(d',d_3)
             \quad\Longrightarrow\quad D=O.\quad}                     \tag{1}
\]
对比较体 \(O\) 不加尺寸、形状、嵌套、横交或陷获条件。定理适用于精确轴向的任意长度。常数尚未数值化。

例如固定 \(B\)，取充分小的管半径 \(\rho\)，则任何包含于这个更细圆柱中的光滑体都满足相应的小容量条件。试验函数在横向半径 \(\rho\) 内取一，到半径一按对数降到零，再乘以固定高度截断。横向梯度能量为 \(O(1/|\log\rho|)\)，纵向梯度能量为 \(O(1/|\log\rho|^2)\)。可先稍放大内半径再光滑化。此例的 \(L\) 可任意大。式 (1) 对超长管只覆盖靠近两极的方向。

第 49 轮已对任意比较体给出隐藏场下界，但只在正比例截面上有控制，极大的隐藏能量仍可能补偿。本轮直接排除所有高度的外伸壁点，完全去掉这个补偿分支。要点是给离轴聚焦项的相对大小找一个**严格小于一**的常数。粗略的 \(O(1)\) 估计无法完成这一步。

| 分步 | Danus 事实与原始证明 | 审查回执 |
|---|---|---|
| 容量、实功及两种振荡测试 | [5cd0370ee5468f7f](../../experiments/danus/signed-runs/round51-budget/5cd0370ee5468f7f.md) | [2a74387df43c98c8](../../experiments/danus/signed-runs/round51-budget/receipt.json) |
| 严格积分上界 | [7e3972a9b81e4544](../../experiments/danus/signed-runs/round51-focus/7e3972a9b81e4544.md) | [529d4f188b28aaa1](../../experiments/danus/signed-runs/round51-focus/receipt.json) |
| 任意固定 \(A\) 下 \(b^2L\le A\) | [72ee25e40682ec60](../../experiments/danus/signed-runs/round51-tube/72ee25e40682ec60.md) | [b2c3be7248266179](../../experiments/danus/signed-runs/round51-tube/receipt.json) |
| 式 (1) 的扩大范围 | [f81f2533f1a61180](../../experiments/danus/signed-runs/round51-wider/f81f2533f1a61180.md) | [68d1a394fdab7cc2](../../experiments/danus/signed-runs/round51-wider/receipt.json) |

## 2　从真实壁方程到任意高度

先证 \(b^2 L\le A\)，\(A\) 为任意固定常数，允许小容量阈值依赖 \(A,B\)。若失败可取 \(\eta\to0\) 的反例列。反转轴使 \(d_3\ge0\)，将轴向投影居中。平移只改入射整体相位，容量由次可加性至多损失固定倍数。[截断牛顿检验](../../experiments/danus/signed-runs/round28-local/caf09b22e19965a0.md)给 \(\eta\log(2+L)\gtrsim1\)。具体地，将各单位段闭壁小邻域的平衡测度相加，在壁上势至少为一，把分母下截到一后按倍距加和至多 \(C\eta\log(2+L)\)。特别地 \(L\to\infty\)。

零延参考总场为 \(U=p-\Phi*Q\)，其中 \(\Phi=e^{ir}/(4\pi r)\)，\(Q=\partial_{\nu_D}U\,dS\)，法向从实体指向外域。取固定光滑非负单位分割 \(\chi_m(t)\) 支于 \(|t-m|\le1\)。记
\[
 Q_m=\chi_m Q,\quad u_m=\|Q_m\|_{H^{-1}},\quad
 z_m^\sigma=\frac1{4\pi}\int e^{-i\sigma s}dQ_m(Y,s),\quad
 \sigma=\pm1,\qquad d_N=\frac{\eta}{1+\eta\log N}.
\]
这里 \(d_N\) 是标量权。固定任意整数 \(|j|\le10(1+L)\)，令 \(P\) 是不小于 \(110(1+L)\) 的最小二进数。定义
\[
 W_N^\sigma=\mathbf1_{\sigma=+1} e^{i(d_3-1)j}
   -\sum_{\sigma(j-m)\ge N}\frac{z_m^\sigma}{|m-j|},\qquad H_N=|W_N|.
\]
在所有二进尺度 \(N\ge n_0\) 有
\[
 H_N\gtrsim\min(1,N/P)^{C\eta},\qquad
 \sum_{|m-j|\le N}u_m^2\lesssim N d_N H_N^2,\qquad
 |W_{2N}-W_N|\lesssim d_N H_N .                                     \tag{2}
\]
末式对任一侧的任一子区间也成立。特别地，\(r\le N\le M\le 4r^2\) 时 \(H_N,H_M\) 可比，因为 \(\sum_{N\le n<M}d_n=O(1)\)，这里及下文的尺度和均为二进和。

核对式 (2)。令 \(\mathcal Z(Y)=\Re\int(\Phi*Y)d\bar Y\)，\(A_N^2=N^{-1}\sum_{|m-j|\le N}u_m^2\)。[第 49 轮第 6 节](round-forty-nine-oscillation.md)的全局界给 \(A_M\le C\sqrt{d_P}\) 于 \(M\ge P\)，而 \(H_P=1\)。这两点对**全部**中心成立。该节的局部测试对每个 \(N\) 选在距离 \(N+3\) 到 \(2N\) 间截断的源 \(Y(N)\)，令 \(e_N^2=\mathcal Z(Y(N))/N\)，得
\[
 \begin{aligned}
 A_N&\lesssim e_N,\\
 e_N&\lesssim\sqrt{d_N}[H_N+(N/P)^{1/4}]
   +(\sqrt\eta+N^{-1/2})A_{8N}
   +\eta\sum_{M\ge8N}(N/M)A_{2M},\\
 |W_{2N}-W_N|&\lesssim \sqrt{d_{2N}}e_{2N}\quad(N<P).
 \end{aligned}
\]
第二式仅需 \(b\lesssim P^{-1/2}\)。取 \(D_N=\sup_{N\le M\le P}(N/M)^{1/4}e_M/\sqrt{d_M}\)，以末式控制由 \(W_N\) 到 \(W_M\) 的变化，带权后代价为 \(C d_N D_N\)。代入第二式，以几何级数控制尾部，先取 \(n_0\) 大再取 \(\eta\) 小得 \(D_N\lesssim H_N+(N/P)^{1/4}\)。于是
\[
 H_N\ge (1-Cd_{2N})H_{2N}-C d_{2N}(2N/P)^{1/4}.
\]
各因子至少 \(2^{-1/8}\)，除以累乘因子后总误差 \(O(\eta)\)，得式 (2)。这里无需在每个中心都假设先验小平均值。

## 3　把同一段壁源的实功分给两个读数

在两侧共同选整数切口 \(h_N\in[N,1.1N]\)，使距切口十格内的 \(u_m^2\) 之和为 \(O(d_N H_N^2)\)，由式 (2) 平均两侧总和即可。固定一侧 \(\sigma\)，记
\[
 q=\sigma(j-m),\quad I=\{m:h_N\le q<h_{2N}\},\quad
 \ell_N=\sum_I1/q,\quad f(q)=\sqrt{r^2+q^2}-q,\quad
 a_\sigma=\sum_I z_m/q,\quad g_N^\sigma=\sum_I e^{if(q)}z_m^\sigma/q .
\]
\(a_\sigma\) 有两个分量，\(g_N^\sigma\) 是一个标量。令 \(w_m=\mathbf1_I\sqrt{N/q}\)（窗外取零），\(Y=\sum w_m Q_m\)。在 \(\eta\to0,N\to\infty,N/P\to0\) 下，
\[
 \frac{\mathcal Z(Y)}{4\pi N}
     =\Re\langle W_N,a_\sigma\rangle+o(H_N^2/\log N).
                                                                        \tag{3}
\]
同时对所有大 \(N\) 有 \(\mathcal Z(Y)\lesssim N d_N H_N^2\)。

为看清截断损失，在测试格 \(m\) 的双线性配对中把 \(w_m w_l\) 换为 \(w_m^2\)，输入限于 \(|l-j|\le8N\)。近格对用局部 \(H^{-1}\to H^1\) 卷积界，跳跃处用切口选择。远格对由容量测试耗费 \(C\eta u_m u_l/|m-l|\)，窗内权变化抵消分母。跨切口的矩阵由 \(1/(1+u+v)\) 控制，\(u,v\) 是两侧到切口的距离。权 \((1+u)^{-1/2}\) 的 Schur 测试给统一有界性。总误差为 \(O((\eta+1/N)N d_N H_N^2)\)。

换权后可用真实壁上的入射减远尾。远尾换成轴向波的 \(C^1\) 误差至多 \(C\sqrt{\eta d_N}H_N\)，再作一次容量测试。入射换成 \(e^{it}e^{i(d_3-1)m}\) 的代价至多 \(CbN\sqrt{\eta d_N}H_N\)。最后冻结到中心 \(j\) 时，在该窗调用[第 49 轮式 (14)](round-forty-nine-oscillation.md)的带符号矩测试，代价 \(O((N/P)N d_N H_N)\)。由式 (2) 得式 (3) 及上界。只取绝对荷会损失后一项的对数因子。

记 \(y_m=w_m z_m\)，Fourier 圆取归一化测度。下界的首项常数决定最终能否严格小于一。
\[
 \frac{\mathcal Z(Y)}{4\pi}
 \ge\int\log_+(1/|\theta|)|\hat y(\theta)|^2\,\frac{d\theta}{2\pi}
       -C\eta N d_N H_N^2,\qquad
 \sum |y_m|^2\le C\eta N d_N H_N^2.                                    \tag{4}
\]
这里先按[第 46 轮核分解](../../experiments/danus/signed-runs/round46-channel/57a9a90a435d6692.md)保留并舍掉正的 Yukawa 型。其余误差核的配对至多 \(C\eta\sum_Iu_m^2\)，余弦项中的分母从实际高度换成格距也只花同阶误差。除以 \(4\pi\) 后，两分量各自的矩阵元是 \(1/(2\sqrt{1+(m-l)^2})\)，符号恰为 \(\log_+(1/|\theta|)+O(1)\)。仅用旧的 \(O(\|Y\|_{H^{-1}}^2)\) 误差无法保留该常数。

对两分量均测试单位向量 \(v_m=\mathbf1_I/\sqrt{q\ell_N}\)，对第 \(\sigma\) 分量再测试 \(v_m e^{-if(q)}\)。读数分别为 \(\sqrt{N/\ell_N}a_\sigma\) 与 \(\sqrt{N/\ell_N}g_N^\sigma\)。若 \(s_N=\log N/\log r\) 在 \((1,2)\) 的紧子区间，它们集中于两个不相交的频带。

* 第一带 \(|\theta|\le N^{-1+\epsilon}\)，带外平方质量由分部求和得 \(O(N^{-\epsilon})\)。
* 第二带 \(c_1(r/N)^2\le|\theta|\le C_1(r/N)^2\)，带外平方质量 \(O(N/r^2)\)。带外相位增量单调，与 \(2\pi\mathbb Z\) 的距离至少为 \(c_2\max(|\theta|,(r/N)^2)\)。用相邻指数之差除以 \(e^{i\Delta}-1\) 求和，该倒数实部恒定，虚部单调，故模至多为 \(C/(\sqrt N\max(|\theta|,(r/N)^2))\)。

式 (4) 中带外配对的误差因此为 \(o(\sqrt N H_N/\log N)\)。两带分别用 Cauchy 不等式，先过极限再令 \(\epsilon\downarrow0\)，式 (3) 给
\[
 \frac{\log N}{\ell_N}|a_\sigma|^2+
 \frac{2\log(N/r)}{\ell_N}|g_N^\sigma|^2
 \le\Re\langle W_N,a_\sigma\rangle+o(H_N^2/\log N).                     \tag{5}
\]
只取第一项时不限制 \(s_N\)。另有对所有 \(N\ge r\ge2\) 的粗界
\[
 |g_N^\sigma|\lesssim H_N\sqrt{\frac{d_N}{1+\log(N/r)}}.                \tag{6}
\]
确实，将第二个单位测试向量的 Fourier 模方除以 \(1+\log_+(1/|\theta|)\)，在 \(\sqrt{r/N}\) 处分割，外段至多 \(C/\sqrt{Nr}\)，内段保留半个对数。用式 (4) 及实功上界即得。

## 4　严格余量来自两个不同的常数

令 \(R\) 为首个不小于 \(r^2\) 的二进数，\(\lambda=\log r\)，取 \(r\to\infty\)。在 \(r\le N<R\) 令 \(w_N^*=W_{h_N}\)（星号仅标记移过切口的向量），于是
\[
 w_{2N}^*-w_N^*=((a_+)_+,(a_-)_-),\qquad
 |w_N^*-W_N|\lesssim d_N H_N.
\]
忽略 \(P e^{-\sqrt\lambda}\le N<P\) 的 \(O(1+\sqrt\lambda)\) 个窗，它们对增长的总贡献是 \(o(H_R)\)，\(P\) 以上无源。其余有源窗在式 (5) 中配方，得
\[
 \left|a_\sigma-\frac{\ell_N W_N}{2\log N}\right|
 \le (1/2+o(1))\frac{\ell_N H_N}{\log N}.
\]
两侧中心投影合起来只给一个中心向量，两项误差按欧氏范数合并损失 \(\sqrt2\)。沿 \(w_N^*\) 方向实投影，得到
\[
 |w_{2N}^*|\ge
 (1-(\beta+o(1))\ell_N/\log N)|w_N^*|,\qquad
 \beta=(\sqrt2-1)/2 .
\]
由 \(\ell_N=\log(h_{2N}/h_N)+O(1/N)\)，在实际切口网格上做 Riemann 和，\(\sum_{N\le M<R}\ell_M/\log M=\log(2/s_N)+o(1)\)。逆推得到 \(H_N/H_R\le(2/s_N)^\beta+o(1)\)。

在 \(1+\epsilon\le s_N\le2-\epsilon\) 内，此次保留式 (5) 的第二项，第一项配方后的平方非负，所以
\[
 |g_N^\sigma|\le\frac{(1+o(1))\ell_N H_N}
                         {2\sqrt{2\log N\log(N/r)}}.
\]
两分量按平方和开根号合并。上面忽略的窗在这个内段由式 (6) 每窗仅花 \(O_\epsilon(H_R/\lambda)\)。两端全体窗总共至多花 \(C H_R(\sqrt\epsilon+1/\sqrt\lambda)\)。先令 \(r\to\infty,\eta\to0\)，再令 \(\epsilon\to0\)，得
\[
 G(r)=\sum_{r\le N<R}(g_N^+,g_N^-),\qquad
 \limsup\frac{|G(r)|}{H_R}
 \le\int_1^2\frac{(2/s)^\beta}{2\sqrt{s(s-1)}}\,ds<0.99.                \tag{7}
\]
令 \(s=\cosh^2 u\)，上限是 \(T=\log(1+\sqrt2)\)。因 \(\beta<0.21,\ 2^{0.21}<1.16\)，凸函数的弦上界给 \((2/s)^\beta\le1+0.16(2-s)\)。积分至多 \(T+0.16(3T/2-\sqrt2/2)\le0.98056\)，最后用 \(T<0.882,\sqrt2>1.414\)。第一式可由 \(0.882\) 处指数的六阶下和验证。

## 5　最大半径与 Dirichlet 能量

设 \(K\) 为无界公共外域的闭包的补集。两实体都在其中，Rellich 与唯一延拓使两总场在该闭包上一致且在 \(\partial K\) 为零。由全局源界和逐格测试，\(|x|\ge4(1+L)\) 时 \(|\Phi*Q|\lesssim\eta\)，故 \(K\) 在此球内。

在 \(|t-j|\le3\) 中记 \(E(t)=(e^{it},e^{-it})\)，以下点积不共轭。在固定横向盒上有
\[
 U=W_{n_0}\cdot E(t)+o(H_{n_0})\quad(H^1).
                                                                        \tag{8}
\]
在 \(r=|X|\ge B+1\) 的固定盒部分连同一次导数一致成立。有限近格用固定截断卷积 \(H^{-1}\to H^1\)，离管后用逐格测试。远格在尺度 \(N\) 换成轴向波，核误差含混合导数至多 \(C/N^2\)，代价 \(C\sqrt{\eta d_N}H_N/N\)。由式 (2) 的比值界求和即可。入射误差 \(O(b)=o(H_{n_0})\)。

对 \(r\to\infty\)，场值和一次 \(t\) 导数均有
\[
 U=\left[W_R+(e^{i(d_3-1)j}(e^{id'\cdot X}-1),0)-G(r)\right]
       \cdot E(t)+o(H_R).                                               \tag{9}
\]
这里在固定中心 \(j\) 上取导。到首个 \(N\ge r\) 的切口为止，近格核为 \(O(1/r)\)，总代价 \(O(\sqrt{\eta d_N}H_N)\)。中段把核换为
\[
                    \frac{e^{i\sigma(t-s)} e^{if(q)}}{4\pi q}.
\]
在有界源横移和高度偏移下，距离在 \(\sqrt{q^2+r^2}\) 处展开，剥去 \(\sigma(t-j-(s-m))\) 后余项为 \(O_B(r/N)\)。含一次源导、目标轴导及混合导的核误差为 \(O_B(r/N^2)\)，逐段花 \(C\sqrt{\eta d_N}H_N r/N\)。

远尾改为纯轴向波的误差核为 \(O_B(r^2/N^2)\)，由 \(H_N/H_R\lesssim(N/R)^{C\eta}\) 可和。切口 \(h_R\) 移回 \(R\) 只花 \(O(d_R H_R)\)。

若 \(R/P\to0\)，入射横向修正 \(O(\sqrt{R/P})=o(H_R)\)。否则取子列使 \(R/P\) 有正下界，剩余非空窗数有界，此时 \(W_R=(e^{i(d_3-1)j},0)+o(1)\)，修正后模仍为 \(1+o(1)\)。由式 (7)，方括号向量范数最终至少 \(0.01H_R\)。两支波到场值和轴导的矩阵两个奇异值均为 \(\sqrt2\)。结合式 (8) 得到
\[
             r\ge B+1\quad\Longrightarrow\quad(U,U_t)\ne(0,0)
\]
于包含 \(K\) 的球内。若 \(\bar K\) 在此处取得最大半径，则该点离开 \(\bar D\)，\(\partial K\) 在当地是 \(\partial O\) 的光滑开片，因为小图盒中连通的外侧交于无界公共外域。轴向在该点为切向，故 \(U=U_t=0\)，矛盾。于是 \(K\) 完全在固定管内。

再由式 (8) 除以 \(H_{n_0}\)，在固定大横盒内沿 \(X_1\) 用一维 \(H^1\to C\) 和 Fubini，除去投影面积 \(o(1)\) 的坏线后误差一致趋零。单位系数向量的两波和在每个固定高度窗中，模小于 \(\delta\) 的高度测度随 \(\delta\downarrow0\) 一致趋零，理由是系数紧致和非零解析函数零点孤立。其余线段一直走到管外均无零，故不遇 \(K\)。于是 \(K\) 在每个单位立方中的体积一致趋零。

把每个总场在其实体内及 \(K\) 外补零，得 \(V\in H^1\) 且 \(\|\nabla V\|_2^2=\|V\|_2^2\)。可先对实虚分量在 \(K\) 内分别作正负阈值截断，测试函数的支撑离开实体及 \(\partial K\)，再使阈值降至零。不同光滑两体至少有一个方向存在非空开差集，外域连通与唯一延拓保证至少一个 \(V\ne0\)。在每个单位立方 \(C\) 上
\[
 \|V\|_{L^2(C)}^2\lesssim |K\cap C|^{2/3}\|V\|_{H^1(C)}^2 .
\]
对互不重叠的立方求和与能量等式矛盾。整个证明从未假定比较场的隐藏幅度有界。

## 6　为什么方向范围可以扩大

若式 (1) 不成立，取 \(c,\eta\to0\) 的反例。前文允许 \(b^2L\) 任意有界，故可设 \(b^2L\to\infty\)。由截断牛顿检验，\(\log(b^2L)=o(\log L)\)。设 \(S\) 为首个不小于 \(b^{-2}\) 的二进数，则 \(\log(P/S)=o(\log S)\)。

在 \(S\le N\le P\) 不再把入射相位冻结到中心。长度 \(O(N)\) 的窗中，调制 \(e^{i(d_3-1)m}\) 的 Fourier 变换至多 \(C\min(N,1/\operatorname{dist}(\theta,\theta_0))\)，\(|\theta_0|\le2/S\)。在 \(4/\sqrt S\) 处分割，除以 \(1+\log_+(1/|\theta|)\) 的平方模积分至多 \(CN/\log S\)。与容量测试合并，式 (2) 证明中的第二行改为
\[
 e_N\lesssim \sqrt{d_S}(1+H_N)
    +(\sqrt\eta+N^{-1/2})A_{8N}
    +\eta\sum_{M\ge8N}(N/M)A_{2M}.
\]
令 \(D_*=\sup_{S\le N\le P}e_N/\sqrt{d_S}\)，则 \(|W_N-W_P|\lesssim d_S(1+\log(P/S))D_*=o(1)D_*\)。全局界给 \(A_M\lesssim\sqrt{(P/M)d_S}\) 于 \(M\ge P\)，故 \(D_*\le C+o(1)D_*\)。于是在整段 \(W_N=W_P+o(1)\)，且 \(d_N/d_S\to1\) 一致成立。小于 \(S\) 时用 \(S\) 作为式 (2) 中的顶尺度。

式 (3) 的锐等式只需在 \(N/S\to0\) 使用。其余窗的实功上界仍成立，因为调制再乘以 \(N/q\) 后总变差估计保留上述 Fourier 上界。因而式 (6) 可用于全部窗。在式 (7) 的证明中忽略 \(Se^{-\sqrt{\log S}}\le N<P\)。若它们与中段相交，则 \(\log r\asymp\log S\)，这样的窗仅有 \(o(\log r)\) 个。由式 (6)，即使是最靠左的 \(m\) 个窗，代价也至多 \(C\sqrt{m/\log r}\,H_R\)，故总损失 \(o(H_R)\)。最终在式 (9) 中按 \(R/S\) 划分，前述反证逐步成立。这给出式 (1)。

**未消除的假设。** 对任意更大入射角，\(S\) 以上可能有很多尺度，\(W_S\) 未必接近入射系数。直接把所有调制替换成轴向波会破坏式 (3)。对不受容量或管形约束的壁，式 (4) 所需的小误差也尚无依据。
