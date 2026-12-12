# 第十五轮　圆形交缝的波数代数性

[角度与横截面递推](../../experiments/danus/signed-runs/round15-rim/ef894e878664b6fa.md) · [首项方位频率限制](../../experiments/danus/signed-runs/round15-filter/c986dd073bbb5389.md) · [本项送审提案](../../experiments/danus/signed-runs/round15-wave/proposal.json)

## 1　两个局部球面片能固定哪些参数

设两个非空有界连通光滑声软障碍物位于三维，各自的外域连通。对同一 \(k>0\)、同一实单位方向 \(d\) 的入射平面波 \(e^{ikd\cdot x}\)，假设两者的完整复远场相等。再假设有一段横交弧，其公共外域楔属于无界公共分支，两张暴露真壁直到该弧分别落在两张固定的普通实球面上。不要求整个障碍物为球或旋转对称。

取柱坐标 \((\rho,\varphi,z)\)，使两球的交圆为 \(\rho=a>0,z=0\)，并令
\[
 w=\frac{\rho+iz-a}{\rho+iz+a}=r e^{i\theta}.
\]
两条局部边界射线为 \(\theta=A,B=A+\alpha\)，其中 \(0<\alpha<\pi\)。前驱已将可能情形约化为 \(\alpha=p\pi/q\)，\(p,q\) 互素且 \(q\ge3\)。设
\[
 L=(A+B)/\pi,\qquad
 s=\begin{cases}
 2q & L\in\mathbb Z,\ p+qL\ \text{为奇数},\\
 q & \text{其余情形},
 \end{cases}
 \qquad
 b_0=\begin{cases}
 (s-3)/2 &s\ \text{奇},\\
 (s-4)/2 &s\ \text{偶}.
 \end{cases}
\]

**定理。** 如果上述真实匹配成立，则
\[
 \lambda=k^2a^2\quad\text{在}\quad
 K=\overline{\mathbb Q}(e^{iA})
 \quad\text{上代数，次数至多 } b_0 .
\]
当 \(b_0=0\) 时没有匹配。固定两张局部球面及其暴露方向后，\(K\) 可数，半径 \(a\) 固定。因此即使任意改变其余壁面和实入射方向，能有匹配的 \(k>0\) 至多可数。

这一结论约束的是无量纲量 \(k^2a^2\)。若 \(e^{iA}\) 超越，并未证明它在 \(\mathbb Q\) 上代数。固定 \(k\) 而允许所有球面位置和尺度变化时，也不能直接排除全部匹配。

## 2　首个共振条件作为波数多项式

由前驱 `c986dd073bbb5389`，原来的暴露弧延伸为整圆。取物理总场的一个实相 \(U\)，在 \(\sqrt\rho\,U\) 最先不恒零的横向 Taylor 阶 \(n\) 上选一个非零方位 Fourier 系数 \(M\in\mathbb Z\)。记 \(D=1/4-M^2\in\mathbb Q\)，用 \(u=\theta-A\) 归一化该频率的首项角函数为
\[
 f_n(u)=\sin(nu),\qquad q\mid n .
\]
不对 \(n\) 预设上界。以下仅处理横向 Taylor 多项式到 \(n+s\) 阶，所需系数满足
\[
 (\partial_u^2+m^2) f_m
 =-\sum_{j\ge 2} V_j f_{m-j},\qquad
 \sum_{j\ge2}V_j r^{j-2}
 =\frac{4\lambda}{(1-2r\cos\theta+r^2)^2}
 +\frac{4D}{(1-r^2)^2}.
\]
每个 \(f_m\) 在 \(u=0,\alpha\) 都为零，低于 \(n\) 的系数为零。

沿用前驱在 \(n+s\) 阶的相容条件 \(P(\lambda)=0\)。可在先满足左端值后取右端失配量作 \(P\)。加倍情形按前驱作反射投影，消去 \(n+q\) 阶的自由正弦。具体地，关于实轴反射保方程并交换两条整直线，次数 \(m\) 上的角作用为 \(f(u)\mapsto(-1)^{mL} f(\alpha-u)\)。首项正弦与 \(n+q\) 次核正弦的反射本征值之比为 \((-1)^{p+qL}=-1\)，故可投影到首项所在分支。每个齐次多项式在一条射线上为零就沿整条直线为零，此处只在有限阶展开中使用反射。

在次数 \(m\) 的角方程中，右边三角多项式的角频率绝对值 \(\le m-2\)。除以 \(m^2\) 减各频率平方即可求特解，再用 \(m\) 次谐波调整两个端值，有中间共振时使用上述反射投影。这一算法只用代数运算和 \(e^{iA},e^{i\alpha}\) 的整次幂，其中后者是单位根。于是 \(P\in K[\lambda]\)，不必在系数中引入角区间的长度。

将递推展开为步长 \(j\ge2\)、总步长 \(s\) 的各项。每步带一个 \(\lambda\) 或 \(D\)，纯径向路径保留原始 \(\sin(nu)\)，终端失配恒为零。要出现非径向项，必须有至少一个 \(\lambda\)。当 \(s\) 奇时至少有一步长度 \(\ge3\)，当 \(s\) 偶时要么有一步长度 \(\ge4\)，要么至少两步长度 \(\ge3\)。所以
\[
 \lambda\mid P,\qquad \deg_\lambda P\le b_0+1 .
\]
最高可能次数的贡献只能来自全部取 \(\lambda\) 的路径。再加一步 \(D\) 将超出总步长，或迫使所有步长都是 \(2\) 而全径向。余下要证明的是这个最高系数永不为零。

## 3　把最高系数化为移界计算

为算最高系数，暂取 \(D=0\)，且把势替换为
\[
 4\lambda/|1-\varepsilon w|^4.
\]
第 \(j\) 步带上 \(\varepsilon^{j-2}\)。因此最高项 \(\lambda^{b_0+1}\) 对应奇 \(s\) 的一次 \(\varepsilon\) 项，或偶 \(s\) 的二次 \(\varepsilon\) 项。更低阶 \(\varepsilon\) 的失配由步长奇偶性及纯径向项自动为零。在计算这些有限阶系数时取任意 \(\lambda>0\) 即可。这里 \(D=0\) 只用于提取系数，不把它当作物理方位频率。

使用保角变换
\[
 \xi=\frac w{1-\varepsilon w}=R e^{i\theta'},\qquad u'=\theta'-A .
\]
由导数的模平方，方程在新坐标中变为 \(\Delta_\xi+4\lambda\)。逆映射 \(w=\xi/(1+\varepsilon\xi)\) 使两条射线分别变成
\[
 u'=\arcsin(\varepsilon R a_1),\qquad
 u'=\alpha+\arcsin(\varepsilon R a_2),\qquad
 a_1=\sin A,\quad a_2=\sin B.
\]
若所求最高系数为零，按上一节的有限阶递推就能同时求解方程和两条零边值直到 \(n+s\) 阶，奇 \(s\) 在模 \(\varepsilon^2\) 下成立，偶 \(s\) 在模 \(\varepsilon^3\) 下成立。变换在零点的微分是恒等，且 \(R=r+O(r^2)\)，故复合后也会有对应的有限阶解。在 \(\varepsilon=0\) 取仅由首项正弦产生的径向解，中间自由正弦已用反射消除，最后的自由正弦不影响失配。

记 \((x)_j=x(x+1)\cdots(x+j-1)\)，\((x)_0=1\)。自由方程的归一化正则径向基为
\[
 \Phi_j(R)=R^j\sum_{\ell\ge0}
 \frac{(-\lambda R^2)^\ell}{\ell!\,(j+1)_\ell}.
\]
乘 \(j\) 次正余弦后代入方程即可验证。反过来，逐次减掉首个非零齐次调和项对应的这种解，便得到任意有限阶自由解的展开。直接比较系数有
\[
 R\Phi_j=\Phi_{j+1}-\frac{\lambda R\Phi_{j+2}}{(j+1)(j+2)}
 =\sum_{\substack{h>0\\h\ \mathrm{奇}}}C(j,h)\Phi_{j+h},
 \qquad C(j,h)=\frac{(j+h)j!(-\lambda)^{(h-1)/2}}{(j+h)!}.
\]
这里的负号不可省略。各和只需截到所求阶数。

## 4　一次和二次相容条件

零阶解为 \(\Phi_n\sin(nu')\)。一次修正需要在未移动的两条边分别取值
\[
 -n R\Phi_n a_1,\qquad
 -n R\Phi_n\cos(n\alpha)a_2 .
\]

若 \(s\) 奇，则 \(s=q\)。在 \(n+s\) 次共振，自由解同一径向系数的两个端点值之比由余弦决定，故必须 \(a_2=\cos(s\alpha)a_1\)。此等式要求 \(\sin^2 B=\sin^2 A\)，又 \(0<B-A<\pi\)，故 \(L\) 为整数且 \(a_1\ne0\)，\(a_2=(-1)^{L+1}a_1\)。因 \(q\) 奇，这恰会触发加倍条件，矛盾。

若 \(s\) 偶，对奇数 \(0<h<s\)，一次修正的 \(n+h\) 模态为
\[
 -nC(n,h)\Phi_{n+h}
 \big[a_1\cos((n+h)u')+B_h\sin((n+h)u')\big],
 \qquad
 B_h=\frac{a_2-a_1\cos(h\alpha)}{\sin(h\alpha)}
\]
（分母非零时）。加倍且 \(h=q\) 为奇数时，\(a_2=a_1\cos(q\alpha)\)，此时 \(B_q\) 任取。偶数增量不能贡献到下一步的 \(n+s\) 次检验，因为乘 \(R\) 只产生奇数增量。

二次边值由一次修正的角导数分别乘以 \(-R a_1,-R a_2\) 给出。反正弦无二次项，零阶解的二次角导数又恰在两端为零。令 \(e=\cos(s\alpha)\)，将右端的 \(\Phi_{n+s}\) 系数除以 \(\cos(n\alpha)\)，再减去左端该系数的 \(e\) 倍。利用
\[
 C(n,h)\,C(n+h,s-h)(n+h)
 =\frac{(n+s)n!(-\lambda)^{s/2-1}}{(n+s)!}(n+h)^2,
\]
相容条件化为
\[
 \sum_{\substack{0<h<s\\h\ \mathrm{奇}}}(n+h)^2 R_h=0,
\qquad
 R_h=\frac{(a_2^2+e a_1^2)\cos(h\alpha)-(1+e)a_1a_2}{\sin(h\alpha)}.
\]
唯一需另算的奇数中间共振 \(h=q\) 用未除分母的式子
\[
 R_h=a_2[-a_1\sin(h\alpha)+B_h\cos(h\alpha)]-e a_1 B_h .
\]
此时 \(e=1\)，代入 \(a_2=a_1\cos(q\alpha)\) 可见 \(R_q=0\)，与自由参数无关。

## 5　配对后用单位根排除抵消

* 若 \(s=q\) 偶，则 \(p\) 奇且 \(e=-1\)。若 \(a_2^2=a_1^2\)，则 \(L\) 整数而必加倍，故此处 \(R_h=(a_2^2-a_1^2)\cot(h\alpha)\)，公共因子非零。
* 若 \(s=2q\)，令 \(\eta=a_2/a_1=\pm1\)，则 \(a_1\ne0\)，非共振时 \(R_h=2a_1^2(\cos(h\alpha)-\eta)/\sin(h\alpha)\)。

两种情形均有 \(R_{s-h}=-R_h\)，正中项若出现也为零。配对并除去 \(2n+s\)，只需排除
\[
 \sum_{\substack{0<h<s/2\\h\ \mathrm{奇}}}(2h-s)R_h=0 .
\]
先移去非零公共因子，再将三角比写成 \(\zeta=e^{i\alpha}\) 的有理式并移去公共虚数单位。这样只需在分圆域上操作，不必假设 \(a_1,a_2\) 是代数数。

若 \(p\) 奇，取分圆域自同构把 \(\zeta\) 送到 \(e^{i\pi/q}\)，二者都是本原 \(2q\) 次单位根。若 \(p\) 偶，此处只可能是 \(q\) 奇的加倍情形，把 \(\zeta\) 送到 \(e^{i(\pi-\pi/q)}\)，二者都是本原 \(q\) 次单位根。用变换后的角重新读回三角式。未加倍时 \(0<h<q/2\)，所有余切严格为正。加倍时 \(h\) 奇且 \(h<q\)，所有正弦严格为正，\(\cos-\eta\) 也全为同一严格符号。每种情形都至少有一项，且 \(2h-s<0\)，不可能相消。

因此最高 \(\lambda\) 次系数非零。除去 \(\lambda>0\) 即得到第 1 节的次数界。本结论没有检验其余低阶系数是否同时相容，也没有将可能的代数根认作物理匹配。

**证据。** [原稿文本审阅](../../experiments/danus/signed-runs/round15-wave/gateway-error/verification.json)给出 `correct`，但[对应的原生网关回执](../../experiments/danus/signed-runs/round15-wave/gateway-error/receipt.json)为 HTTP 500，该次提交没有事实 ID。补入无量纲半径的推论并简化径向递推后，[事实 378a93a4a03ffd56](../../experiments/danus/signed-runs/round15-wave/378a93a4a03ffd56.md) 已入图，[核验 28ede84a31548f58](../../experiments/danus/signed-runs/round15-wave/receipt.json)。本文的推导未在 Lean 中形式化。
