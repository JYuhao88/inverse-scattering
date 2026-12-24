# 第 1540 轮　真件任意变形下的响应和完整压力失配

[第 1539 轮能量](estimate-1539.md) · [核界](kernel-1539.md) · [第 1535 轮弱拼接](glue-1535.md) · [单相位](phase-1540.md) · [使用范围](pair-1540.md)

按 \(x'=kx\) 缩放至波数一。I 是任意光滑真件，只假定
\(c=\operatorname{cap}(\bar I)\le41/50\)，单位球的容量为一。X 为其连通外域。另件 O 任意。取 G 为无界公共外域，\(K=\mathbb R^3\setminus G,\ Q=X\setminus\bar G,\ P=X\cap\partial G\)。按[1535](glue-1535.md)，外部 U 用指定纯入射、出射余项及局部 \(H^1_0(G)\) 零壁条件，\(v\in H_0^1(Q)\) 为任意本征值一的复弱模，允许零。补零后
\[
 W=U+v,\quad \mu=(\Delta+1)W|_X=(\partial_{\nu_O}U-\partial_{\nu_O}v)dS_P,
 \quad t=\|\mu\|_{\rm TV}/(4\pi).
\]
\(\nu_O\) 从 O 指向外部，两个导数同向。令 \(a_U\) 表示 U 的散射远幅，\(a_I\) 表示真件远幅。则
\[
 \boxed{\operatorname{cap}K\le C_*+11t,\quad
        \|a_U-a_I\|_\infty\le10 t,\quad \|a_I\|_\infty\le10/3 .}      \tag{1}
\]
这里 \(C_*=\sqrt{30465422953/1949127680}<791/200\)。常数不依赖任何一件的一致光滑尺度、直径、位置或谱。恢复原变量时容量、散射远幅和 t 都乘 k。固定一个 I 时还可以用[1538](wall-1538.md)的方向和相对壁距信息，那些常数允许依赖 I。

## 一　任意平滑入射测试的响应

沿用 1539 的 \(G_\nu,G_{\rm out},\mathcal D_\nu,\eta_\beta,\sigma,m\) 及核参数。设 h 在真壁附近光滑，全空间 \(|h|\le1\)，令 \(N^2=\mathcal D_\nu(\eta_\beta h)<\infty\)。对相同迹 h，分别解 I 内齐次 Helmholtz Dirichlet 问题和 X 的出射 Dirichlet 问题，两解拼为 V。内解唯一可解，因为 I 的等容球半径至多 \(c<\pi\)，第一 Dirichlet 根大于一。外解用光滑外问题的经典适定性。取
\(dq_h=(\partial_n V_{\rm int}-\partial_n V_{\rm ext})dS/(4\pi)\)，n 从 I 指向 X。分部和全空间出射唯一性给 \(V=G_{\rm out}*q_h\)。

在[1539 (5)–(6)](estimate-1539.md)中，直至对 J 取壁值前只使用了光滑壁荷。于是令 \(w=G_\nu*q_h,\ E=\mathcal D_\nu(w)\)，得到
\[
   \frac{617}{1000} E\le \sqrt{1+\alpha^2}\left|\int h\,d\bar q_h\right|
         \le\sqrt{1+\alpha^2}\,N\sqrt E,\qquad
                         \sqrt E\le1.78 N.                         \tag{2}
\]
以 \(D(r)=(e^{ir}-e^{-\nu r})/r\) 为差核。沿指数参数从 \(-\nu\) 直线积分到 i 得 \(|D|\le\sqrt{1+\nu^2}\)。分别将两个指数减一并除以 r 后用 \(\int_0^1 a e^{a r s}ds\)，求导得 \(|D'|\le(1+\nu^2)/2=0.68\)。故
\[
 \|V-w\|_\infty\le
 \sqrt{1.36\cdot1.29+0.68^2\cdot0.859}\sqrt E\le 1.47\sqrt E .
\]
这是对每个平移的 D 使用 (5)，把值与梯度分别在 \(\sigma,m\) 上做 Cauchy，再合并两项。D 只 Lipschitz，先卷积再在有限荷上取极限。于壁 \(|w|\le1+1.47\sqrt E\)，实相位逐个用屏蔽方程的最大原理可把该界传遍内部和外域。由此
\[
                    \|h-V\|_\infty\le 2+2\cdot1.47\cdot1.78 N .    \tag{3}
\]

用任意传播方向的平面波作 h，\(N^2\le1.855\)，(3) 小于 10。此时 \(h-V\) 在 X 就是真件物理解。其散射远幅是 \(-\widehat q_h\) 在单位球上的限制。以另一个单位方向平面波作壁荷的能量测试，得 \(\|\widehat q_h\|_{\infty,S^2}\le1.78\cdot1.855<10/3\)。用[1539 (7)–(8)](estimate-1539.md)的 \(h=H=G_{\rm out}*(\bar p\lambda)\)，其中 \(\lambda\) 为光滑紧体 \(K_j\) 的 Newton 平衡测度，\(K\subset\operatorname{int}K_j\)，则 \(N^2\le2.675\) 且 (3) 小于 11。H 在真壁附近光滑，因为 \(\partial K_j\) 与 K 分离。

## 二　任意接触边的极限

在 G 外 U 按零延拓。[1535 第二节](glue-1535.md)的弱测试给全空间分布 \((\Delta+1)|U|\ge0\)，故四维 \(e^s|U(x)|\) 次调和。球平均界先给局部本质有界。对每个 \(x_0\in\partial G\)，两件至少一件有壁通过它，选该件在此处相切的内球 \(B_a(z)\)。在四维以 \((z,0)\) 为球心，内半径 a 以内该次调和函数为零。用外半径 \(2a\) 上一个局部上界 M 乘
\[
                  (1-a^2/R^2)/(1-1/4)
\]
作环内调和比较。内球面零迹由全空间局部 H¹ 和球内为零给出，故在球环弱比较合法。于 G 中 \(s=0\) 取极限得到 \(U\to0\) 当 \(x\to x_0\)。K 的边界紧，逐点连续足以在固定几何下取外逼近极限。这里不声称有统一的模。

## 三　压力回测

令 \(Y=W-u_I\)。在 X 中 Y 出射、真壁零迹且 \((\Delta+1)Y=\mu\)。对上面的 H 取 \(Z=H-V\)，则 Z 出射、真壁零迹，且在 X 中有
\((-\Delta-1)Z=4\pi\bar p\lambda\)。双线性 Green 公式给
\[
              4\pi\int Y\bar p\,d\lambda=-\int_P Z\,d\mu .           \tag{4}
\]
外球由两出射 Wronskian 通量为零抵消。真壁附近 Z 在 X 内平滑至壁且为零，可按[1535 (9)](response-1535.md)先截去壁领，再用 H¹ 收敛和有限测度上的支配收敛。Z 在远离真壁的源面可按 H¹ 迹测试 Y，Z 本身还连续，且该面与 P 分离。因而 (4) 没有把未知的接触压力加进来。

在 \(\partial K_j\subset G\) 上 \(Y=U-u_I\)，当外逼近间距趋零，U 一致趋零。故
\[
 (1-o(1))\operatorname{cap}(K_j)
 \le \left|\int(p-u_I)\bar p\,d\lambda\right|+11t
 \le C_*+11t .
\]
末步由[1539 (6)–(8)](estimate-1539.md)的上界部分，那里对任意这样的 \(\lambda\) 都成立。容量单调给 (1) 首项。若把 Z 换成真件入射方向 \(-\omega\) 的总场，则外球通量仅剩平面波部分。出射表示给
\[
         a_U(\omega)-a_I(\omega)
               =-\frac1{4\pi}\int_P u_I(x;-\omega)\,d\mu(x).
\]
确实系数乘 \(4\pi\) 是大球上 \(Y\partial_r e^{-i\omega\cdot x}-e^{-i\omega\cdot x}\partial_rY\) 的积分，故与上述绿式同号。结合 (3) 得 (1) 余项。辅助方向只用于测试误差，无需增加实验数据。
