# 第 795 轮　临界薄层的实相、局部电流及五轮反审

[794 放大及任意重数](slab-794.md) · [793](local-793.md) · [792](layer-792.md) · [791](joint-791.md) · [149 原提问](literature/operators.md)

## 一　结论和两种极限

沿用 794 的**完全同测**试验。固定原件、\(k,d\)，外壁 \(\Gamma=\partial O\)，\(q=\partial_\nu U_O\)，\(\nu\) 朝外。仍假定 \(\epsilon^2\|V_\epsilon\|_\infty\le C\)。设
\[
       \epsilon^2 V_\epsilon\ge-\alpha^2-o(1),\qquad \alpha=\pi/2 .
\]
对 794 的任意收敛子列，记 \(w\in E\) 为自由壳极限，\(b=\partial_\nu w\)。有以下必要条件。

* 若 \(w\ne0\) 且缩放势渐近同号，即正部或负部一致趋零，则 **\(b=q\)**。这已经迫使原真空对同测。特别地，固定原先不同测的对，若 \(-c-o(1)\le\epsilon^2V_\epsilon\le o(1)\) 且 \(c<\pi^2/4\)，则不能实现该试验。正势加一致趋零的反号部分也不能。
* 若 \(w=0\)，不必渐近同号。则
\[
  q\perp\{\partial_\nu e|_\Gamma:e\in E\},\quad
  g_\epsilon(y):=-u_\epsilon(y-\epsilon\nu(y))/\epsilon
         \longrightarrow q(y)/\alpha\quad\text{一致}.                 \tag{1}
\]
若 \(E=0\)，还必须有
\[
                  \Im(\bar q\,\Lambda_\Omega q)=0
                      \quad\text{逐点于 }\Gamma ,                    \tag{2}
\]
其中 \(\Lambda_\Omega\) 是自由壳在频率 \(k\) 处内壁零迹的外端 Dirichlet 到外法导映射。
* 例如 \(k^2<\lambda_1^D(\Omega)\) 且 \(q\) 落在任一过零点的闭半平面时，连上述临界试验也不可能。没有预设势只依赖法距。

这些是改变真空方程后的必要条件。原题仍缺排除固定对的真实法导本来就在完整夹层像中。对真同测对取零势始终通过此处的极限检验。

## 二　临界平层不存在别的有界剖面

取 794 式 (2) 任一壁点放大极限，\(q\ne0\) 时用 \(-q\) 除，记为实函数 \(u\)。写 \(s\) 为向内高度、\(Y\) 为水平坐标。则 \(u=s\) 于 \(s\le0\)，在 \(s\ge1\) 有 \(u=\rho s+O(1)\)，\(\rho=b/q\) 为实。令
\[
 \phi(s)=\sin(\alpha s)/\alpha\quad(0\le s\le1),\qquad
 \phi(s)=1/\alpha\quad(s>1).
\]
商 \(v=u/\phi\) 在 \(s\downarrow0\) 一致趋一，由平移一致的局部 \(C^{1,\beta}\) 界即得，且
\[
  \operatorname{div}(\phi^2\nabla v)
      =(W+\alpha^2\mathbf 1_{s<1})\phi^2 v,\quad s>0 ,
\]
右端系数非负。\(W\) 是放大后势的弱星极限。

若 \(\rho\le0\)，则 \(v\le1\)。否则取趋向大于一的上确界的点，高度可限制在 \(0<s\le1\)。确实在较深半空间 \(v\) 调和且上方有界，对任意 \(\delta>0\) 可减 \(\delta(s-1)\) 并切向平移取极限排除高处内最大，再令 \(\delta\downarrow0\)。在层内再次平移取极限，上确界在某正高度取到。正最大值的强极值原理迫极限为常数，与零端商一致趋一矛盾。这里及以下的内极值只在 \(s>0\) 的局部使用，\(\phi^2\) 局部严格正且一阶连续。

现在 \(u>0\) 于零面内侧的统一小条带。差 \(h=\phi-u\ge0\) 满足
\(\Delta h=-\alpha^2h-(W+\alpha^2)u\le0\)，零端值和导数均零。Hopf 引理迫条带上 \(h=0\)，再由商达到正最大值得 \(v\equiv1\)。所以 \(\rho<0\) 不可能，\(\rho=0\) 时唯一剖面是 \(\phi\)，此时 \(W=-\alpha^2\) 几乎处处于薄层内。若 \(\rho>0\)，同一平移方法排除商的负极小，因为深处趋正无穷，零端趋一。强极小原理再给 \(u>0\) 于 \(s>0\)。若 \(q=0\)，全部极限恒零，见 794。

## 三　有非零自由模时的同号刚性

若 \(W\ge0\)，有界函数 \(u-\rho s\) 在半空间次调和且零端为零，故 \(u\le\rho s\)。若 \(W\le0\) 则 \(u\ge\rho s\)。此半空间比较可同样减 \(\delta s\) 后平移取极限。只要在一个内点相等，强极值原理就给 \(u=\rho s\)，从零端导数得 \(\rho=1\)。

在 \(\Omega_\epsilon\) 内把 \(u_\epsilon\) 与任意 \(e\in E\) 做共轭 Green 配对，得
\[
           \int_\Gamma (g_\epsilon-b)\overline{\partial_\nu e}
                   \longrightarrow0 .                              \tag{3}
\]
事实上移动面上 \(e=-\epsilon\partial_\nu e+O(\epsilon^2)\)。\(u_\epsilon\) 在该面梯度一致有界（794 放大），其外法导按光滑测试弱趋 \(b\)，将测试光滑延入领内，Green 式将该配对变为体积分和 \(O(\epsilon)\) 值迹项即可。平行面的面积比趋一。

取 \(e=w\)。在任一点 \(y\) 及任何移近的点列上，(3) 实部被积函数的每个子极限均为
\(\rho |q|^2(u(0,1)-\rho)\)，或在 \(q=0\) 时为零。渐近同号保证全部子极限同号。若某点 \(b\ne0\) 且 \(b\ne q\)，则在该点所有子极限均严格同号，故在一个固定小片上对全体充分小参数有统一严格余量，否则取逼近该点的反例子列。紧性也给全壁反号部分一致趋零。这与 (3) 矛盾。非零 \(w\) 的外压非零点稠密，由边界 Cauchy 唯一性得，故 \(b=q\) 在全壁成立。用该模和外部解拼接即可得原真空同测。严格次临界的 \(w=0\) 已由 794 排除。

## 四　零自由模留下的另一相检验

若 \(w=0\)，第二节给每个移动点的同一放大剖面 \(-q(y)\phi(s)\)。故 \(g_\epsilon\to q/\alpha\) 一致，且薄层内切向梯度 \(\nabla_T u_\epsilon=o(1)\) 一致。这是局部 \(C^1\) 紧性与任意底点列上的极限唯一性，不要求势有导数。将 (3) 对每个 \(e\) 使用即有 (1)。

设 \(E=0\)。在深部令 \(v_\epsilon=-u_\epsilon/\epsilon\)，令 \(v\) 为外端 \(q/\alpha\)、内端零迹的自由壳解。则
\(\|v_\epsilon-v\|_{L^\infty(\Omega_\epsilon)}\to0\)，对差用 794 的调和提升和无近簇余项即可。取实光滑测试 \(\eta\)，在外领沿法线常值，内领取零。因乘法势实，电流无散，且外壁零值，所以
\[
 \int_{\Omega_\epsilon}\nabla\eta\cdot
          \Im(\bar v_\epsilon\nabla v_\epsilon)=o(1).
\]
实际把等式先写在整壳，薄层项至多为
\(C\epsilon^{-2}\epsilon\sup|u_\epsilon|\sup|\nabla_Tu_\epsilon|=o(1)\)。

**为何深部体积分可以取极限。** 给任一自由解 \(h\) 在 \(\Omega_\epsilon\) 上连续光滑至壁或有 \(C^1\) 迹，有统一界
\[
 \left|\int_{\Omega_\epsilon}\nabla\eta\cdot\Im(\bar h\nabla h)\right|
     \le C_\eta\|h\|_\infty^2 .                                      \tag{4}
\]
为证它取光滑非负定义函数 \(\delta\)，在两壁附近等于内距，中间有一致正下界，各固定阶界统一。以 \(\delta\) 测
\(\Delta |h|^2=2|\nabla h|^2-2k^2|h|^2\)，分部两次得
\(\int\delta|\nabla h|^2\le C\|h\|_\infty^2\)。内区直接用该界。在外领坐标 \((y,s)\)，\(s\) 从移动面向内计，含面积元的电流积分分成光滑有界系数乘 \(j_a=\Im(\bar h\partial_a h)\) 的各切向分量。系数用分割统一紧支在坐标片和领内远端。用 \(1=\partial_s s\) 分部，零端边界项消失。代入
\[
          \partial_s j_a=\partial_a j_s+
                        2\Im(\partial_s\bar h\,\partial_a h).
\]
第一项再切向分部，所有余项由 \(\int s(|h||\nabla h|+|\nabla h|^2)\) 控制。由此得 (4)。取 \(h=v_\epsilon-v\)，差的二次项趋零，交叉项中含差梯度的项再分部一次，用 \(\partial_\nu\eta=0\) 和 \(v\) 光滑即得收敛。这避免从值迹一致收敛直接推断法导强收敛。与 [Shen 定理 1.1](https://arxiv.org/abs/1308.6226) 的调和 DtN 交换子思路可比较，这里直接给出自由 Helmholtz 所需证明。

于是 \(\int_\Omega\nabla\eta\cdot\Im(\bar v\nabla v)=0\)，分部，外壁测试任意即得 (2)。

最后若 \(k^2<\lambda_1^D(\Omega)\) 且 \(q\) 落在闭半平面，旋相后 \(\Re v\) 的边值非负且不恒零。用负部测试及强极小原理得 \(\Re v>0\) 于内部。故有界幅角 \(\theta=\arg v\) 满足 \(j=|v|^2\nabla\theta\)。在向内偏移两壁后的子域上分部，
\(\int |v|^2|\nabla\theta|^2 =\int_{\partial}\theta\,j\cdot\nu\)，右边由 (2)、内壁零值及连续性趋零。故 \(v\) 为常相，违反真实 \(q\) 两实列独立。

## 五　五轮复查与退出条件

* 791 的同相注入已在 356。不同相位的联合谱界在真同测点退化。792 在任意原先不同测的正距对上确实给出这种不同相位，秩三势保存了真空内壁附近的场。改变了介质，只是反查。
* 793 的实投影用于两端都固定的情形。外壁全零而深部场未定时，必须重新用 794 的移动谱隙，不能直接预设深部非零。独立 AI 复核了 Green 符号、任意重数及临界剖面。本节结论为纸笔推导。
* 794–795 真正新增的是有任意切向微振荡时的局部势约束。对严格同号次临界势还可由薄层法向 Dirichlet–Neumann Poincaré 和 min–max 作谱排除，故本轮把主要精力放在允许小量反号部分和临界点。对 \(w=0,\ E\ne0\)，(1) 仍可能成立。若另有 §六的实际下界，还须满足 Robin 谱条件。对 \(E=0\)，(2) 未知是否必失败。对超临界势不声称相同分类。
* 近五轮对原题没有全称闭合。下一步退出薄层常数优化，独立重启固定真空对，从 \(q\) 的逐点实比例与真夹层复法导之间的差异反查。尤其检验是否能由真空层的几何条件强迫比例为一，及是否仅回到等价判据。800 前全面重审。

## 六　加强实际下界后，任意重数下的 Robin 谱条件

本节只讨论 \(w=0\)，额外要求实际势逐点几乎处处满足
\[
              \epsilon^2 V_\epsilon\ge-\alpha^2 .                    \tag{5}
\]
若误差为一致 \(o(\epsilon)\) 也可把下面的负部移入消失项。一般 \(o(1)\) 不足以作该步。取 \(H\) 为两主曲率之和，球面朝外取正。则存在自由壳解 \(v\)，在内壁为零，外壁值为 \(g=q/\alpha\)，不论 \(E\) 维数如何，在 \(g\ne0\) 处均有
\[
       \partial_\nu v=-(H/2+\sigma)g,\qquad
                  \sigma\ \text{实且非负}.                           \tag{6}
\]
因此，内端仍用 Dirichlet、外端改用 \(\partial_\nu+H/2\) 的 Laplace 谱计数须满足
\[
       N_{\rm Robin}(\le k^2)\ \ge\ N_{\rm Dir}(\le k^2)+2 .          \tag{7}
\]

**证明。** 在深部和薄层均取 \(v_\epsilon=-u_\epsilon/\epsilon\)。记 \(J(y,t)\) 为平行面面积比，\(H_t=-\partial_t\log J\)。第二节的极限唯一性及一阶收敛还给
\[
   v_\epsilon(y-\epsilon l\nu)/\sin(\alpha l)=g(y)+o(1)
       \qquad (0\le l\le1)
\]
一致成立，零端按法导解释。令
\[
  d\mu_\epsilon(y)=\epsilon^{-1}\int_0^1
        \big(\alpha^2+\epsilon^2V_\epsilon(y-\epsilon l\nu)\big)
                           \sin^2(\alpha l)\,dl\,dS_y .
\]
它是正测度。给任意固定光滑测试 \(f(y)\)，在薄层用
\(\eta=J^{-1/2}f(y)\sin(\alpha t/\epsilon)\) 做双线性 Green 配对。\(J^{-1/2}\) 消去了含一阶快速导数的项，因
\(2\partial_t J^{-1/2}+(\partial_t\log J)J^{-1/2}=0\)。故 \( (-\Delta-k^2+V_\epsilon)\eta=(\alpha^2/\epsilon^2+V_\epsilon)\eta+O_f(1)\)。在移动面上 \(\partial_t\eta=H_\epsilon\eta/2\)，薄层外法向在此为 \(\partial_t=-\partial_{\nu_\epsilon}\)，\(\nu_\epsilon\) 为深区外法向。两函数在原壁均零，得到
\[
 \int_\Gamma f\sqrt{J(y,\epsilon)}
     \left(\partial_{\nu_\epsilon}v_\epsilon+H_\epsilon g_\epsilon/2\right)
   =-\int_\Gamma f (g+o(1))\,d\mu_\epsilon +O_f(\epsilon).            \tag{8}
\]
左端按原壁面积元，右端括号内为一致小量，尚不能预设 \(\mu_\epsilon\) 总量有界。

将 \(v_\epsilon\) 作 794 §二分解。近簇部分的系数范数记作 \(L_\epsilon\)，其余部分一致有界。其余部分的自由方程右侧也有界，因为原解每个近簇系数乘相应 \(\lambda_\epsilon-k^2\) 由调和提升控制。故其外法导按任意固定光滑测试都是 \(O_f(1)\)，用延入域内的测试再作 Green 配对即可。这里也允许平行面的 Jacobian 因子，拉回后测试各阶一致有界。

反设可取 \(L_\epsilon\to\infty\)。按 \(L_\epsilon\) 除后近簇部分趋于某个归一化 \(a\in E\)，外法导也趋其法导。对 \(g\ne0\) 的任一相对紧开片，取非负光滑截断 \(\chi\) 在该片等于一且支于 \(g\ne0\)，代 \(f=\chi\bar g\) 入 (8) 并取实部。正测度性及 \(\Re(\bar g(g+o(1)))\ge |g|^2/2\) 给该片上 \(\mu_\epsilon/L_\epsilon\) 质量一致有界。因此再以任意局部测试过极限，得到 \(\partial_\nu a\) 为 \(-g\) 乘非负测度。它是光滑函数，故在该片上比值是非正实函数。由 (1) 又有 \(\int\bar g\partial_\nu a=0\)。故在所有 \(g\ne0\) 处 \(\partial_\nu a=0\)，违反 Cauchy 唯一性。

于是 \(L_\epsilon\) 有界。取子列近簇项趋于自由模，余项中调和提升的迹一致趋 \(g\)，故提升在拉回后趋固定调和提升。可用固定光滑极限解限制至移动域和最大值原理验证。非簇零迹项有统一 \(H^2\) 界，拉回后取一致收敛子列。得到所需自由解 \(v\)，法导按测试收敛由 Green 公式得。再用上段正测度论证，无需除 \(L_\epsilon\)，由 (8) 得 (6)。没有在 \(g=0\) 点除以它。若恰为常临界势 \(\epsilon^2 V_\epsilon=-\alpha^2\)，则 \(\mu_\epsilon=0\)，故全壁满足齐次 Robin 条件。

\(v\) 的实虚列边值线性独立。在它们的实张成上，Robin 二次型减 \(k^2\) 倍质量由分部和 (6) 为非正，零迹处乘积为零。与全部低于或等于 \(k^2\) 的 Dirichlet 模的交叉型都为零，因为测试模边值为零且 \(v\) 满足自由方程。这两个空间直和，由极小极大即得 (7)。该加强由独立复核提出。其适用前提仍是**改后精确匹配且深处极限为零**，不能要求任意见证原题同测的自由模满足 (7)。
