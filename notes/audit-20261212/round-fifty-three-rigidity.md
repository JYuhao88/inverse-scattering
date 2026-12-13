# 第五十三轮 · 一个横向支撑片排除高频匹配

[第 52 轮实相与双重谱窗](round-fifty-two-rigidity.md) · [第 51 轮指数权](round-fifty-one-rigidity.md) · [第 47 轮的局部射线试验](round-forty-seven-rigidity.md)

## 1　定理

固定任意非空有界连通光滑域 \(D\subset\mathbb R^3\)，外域连通。不同的比较体 \(O\) 也逐个满足这些条件。取固定 \(R>1\)，使全体闭包都在 \(B_R\)，并且 \(R\) 足够大，可在其外使用[参考场大球估计](../../experiments/danus/signed-runs/round50-coupling/12d29493436ebd7c.md)。记 \(C_E=\operatorname{conv}\bar E\)，\(h_E(n)=\max_{\bar E} n\cdot x\)。每一次实验只有真正的一束 \(p=e^{ikd\cdot x}\)，\(d\in S^2\) 为实单位向量。总场 \(U_E=p+w_E\) 零 Dirichlet，\(w_E\) Sommerfeld 出射，\(q_E=\partial_{\nu_E}U_E\) 取实体外法向。匹配指所有观察方向的复散射远场相同。

设 \(k\to\infty,\ d\to d_0\)。只在比较体上要求下列两个条件。

1. 有一个单位向量 \(e\perp d_0\)，在它的固定球面邻域里 \(h_O\) 光滑收敛至 \(h\)，且 \(\nabla_{S^2}^2 h+hI\) 正定。
2. 对某固定 \(b>0\)，有某个固定幂次的上界
\[
       \|U_O\|_{L^2(\{x\in B_{100R}\setminus C_O:e\cdot x>h_O(e)-b\})}
             \le C k^M .                                                    \tag{1}
\]

则匹配序列必须对每个包住 \(\bar D\) 并留有余量的固定球 \(B\) 满足
\[
 \liminf_{k\to\infty}\frac1k\log
 \min_{|a|=1}\min\left\{\|\Re(aU_D)\|_{L^2(B\setminus\bar D)},
             \|\Re(aq_D)\|_{L^2(\partial D)}\right\}>0.                       \tag{2}
\]

对参考体不要求有任何一个横向严格支撑、解析性、非陷获或初始场界。比较体允许非凸、非凸入射影、背面任意退化、隐蔽部位强陷获。(1) 只在凸包外的一顶帽上。若比较体弱星形则 (1) 自动成立。此版没有要求比较体族整体光滑紧，但仍有统一包围球及一块方向局部的光滑收敛条件。与第 52 轮光滑紧凸族允许每条横向法向都有退化支撑的结论互补。

**直接排除。** 若参考体也弱星形，(2) 自相矛盾。更一般地，只要在一份允许随实验选择的实相上有次指数控制，就得同样排除。由[第 52 轮第 6 节](round-fifty-two-rigidity.md#6两种不同的谱结论)的两种投影，任意强陷获下若足够大的固定人工截断在所需的指数窄窗内只有一个态，也排除匹配。真实出射极点版本仍需该节附加的解算器输入。本文没有排除两独立态同时指数放大的情形。

弱星形的场界可直接验证。若全壁 \((x-z)\cdot\nu_E\ge0\)，\(z\in\bar E\)，把向量场
\[
 2\Re\!\left(\overline{(x-z)\cdot\nabla U_E+U_E}\ \nabla U_E\right)
                +(k^2|U_E|^2-|\nabla U_E|^2)(x-z)
\]
的散度积到足够远的固定球。散度为 \(|\nabla U_E|^2+k^2|U_E|^2\)，在壁上出流为 \(-(x-z)\cdot\nu_E|q_E|^2\le0\)，外球用共同远场与大球估计即得 \(O(k^2)\)。这一项不需对变化体建立独立解算器估计。

## 2　只用两顶帽的读数

反设 (2) 失败，取子列与 \(a\) 使 \(v_D=\Re(aU_D)\) 或其法导至多 \(e^{o(k)}\)。固定壁局部 \(H^2\) 及迹定理使前者也推出后者。以下不对 \(\Im(aU_D)\) 作估计。

**任意支撑面都有帽能量。** [第 51 轮权乘子](../../experiments/danus/signed-runs/round51-rigid-weight/567058a88a865cfc.md)用高度
\[
        t(X)=e\cdot(X-y)+\tfrac{\eta}{2}|X-y|^2
\]
对 \(v_D\) 测试，\(y\) 是任一 \(e\) 支撑点。所有此类支撑点的实体法向皆为 \(e\)。故 \(\{e\cdot\nu_D\le 1/2\}\) 的最高点与支撑面有严格间隔。取小 \(\eta\)，则 \(\nabla t\cdot\nu_D<0\) 仅在某个严格负的固定高度以下。权函数可在固定负高度完成过渡，得某 \(b_D>0\)，在 \(B_{100R}\) 内的外域且 \(e\cdot X>h_D(e)-b_D\) 有
\(\|v_D\|_2+\|\nabla v_D/k\|_2\le C\)。无需支撑唯一或曲率正。

远处共同散射波有支于 \(B_{2R}\) 的多项式质量体源表示。只需给 \(w_D\) 乘上在 \(B_R\) 为零、\(B_{2R}\) 外为一的截断，再取负 Helmholtz 算子，用大球估计控制过渡区。此处无需知道整壁 \(q_D\)。

令 \(T=20R\)，在 \(Y+T\gamma\) 附近用小板读出
\[
              I(\gamma,\psi)=\int w_D(X)\psi(X)e^{-ik\gamma\cdot X}\,dX,
\]
\(Y\in B_R,\ \gamma\) 为实单位方向。允许沿轴改变板位置不超过 \(3R\)。以下每次先选极限空间中足够小但固定的角度，再令 \(k\) 增大。测试管在 \(D\) 上须位于上述帽内的实体外，在 \(O\) 上须位于 (1) 的帽内且在凸包外。

### 2.1　从平行管到远处反射板

管的两种情形为沿 \(-\gamma\) 反追整段直到负端板而避开实体，或横截地命中一张光滑图，\(\gamma\cdot\nu>0\)。比较体命中处须为凸包与真壁共有的图。第二种情形还要有长度 \(T+1\) 的缓冲反射管。置 \(L=\Delta+k^2\)，采用[第 46 轮的受迫试验](round-forty-six-rigidity.md)
\[
 V=e^{-ik\gamma\cdot X}\sum_{j=0}^m k^{-j}A_j,\quad
 A_0=-\int_0^\infty \psi(X+t\gamma)dt,\quad
 2i\gamma\cdot\nabla A_j=\Delta A_{j-1}.
\]
高项从板的外端取零初值，\(LV=-2ik\psi e^{-ik\gamma\cdot X}+O(k^{-m})\)。在避开情形于负端截断。命中时取同迹试验
\[
 \begin{aligned}
 r(Z)&=-\gamma+2(\gamma\cdot\nu)\nu,\quad X=Z+s r(Z),\quad
 \phi(X)=-\gamma\cdot Z+s,\\
 B_1&=e^{ik\phi}\sum k^{-j}B_j',\quad B_j'|_{s=0}=A_j,\qquad
 (2\partial_s+\Delta\phi)B_j'=i\Delta B_{j-1}',\quad B_{-1}'=0 .
 \end{aligned}
\]
在 \(s=T\) 附近截断。各管有固定横向余量，管侧补零，\(\nabla\phi=r\)。坐标的关键检验为
\[
     (P_r\ell')\cdot D_\ell r=2(\gamma\cdot\nu)\,\ell'\cdot D_\ell\nu,\qquad
                    P_r=I-r\otimes r .                                   \tag{3}
\]
故正曲率支撑图的横截反射管在任意固定正长度不退化，紧性及中心段单射保证缩图后嵌入。第 4 节还会遇到不一定凸的图。

对 \(O\)，完整平行管避开凸包时，配 \(w_O\) 即知读数任意阶小，负端与远处出射核非驻。若命中凸包上的真壁图，配 \(U_O\)，双线性 Green 给 \(\int U_O LV=\int U_O LB_1\)。反射板上 \(r\) 与远处出射核的径向方向同向至小角误差，故散射项任意阶小。只需 (1) 压住内部输运余项。只要 \(\gamma\ne d\) 有固定余量，则
\[
      -2ikI=\int_{\partial O}(B_1\partial_\nu p-p\partial_\nu B_1)\,dS
                                               +O_N(k^{-N}) .               \tag{4}
\]
若 \((d-\gamma)\cdot Z\) 在该图非驻，则读数任意阶小。

### 2.2　消去未知的反向读数

上面的任意阶小估计若成立于一个开邻域，便可用于实相试验中的共轭项。按[第 52 轮上游板](round-fifty-two-rigidity.md)的 Fourier 论证，频率 \(\xi\) 在单位方向附近且 \(\big||\xi|-1\big|\ge k^{-3/4}\) 时，局部用 Helmholtz 方程分部积分每次至少赢 \(k^{-1/4}\)。更近时将剩余相位吸入 \(\psi\)，第 \(j\) 项输运系数的 \(l\) 阶导数代价 \(O(k^{(2j+l)/4})\)，末余项 \(O(k^{-m/2+1/2})\)，非驻积分每次仍赢 \(k^{-3/4}\)。于是该板上的 \(\overline{w_O}\) 配梯度落在此邻域的正号相位 \(e^{ik\phi}\) 也任意阶小。取共轭作 Fourier 反演，频率邻域内代价至多 \(O(k^3)\)，其余由试验相位分部压掉。

对 \(D\) 只配 \(2v_D\)。正板上的共轭出射项非驻，且 \(\gamma\) 与 \(\pm d\) 有正距时，两份入射项都非驻。负板或者反射板上，出射项非驻，剩下的共轭出射项分别需要上面的 \(O\) 试验在 **\(-\gamma\)** 或 **\(r\)** 方向给出任意阶小。满足此项，完整避开管读数任意阶小，或反射管只剩 \(ap\) 的贡献。除以 \(a\) 后仍有 (4) 的 \(D\) 版。绝不能只用“散射出射”同时略去两端的两份共轭项。

当 \(\gamma=d-2(d\cdot n)n\) 对应图内正曲率支撑点 \(y_E\) 时，实 \(\psi\) 给
\[
 I=\frac{-i\pi}{k}e^{ik(d-\gamma)\cdot y_E}
 \left[\sqrt{\det R_E}\int_0^\infty\psi(y_E+t\gamma)\,dt
              +\frac{i b_E}{k}+O(k^{-2})\right],\quad b_E\in\mathbb R.     \tag{5}
\]
\(R_E=\nabla^2 h_E+h_E I\) 为球面曲率半径阵。驻相 Hessian 为 \(2(-d\cdot n)R_E^{-1}\)，振幅提出 \(ik\) 后首项为 \(2(-d\cdot n)\) 乘射线积分。输运第 \(j\) 项是 \(i^j\) 乘实函数，二维驻相的首修正亦多一个 \(i\)，详见[第 52 轮的模长定位](round-fifty-two-rigidity.md)。每次结论只要求固定角度的余量。

## 3　先对齐水平轮廓，再对齐首点

提取 \(C_O\) 的 Hausdorff 极限 \(K\)。在 \(e\) 邻域有 \(h_K=h\)。光滑可微性给唯一支撑点 \(y=h n+\nabla h\)，正定微分给开支撑图及其光滑逆。实际 \(C_O\) 上每个这样的点也在 \(\partial O\)，因为凸包的线性支撑高度在 \(\bar O\) 上达到，且此方向只有一个最大点。这解释了为何 (1) 不必越过凸包边界。

取水平小弧上的单位向量 \(\ell\) 靠近 \(e\)，再取 \(\beta>0\) 小。考虑单位法向
\[
       m=\ell-\beta d_0+O(\beta^2),\quad
       \gamma_0=d_0-2(d_0\cdot m)m,\quad \gamma=d-2(d\cdot m)m .
\]
可在 \(\bar D\) 上最大化 \((\ell-\beta d_0)\cdot X+\beta^3|X|^2\) 并将梯度归一化来取得 \(m\)，使 \(D\) 有严格二次支撑 \(y_D(m)\)。对 \(E=D,K\)，取其 \(\ell\) 支撑集中 \(d_0\) 坐标最小的点 \(p_E\)，则
\[
 0\le h_E(\ell)-\ell\cdot y_E(m)
       \le\beta\,d_0\cdot(p_E-y_E(m))+O(\beta^2)=o(\beta).
\]
最后一步因为每个聚点都必须是最小 \(d_0\) 坐标的支撑点。有限长度的两臂沿 \(e\) 改变的高度任意小，所以在需要的一侧能选入第 2 节相应帽内。

**排除高度差。** 若 \(h_D(\ell)>h_K(\ell)\)，过 \(y_D(m)\) 沿 \(\gamma_0\) 的整段及其反射臂的 \(-d_0\) 直线都避开 \(K\)。这给两个 \(O\) 读数任意阶小。\(D\) 试验由后一个读数消掉共轭项，却在前一个读数上给出 \(1/k\) 量级，矛盾。

若 \(h_K(\ell)>h_D(\ell)\)，则用 \(K\) 的正反射线。整段避开 \(\bar D\)。还须反向检验 \(-\gamma_0\) 在 \(K\) 上有无波。由于正向从壁图横截射出，反向延长必穿过内点。整弦在 \(\beta\to0\) 时缩至唯一的 \(\ell\) 支撑点，另一端亦为严格正曲率、横截出口。反向壁相位梯度 \(d_0+\gamma_0\to2d_0\)，与该端法向极限 \(\ell\) 正交，故非驻。于是 \(D\) 完整管试验给零到任意阶，与 \(O\) 正向 \(1/k\) 主项矛盾。

**排除首点错位。** 现已在一个开水平弧有 \(h_D=h_K\)。只沿这条弧求导，每个 \(D\) 支撑点的水平切坐标都等于同一高度函数导数，所以同一法向的所有支撑点投影相同，特别是首点唯一。比较体投影边线有正曲率，因其弧角导数为水平切向量乘该向量在 \(R_K\) 下的正二次值。设 \(x\) 沿 \(\ell\)，\(u\) 为横向切向，\(z\) 沿 \(d_0\)。边线可写 \(x=F(u)\)，\(F''<0\)。沿此边线，\(K\) 的支撑点为 \((F(u),u,Z(u))\)。支撑平面使两体的所有部分都落在 \(x\le F(u)\) 内，只要 \(u\) 在该小区间。

* 若 \(p_K\) 靠上游，则 \(K\) 的正反射线避开 \(\bar D\)。否则交点参数的极限须严格为正，而 \(\ell\cdot\gamma_0=2\beta+O(\beta^2)\)，出发时所缺高度只有 \(o(\beta)\)，交点会超出支撑面。仍用上一段的反向 \(K\) 试验排除。
* 若 \(p_D\) 靠上游，则 \(D\) 的正反射线同理避开 \(K\)。在此须核对反射臂 \(-d_0\) 的反向试验。\(y_D(m)\) 投影满足 \(x<F(u)\)，因为若等号成立则光滑壁上又有水平支撑法向，违反 \(m\) 非水平。投影趋近共同边线，在高度 \(Z(u)\) 处进入 \(K\) 的内部。因此 \(-d_0\) 线横截射出 \(K\) 的光滑支撑片，壁相位梯度 \(2d_0\) 非驻。由 (4) 消去共轭项，\(D\) 读数再与 \(O\) 完整管的零读数矛盾。

这样，沿更小开弧，首点完全一致。以下回到 \(x\) 沿 \(e\) 的坐标，并把原点移至共同 \(e\) 首点。\(D\) 对 \(e\) 的后续支撑点可以有任意多处。

## 4　从较弯的一侧向较平的一侧试验

共用支撑曲线为 \((F(u),u,Z(u))\)，\(F(0)=F'(0)=Z(0)=0\)，设 \(A=-F''(0)>0,\ B_0=Z'(0)\)。两张图在该曲线上相切。对 \(E=D,K\)，令
\[
 x=f_E(u,z)=F(u)-\tfrac12\kappa_E(u)t^2+O(t^3),
       \qquad t=z-Z(u),\qquad K_E=\kappa_E(0).
\]
因 \(F(u)\) 在固定 \(u\) 下为最高高度，\(\kappa_E(u)\ge0\)。已知 \(K_K>0\)，而 \(K_D\) 允许为零。

本节取 \(m=(e-\beta d_0)/\sqrt{1+\beta^2}\)。当 \(K_E>0\)，原点的图严格凹，且此倾斜极大点必须趋于首点，故 \(y_E(m)\) 为唯一严格二次支撑。由 \(\partial_z f_E=\beta,\ \partial_u f_E=0\) 得
\[
       u=-\beta B_0/A+O(\beta^2),\qquad t=-\beta/K_E+O(\beta^2).
\]
反射线方向 \(\gamma_0=(2\beta,0,1-\beta^2)/(1+\beta^2)\)，在 \(|t|=O(\beta)\) 上
\[
              x=F(u)+2\beta t+3\beta^2/(2K_E)+O(\beta^3).                 \tag{6}
\]
这些展开首先针对极限图。每一横截判据在固定小 \(\beta\) 下都有正余量，故对实际序列有效。

### 4.1　\(K_D\ge K_K\)

取 \(D\) 的 (6)。其反射试验的另一个远板方向为 \(-d_0\)，可用第 3 节的严格投影内点检验处置。它的正向线与 \(K\) 图的交式，置 \(t=-s\beta\) 后为
\[
              K_Ks^2/2-2s+3/(2K_D)+O(\beta)=0 .
\]
判别式 \(4-3K_K/K_D\ge1\)，小根给正向横截出口。缩到一个固定法向小盘，若 \(D\) 任一反射线在 \(K\) 出口处壁相位非驻，取小板只读这条线，即得任意阶小与 \(1/k\) 主项的矛盾。因此相位驻定，且出口方向对法向点积为正，只能是同一法向。两侧支撑点在同一条反射直线上，交由第 5 节处理。

### 4.2　\(0\le K_D<K_K\)

此时必须反过来取 \(K\) 的 (6)。从 \(D\) 横截离开的点满足
\[
 t=-s\beta+O(\beta^2),\qquad K_D s^2/2-2s+3/(2K_K)=0,\qquad
 \alpha=K_Ds=2-\sqrt{4-3K_D/K_K}<1 .
\]
取小正根，若 \(K_D=0\) 取唯一根 \(3/(4K_K)\)。在此
\[
 \nu_{D,z}=-\alpha\beta+O(\beta^2),\quad \nu_{D,u}=O(\beta),\quad
 \gamma_0\cdot\nu_D=(2-\alpha)\beta+O(\beta^2)>0 .
\]
法向不等于 \(m\)。反射试验方向 \(r=-\gamma_0+2(\gamma_0\cdot\nu_D)\nu_D\) 有
\[
 r_x=2(1-\alpha)\beta+O(\beta^2),\qquad
 r_u=O(\beta^2),\qquad r_z=-1+O(\beta^2).
\]

**在 \(D\) 上不能预设出口是支撑点。** 分别核对两臂。沿正向线至 \(t=0\)，高度差 \(x-f_D\) 关于 \(z\) 的导数为 \(2\beta+K_D t+O(\beta^2)>0\)，其后 \(x>F(u)\)。沿 \(r\) 在任一固定倍数的 \(\beta\) 长度内，高度差关于弧长的导数为 \(2(1-\alpha)\beta-K_D t+O(\beta^2)>0\)。走到足够大固定倍数的 \(\beta\) 后已越过 \(F(u)\)，余下固定长度仍在其上方，因为 \(r_u=O(\beta^2)\)。这里使用了 \(x\le F(u)\) 控制所有壁片。

**反射管在轴向无限阶平坦时仍可用。** 若 \(K_D>0\) 由 (3) 直接可得。若 \(K_D=0\)，由非负性 \(\kappa_D'(0)=0\)，同时 \(F(0)-f_D(0,z)\ge0\) 使原点三次项也为零。故在离原点 \(O(\beta)\) 的出口，\(\partial_{zz}f_D=O(\beta^2),\ \partial_{uz}f_D=O(\beta)\)，而 \(\partial_{uu}f_D\) 严格负。图切向量 \(\ell\) 因而满足
\[
 \ell\cdot D_\ell\nu_D\ge c\ell_u^2-C\beta^2\ell_z^2,\qquad
 |P_r\ell|^2\ge c'(\ell_u^2+\beta^2\ell_z^2).
\]
第二式由 \(|r\cdot\nu_D|\asymp\beta,\ r_u=O(\beta^2)\) 得到。由 (3)，投影微分二次型为两者中后式加上前式乘 \(2\tau(\gamma_0\cdot\nu_D)\)，在 \(0\le\tau\le T+1\) 严格正定。缩图后可延到远板。

**最后的反向检验。** 从 \(D\) 出口逆 \(r\) 走 \(s\beta+O(\beta^2)\) 至 \(t=0\)，该点横向高度缺口为
\[
              F(u)-x=
       \left[\tfrac12K_D s^2+2(1-\alpha)s\right]\beta^2+O(\beta^3)>0 .
\]
这段的横向 \(u\) 变化只有 \(O(\beta^3)\)。因此反射线必穿入 \(K\) 的内部，沿 \(r\) 离开 \(K\) 时横截，并趋于唯一的 \(e\) 支撑。相位梯度 \(d_0-r\to2d_0\) 非驻。\(O\) 的这个反向检验消去共轭项，故 \(D\) 的正向非驻给任意阶小，与 \(O\) 正向的 \(1/k\) 读数矛盾。

反过来若坚持只从 \(D\) 发试验，(6) 给出的判别式在 \(K_K/K_D=4/3\) 时可能消失。选择较弯壁启动正是为了避开这一退化，并包含 \(K_D=0\)。

## 5　排除最后的同线情形

第 4.1 节的同线小盘中，实际 \(P_\gamma(y_D-y_O)=o(1)\)。因此 (5) 可对两体用相同的试验板，允许射线轴向位移。参考体只用受控的 \(v_D\)，反射臂上的共轭排除已在第 4.1 节验证。固定小盘后所有余量一致。

先用横向恒一、纵向积分一的实试验，再分别乘 \(1+(P_\gamma(X-y_D))_j\)，积分在两条射线上都远离零。缩放后的平方模长消掉 (5) 的纯虚一阶修正，得到
\[
     \det R_D-\det R_O=O(k^{-2}),\qquad P_\gamma(y_D-y_O)=O(k^{-2}).
\]
令 \(\delta=h_D-h_O,\ c=-d\cdot n\)。投影式给 \(\nabla(c\delta)=O(k^{-2})\)，即 \(\delta=C_k/c+E,\ \|E\|_{C^1}=O(k^{-2})\)。对
\[
 \det R_D-\det R_O=\tfrac12(\operatorname{cof}R_D+\operatorname{cof}R_O)
                                  :(\nabla^2\delta+\delta I)
\]
乘固定非负非零光滑紧支权积分，对 \(\nabla^2 E\) 分部一次。因 \(\nabla^2(1/c)+I/c=2I/c+2dc\otimes dc/c^3\) 正定，\(C_k=O(k^{-2})\)，故两侧实际支撑点相差至多 \(C k^{-2}\)。把 \(-d\) 改作竖直方向，较小固定底盘上的两张真正顶图也相差至多 \(C k^{-2}\)。两图均支撑自身实体，且比较图是凸包顶图。图上方小领圈都在使用的帽内。

在两图的每一符号间隙，取下壁自己的 \(v_E=\Re(aU_E)\)。上壁上方可沿 \(-d\) 逃向无穷远，所以场和梯度在公共上方一致。下壁场在两端皆零。对底盘截断 \(\eta\) 有
\[
 \|\nabla(\eta v_E)\|^2=k^2\|\eta v_E\|^2+\|v_E\nabla\eta\|^2,\qquad
 \|\eta v_E\|\le C k^{-2}\|\nabla(\eta v_E)\| .
\]
第一式通过实截断扣掉近零小值，再在间隙内取紧支逼近。第二式为竖向 Poincaré。吸收第一项，在任意多层预定嵌套底盘上迭代，得隙内场与梯度皆任意幂小。

在两边各自顶图上方，由尺度 \(1/k\) 的局部内点及光滑零迹边界估计，Hessian 受某个 \(k^{M_1}\) 控制。隙宽至少 \(k^{-M_1-3}\) 的竖线，取邻接 \(O\) 端的这一段等长线段平均竖导，平方积分代价至多为常数乘 \(k^{M_1+3}\) 倍隙内梯度能量加 \(O(k^{-6})\)。宽度更小但非零时，由 Rolle 得 \(O(k^{-3})\) 的点值上界。等高集由[公开相切排除](../../experiments/danus/single-wave-uniqueness/first-results/bc4270826eed634a.md)零测。竖直方向与壁法向余弦有正下界，所以小片上的 \(\|\Re(aq_O)\|_2=o(1)\)。

取该片内非负非零的底盘固定振幅 \(\chi\)。初迹 \(\chi e^{-ikd\cdot Y}\) 的试验沿 \(-d\) 向外传播至大球，利用第 2 节同样的远端截断得
\[
       \int q_O\chi e^{-ikd\cdot Y}dS=2ik\int\chi\,d\cdot\nu_O\,dS+O(1).
\]
反号初迹则沿 \(d-2(d\cdot\nu_O)\nu_O\) 向外，壁相位 \(2d\cdot Y\) 非驻。两种管都在受控帽内且位于凸包外。故 \(\Re(aq_O)\) 配第一个初迹的模至少为常数乘 \(k\)，矛盾。第 4.1 节也不可能，(2) 得证。

## 6　实质范围和审查记录

在固定 \(D,R\) 及 (1) 的常数与幂次下，若所有准许序列都可取子列达到上述支撑片条件（轴方向和法向片允许依赖子列极限），则 (2) 的正指数与起始频率可统一。否则选指数 \(1/j\)、波数至少 \(j\) 的违例，再取子列即矛盾。举例说，比较族可有固定凸包，某个横向方向在这凸包上有光滑正曲率帽，而远处内凹壁可随实验变化。若这些壁弱星形，则无需额外核验 (1)。这种情形不要求整体边界光滑紧。

为核对谱窗应用，若在 \(B_R\) 取到指数 \(\epsilon>0\)，用一个在 \(B_R\) 恒一、紧支于 \(B_{R+1}\) 的实截断乘实部和虚部。所得实平面中每个单位向量都是一份截断后的模一实相除以至少 \(e^{\epsilon k}\) 的范数。交换子残差因远球估计至多 \(C(1+k)e^{-\epsilon k}\)。故每个包含 \(\bar B_{R+2}\) 的有界开截断外域，其 Dirichlet 谱窗 \([k^2-e^{-\epsilon k/4},k^2+e^{-\epsilon k/4}]\) 上投影都在这个实平面上单射。复谱秩至少二。真实极点推论沿用[第 52 轮](round-fifty-two-rigidity.md)的附加出射解算器输入及投影论证。本段的统一化、例子与谱窗复用是书面推论，未另送审。

| 步骤 | 独立 Danus 事实 | 核验 | 回执 |
|---|---|---|---|
| 双端局部板与任意支撑帽 | [e5a353153f349046](../../experiments/danus/signed-runs/round53-rigid-plate/e5a353153f349046.md) | [b390a0a2d979d97e](../../experiments/danus/signed-runs/round53-rigid-plate/verification.json) | [记录](../../experiments/danus/signed-runs/round53-rigid-plate/receipt.json) |
| 水平高度与轴向首点一致 | [2eda67a28967b488](../../experiments/danus/signed-runs/round53-rigid-side/2eda67a28967b488.md) | [265e7893ed8cc444](../../experiments/danus/signed-runs/round53-rigid-side/verification.json) | [记录](../../experiments/danus/signed-runs/round53-rigid-side/receipt.json) |
| 由较弯壁启动与双实相指数门槛 | [00687fb4d2b35941](../../experiments/danus/signed-runs/round53-rigid/00687fb4d2b35941.md) | [dc19ab27e114be57](../../experiments/danus/signed-runs/round53-rigid/verification.json) | [记录](../../experiments/danus/signed-runs/round53-rigid/receipt.json) |

首项首次[文字核验](../../experiments/danus/signed-runs/round53-rigid-plate/gateway-error/verification.json)为 correct，提交时发生 [HTTP 500](../../experiments/danus/signed-runs/round53-rigid-plate/gateway-error/receipt.json)，保留错误回执后按原文重投。以上是独立 AI 数学文本核验，未作 Lean 内核验证。定理仍需要比较体的一片光滑正曲率横向支撑，未覆盖所有横向支撑都退化的非凸比较族，也没有解决任一固定波数下一般光滑双壁的唯一性。
