# 第 1003 轮　真实复壁荷矩阵及超出非负矩阵收敛范围的长链

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [第 996 轮局部容量](local-996.md) · [第 995 轮填充](hull-995.md)

把长度乘以 \(k\)，波数化为一。下文只控制一方真实声软体 \(D\)，另一方保持原题全部自由度。先给固定几何、固定方向的带相位检验，再证明一族合法连通件对**每个实方向分别单束可识别**。这族件上，第 996 轮非负矩阵的谱半径对所有允许覆盖一致趋于无穷。仍保留参考件的尺度及排布限制。

## 一　任意固定参考件上的检验

令 \(p(x)=e^{\mathrm i d\cdot x}\)，\(U\) 为真实总场向实体内补零，\(\nu\) 为实体外法线。记
\[
 dq=\partial_\nu U\,dS/(4\pi),\quad \mu=|q|,\quad G(r)=e^{\mathrm i r}/r,\qquad
 U=p-G*q.
\]
最后的符号来自 \((\Delta+1)U=4\pi q\)，出射基本解取负点源，等式在壁上也成立。容量采用核 \(1/r\)，球容量即半径。沿用第 996 轮
\[
 0<2h<\delta\le\pi/2,\qquad A=\delta/(\sin(\delta-2h)-2h)>0,\qquad
 L_\delta(r)=1/\max(\delta,r).
\]

在 \(\partial D\) 取有限个主片 \(K_i\subset\bar B_h(z_i)\) 紧集，记其**实际**容量为 \(c_i\)。只要求不同主片的中心距 \(r_{ij}\ge4(\delta+h)\)。剩余壁 \(B\) 由有限个半径 \(h\) 球内的紧片覆盖，这些紧片容量上界之和为 \(c_*\)。剩余片可接触或覆盖主片、互相接触或重叠。先分给主片，剩余按覆盖次序归属。写
\[
 Q_i=q(K_i),\quad t_i=\mu(K_i),\quad T_*=\mu(B),\qquad
 F=\sup_x\int L_\delta(|x-z|)\,d\mu(z),\quad
 H_i=p(z_i)-\sum_{j\ne i}G(r_{ij})Q_j .
\]
当 \(0\le s\le r/2\)，令 \(E_r(s)=2s(1/r+2/r^2)\)，则 \(|G(t)-G(r)|\le E_r(s)\) 对 \(|t-r|\le s\) 成立。

这些复数及非负实数必满足
\[
\begin{aligned}
 |Q_i|&\le t_i,\qquad T_*\le A c_*(1+F),\\
 F&\le\sup_x\sum_i t_i\sup_{z\in K_i} L_\delta(|x-z|)+T_*/\delta,
\end{aligned}
\]
\[
 t_i\le A c_i\left(|H_i|+\delta+h+\sum_{j\ne i} E_{r_{ij}}(\delta+2h)t_j+T_*/\delta\right), \tag{1}
\]
\[
 |Q_i-c_iH_i|\le c_i\left(h+t_i+\sum_{j\ne i} E_{r_{ij}}(2h)t_j\right)+T_*. \tag{2}
\]
特别是 (2) 左边的矩阵保留出射因子及复壁荷，右边没有管端与主片间距的倒数。

**证明。** 第 996 轮 §二的球均不等式给出对 \(y\in K_i\)
\[
 \sin(\delta-2h) P_i(y)\le \frac1{4\pi\delta}\int_{|x-y|=\delta}|U(x)|\,dS(x),
 \qquad P_i(y)=\int_{K_i}|y-z|^{-1}\,d\mu(z).
\]
右端粗估为 \(\delta(1+F)\)，对任意剩余片上归属的分测度同理。势在支集上有界即全空间有同一界，由 Newton 容量定义得到 \(T_*\) 的估计。这里势连续，因为是固定光滑紧壁上有界密度的单层势，分片仅作限制。对主片只将本片及剩余壁的贡献用球壳均值控制，保留其他主片的复和。于是右端至多
\[
 \delta\left(|H_i|+\delta+h+\sum_{j\ne i} E_{r_{ij}}(\delta+2h)t_j\right)+t_i+T_* .
\]
用 \(t_i\le 2hP_i(y)\) 吸收，按容量定义得 (1)。

取 \(K_i\) 的 Newton 平衡测度 \(\lambda_i\)，质量 \(c_i\)，其势全空间至多一，在 \(K_i\) 拟处处为一。零容量集不承载上述有界面密度的质量，因该密度绝对值有有限 Newton 能量。容量为零的主片可直接去掉。以 \(\lambda_i\) 积分壁上恒等式 \(p=G*q\)。本片核的 \(1/r\) 部分恰给 \(Q_i\)，余项由 \(|G(r)-1/r|\le1\) 控制。其他主片与平面波直接估变差。剩余壁给出的积分绝对值至多
\[
 \int_B\int_{K_i}|y-z|^{-1}\,d\lambda_i(y)\,d\mu(z)\le T_* .
\]
同一势界保证上述交换积分合法。这证明 (2)，允许不同管端分别接触主片。

令 \(T\supset\bar D\) 光滑有界、外域连通且 \(\lambda_1^{\rm Dir}(T)>1\)。设 \(x\notin\bar T\) 时 \(r_i=|x-z_i|\ge2h\)，\(\operatorname{dist}(x,B)\ge\ell>0\)。若上述有限变量的不等式迫使
\[
 \sup_{x\notin\bar T}
 \left(\left|\sum_i G(r_i)Q_i\right|+\sum_i E_{r_i}(h)t_i+T_*/\ell\right)<1,      \tag{3}
\]
则 \(D\) 在该入射方向排除一切不同同测件。事实上括号内逐点控制 \(|U-p|\)，故 \(T\) 外没有零点。由第 996 轮 §三的最后离开路径，另一件也局限于 \(\bar T\)。填充并集扣去其中一件若有非空开差室，其非零总场实相给出 \(T\) 内能量商为一的零边值试函数，矛盾。这里用第 995、996 轮的正阈值截断论证，无需差室边缘正则。

## 二　长链定理及真实壁荷的一致估计

取 \(0<a\ll1\)，单位向量 \(e\)，设
\[
 b=2\pi,\quad z_j=bj e\quad(1\le j\le N),\quad
 \alpha=a/b,\quad S=\alpha\log N\le\log(1/a),\quad
 h=2a,\quad \delta=\sqrt a .
\]
令 \(D\) 为原题参考件，位于线段 \([z_1,z_N]\) 的半径 \(2a\) 闭邻域内，具有 §一的壁分解，且
\[
                         |c_j/a-1|\le a,\qquad c_*\le a^4.                  \tag{4}
\]
**定理。** 存在绝对 \(a_0>0\)，当 \(a<a_0\) 时，每个方向 \(d\in S^2\) 下 (3) 均成立，故每一束分别唯一。\(N\) 只经上式的 \(S\) 受限。§五给出无旋转对称的实际例子。

取光滑凸域 \(T\)，包含该段的半径 \(\delta\) 闭邻域，位于半径 \(2\delta\) 邻域内。可将到线段的距离函数用支半径 \(\delta/8\) 的光滑概率核卷积，取小于 \(3\delta/2\) 的子水平集，凸性保证此非极小水平正则。横向宽至多 \(4\delta\)，一维 Poincaré 给 \(\lambda_1(T)>1\)。可取 \(\ell=\delta/2\)。

以下 \(O(\cdot)\) 的常数与 \(a,N,d,D\) 无关。向量取最大模范数。记
\[
 v_j=Q_j/a,\quad m=\max_j t_j/a,\quad p_j=p(z_j),\quad
 L_{ij}=\alpha/|i-j|\ (i\ne j),\quad L_{ii}=0 .
\]
由于节距一个波长，\(H=p-Lv\)。对任意 \(x\) 取最近中心 \(z_i\)，则 \(r_j\ge b(|i-j|-1/2)\) 对 \(j\ne i\) 成立。故
\[
 F\le C(1+S)m+T_*/\delta,\qquad T_*\le C a^4(1+(1+S)m),
\]
后式用 \(A=1+O(\sqrt a)\) 吸收。因 \(\|H\|\le1+CSm\)，\(\sum_{j\ne i}E_{r_{ij}}(s)t_j\le Cs(1+S)m\)，(1)、(2) 得
\[
 \|v-H\|\le Ca(1+S)(1+m),\qquad
 t_i/a\le|H_i|+C\sqrt a(1+S)(1+m).                                      \tag{5}
\]

**静电逆界。** 对一切复向量 \(w\) 有 \(\|w\|\le5\|(I+L)w\|\)。在半径 \(a\) 的小球族外取调和函数
\[
                         V(x)=\sum_j a w_j/|x-z_j|.
\]
在第 \(i\) 球面，\(V=((I+L)w)_i+O(a^2\|w\|)\)，因为其他项的梯度绝对和至多 \(Ca\|w\|\sum_{n\ge1}n^{-2}\)。在距 \(z_i\) 为 \(2a\) 处，\(V=((I+L)w)_i-w_i/2+O(a^2\|w\|)\)。前者经外部最大值原理控制后者的模，故 \(\|w\|\le4\|(I+L)w\|+O(a^2\|w\|)\)，得证。这一比较只用辅助球，不要求真实球面完整。

由 \((I+L)v=p+(v-H)\) 及 (5)，先得 \(\|v\|\le5+Ca(1+S)(1+m)\)，再得 \(m\le5+C\sqrt a(1+S)(1+m)\)。于是
\[
                m=O(1),\qquad \|v-(I+L)^{-1}p\|\le Ca(1+S).               \tag{6}
\]
这里所有推论均对满足 §一不等式的任意变量成立。

## 三　平面波数据的离散解

取 \(\beta=d\cdot e\)，\(\theta=\operatorname{dist}(\beta,\mathbb Z)\)，
\[
 M=\min(N,\lfloor1/\theta\rfloor),\quad \sigma=\alpha\log M,\quad
 u_i=\alpha\log\min(i,N+1-i,M),\qquad
 f(u)=\frac1{\sqrt{(1+2\sigma)(1+2u)}},\quad f_i=f(u_i).
\]
\(\theta=0\) 时约定 \(M=N\)。有 \(1/(1+2\sigma)\le f_i\le1\)，\(|f'|\le1\)，序列 \(f_i\) 总变差至多二。关键是包括两端时仍有一致的式子
\[
 \alpha\sum_{1\le|j-i|\le M}\frac{f_j}{|j-i|}
 =2u_i f_i+\int_{u_i}^{\sigma}f(v)\,dv+O(\alpha(1+S))
 =1-f_i+O(\alpha(1+S)).                                                  \tag{7}
\]
所有和仅取 \(1\le j\le N\)。证之，反射后设 \(i\le(N+1)/2\)。令 \(l=\min(i,M)\)。对 \(1\le n\le l/2\)，两侧邻点都在，且 \(|u_{i\pm n}-u_i|\le C\alpha\)。这部分为 \(2u_i f_i+O(\alpha(1+S))\)。从 \(l/2<n\le\min(2i,M)\) 的总项为 \(O(\alpha)\)。若还有 \(2i<n\le M\)，仅右侧存在可能。对 \(n\le N/4\) 有 \(i+n<3N/8\)，故 \(u_{i+n}=\alpha\log n+O(\alpha)\)，即使在 \(M\) 处截断也成立。\(n>N/4\) 的项全部弃去或补入的代价为 \(O(\alpha)\)。从而尾段可用
\(\alpha\sum_{i<n\le M} f(\alpha\log n)/n\)
替换，误差 \(O(\alpha(1+S))\)。单调积分比较给出 (7) 中的积分，若 \(i\ge M\) 则积分为零。最后用
\((1+2u)f(u)+\int_u^\sigma f(v)\,dv=1\)。

现在乘上 \(p_j/p_i=e^{2\pi\mathrm i\beta(j-i)}\)。在 (7) 的和内所致误差至多 \(C\alpha\theta M=O(\alpha)\)。若 \(M<N\)，两侧 \(n>M\) 的几何级数部分和均为 \(O(1/\theta)\)，对 \(f_{i\pm n}/n\) 分部求和故尾项为 \(O(\alpha/(\theta M))=O(\alpha)\)。这就证明
\[
 \|(I+L)(p_j f_j)_j-p\|\le C\alpha(1+S),\qquad
                        v_j=p_j f_j+O(a(1+S)),                           \tag{8}
\]
后式用了静电逆界及 (6)。这里的 \(M\) 随真实入射方向变化。

## 四　整个外域的出射和

对 \(x\notin\bar T\)，以 (6)、(8) 估 (3) 括号，其上界为
\[
 \left|\alpha\sum_{j=1}^N f_j\frac{e^{2\pi\mathrm i(\beta j+\rho_j)}}{\rho_j}\right|
                  +O\big(a(1+S)^2\big),\qquad
 t=x\cdot e/b,\quad w=|x-(x\cdot e)e|/b,\quad
 \rho_j=\sqrt{(j-t)^2+w^2}.                                               \tag{9}
\]
确实，\(a\sum_j1/r_j\le C(1+S)\)，最近一项的变差 \(E_{r_i}(h)t_i=O(a^2/\delta^2)\)，其他变差合计 \(O(a(1+S))\)，且 \(T_*/\ell=O(a^{7/2}(1+S))\)。

取最近中心 \(i\)，若投影在段外就取对应端点。第 \(i\) 项至多 \(a/\delta=\sqrt a\)。由 \(\rho_j\ge |i-j|-1/2\)，距离 \(1\le|j-i|\le M\) 各项的绝对值和至多
\[
                 1-f_i+O(\alpha(1+S))
\]
因为与 (7) 上界相比的额外代价至多 \(C\alpha\sum n^{-2}\)。余下只需在 \(M<N\) 时证明
\[
 \left|\sum_{|j-i|>M} f_j\frac{e^{2\pi\mathrm i(\beta j+\rho_j)}}{\rho_j}\right|\le C.    \tag{10}
\]

证明 (10)。余下整数点均满足 \(|j-t|\ge M+1/2\ge 1/(2\theta)\)。分两侧及倍增段 \(r\le |j-t|<2r\)，以 \(r=1/(2\theta)\) 起算。每段每侧与求和范围相交为整数区间。若 \(r\le2w\)，直接取绝对值得 \(O(r/w)\)，总计 \(O(1)\)。对 \(r>2w\)，考察
\[
 \phi(z)=\beta z+\sqrt{(z-t)^2+w^2},\qquad
 \phi'(z)=\beta\pm(1-\epsilon(z)),\qquad
 \epsilon(z)=1-\frac{|z-t|}{\sqrt{(z-t)^2+w^2}} .
\]
导数单调，有 \(0\le\epsilon\le1/8\) 及 \(c_0 w^2/r^2\le\epsilon\le C_0 w^2/r^2\)，其中 \(0<c_0<C_0\) 绝对。

若导数到整数的距离全段至少为 \(\gamma>0\)，则任意子区间的 \(e^{2\pi\mathrm i\phi(j)}\) 和为 \(O(1/\gamma)\)。直接把相邻差除以 \(e^{2\pi\mathrm i(\phi(j+1)-\phi(j))}-1\) 分部求和，最后一项另估即可。相邻相位增量单调，留在同一个 \([m+\gamma,m+1-\gamma]\)，倒因子在此区间的上界与总变差均为 \(O(1/\gamma)\)，后者可由余切的单调性看出。再以 \(f_j/\rho_j\) 分部求和，其上界与总变差均为 \(O(1/r)\)，得到该段 \(O(1/(r\gamma))\)。

- 若 \(C_0 w^2/r^2\le\theta/2\)，取 \(\gamma=\theta/2\)。由起始尺度，合计 \(O(1)\)，含 \(w=0\)。
- 若 \(c_0 w^2/r^2\ge2\theta\)，利用模一距离的反三角不等式得 \(\gamma=c_0 w^2/(2r^2)\)。段界 \(O(r/w^2)\) 按倍增长，由最后一段控制。因 \(r/w^2\le c_0/(2\theta r)\le c_0\)，合计仍为 \(O(1)\)。
- 介于两者之间时 \(w^2/r^2\) 与 \(\theta\) 可比，这样的倍增段数有绝对上界，每段直接取模为 \(O(1)\)。

故 (10) 成立。合并估计，(3) 左边至多
\[
                    1-\frac1{1+2S}+C\big(\sqrt a+a(1+S)^2\big)<1
\]
对一切充分小的 \(a\) 一致成立，因 \(S\le\log(1/a)\)。这证明了定理。若只用 (8) 后逐项取模，在 \(M\ll N\) 时会丢失 (10) 所消去的对数项。

## 五　实体实现及与第 996 轮的严格分离

以 \(z_j\) 为心放半径 \(a\) 的小球，沿相邻两球之间的光滑弧逐个接管，弧在轴线半径 \(a/4\) 内，接近球面时沿直径方向，内部可作任意充分小的非对称弯曲并保持轴向坐标严格递增。每个接点先取微小闭球，在其内部完成磨圆，保留其外的原球面为 \(K_j\)。接点球可互不相交，总半径小于 \(a^4/4\)，并令每个原球面失去的相对面积至多 \(a\)。原球面平衡测度为质量 \(a\) 的均匀面测度，其在 \(K_j\) 的限制势至多一，故 \(a(1-a)\le c_j\le a\)。

固定有限的 \(a,N\) 及各弧后，沿弧分有限个直径小于 \(h/2\) 的短段。其半径趋零的管邻域容量趋零，可由第 996 轮 §四的横截面对数截断直接验证，端部先将弧稍延长。故可选足够细的正管径，使所有闭管片容量和小于 \(a^4/2\)，且管端与球面相交、磨圆都在接点球内部。连接可取光滑实心管并在各球的独立小圆盘处接合，顺次接合两个拓扑球得拓扑球，外域连通。整个实体保持在线段的 \(2a\) 邻域。接点闭球及闭管片覆盖剩余壁，每片位于半径 \(h\) 的球中，满足 (4)。弯曲弧可以破坏全部非平凡刚体对称。各件都是固定的光滑三维体，无需对不同件施加统一曲率界。

取 \(N=\lfloor\exp(\log(1/a)/\alpha)\rfloor\)，使 \(S\to\infty\)。对第 996 轮任一允许覆盖 \(\widehat K_\ell\) 及参数 \(\widehat h,\widehat\delta\)，按与 \(K_i\) 相交分组 \(\mathcal I_i\)。因各覆盖片直径小于 \(\pi/2\)，这些组互不相交。每组的容量上界之和至少 \(a(1-a)\)，由容量次可加性。只取这些组的主子矩阵并转置，对应 \(\mathcal I_i\) 中任一行，其行和至少
\[
 \sum_{j\ne i}\frac{a(1-a)}{b|i-j|+4a}
                  \ \ge\ (1-O(a))S-O(a).
\]
事实上从各相交处选点，跨组距离超过 \(\widehat\delta\)，故第 996 轮的 \(B_{\widehat\delta}\) 恰为 \(1/r\)，且 \(\widehat A\ge1\)。非负矩阵谱半径至少为该主子矩阵的最小行和，遂一致趋于无穷。其标量判据也失败，在 \(x=z_1\) 处用每组中心距至多 \(b(j-1)+2a+\widehat h\) 即得同阶下界。

同一族也越过[第 28 轮 §一](../audit-20261212/round-twenty-eight-screen.md)及[第 128 轮 §一](../audit-20261212/round-128-optical.md)的全部允许尺度。确实，令 \(\Lambda=\sum_j\lambda_j\) 为主片平衡测度之和。取最近中心，单片势至多一，其他按距离求和，得
\[
 N_{\rm Newt}*\Lambda\le 1+2(1+a)S+Ca=:P_0,\qquad N_{\rm Newt}(r)=1/r .
\]
任意在壁上至少为一的正 Newton 势 \(V\) 由势比较在全空间控制 \(N_{\rm Newt}*\Lambda/P_0\)，可直接用平衡势的支集外比较原理或上述两文的光滑化。对 \(0<R\le a^{-2}\)，在中间中心 \(z_i\) 取半径 \(R\) 的球均值，保留两侧 \(\lceil a^{-2}\rceil\le |j-i|\le \lfloor N/3\rfloor\) 的主片，得
\[
 \sup_x\frac1{4\pi R^2}\int_{|y-x|=R}V(y)\,dS(y)
 \ \ge\ \frac{2a(1-a)}{P_0}
 \sum_{n=\lceil a^{-2}\rceil}^{\lfloor N/3\rfloor}\frac1{bn+2a}
 \ =\ 1-o(1).
\]
第 28 轮阈值至多 \(1/3\)，第 128 轮一般判据的第一项要求至多 \(1/4000\)。而当 \(R>a^{-2}\)，取连续 \(\lceil 1/a\rceil\) 个主片，均在同一半径 \(3R\) 球内。其平衡测度之和质量至少 \(1-a\)，势至多 \(1+O(a\log(1/a))\)，故这段壁容量至少 \(1-o(1)>0.56\)，越过第 128 轮第二项。

对于[第 51 轮直管](../audit-20261212/round-fifty-one-tube.md)，轴向入射在更弱的壁假设下已可任意长。本例取 \(d\perp e\) 时，对任何预先固定的管半径上界，能容纳整件的直管轴与 \(\pm e\) 夹角为 \(O(1/N)\)，横向入射分量趋于一，轴向跨度 \(L\asymp N\)。每个主片都能完整放入某个轴向整数高度、半宽二的带内，故该文的 \(\eta\ge a(1-a)\)。由 \(a\log L\to\infty\)，其式 (1) 对固定半径上界下的这些轴全部失效。这个比较只涉及固定管半径的充分条件。

新增覆盖依赖一个波长的节距、主片容量近等及小剩余容量。§一对任意固定参考件仍给真实的同时约束，但没有证明一般几何能满足 (3)，也没有排除两件都在该判据之外的最后一个同测方向。

状态为纸笔推导，未作 Lean 核验或外部评审。
