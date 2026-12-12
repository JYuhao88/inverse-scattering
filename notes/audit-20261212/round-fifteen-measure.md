# 第十五轮　两条一维边缘分布与任意正测度的外区排除

[第十四轮轴向结果及三点反例](round-fourteen-test.md) · [正测度响应的物理实现](round-fourteen-distribute.md)

## 1　问题与证据层次

**已通过的外区结论。** 对共振极限模型中任意正概率测度，所有入射、观测方向和 \(r\ge10/3\)，响应圆与最远点的一阶条件不相容。若 \(5/2\le r<10/3\)，也只剩 \(d\cdot\omega<-.85\) 的背向角带。精确分区见第 5 节。

仍用三维单位球、\(k=\pi\)、入射 \(e^{i\pi d\cdot X}\) 的真实声软总场 \(F\)。取任意实单位向量 \(d,\omega\)，在 \(X=r\omega,\ r\ge2\) 检验。设 \(t=d\cdot\omega=\cos\theta,\ e=\sin\theta,\ 0\le\theta\le\pi\)，选单位切向 \(\tau\) 使 \(d=t\omega+e\tau\)。两极可任取单位切向。约定切向导数及 \(\Delta_{S^2}\) 都作用于单位方向变量。

取球面上任意 Borel 概率测度 \(\mu\)。设 \(P=\int P_y\,d\mu(y)\) 是球的出射外 Dirichlet Poisson 积分，\(q(d)=\int\partial_\nu F(y,d)d\mu(y)\)，外法向指向球外。记
\[
 T=\pi\int_{S^2}|q(-\xi)/(4\pi)|^2dS(\xi),\qquad
 S=T|F|^2-\operatorname{Im}(\bar F Pq),\qquad U_1=F_\tau P-FP_\tau .
\]
若 \(G=F+cP\) 的光滑零面在这里达到半径局部极大，且 \(T|c|^2=\operatorname{Im}(c\bar q)\)，则
\[
 S=0,\qquad U_1=0,\qquad W=hV,\ h\ge0,
 \quad V=F_rP-FP_r,\quad W=(\Delta_{S^2}F)P-F\Delta_{S^2}P.
\]
这是径向图的一、二阶链式法则。最后一项可放宽成
\(\operatorname{Re}(W\bar V)\ge0,\ \operatorname{Im}(W\bar V)=0\)，允许发散曲率的 \(V=0\) 极限。

[Danus 事实 8223baf5c3af151d](../../experiments/danus/signed-runs/round15-measure/8223baf5c3af151d.md) 审查的是下节全方向有限维必要条件。[核验报告](../../experiments/danus/signed-runs/round15-measure/verification.json) 与后文外部区间运算分开。以下所有区间排除只需 \(S\le0,\ U_1=0\) 这两条同时成立。三点反例已表明仅靠它们不可能覆盖全区。要完成极点附近的排除仍需二阶条件或另一条独立限制。

## 2　从二维源点分布到两个有耦合的一维投影

令 \(L_l(1)=1\) 为 Legendre 多项式，\(E_l(y)\) 为第 \(l\) 次实球谐正交基向量乘 \(\sqrt{4\pi/(2l+1)}\)。加法定理给
\[
 E_l(y)\cdot E_l(z)=L_l(y\cdot z),\qquad |E_l(y)|=1.
\]
取 \(m_l=\int E_l(y)d\mu(y)\)，记球 Hankel 函数为 \(h_l=h_l^{(1)}\)，并设
\[
 p_l(r)=\frac{(2l+1)h_l(\pi r)}{4\pi h_l(\pi)},\qquad
 Q_l=\frac{-i\,i^l(2l+1)}{\pi h_l(\pi)},\qquad
 b_l=\frac{2l+1}{4\pi^2 |h_l(\pi)|^2}.
\]
由球面加法定理、法向 Wronskian 与正交性，
\(T=\sum b_l\|m_l\|^2\ge b_0=1/4\)。定义
\[
 \begin{aligned}
 A_l&=E_l(\omega),\quad c_l=\sqrt{l(l+1)/2},\quad
 B_l=\partial_\tau E_l(\omega)/c_l\ (l>0),\\
 a_l&=A_l\cdot m_l,\quad u_l=B_l\cdot m_l,\quad z_l=E_l(d)\cdot m_l.
 \end{aligned}
\]
零阶取 \(u_0=0\)。于是
\[
 P=\sum p_l a_l,\quad P_r=\sum p'_l a_l,\quad
 P_\tau=\sum c_l p_l u_l,\quad \Delta_{S^2}P=-\sum l(l+1)p_l a_l,\quad q=\sum Q_l z_l .
\]
特别地，\(q\) 直接用入射轴自己的边缘分布，无需截断低次数内的高方位模态。

对加法公式两个自变量各取一次切向导数，得 \(\|\partial_\tau E_l(\omega)\|^2=L_l'(1)=c_l^2\)，且 \(A_l,B_l\) 正交。置
\[
 X_l=L_l(t),\quad Y_l=eL_l'(t)/c_l,\quad Z_l=1-X_l^2-Y_l^2
\]
并取 \(Y_0=0\)。前两项恰是 \(E_l(d)\) 在 \(A_l,B_l\) 的分量，第三项是余向量模平方。故
\[
 z_1=t a_1+e u_1,\qquad
 T\ge T_0=
 \sum_{l<N} b_l(a_l^2+u_l^2)+
 \sum_{2\le l<\min(N,L)}
 b_l\frac{(z_l-X_l a_l-Y_l u_l)^2}{D_l},\qquad D_l>0,\ D_l\ge Z_l . \tag{1}
\]
最后的分子是两个余向量的内积平方，估计来自 Cauchy–Schwarz。即便 \(Z_l=0\) 也没有除零问题。两个边缘分布独立放宽后仍须满足这些相关性。

### 2.1　精确的有限正权表示

以 \(\omega\) 为轴，对源 \(y\) 取 \(v=y\cdot\omega\)。把质量分到 \(\pm\arccos v\) 两个角，权重为 \((1\pm y\cdot\tau/\sqrt{1-v^2})/2\)，两极取唯一角即可。因
\[
 E_l(y)\cdot B_l=L_l'(v)(y\cdot\tau)/c_l ,
\]
这一个圆周概率的两类矩正是 \(a_l,u_l\)，其角函数分别为 \(L_l(\cos\varphi)\) 和 \(-\partial_\varphi L_l(\cos\varphi)/c_l\)。另一个圆周概率来自 \(\arccos(y\cdot d)\)，只需偶角函数给出 \(z_l\)。

用[上轮正核](round-fourteen-test.md)在这两个圆周各自提升。具体地，保留次数 \(0\le l<n\)，选偶数 \(J\ge2n+2\)，令 \(M=\lfloor(J-n)/2\rfloor,\ k_j=(M+1-|j|)_+,\ d_m=\sum_j k_jk_{j+m}\)。角 \(\varphi\) 分给 \(2\pi j/J\) 的质量是
\[
 \frac1{Jd_0}\left|\sum_s k_s e^{is(\varphi-2\pi j/J)}\right|^2 .
\]
各质量非负且和为一。由于 \(n-1\le2M,\ 2M+n-1<J\)，将被积函数各 Fourier 系数乘 \(d_0/d_{|m|}\) 后在节点上取值，加权平均便精确恢复该角函数。程序按
\[
 L_l(\cos\varphi)=4^{-l}\sum_{i=0}^l\binom{2i}i\binom{2l-2i}{l-i}\cos((2i-l)\varphi)
\]
生成两类行。对 \(z_l\) 再合并相同偶列。实际证书选 \(N=32,J=68,L=18,J_q=40\)，共 \(68+21=89\) 坐标。两个向量各自总重为一，拼接后的总重为二。

### 2.2　尾项界

以下计算对 \(F,P\) 都乘公共相位 \(e^{-i\pi(r-1)}\)，这不影响 \(S,U_1=0\) 或 \(W\bar V\)。记 \(x=1/r\)。有限多项式构造、\(C_l=(2l-1)!!/\pi^l\) 和 Hankel 正平方公式见[第十三轮](round-thirteen-annulus.md)。若把归一化多项式的平方记为 \(\sum_{j=0}^l v_j x^{2j}\)，则 \(v_l=1\) 且
\[
 \frac{v_{j-1}}{v_j}
 =\frac{2j\pi^2}{(2j-1)(l+j)(l-j+1)}
 \le\frac{2\pi^2}{(l+1)(l-j+1)} .
\]
以 \(x=1/2\) 求上界并开平方，得到
\[
 |p_l|\le B_l^*=\frac{(l+1)2^{-l}}{4\pi}\exp\frac{4\pi^2}{l+1},\qquad
 |Q_l|\le(2l+1)/C_l .
\]
\(P,P_\tau,P_r,\Delta P\) 从 \(N\) 起的余项分别不超过 \(3B_N^*\) 乘 \(1,c_N,2\pi+(N+1)/2,N(N+1)\)。径向项用球 Hankel 递推以及平方公式的 \(|h_{l-1}(z)|\le|h_l(z)|\)，并包括公共相位的导数。上述主项比例自 \(N\) 起小于 \(2/3\)。\(q\) 余项至多 \(e_q=2(2L+1)/C_L\)。平面波修正保留 \(l<24\) 项，其值和用到的不超过二阶的各导数均可加 \(1000\cdot25^3/C_{24}\) 的误差，理由见[第十四轮](round-fourteen-test.md)中的绝对单项式估计。径向二次微分给单项式 \(x^j\) 的额外因子 \(j(j+1)x^2\)，一次径向和一次角导数额外因子最多 \((l+1)c_l/2\)，两者均小于 \((l+1)^2\)。角度二次导数可由余弦展开非负权重直接界为 \(l^2\)。这些误差均作用于真实测度的整个标量收缩。放入有限矩阵时，可同值分到一个完整概率块的每一列。

## 3　两个分离的一维检验

[第一份脚本](../../experiments/certify_measure_screen.py) 先单独对两轴投影验证
\[
 |q| < 6.6\sqrt T,\qquad |P|<p_*\sqrt T,\qquad |P_\tau|<d_*\sqrt T .
\]
对 \(q\) 用 \(\sum_{l<L} b_l z_l^2\) 下界，对其余两项用 \(\sum_{l<N} b_l(a_l^2+u_l^2)\)。检验矩阵是平方后的差，其各项均用 200 位 Arb 向外包住。只要 \(S\le0,\ U_1=0\)，由[球场无零](round-fourteen-ball.md)得
\[
 |F|\le |P||q|/T,\qquad |F_\tau|\le |P_\tau||q|/T.
\]
对 \(P=0\) 原第一条已经矛盾。因此 \(|F|>6.6p_*\) 或 \(|F_\tau|>6.6d_*\) 任一成立均排除。程序把 \(t\) 等分成 40 个闭区间，横跨每个 \(x\) 块递归四分，检查 \(F=a-B,\ a=-e^{i\pi(t-1)/x}\) 和 \(F_\tau=\sqrt{1-t^2}(i\pi a/x-\partial_tB)\)。先用 \(|a|=1\) 的反三角不等式，再在 \(x>0\) 的子块直接算整个相位区间。\(x=0\) 端只用第一步。

[实际运行记录](../../experiments/devcloud/20261212T114637Z-1c3bf533/run.log) 如下，末列只统计已经通过的角格子内部的叶子。\(x\) 块和角区间都包含有限端点。

| \(x=1/r\) | \(p_*\) | \(d_*\) | 已排除的 \(t\) 区间 | 叶数 |
|---|---|---|---|---|
| \(0<x\le1/7\) | .087 | 未用 | \([-1,1]\) | 73 |
| \([1/7,1/6]\) | .096 | .22 | \([-1,1]\) | 49 |
| \([1/6,1/5]\) | .116 | .265 | \([-1,.95]\) | 42 |
| \([1/5,1/4]\) | .144 | .335 | \([-.95,.95]\) | 38 |
| \([1/4,.30]\) | .176 | .415 | \([-.95,.95]\) | 50 |
| \([.30,.35]\) | .212 | .475 | \([-.90,.90]\) | 84 |
| \([.35,.40]\) | .248 | .56 | \([-.85,.75]\) | 41 |
| \([.40,.45]\) | .30 | .69 | \([-.65,.60]\) | 49 |
| \([.45,.50]\) | .35 | .81 | \([-.50,.35]\) | 341 |

矩阵正性采用整数复核。令 \(B=2^{22}\)，向下取整得到 \(A_{ij}\le B\mathcal K_{ij}\)。浮点谱分解只用来寻找整数矩阵 \(R\)，接受时严格检验 \(BA-RR^\top\) 各项为正，因而在每个非零非负向量上 \(\mathcal K\) 都严格为正。脚本要求 \(|A_{ij}|<2^{36}, |R_{ij}|<2^{26}\)，列数小于 128，运算不会溢出有符号 64 位整数。

## 4　两条边缘分布的联合检验

### 4.1　只对真实标量插值

在每一条经线固定 \(\omega,\tau,\mu\)，令 \(d(\theta)=\cos\theta\,\omega+\sin\theta\,\tau\) 变化。记 \(f,p\) 是 \(F,P\) 去掉共同径向相位后的量，\(p_\tau\) 为去相位后的球面导数。球体旋转对称给出 \(e^{-i\pi(r-1)} F_\tau=-f_\theta\)，对 \(P\) 不作同类假设。设置
\[
 s=T-\operatorname{Im}(p q/f)=S/|F|^2,\qquad
 v=-(f_\theta/f)p-p_\tau=e^{-i\pi(r-1)}U_1/F .
\]
这里 \(T\) 与 \(\theta\) 无关，\(p,p_\tau\) 只随 \(r\) 变化。检验一个边长为 \(\Delta r,\Delta\theta\) 的闭矩形，先以区间运算确保 \(|f|\) 在整个矩形有正下界。设
\[
 |s_{rr}|\le M_r,\quad |s_{\theta\theta}|\le M_\theta,\quad
 |v_r|\le A_r,\quad |v_\theta|\le A_\theta .
\]
若矩形里有一点 \(s\le0,\ v=0\)，对该点取四角的双线性插值权重 \(w_j\)。每个矩形选**同一个** \(\lambda\ge0\)，必有
\[
 \sum_j w_j(s_j+\lambda |v_j|^2)\ \le\
 E=\frac{M_r\Delta r^2+M_\theta\Delta\theta^2}{8}
  +\lambda\frac{A_r^2\Delta r^2+A_\theta^2\Delta\theta^2}{2} . \tag{2}
\]
第一项来自先后做两次一维线性插值，二阶误差至多是区间宽度平方乘二阶导数上界再除八。第二项用
\(|v_j|^2\le2 A_r^2(r_j-r)^2+2 A_\theta^2(\theta_j-\theta)^2\)，两个坐标的加权方差各自至多是对应宽度平方的四分之一。

因此只要四个顶点分别对任意 \(\mu\) 证出 \(s_j+\lambda |v_j|^2>E\)，整个矩形就被排除。这里随 \(\theta\) 变化的是真实 \(q\)，同一测度在不同顶点的第二个提升向量可以完全不同。证明没有插值离散矩向量、Gram 因子或最小特征值。

### 4.2　导数界

令 \(m>0\) 为 \(|f|\) 下界，\(i_j=\sup |f_j|/m\)。对 \(|p|,|p_r|,|p_{rr}|,|p_{\tau r}|\) 分别取上界 \(P_0,P_1,P_2,P_{\tau,1}\)，对 \(|q|,|q_\theta|,|q_{\theta\theta}|\) 取 \(q_0,q_1,q_2\)。商法则给出可用的四个常数
\[
\begin{aligned}
 M_r&=q_0[P_2+2P_1i_r+P_0(2i_r^2+\sup |f_{rr}|/m)]/m,\\
 M_\theta&=P_0[q_2+2q_1i_\theta+q_0(2i_\theta^2+\sup |f_{\theta\theta}|/m)]/m,\\
 A_r&=P_0\sup|\partial_r(f_\theta/f)|+i_\theta P_1+P_{\tau,1},\\
 A_\theta&=P_0\sup|\partial_\theta(f_\theta/f)|.
\end{aligned}
\]

[联合脚本](../../experiments/certify_measure_cells.py) 的 `channels` 对入射相位直接微分，对修正项在 \(x=1/r\) 用 \(\partial_r=-x^2\partial_x\)，角函数则微分 Legendre 递推。第 3 节用到的单次 \(t\) 导数另有 \(\max_{[-1,1]}|L_l'|\le l^2\)，可直接用 Markov 多项式不等式。`scores` 对保留的 Poisson 各列取最大模，因为权重总和为一。四个量都可统一加上误差
\[
 e_2=\frac{1500(N+1)^3}{4\pi\,2^N}.
\]
事实上上一轮单项式估计给去相位后的 \(p_l\) 的绝对单项式总和上界 \(537(l+1)2^{-l}/(4\pi)\)，所用导数因子都至多 \((l+1)^2\)。从 \(N=32\) 起主项比值小于 \(3/5\)，所以几何求和后常数 \(1500\) 足够。

`qbounds` 则对 \(w=d(\theta)\cdot y\in[-1,1]\) 和 \(g(w)=\sum_{l<L} Q_l L_l(w)\) 检验。因 \(w''=-w,\ (w')^2\le 1-w^2\)，二阶导数模不超过
\(\max(|-wg'|,|(1-w^2)g''-wg'|)\)，这是仿射函数的范数在区间端点取上界。将 \([-1,1]\) 等分为 1024 个闭区间。每个遗漏的 \(L_l(w(\theta))\) 都是实三角多项式，次数至多 \(l\)，全实轴模不超过一。Bernstein 三角多项式不等式给前两阶导数界 \(l,l^2\)，所以三条尾项都可由 \(2L^2e_q<10^{-4}\) 控制，主项比自 \(L=18\) 起小于 \(1/2\)。实际程序使用上界再加 \(10^{-4}\)，三个结果分别小于 \(6.939,14.721,51.104\)。

### 4.3　每个顶点的整数正性检验

用 \(c\) 表示两个概率向量的拼接，\(\sum c_i=2\)。在式 (1) 取 \(D_l=\max(1/8,\operatorname{upper}(Z_l))\)，以两列实矩阵 \(\mathcal E\) 表示恒等式 \(\mathcal E^\top c=0\)。第一列表示两块质量之差，第二列表示 \(z_1-t a_1-e u_1\)。要验证的矩阵是
\[
 T_0-\operatorname{Im}(p q/f)+\lambda |v|^2-\delta\,\mathbf 1\mathbf 1^\top,
 \qquad \delta=\mathrm{tol}/10^4 .
\]
其中 \(T_0\) 已视为二次型矩阵，线性行的乘积也对应实对称矩阵。具体步骤如下。

1. 仍用 \(B=2^{22}\)。将 \(T_0\) 的区间下端乘 \(B\) 向下取整。将行 \(-ip/f,\overline q,\sqrt\lambda\,v\) 的实部、虚部量化为 \(1/B\) 的整数倍，最后一行只在 \(\lambda>0\) 时需要。原行含第 2 节的尾误差，程序有时将误差盒同时放在两块中，这仍允许一块取真实误差，另一块取零。对所有列逐个验证量化误差的复模小于 \(2^{-19}\)，量化后的每个实坐标绝对值小于 \(32\)。
2. 两行的实内积误差至多 \(2\cdot32\sqrt2\cdot2^{-19}+2^{-38}<.0002\)。由 \(\operatorname{Re}((-ip/f)\overline{\overline q})=\operatorname{Im}(p q/f)\) 得交叉项符号，取对称部分并扣去误差。若 \(\lambda>0\)，再对平方项单独扣去一次。所有整数除法都向下舍入，扣减常数时额外扣一个整数单位。最终整数矩阵 \(A\) 满足 \(A/B\) 逐项不大于目标矩阵。
3. 浮点搜索仅提供整数候选 \(R,D,\widehat{\mathcal E}\)，检验
\[
 \min_{ij}\big(BA-RR^\top-\widehat{\mathcal E}D^\top-D\widehat{\mathcal E}^\top\big)_{ij}>80B.
\]
第一列 \(\widehat{\mathcal E}/B\) 恰为 \(\pm1\)，第二列与真实值各差小于 \(1/B\)，后者逐项用 Arb 核对。因 \(|D_{ij}|<2^{27}\)，除 \(B^2\) 后用真实 \(\mathcal E\) 替换最多损失 \(64/B\)。恒等式项在 \(c\) 上为零，其余是半正定 Gram 加逐项严格正矩阵，故 \(s+\lambda |v|^2>4\delta\)。矩阵阶数小于 128，\(|A_{ij}|<2^{36}\)，三个候选因子各项绝对值小于 \(2^{27}\)。累加界 \(2^{58}+(128+4)2^{54}<2^{63}\)，不会发生有符号整数溢出。
4. 联合脚本只在 \(E<\delta\) 且四个顶点都通过时接受。[前向延伸脚本](../../experiments/certify_measure_forward.py) 同样验证顶点，但充分利用拼接总重二，检查 \(E<4\delta\)。若失败，二等分一个坐标，对两个子矩形分别验证。起始块和全部分点都用精确有理数 \(r,\theta/\pi\) 指定，递归达到深度上限时会中止报错。

## 5　通过区域、证据及尚未排除的部分

[双极运行记录](../../experiments/devcloud/20261212T115153Z-a7b0518f/run.log) 和 [前向延伸记录](../../experiments/devcloud/20261212T115250Z-290c0e22/run.log) 给出下表。角域为距相应极点的经线角不大于 \(a\pi\)。最后一列是选择 \(\lambda>0\) 的叶子数。

| 极点 | \(a\) | \(r\) | 叶数 | 最大深度 | 使用一阶导数 |
|---|---|---|---|---|---|
| 正 | 203/2000 | [5,6] | 48 | 7 | 0 |
| 正 | 203/2000 | [4,5] | 84 | 8 | 0 |
| 正 | 203/2000 | [15/4,4] | 38 | 7 | 0 |
| 正 | 203/2000 | [7/2,15/4] | 60 | 8 | 2 |
| 正 | 203/2000 | [10/3,7/2] | 68 | 8 | 21 |
| 负 | 203/2000 | [4,5] | 611 | 11 | 22 |
| 负 | 203/2000 | [15/4,4] | 183 | 8 | 0 |
| 负 | 203/2000 | [7/2,15/4] | 149 | 8 | 0 |
| 负 | 203/2000 | [10/3,7/2] | 268 | 10 | 77 |
| 正 | 18/125 | [3,10/3] | 169 | 9 | 148 |
| 正 | 18/125 | [20/7,3] | 111 | 8 | 100 |
| 正 | 231/1000 | [11/4,20/7] | 209 | 9 | 197 |
| 正 | 231/1000 | [21/8,11/4] | 297 | 10 | 285 |
| 正 | 231/1000 | [5/2,21/8] | 487 | 10 | 472 |

程序分别验证 \(\cos(a\pi)<.95,.90,.75\)。与第 3 节的闭块拼接，得到下列**计算机辅助排除**。对每个所列点和球面上的每个概率测度，\(S\le0\) 和 \(U_1=0\) 不能同时成立。

| 半径范围 | 已排除的夹角余弦 \(d\cdot\omega\) |
|---|---|
| \(r\ge10/3\) | **全部 \([-1,1]\)** |
| \(20/7\le r\le10/3\) | \([-.90,1]\) |
| \(5/2\le r\le20/7\) | \([-.85,1]\) |
| \(20/9\le r\le5/2\) | \([-.65,.60]\) |
| \(2\le r\le20/9\) | \([-.50,.35]\) |

特别地，任何仍可能的最远点必须在 \(2\le r<10/3\)，而当 \(r\ge5/2\) 时只剩接近背向的角带。两极本身另由第十四轮的二阶证书排除。本节没有对一般光滑障碍物直接作球形假设。它只处理逼近单位球的特定共振极限模型，结论迁移到真实障碍物时仍须逐项检查该模型和最远点条件。

从仓库根目录按顺序可重算三次，需启用 Python 断言。各日志目录含本次计算实际加载的脚本 SHA-256、退出码和校验和。整数矩阵运算与 200 位 Arb 是证明所依赖的计算基础。这里未给出 Lean 内核复核，也没有把这些数值区间列为 Danus 已独立核实的事实。

```sh
python3 experiments/run_remote.py python experiments/certify_measure_screen.py
python3 experiments/run_remote.py python experiments/certify_measure_cells.py
python3 experiments/run_remote.py python experiments/certify_measure_forward.py
```

第十四轮的三点对照在 \(r=9/4,t=-1\) 可同时达到 \(S=0,U_1=0\)。因此给式 (2) 继续增加网格密度也无法完全排除。下一步可在同一闭块固定 \(\alpha\ge0,\beta\in\mathbb R\)，对
\[
 s-\alpha\operatorname{Re}(W\bar V)/|F|^2
   -\beta\operatorname{Im}(W\bar V)/|F|^2
\]
作二阶插值，再用 \(\lambda |v|^2\) 控制一阶条件。这个符号对 \(V=0\) 的极限也有效。新检验要对 \(W,V\) 的商估计到二阶，涉及原场三阶径向、四阶角向导数和更新后的级数尾界，现有程序尚未包含该检验。
