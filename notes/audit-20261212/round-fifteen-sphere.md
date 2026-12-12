# 第十五轮　球面零片的径向反射与球心奇性

[第十四轮的反演分支](round-fourteen-kelvin.md) · [第十二轮的偏心包围球](round-twelve-inner.md) · [第十三轮的复圆接触](round-thirteen-contact.md)

## 1　真实场的单射线限制

固定三维实频率 \(k>0\) 和任意实单位方向 \(d\)。取非空有界连通光滑声软障碍物 \(D\)，外域连通。真实总场为 \(U=e^{ikd\cdot x}+U^s\)，散射场出射。设某个球心 \(o\)、半径 \(R>0\) 和非空角开集 \(A\subset S^2\) 满足

* \(o+R\omega\) 在 \(\omega\in A\) 上是一片 \(U=0\) 的实球面，位于真实外域中，或位于自身光滑壁上。
* 对所有 \(\omega\in A\) 及 \(r>R\)，点 \(o+r\omega\) 都在 \(D\) 的外域。

以下称其为可见球面片。只要角开片可见，不要求整个球面是障碍物的一部分，也不要求入射、障碍物或总场轴对称。

**定理。**

1. \(U\) 解析延拓为全锥 \(\mathcal C=\{o+r\omega:\omega\in A,\ r>0\}\) 中的 Helmholtz 解 \(W\)，在 \(r\ge R\) 上等于 \(U\) 及其边值。存在仅依赖 \(kR\) 的 \(C_0\)，对**每条**可见半径和 \(0<\rho<R\) 有
\[
 \boxed{\displaystyle
 \int_R^{R^2/\rho}|U(o+r\omega)|^2\,dr
     \le C_0\int_\rho^R |W(o+r\omega)|^2\,dr .}
 \tag{1}
\]
因此右侧积分在充分小的 \(\rho\) 上一致地至少为 \(c/\rho\)，其中 \(c>0\)。每一条这样的径向延拓都不能在球心有界，甚至不能为 \(o(1/r)\)。
2. 若另一光滑声软体 \(D'\) 具有相同条件且同一束平面波下全观测复远场相等，则每条正射线 \(o+(0,\infty)\omega\) 都必须**进入开体** \(D'\)。仅仅擦过它的壁是不够的。特别在[球面支撑差分支](../../experiments/danus/signed-runs/round14-kelvin/2e4c5ed757261f58.md)中，若 \(o+R\omega\) 是暴露体的支撑点，且
\[
               (o+R\omega)\cdot\omega
                    >\max_{y\in\overline{D'}} y\cdot\omega ,
\]
则必在 \(0<r<R\) 的某处进入 \(D'\)。
3. 若同场或同数据的另一场也有可见球面片 \((o_2,R_2,A_2)\)，只要存在一个 \(\omega_2\in A_2\) 使整条 \(o_2+r\omega_2,\ r>0\) 落在 \(\mathcal C\) 内，就有 \(o_2=o,\ R_2=R\)。特别地，两张共轴同向且各自在该方向附近径向可见的球帽，不可能有不同的球心或半径又产生相同的单波数据。证明时按轴向从后到前排列球心。

条件 1 对锥内解析延拓的值作出限制。落到实际固体内部时，\(W\) 并非物理总场在固体内的补零值。结论 2、3 使用相同远场和真实外域的唯一延拓将这个限制传回几何。

## 2　用积分变换替代点对点反演

记
\[
 p=(kR)^2,\qquad P(t)=pe^{2t},\qquad q(t)=pe^{-2t},\qquad
 L=-\Delta_{S^2}+\tfrac14,\quad
 V(t,\omega)=e^{t/2}U(o+Re^t\omega),\quad t\ge0 .
\]
因 \(r^2\Delta=\partial_t^2+\partial_t+\Delta_{S^2}\)，有
\[
                    (\partial_t^2+P)V=LV,\qquad V(0,\omega)=0 .
\]
球面是自身壁时，由物理问题的光滑边界正则性知 \(V\) 到 \(t=0\) 光滑。若球面在外域内，则直接用内部正则性。

对两种有序配对 \(q\to P\)、\(P\to q\) 定义 Volterra 算子。以 \(T=T_{q\to P}\) 为例，
\[
 (Tf)(t)=f(t)+\int_0^t K(t,s)f(s)\,ds ,
\]
其中
\[
 K_{tt}-K_{ss}=(q(s)-P(t))K,\quad
 K(t,0)=0,\quad
 K(t,t)=\phi(t)=\frac12\int_0^t(q(u)-P(u))\,du .
 \tag{2}
\]
取 \(\xi=(t+s)/2,\ \eta=(t-s)/2\)，写 \(K(t,s)=J(\xi,\eta)\)。积分方程为
\[
 J(\xi,\eta)=\phi(\xi)-\phi(\eta)
       +\int_\eta^\xi\int_0^\eta
       (q(u-v)-P(u+v))J(u,v)\,dv\,du .
 \tag{3}
\]
混合求导和代入边界均与 (2) 一致。在复双圆盘 \(|\xi|,|\eta|\le M\) 上取直线积分，\(|u|\le M\)，内层变量 \(v\) 沿嵌套线段向零收缩。若系数模至多为 \(B\)，积分算子 \(n\) 次迭代的模至多为输入上确界乘 \((2MB)^n|\eta|^n/n!\)。逐次迭代给出整核。实三角形上同一估计也给齐次零边值问题的唯一性。

两次求导和分部积分得
\[
        (\partial^2+P)Tf=T(\partial^2+q)f\qquad(f(0)=0).
 \tag{4}
\]
差中对角线上的 \(f\) 系数为 \(P-q+2\,dK(t,t)/dt=0\)，下端 \(f'(0)\) 乘 \(K(t,0)=0\)，积分项由 (2) 消去。\(T\) 保持原点的一阶导数，并与角向算子交换。交换 \(q,P\) 后同理。

令 \(f(s,\omega)=T_{P\to q}V(s,\omega)\)，则
\[
 (\partial_s^2+q)f=Lf,\quad f(0)=0,\quad f_s(0)=V_t(0).
\]
在 \(t<0\) 令 \(V(t,\omega)=-f(-t,\omega)\)。值和一阶导数都接合，方程跨过 \(t=0\) 弱成立。还原半径和乘法因子即得到全锥上实解析的 \(W\)。再由 (4)，\(T_{q\to P}f\) 与 \(V\) 在正半轴上有同一方程与原点 Cauchy 数据。二者之差向负半轴补零，还原原坐标，以弱解正则性与唯一延拓即得
\[
                         V=T_{q\to P}f .
 \tag{5}
\]
整个论证都没有把普通 Kelvin 变换当作保留正频率 Helmholtz 方程的变换。

## 3　半轴上的一致 \(L^2\) 传递界

下面证明 \(T=T_{q\to P}\) 对任意 \(b>0\) 都满足
\[
        \int_0^b |Tf(t)|^2dt
            \le C(p)\int_0^b |f(s)|^2ds .
 \tag{6}
\]
只靠每个有限三角形的核光滑性，不能得到与 \(b\) 无关的常数。

### 3.1　标量振子

先取 \(f\in C_c^\infty(0,\infty)\)。在半轴 \(L^2\) 上令
\[
 B=-\partial_s^2+p-q(s),\qquad D(B)=H^2\cap H^1_0 .
\]
这是 Dirichlet 拉普拉斯加有界实势的自伴算子。存在 \(\beta>0\) 使 \(B\ge\beta I\)。在 \([0,1]\) 用从零积分的一阶导数控模，在 \([1,\infty)\) 用 \(p-q\ge p(1-e^{-2})\) 即得。其形式域上 \(\|u_s\|\le\|B^{1/2}u\|\)。

对每个谱参数 \(\lambda\ge\beta\)，取
\[
 \psi''(t)+(\lambda+P(t)-p)\psi=0,\qquad
 \psi(0)=0,\quad \psi'(0)=1,\qquad
 \Omega=(\lambda+P(t)-p)^{1/2}.
\]
则对全部 \(t\ge0\)，一致有
\[
 |\psi(t)|^2\le\frac{C}{\sqrt\lambda\,\Omega},\qquad
 |\psi'(t)|^2\le\frac{C\Omega}{\sqrt\lambda}.
 \tag{7}
\]
为证此式，令
\[
 I=\Omega|\psi|^2+|\psi'|^2/\Omega,\qquad
 a=\Omega'/\Omega^2=P/\Omega^3,\qquad J=\Re(\psi'\bar\psi).
\]
则 \(I'=-aJ'\)，且 \(|J|\le I/2\)。取只依赖 \(p,\beta\) 的 \(t_0\) 充分大，则 \(t\ge t_0\) 时 \(\Omega^2\ge P/2,\ 0\le a\le1\)，并且
\[
        |a'|=|2P/\Omega^3-3P^2/\Omega^5|\le C e^{-t}.
\]
于是 \(I+aJ\) 与 \(I\) 可比，其导数模至多 \(|a'|I/2\)。在 \([0,t_0]\) 上有 \(|I'|\le(\Omega'/\Omega)I\)，且 \(\Omega(t_0)/\Omega(0)\) 一致有界。两段分别积分，得 \(I(t)\le C I(0)=C/\sqrt\lambda\)，这证明 (7)。

### 3.2　用辅助波的端点导数表示传递算子

令 \(H(t,\cdot)=\psi(t,B)f\)，用自伴谱演算定义。于是
\[
 H(0,s)=0,\quad H_t(0,s)=f(s),\quad H(t,0)=0,\qquad
 H_{tt}+P(t)H=H_{ss}+q(s)H .
\]
所有有限时段的求导和边界取迹都合法。初始速度属于 \(B\) 的各阶幂定义域，(7) 与标量方程给每阶时间导数在有限时段内的谱参数多项式界。\(B\) 的微分表达式及系数一致光滑有界，再给相应空间 Sobolev 正则性。

关键恒等式为
\[
                           H_s(t,0)=(Tf)(t).
 \tag{8}
\]
确实，对 \(H\) 的 \(s\) 变量施加 \(T\)，结果记为 \(Y(t,s)\)。由 (4)，
\[
 Y_{tt}+P(t)Y=Y_{ss}+P(s)Y,\quad
 Y(t,0)=Y(0,s)=0,\quad Y_t(0,s)=(Tf)(s).
\]
差 \(Y(t,s)-Y(s,t)\) 在 \(0\le s\le t\) 满足 (2) 中将 \(q\) 换成 \(P\) 后的方程，且 \(s=0\) 和 \(s=t\) 两边取零。由 (3) 的三角形唯一性，\(Y\) 对称。再用 \(T\) 保持下端导数，即得 \(H_s(t,0)=Y_s(t,0)=Y_t(0,t)\)。

### 3.3　半阶配对与边界通量

以下范数均对 \(s\) 而言。由 \(\Omega\ge\sqrt\lambda,\ \Omega\ge c e^t\) 和 (7)，
\[
 \|H_s\|\le\|B^{1/2}H\|\le C\|f\|,\qquad
 \|B^{1/4}H\|+\|H\|\le C e^{-t/2}\|f\| .
\]
对每个固定时刻，按 \(B\) 的谱投影分为低频 \(\lambda\le e^{2t}\) 和高频 \(\lambda>e^{2t}\)。前者 \(\Omega\le Ce^t\)，后者 \(\Omega\le C\sqrt\lambda\)。故
\[
 \|B^{1/4}(H_t)_{\rm low}\|\le Ce^{t/2}\|f\|,
 \qquad
 \|(H_t)_{\rm high}\|\le C\|f\|.
\]

对形式域向量有
\[
          |\langle u,\partial_s v\rangle|
                   \le C\|B^{1/4}u\|\|B^{1/4}v\|.
 \tag{9}
\]
把 \(u,v\) 分解到 \(B\) 的谱块 \([2^i,2^{i+1})\)、\([2^j,2^{j+1})\)。利用零迹分部积分，导数可置于任一侧，故单个配对以
\(\sqrt2\min(2^{i/2},2^{j/2})\|u_i\|\|v_j\|\)
为上界。提出四分之一次幂后的系数至多为 \(\sqrt2\,2^{-|i-j|/4}\)。先固定 \(i-j\) 用 Cauchy 不等式，再对差值求几何级数。有限谱截断在形式域中收敛，证明 (9)。这一步没有交换空间导数和谱投影。

将 (9) 用于 \(H_t\) 的低频部分，对高频部分直接用 Cauchy 不等式，得到
\[
                    |\langle H_t,H_s\rangle|\le C\|f\|^2 .
 \tag{10}
\]
将 \(H_{tt}-H_{ss}+(P(t)-q(s))H=0\) 乘以 \(2\overline{H_s}\)，取实部并对空间和时间积分。因 \(H(t,0)=H_t(t,0)=0\)，有
\[
 \int_0^b |H_s(t,0)|^2dt
 = -2\Re\langle H_t(b),H_s(b)\rangle
      -\int_0^b\int_0^\infty q'(s)|H(t,s)|^2\,ds\,dt .
\]
初始配对为零。空间无穷远的分部积分可先加截断再用上述 Sobolev 正则性取极限。由 (10)、\(q'\) 有界和 \(\|H\|\le Ce^{-t/2}\|f\|\)，右端至多 \(C\|f\|^2\)。结合 (8)，先对支在 \((0,b)\) 的光滑函数得 (6)，再用 \(L^2(0,b)\) 稠密性及 \(T\) 在每个有限区间上的有界性完成证明。

## 4　径向奇性与开体遮挡

在 (6) 中用第二节的 \(f,V\)，取 \(b=\log(R/\rho)\)。对每个固定方向直接换元，
\[
 \int_0^b |V(t)|^2dt=R^{-1}\int_R^{R^2/\rho}|U(o+r\omega)|^2dr,
 \qquad
 \int_0^b |f(s)|^2ds=R^{-1}\int_\rho^R |W(o+r\omega)|^2dr .
\]
这证明 (1)。真实入射模为一，出射项在充分大半径上一致地小于 \(1/2\)，故内侧积分至少为 \(c/\rho\)。如果某条射线上的值是 \(o(1/r)\)，将积分在任意固定小半径处分成两段，再令该小半径趋零，就会得到 \(o(1/\rho)\)，矛盾。

假如正射线上从未进入 \(D'\) 的开内部，整条射线就在其闭外域。由 Rellich 与公共无界外域唯一延拓，射线的远段附近 \(U_{D'}=W\)。此一致性沿射线持续至每个有限正半径，允许切触。对任一射线点，在 \(\mathcal C\) 内取一个全在 \(D'\) 外域的小邻域，或取外侧半区连通的光滑壁坐标盒。具有这样一个邻域且在其外侧满足同场的射线参数集在 \((0,\infty)\) 中既开又闭。闭性来自近邻已知参数给出两个邻域的外侧开重叠，解析唯一性再给整个连通外半区同场。边界相等由连续性得到。

\(U_{D'}\) 在闭外域的紧子集上有界，与 (1) 矛盾。若有定理中的支撑差，所有 \(r\ge R\) 都避开 \(D'\)，因此必在 \(0<r<R\) 处进入开体。第十四轮的球面种子来自支撑点，当地球面的外法向与暴露法向相同，小片上的径向外射线自由，符合本定理。

## 5　第二个球心与第二个半径

令 \(W_2\) 为从第二个可见球面片出发的延拓。在 \(o_2+r\omega_2\) 这条射线上，两场于无穷远附近相等。由该射线上的实解析性，它们对每个正半径都相等。若 \(o_2\ne o\)，则 \(r\to0\) 时距 \(o\) 的距离落在 \((0,\infty)\) 的某个紧子区间内，\(W\) 在这条射线上有界。即使 \(o_2\) 位于锥的侧边也成立。事实上，在有限正径段上，\(r\ge R\) 的原场由闭外域的光滑性有一致上界，\(r<R\) 的延拓则由 (3) 的有限三角形核与同一外场上界控制。由 \(W_2\) 的 (1) 矛盾。

只剩同心不同半径。此时 \(\omega_2\in A\cap A_2\)，邻近共同角片上的两延拓也从无穷远一致到所有正半径。设两半径为 \(a\) 和 \(ae^b,\ b>0\)。取
\[
 v(t,\omega)=e^{t/2}W(o+ae^t\omega),\qquad
 P_a(t)=(ka)^2e^{2t},\qquad
 J=-\partial_t^2-P_a(t)
\]
其中 \(J\) 取有限区间 \([0,b]\) 的 Dirichlet 实现。固定 \(\omega_2\)。由角片上两个端点都为零及 \(J^n v=(-L)^n v\)，所有这些幂的端点值都为零。因此 \(v(\cdot,\omega_2)\) 属于 \(J\) 全部幂的定义域。

取 \(J\) 的实正交单位本征基 \(\varphi_j\)，特征值 \(\lambda_j\) 由极小极大原理与自由 Dirichlet 值 \((j\pi/b)^2\) 只差一致有界量。以方程
\[
                   \varphi_j''+(\lambda_j+P_a(t))\varphi_j=0
\]
延拓各本征函数。对大的正特征值，能量
\[
 E_j(t)=|\varphi_j|^2+\frac{|\varphi'_j|^2}{\lambda_j+P_a(t)}
\]
在 \(t\ge0\) 不增。由归一化与
\(\int_0^b|\varphi_j'|^2=\lambda_j+\int_0^b P_a|\varphi_j|^2\)，
其在 \([0,b]\) 的积分一致有界，故 \(t\ge b\) 时所有这些模态一致有界。剩余有限个模态也可从 \(\lambda_j+P_a>0\) 处开始做同样估计，因而在正无穷远有界。

系数 \(c_j=\langle v(\cdot,\omega_2),\varphi_j\rangle\) 在高阶按 \(\sqrt{\lambda_j}\) 指数衰减。确实，\(v\) 在 \([0,b]\) 的复邻域全纯。在 \(n\) 个嵌套邻域上反复施加 \(J\)，每次损失固定宽度除以 \(n\)，Cauchy 估计给
\[
 \|J^n v\|_{L^2(0,b)}\le C(C_1 n^2)^n,\qquad
 |c_j|\le C(C_1n^2/\lambda_j)^n .
\]
第二式使用上面核对的端点条件。取 \(n\) 为充分小常数乘 \(\sqrt{\lambda_j}\) 的整数部分即可。

所以 \(\sum c_j\varphi_j\) 在 \([b,\infty)\) 上有界，且在 \(t\ge0\) 的每个紧区间上实解析。后一性质可由复条估计直接核对。实值轴上 \(|\varphi_j|+|\varphi_j'|/\sqrt{\lambda_j}\) 至多按谱参数多项式增长，在 \([0,b]\) 用方程及一维 Sobolev 估计，在 \(b\) 之后用能量界。在复条内沿垂线求解 \((\varphi_j,\varphi_j'/\sqrt{\lambda_j})\) 的一阶系统，增长因子至多为 \(\exp(C_2\sqrt{\lambda_j}\times\text{条宽})\)，取窄条即为系数衰减所吸收。

级数先由有限区间的 \(L^2\) 完备性与 \(v\) 相等，再由实解析性对所有 \(t\ge0\) 相等。这会迫使 \(v\) 在无穷远有界，而真实场乘了 \(e^{t/2}\) 后必无界，矛盾。

## 6　尚余情形

第十四轮在复圆双接触处得到真实壁的反演配对。本文的积分反射则由球面零片生成整个实锥内的延拓，保留了正频率项。对一般横交，若另一障碍物确实进入每条可见半径，且没有第二个球面片提供上述锥内径向通道，则本节还没有排除这种几何。径向延拓在固体内可以奇异，不可假设它仍是有界物理解。本项为纸面证明，辅助波和谱演算尚未在 Lean 中形式化。

**证据。** [最初的完整提案](../../experiments/danus/signed-runs/round15-sphere/gateway-error/proposal.json)的[第一次文本审稿](../../experiments/danus/signed-runs/round15-sphere/gateway-error/verification.json)和[第二次文本审稿](../../experiments/danus/signed-runs/round15-sphere/gateway-error-2/verification.json)均给出 `correct`。两次原生网关均返回 HTTP 500，详见[第一次回执](../../experiments/danus/signed-runs/round15-sphere/gateway-error/receipt.json)与[第二次回执](../../experiments/danus/signed-runs/round15-sphere/gateway-error-2/receipt.json)。两次提交均未写入事实图，不计作 Danus 已接受事实。

随后将 Volterra 核与交织恒等式单列，得到[事实 `485326773f085aa1`](../../experiments/danus/signed-runs/round15-volterra/485326773f085aa1.md) 和[核验 `c1d64467cc1079ed`](../../experiments/danus/signed-runs/round15-volterra/receipt.json)。引用该前驱的[分拆版提案](../../experiments/danus/signed-runs/round15-sphere/proposal.json)已通过独立文本审稿并入图，见[事实 `2b187afec069f0a5`](../../experiments/danus/signed-runs/round15-sphere/2b187afec069f0a5.md)与[核验 `6c348113b7e90ce4`](../../experiments/danus/signed-runs/round15-sphere/receipt.json)。这是入图版本的证据，两份早先的错误回执继续保留。
