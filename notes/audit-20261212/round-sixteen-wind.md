# 第十六轮　固定法向的交数、无穷远逃逸与复特征线

[上轮的实支撑面和 Cauchy 数据](round-fifteen-contact.md) · [复特征线上的几何条件](round-fourteen-contact.md)

**结论。** 固定一处支撑唯一、法向导数非零的真壁点 \(p\)，其单位外法向 \(n\) 满足 \(d\cdot n\ne0\)。若从 \(p\) 出发的全部外向复特征半线都没有共同零面端点，则同一支撑变形中的共同零根不能逃到无穷远。正实法线上共同零面的交数按重数计必为偶数。换言之，**奇数个正实交点就迫使同一个 \(p\) 上有复特征线端点**。允许虚法向中心根，无须实壁解析、全局凸性、正曲率或夹层重数条件。

上轮允许支撑点随变形参数滑动，这里始终固定 \(p,n\)。排除的对象是大半径逃逸。结论本身仍允许有限尺度的复特征线接触、中心零点和支撑面绕行，未证明一般唯一性。

## 1　测量、根支与指标的定义

设 \(I\) 为三维非空有界连通光滑开体，外域 \(X=\mathbb R^3\setminus\bar I\) 连通。声软总场 \(U\) 对应同一束 \(e^{ikd\cdot x}\)，\(k>0,\ |d|=1\) 实，散射修正出射。令 \(p\) 是 \(\bar I\) 上 \(n\cdot y\) 的唯一最大点，假定
\[
             q=\partial_nU(p)\ne0,\qquad \mu=d\cdot n\ne0 .
\]

沿用[圆周提升](../../experiments/danus/signed-runs/round10-rim/41762b49a7456d40.md)和[真实共同零面](../../experiments/danus/signed-runs/round12-simple/942e1124b70a988a.md)。对 \(Z=x+iV\)，特征圆周位于 \(x+V^\perp\)，中心为 \(x\)，半径为 \(|V|\)，零半径取单点。安全提升中圆周避开 \(\bar I\)，双线性平方 \((Z-y)\cdot(Z-y)\) 在 \(\bar I\) 上取连续根，以固定内点根值记录，只保留实外域正根所在分支。\(F,G\) 分别提升 \(U,\bar U\)，各阶环境导数在提升闭包有连续极限。两场具有共同简单非特征零面芽的点在安全区内的相对闭包记为 \(D\)，再取其带锚点根值的环境闭包 \(\overline D\)。本轮只用支撑半空间外侧可缩回实点的主支及其极限。

对实单位 \(t\perp n\)，记
\[
 \begin{aligned}
 r&=l e^{i\theta}=A+iS,\quad l>0,\quad |\theta|\le\pi/2,\quad 0\le\lambda\le1,\\
 Z&=p+r(n+i\lambda t),\quad \delta=d\cdot t,\qquad
 \theta_0=-\arctan(\delta/\mu)\in(-\pi/2,\pi/2).
 \end{aligned}
\]
以下贯穿一个反设，即
\[
 \tag{H}
      p+r(n+i t)\notin\overline D
       \quad\text{对所有 } r\ne0,\ \Re r\ge0,\ |t|=1,\ t\perp n .
\]
圆盘最低支撑高度比 \(p\) 高 \((1-\lambda)A\)。严格为正时显然安全。\(A=0,\lambda<1\) 时圆周位于支撑面内，它到 \(p\) 的圆心距是 \(\lambda|S|<|S|\)，仍安全。故只有 \(\lambda=1\) 需要在闭包讨论。此时唯一可能触点为 \(p\)。

**法线交数 \(N\)。** 在开右半平面 \(\Re r>0\) 上，按 \(D\) 的局部约化全纯方程对直线 \(p+rn\) 的限制计入所有交点重数。相同局部零面的两个约化方程相差全纯单位，不把两场自身的额外重数重复计入。共轭反射保持 \(D\)，所以非实根成对且重数相同。正实交数与 \(N\) 奇偶相同。若实外域的无界非零分支与 \(\bar I\) 有正距离，第十五轮的平行实射线论证保证这条正实法线上有 \(D\) 点，故 \(N\ge1\)。任意严格包围匹配均满足此假设。

## 2　径向面度的符号与大半径初估

[Danus 事实 9cc23b894741a1c5](../../experiments/danus/signed-runs/round16-wind/9cc23b894741a1c5.md) · [独立 AI 核验 30b6af6468c055fd](../../experiments/danus/signed-runs/round16-wind/verification.json)

小半径由 \(F(Z)=r q+o(l)\) 一致排除。以下写 \(l=R,\ b=1-\lambda^2,\ \beta=\sqrt b\)。由第十轮的平坦体源公式，两散射项分别用 \(g,\bar g\) 与 \(e^{\pm ik u(y)}/(4\pi u(y))\) 积分，根相同，且
\[
 u(y)^2=b r^2+2r H(y)+|p-y|^2,\quad H(y)=(n+i\lambda t)\cdot(p-y),\quad
 |u(y)|\ge\operatorname{dist}(y,\partial I).
\]
固定 \(b\) 的任意正下界，则 \(u=\pm\beta r+O(1)\)，因 \(I\) 连通全部源点取同一符号。两项散射积分模积为 \(O(R^{-2})\)，共同零点却要求其为一。因此大根必有 \(b\to0\)。再由较大的入射模 \(e^{k|d\cdot V|}\) 和平坦源绝对积分界得到
\[
       \mu\sin\theta+\lambda\delta\cos\theta=o(1).
\]
故 \(\theta-\theta_0\to0\)，且 \(\cos\theta\) 一致远离零。这也证明 \(\lambda=0\) 时所有根在紧半环内。该直线在虚轴非零处仍安全，轴向解析芽因小半径无根而不恒零，故 \(N\) 有限，边界虚轴上的根也有限。

### 2.1　先内移角端，保留中心根的可能性

取 \(a=\pi/2-\eta\)，\(\eta>0\) 充分小。法线全部开右半平面根都在 \(|\theta|<a\)，而 \(|\theta|\ge a\) 处大根一致排除。令 \(W_*\) 为上角侧面 \(\theta=a\) 按 \((l,\lambda)\) 定向的平面度。小、大半径和 \(\lambda=0\) 的边上皆无根，由 (H) 可把 \(\lambda=1\) 的边略向内切。由同伦不变性，\(W_*\) 对充分小的正 \(\eta\) 及所有 \(t\) 相同。如果没有 \(p+isn\in D,\ s>0\)，也可以取 \(\eta=0\)。此时 \(W_*=W(n)\)，其中 \(W(n)\) 按 \((s,\lambda)\) 正向取在 \(p+\lambda s T+i s n,\ s>0\) 上的度，\(T=-t\) 可任意转动。

采用[第十五轮第 2.3 节](round-fifteen-contact.md)的度约定。在提升图内先取局部约化方程间的过渡单位，再拉回参数盒。盒可收缩，所得复线丛可选连续单位标架，不同选择只差整个盒上的连续单位。因而无零边界上的绕数与局部度无歧义。这个步骤没有假设 \(D\) 在整个提升空间上由一个全纯函数定义。

取盒定向 \((l,\theta,\lambda)\)，低半径面无零，高半径面按 \((\theta,\lambda)\) 定向的度记为 \(E\)。\(\lambda=0\) 面按 \((l,\theta)\) 同复直线正向，计入外定向时贡献 \(-N\)。\(\theta=a\) 面贡献 \(-W_*\)。\(\theta=-a\) 面先把 \(t\) 换为 \(-t\) 再共轭，目标绕数反号，故按 \((l,\lambda)\) 已是 \(-W_*\)，这一次恰是外定向。其余两面无零。每条边反向出现两次，于是
\[
                 \boxed{ E=N+2W_* .}                                  \tag{1}
\]
\(\eta\) 从正值趋零时没有把虚轴根强行计入右半平面。

### 2.2　若 \(E\ne0\)，根集必须连通跨越大半径区间

固定 \(t\)，在任意充分大的紧半径区间上，\((\theta,\lambda)\) 矩形的零集都离边界有正距离。整个零集的每个相对开闭紧片均贡献沿半径不变的平面度，因为可在各截面上用同一小开集隔离近邻参数处的所选零点。按步长 \(1/j\) 的有限链划分紧零集，逐次取嵌套的非零度类。每一级覆盖整个半径区间。交集仍覆盖全区间且连通，否则分离紧片的正间距会阻止足够小步长的链。此论证也能在紧区间乘方位圆周的底空间上同时进行。

固定 \(t\) 后，还可把 \(1/R=0,\theta=\theta_0,\lambda=1\) 添为唯一的无穷端点。对上述连通紧片取 Hausdorff 收敛子列，极限连通且连接初始半径与无穷端点。去掉无穷端点后，含初始点的分支必无界，否则取更大有限半径截断，在截断紧集内由有限链分割得到一个含初始点、离截面有正距的相对开闭紧片，它也会分离原极限集。下文只用有限区间上的连通横跨，不要求可以给某一根作全程连续标号。

### 2.3　额外的宽度估计

在可能的大根上有
\[
 \big|(\mu-\beta)S+\lambda\delta A\big|\le C\min(\sqrt R,1/\beta).
\]
当 \(bR\) 充分大时，因 \(A\ge cR\) 和主支选取，
\[
 u=\beta r+H/\beta+O(1/(\beta^3 R)),\qquad |u|\ge\beta R/2.
\]
将两入射模分别与其散射积分上界比较即得。当 \(bR\) 有界时直接用 \(|u|\le C\sqrt R\)。特别地，若 \(t\cdot d=0\)，则 \(|S|\le C\min(\sqrt R,1/\beta)\)。

写 \(\operatorname{width}_I(t)=\max_{\bar I}t\cdot y-\min_{\bar I}t\cdot y\)。对任何固定正整数 \(m\)，充分大的根还必须满足
\[
       \beta(\log R+m\log\log R)\le \tfrac{k}{2}\operatorname{width}_I(t).
\]
只需考虑 \(\beta>R^{-1/4}\)。在上述展开中，\(\Im H=\lambda t\cdot(p-y)\)。\(g\) 在壁上全阶平坦，故对任意 \(j\) 其模可由到两个极端支撑面的距离各自的 \(j\) 次幂控制。提取每一积分的最大指数后，余下距离的幂乘衰减指数至多为 \(C_j\beta^j\)。于是
\[
           1\le C_j\beta^{2j-2}R^{-2}\exp(k\lambda\operatorname{width}_I(t)/\beta).
\]
先取 \(j=1\) 得 \(\beta=O(1/\log R)\)，再取 \(j=m+2\) 即得所列估计。

## 3　全纯切片把有向度变成正重数

[Danus 事实 3d427d155955101d](../../experiments/danus/signed-runs/round16-positive/3d427d155955101d.md) · [独立 AI 核验 c281fc9af41db0ac](../../experiments/danus/signed-runs/round16-positive/verification.json)

使用两个复变量
\[
 Z=p+z(n+i t)+w(n-i t),\qquad
 z=\tfrac{1+\lambda}{2}r,\quad w=\tfrac{1-\lambda}{2}r
\]
并在变形时允许 \(z,w\) 独立。当它们的实部均为正，支撑高度余量为 \(2\min(\Re z,\Re w)>0\)，故主支安全。取 \(z=\rho e^{i\theta}\)，写 \(w=B z e^{i\psi}\)。原参数下 \(B=(1-\lambda)/(1+\lambda)\)，\(\psi=0\)。

[同轮全纯切片证明](round-sixteen-positive.md)把第 2 节径向面变为以下全纯曲线的取根问题。存在固定 \(h,B_0,\epsilon_0>0\) 与充分大的 \(\rho_0\)，使每个 \(t,\ |\phi-\theta_0|\le h,\ 0<\epsilon<\epsilon_0\) 对应的切片
\[
 w=\epsilon e^{-i\phi}z^2,\qquad
       \rho_0<|z|< B_0/\epsilon,\qquad |\arg z-\theta_0|<h             \tag{2}
\]
恰有 \(E\) 个交点，按局部约化方程的全纯重数计。原定向 \((\theta,\lambda)\) 与 \((B,\theta)\) 相同，后者在 \(z=(B/\epsilon)e^{i\theta}\) 上给出复正向。特别地 \(E\ge0\)。

**零度给出真正排除。** 若有任意大的原参数根，由第 2 节的定位可取 \(\phi=\arg z,\ \epsilon=|w|/|z|^2\) 使其落在 (2)。若 \(E=0\)，这些根根本不存在。这里使用了全纯切片的局部正重数，单凭一般有向度为零无法得出此结论。

## 4　若 \(E>0\)，根离复特征线指数近

[Danus 事实 b3e87607a413f7f4](../../experiments/danus/signed-runs/round16-thin/b3e87607a413f7f4.md) · [独立 AI 核验 74cff37bc52fde24](../../experiments/danus/signed-runs/round16-thin/verification.json)

令 \(a_1=\epsilon e^{i(\theta_0-\phi)}\)，则 \(w=a_1e^{-i\theta_0}z^2\)。把 (2) 内所有 \(E\) 个根按重数相加，
\[
             T(a_1)=\sum_j e^{-i\theta_0} z_j(a_1).
\]
在 \(0<|a_1|<\epsilon_0,\ |\arg a_1|<h\) 内此和全纯。局部可在每组根外取互不相交的小圆，在约化方程上用 Weierstrass 预备或对数导数的围道积分算和。边界不遇根，总数恒定，不需逐个全纯编号。又
\[
              \Re T\ge\cos h\sum_j |z_j|>0 .
\]
所有估计都对 \(t\) 一致。由 (H) 和紧性，\(|a_1|\to0\) 时各根的 \(|z_j|\) 一致趋于无穷。若 \(B=|w/z|\) 不趋零，模积界将排除共同零。比较入射与两个散射积分有
\[
 |\Im((\mu+i\delta)z)|\le C\left(|w|+\sqrt{|zw|}+\sqrt{|z|+1}\right).
\]
除以 \(|z|\) 得 \(\arg z_j-\theta_0\to0\)，因而 \(\arg T\to0\)。

置 \(a_1=e^{-s},\ s=x+i y\)。在右端水平条带 \(|y|<h\) 上，\(\log T(e^{-s})\) 的主支全纯，虚部一致趋零。在半宽条带上由调和函数内点导数估计和 Cauchy–Riemann 方程，其导数为 \(o(1)\)。由固定起始截面的 \(|T|\le E B_0e^x\) 横向积分，得 \(|T|\le C e^{x/4}\)，从而 \(|w_j|\le C e^{-x/2}\)。于是上式改进为
\[
 |\Im(e^{-i\theta_0}z_j)|\le C\sqrt{|z_j|},\qquad
 |\Im T|\le C\sqrt{\Re T}.
\]
这次取 \(\sqrt{T(e^{-s})}\) 的主支，其虚部一致有界。再次缩小条带并积分得 \(|T|\le C(1+x)^2\)。回到原参数大根并记 \(z=e^{i\theta_0}\zeta^2\)，取 \(\zeta\) 靠近正实轴的根。由 \(|w|=\epsilon |z|^2\) 得
\[
                 \boxed{|w|\le e^{-c|\zeta|},\qquad |\Im\zeta|\le M.}  \tag{3}
\]
其中 \(c>0,\ M<\infty\) 固定。这比第 2.3 节的对数宽度估计强，依赖 (H) 和整簇全纯切片。

## 5　排除 \(E>0\)　真实平面波与散射项的相位不能同步

[Danus 事实 fe4a74294a7ce37f](../../experiments/danus/signed-runs/round16-kill/fe4a74294a7ce37f.md) · [独立 AI 核验 3cf78dd9394f23ec](../../experiments/danus/signed-runs/round16-kill/verification.json)

假设 \(E>0\)。固定 \(t\) 后，在每个充分大的 \(L\) 处，取第 2.2 节的连通紧片覆盖 \(R\in[L^2/16,16L^2]\)。因 \(\sqrt{R/2}\le|\zeta|\le\sqrt R\)，且 (3) 给出虚部界，所得紧片的 \(\Re\zeta\) 从 \(L/2\) 以下达到 \(2L\) 以上。下文允许随 \(L\) 重新选 \(t\)，但在每个连通紧片内 \(t\) 固定。

### 5.1　沿复特征锥的导数增长上界

记 \(S^+=F-e^{ikd\cdot Z},\ S^-=G-e^{-ikd\cdot Z}\)。暂以 \(S_*\) 表示其中任意一个，视为 \(z,w,t\) 的函数。令
\[
 f_j(z,t)=\partial_w^j S_*(z,0,t),\quad \Re z>0,\qquad j=0,1,\ldots
\]
在 \(w=0\) 使用安全一侧的环境导数极限。每个 \(f_j\) 对 \(z\) 全纯，对切向角 \(\varphi\) 光滑。可先固定小正实 \(w\)，再用各阶导数在紧集上一致收敛取极限。这一步没有假设可以跨 \(w=0\) 全纯延拓。

在 \(|z|\ge1,\ |w|\le1,\ \Re z>0,\ \Re w\ge0\) 时，\(u^2=4zw+O(|z|+1)\)，故 \(|u|\le C\sqrt{|z|}\)。任意固定阶的 \(z,w,\varphi\) 微分仅增加距离分母的幂和 \(|z|+1\) 的多项式因子。平坦体源吸收各个距离分母，故散射项的这些导数均有界于
\[
                     C_{\rm order}\exp(C_0\sqrt{|z|}) .
\]
可对所有固定阶使用同一个 \(C_0\)，因为多项式因子可一律用常数乘 \(e^{\sqrt{|z|}}\) 控制。

定义增长指标
\[
 h(f)=\lim_{\gamma\downarrow0}\limsup_{L\to\infty}
  \ \sup_{\substack{t,\ |\arg\zeta|\le\gamma\\|\zeta|=L}}
       L^{-1}\log |f(e^{i\theta_0(t)}\zeta^2,t)| ,
 \qquad \log 0=-\infty .
\]
令 \(H_0=\max(h(f_0^+),h(f_0^-)),\ H=\max(0,H_0)\)。关键是对两个符号的每个固定 \(j\) 都有
\[
                            h(f_j)\le H .                             \tag{4}
\]

先说明两个导数估计。已有 \(h(f_j)\le H\) 时，单位半径的 \(z\) 圆盘在大半径处落入角度略宽的扇区，Cauchy 估计给 \(h(\partial_z f_j)\le H\)。对固定 \(z\) 的 \(\partial_\varphi^2 f_j\)，取 \(m\ge3\) 个实角节点，间距 \(a_2=e^{-\epsilon|\zeta|/8}\)。因 \(\theta_0(t)\) 光滑，这些值在略宽扇区内，模至多 \(e^{(H+\epsilon/4)|\zeta|}\)。对次数小于 \(m\) 的多项式精确的二阶差分，经 Taylor 估计给出
\[
 |\partial_\varphi^2 f_j|
 \le C_m a_2^{-2} e^{(H+\epsilon/4)|\zeta|}
        +C_m a_2^{m-2}e^{C_0|\zeta|}.
\]
固定 \(\epsilon>0\) 后取足够大的 \(m\)，便有 \(h(\partial_\varphi^2 f_j)\le H\)。这里只在实角变量上插值。

相对 \(p\) 的轴向坐标为 \(z+w\)，横向向量为 \(i(z-w)t\)。把柱坐标 Laplacian 中的半径取为 \(i(z-w)\)，由复链式法则得到
\[
 \partial_z\partial_w S_*+\frac{1}{2(z-w)}\partial_w S_*
  =\frac{1}{2(z-w)}\partial_z S_*+
      \frac{1}{(z-w)^2}\partial_\varphi^2 S_*-k^2 S_* .
\]
作 \(j\) 次 \(w\) 微分再从安全侧取极限，得
\[
             \left(\partial_z+\frac1{2z}\right) f_{j+1}=\mathcal L_j .
\]
右侧是 \(f_i,\partial_z f_i,\partial_\varphi^2 f_i,\ i\le j\) 的线性组合，系数仅为 \(1/z\) 的多项式。乘 \(\sqrt z\) 后沿固定辐角从 \(|z|=1\) 径向积分，起始值在闭扇区上一致有界。因 \(H\ge0\)，积分增加的多项式因子不改变上界。归纳得 (4)。

### 5.2　把大根送到 \(w=0\) 的高精度近似式

在根上沿 \(0\) 到 \(w\) 的线段作固定高阶 Taylor 展开。由 (3)、(4)，每个 \(j\ge1\) 的固定项至多为常数乘 \(e^{(H+c/8-jc)|\zeta|}\)。取 \(m\) 使 \(C_0-(m+1)c<-c\)，余项由线段上的环境导数界控制。故
\[
          |S_*(z,w,t)-f_0(z,t)|\le e^{(H-c/2)|\zeta|}.
\]
若 \(H_0<0\)，两散射项都将一致趋零，与其模积为一矛盾。因此 \(H_0=H\ge0\)。选取达到 \(H\) 的一个符号 \(\sigma=\pm1\)，令
\[
 F_t(\zeta)=f_0^\sigma(e^{i\theta_0}\zeta^2,t),\quad
 A_t=(\mu+i\delta)e^{i\theta_0}\in\mathbb R,\qquad |A_t|\ge|\mu|.
\]
这是散射项在 \(w=0\) 的限制。由共同零值，
\[
 \left|F_t(\zeta)+
 e^{i\sigma k[d\cdot p+A_t\zeta^2+(\mu-i\delta)w]}\right|
     \le e^{(H-c/2)|\zeta|}.                                        \tag{5}
\]
这里特别使用了真实平面波，指数含有非零实系数的二次项。

### 5.3　选取相位变化缓慢的无零矩形

需要保证 (5) 对 \(F_t\) 的相对误差小。按指标定义，存在 \(t,\zeta_*\) 的序列，满足
\[
 L=\Re\zeta_*\to\infty,\quad \Im\zeta_*=o(L),\quad
                 \log|F_t(\zeta_*)|\ge HL-o(L).
\]
给小的 \(\epsilon>0\)，可取固定且任意小的 \(\alpha>0\)，令 \(r_0=\alpha L\)。对序列中充分大的项，\(|\zeta-\zeta_*|\le4r_0\) 上有 \(\log|F_t|\le(H+\epsilon)L\)，且中心下界为 \((H-\epsilon)L\)。先取指标定义允许的扇区，再缩小 \(\alpha\) 控制模长偏差即可。

作平移 \(u=\zeta-\zeta_*\)，并用 \(e^{-(H+\epsilon)L}\) 正规化 \(F_t\)。所得函数在 \(4r_0\) 盘上模不超过一，中心至少为 \(e^{-2\epsilon L}\)。把 \(2r_0\) 闭盘内全部零点 \(a_j\) 的 Blaschke 因子除掉，
\[
                B_j(u)=\frac{4r_0(u-a_j)}
                                   {16r_0^2-\overline{a_j}u}.
\]
每因子在外圈模一，在中心模至多 \(1/2\)。零点个数 \(m\le2\epsilon L/\log2\)。余函数 \(g_0\) 模至多一，在 \(2r_0\) 盘内无零，中心模至少 \(e^{-2\epsilon L}\)。对 \(-\log|g_0|\) 用 Harnack 不等式得在 \(r_0\) 盘内至多 \(6\epsilon L\)。半径 \(r_0/2\) 内的 \(|g'_0/g_0|\le C\epsilon L/r_0\)。此外在 \(r_0\) 盘内
\[
      |B_j|\ge |u-a_j|/(5r_0),\qquad
      |B'_j/B_j|\le |u-a_j|^{-1}+C/r_0.
\]

在 \([-r_0/4,r_0/4]\) 中选一个实数 \(x\)，记 \(d_j=|x-\Re a_j|\)，\(d_0=\min(1,r_0/(100(m+1)))\)。可同时做到
\[
 d_j\ge d_0,\qquad
 \sum_j\log(10r_0/d_j)\le C m,\qquad
 \sum_j 1/d_j\le C m(1+\log(r_0/d_0))/r_0 .
\]
删去各个距离不足 \(d_0\) 的区间总长度不超过 \(r_0/50\)。第一个和式逐项积分为 \(O(r_0)\)，第二个逐项在剩余部分积分为 \(O(1+\log(r_0/d_0))\)，再用平均值估计即可同时选中。若无零点直接取 \(x=0\)。因 \(m\le C\epsilon L\)，可取与 \(L\) 无关的 \(d_*>0\) 使 \(d_0\ge d_*\)。

现在考虑整个矩形
\[
        |\Re\zeta-(L+x)|\le d_*/4,\qquad |\Im\zeta|\le M+1.
\]
它在半径 \(r_0/2\) 以内，与各零点距离至少 \(d_j/2\)。由以上界
\[
 \log|F_t|\ge(H-C_1\epsilon)L,\qquad
        |F'_t/F_t|\le C_{\alpha,\epsilon}(1+\log L).                 \tag{6}
\]
第一式的 \(C_1\) 是与 \(\alpha,\epsilon\) 无关的绝对常数。先使 \(C_1\epsilon<c/16\)，再缩小 \(\alpha\) 使 \(|H-c/2|\cdot||\zeta|-L|\le cL/16\)。于是 (5) 在矩形内相对误差指数小。由第二式沿直线段积分，在矩形上 \(F_t\) 的某个连续辐角在任意两点的差不超过 \(O(1+\log L)\)。

### 5.4　横跨矩形时不可能保持此相位

用第 5 节开头的连通紧片。限制到矩形的左右实坐标之间，至少有一个连通紧子集同时达到两端。否则用第 2.2 节的有限链划分，在某个尺度上可将两端分到互不相交的开闭片中。若每一级都有一个类同时遇到两端，有限分支性使我们可选出具有任意深后代的嵌套类，它们的交就是同时遇到两端的连通集。若有一级可以分离，则把矩形左右以外的点接回后将分离原紧片，矛盾。

由 (3)，横跨子集全部在 (6) 的矩形内。在该连通集上，(5) 中入射项的负值除以 \(F_t\) 距一小于 \(1/2\)。商的主辐角有界，故
\[
  \sigma k\Re[d\cdot p+A_t\zeta^2+(\mu-i\delta)w]+\pi-\arg F_t(\zeta)
\]
只能是该主辐角加上**同一个** \(2\pi\) 的整数倍。两端实坐标相差 \(d_*/2\)，其大小与 \(L\) 同阶，虚部有界，故两端 \(\Re\zeta^2\) 之差的绝对值至少为一个正常数乘 \(L\)。\(w\) 项趋零，\(|A_t|\ge|\mu|>0\)，而 \(\arg F_t\) 的差仅为 \(O(1+\log L)\)，矛盾。

由此 \(E>0\) 不可能。第 3 节给 \(E=0\) 且排除全部充分大的原参数根。结合 (1)，
\[
                         \boxed{ W_*=-N/2,\qquad N\ \text{为偶数}. }
\]

## 6　与原问题还差什么

**纸笔推论，未另送审。** 假设 \(\bar I\subset O\) 且为严格包围匹配。在上述固定法线上，若全部正实 \(D\) 根恰来自 \(\partial O\)，射线在各交点都横截该壁且 \(\nabla U\ne0\)，则各交点为简单根。射线从 \(O\) 内到外，交数为奇数，故 (H) 必失败。同一 \(p\) 上必有一个真实复特征线端点。允许额外正实根时，若 (H) 成立，这些额外根的总重数必须为奇数。没有证明夹层重数二会自动排除这些额外根。

还有一个可复用的限制。若安全区内有共轭反射不变的约化解析超曲面 \(D'\subset D\)，可把上述证明中的交数、相对闭包和无端点假设全部改为 \(D'\) 自身的量。只需局部约化方程、共轭对称和共同零值，其余大半径估计仍是原 \(F,G\) 上的估计。故若有这种全局解析子集能单独载起一组奇重实根，即使全部实根总重数为偶，也能迫使其自身闭包有端点。没有断言所有实壁片都能在复延拓中分开选择。

**待解决。** 对实际匹配，下一步可尝试从夹层内两份共同 Cauchy 数据证明某张实零壁可在复延拓中单独选取，或直接证明 (H) 在一个规则支撑点成立并排除该法线上的额外实根。在尚未排除的偶数情形，若中心无根，\(W(n)=-N/2\) 强制同一固定支撑面的有向绕行，仍需要实场的额外排除条件。相关跨法向配平见[同轮的支撑面度关系](round-sixteen-balance.md)。

支撑点法向导数为零时，另见[两相高阶数据给出的小半径排除条件](round-sixteen-local.md)。

本稿列出的四项 Danus 事实经过独立 AI 书面审稿。[Lean 4 模块 EscapingPhase](../../InverseScattering/EscapingPhase.lean) 核验了整数计数配平、实根数下界和连通集上的相位矛盾等步骤，[公理审计回执](../../experiments/devcloud/20261212T122258Z-7eca9af8/lean-target-axioms.log)记录了所用公理。PDE、复解析延拓、度的几何构造及余项估计均未由该模块形式化。第 6 节的推论和研究方向没有作为独立已验证事实计入。
