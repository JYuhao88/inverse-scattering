# 第十七轮　真实单平面波的整圈复特征点与有限阶共同零面

[第十五轮支撑面出口和实圆盘判据](round-fifteen-contact.md) · [第十六轮有限点构造](round-sixteen-challenge.md) · [圆周主支](round-ten-inner.md) · [共同零面闭包](round-twelve-inner.md)

## 1　主结论和对照范围

这次把预选的有限个检查点换成**整个连续方位圆周**。频率 \(k=1\)，实入射方向 \(d=n=e_3\)，入射波 \(e^{i x_3}\)。在每个例子里，障碍物、入射、支撑点 \(p=0\)、法向 \(n\) 和正实参数 \(R\) 全部固定。对每个单位实切向 \(t\perp n\)，令
\[
             D_t=n+i t,\qquad Z_t=R D_t .
\]
\(D_t\cdot D_t=0\)，内积按复双线性延伸。记 \(U\) 为声软总场，\(F,G\) 分别为 \(U,\bar U\) 的提升。实特征盘法向 \(t\)、圆心 \(Rn\)、半径 \(R\)，盘内除原点外都在上半空间中。两场在圆周触壁点的值和导数沿 \(Z_t+\delta n,\ \delta\downarrow0\) 取主支极限。记 \(\overline{\mathcal D}\) 为两场共同简单非特征零面芽的闭包。

| 几何 | 在整个方位圆周上同时达到的条件 | 排除 \(\overline{\mathcal D}\) 的方法 |
|---|---|---|
| 半轴 \(2\epsilon,2\epsilon,\epsilon\) 的扁球 | \(F=G=0\)，实圆盘的两条值零矩成立 | 两梯度复秩为二 |
| 适当选择的严格凸实解析旋转体 | 任给有限 \(N\ge1\)，两场具有同一个简单非特征零面的 \(N\) 阶导数表，梯度非零且平行，相关实圆盘矩消失 | 第 \(N+1\) 阶无法形式整除 |

两类障碍物都可以任意小，且有 \(\partial_n U(0)\ne0\)。事实上每一件都对原来的单平面波实验**唯一**，没有任何不同光滑比较体。因而即使检验覆盖同一个支撑点的全方位，仅凭两值同时为零或预定有限阶相切仍不能替代真正的共同零面。

这里 \(d\cdot n=1,\ d\cdot t=0\)。它直接检验任意方位的复特征线条件，未覆盖要求 \(d\cdot t>0\) 或赤道支撑的命题。也没有把盘法向取成 \(n\)，支撑平面虚法向上的整圈绕行仍是不同问题。尺度、几何可以依赖于 \(N\)，没有取得一件障碍物通过无限阶检验。对任意给定 \(k>0\)，把所有实、复坐标和实体同时缩小 \(k\) 倍即可移植例子。

第一项见 [Danus 事实 c6eca7e407eae454](../../experiments/danus/signed-runs/round17-challenge/c6eca7e407eae454.md) 和[核验 9448fc5e524229a1](../../experiments/danus/signed-runs/round17-challenge/verification.json)。第二项见 [Danus 事实 54c9aee565bbf50e](../../experiments/danus/signed-runs/round17-circle/54c9aee565bbf50e.md) 和[核验 12b53fc9014920d9](../../experiments/danus/signed-runs/round17-circle/verification.json)。第二项的[初次回执](../../experiments/danus/signed-runs/round17-circle/gateway-error/receipt.json)记录了本地文字判定正确后网关 HTTP 500，重试才入图。两项相互独立，均为 AI 审稿。本文采用解析估计，未作数值采样或 Lean 内核验证。

## 2　两种构造共用的物理约束

### 2.1　小体层密度

先取固定尺度的光滑有界体 \(\Omega\) 严格凸、关于 \(n\) 轴旋转对称，在原点唯一支撑。真实障碍物为 \(\epsilon\Omega\)。用缩放密度表示
\[
 U(x)=e^{i n\cdot x}
       -\epsilon\int_{\partial\Omega}
         \frac{e^{i|x-\epsilon y|}}{|x-\epsilon y|}q_\epsilon(y)\frac{dS(y)}{4\pi}.
                                                               \tag{1}
\]
令 \(S_\epsilon\) 为 \(\partial\Omega\) 上核 \(e^{i\epsilon|x-y|}/(4\pi|x-y|)\) 的单层迹。取 \(q_\epsilon\) 满足 \(S_\epsilon q_\epsilon=e^{i\epsilon n\cdot x}\)。实际只需小 \(\epsilon\)，没有在任意内共振频率假定单层可逆。

对本文用到的紧光滑族和任意固定整数阶 \(s\)，有
\[
                 q_\epsilon=q_0+O(\epsilon)\quad(C^s).
\]
这里 \(q_0=-\partial_{\nu_{\rm out}}\Psi\)，\(\Psi\) 是域外趋零、壁上取一的调和势，法向指向外部。给出具体估计。对任意足够大整数 \(l\)，Laplace 单层迹有从 \(H^{l+1}\) 到 \(H^l\) 的有界右逆 \(T\)。把边值向内外分别调和延拓，外部取衰减解，内侧减外侧法向导数即得右逆，由 Green 公式验证。椭圆边值估计给出有界性，光滑域改变时将问题拉回固定域或先将外域 Kelvin 反演，得到参数连续和一致界。

差算子 \(S_\epsilon-S_0\) 从 \(H^l\) 到 \(H^{l+1}\) 的范数为 \(O(\epsilon)\)。局部坐标下略去光滑面积因子，差核是 \(i\epsilon+O(\epsilon^2 |x-y|)\)。局部嵌入 \(X\) 有 \(|X(x)-X(y)|\asymp |x-y|\)。对两变量同时平移求任意固定阶导，距离项仍为 \(O(|x-y|)\)，再取一次单独输出导数为 \(O(1)\)。用分部积分把 \(l\) 个输出导数换成同时导数和输入导数，剩余至多一个单独输出导数，所得核有界。这里使用 Lipschitz 余项的弱导数。远离对角线的估计直接。于是可取
\[
 q_\epsilon=T\,[1+(S_\epsilon-S_0)T]^{-1} e^{i\epsilon n\cdot x}
\]
并用 Neumann 级数和 Sobolev 嵌入得到所需界。外域出射唯一性保证 (1) 是真实总场，\(G\) 只用同一实实验的共轭反射。

### 2.2　实域不消失与真正的唯一性

缩放变量 \(x=\epsilon X\) 下，解在有界外域至壁 \(C^1\) 收敛到 \(1-\Psi(X)\)。离开壁由层核直接求极限，至壁在固定大球和壁之间用环域 Dirichlet 估计，缩放频率趋零，常数在本稿的紧光滑族中一致。极限在外部严格正，由 Hopf 引理及紧性在壁上有一致正的外法向导数。故真实总场实部从零迹沿法向增长，在小领圈内严格正；有界区域其余部分也由极限正性控制。对大 \(|X|\)，(1) 的散射项一致为 \(O(1/|X|)\)，严格小于模为一的入射项。因此全实外域无零，原点法向导数非零。

若有光滑比较体 \(O\) 同远场，Rellich 引理和唯一延拓给无界公共外域中总场相同。若 \(O\) 伸到闭凸体 \(\epsilon\bar\Omega\) 外，严格分离线性泛函在 \(O\) 上的支撑点必在参考体外。该点可由外法线射线从无穷远逼近，比较体的零迹将给参考体一个实外域零点，矛盾。故 \(O\subseteq\epsilon\Omega\)。比较体总场在 \(\epsilon\partial\Omega\) 上处处为零，外域点用相等，接触点用零迹。若两体不同，光滑性保证 \(\epsilon\Omega\setminus\bar O\) 至少有一个非空开分量。其边界上 \(U_O=0\)。在整个小体闭包上 \(\phi=\cos x_3>0\)，并且
\[
           \operatorname{div}\!\left(\phi^2\nabla(U_O/\phi)\right)=0.
\]
商的实虚部连续到闭包，零迹和最大值原理迫使它在该分量恒零，无需差域边界光滑。连通外域中的唯一延拓给矛盾。这也说明例子与真实双壁非唯一性之间的差别。

### 2.3　旋转与共轭的约束

以下可取 \(t=e_1\)，简记 \(D=n+i t\)。在平移盘 \(RD+\delta n,\delta>0\) 上，缩小虚向量即可回到实外域。沿用[圆周提升](../../experiments/danus/signed-runs/round10-rim/41762b49a7456d40.md)与[实盘公式](../../experiments/danus/signed-runs/round15-cauchy/e38a1edd5993db6d.md)的主根。绕 \(n\) 旋转半周把共轭点送回原点位，而入射方向和几何保持不动。因此对实 \(R,\delta>0\)
\[
          G(RD+\delta n)=\overline{F(RD+\delta n)} .
\]
在保持几何不变时对实 \(R,\delta\) 求导再取 \(\delta\downarrow0\)，得
\[
       G_{n^k}=\overline{F_{n^k}},\qquad G_D=\overline{F_D}.
\]
这一步来自具体旋转对称性，不能挪到一般几何。旋转全部方位时各自成立。

## 3　第一种例子：只用一个扁球形状

### 3.1　常密度的首项

令 \(A=\operatorname{diag}(2,2,1),\ y(\omega)=A\omega-n\)，扁球为 \(\epsilon\Omega\)，\(\partial\Omega=y(S^2)\)，取球面概率 \(d\sigma=dS/(4\pi)\)。把 (1) 的面积因子收入密度，在球面坐标中得到 \(a_\epsilon=C+O(\epsilon)\) 于 \(C^1\)，\(C>0\) 为常数。事实上对 \(\xi\in S^2\)，令 \(\omega=\xi-2(\xi\cdot e)e,\ \xi\cdot e>0\)，面积变换 \(dS_\omega=4(\xi\cdot e)dS_e\) 给
\[
        \int\frac{d\sigma(\omega)}{|A(\xi-\omega)|}
           =\int\frac{d\sigma(e)}{|Ae|}=C^{-1}.
\]
故静电平衡密度推回单位球后恒定，余项由第 2 节控制。

记
\[
 L=\sqrt{2R\epsilon},\quad \alpha=\sqrt{3/2},\quad \beta=1/\sqrt2,\quad
 z_0=\alpha-i\beta=\sqrt{1-i\sqrt3}.
\]
先限制为 \(L\to\infty,\ R\asymp e^{\beta L}\)。令
\(u=1-\omega_3,\ v=\omega_1,\ m_0=u+|v|,\ \Phi(s)=e^{i\sqrt{s}}/\sqrt{s}\)。
在 \(RD+\delta n\) 到 \(\epsilon y(\omega)\) 的双线性距离平方是
\[
 \begin{aligned}
 S &=h+P u-iQv-3\epsilon^2u^2,\qquad S_* =h+P u-iQv,\\
 h&=2R\delta+\delta^2,\quad P=L^2+8\epsilon^2+2\epsilon\delta,\quad Q=2L^2 .
 \end{aligned}
\]
这里 \(|y|^2=8u-3u^2\)。当 \(\delta>0\)，对 \(S_*\) 到 \(S\) 的整条线段，实部至少 \(h+L^2u\)，模至少 \(c(h+L^2m_0)\)，根虚部绝对值至多 \(L\)。故对 \(j=0,1,2\)
\[
         |\Phi^{(j)}(s)|\le C_j e^L(1+m_0^{-j-1/2}).
\]
球面上 \(m_0^{-q}\) 在 \(q<3/2\) 时可积，因为在北极局部 \(m_0\asymp |v|+\omega_2^2\)。不能直接对未减除的核一阶导数断言绝对可积。

### 3.2　精确角积分及导数

对 \(h>0,Q>P>0\) 令 \(H=\sqrt{Q^2-P^2}\)。有
\[
 J(h,P,Q)=\int\Phi(S_*)d\sigma
          =\frac{e^{i\sqrt{h+P-iH}}-e^{i\sqrt{h+P+iH}}}{H}.
\]
先把 \(iQ\) 换成小实数 \(q\)，旋转 \(Pn+q e_1\) 后得 \(\tfrac12\int_{-1}^1\Phi(h+P-\sqrt{P^2+q^2}\,s)\,ds\)。沿虚轴从 \(q=0\) 延至 \(iQ\)，左右两式中根内参数的实部沿路均至少为 \(h\)。右侧积分关于 \(\sqrt{P^2+q^2}\) 偶对称，经过零时可解析延拓。终点直接用指数求导积分即得。可以在 \(P,Q\) 固定时先对 \(h\) 求导，随后由公式取极限。在 \(\delta=0\) 对应参数处，
\[
 J=\frac{e^{iLz_0}}{\sqrt3 L^2}(1+o(1)),\qquad
 J_h=\frac{i e^{iLz_0}}{2\sqrt3 L^3 z_0}(1+o(1)).
\]
两根分别为 \(L z_0,L\bar z_0\) 加 \(O(\epsilon^2/L)\)，第二个指数可忽略。

记 (1) 中扣除的项为 \(B\)。从密度减去 \(a_\epsilon(n)\) 后余项为 \(O(\epsilon\sqrt{m_0})\)。只对常密度部分把 \(S\) 换成 \(S_*\)。对值及法向导数分别得到
\[
 \begin{aligned}
 B&=\epsilon a_\epsilon(n)J+O(\epsilon^2 e^L),\\
 B_n&=2R\epsilon a_\epsilon(n)J_h+O((R+1)\epsilon^2 e^L),\\
 B_D&=O(\epsilon^2e^L).
 \end{aligned}
\]
解释第二式。法向求导产生 \(2R+2\delta+2\epsilon u\)，最后一项补足积分所需消失阶。其余部分在 \(\int a_\epsilon\Phi'(S)d\sigma\) 中减除 \(a_\epsilon(n)J_h\)，密度误差至多 \(O(\epsilon\sqrt{m_0})(1+m_0^{-3/2})e^L\)，距离误差至多 \(O(\epsilon^2u^2)(1+m_0^{-5/2})e^L\)，都可积。这正是把 \(|y|^2\) 的线性项保留在 \(P\) 内的原因。第三式在固定 \(\epsilon,\delta\) 时对 \(R\) 求导，根内因子为 \(2\delta+2\epsilon u-4i\epsilon v\)。首项借前述减除公式在极限消失，余项多出 \(m_0\) 因子可直接积分。对值的估计更直接。

### 3.3　用平面度精确取零

因 \(2\beta>1\)，\(\epsilon^2 e^L\) 比 \(L\) 的任意负幂都小。令 \(A_0=C/(2\sqrt3)\)，则
\[
       F=e^{iR}-A_0 R^{-1} e^{i L z_0}+o(1),\qquad F_D=i e^{iR}+o(1).
\]
对每个充分大的正整数 \(j\)，在 \(|x|,|y|\le1/4\) 解
\[
       \beta L=\log(R/A_0)+x,\qquad R-\alpha L=2\pi j+y .
\]
函数 \(R-(\alpha/\beta)\log(R/A_0)\) 在充分大处严格递增且无界，给出连续解，并在整块中一致满足前述尺度。此时 \(e^{-iR}F=1-e^{x-i y}+o(1)\)。主项只有一个非退化零点且边界无零，平面度非零，故原式在每个大 \(j\) 均可精确取零。按第 2.3 节，另一场和所有方位也精确取零。

在这些零点上，前面的导数估计给
\[
                 F_n=-i e^{iR}\frac{R}{L z_0}+o(R/L).
\]
于是 \(F_n/F_D\) 非实，而 \(G_n/G_D\) 为其共轭。两梯度复秩为二，故整圈都不在 \(\overline{\mathcal D}\)。这是一个直接检验，甚至不需要计算高阶限制。

## 4　第二种例子：用等势面达到整圈任意有限阶相合

### 4.1　先选静电几何

取 \(m=N+1,\ b=2/5\)，选互异的 \(\gamma_j^0\in(0.7,1)\)，\(1\le j\le m\)。定义
\[
 z_j^0=\gamma_j^0-i b,\qquad r_j=1/z_j^0,\qquad
                 i^{m-1}\prod_j r_j\notin\mathbb R .                      \tag{2}
\]
最后一项通过微调一个 \(\gamma_j^0\) 即可，因为其辐角严格变化。允许 \(\gamma_j\) 在各自小闭区间变化，设
\[
                 z_j=\gamma_j-i b,\quad c_j=\gamma_j^2-b^2,\quad a_j=2 b\gamma_j.
\]
记 \(\nu_j\) 为均匀球面概率经 \(\omega\mapsto(a_j\omega_1,a_j\omega_2,-c_j)\) 的像。其支撑为严格位于 \(B(-n,1)\) 内的圆盘，因 \(a_j^2+(1-c_j)^2<1\)。以小正参数 \(\lambda_j\) 定义
\[
 \nu=C\delta_{-n}+\sum_j\lambda_j\nu_j,\qquad
 \Psi(y)=\int |y-w|^{-1}d\nu(w),\qquad
 C=1-\sum_j\lambda_j\int |w|^{-1}d\nu_j(w)>0 .
\]
这样 \(\Psi(0)=1\)。球面附近势及其各阶导数一致接近 \(1/|y+n|\)，在固定小环带上径向导数为负。隐函数定理给出包含所有源的实解析等势面 \(\Psi=1\)，它绕 \(n\) 轴旋转对称、在 \(C^2\) 中接近原球面、严格凸、原点是法向 \(n\) 的唯一支撑点。记其围成的开体为 \(\Omega\)。\(\Psi\) 在外部恰为所需的静电势，选择实际障碍物 \(\epsilon\Omega\)。

对边界点 \(y\)，置 \(u=-n\cdot y,\ v=t\cdot y\)。缩小参数范围使
\[
                \sqrt{\frac{\sqrt{u^2+v^2}-u}{2}}\le\frac35 .              \tag{3}
\]
在基球面上 \(u^2+v^2\le2u\)，左侧至多 \(1/2\)，所以有余量。原点附近可用 \((y_1,y_2)\) 统一作图，\(u\ge c(y_1^2+y_2^2)\)；离开该图后 \(u\) 有正下界。

对在 \(\bar\Omega\) 邻域调和的任何函数 \(f\)，Green 公式给
\[
           \int_{\partial\Omega} f q_0\frac{dS}{4\pi}=\int f\,d\nu,
           \qquad q_0=-\partial_{\nu_{\rm out}}\Psi .                      \tag{4}
\]
事实上 \(\Delta\Psi=-4\pi\nu\)，边界值 \(\Psi=1\) 使边界上 \(\int\Psi\partial_\nu f\) 为零。也可对每个点势先用 Green 公式再积分。圆盘源只是用来设计静态等势面的辅助量，**真实散射仍以 (1) 中同一真实边值问题的密度计算**。

### 4.2　相切奇项的任意阶误差控制

先把 \(K>0\) 视为充分大但固定的常数，取
\[
       L\to\infty,\qquad \epsilon=K L^2 e^{-bL},\qquad R=e^{bL}/(2K),
       \qquad L^2=2R\epsilon.
\]
在 \(RD+\delta n\) 处用变量 \(h=2R\delta\)。记
\[
 S_\theta=h+L^2(u-i v)+\theta\epsilon^2
     \left(|y|^2+\frac{2hu}{L^2}+\frac{h^2}{L^4}\right),\qquad 0\le\theta\le1 .
\]
本节中 \(S_\theta\) 表示标量距离平方。\(S_1\) 是精确值，\(S_0=h-L^2D\cdot y\) 是线性部分。对 \(0<h\le1\) 有 \(\operatorname{Re} S_\theta\ge h+L^2u\)。由 (3)，\(|\operatorname{Im}\sqrt{S_\theta}|\le3L/5\)，故
\[
              |\Phi(S_\theta)|\le e^{3L/5}/(L\sqrt u)
\]
有统一可积上界。裸的高阶核导数在相切点一般没有这种上界。

**把根导数转到实源面。** 在原点的图中取光滑截断。关键是图坐标 \(y_1=t\cdot y\) 使
\[
                    \operatorname{Im}(\partial_{y_1} S_\theta)=-L^2.
\]
所以 \((\partial_{y_1}S_\theta)^{-1}\) 及其任意固定阶图导数均为 \(O(L^{-2})\)。在 \(h>0\) 时对振幅 \(A\)（含截断和面积因子）用
\[
 \int A\,\Phi^{(j)}(S_\theta)\,dy_1dy_2
        =-\int\partial_{y_1}\!\left(\frac A{\partial_{y_1} S_\theta}\right)
                            \Phi^{(j-1)}(S_\theta)\,dy_1dy_2 .              \tag{5}
\]
重复 \(j\) 次后只剩 \(\Phi\) 的可积核。图外 \(u\) 有正下界，可直接估计每阶导数，至多损失 \(L\) 的固定次幂。

记 (1) 中扣除的散射项为 \(B\)。对全部 \(0\le k\le m\)，有
\[
  (L/R)^k\partial_n^k B=
    \epsilon(2L)^k\partial_h^k
        \int_{\partial\Omega}\Phi(S_0) q_0\frac{dS}{4\pi}
                +O\!\left(\epsilon^2(1+L)^C e^{3L/5}\right).             \tag{6}
\]
这里以及下文误差幂次 \(C\) 可依赖于 \(m,K\) 和固定的紧形状族。先对 \(h>0\) 操作，此时 \((L/R)\partial_\delta=2L\partial_h\)。将差拆为 \((q_\epsilon-q_0)\Phi(S_1)\) 与 \(q_0\int_0^1\partial_\theta\Phi(S_\theta)d\theta\)。第一项振幅带 \(O(\epsilon)\) 且任意所需的有限阶导数同样受控，第二项带有 \(\partial_\theta S_\theta\) 的 \(\epsilon^2\) 因子，对 \(h,y_1\) 的各次微分均保留。由 (5) 处理最高 \(m+1\) 阶的核，再用可积控制取 \(h\downarrow0\)。这证明了 (6)，没有把静电源替换直接用在奇异核上。

另外，沿 \(D\) 求导时须**固定 \(\epsilon,\delta\) 和形状**，只改变 \(R\)。精确距离平方的该导数为 \(2\delta+2\epsilon(u-iv)\)，连同图导数均为 \(O(\epsilon)\)。再用 (5)，得 \(B_D=O(\epsilon^2(1+L)^C e^{3L/5})\)。由于 \(2b>3/5\)，这些误差都趋零，特别有
\[
                           F_D=i e^{iR}+o(1).                              \tag{7}
\]

### 4.3　利用特征方向精算静态贡献

当 \(h>0\) 时，\(f(y)=\Phi(h-L^2D\cdot y)\) 在 \(\bar\Omega\) 邻域调和。根内实部在该闭体上为正，且 \(D\cdot D=0\)。这时才能用 (4) 把 (6) 的主项转为内部源，随后对 \(h\) 微分并取 \(h=0\)。内部源不碰奇点。中心点贡献 \(C\Phi(h+L^2)\)，第 \(j\) 个圆盘贡献 \(\lambda_j J_j(h)\)，其中
\[
 J_j(h)=
   \frac{\exp(i\sqrt{h+L^2(c_j-i a_j)})
         -\exp(i\sqrt{h+L^2(c_j+i a_j)})}{L^2a_j}.
\]
这是由于均匀球面的第一坐标在 \([-1,1]\) 上均匀，故只需对 \(\Phi(h+L^2(c_j-i a_j s))\) 作一维积分。第一项根在 \(h=0\) 处为 \(Lz_j\)，第二项为 \(L\bar z_j\)。逐次求导给
\[
        \epsilon(2L)^k J_j^{(k)}(0)=
        \frac K{a_j}e^{iL\gamma_j}
                \left[(i/z_j)^k+O(1/L)\right].                            \tag{8}
\]
最高项来自每次只对指数取一次根导数；每使用一次更高根导数至少多衰减一个 \(L^{-1}\)。另一指数相对主项指数衰减。上述估计对全部参数一致。中心点项乘上 \(\epsilon\) 和缩放因子后各阶都趋零，入射项则只在零阶保留 \(e^{iR}\)。

### 4.4　用正权和位置达到精确零矩

记 \(V_k(w)=\sum_{j=1}^m r_j^k w_j\)，\(w_j\) 为复数。解方程
\[
                         V_k(w^*)=\delta_{k0},\qquad 0\le k<m.
\]
Vandermonde 矩阵可逆，\(w_j^*\) 为 Lagrange 插值基在零点的取值，全部非零。对 \(s^m-\prod_j(s-r_j)\) 插值还得到
\[
                       V_m(w^*)=(-1)^{m+1}\prod_j r_j.                    \tag{9}
\]

以 \(w^*\) 为心取固定小闭球，在球上各 \(w_j\) 可连续取辐角。对每个大 \(L\)，选整数 \(l_j\) 使
\[
          \gamma_j=(R+\arg w_j+2\pi l_j)/L,\qquad
          \lambda_j=a_j|w_j|/K .                                          \tag{10}
\]
令 \(w=w^*\) 时选最近整数使 \(\gamma_j-\gamma_j^0=O(1/L)\)，则此式在小闭球上一致保持。先固定足够大的 \(K\) 以保证允许的所有 \(\gamma_j\) 下各正权都充分小，再取 \(L\) 足够大。虽然 \(R\) 依赖 \(K,L\)，最近整数的选择没有误差累积。式 (10) 中所有实际形状参数都是实数，复相位来自盘的深度和半径变化，并未调节实际层密度的复相位。

代入 (6)、(8) 得
\[
             e^{-iR}(L/R)^k F_{n^k}
                  =\delta_{k0}-i^k V_k(w)+o(1),\qquad 0\le k\le m .         \tag{11}
\]
零阶表示 \(F\) 本身。左边对 \(w\) 连续，误差在选定的实 \(2m\) 维球上一致。前 \(m\) 个复分量的仿射极限在中心只有一个非退化零点，故大 \(L\) 时原映射有精确零点，且这些零点趋于 \(w^*\)。在精确零点处，由 (2)、(7)、(9) 及 (11) 可知
\[
   F=F_n=\cdots=F_{n^N}=0,\qquad
          (L/R)^m F_{n^m}/F_D\ \longrightarrow\
                         -i^{m-1} V_m(w^*)\notin\mathbb R .                \tag{12}
\]

### 4.5　同一圆柱面的有限阶相合与下一阶失败

由第 2.3 节的共轭关系，(12) 的各项消失同样成立于 \(G\)。绕轴旋转后，**同一个物理实验**在整圈均满足这些等式。以垂直于 \(n,t\) 的单位向量 \(t'\) 写局部复圆柱参数
\[
               (s,z)\longmapsto (R+z)n+iR(\cos s\, t+\sin s\, t').
\]
这是 \(X_1^2+X_2^2=-R^2\) 的一个局部沉浸，法向与 \(t\) 平行，非特征。两场限制到此圆柱的导数表至 \(N\) 阶都为零。纯 \(z\) 导数已由 (12) 得到。对每个含 \(s\) 的导数，先将整个参数化平移 \(\delta n\)，此时实角旋转使各阶 \(z\) 导数沿 \(s\) 恒定。再对链式法则中的提升导数取连续极限。由此可得所需的形式限制，无须在相切圆周的另一侧假设开域全纯延拓。

尤其两梯度都与 \(t\) 平行，且 \(F_D,G_D\ne0\)。横向导数非零，故由形式隐函数，两场的简单零面图到 \(N\) 阶均与上述圆柱相同。对同时消去二者的实符号，[实圆盘零矩](round-fifteen-contact.md)都必须成立。这里圆盘平面倾斜且含旋转轴，未使用仅对支撑平面证明的严格独立性。

若某点在[共同零面闭包](../../experiments/danus/signed-runs/round12-simple/942e1124b70a988a.md)中，直到 \(m\) 阶必须有形式关系 \(G=HF\)。理由是相近的共同简单零面芽上 \(F_t\ne0\) 且可作局部整除。以 \(F\) 和两个线性切坐标作新坐标，有限阶求逆与复合只以 \(F_t\) 的幂为分母，\(G\) 在新坐标中的纯切向系数消失，因而这一关系在极限仍成立。

局部常数项必为 \(H(0)=G_D/F_D\)。限制到过该点的直线 \(Z_t+z n\) 时，两场直到 \(m-1\) 阶都为零，故应有
\[
                G_{n^m}/G_D=F_{n^m}/F_D .
\]
实际上两边互为共轭，且由 (12) 在 \(L\) 充分大时非实。于是整圈没有任何点属于 \(\overline{\mathcal D}\)。

## 5　对后续路线的约束

第一项表明整圈的两条值零矩可以在简单真实扁球上达到。第二项进一步说明，添加梯度比例、非特征条件，甚至预先指定的任意有限阶局部共同零面相合，都不足以替代真正的共同因子。尤其不能通过选一个固定阶数，再把采样方位增加到整个圆周来排除这类现象。

保留价值的约束仍包括单个固定几何上所有阶同时成立、出口与正实共同零面的实际连通、多个不同支撑法向之间的相容性，以及真实出射条件对这类全局延拓的限制。本稿例子都没有真实外域零点和正实起根。它们既不否定从双壁匹配推得的出口必要性，也不判定原问题的一般唯一性。
