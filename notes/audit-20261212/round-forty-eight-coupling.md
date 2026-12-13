# 第四十八轮　稀疏突出部与两实相的约束

[上一轮双指数代价](round-forty-seven-coupling-cost.md) · [出口与切除估计](round-forty-seven-coupling.md) · [上一轮谱检验](round-forty-seven-spectral.md)

## 1　两条结论

任意给定 \(k>0\)，长度乘以 \(k\) 后波数为一。\(D,O\) 是三维非空有界连通光滑域，各自外域连通。在**同一束** \(p=e^{id\cdot x}\)、实单位向量 \(d\) 下，假定两体总场满足零 Dirichlet 迹、散射修正 Sommerfeld 出射，且完整复远场相等。\(G\) 表示公共外域的无界分支，\(K=\mathbb R^3\setminus\overline G\)。总场 \(U_i\) 各自在自身体内补零，\(V_i=\mathbf1_KU_i\)。只在 \(G\) 上由 Rellich 引理与唯一延拓先识别两场。

- **几何排除。** 比较体在宽 \(w\le\pi\) 的任意平板内。只约束参考体伸出板外的壁片，逐格牛顿容量上限为 \(\eta\)。当 \(\eta\) 足够小、\(w\le\pi-C\eta^3\) 时，必有 \(D=O\)。若板面附近另有一个带对数权的三次容量和小，则可直接取 \(w=\pi\)。本结论允许横交、任意入射方向和任意隐藏场放大，板内的参考壁不受稀疏条件限制。
- **增长排除。** 对上一轮稀疏曲管的一个斜入射区间，在补充的路径宽度条件下，任意不同匹配体的隐藏场连最弱实分量也必须双指数放大。截断外域必须在相应小窗口内有至少两个计重特征值。孤立的单个简单近共振已不够。多重陷获和一般位置的比较体仍可能超出这些检验。

## 2　只检查板外突出部

[事实 bd7804dae5fac452](../../experiments/danus/signed-runs/round48-coupling-slab/bd7804dae5fac452.md) · [核验 364781062bcdf329](../../experiments/danus/signed-runs/round48-coupling-slab/verification.json) · [回执](../../experiments/danus/signed-runs/round48-coupling-slab/receipt.json)

采用任意正交坐标 \(x=(x',z)\)。取 \(O\subset S=\{0\le z\le w\}\)。在板两侧分别取向外距离坐标 \(t>0\)，记
\[
 P_\pm=\overline{\partial D\cap\{\text{该侧开半空间}\}},\quad
 A_j=j+[0,1]^2,\qquad C_{jm}=A_j\times[m,m+1],\quad j\in\mathbb Z^2,\ m\ge0\text{ 整数}.
\]
全篇容量采用核 \(1/r\)。假设 \(\operatorname{cap}(P_\pm\cap C_{jm})\le\eta\le\eta_0\)。令
\[
 \delta_j=\sum_{\pm}\operatorname{cap}\left(P_\pm\cap
   ((j+[-6,7]^2)\times[0,7])\right).
\]
有绝对常数 \(C,\eta_0,c_0>0\)，满足以下任一条件即推出 \(D=O\)。
\[
 \begin{aligned}
 &w\le\pi-C\eta^3,\qquad\text{或}\\
 &w\le\pi,\qquad \sum_j\delta_j^3\log(2+|j-j_0|)\le c_0
                   \quad\text{对某个 }j_0\in\mathbb Z^2 .
 \end{aligned}                                                    \tag{1}
\]
用开半空间截壁再取闭包，不把与板面相切但完全留在板内的壁片自动算入。平板允许无限延伸。若 \(w<\pi/2\)，加宽到 \(\pi/2\) 后新格由有界多个旧格覆盖，第一种情形足用，以下取 \(\pi/2\le w\le\pi\)。

### 2.1　局部控制体积和开口面积

在每一侧令
\[
 b_{jm}=\operatorname{cap}\left(P_\pm\cap
    ((j+[-6,7]^2)\times[\max(0,m-6),m+7])\right)\le C_1\eta .
\]
以下两个估计分别用于外部体积及板端截面。
\[
 |K\cap C_{jm}|\le C_2 b_{jm}^3,\qquad
 |E_j|\le C_2 b_{j0}^2,\quad E_j=\{x'\in A_j:(x',0)\in K\}\quad(t\text{ 坐标}).       \tag{2}
\]
沿用[出口论证第一步](../../experiments/danus/signed-runs/round47-coupling-roll/7049317b83170618.md)的局部形式。对外侧单位格中 \(x\in K,\ t>0\)，取外法向 \(n\) 和中心 \(y=x+2n\)。单位球 \(B_1(y)\) 及向外平移的球都避开 \(O\)。每个闭球切到的 \(\partial D\) 容量至多 \(C\eta\)。由[大连通分支引理](../../experiments/danus/signed-runs/round46-coupling-star/49b7c32f6fc8f5ab.md)，去掉这片壁后有体积超过球体积 \(95\%\) 的连通分支。相邻球的这些分支必交，沿球心路径推到远区，它们都属于 \(G\)。

从 \(x\) 连到上述起始球中属于 \(G\) 的点，线段必碰 \(\partial D\)，且线段始终在板外扩大格中。用同一个非负光滑截函数 \(h\)，在该壁片附近为一，\(\|\nabla h\|_2^2\le C b_{jm}\) 加任意小误差。沿线段积分再平均，得到
\[
 1\le h(x)+C\int_{\mathbb R^3}\frac{|\nabla h(u)|}{|u-x|^2}\,du=:g(x).
\]
线段长不超过三，取以 \(x\) 为心的极坐标即可得到常系数。\(g\) 连续，故在 \(m=0\) 时估计还延及 \(K\) 内的板端点。因卷积核的 Fourier 乘子为常数乘 \(|\xi|^{-1}\)，
\[
 \|g\|_6+\|\nabla g\|_2\le C\|\nabla h\|_2,\qquad
 \int_{\mathbb R^2}|g(x',0)|^4dx'\le 4\|g\|_6^3\|\partial_tg\|_2 .
\]
后式沿法向积分四次幂得到。令误差趋零即证 (2)。

### 2.2　为何宽度损失是三次

对任意实 \(f\in H^1_0(K)\) 在全空间补零。记 \(T=\int_{\mathbb R^3\setminus S}|\nabla f|^2\)。由 (2)、Hölder 和单位格 Sobolev 不等式吸收小量，每个外部单位格上有
\[
 \int_{C_{jm}} |f|^2\le C b_{jm}^2\int_{C_{jm}}|\nabla f|^2 .
\]
沿 \(t\in[0,1]\) 的一维迹估计给相邻板面的迹 \(l\) 以
\[
 \int_{A_j}|l|^2\le C b_{j0}\int_{C_{j0}}|\nabla f|^2 .                         \tag{3}
\]
由 \(C_c^\infty(K)\) 逼近，迹在 \(A_j\setminus E_j\) 上几乎处处为零，不要求 \(K\) 边界光滑。

在板内令 \(\mu=\pi^2/w^2,\ \phi(z)=\sqrt{2/w}\sin(\pi z/w)\)，逐条竖线写 \(f=a(x')\phi+r\)，其中 \(r\perp\phi\)。设两端迹为 \(l_0,l_w\)。对几乎每个 \(x'\)，
\[
 \int_0^w(|f_z|^2-\mu |f|^2)\,dz
 \ge c\|r\|_2^2-C\left(|l_0|^2+|l_w|^2+|a|(|l_0|+|l_w|)\right).
\]
交叉项恰是 \(2a[\phi' r]_0^w\)。从 \(r\) 减去两端的仿射插值 \(h_0\)，导数能量可加。\((r-h_0)\) 的正弦级数给出
\[
 \|(r-h_0)'\|_2^2\ge4\mu\|r-h_0\|_2^2-3\mu|\langle h_0,\phi\rangle|^2 .
\]
用 \(\|h_0\|_2^2\le C(|l_0|^2+|l_w|^2)\) 即可。水平梯度能量至少为 \(\|\nabla a\|_2^2\)。

由 (3) 和 Young 不等式，交叉项总损失至多 \(T/4+C\sum_{\pm,j} b_{j0}\int_{E_j}|a|^2\)。记 \(a_j\) 为 \(a\) 在 \(A_j\) 的平均，格内 Poincaré 不等式吸收波动部分，均值部分乘 (2) 的开口面积。迹的平方总成本至多 \(C\eta T\)，外部质量至多 \(C\eta^2T\)。合并得
\[
 \boxed{\ \int_{\mathbb R^3}(|\nabla f|^2-|f|^2)
  \ge (\mu-1)\|f\|_2^2+c\big(T+\|\nabla a\|_2^2+\|r\|_{L^2(S)}^2\big)
   -C'\sum_j\delta_j^3 |a_j|^2 .\ }                                         \tag{4}
\]
一个容量因子来自法向迹，两个来自开口面积。只用 \(\sup\delta_j\le C_1'\eta\) 和 Jensen，不利项不超过 \(C''\eta^3\|f\|_2^2\)。故 (1) 第一条件使非零 \(f\) 的左端严格为正。若 \(\eta=0,\ w=\pi\)，等号迫使 \(T=0,\ r=0,\ a\) 为平方可积常数，也只能是零函数。

### 2.3　临界宽度还可用掉一个实自由度

只加一个实条件 \(a_{j_0}=0\)。二维 Fourier 变换的 Cauchy 不等式给出
\[
 |a_j-a_{j_0}|^2\le C\log(2+|j-j_0|)\|\nabla a\|_2^2 .
\]
确实，积分系数由 \(|\widehat{\mathbf1}_{A_0}(\xi)|^2|e^{i\xi\cdot(j-j_0)}-1|^2/|\xi|^2\) 在平面的积分控制。高频用 Plancherel，低频用 \(\min(2,|\xi||j-j_0|)\) 控制指数差后作极坐标积分。条件 (1) 第二式于是将 (4) 右端不利项吸收。在这个余维至多一的实子空间上左端严格为正。

若两体不同，由光滑域的正则开性，至少有一体 \(i\) 使 \(K\setminus\overline i\) 含非空开集。\(U_i\) 从 \(G\) 到边界连续取零，在自己的壁上也为零。因此 \(V_i\) 的实虚部都在 \(H^1_0(K\setminus\overline i)\) 中，可将正负部分在正水平截断再取极限。以任意实组合自身测试 Helmholtz 方程，(4) 左端均为零。任何实线性关系都会从开集延拓到该体整个连通外域，与远处独立的正弦、余弦入射主项矛盾。这两个实分量的张成空间里必有非零元满足 \(a_{j_0}=0\)。这便是临界情形用到同一束平面波的地方。

### 2.4　两项反向检验（以下未单独送审）

**两体都可伸出。** 在 (1) 中把 \(P_\pm\) 改为 \(\partial D\cup\partial O\) 严格伸入该侧开半空间的部分再闭包，便可删去 \(O\subset S\)。在 2.1 中对并壁取球内大分支，相邻分支相交且远端在 \(G\)，沿线段必碰并壁。其余论证不变。此版本仍要求共同板外的并壁稀疏。

**仅用 \(K\) 的谱无法一概删掉三次损失。** 考虑几何试验域，大平板上界 \(w=\pi\)，下界是向下凸出的光滑图。每个水平单位格中心 \(x_j\) 的凸起形如 \(z=-\rho b((x'-x_j)/\rho)\)，其中 \(b\) 是在半径 \(1/4\) 内紧支、在更小圆盘大于一的非负光滑函数。半径 \(\rho\ll1\) 给出逐格外壁容量 \(O(\rho)\)。把板内 \(\sin z\) 向板外补零，再在每个凸起处加 \(c\rho\,\psi((x'-x_j)/\rho,z/\rho)\)，\(\psi\ge0\) 光滑紧支于小圆盘和 \(|z/\rho|<1/2\) 的缩放坐标中，面上积分为正。每处对能量减质量的交叉项为 \(-2c\rho^3\int\psi(y',0)\,dy'\)，平方成本至多 \(C c^2\rho^3\)。取 \(c>0\) 充分小。以尺度 \(R\) 的水平截函数乘主模，在其恒一的内方块中布置修改，主模的水平成本为 \(O(1)\)，负贡献至少 \(c'R^2\rho^3\)。取 \(R\gg\rho^{-3/2}\)，在足够大的板中分置任意多个不交试验方块即可。远离试验区把板端平滑封闭，既不碰试验函数也不额外伸出。将宽改为 \(\pi-o(\rho^3)\) 和首正弦模时新增的 \(o(\rho^3)R^2\) 仍可吸收。这说明普遍的 Dirichlet 谱比较在此量级会失去正性。该例没有实现两体同远场。

## 3　隐藏场最弱实分量也须双指数放大

[事实 65f039f52d9a9046](../../experiments/danus/signed-runs/round48-coupling/65f039f52d9a9046.md) · [核验 7c8e649b598169fc](../../experiments/danus/signed-runs/round48-coupling/verification.json) · [回执](../../experiments/danus/signed-runs/round48-coupling/receipt.json)

此节不要求比较体 \(O\) 落在平板内。回到[上一轮曲管](round-forty-seven-coupling-cost.md)。固定长一的单位速双 Lipschitz 嵌入曲线 \(\gamma\)，取区间或圆周参数，圆周取短弧距。有限分段为直线或曲率有正下界的 \(C^3\) 弧，允许折角。令 \(\Gamma_L(s)=L\gamma(s/L)\)，\(L\ge1\)。要求
\[
 d_H(\bar D,\operatorname{im}\Gamma_L)\le B,\qquad
 \operatorname{cap}(\partial D\cap H)\le\eta\quad\text{对每个闭单位格 }H .
\]
固定光滑段内部的正长度闭参数区间 \(I\)，取 \(\kappa,\epsilon>0\)。假定在 \(I\) 上
\[
 b(u)=d\cdot\gamma'(u),\qquad \kappa\le|b(u)|\le1-\kappa,\qquad
 B_0\sqrt{1-b(u)^2}\le 2\pi/3-\epsilon .
\]
最后一个条件所用 \(0\le B_0\le B\) 指 \(\bar D\) 中存在与整条 \(\Gamma_L\) 的像 Hausdorff 距离至多 \(B_0\) 的路径连通子集。可取 \(\bar D\) 自身和 \(B_0=B\)，若曲线在 \(\bar D\) 中则可取 \(B_0=0\)。

若 \(D\ne O\) 同测，则有仅依赖 \(B,\gamma,I,\kappa,\epsilon\) 的 \(c,\tau,\eta_0>0\)。当 \(0<\eta\le\eta_0\)，置 \(E=e^{c/\eta}\)。在 \(LI\) 中至少 \(\tau L\) 长度的参数 \(s\) 上，
\[
 \inf_{\theta\in\mathbb R}\|\Re(e^{i\theta}V_O)\|_{L^2(B_{4E}(\Gamma_L(s)))}
 \ge e^{cE}.                                                        \tag{5}
\]
相位可逐中心单独选取。该不等式升级了上一轮对复模长的下界。

### 3.1　只假定一个实分量很小

反设不存在这样的常数，取 \(c=1/j,\ \eta\le j^{-3}\) 的失败序列。记 \(Q=\partial_{\nu_D}U_D\,dS\)，\(F=e^{i|\cdot|}/(4\pi|\cdot|)*Q\)，从而 \(U_D=p-F\)。采用[前轮估计](../../experiments/danus/signed-runs/round47-coupling-cost/2af67e51e1910738.md)证明第一至四步的中心选择，\(\eta\log(2+L)\ge c_*>0\)，\(L/E^m\to\infty\) 对任意固定 \(m\) 成立。固定格截荷 \(Q_i\)，格心 \(a_i\)，负范数 \(b_i=\|Q_i\|_{H^{-1}}\)。在 \(LI\) 中部长度至少 \(2\tau L\) 的中心上有
\[
 \sum_{|a_i-\Gamma_L(s)|\le R} b_i^2\le C\eta R\quad(R\ge1),\qquad
 |\langle Q_i,f\rangle|\le C\sqrt\eta\, b_i\|f\|_{C^1(\text{格盒})}.
\]
选其中一个失败中心和失败相位 \(\theta\)。将中心平移至原点，轴向 \(e=\Gamma_L'(s)\)，写 \(x=(X,t)\)。前轮的体积估计在用到隐藏场上界之前已经给出
\[
 \sup_{|x|\le10E}|K\cap B_1(x)|=o(1).
\]
还须用[局部曲管证明](../../experiments/danus/signed-runs/round47-arc/d75b81280486a08b.md)式 (4) 在调用壁片埋入假设前得到的绝对估计 \(\sup |V_D|=o(1)\)，范围为每个固定盒。这里保留绝对估计很重要，若近轴远源系数很大，相对估计不足以处理另一实相。

对 \(w_i=\Re(e^{i\theta}V_i)\)，\(Q_\theta=\Re(e^{i\theta}Q)\)，由[两壁 Kato 论证](../../experiments/danus/signed-runs/round46-coupling-price/99d900c19a6aa052.md)第一步，
\[
 (\Delta+1)|w_i|\ge0,\qquad
 (\Delta+1)(|w_D|+|w_O|)\ge |Q_\theta|.
\]
在 \(K\) 中直接用参考壁源，在 \(\partial G\cap\partial D\) 上用 \(V_D-V_O=U_D-U_O\)，比较体壁荷在此不给质量，因为[平行法向接触](../../experiments/danus/signed-runs/round15-patch/2bc0f7aeb864fa20.md)已被排除，而横交集面积为零。对实部的正负部分分别作正水平凸截断，允许不规则接缝。

四维次均值应用于 \(e^{x_4}|w_O|\)，结合体积估计，在 \(R\le6E\) 上有
\(\sup_{B_R}|w_O|\le \frac12\sup_{B_{R+1}}|w_O|\)。又 \(B_{3E}\) 上的上确界由 \(B_{4E}\) 内 \(L^2\) 范数控制。失败假设给后者 \(<e^{E/j}\)，故 \(\sup_{B_E}|w_O|=o(1)\)。以上述第二个分布不等式测试乘非负固定截函数的光滑化 Newton 核，核的 Laplacian 项非正，余项由局部可积的 \(1/r,1/r^2\) 控制。Fatou 引理给 \(|Q_\theta|\) 在固定盒上的局部 Newton 势一致 \(o(1)\)。

### 3.2　实相的正弦核与相位折返

\(\Re(e^{i\theta}F)\) 的局部奇核 \(\cos r/(4\pi r)\) 配 \(Q_\theta\)，故趋零。另一实相的荷虽未由隐藏场控制，却只与光滑核 \(-\sin r/(4\pi r)\) 配对，固定盒成本由格检验直接给 \(O(\eta)\)。对远格使用[前轮局部曲管证明](../../experiments/danus/signed-runs/round47-arc/d75b81280486a08b.md)式 (5) 的轴向常微分方程，横向变动及轴上 \((\partial_t^2+1)\) 余项均为 \(o(1)\)。所以每个固定盒上
\[
 \Re(e^{i\theta}F)=A\cos t+B_1\sin t+o(1).
\]
在原点与 \(t=\pi/2,\ X=0\) 读数即可统一各固定盒的系数。

在 \(\bar D\) 上 \(F=p\)。从上述连通子集里靠近原点的位置走到远处，首次到达固定大高度 \(\pm J\) 前始终满足 \(|X|\le B_0+o(1)\)，因为固定盒内近邻曲线相对切线的偏移为 \(O_J(1/L)\)，远段由双 Lipschitz 性隔离。对同一路径、整数 \(J\) 的出侧符号作对角取列，某侧在无穷多个 \(J\) 上出现，必要时反向取轴。于是每个固定的 \(t\ge B+2\) 都在一个固定盒内被走到。两个相隔 \(\pi/2\) 的读数限制系数。取子列令 \(A,B_1,b=d\cdot e\) 与含平移相位的 \(\theta\) 收敛，记极限相位 \(\theta_0\)。极限正弦曲线在半轴上模不超过一。沿走到高度 \(J\) 的路径，未取模的入射相位两端差至少 \(\kappa(J-B-1)-2(B+1)\)，故取 \(J\) 大时其余弦必取一。极限正弦曲线遂为 \(\cos(t+\alpha)\)。

在 \(t_n=n\pi-\alpha\) 这些极值点取足够大整数 \(n\)，入射余弦趋于 \((-1)^n\)，从而
\[
 \operatorname{dist}\left(n\pi(1-b)+b\alpha-\theta_0,2\pi\mathbb Z\right)
 \le 2\pi/3-\epsilon .
\]
圆周转角 \(\pi(1-b)\) 既非零也非半周。轨道稠密或等距分成 \(m\ge3\) 点，任意尾部都至少需要长度 \(4\pi/3\) 的弧才能覆盖，矛盾。此处没有把余弦相等擅自提升为复相位相等。

**反向检验，未单独送审。** 边界常数 \(2\pi/3\) 不能仅靠上述实相路径论证去掉。取 \(b=1/3\)，令 \(\varphi(0)=0\) 并在连续长度为 \(\pi\) 的区间上依次以 \(+1,+1,-1\) 为斜率循环。则 \(\cos\varphi(t)=\cos t\)，且 \(0\le\varphi(t)-t/3\le4\pi/3\)。取横向位移 \(X_1=(\varphi(t)-t/3-2\pi/3)/\sqrt{1-b^2}\)，再补常相位 \(2\pi/3\)，即在容许闭宽度上折返。折角可一致平滑逼近。这个模型只检验路径信息，没有构造真实两壁方程的解。

### 3.3　截断谱必须双重靠近

将 (5) 平方沿参数积分。每个空间点被覆盖的参数长度至多 \(C E\)，故任一实单位组合全局范数至少 \(c_1\sqrt{L/E}\,e^{cE}\)。以曲线起点为原点，格检验和 \(\sum_i b_i^2\le C\eta L\) 说明 \(|x|\ge3L\) 时 \(|F|+|\nabla F|\le C\eta\)。因 \(|F|=1\) 于 \(\partial K\)，两体和 \(K\) 均在此半径内，外部 \(U_O,\nabla U_O\) 一致有界。

取任意包含 \(\overline B_{8L}\) 的光滑有界开集 \(H\)。用实截函数 \(\chi\)，在 \(B_{4L}\) 取一，在 \(B_{7L}\) 外取零，一二阶导数分别 \(O(L^{-1}),O(L^{-2})\)。在 \(H\setminus\bar O\) 的 Dirichlet 算子上，每个 \(v_\theta=\chi\Re(e^{i\theta}U_O)\) 都满足
\[
 \frac{\|(-\Delta-1)v_\theta\|_2}{\|v_\theta\|_2}
 \le C\sqrt E\,e^{-cE}<e^{-c'E}
\]
其中分子由过渡环上的交换子给出 \(O(\sqrt L)\)。相应实二平面投影到 \([1-e^{-c'E},1+e^{-c'E}]\) 的谱子空间必为单射，故至少有两个计重特征值。这是对每个这样的截断域的必要条件，不保证截断谱和实际散射共振极点一一对应。

## 4　核验边界

两份正文均有原生 Danus 独立文字核验和网关接受记录。第 2 节用到的几何输入为 [49b7c32f6fc8f5ab](../../experiments/danus/signed-runs/round46-coupling-star/49b7c32f6fc8f5ab.md) 与 [7049317b83170618](../../experiments/danus/signed-runs/round47-coupling-roll/7049317b83170618.md)。第 3 节的五项前驱和送审原文见[提案](../../experiments/danus/signed-runs/round48-coupling/proposal.json)。2.4 节及 3.2 节折返示例是额外的书面推导。本文不声称 PDE 证明已通过 Lean 内核核验，也没有排除超出上述几何和谱条件的一般匹配。
