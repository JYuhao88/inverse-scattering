# 第 1440 轮　实际有限双环上的精确二重零谱，三参数压缩证书

[上轮固定图](spectrum-1439.md) · [球算术源码](../../experiments/certify_double.py) · [远端证书](../../experiments/devcloud/double-1440/20261222T163334Z-2a737c71.txt) · [物理压力](pressure-1440.md)

## 一　可复核的存在性结论

取[低阶差商的回执](../../experiments/devcloud/collar-1439/20261222T160203Z-c3e85593.txt)最后一行以 point 起头的前 25 个十进制数为精确有理数，按[原坐标](spectrum-1439.md)定义 \(F_0,\ell,R\)。特别是 \(\ell=0.7065381079877758,\ R=20.795829880457017\)。本轮在标准欧氏三球中变动
\[
 F_h(w)=F_0(w)+h_1 e^{-\ell} w+(h_2+i h_3)w^{-1},
 \qquad h\in\mathbb R^3,\quad |h|\le r=0.0002 .
\]
内外真壁取 \(1,e^\ell\) 两圆。波数为一。结论如下。

1. 整个参数球均为合法的严格嵌套三维实心环面，图在闭双环至 \(e^{2\ell}\) 正则单叶。
2. 球内存在唯一 h 使真实夹层的**轴对称** Dirichlet 核在能量一恰二重。此处三个实参数到对称二阶有效矩阵的微分可逆。没有对其他方位的共振重数作断言。
3. 这个结论可作为谱约束求解的一个真实起点。它本身对入射和出射未施加方程。下篇独立审查纯束匹配。

第一项由上轮整环星形判据直接验证。两端角导数分子下界均大于 .30，去掉一次绕转后的实部下界均大于一。两条圆上 \(f=F_0-R,L=wF_0'\) 的变化都至多 \(d=(e^{s-\ell}+e^{-s})r,\ s=0,2\ell\)。程序以两份 Laurent 模和 S、T 控制 f 与 L，验证 \(d(S+T+d)<.30,\ d<1,\ S+d<R\)。因此前述正量仍正，调和原理与固定辐角的径向单调性完成证明。

## 二　精确无限维消元

拉到 \(0<t<\ell,\ w=e^{t+i\theta}\) 的实圆柱，取归一测度 \(dt\,d\theta/(2\pi\ell)\)。共形拉回及半密度共轭给出零空间问题
\[
 A(h)=-\partial_t^2-\partial_\theta^2-B(h),\qquad
 B(h)=|w F_h'|^2(1+1/(4(\Re F_h)^2)).
\]
取两端零迹。下文用复 Fourier 坐标表示实算子。P 为正交投影到 \(\sqrt2\sin(n\pi t/\ell)e^{im\theta}\)，\(1\le n\le12, |m|\le13\)。记 \(Q=1-P,\ A_0=A(0)\)，
\[
 L=P A_0 P,\quad B_1=P B(0)P,\quad B_2=P B(0)^2P,\quad
 E=B_2-B_1^2=P A_0 Q A_0 P.
\]
代码中的矩阵与数学符号按此节重新命名。L 中的微分部分对角精确。\(B_1,B_2\) 由[上轮完整谱核查第三节](spectrum-1439.md)的 Laurent 乘积、精确径向积分和余项公式包围，这里次数取 40。高部 \(Q A_0 Q\ge\tau Q,\ \tau>142\)，用同一文的高频下界减势上界，不再减谱隙。

取 \(V=(X,V_y)\) 为浮点建议、逐列强制实对称的方阵。首两列 X 对应建议的第二、第三位，剩余列中第一列是建议的最低位。\(V^*V-I\) 的最大绝对行和小于 \(10^{-7}\)，故它们确实给出一组基。用浮点正缩放对角阵 W 令 \(Y=V_yW\)。用来消去的坐标为
\[
       J(d,q)=Yd+q/\sqrt{\tau},\qquad q\in QL^2 .
\]
两组列 X 与 J 不必正交。设 \(x\ge\|X\|,\ y\ge\|J\|\)，程序以 Gram 偏差的行和及缩放包围它们。令
\[
   H=X^*A X,\quad U=J^*A X,\quad D=J^*A J,\quad
   S=H-U^*D^{-1}U.
\]
这里 D 取自然 Dirichlet 域，交叉项有限秩有界。D 可逆时，原核恰为
\[
                  (X-JD^{-1}U)\ker S .                              \tag{1}
\]
由 V 与高频坐标给出可逆分解，先测试全部 J 列再测试 X 即得。S 是实对称二阶矩阵。

## 三　中心和导数余项

以 \(\|\cdot\|\) 表算子范数，带 F 记矩阵 Frobenius 范数（从低维到 Hilbert 空间时即 Hilbert–Schmidt 范数）。代码中 res、off、dy、mix 为以下上界，
\[
 \|H(0)\|_F\le a,\quad \|U(0)\|_F\le b,\quad
 \|Y^*A_0Y-\operatorname{diag}(-1,1,\ldots,1)\|\le d,\quad
 \|Q A_0Y/\sqrt{\tau}\|\le e .
\]
第一、三项为直接压缩，第三项用绝对行和。第二项按上下块平方相加，高块用 \(X^*EX/\tau\) 的迹。最后一项用 \(Y^*E Y/\tau\) 的行和开方。因此中心 D 与低块符号阵、高块 \(Q A_0 Q/\tau\) 组成的可逆块对角阵相差至多 \(d+e\)。后者的逆范数至多一，前者的逆范数至多 \(\beta_0=1/(1-d-e)\)。

令 \(G\ge\sup |wF'_0|,\ \rho_-\le\inf\Re F_0\) 用真实半环上的 Laurent 项模和计算。单位三参数速度使 F、\(wF'\) 均改变至多 \(u=\sqrt2\)。令
\[
\begin{aligned}
 B_{\rm lin}[v]&=2\Re(\overline{w F'_0}\ w(\delta_v F)'),\\
 D_*&=2u^2 r+\frac{2u(G+ur)}{4(\rho_--ur)^2}
               +\frac{u(G+ur)^2}{2(\rho_--ur)^3},\\
 N&=2uG+D_*,\qquad \Delta=r N .
\end{aligned}
\]
逐项微分得 \(\|B'(h)[v]-B_{\rm lin}[v]\|_\infty\le D_*|v|\)，故 \(\|A(h)-A_0\|\le\Delta\)。因此全球上
\[
   \|D^{-1}\|\le \beta=(1-d-e-y^2\Delta)^{-1},\qquad
   \|U\|_F\le b+\sqrt2\,y x\Delta .
\]
最后的 \(\sqrt2\) 来自两列。为使其与程序中的范数约定一致，下节单独核查这项。

## 四　压缩不等式

把实对称二阶矩阵按 \((11,22,\sqrt2\,12)\) 打包，欧氏范数即 F 范数。使用固定三阶实矩阵
\[
 {\cal L}v=\operatorname{pack}(-X^*B_{\rm lin}[v]X),\qquad
 K\ge\|{\cal L}^{-1}\| .
\]
程序把各速度 Laurent 单项与 \(w F'_0\) 交叉相乘，以同样的指数余弦积分精确压缩。按行存的是 \({\cal L}^{\mathsf T}\)，逆的 F 范数为 K 的可用上界。其它项按上节保留为误差。

令 \(b_r=b+\sqrt2 yx\Delta\)。在闭球上对
\[
              h\longmapsto h-{\cal L}^{-1}\operatorname{pack}S(h)
\]
原点像和 Lipschitz 常数分取上界
\[
 \begin{aligned}
 {\cal Y}&=K(a+\beta_0 b^2),\\
 {\cal Z}&=K\left(\sqrt2 x^2D_*+2 b_r\beta yxN+
                                 b_r^2\beta^2 y^2 N\right).
 \end{aligned}
\]
第一项导数估计用二阶矩阵的 F 范数至多为算子范数的 \(\sqrt2\) 倍。微分 \(U^*D^{-1}U\) 时，若微分一边的 U，则另一边用 F 范数 \(b_r\)，微分项只须算子范数 \(yx N\)。若微分中间，使用逆导数公式及 \(\|D'\|\le y^2 N\)。\(U-U(0)\) 的两列合并时同样必须保留 \(\sqrt2\)。这也是[首份回执](../../experiments/devcloud/double-1440/20261222T162743Z-5c8938fb.txt)的[第一版程序](../../experiments/devcloud/double-1440/original/certify_double.py)遗漏的一项。首版的压缩数值作废，纯矩阵工具函数没有受此错误影响。

[更正后重跑](../../experiments/devcloud/double-1440/20261222T163334Z-2a737c71.txt)得 \(K<2.203,\ d<10^{-11}, e<.035\)，在 \(r=.0002\) 有
\[
 {\cal Y}<.00005857,\qquad {\cal Z}<.619,\qquad
 {\cal Y}/r+{\cal Z}<.911 .
\]
因此严格压缩且映入球内。唯一不动点正是 \(S=0\)，在此导数可逆由 Neumann 级数给出。式 (1) 给出恰二重，其他 h 不可能有二重核。上轮固定中心的排除证明尤其给出本次解不在零位移点。证毕。
