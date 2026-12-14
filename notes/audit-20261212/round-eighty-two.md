# 第 82 轮 D 独立实验｜复化外壁给出的截面约束和三维双零反例

2026-12-14。这里从声软边界条件开始，文献仅采用下文列出的外部论文。所有参数均为给定几何的参数，无需改变障碍物或复测。

[第 4 节基本截面限制的签收证明](../../experiments/danus/signed-runs/round82-axis/da09a9afb850929b.md) · [独立 AI 意见](../../experiments/danus/signed-runs/round82-axis/verification.json) · [阶段重审](strategy-after-78.md)。三维双零例和文末加强未另签收。

## 1. 结果与范围

设内体 \(D_-\Subset D_+\) 严格嵌套，二者都是三维非空有界连通光滑域，各自外域连通。令 \(a=(0,0,1)\)，\(z=x\cdot a\)，\(\rho=|x-za|\)。先看一个固定外体

\[
 D_+=\{(1+2z^2)\rho^2+z^2<1\}.
\]

**若内体闭包在 \(z=0\) 上的截面落在 \(\rho\le 3/4\) 内，包括空截面，则两体的全方向复远场一定不同。** 这对每个 \(k>0\) 和每个实单位入射方向都成立，特别包含给定的轴向平面波和共轴的内体。内体截面以外的尺寸只受严格嵌套约束。第 4 节给出更强的常数、允许上下不对称的外体，以及对非旋转内体逐方向的约束。

另一结果针对文献方法。三维中存在边界实解析、处处正曲率的严格凸旋转体，指标函数的傅里叶变换有非零实双零。这阻止了一个二维引理向三维的直接推广。两项结论均由下文推导。未证明任意严格嵌套共轴体的唯一性，也没有构造远场相同的不同声软障碍物。

## 2. 从原题归约

给 \(k>0\)、\(d\in S^2\) 和 \(v(x)=e^{ikd\cdot x}\)。各自总场 \(u_j=v+u_j^s\) 在外域满足 \((\Delta+k^2)u_j=0\)，在壁上为零，散射场满足 Sommerfeld 辐射条件。若全方向复远场相同，散射场之差在公共外域的无界分支 \(G\) 中为零。这里用到辐射解零远场的 Rellich 引理和常系数方程的解析延拓，见 [Colton–Kress，Lemma 2.2 与 Theorem 2.6](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf)。非嵌套时只得到无界分支上的相等。严格嵌套时 \(G=\mathbb R^3\setminus\overline{D_+}\)，故 \(u_-=0\) 在 \(\partial D_+\) 上成立。反过来，若有此零迹，则外域 Dirichlet 辐射解的唯一性给出相同远场。

令 \(\Omega=D_+\setminus\overline{D_-}\)。限制 \(w=u_-|_{\Omega}\) 满足

\[
 (\Delta+k^2)w=0,\qquad w\in H^1_0(\Omega).
\]

其实 \(\Re w,\Im w\) 在任一非空开分支上实线性无关。若有非零实系数组合消失，解析延拓会使其在整个内体外域消失。沿 \(x=td\) 令 \(t\to+\infty\)，非零的正弦余弦组合不能由 \(O(1/t)\) 的散射修正消去。在共轴体和 \(d=a\) 下，旋转后外域问题不变，唯一性又保证两实解均轴对称。因此 \(k^2\) 必须属于壳层轴对称 Dirichlet 谱且在该子空间重数至少二。这只给出必要条件，尚需指定位相与辐射条件。

为保留这些条件，记 \(g_j=\partial_{\nu_j}u_j\)，\(\nu_j\) 从体内指向外域。由上述 Theorem 2.6 的声软 Green 表示，

\[
 u_j(x)=v(x)-\int_{\partial D_j}g_j(y)\frac{e^{ik|x-y|}}{4\pi|x-y|}\,dS_y
 \quad (x\notin\overline{D_j}).
 \tag{1}
\]

该式用真实总场的法向导数，在内域共振时也有效。令 \(\mu=g_+dS_+-g_-dS_-\)，以 \(\widehat\mu(\xi)=\int e^{-i\xi\cdot y}\,d\mu(y)\) 记其傅里叶变换。由 (1) 的远场式，远场相等只给 \(\widehat\mu(k\omega)=0\)，\(\omega\in S^2\)。这里的密度复值、未知。

## 3. 外部结论和适用条件

- [Cakoni–Vogelius，Transmission Eigenvalues and Non-scattering，2026，式 (9)–(13)、定理 2.3](https://arxiv.org/pdf/2602.06250) 讨论可穿透介质。其传输对在同一域内分别解介质方程和自由 Helmholtz 方程，边界值与对应通量相配。指定入射波不散射时，自由分量须是该波的限制。存在传输对本身不保证此点。定理 2.3 第 2 项在 \(A=I\)、有界 Lipschitz 域、正的有界折射系数 \(n\) 于边界内邻域实解析、入射解 \(v\) 定义于包含闭域的开邻域、\((n(x_0)-1)v(x_0)\ne0\) 时，排除在 \(x_0\) 任意邻域内都不解析的边界所产生的不散射。壳层里没有这种材料跳跃。将 \(w\) 作零延拓后，\((\Delta+k^2)\widetilde w=-\partial_{\nu_\Omega}w\,dS_{\partial\Omega}\) 是面分布，无法当作该定理所需的体源和零 Cauchy 数据。
- [Hovsepyan–Vogelius，Scattering of plane waves，2025，假设 H1–H2、引理 2.1、定理 3.1](https://arxiv.org/pdf/2509.19716) 假设二维有界单连通 Lipschitz 域，外部参数 \((1,1)\)，内部为正常数 \((a_0,q)\ne(1,1)\)。折射率 \(\sqrt{q/a_0}\le1\) 时每个入射平面波都会散射。其积分恒等式利用了两项传输条件，产生偏心复圆上的域指标变换。声软壳层对应 (1) 的未知面密度。即使作轴对称降维，仍有 \(\rho^{-1}\partial_\rho\) 和积分权重 \(\rho\)。
- 沿所引文献追到 [Hovsepyan–Vogelius，Scattering from analytic and piecewise analytic inhomogeneities，定理 3.1](https://arxiv.org/pdf/2507.13986)。其简单临界点情形要求平面简单闭曲线解析参数化于复邻域 \(T\)，域内常数 \(q>0,\ q\ne1\)，\(g=x_1+ix_2\) 在非端点 \(t_0\) 有简单临界点，存在连接两端且经过它的轮廓使 \(\Re g\) 仅在它取最大值，入射解全纯延拓到复化曲线的邻域。再需 \(u^{in}(x(t_0))x_2'(t_0)\ne0\) 才从首项得到散射。此处无法在未知的 \(g_j\) 上假设这种复延拓。第 4 节只改变 (1) 的观测点，密度始终留在内体实边界上。
- 后续 [Hovsepyan–Vogelius，Scattering of plane waves and a modified Pompeiu criterion，2026，定理 3.1–3.2 和引理 3.3–3.4](https://arxiv.org/pdf/2610.30329) 处理二维有界严格凸域，正常数材料参数且不同于背景，覆盖全部 \(k>0\) 与平面波方向。当偏心距 \(0<|c|<\kappa\)，实指标函数的变换若在半径 \(\kappa\)、中心 \(c\) 的圆消失，则也在中心 \(-c\) 的圆消失。横截交点处梯度为零。其二维引理 3.4 排除严格凸域指标变换的实双零。第 5 节检验这个引理在三维的边界。
- [Salo–Shahgholian，Free boundary methods and non-scattering phenomena，定理 1.1](https://arxiv.org/pdf/2106.15154) 在 \(D\Subset\Omega\) 有界、\(D\) 有实解析边界和连通补域、\(\lambda\ge0\) 非 \(D\) 的 Dirichlet 特征值时，允许选择对比度和一个入射解来实现不散射。其量词不固定原题的声软壁与入射波。[同作者后续工作，定理 1.4](https://arxiv.org/pdf/2506.22328) 对 \(n\ge3\)、有界 Lipschitz 域、连通补域，要求存在局部 \(C^1\) 拉直到非平角扇形乘 \(\mathbb R^{n-2}\) 的棱点，且势 \(h\chi_D\) 在该点附近的 \(h\) 为 Hölder 连续且点值非零。这时即使入射解在棱点消失也能排除不散射。光滑声软壁既无此棱点，也没有相应的有界体势。

## 4. 用外壁上的解析弧排除固定几何

### 4.1 复化观测点

**引理。** 设 \(X(\zeta)\in\mathbb C^3\) 在零点附近全纯，实参数靠近零时给出 \(\partial D_+\) 上的实弧。假设它可沿 \(\zeta=-it,\ 0\le t<T\) 全纯延拓，每段闭子线段均有这样的开邻域，且

\[
 |\Re X(-it)|\to\infty,\qquad
 \sup_{0\le t<T}|\Im X(-it)|<\infty .
\]

若远场相同，必有 \(0<t<T\) 和 \(y\in\partial D_-\) 满足

\[
 (\Re X(-it)-y)\cdot\Im X(-it)=0,\qquad
 |\Re X(-it)-y|=|\Im X(-it)|.
 \tag{2}
\]

**证明。** 定义 \(Q(\zeta,y)=(X(\zeta)-y)\cdot(X(\zeta)-y)\)，点乘双线性。由零迹和 (1)，对小的实 \(\zeta\) 有

\[
 e^{ikd\cdot X(\zeta)}
 =\int_{\partial D_-} g_-(y)
 \frac{e^{ik\sqrt{Q(\zeta,y)}}}{4\pi\sqrt{Q(\zeta,y)}}\,dS_y .
 \tag{3}
\]

初始平方根取正。若 (2) 不成立，则路径上所有 \(Q\) 均非零，原点亦由严格嵌套保证。任一闭初段与 \(\partial D_-\) 的乘积紧，故可取公共的单连通细邻域，使所有 \(Q(\cdot,y)\) 均不消失。以 \(\sqrt{Q(0,y)}\exp\int_0^\zeta Q'/(2Q)\) 取根，得到对 \(y\) 连续、对参数全纯的选择。积分在每个紧子集上一致有界并全纯。由恒等定理，(3) 沿整条路径保持。

记 \(L=|\Re X|\)，因 \(\Im X\) 与 \(y\) 有界，一致地 \(Q=L^2+O(L)\)。任一分支均满足 \(\sqrt Q=\pm(L+O(1))\)，其虚部有界。右边于是为 \(O(1/L)\)，而左边模长至少为 \(\exp(-k\sup|\Im X|)>0\)，矛盾。证毕。

该引理只使用外体弧上内体场的零迹。因此如果两体不嵌套，但上述实弧位于 \(\partial G\cap(\partial D_+\setminus\overline{D_-})\)，亦成立。引理未声称核在某个 \(y\) 上取到 \(Q=0\) 就必造成积分的不可去奇性。

### 4.2 不要求上下反射对称的外体

取 \(\lambda>0,\ |\delta|<1/(1+\lambda)\) 并固定

\[
 D_+=\{\,|z|<1,\ \rho^2<f(z)\,\},\qquad
 f(z)=(1-z^2)\left(\frac1{1+\lambda z^2}+\delta z\right).
 \tag{4}
\]

括号在实闭区间 \([-1,1]\) 内严格为正。因 \(f\) 的两端零点均简单，\(\rho^2-f(z)=0\) 给出包括两极的光滑实解析边界。各横截面均为圆盘，内域和外域连通。定义

\[
 T=\lambda^{-1/2},\quad
 m_\lambda=\min_{0\le t<T}
 \left(\sqrt{\frac{1+t^2}{1-\lambda t^2}}-t\right),\qquad
 H=\frac{|\delta|(1+1/\lambda)}{4\sqrt\lambda}.
\]

**命题。** 远场相同则对每个水平单位向量 \(e\)，存在 \(y\in\partial D_-\) 使

\[
 |y_3|\le H,\qquad y\cdot e\ge m_\lambda>
 1-\frac1{2\lambda}.
 \tag{5}
\]

**证明。** 取 \(X(\zeta)=r(\zeta)e+\zeta a\)，其中 \(r=\sqrt f\) 初值为 1。沿 \(\zeta=-it\) 有

\[
 r^2=F-i\delta t(1+t^2),\qquad
 F=\frac{1+t^2}{1-\lambda t^2}>0.
\]

因此可以一直取实部为正的根，写成 \(r=R-it\beta\)。比较实虚部得

\[
 R\ge\sqrt F,\qquad
 \beta=\frac{\delta(1+t^2)}{2R}.
\]

当 \(t\uparrow T\)，\(R\to\infty\) 而 \(\Im X=-t(\beta e+a)\) 有界。用引理取到 \(t,y\)，在正交基 \(e,a\times e,a\) 下写 \(y=(p,q,h)\)。(2) 精确化为

\[
 h=\beta(R-p),\qquad
 (1+\beta^2)(R-p)^2+q^2=t^2(1+\beta^2).
 \tag{6}
\]

故 \(p\ge R-t\ge m_\lambda\)。又

\[
 |h|\le|\beta|t,\qquad
 \frac tR\le t\sqrt{1-\lambda t^2}\le\frac1{2\sqrt\lambda},
\]

给出 \(|h|\le H\)。定义 \(m_\lambda\) 的函数在右端趋于无穷大，故最小值达到。对 \(t>0\) 有 \(\sqrt F>1+\lambda t^2/2\)，减去 \(t\) 后取二次式的最小值可得 (5) 的严格下界，在 \(t=0\) 也严格成立。另由 \(F>t^2\) 知 \(m_\lambda>0\)。证毕。

**固定例子。** 取 \(\lambda=2,\delta=0\)，则 \(H=0\)，\(m_2>3/4\)。该外体严格凸，内点子午线 \(r(z)=\sqrt{(1-z^2)/(1+2z^2)}\) 满足

\[
 r''(z)=\frac{-3(1-4z^2+6z^4)}
 {(1-z^2)^{3/2}(1+2z^2)^{5/2}}<0.
\]

取同轴椭球 \(D_-=\{(16/9)\rho^2+4z^2<1\}\)。在 \(|z|\le1/2\) 上，

\[
 (9/16)(1-4z^2)(1+2z^2)\le9/16<3/4\le1-z^2,
\]

确有严格嵌套。内体赤道半径为 \(3/4\)，因此 (5) 对每个 \(k>0\) 排除此固定对。若取 \(\lambda=2,\delta=1/4\)，则外体上下不对称，检查 \(|z|\le3/(32\sqrt2)\) 内的截面已足够。一般非旋转内体只须有一个水平支撑方向达不到阈值，即可排除。

**检验方法的限制。** 令 \(\delta=0\)，内体为以原点为中心、比例 \(b\in(m_\lambda,1)\) 的外体缩小副本。此时外体各截面半径随 \(|z|\) 递减，故严格嵌套。函数 \(\sqrt F-t\) 从 1 连续下降到最小值前必取到 \(b\)，相应 \(y=be\) 满足 (6)。因此该路径的相交条件允许这样的副本，不能据此判断两者真的有相同远场。

## 5. 二维无双零引理在三维的反例

**命题。** 存在三维有界严格凸旋转体 \(K\)，其边界实解析且两主曲率处处严格同号，存在 \(s>0\) 使

\[
 \widehat{\mathbf 1_K}(sa)=0,\qquad
 \nabla\widehat{\mathbf 1_K}(sa)=0,\qquad
 \partial_a^2\widehat{\mathbf 1_K}(sa)\ne0 .
\]

**证明。** 设

\[
 f_{\epsilon,\alpha}(z)
 =\sqrt{1+\epsilon^2}-\sqrt{z^2+\epsilon^2}+\alpha(1-z^2),\qquad
 I(\epsilon,\alpha,s)=\int_{-1}^1 f_{\epsilon,\alpha}(z)\cos(sz)\,dz .
\]

\((I,I_s)\) 对三个实参数在 \((0,0,2\pi)\) 附近为 \(C^1\)。唯一需检查的是对 \(\epsilon\) 求导，\(|\epsilon/\sqrt{z^2+\epsilon^2}|\le1\) 且 \(\epsilon\to0\) 时几乎处处趋零，差商亦可用相同的 Lipschitz 界控制。由支配收敛可得导数与连续性。直接积分得

\[
 I(0,0,s)=\frac{2(1-\cos s)}{s^2},\qquad
 I_\alpha(0,0,s)=\frac{4(\sin s-s\cos s)}{s^3}.
\]

在 \(s_0=2\pi\)，\(I=I_s=0\)，\(I_\alpha=-4/s_0^2\)，\(I_{ss}=2/s_0^2\)。故 \((I,I_s)\) 对 \((\alpha,s)\) 的雅可比行列式非零。取足够小的 \(\epsilon>0\)，隐函数定理给出 \(\alpha=\alpha(\epsilon)\to0\)、\(s=s(\epsilon)\to s_0\)，保持 \(I=I_s=0\) 及 \(I_{ss}\ne0\)。

下面核对几何。简记 \(f=f_{\epsilon,\alpha(\epsilon)}\)。由

\[
 f=(1-z^2)\left(\frac{1}{\sqrt{1+\epsilon^2}+\sqrt{z^2+\epsilon^2}}+\alpha\right)
\]

可知 \((-1,1)\) 内 \(f>0\)，一致有界，两端均为简单零点。以 \(\rho^2<f(z),\ |z|<1\) 定义 \(K\)，其边界为实解析正则面。半径 \(r=\sqrt f\) 的二阶导数符号由 \(2ff''-(f')^2\) 决定。具体地

\[
 f'=-\frac z{\sqrt{z^2+\epsilon^2}}-2\alpha z,\qquad
 f''=-\frac{\epsilon^2}{(z^2+\epsilon^2)^{3/2}}-2\alpha .
\]

在 \(|z|\le\epsilon\) 上，\(f''\le-1/(2^{3/2}\epsilon)+2|\alpha|<0\)。在 \(\epsilon\le |z|<1\) 上，\(|f'|\ge1/\sqrt2-2|\alpha|\)，而 \(2ff''\le4\|f\|_\infty|\alpha|\)。故足够小的正 \(\epsilon\) 使 \(r''<0\) 处处成立。子午方向与圆周方向的主曲率绝对值分别为 \(-r''/(1+r'^2)^{3/2}\)、\(1/(r\sqrt{1+r'^2})\)，两者取同一凸向均为正。两极处由 \(z=z_\ast+\rho^2/f'(z_\ast)+O(\rho^4)\) 也得非零同号曲率。凹的半径函数给出凸体，正曲率排除边界线段。

最后，圆盘截面积为 \(\pi f\)，偶性给 \(\widehat{\mathbf 1_K}(sa)=\pi I\)。轴向导数为 \(\pi I_s\)，两个水平方向的导数由旋转对称性为零，轴向二阶导数为 \(\pi I_{ss}\ne0\)。证毕。

**精确边界。** 二维证明用到截线长度的严格凹性，三维凸性只自动控制截面积的平方根。上述构造直接否定三维一般性的无实双零命题。不过三维两偏心球横截相交时，所需的是整条圆周上的双零。当偏心方向沿旋转轴，交圆在赤道频率平面，而本构造的双零在轴上。它不排除对交圆另证更强的定理，也未给出偏心球上恒零的域。对原声软问题，即使有这样的交圆定理，还需要从带未知复通量的面测度推出相应的域指标恒等式。第 4 节避开这一步，但对无法满足延拓假设或无法排除 (2) 的几何仍缺论证。

## 附录　整数阶极点、单侧高度与旧闭环判据的关系

本附录在前述独立推导完成后对照项目旧稿补入。以下 \(I=D_-,\ O=D_+\)，\(a,e,p,q,h\) 沿用第 4 节，特别是 \(y=pe+q(a\times e)+ha\)。各体固定，仍只用一束给定的实方向平面波。

### A. 前驱与本轮范围

[复化壁上的单层延拓](../complex-escape.md)已给出在安全管域沿外壁复曲线走向无穷时，散射层与平面波不能相消的论证。[赤道截面判据](../equatorial-section-escape.md)和[倾斜截面判据](../tilted-section-escape.md)用固定实截面控制平方根的割线。前者正文定理要求虚高度趋于无穷。[保持赤道有限阶导数的极点构造](../equatorial-pole-perturbation.md#two-accessible-horizontal-tails)已经使用有限虚高度处横向坐标发散，并给出[另一固定四次外体](../equatorial-pole-perturbation.md#an-explicit-quartic-outer-wall)，在其条件下还允许更广的入射。因而第 4 节的反射对称例延续了已有方法。

这里要区分的具体内容有三点。其一，当奇次修正项存在，(2) 的实圆所在平面随参数变化，可以把可能的壁点限制到**远离赤道的一侧**。其二，整个极点阶数族都能用第 4.1 节的证明。其三，下文 C 节的一族几何使[奇绕数闭环排除法](../opposed-atomic-projection.md#complete-exclusion-under-an-accessible-odd-winding-loop)在含原点的内体上无法启动，但开路径仍给出全频排除。这里的比较只针对这些明确的判据，不声称已经穷尽既有唯一性结果。

### B. 正整数阶极点的定量条件

在 (4) 中改取

\[
 f_n(z)=(1-z^2)\big[(1+\lambda z^2)^{-n}+\delta z\big],\qquad
 n\in\mathbb N,\ n\ge1,\quad \lambda>0,\quad |\delta|<(1+\lambda)^{-n}.
\]

实闭区间上括号严格为正，端点均是简单零点，故仍是光滑解析旋转体。置

\[
 \begin{split}
 T&=\lambda^{-1/2},\qquad F_n(t)=\frac{1+t^2}{(1-\lambda t^2)^n},\qquad
 m_{n,\lambda}=\min_{0\le t<T}\big(\sqrt{F_n(t)}-t\big),\\
 H_n&=\frac{|\delta|(1+1/\lambda)}{2\sqrt{(n+1)\lambda}}
          \left(\frac{n}{n+1}\right)^{n/2},\qquad
 \eta=\min\{1,\operatorname{dist}(\partial I,\partial O)\}>0.
 \end{split}
\]

**必要条件。** 若全远场相同，每个水平单位方向 \(e\) 都有一个内壁点 \(y\)，同时满足

\[
 p\ge m_{n,\lambda}>1-\frac{1}{2n\lambda},\qquad
 \begin{cases}
 h=0,&\delta=0,\\[2pt]
 \displaystyle\frac{|\delta|\eta}{2+\delta^2/2}
        <\operatorname{sgn}(\delta)\,h\le H_n,&\delta\ne0 .
 \end{cases}                                                    \tag{A1}
\]

**证明。** 与 (6) 相同，沿 \(\zeta=-it\) 取 \(r=\sqrt{f_n}=R-it\beta\)，有

\[
 R\ge\sqrt{F_n},\qquad
 \beta=\frac{\delta(1+t^2)}{2R},\qquad
 h=\beta(R-p),\qquad |R-p|\le t
\]

其中后两式是在引理给出的某个 \(0<t<T\) 成立。因 \(R\to\infty\) 且 \(\Im X\) 有界，引理不受极点阶数影响。对 \(t>0\)，\(\sqrt{F_n}>1+n\lambda t^2/2\)，减去 \(t\) 后取下界，结合最小值在有限点达到即得 (A1) 的第一部分。上界由

\[
 \frac{t}{R}\le t(1-\lambda t^2)^{n/2}
 \le\frac{1}{\sqrt{(n+1)\lambda}}\left(\frac n{n+1}\right)^{n/2}
\]

得到，右端在 \(t^2=1/((n+1)\lambda)\) 对应于中间项的最大值。

若 \(\delta\ne0\) 而 \(\delta h\le0\)，由 \(h=\beta(R-p)\) 得 \(p\ge R>1\)，但 \(y\in O\) 要求 \(p\le\rho_y<\sqrt{f_n(h)}\le1\)，矛盾。故 \(\operatorname{sgn}(\delta)h=|h|>0\)。由间距的定义，\(y+\eta e\in\overline O\)，否则从 \(y\) 沿此线段会在长度小于 \(\eta\) 处先遇到外壁。于是

\[
 p+\eta\le\sqrt{f_n(h)}\le\sqrt{1+|\delta||h|}\le1+\tfrac12|\delta||h|.
\]

将它代入 \(|h|=|\delta|(1+t^2)(R-p)/(2R)\) 得

\[
 |h|\ge
 \frac{|\delta|(1+t^2)(R-1+\eta)}
      {2R+\delta^2(1+t^2)/2}
 =\frac{|\delta|\,[1-(1-\eta)/R]}
        {2/(1+t^2)+\delta^2/(2R)}
 >\frac{|\delta|\eta}{2+\delta^2/2}.
\]

最后一步用 \(0<\eta\le1,\ R>1,\ t>0\)。这也精化了原 (5) 的 \(n=1\) 结论。证毕。

例如 \(n=2,\lambda=1,\delta=0\) 时，\(r(z)=\sqrt{1-z^2}/(1+z^2)\)，仍能排除内体赤道截面半径至多 \(3/4\) 的全部严格嵌套对。外体严格凸，令 \(u=z^2\) 可验

\[
 -r''(z)(1-u)^{3/2}(1+u)^3
 =3-12u+15u^2-2u^3\ge3-12u+13u^2\ge3/13>0 .
\]

**对应闭环的绕数。** 假定到达极点附近的引线路径避开全部 \(Q_y=0\)。在 \(\zeta_*=-iT\) 附近令 \(\zeta=\zeta_*+i\sigma e^{i\theta}\)，\(0\le\theta\le2\pi\)，\(\sigma>0\) 很小。从引线末端连续选根 \(r=\sqrt{f_n}\)。偶数 \(n\) 保持方位角不动，奇数 \(n\) 则同时把水平实单位向量从 \(e\) 转到 \(-e\)，转角为 \(\theta/2\)。绕完时根因子为 \((-1)^n\)，空间点及局部壁芽回到起点。由于小圆上 \(Q_y=f_n+O(\sqrt{|f_n|}+1)\) 对所有源一致，绕数等于 \(f_n\) 的绕数 \(-n\)。沿反向引线返回实壁后绕数不变。这给出一条[可延拓的外壁环](../complex-wall-loop-radiation.md#following-the-physical-layer)。奇数阶时也可以援用旧奇绕数排除定理，偶数阶时**这条环**没有给出奇绕数。仅凭这点无法排除别处另有奇绕数环。

### C. 一族不能使用任何统一奇绕数环的固定外体

取

\[
 b(z)=\frac{2}{1+z^2}+\delta z(1-z^2),\qquad
 |\delta|<\tfrac12,\qquad
 O=\{\,|z|<1,\ \rho^2<b(z)^2-z^2\,\}.                             \tag{A2}
\]

这一次故意让原点到复壁点的双线性距离平方在整张复壁上有单值平方根。若 \(s=|z|<1\)，则

\[
 b(z)-s\ge(1-s)\big[1-|\delta|s(1+s)\big]>0 .
\]

两端 \(b(\pm1)=1\)，且 \((b^2-z^2)'(\pm1)=\mp4-4\delta\ne0\)。因此外体仍满足原题的光滑性和连通性。

**开路径的排除。** 若匹配，每个水平单位方向 \(e\) 都有 \(y\in\partial I\) 满足

\[
 p>15/8,\qquad
 \begin{cases}
 h=0,&\delta=0,\\[1pt]
 \displaystyle\frac{|\delta|\eta}{1+\delta^2}
       <\operatorname{sgn}(\delta)h<2|\delta|,&\delta\ne0 .
 \end{cases}                                                     \tag{A3}
\]

事实上，沿 \(\zeta=-it,\ 0\le t<1\) 写

\[
 b(-it)=B-itD,\qquad B=\frac{2}{1-t^2},\qquad D=\delta(1+t^2),\qquad
 r(-it)=\sqrt{(B-itD)^2+t^2}=R-it\beta .
\]

因 \(|D|<1\)，被开方数实部为正。取实部为正的根得

\[
 R\beta=BD,\qquad
 (R^2-B^2)\big(1+t^2D^2/R^2\big)=t^2 .
\]

故 \(t>0\) 时 \(B<R\le\sqrt{B^2+t^2}\)，\(|\beta|\le|D|\)。路径满足第 4.1 节条件，接触点仍满足 (6)。因 \(B>2+2t^2\)，

\[
 p\ge R-t>2+2t^2-t\ge15/8.
\]

若 \(\delta\ne0\)，则 \(\delta h\le0\) 会迫使 \(p\ge R>2\)，与 \(p< b(h)\le2\) 矛盾。上界 \(|h|\le t|\beta|<2|\delta|\) 立即成立。由 \(p+\eta\le b(h)\le2+|\delta||h|\) 以及 \(|h|=|\delta|B(1+t^2)(R-p)/R\) 得

\[
 |h|\ge\frac{|\delta|(R-2+\eta)}
                  {R/[B(1+t^2)]+\delta^2}
       >\frac{|\delta|\eta}{1+\delta^2}.
\]

这里用到 \(R/B\le\sqrt{1+t^2/B^2}<1+t^2\)。这就证明了 (A3)。

**所有可走闭环的限制。** 再假设 \(0\in I\)。取任意一条从普通实外壁点出发并返回、沿途所有内壁源 \(y\) 均满足 \(Q_y\ne0\) 的复外壁环。令 \(X=P+iV\) 是环上空间坐标，实空间中满足 \(Q_y=0\) 的点集为

\[
 C_X=\{y:(P-y)\cdot V=0,\quad |P-y|=|V|\}.
\]

当 \(V\ne0\) 时它是圆，\(V=0\) 时为点。该紧集沿环按 Hausdorff 距离连续变化，圆缩为点时也成立。起初它在 \(\overline I\) 外，并始终与 \(\partial I\) 不交，故一直在 \(\overline I\) 外。例如取到内壁的带符号距离，外正内负，其在 \(C_X\) 上的最小值连续且不能取零。于是 \(Q_y\) 对每个 \(y\in\overline I\) 都不为零，其绕数随 \(y\) 局部常值，由连通性等于原点处的绕数。这一步沿用[旧稿的特征圆论证](../complex-wall-loop-radiation.md#scope-and-a-geometric-check)。

在可由外壁实芽延拓出的复壁上，多项式恒等式

\[
 (1+z^2)^2(X\cdot X)=\big[2+\delta z(1-z^2)(1+z^2)\big]^2
\]

始终成立。任何有限空间点都不能有 \(z=\pm i\)。故沿整环 \(Q_0=X\cdot X=b(z)^2\)，右边是单值非零函数的平方，绕数必为偶数。这对**每一条**可走的闭环均成立，与局部极点绕数的计算无关。既有[中心平方障碍](../opposed-atomic-projection.md#small-inners-around-a-prescribed-interior-location)也利用这一原理，此处将它与 (A3) 的单侧截面条件放在同一固定几何中。

**具体双壁。** 取 (A2) 的 \(\delta=1/8\)。令 \(s=(z+1/10)/(3/20)\)，取

\[
 I=\left\{|s|<1,\quad
       \rho^2<\left(\frac{19}{10}\right)^2(1-s^2)(1-s^2/4)\right\}.
\]

内体含原点，两极处半径平方有简单零点，内外域均连通。核对严格嵌套时，若 \(|z|\le3/20\)，则 \(b(z)\ge800/409-3/160>193/100\)，外半径平方大于 \((193/100)^2-(3/20)^2>(19/10)^2\)。余下的内体闭包点满足 \(3/20<|z|\le1/4\)，必有 \(z<-3/20\) 和 \(|s|>1/3\)。这时 \(b(z)\ge32/17-1/32>37/20\)，外半径平方大于 \((37/20)^2-(1/4)^2>(19/10)^2(8/9)\)，仍严格大于内半径平方。

内壁在 \(z=-1/10\) 达到半径 \(19/10>15/8\)，仅看最大横向半径无法用 (A3) 排除。可是在 \(z\ge0\) 部分 \(s\ge2/3\)，半径至多 \((19/10)\sqrt{5/9}<15/8\)。因此 (A3) 排除这对固定壁在任一正波数、任一给定平面波方向的匹配，同时没有任何可用的统一奇绕数环。这里没有排除其他方法也能区分这对壁。

**仍未覆盖。** 若内壁在所需高度和方向达到下界，或沿所选复路径出现 \(Q_y=0\)，本证明不给出匹配与否。极点阶数的改变和 (A2) 的构造是不同的固定外体例子，不能将某一外体的结论转回任意未经指定的光滑外体。
