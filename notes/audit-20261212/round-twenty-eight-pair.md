# 第二十八轮 · 一束平面波的分层测量与共同支撑界

**结论。** 给定一个实方向、一个正频率和全部复远场，用球面半球与复球面上的两项平方积分，可以给所有能产生这份数据的光滑连通声软障碍物画出共同的支撑平面。能量大时仍有有限界。若某对相向界之间的距离至多为半波长，则任意光滑比较体都与原体相同。比较体可以横交、相切或严格嵌套。这里假设两者外域都连通。

[旧的半空间检验](../odd-weyl-antinode-data.md)使用镜面对称和指定奇相的波腹。[测量包围球](../measured-containing-balls.md)使用球谐级数。这里直接作用于真实行波，每个高度取一处兼具值与切向导数的可达墙点，利用同一谱同时产生所有读数。只在第五节的附加结果使用[定相整场](round-six-standing.md)。全篇均需精确复数据，未给含噪解析延拓的稳定性。

## 一、把实球面数据延拓到半空间

固定 \(k>0,\ d\in S^2\)，总场 \(U=P+s\)，\(P(x)=e^{ikd\cdot x}\)，散射场按 \(s(r\omega)=e^{ikr}A(\omega)/r+O(r^{-2})\) 归一。假定 \(A\) 至少有一个物理实现。用 \(d\mu=dS/(4\pi)\) 和 \(d\nu=d\theta/(2\pi)\) 表示球面和单位圆的概率测度。对每个单位向量 \(n\) 写
\[
 H^+=\{\omega:n\cdot\omega>0\},\qquad
 \rho=\sqrt{1+t^2}\theta+itn,\quad
 \theta\in S^1\subset n^\perp,\quad t\ge0 .
\]
令 \(a=|d-(d\cdot n)n|\)。非零时取 \(b=(d-(d\cdot n)n)/a\)，否则任取单位 \(b\perp n\)。选实 \(\lambda\) 满足 \(1+\lambda a\ne0\)，定义
\[
 m(\zeta)=\frac{1+\lambda b\cdot\zeta}{1+\lambda a},\qquad
 \sigma_n=k^2\int_{H^+}|A|^2d\mu,\qquad
 E_{n,\lambda}(h)=k^2\int_0^\infty\int_{S^1}
 e^{-2kht}|m(\rho)A(\rho)|^2d\nu\,dt .
\]
以下要求 \(E_{n,0}(h)\) 与所用的 \(E=E_{n,\lambda}(h)\) 均有限。若 \(h\) 严格高于任一实现的支撑高度，条件自动成立。

事实上，取实体外法向 \(q=\partial_\nu U\)，总场向体内补零有 \((\Delta+k^2)\widetilde U=q\,\delta_{\partial D}\)。故散射场是密度 \(-q\) 的出射单层势，且
\[
 A(\zeta)=-\frac1{4\pi}\int_{\partial D}e^{-ik\zeta\cdot y}q(y)\,dS_y .
\]
沿 \(\zeta=\theta\cosh z+in\sinh z\) 右端是整函数。纯虚 \(z\) 对应实球面，故 \(A(\rho)\) 由实观测唯一确定。其增长至多为 \(C_D e^{kt\max_{\bar D}n\cdot y}\)。

在 \(n\cdot x>h\) 上定义
\[
 V(x)=2ik\int_{H^+}e^{ik\omega\cdot x}A(\omega)d\mu
 +k\int_0^\infty\int_{S^1}e^{ik\rho\cdot x}A(\rho)d\nu\,dt . \tag{1}
\]
由 \(E_{n,0}(h)<\infty\) 与额外的指数衰减，任意固定阶导数均局部绝对收敛。两项均解 Helmholtz 方程。直接核对常数时，把 \(A\) 换成 \(1\)，在上半空间的正轴 \(x=zn\) 上两项分别给 \((e^{ikz}-1)/z\) 与 \(1/z\)。轴对称解析解按横向半径 \(r\) 展为 \(\sum a_j(z)r^{2j}\)，有 \(4(j+1)^2a_{j+1}=-a_j''-k^2a_j\)。故正轴值决定整个上半空间解，得到 \(e^{ik|x|}/|x|\)。平移后对 \(-q/(4\pi)\) 积分，在高于整张壁的区域可绝对换序，得到 \(V=s\)。由延拓，在 \(n\cdot x>h\) 内从上方可达的外域分量仍有 \(V=s\)。

若 \(\min_{\bar D}n\cdot x>h\)，整个上方外域连通。任意两点间的外域路径可将高度低于某平面的部分提升到该平面，平面选在 \(h\) 以上，同时低于两端和全体障碍物。于是 \(V,s\) 在交集相同并拼为全空间出射解，只能恒零，违反墙上 \(s=-P\)。因此每个实现都满足
\[
                    \min_{\bar D}n\cdot x\le h .
\]

## 二、所有高度共享一份谱

写 \(L=k(\max_{\bar D}n\cdot x-h)_+\)。若 \(0<u<L\)，连通性保证平面 \(n\cdot x=h+u/k\) 穿过实体内部。在该平面的闭截面上最大化 \(e\cdot x\)，其中 \(e\) 是垂直于 \(n,b\) 的单位向量，记一处最大点为 \(x_u\)。它在实体墙上，且 \(b\) 必为切向。若壁法向平行于 \(n\) 则显然，否则平面与墙横交，沿交线取导知 \(e\) 落在两个法向的张成空间中，故壁法向垂直于 \(b\)。

射线 \(x_u+re,\ r>0\) 始终在外域，可沿同一高度到远处再向上，从而属于第一节的可达分量。在 \(x_u\) 足够小的光滑外侧邻域，(1) 和散射场一致。取值与切向导数的极限可得
\[
         \bigl(m(\nabla/(ik))V\bigr)(x_u)=-P(x_u),\qquad |P(x_u)|=1 . \tag{2}
\]
这里没有假设全部上方外域连通，也无需可测地选择 \(x_u\)。

置
\[
 B=\frac{1+\lambda^2/3}{2(1+\lambda a)^2},\qquad
 C=\frac{2(1+|\lambda|)^2}{(1+\lambda a)^2},\qquad
 T(L)=2\int_0^{L/2}\min(B,C/t)\,dt .
\]
若 \(\lambda=0\)，可把 \(C\) 换成 \(1\)。我们证明
\[
                \sqrt L\le 2\sqrt{\sigma_n T(L)}+\sqrt{\pi E}. \tag{3}
\]

对任意有限组读数，传播部分的输入是 \(2ikA\)，平方范数 \(4\sigma_n\)。其采样行的 Gram 核为
\[
 K(v)=\int_{H^+}|m(\omega)|^2e^{i\omega\cdot v}d\mu,\qquad
 v=k(x_u-x_{u'}) .
\]
半球对 \(b\) 的一阶矩为零，二阶矩为 \(1/6\)，故 \(|K|\le B\)。沿 \(v\ne0\) 用 \(s=\omega\cdot v/|v|\) 和方位角 \(\varphi\) 参数化，测度为 \(ds\,d\varphi/(4\pi)\)。固定方位时对应半条大圆，半球条件在 \(s\) 上只截得一个区间，忽略零测端点。令 \(f=b\cdot\omega\)。在这段半圆上 \(f,f^2\) 的全变差各至多 \(2\)，两端绝对值和各至多 \(2\)。这是因为它们是振幅至多 \(1\) 的余弦和其平方限制于长度至多 \(\pi\) 的角区间。换成 \(s\) 后端点导数奇性可积。展开权重得到端点绝对值和加变差至多
\[
 \frac{2+8|\lambda|+4\lambda^2}{(1+\lambda a)^2}
 \le\frac{4(1+|\lambda|)^2}{(1+\lambda a)^2}.
\]
对 \(s\) 分部积分，再乘方位测度总量 \(1/2\)，给 \(|K(v)|\le C/|v|\)。\(\lambda=0\) 直接用端点和 \(2\) 即得较小常数。

倏逝部分的输入取 \(ke^{-kht}m(\rho)A(\rho)\)，平方范数 \(E\)。采样行模长是 \(e^{-ut}\)，故 Gram 元绝对值至多 \(1/(u+u')\)。现取 \(M\) 个高度 \(u_j=j\Delta,\ \Delta=L/(M+1)\)。因 \(|v|\ge |i-j|\Delta\)，传播 Gram 乘 \(\Delta\) 后最大绝对行和至多 \(\Delta B+T(L)\)。单调递减的对角外界在中间行达最大，每侧至多计算 \(\lceil(M-1)/2\rceil\) 项，右端点和由从零起的积分控制。倏逝 Gram 乘 \(\Delta\) 后由 \(1/(i+j)\) 控制。取权 \(j^{-1/2}\)，有
\[
 \sum_{j=1}^M\frac{j^{-1/2}}{i+j}
 \le\int_0^\infty\frac{ds}{(i+s)\sqrt{s}}=\frac{\pi}{\sqrt i}.
\]
加权 Schur 估计给算子范数至多 \(\pi\)。将两部分的输出范数相加，左侧为 \(\sqrt{M\Delta}\)，令 \(M\to\infty\) 即证 (3)。

当 \(L\ge2C/B\) 时 \(T(L)=2C[1+\log(BL/(2C))]\)。因此无论 \(\sigma_n,E\) 有多大，满足 (3) 的最大 \(L\) 都有限。对每个 \(n\) 取所有合法 \(h,\lambda\) 给出的 \(h+L_{\max}/k\) 的下确界，即得所有实现的共同上支撑界。

## 三、尖端的改进与联合读数

由 \(T(L)\le BL\)，若 \(4\sigma_n B<1\)，(3) 给 \(L\le \pi E/(1-2\sqrt{\sigma_nB})^2\)。但只在这个阈值以内，直接在最高点利用 (2) 更好。最高点的所有水平向量都切向，且可从正上方逼近。用 Cauchy–Schwarz 得
\[
       1\le2\sqrt{\sigma_nB}+\sqrt{E/(2L)},\qquad
       L\le \frac{E}{2(1-2\sqrt{\sigma_n B})^2}\quad(L>0). \tag{4}
\]
取 \(\lambda=3a\) 使 \(B\) 最小，阈值为 \(\sigma_n<(1+3a^2)/2\)，横向 \(n\perp d\) 时为 \(2\)。若 \(\lambda=0\) 则阈值为 \(1/2\)。这些阈值只约束显式的单点界，(3) 不需要它们。

以下两项为书面补充。保留测得的模而不作平方平均，还可使用
\[
 1\le2k\int_{H^+}|mA|\,d\mu+
 k\int_0^\infty e^{-(kh+L)t}\int_{S^1}|m(\rho)A(\rho)|\,d\nu\,dt .
\]
或者只用 \(E_0=E_{n,0}(h)\)，在最高点联立 \(V,\partial_bV/(ik)\)。取任意 \(\tau>0\)，输入为 \(kA\) 和 \(\sqrt{\tau}ke^{-kht}A(\rho)\)，总平方范数 \(\sigma_n+\tau E_0\)。两个输出为 \(-P(1,a)\)。Gram 矩阵由 \(b\) 反射对称而对角，传播对角元是 \(2,2/3\)，倏逝对角元是
\[
 \frac{1}{2\tau L},\qquad
 \frac{1}{2\tau}\int_0^\infty (1+t^2)e^{-2Lt}dt
 =\frac1{4\tau L}+\frac1{8\tau L^3}.
\]
两行归一后正交，故每个 \(L>0\) 必满足
\[
 \frac1{2+1/(2\tau L)}
 +\frac{a^2}{2/3+1/(4\tau L)+1/(8\tau L^3)}
 \le \sigma_n+\tau E_0 . \tag{5}
\]
该式不要求 \(E_{n,\lambda}(h)\) 在非零 \(\lambda\) 下有限。

## 四、半波长足以排除任意不同实现

若相反方向 \(n,-n\) 的共同上支撑界之和至多 \(\pi/k\)，所有实现位于同一闭层中。设两实现不同，取两闭体之外的无界分量 \(G\)。交换编号后，\(D_2\) 有开片在 \(\bar D_1\) 外。取 \(\mathbb R^3\setminus(\bar D_1\cup\bar G)\) 中含此片某点的连通分量。它有界且在闭层中，因层外点均可逃至无穷。其边界上，\(U_1\) 或由本身零迹消失，或由 \(G\) 内 Rellich 相等及 \(\partial D_2\) 上的连续零值消失。

由外域连通及入射不衰减，至少一个实相在分量内非零。取正负部分再截去小正高度，得到紧支 \(H^1\) 逼近，故实相属 \(H^1_0\)，无需分量有规则边界。测得 Rayleigh 商为 \(k^2\)。向层内补零后，逐条垂直线的 Dirichlet 不等式已给法向能量不低于 \(k^2\|u\|_2^2\)。有界支撑非零函数横向能量严格为正，矛盾。此论证包含层宽恰等于 \(\pi/k\) 的端点。

## 五、定相反向共轭时，不用复延拓也可界定直径

若某实 \(\alpha\) 使 \(B_0=e^{-i\alpha}A\) 满足
\(\overline{B_0(-\omega)}=-B_0(\omega)\)，令
\(\sigma=k^2\int_{S^2}|A|^2d\mu\)。对每个实现写 \(e^{-i\alpha}q=\eta+i\beta\)，其中 \(\eta,\beta\) 实。实密度的球面变换具有反向共轭对称，故 \(\eta\) 的辐射为零，Rellich 引理令其出射单层势在外域为零。对余下的 \(-iS^+\beta\) 取实部，用正弦核恒等式可得
\[
 \Re(e^{-i\alpha}U)(x)=W(x)=\cos(kd\cdot x-\alpha)
   +\int_{S^2}e^{ik\omega\cdot x}g(\omega)d\mu,\qquad g=ikB_0.
\]
右端是同一整场，在每个实现的整张墙上为零，\(\|g\|^2=\sigma\)。这里并未假设一般远场自动满足这个定相条件。

用 \(L_v=k(\max_{\bar D}v\cdot x-\min_{\bar D}v\cdot x)\) 表示无量纲宽度。对于任意 \(e\perp d\) 的单位向量，从最低到最高按 \(e\) 分层，第二节最大化方法可令 \(d\) 始终切向。每个选点同时满足 \(W=\partial_d W=0\)。写 \(\phi=kd\cdot x-\alpha\)，以 \(\cos\phi,-\sin\phi/k\) 线性组合两式，得到模为一的读数，采样行
\[
     e^{ik\omega\cdot x}(\cos\phi-i\sin\phi\,\omega\cdot d).
\]
括号内模至多一，在每段半条大圆上变差至多二。两行权重共轭乘积的变差至多四，加端点绝对值和至多六。以第二节分部积分得 Gram 元模至多 \(\min(1,4/|v|)\)，实际上 \(3/|v|\) 也可。对轴向 \(d\) 分层则任取墙点，只用 \(W=0\)，Gram 为 \(\mathrm{sinc}(|v|)\)，读数平方的极限积分为长 \(L_d\) 的相位区间上 \(\cos^2\) 的积分，至少 \(L_d/2-1/2\)。同一有限网格估计给
\[
 L_e\le 2\sigma\int_0^{L_e/2}\min(1,4/t)\,dt,\qquad
 L_d/2-1/2\le 2\sigma\int_0^{L_d/2}\min(1,1/t)\,dt.
\]
右端至多为 \(C\sigma(1+\log(1+L_v))\)。利用 \(L/\log(2+L)\) 单调递增，代入足够大的绝对常数倍 \(1+\sigma\log(2+\sigma)\) 即得每条坐标宽度上界，因而
\[
               k\,\operatorname{diam}D\le C'(1+\sigma\log(2+\sigma)).
\]
相对于第六轮的反函数与投影比较，这里以所有高度从同一 \(g\) 取值，直接界定单体直径。

## 六、任意大容量与前向实幅的真实触发族

给定 \(K,M>0,\ 0<\delta<1\) 及任一实单位轴 \(e\)。可构造**同一个**光滑连通声软体 \(D\)，外域连通，\(K\operatorname{cap}(\bar D)>M\) 且 \(K\operatorname{diam}D>M\)，使每个 \(0<k\le K\)、每个实单位入射方向 \(d\) 和每个横向单位向量 \(n\perp e\) 同时满足
\[
 -K\Re A(d)>M,\qquad
 \sigma_n<\delta/100,\qquad
 \frac Kk E_{n,0}\bigl(\delta/(2K)\bigr)<\delta/100 . \tag{6}
\]
容量以半径 \(r\) 的球容量为 \(r\) 归一。每次只给定其中一份 \(k,d\) 的完整复远场，后两个不等式便足以迫使所有实现处于
\(\operatorname{dist}(x,\mathbb R e)<\delta/K\)。事实上，(4) 取 \(\lambda=0\) 得
\[
 \max_{\bar D}n\cdot x\le \frac\delta{2K}
   +\frac{\delta}{200K(1-\sqrt{2\delta/100})^2}<\frac\delta K .
\]
取全部横向 \(n\)，再由第四节即有唯一性。不需在多个入射间比较。

[稀疏球列](../dilute-connected-slab-uniqueness.md)和[稀疏网络](../dilute-connected-network-uniqueness.md)已有大容量唯一性构造，后者还允许所有方向宽度及体积都大。本节的新结论是谱量 (6) 与其对整个频段的一致性。通过单次远场可直接给出薄圆柱，不需预先知道某个参考体的外部实场无零。几何上仍使用细颈球列，未把全向宽度大的网络纳入薄层检验。

### 6.1 分离球列的线性叠加与能量去相关

按 \(x\mapsto Kx\) 缩放，新频率 \(k/K\)，新幅值 \(KA\)，容量和直径各乘 \(K\)。以下设 \(K=1\)，\(h=\delta/2\)。令 \(p=kt\) 以免在低频端损失一致性，
\[
 E_{n,0}(h)/k=\int_0^\infty\!\int_{S^1}e^{-2hp}|A(\xi/k)|^2d\nu\,dp,
 \qquad \xi=\sqrt{k^2+p^2}\theta+ipn . \tag{7}
\]
只在紧性论证里使用 \(k=0\) 的极限，即入射常数一、散射修正调和且衰减。

取 \(N\) 个半径 \(0<r<h/4\) 的球，中心 \(y_j=jR e,\ j=1,\ldots,N\)。在每个单位球面用缩放密度 \(Q_j(\omega)=r q_j(y_j+r\omega)\)。单层势迹方程对角块为 \(S_{kr}\)，核为 \(e^{ikr|\omega-\eta|}/(4\pi|\omega-\eta|)\)，此处积分用未归一面积。静态的 \(S_0:L^2\to H^1\) 是同构，因为内外实心调和延拓及法向跳量给球谐度 \(\ell\) 上乘子 \(1/(2\ell+1)\)。差核
\[
 \frac{ikr}{4\pi}\int_0^1e^{ikrt|\omega-\eta|}\,dt
\]
及其弱切向导数均为 \(O(r)\)，\(0\le k\le1\) 一致。故小 \(r\) 时逆一致有界。原点单球的右端 \(e^{ikr d\cdot\omega}\) 在 \(H^1\) 中离常数一为 \(O(r)\)，故单球密度 \(\|Q-1\|_2\le Cr\)。

非对角核为 \(r e^{ik|z|}/(4\pi|z|)\)，其中 \(z=y_j-y_l+r(\omega-\eta)\)。当 \(R\) 大，其值和一阶切向导均为 \(O(r/R)\)。固定 \(N,r\)，由 Neumann 级数得
\[
 Q_j=e^{ikd\cdot y_j}Q+O_{N,r}(1/R)\quad\text{于 }L^2 .
\]
写 \(A_R\) 为球并的幅值，\(A_r\) 为单球幅值。由 \(n\cdot y_j=0\) 及层势积分，
\[
 \begin{split}
 A_R(\xi/k)&=A_r(\xi/k)\sum_{j=1}^N e^{i(kd-\xi)\cdot y_j}
                     +O_{N,r}(e^{rp}/R),\\
 |A_r(\xi/k)|&\le Cr e^{rp},\qquad
 \Re A_r(d)=-r+O(r^2).
 \end{split}
\]
实球面取 \(\xi=k\omega,p=0\) 也成立。

当 \(R\to\infty\)，两项能量 \(\sigma_n,E_{n,0}(h)/k\) 与相应单球能量的 \(N\) 倍之差，在 \(k,d,n\) 上一致趋零。证明可随意取参数序列，提取 \(k,d,n\) 收敛子列，允许极限 \(k=0\)。以趋于恒等的绕 \(e\) 旋转固定半球和圆的积分域。由迹方程可知 \(Q\) 随 \(k,d\) 连续。对实能量，若 \(k\to0\)，外部的 \(k^2\) 已足够。否则非对角项有相位 \(e^{-ikR(j-l)\omega\cdot e}\)。对 (7) 中固定 \(p>0\)，相应相位为 \(e^{-i\sqrt{k^2+p^2}R(j-l)\theta\cdot e}\)。除去模为一的常相位，二者都乘以 \(L^1\) 收敛的密度。半球和圆上可积密度沿 \(e\) 的投影绝对连续，分别用球面坐标和两段余弦换元即可。Riemann–Lebesgue 引理令非对角项消失，(7) 再用 \(C_{N,r}e^{-2(h-r)p}\) 控制积分和误差。子列论证给一致性。单球两项能量至多 \(C_h r^2\)，前向则每项相位完全相同。

取 \(N=\lceil4(M+1)/r\rceil\)，先选 \(r\) 小使 \(C_h Nr^2<\delta/400\) 且 \(-\Re A_r(d)>3r/4\)。再取 \(R\) 大，令球并的能量均小于 \(\delta/200\)、前向 \(-\Re A_R(d)>2M+1\)，直径大于 \(M\)。等权混合各球面均匀概率，牛顿能量至多 \(1/(Nr)+1/(R-2r)\)。取大 \(R\) 后，最小概率能量的倒数即容量亦大于 \(M\)。

### 6.2 连成一体并保持整个带宽的复谱控制

令 \(K_0\) 为闭球并加中心连线段。以光滑连通实体 \(D_\varepsilon\) 包含开球并并趋于 \(K_0\)，外域连通。例如在相邻球心之间，横截圆半径平方取 \(\varepsilon^2\) 与相邻两球的平方半径轮廓 \(r^2-(s-jR)^2\) 的光滑最大值。用非负偶概率核在尺度 \(\varepsilon^2/4\) 平滑 \(\max(x,y)=(x+y+|x-y|)/2\) 中的绝对值，可使结果不小于最大值且在间距足够大时完全一致。球心邻域及两外端沿用原球面。

固定 \(N,r,R\)。若 \(\varepsilon\to0,\ k\to k_*\in[0,1],\ d\to d_*\)，声软总场补零后在 \(K_0\) 外的紧集光滑收敛到球并的极限总场。为说明细颈处不需要一致正则估计，选 \(L_0\) 使全部实体位于 \(B_{L_0-4}\)。若 \(L^2(B_{L_0})\) 范数无界，取发散子列并按其范数归一，使入射趋零。对归一序列或原有界序列，内点估计控制半径 \(L_0-2\) 球面 Cauchy 数据。散射部分的外部 Green 表示在 \(L_0-1\le|x|\le L_0+1\) 上一致有界，因核及其源点一阶导数在这组分离紧集上连续至 \(k=0\)。用截断平方乘共轭场测试方程，截断在 \(B_{L_0}\) 为一、支于 \(B_{L_0+1}\)，内壁零迹消去边界项，得到 \(H^1(B_{L_0})\) 一致界。

取弱 \(H^1\)、强 \(L^2\) 极限，场在球内为零，故有球面零迹，在 \(K_0\) 外解方程。在球外测试时将光滑紧支函数乘绕轴的对数截断，横向半径小于 \(\tau^2\) 取零，大于 \(\tau\) 取一，中间对数插值，则有界集上截断梯度平方积分为 \(O(1/|\log\tau|)\)。由此可跨过线段传递方程。内点估计给球面附近的光滑收敛，外部 Green 表示传递辐射条件，若 \(k_*=0\) 则传递衰减。由球并连通外域的 Dirichlet 唯一性，归一极限必为零，与单位 \(L^2\) 范数矛盾。原有界序列的极限则正是所需物理解。这里用于外部表示的球面始终指远离 \(K_0\) 的辅助大球面。

大球面上的表示不足以控制 (7) 的复增长。另取光滑紧支 \(\chi\)，在 \(K_0\) 邻域等于一，支撑在轴线半径 \(h/2\) 以内。由于 \(r<h/4\)，可使其对所有横向 \(n\) 同时满足 \(|n\cdot x|<h/2\)。对 \((1-\chi)s_\varepsilon\) 作用 \(-\Delta-k^2\) 得源
\[
 f_\varepsilon=(\Delta\chi)s_\varepsilon+2\nabla\chi\cdot\nabla s_\varepsilon .
\]
支撑是远离 \(K_0\) 的固定紧集的子集。球并也可用同一截断。沿上述收敛子列，两者在相同变化参数下的源差为 \(o(1)\) 于 \(L^1\)，因球并解由块方程连续依赖参数。远场为源傅里叶积分除以 \(4\pi\)，故在 \(\xi/k\) 的差至多 \(o(1)e^{hp/2}\)，实球面取 \(p=0\)。代回 (7) 可得整个频段两项能量及前向值一致收敛。由严格裕量，一次选定足够细的颈即可保持 (6)。容量与直径由包含关系保留。

## 七、与凸散射支撑的关系及证据边界

以下是与[测得的最小凸载体](../measured-inner-pocket-penetration.md#intersecting-the-measured-balls)合用的书面推论。设 \(K_A\) 为该文中的凸散射支撑，则
\[
             \inf\{h:E_{n,0}(h)<\infty\}=\max_{x\in K_A} n\cdot x .
\]
确实，每个满足条件的半空间都有 (1) 的延拓。两个这样的半空间若相交，交集为凸开集且有通向无穷的路径。各延拓与真实散射场在半空间内足够远处一致，因障碍物有界，可在该处绕过包围球到高处。因此各延拓相容，可拼到所有对应闭下半空间交集 \(J\) 的外部。\(J\) 有界，因为对每个方向足够高的平面必合法。若 \(J\) 空即得全空间出射解矛盾。故 \(K_A\subset J\)。反向，若 \(h>\max_{K_A} n\cdot x\)，在 \(K_A\) 任意小邻域截断外延场得到紧源，使源的最大高度严格小于 \(h\)，由指数界即得 \(E_{n,0}(h)<\infty\)。临界点本身的收敛性未作断言。

- (1) 至 (3)、第四、五节经 [Danus 事实 6d039c0dad43e2ef](../../experiments/danus/signed-runs/round28-pair/6d039c0dad43e2ef.md) 和 [核验 bd08e32490d280a3](../../experiments/danus/signed-runs/round28-pair/verification.json) 接受。
- 第六节和 (4) 的 \(\lambda=0\) 版本已获 [Danus 事实 daae4347ed83a834](../../experiments/danus/signed-runs/round28-dilute/daae4347ed83a834.md) 和 [核验 d5abf6d7e2dbeab8](../../experiments/danus/signed-runs/round28-dilute/verification.json)。第一次[文字核验](../../experiments/danus/signed-runs/round28-dilute/gateway-error/verification.json)为 correct，但[提交回执](../../experiments/danus/signed-runs/round28-dilute/gateway-error/receipt.json)显示网关 HTTP 500，以上入图编号来自重试。
- 第三节一般 \(\lambda\) 的 (4)、绝对值积分、(5) 及第七节凸支撑关系为本文推论。
- 此处的 Danus 审核为独立自然语言数学审稿。未据此声称连续积分、谱估计和声散射紧性论证已经通过 Lean 内核。
- 一般数据未必满足窄层条件，定相条件也不能从任意单波匹配推出。结果没有排除所有严格嵌套双壁，更未给出一般唯一性定理或反例。
