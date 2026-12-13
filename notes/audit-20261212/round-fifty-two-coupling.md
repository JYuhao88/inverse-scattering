# 第五十二轮　远段角质量集中、截面最小宽度和移动尖点

[上一轮的截面转移](round-fifty-one-coupling.md) · [下游约束与四次代价](round-fifty-coupling.md) · [全秩解与真实单波](round-forty-nine-coupling.md)

## 1　不预设统一转移的两个结论

固定三维非空、有界、连通的光滑参考体 \(I\)，外域连通，允许陷获。比较体 \(O\) 为任意非空有界光滑凸域。取任意 \(k>0\) 和实单位方向 \(d\)，两总场各自满足外域 Helmholtz 方程、零 Dirichlet 迹，入射均为 \(e^{ikd\cdot x}\)，散射修正满足 Sommerfeld 条件。假设这一束波的完整复远场相同。记 \(U\) 为参考体总场。

固定 \(B>0\)，任取 \(x_0\in O\cap B(0,B)\)，实单位向量 \(e\)，以及 \(X=x_0+Re\in\bar O\)。写
\[
 T=R/24,\qquad t(s)=R/2+Ts,\qquad
 D_s=\{x\in e^\perp:x_0+t(s)e+x\in O\}.
\]
本页的 \(R\) 是实际弦长。由第五十轮，可选仅依赖 \(I\) 的 \(B\) 使每个同测凸体都与该球相交。以下 \(c,C,R_0>0\) 可以依赖 \(I,B\)。对 \(R\ge R_0\) 得到两个必要条件。

1. **在一整段内有正比例的高度，正比例的场能量集中于很少的角扇区。** 存在 \(S\subset(-1,1)\)，\(|S|\ge c\)。在每个 \(s\in S\) 上，可取从截面原点出发、在一组可测方位上包含整条半径的 \(E_s\subset D_s\)，使
   \[
   |E_s|\le C R^{-4}|D_s|,\qquad
   \int_{E_s}|U|^2\,dx\ge c\int_{D_s}|U|^2\,dx .
   \]
   面积按实际截面计算，结论逐个高度成立，不要求频率平均。扇区不要求相邻，不能解读为一个小圆盘。在第 5 节还可用多个中心将面积比例降到 \(C R^{-8}\)，此时取两组扇区交集中的一部分。
2. **沿任意横向的宽度均有下界。** 记 \(W_v=\sup_{D_0} v\cdot x-\inf_{D_0} v\cdot x\)，其中 \(v\perp e\) 是实单位向量。则
   \[
                       \boxed{ R^4\le C k \min_v W_v . }
   \]
   原有 \(R^4\le Ck\) 在横截面退化时没有跟踪短轴宽度。现在若 \(k\min W_v\) 有界，实际弦长便有统一上界，即使长轴不变、壁曲率和非对称性任意。推导同时适用于严格嵌套和相交的比较体，不依赖夹层重数。

两项均未从一般凸性推出与频率无关的半径。第 6 节给出直接从凸性补足上一轮统一转移假设的反例。它不含同测场，不能用作原题的反例。

### 审查范围

均为 Danus 原生独立 AI 文字核验，未由 Lean 内核验证。

|主题|事实与证明|核验|回执|
|---|---|---|---|
|角质量集中|[bf676378c0dff316](../../experiments/danus/signed-runs/round52-coupling/bf676378c0dff316.md)|[2b3d8216eba19c4a](../../experiments/danus/signed-runs/round52-coupling/verification.json)|[receipt](../../experiments/danus/signed-runs/round52-coupling/receipt.json)|
|移动尖点|[6c2b742b66ab9682](../../experiments/danus/signed-runs/round52-coupling-obstruction/6c2b742b66ab9682.md)|[d0359f257c05761d](../../experiments/danus/signed-runs/round52-coupling-obstruction/verification.json)|[receipt](../../experiments/danus/signed-runs/round52-coupling-obstruction/receipt.json)|
|最小宽度|[e01f2b55eef20634](../../experiments/danus/signed-runs/round52-coupling-width/e01f2b55eef20634.md)|[94c4c800b1ea8b41](../../experiments/danus/signed-runs/round52-coupling-width/verification.json)|[receipt](../../experiments/danus/signed-runs/round52-coupling-width/receipt.json)|

## 2　按方位转移与熵平均

### 2.1　各向分开估计

第五十一轮[远段估计前两步](../../experiments/danus/signed-runs/round51-coupling/a39c9976d358dcc1.md)用到的是远球 Cauchy 界、下游半射线限制及长弦，不需要其后的统一转移假设。写
\[
 K=kT,\qquad n=1+k/R,\qquad V=e^{-ikt(s)}U(x_0+t(s)e+x),
 \qquad m(s)^2=\int_{D_s}|V|^2\,dx/|D_0|.
\]
长弦时 \(k\ge1\) 且 \(k/R\ge1\)，后者可直接用[三次代价](../../experiments/danus/signed-runs/round50-coupling-cube/33bd1c87953fac5a.md)。在 \(|s|\le3\) 各截面含原点，直径一致有界，截面外缘属于可见零壁。截面以上的整个帽在参考体外，积分相位流守恒给
\[
             -\Im\int_{D_s}\bar V V_s\,dx/|D_0|=K m(s)^2.                 \tag{1}
\]
对复 \(|s|\le8\)、任意固定有界复横坐标，\(V\) 全纯且模至多 \(e^{Cn}\)，常数与所取复域有关。中央直线的 Laurent 常数项配合 Blaschke 分解给
\(\|\log|V(\cdot,0)|\|_{L^4(-5/2,5/2)}\le Cn\)。

以 \(\theta\in S^1\) 表示方位，\(r=r(s,\theta)\) 为该向截面半径，\(r_0=r(0,\theta)\)。支撑面严格分开截面原点与边点，所以 \(r\) 光滑，凸性使 \(r\) 关于 \(s\) 凹。归一化 \(f=r/r_0\) 在 \([-5/2,5/2]\) 有
\[
           c\le f\le C,\qquad |f'|+\int|f''|\,ds\le C .
\]
定义概率测度和射线量
\[
 d\mu=\frac{r_0^2\,d\theta}{2|D_0|},\quad
 m_\theta^2=\frac{2}{r_0^2}\int_0^r|V(s,u\theta)|^2u\,du,\quad
 L_\theta=\log m_\theta,\quad p_\theta=m_\theta^2/m^2 .
\]
若某一半径上 \(V\) 恒零，实解析性使它在该远处横平面中的整条直线上恒零，违背入射模恒一和散射衰减。因此 \(m_\theta>0\)，且 \(\int p_\theta\,d\mu=1\)。由横向 Cauchy 估计，每条半径上从中心开始、相对长度 \(ce^{-Cn}|V(s,0)|\) 的一段保持至少一半中心值。故存在与方位无关的 \(F(s)\) 使
\[
           |L_\theta(s)|\le F(s),\qquad \|F\|_4\le Cn
\]
于上述区间，区间外将 \(F\) 补零。

记 \(\mathcal M\) 为实线中心极大算子，\(\mathcal D\) 为乘子 \(|\xi|\)，其核记为
\[
 \mathcal D u(s)=\frac1\pi \operatorname{PV}\int_{\mathbb R}
                  \frac{u(s)-u(t)}{(s-t)^2}\,dt.
\]
固定光滑 \(0\le\chi\le1\)，支撑在 \((-5/2,5/2)\)，于 \([-2,2]\) 等于一。取
\[
 H_\theta=1+\mathcal M(\mathbf1_{[-2,2]}|f''|),\quad
 v_\theta=f'/f,\qquad B_h=1+h v_\theta-C_1H_\theta h^2 .
\]
在 \(|s|<1\)，取 \(C_1\) 足够大，则实 \(|h|<\rho_\theta=c_1/\sqrt{H_\theta}\) 时
\(0<B_h r(s,\theta)\le r(s+h,\theta)\)，因积分余项由 \(2H_\theta h^2\) 控制。复圆盘内 \(|B_h|\le2\)。在该圆盘考察
\[
 g(h)=\frac{2}{r_0^2m_\theta}
 \int_0^r\overline{V(s,u\theta)}\,V(s+h,B_hu\theta) B_h u\,du .
\]
有 \(g(0)=m_\theta\)，实直径上 \(|g(h)|\le m_\theta(s+h)\)，圆盘内 \(\log|g|\le Cn\)。使用[上轮半圆盘的 Poisson 比较](round-fifty-one-coupling.md)分别估计上下两个法导，得到
\[
 \begin{aligned}
 J_\theta
 &=\frac{2}{r_0^2m_\theta^2}\Im\int_0^r
          \bar V(V_s+v_\theta u\,\partial_u V)\,u\,du,\\
 |J_\theta|&\le C(n+\mathcal M F)\sqrt{H_\theta}-\mathcal D(\chi L_\theta).
                                                                    \tag{2}
 \end{aligned}
\]
\(B'_0\) 对实 Jacobian 的贡献在虚部中消失。与上轮不同，此处没有对 \(\theta\) 先取最小半径。

### 2.2　用有上限的概率权保留相位

给定 \(M\ge2\)，取熵函数
\[
 \Psi_M(w)=w\log w+(M-w)\log(1-w/M),\qquad 0\le w\le M
\]
并取连续端值。令
\[
 b(s)=\max_{\int w\,d\mu=1,\ 0\le w\le M}
          \int\big(wL_\theta-\Psi_M(w)/2\big)\,d\mu .
\]
严格凹性给最优解
\[
 w_\theta=\frac{m_\theta^2}{\tau+m_\theta^2/M},\qquad \tau>0,
\]
其中左边的积分随 \(\tau\) 从 \(M\) 严格降到零，所以归一化唯一且光滑。测试 \(w=1\)，再对 \(m_\theta^2/w_\theta\) 用 Jensen，得
\[
 \int L_\theta d\mu\le b\le \log m+1/2,\qquad \|\chi b\|_2\le C n .
\]
在 \(s\) 固定最优权，其他高度继续用它作试验。因熵常数项至多 \(1/2\)，\(|s|<1\) 时 \(\mathcal D\chi\ge0\) 且有界，可将 (2) 加权成
\[
 \int w_\theta |J_\theta|\,d\mu\le a-\mathcal D(\chi b),\qquad
 a=C\left(1+(n+\mathcal M F)\int w_\theta\sqrt{H_\theta}\,d\mu\right).
                                                                    \tag{3}
\]
关键的量级为 \(\|a\|_{6/5}\le Cn\sqrt M\)。事实上，固定方位有
\(|\{\sqrt{H_\theta}>\lambda\}|\le C/\lambda^2\) 对 \(\lambda\ge1\) 成立。给定高度集合 \(A\)，将根号按 \(\lambda\) 分开，低部分用概率归一化，高部分用 \(w_\theta\le M\)，得
\[
 \int_A\int w_\theta\sqrt{H_\theta}\,d\mu\,ds\le
            \lambda|A|+ C M/\lambda\le C\sqrt{M|A|}
 \quad(\lambda=\sqrt{M/|A|}).
\]
即弱 \(L^2\) 界，在有界区间上给 \(L^{12/7}\) 界，再与 \(L^4\) 项相乘。

取小常数 \(\delta>0\)。称截面在该中心**集中**，若
\[
                         \int_{p_\theta>\delta M}p_\theta\,d\mu>\delta. \tag{4}
\]
若不集中，则 \(1-2\delta\le\tau/m^2\le1\)。下界来自在 \(p_\theta\le\delta M\) 部分用归一化，上界直接由公式。于是
\[
 w_\theta\le 2p_\theta,\qquad
 \int |1-w_\theta/p_\theta|^2p_\theta\,d\mu\le C\delta,\qquad
 \log m-C\le b .
                                                                    \tag{5}
\]
第二式利用比值上界和两概率同质量，第三式利用最优值
\(b=(\log\tau-M\int\log(1-w_\theta/M)\,d\mu)/2\)。

## 3　集中不能只发生在少数高度

置 \(M=\gamma R^4,\ N=C_0 n\sqrt M,\ \ell=1/(16K)\)。固定 \(\gamma>0\) 足够小使 \(N/K\le C\sqrt\gamma\) 很小，取 \(R\) 足够大使 \(M\ge2\)。用[第五十一轮选段引理](../../experiments/danus/signed-runs/round51-coupling-select/7f899b64c3d03882.md)于 \(\chi b,a\)。它给 \(s_*\in(-1/2,1/2)\) 和实数 \(\beta\)，使
\[
 \int_{|s-s_*|\le2\ell} e^{2b}\,ds\le C\ell e^{2\beta},
 \qquad |b-\beta|\le1,\quad a-\mathcal D(\chi b)\le CN                 \tag{6}
\]
后两式在 \(|s-s_*|<\ell\) 中长度至少 \(\ell\) 的集合上成立。若集中高度的总长小于一个充分小的固定常数，可让所选双倍区间内集中高度的长度也不超过 \(\ell/100\)。理由是原引理证明用三个弱型估计选中心，增大绝对阈值后留下至少一半长度，再以集中集指示函数的极大估计扣除额外坏集。

于是由 (5)、(6)，左右两侧 \(3\ell/2\le |s-s_*|\le 2\ell\) 都可找到 \(m\le Ce^\beta\) 的点。两点之间仍成立该界，关键在于
\[
                  m''+K^2m\ge T^2\|\nabla_x V\|_s^2/m,\qquad
 \|f\|_s^2=\int_{D_s}|f|^2\,dx/|D_0| .                                 \tag{7}
\]
确实，求 \(m^2\) 二次导时，移动壁项因 \(|U|^2\) 和其一阶导数在壁上均为零而消失。用 Helmholtz 方程将 \(U_{ss}\) 换为横向 Laplacian 和质量项，横向分部，再用 \((m')^2\le\|U_s\|_s^2\) 即得。比较 \(Ce^\beta\cos(K(s-s_*))\)，区间长度小于 \(\pi/K\)，一维最大值原理给出所述上界。

用支于两点之间、在 \(|s-s_*|\le\ell\) 上为一且物理导数 \(O(k)\) 的截断，测试零侧壁 Helmholtz 方程。Caccioppoli 估计给
\[
 \int_{|s-s_*|\le\ell}
   \big(\|V_s/K\|_s^2+\|\nabla_x V/k\|_s^2\big)\,ds\le C\ell e^{2\beta}.
\]
由 (6) 和 \(b\le\log m+1/2\)，可在一个不集中的高度同时取到
\(\|V_s\|_s\le CKm,\ \|\nabla_x V\|_s\le Ckm\)，及 (6) 后两式。记 \(J_\theta^0\) 为 (2) 中只保留 \(V_s\) 的项。由 (1) 和射线上 Cauchy–Schwarz，
\[
 \int p_\theta J_\theta^0\,d\mu=-K,\qquad
 \int p_\theta|J_\theta^0|^2\,d\mu\le C K^2,\qquad
 \int p_\theta|J_\theta-J_\theta^0|^2\,d\mu\le C k^2 .
\]
与 (3)、(5) 合起来得
\[
                         K\le CN+C\sqrt\delta K+C k .                    \tag{8}
\]
先取小 \(\delta\)，再取小 \(\gamma\)，最后取大 \(R\)，矛盾。故有正比例高度满足 (4)，对应方位的 \(\mu\) 测度至多 \(1/(\delta M)\)。由 \(f\) 的一致双侧界，它们给出的截面面积比例至多 \(C R^{-4}\)。

## 4　改变中心，求出最小宽度代价

### 4.1　一维切线上的 Sobolev 下界

令 \(c_0\) 为 \(D_0\) 的面积重心，\(Y=(c_0+D_0)/4\)，对中心 \(y\in Y\) 用均匀概率 \(d\lambda\)。凸性给
\(\tfrac12\bar D_0\subset D_s\subset2D_0\) 于 \(|s|\le3\)，可向 \(s=\pm6\) 的内轴点收缩证明。因此前面各射线估计都可以改用这些中心。Laurent 下界只需把 \(x_0\) 换成一致有界的 \(x_0+y\)，方向与 \(d\) 的距离不变。两端不必还在体内，真实流 (1) 仍用原截面的物理帽。记各中心的熵和最优权为 \(b_y,w_y\)。

固定小 \(\eta>0\)。若某高度至少 \(\eta\) 比例的中心集中，则对任意横向单位向量 \(v\)，
\[
                   \|\partial_v V\|_s\ge c_{\eta,\delta}(M/W_v)m.        \tag{9}
\]
为证此式，取仿射变换把 \(D_0\) 闭包内一个最大面积内接三角形送到固定三角形。线性部记为 \(A\)。最大面积使其他所有点的重心坐标绝对值至多一，故像有界且含固定球。重心到每条支撑线的距离均由该球平均给出正下界，故 \(Y\) 的像到归一化截面 \(D_0\) 的边界有固定距离，面积有固定下界。各中心的 \(\mu_y\) 经方位变换后均与普通角度测度可比。这一步若把 \(Y\) 换成整个 \(\tfrac12 D_0\)，原点接近边缘时未必成立。

归一化方向为 \(u=Av/|Av|\)。每个集中的中心有角长至多 \(C/(\delta M)\) 的一组射线，携带至少 \(\delta\) 的质量。在任意固定观测点，方向与 \(u\) 的夹角正弦小于 \(\lambda_0\) 的中心比例至多 \(C\lambda_0\)，因为落在一条宽度 \(C\lambda_0\) 的带上。对场的质量积分，取 \(\lambda_0\) 足够小，至少有一个集中中心在去掉这部分后仍保留质量 \(\delta/2\)。

归一化平面内每条平行于 \(u\) 的线与余下扇区的相交总长至多 \(C_{\eta,\delta}/M\)。在线上极角单调，绝对变化率为夹角正弦除以距中心的距离，在余下部分有正下界。返回物理平面时长度除以 \(|Av|\)，而 \(1/|Av|\le C W_v\)，这是因为归一化内球含平行于 \(u\) 的固定长弦。在每条平行于 \(v\) 的物理直线上，利用零端值，
\[
 \sup |V|^2\le 2\|V\|_{L^2(\text{弦})}\|\partial_v V\|_{L^2(\text{弦})}.
\]
将相交长度界乘上去，在线族上积分即得 (9)。

### 4.2　控制选定区间外的增长

再做一次第 2.2 节的熵优化，以 \(b_y\) 为输入，概率 \(d\lambda\)，权上限 4。记最大值为 \(\tilde b\)，最优概率密度为 \(h\)。同理
\[
 \tilde b\le\log m+1,\qquad
 \int h\!\int w_y |J_y|\,d\mu_y\,d\lambda
       \le \tilde a-\mathcal D(\chi\tilde b),\qquad
 \|\chi\tilde b\|_2+\|\tilde a\|_{6/5}\le N .
\]
这里 \(\tilde a=C+\int h a_y\,d\lambda\)，必要时增大 \(N\) 的固定系数。若半数以上中心不集中，用这些中心的归一化指示函数测试，得 \(\log m\le \tilde b+C\)。

对 \((\chi\tilde b,\tilde a)\) 再用选段引理。除 (6) 外可取
\[
 |\beta|\le CN,\qquad
 \tilde b(t)\le\beta+C N\max(\ell,|t-s_*|)
                 \quad (|t-s_*|\le r_*=1/64).                            \tag{10}
\]
为明确这里没有对负部作未经证明的控制，给出推导。令 \(\psi\) 为支于 \((-1,1)\)、等于一于 \([-3/4,3/4]\) 的光滑截断。写
\(\nu=\mathcal D(\psi\chi\tilde b)\)。原引理给 \(\|\nu\|_1\le CN\)。在其选点条件外同时要求
\[
 \mathcal M(\mathbf1_{(-1,1)}\tilde a^{6/5})(s_*)\le C N^{6/5},\quad
 \mathcal M|\chi\tilde b|(s_*)+\mathcal M|\nu|(s_*)+
 \sup_{\rho>0}|(K_\rho*\nu)(s_*)|\le C N ,
 \quad K_\rho(z)=\frac{z}{z^2+\rho^2}.
\]
最后一项的弱 \(L^1\) 界可沿用原引理的二进分解。每个零均值坏块在三倍区间外用 \(|K_\rho'|\le |z|^{-2}\) 对所有 \(\rho\) 同时求和。好部分的卷积是其 Hilbert 变换乘 \(\pi\) 后的 Poisson 延拓，上确界由该绝对值的极大函数控制，故有 \(L^2\) 界。增大各阈值的绝对常数，可同时满足所有要求。这使 \(|\beta|\le CN\)，用的是 (6) 的正长度集合。

在所需邻域，
\[
             \tilde b(t)=\text{常数}-\pi^{-1}\int\log|t-z|\,\nu(z)\,dz .
\]
原引理的 \(\beta\) 是在 \(s_*\) 将距离至多 \(4\ell\) 的对数核换成 \(\log\ell\) 所得。令 \(\rho=\max(\ell,|t-s_*|)\)，将截距改成 \(4\rho\)、截断值改成 \(\log(8\rho)\)，由极大界和二进求和只改动 \(O(N\rho)\)。远部在中心的一阶导数为 \(O(N)\)，这是用 \(K_\rho\) 后扣掉近部及误差 \(\rho^2/|z-s_*|^3\) 的结果。位移内的二阶导数为 \(O(N/\rho)\)。故远部增量 \(O(N\rho)\)。近部的对数相对 \(8\rho\) 非正，上界只需 \(\nu_+\)。截断外支撑分离给 \(\nu_+\le\tilde a+C N\)，于是近部增量上界为
\(C N\rho^{5/6}\cdot C\rho^{1/6}=O(N\rho)\)，利用对数的 \(L^6\) 范数。由此得 (10)。

### 4.3　从一维比较回到真流

反设 \(kW_v\le c_* M\)，常数 \(c_*\) 足够小。若至少 \(\eta\) 比例的中心集中，(7)、(9) 给 \(m''\ge K^2m\)。否则 \(m\le C e^{\tilde b}\)。合并有
\[
                       -m''+K^2m\le C K^2 e^{\tilde b}.
\]
在 \([s_*-r_*,s_*+r_*]\) 比较正核
\[
 CK\!\int_{|t-s_*|\le r_*}e^{-K|s-t|}e^{\tilde b(t)}dt
 \ +\ C e^{Cn}\!\!\sum_{a=s_*\pm r_*} e^{-K|s-a|}.
\]
第二项控制端值。由 (10) 和 \(N/K\le C\sqrt\gamma\)，取小 \(\gamma\) 后，在 \(|s-s_*|\le2\ell\) 必有 \(m\le Ce^\beta\)。再用第 3 节的 Caccioppoli 估计，得到满足 (6) 后两式的一个高度，且 \(\|V_s\|_s\le CKm,\ \|\nabla_xV\|_s\le Ckm\)。这些常数不依赖 \(\delta,\eta,c_*\)。

减小 \(c_*\) 后，由 (9) 在该高度集中中心比例小于 \(\eta\)。其他中心逐个应用 (5) 和真实流估计，再用 \(h\le4\)，得
\[
                    (1-4\eta)(K-C\sqrt\delta K-Ck)\le C N .
\]
先取小 \(\eta,\delta\)，再取小 \(\gamma\)，最后取大 \(R\)，矛盾。这给出第 1 节的最小宽度结论。

## 5　两组扇区的交集，书面推论，未单独送审

对第 4.1 节的每个平移中心，第 3 节结论一致有效。对高度和中心交换积分，可知有固定正比例的高度，在每一高度有固定正比例的中心满足 (4)。固定这样的高度，在仿射归一化平面内用 \(P\) 记归一化场能量的概率测度，\(F_y\) 为对应集中扇区，未集中的中心令 \(F_y=\varnothing\)。有
\[
 \iint P(F_y\cap F_z)\,d\lambda(y)d\lambda(z)
   =\int\left(\int\mathbf1_{F_y}(x)d\lambda(y)\right)^2 dP(x)\ge c .
\]
固定 \(x,y\) 时，射线 \(x-y\) 和 \(x-z\) 夹角正弦小于 \(\alpha\) 的 \(z\) 比例至多 \(C\alpha\)，由同一条带估计。故某对中心在删掉这部分之后仍保持固定正质量。交点到两中心的极角组成的映射，其 Jacobian 绝对值为
\[
     \frac{|\sin\angle(x-y,x-z)|}{|x-y|\,|x-z|}.
\]
余下部分有固定正下界，且两条非平行射线至多有一个交点。因此截取后的交集面积至多 \(C M^{-2}\)。仿射变换保持面积比例。这给出正比例高度上，面积比例 \(C R^{-8}\) 的**两组扇区交集的子集**承载正比例质量。不控制连通分量个数，也未得到单点浓缩。

## 6　凸性不能自动提供统一的双侧复转移

取 \(\varepsilon=1/N,\ b=10^{-4},\ a=10^{-6},\ L=1+a\varepsilon^2,\ \delta=\varepsilon^4\)，这里重新使用局部符号。竖轴为 \(e\)。在球面选 \(N^2+1\) 个方向 \(\omega_j\)，极高余弦 \(c_j=z_j/L\)，方位角 \((j\bmod N)/N\)，其中
\[
 z_j=(j/N^2-1/2)/12,\quad 0\le j\le N^2,\qquad
 p_j=L\omega_j,\quad \tau_j=\frac{e-c_j\omega_j}{\sqrt{1-c_j^2}},
 \qquad n_{j,\pm}=\omega_j\pm b\varepsilon\tau_j .
\]
不同余数的方位角间距至少 \(\varepsilon\)，同余数的高度间距至少 \(\varepsilon/12\)，故两方向的距离至少 \(\varepsilon/20\)。取 \((2N^2+3)e^{-A\delta}<1\)，令
\[
 O_N=\left\{x:
   e^{A(|x|^2-(L+\delta)^2)}
     +\sum_{j,\pm} e^{A(n_{j,\pm}\cdot x-L-\delta)}<1\right\}.
\]
定义函数 Hessian 正定，闭单位球在内部，\(O_N\subset B(0,2)\)。其壁实解析且两个主曲率都正。若 \(|x|\le L,\ n_{j,\pm}\cdot x\le L\) 对所有指标成立，则 \(x\) 为内点。

用 \(-e/2,e/2\) 作弦端，截面高度为 \(z=s/24\)。任给 \(|s|<1\)，取 \(j\) 使 \(|z-z_j|\le\varepsilon^2/24\)。点
\[
 x_s=p_j+(z-z_j)\frac{e-c_j\omega_j}{1-c_j^2}
                     -\varepsilon^3(\omega_j-c_j e)
\]
有高度 \(z\)。令 \(v=x_s-p_j\)，则 \(|v|\le\varepsilon^2\)，
\(\omega_j\cdot v=-\varepsilon^3(1-c_j^2)\)。直接代入得 \(|x_s|\le L,\ n_{j,\pm}\cdot x_s\le L\)。对 \(l\ne j\)，用 \(d=|\omega_j-\omega_l|\ge\varepsilon/20\) 得
\[
 n_{l,\pm}\cdot x_s\le
 L(1-d^2/2+b\varepsilon d)+\varepsilon^2(d+b\varepsilon)\le L .
\]
因此 \(x_s\) 在内部。任一高度 \(z'\) 的内点 \(x\) 满足
\[
 g=L-\omega_j\cdot x\ge b\varepsilon|\tau_j\cdot x|-\delta
       \ge K'-b\varepsilon|g|,\qquad K'=b\varepsilon|z'-z_j|-\delta .
\]
**仅当 \(K'\ge0\)** 时从这里取 \(g\ge K'/(1+b\varepsilon)\)。若 \(g<0\) 则 \((1-b\varepsilon)g\ge K'\) 矛盾。取 \(h_0=10^7\varepsilon^2\)，于 \(z'=(s\pm h_0)/24\) 有 \(K'>0\)，\(g\ge3\varepsilon^3\)，而 \(x_s\) 的亏量至多 \(\varepsilon^3\)。

设任一全纯曲线 \(Y(h)\)，在 \(|h|<\rho\le1/4\) 有 \(|Y|\le M\)，\(M\ge1\)，且 \(Y(0)=x_s-z e\)，实 \(h\) 时落在对应截面。若 \(\rho\ge2h_0\)，全纯的 \(L-\omega_j\cdot[Y(h)+(s+h)e/24]\) 在 \(\pm h_0\) 的二阶中心差分至少 \(4\varepsilon^3\)，Cauchy 估计至多 \(CM h_0^2/\rho^2\)。若 \(\rho<2h_0\)，以下估计已自动成立。故
\[
                         \rho\le C\sqrt{M/N}.
\]
这对每个 \(|s|<1\) 都成立，沿轴伸缩平移不改变归一化截面。于是上一轮的 \(\int\rho^{-3/2}\) 不可能仅靠光滑凸性统一控制，连单个内点的全纯运动都已遇到障碍。这里检测的是某一给定轴和给定弦，并没有排除几何上其他可能选弦。

[首次审查 1dd126e2957490b0](../../experiments/danus/signed-runs/round52-coupling-obstruction/original/verification.json) 发现[初稿](../../experiments/danus/signed-runs/round52-coupling-obstruction/original/proposal.json)在 \(K'<0\) 时也套用了正分母的下界。修订后只在真正用到的两个 \(K'>0\) 端点应用。首次退回和重审均已归档。

**尚余的缺口。** 角集中检验只涉及 \(|U|^2\) 和真实相位流。浓集在极小扇区的能量，原则上能由大量分离小块贡献。没有证明 Helmholtz 方程和真实单波禁止这种状态。尤其当最小厚度内仍容纳极多波长时，宽度界与上轮凸体谱窗可以同时满足，不能由本页推出一般唯一性。
