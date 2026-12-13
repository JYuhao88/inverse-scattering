# 第五十二轮 · 单实相恢复反射与二重谱窗

[第 51 轮指数门槛](round-fifty-one-rigidity.md) · [反射口径](round-fifty-aperture.md) · [反射管](round-forty-six-rigidity.md) · [凸盖外的替代体源](round-fifty-rigidity.md)

## 1　结果及其适用范围

固定非空、有界、连通的三维光滑域 \(D\)，外域 \(X=\mathbb R^3\setminus\bar D\) 连通。允许强陷获。比较体 \(O\ne D\) 也满足相同的光滑性与连通性条件。用真正的单束入射波
\[
 p=e^{ikd\cdot x},\qquad d\in S^2,\ k>0,\qquad
 U_E=p+w_E,\quad U_E|_{\partial E}=0,\qquad q_E=\partial_{\nu_E}U_E ,
\]
其中 \(w_E\) 出射，\(\nu_E\) 是实体外法向。匹配指两体在全观察球上的复散射远场相等，只有这一个实验。记
\[
 J=\bar O+[0,\infty)d,\qquad P_e=I-e\otimes e\quad (|e|=1).
\]

**统一定理。** 比较体取自一个光滑紧族，即任一序列都有子列按闭体 Hausdorff 距离及边界嵌入的 \(C^\infty\) 拓扑收敛至同类光滑体。给出足够大的固定球 \(B_R\)，覆盖全族和 \(D\)，跨过[大球估计](../../experiments/danus/signed-runs/round50-coupling/12d29493436ebd7c.md)所需半径。只考虑 \(J\) 凸且
\[
 \|U_O\|_{L^2(B_R\setminus J)}
    +\|\nabla U_O/k\|_{L^2(B_R\setminus J)}\le M                          \tag{1}
\]
的实验，\(M\) 固定。若比较体弱星形，(1) 可删。若比较体凸，两个条件都自动满足。允许平面片。

存在 \(\epsilon>0,k_0\)，使任一方向及 \(k\ge k_0\) 的匹配必满足
\[
 \min_{|a|=1}\min\left\{
 \|\Re(aU_D)\|_{L^2(B_R\cap X)},\quad
 \|\Re(aq_D)\|_{L^2(\partial D)}
 \right\}>e^{\epsilon k}.                                                 \tag{2}
\]
所以即使在[第 51 轮的实谱窗](round-fifty-one-rigidity.md#5无需排除陷获的全方向频率窗)内，也能排除其中只有一个本征态的情形。这里用每个真实匹配自身的两个实分量。只知道 \(\|U_D\|\) 指数大，不能直接推出这两个分量线性独立到指数精度。

* 每个包含 \(\bar B_{R+2}\) 的有界开集 \(B\)，在 \(B\cap X\) 上取 Dirichlet Laplacian。区间 \([k^2-e^{-\epsilon k/4},k^2+e^{-\epsilon k/4}]\) 内至少有两个本征值，按重数计。所有截断共用同一实二维近似模态空间。
* 若再给第 6 节列出的距离极点之外的出射解算器估计，\(|z-k|\le e^{-\epsilon k}\) 内真实出射极点的主部值域合起来至少有复维二。一个局部留数秩一的孤立极点不够。允许一处极点贡献更高的秩。

这条结果不使用第 11 轮波前传播输入。代价是比较体的紧性和凸影等条件。第 51 轮的单态谱窗仍能处理没有任何统一尺寸或光滑界的凸比较体。两条结果适用范围不同。

**局部序列版。** 前五节中的主要步骤在下面更弱的比较假设下成立。设 \(k\to\infty,\ d\to d_0\)，比较体都在固定球内，\(J\) 凸，(1) 在每个固定球成立，常数可依球而变。取 \(\bar O\) 的 Hausdorff 极限，沿 \(d_0\) 添半射线得 \(K\)。记 \(Q=P_{d_0}K\)，设它有内点。以 \(-d\) 为竖直向上方向，随动坐标收敛至极限坐标。假设 \(J\) 的顶图在 \(\operatorname{int}Q\) 各紧子集上 \(C^\infty\) 收敛到 \(K\) 的顶图。记 \(H\) 为 \(K\) 最高水平支撑面的投影，若
\[
                              P_{d_0}\bar D\not\subset H,                  \tag{3}
\]
则 (2) 对该序列最终成立，任意包住 \(\bar D\) 并留有余量的固定球皆可替换左侧的球。这里不限制比较体背侧导数、厚度或 \(J\setminus\bar O\) 的能量。第 5 节在光滑紧族下消去 (3)。

## 2　哪一份场可以用，哪一份不能用

反设沿某序列有相位 \(a\)，\(|a|=1\)，使 \(v_D=\Re(aU_D)\) 或其法导的相应范数至多 \(e^{o(k)}\)。若仅前者，固定壁局部齐次 Dirichlet \(H^2\) 与迹估计给后者。另一份实场始终允许比任何多项式大。

[指数权乘子](../../experiments/danus/signed-runs/round51-rigid-weight/567058a88a865cfc.md)的证明原样作用于 \(v_D\)。该证明只用实 Helmholtz 方程、零迹、坏符号壁区的次指数法导界及远大球上 Cauchy 控制，最后一项由物理总场的球面估计给出。无需对 \(v_D\) 附加出射条件。有两个后果。

1. 在任一严格二次支撑点 \(y\)，即对某 \(b>0\) 有 \(n\cdot(x-y)\le-b|x-y|^2\) 于 \(\bar D\)，取权高度 \(n\cdot(x-y)+\eta |x-y|^2/2,\ 0<\eta<2b\)。权梯度对实体法向内积的负区与 \(y\) 分离，故可在固定负高度完成权函数过渡。于每一固定大球和半空间 \(n\cdot(x-y)>-b'\) 的交中，\(b'>0\) 取小，流体侧的 \(\|v_D\|_2+\|\nabla v_D/k\|_2\) 一致有界。
2. 每个与 \(C=\operatorname{conv}\bar D\) 有正距的紧集同样有这份能量界。逐点取严格分离法向，\(\eta>0\) 足够小，令过渡区在 \(\bar D\) 最高权高度与该点权高度之间，再取有限覆盖。

**比较侧的体源。** 由 [a1fd31e40a7718f5](../../experiments/danus/signed-runs/round50-rigid-source/a1fd31e40a7718f5.md) 的截断思路，先用一个充分远的固定闭球截断 \(J\)，取光滑 \(\chi\)，在该截断的 \(\rho/4\) 邻域为零，\(\rho/2\) 邻域外为一。令 \(L=\Delta+k^2\)，则
\[
                         g=-L(\chi w_O),\qquad \chi w_O=\Phi_k^+*g .
\]
导数支撑或位于 \(J\) 外，或在远球附近，后者由 Rellich 和大球估计控制。故 \(\|g\|_1=O_\rho(k)\)，支于固定球内且离 \(J\) 不超过 \(\rho\)。先定试验，再取 \(\rho\) 足够小而固定。远处 \(w_O=w_D=\Phi_k^+*g\)，无需用 \(q_D\) 表示这个出射场。

## 3　如何把一份实相变回复反射读数

### 3.1　上游板没有对应的反向波

在 (3) 下，用横向法向把 \(\bar D\) 的一个投影点严格分离于闭凸集 \(H\)。取足够接近的斜法向 \(n\)，使 \(0<c_0=-d_0\cdot n<1\)，且有严格二次支撑 \(y(n)\)。后者由最大化 \(\ell\cdot x+\delta |x|^2\) 后归一化其梯度得到。支撑高度余量及局部正曲率给出开法向片。投影 \(P_{d_0}y(n)\) 是局部微分同胚，缩片后可避开 \(\partial Q\)。或者全在 \(Q\) 外，或者全在 \(\operatorname{int}Q\) 且顶面法向异于 \(-d_0\)，因为凹图斜率为零会投到 \(H\)。

固定充分大的 \(T\)。在 \((y-Td_0,-d_0)\) 的某个相空间邻域，有
\[
 \int w_O(X)\psi(X)e^{-ik\xi\cdot X}\,dX=O_N(k^{-N})
                 \qquad\text{对每个固定 }N .                             \tag{4}
\]
\(\psi\) 光滑，支于相应空间邻域，各固定阶导数一致有界，\(\xi\) 是该频率邻域内任意实向量。

先取 \(\xi=\gamma\in S^2\)。沿 \(-\gamma\) 回追上游小板，或者在整个固定球内有余量地绕开 \(J\)，或者横截命中受控真顶片且法向 \(\nu\ne-d_0\)。在平行射线管取
\[
 V=e^{-ik\gamma\cdot X}\sum_{j=0}^{M_1} k^{-j} A_j,\qquad
 A_0=-\int_0^\infty\psi(X+t\gamma)\,dt,\qquad
 2i\gamma\cdot\nabla A_j=\Delta A_{j-1}.
\]
高项在板外前端取零，故 \(LV=-2ik\psi e^{-ik\gamma\cdot X}+O(k^{-M_1})\)。绕开的情形在负端截断，针对 \(p\) 和上节体源所有出射核都是非驻相。命中时引入同迹反射试验 \(B\)，在
\[
 R(Y)=-\gamma+2(\gamma\cdot\nu(Y))\nu(Y),\quad
 X=Y+tR(Y),\quad \phi(X)=-\gamma\cdot Y+t
\]
中令 \(B=e^{ik\phi}\sum k^{-j} b_j\)，
\(b_j|_{t=0}=A_j|_{\partial O},\quad
(2\partial_t+\Delta\phi)b_j=i\Delta b_{j-1},\ b_{-1}=0\)。
在固定短正时间带截断。对体源每一点 \(Z\)，
\(\nu(Y)\cdot(X-Z)\ge t\gamma\cdot\nu(Y)-\rho>0\)，所以 \(\phi+|X-Z|\) 非驻。按 [c159a0148f7abb4a](../../experiments/danus/signed-runs/round46-rigid/c159a0148f7abb4a.md) 的双线性 Green 计算，
\[
 \int U_O LV=\int U_O LB
   =\int_{\partial O}(B\partial_\nu p-p\partial_\nu B)+O_N(k^{-N}).
\]
右侧相位 \((d-\gamma)\cdot Y\) 在目标小片没有驻点。板上的入射项也非驻，得到球面频率的 (4)。

若 \(\big||\xi|-1\big|\ge k^{-3/4}\)，在局部 Fourier 积分里用方程反复分部，分母 \(k^2(1-|\xi|^2)\)，分子至多多一个 \(k\)，每次至少赢 \(k^{-1/4}\)。更近的情形取 \(\gamma=\xi/|\xi|\)，将 \(e^{-ik(\xi-\gamma)\cdot X}\) 吸收入 \(\psi\)。第 \(l\) 阶导数花费 \(O(k^{l/4})\)，输运第 \(j\) 项的 \(l\) 阶导数至多 \(O(k^{(2j+l)/4})\)，末项残差 \(O(k^{-M_1/2+1/2})\)。非驻积分单次仍赢 \(k^{-3/4}\)。这就补齐 (4)。对梯度落在该邻域的相位 \(\phi\)，板上 \(\overline{w_O}\) 与 \(e^{ik\phi}\) 乘光滑振幅的配对也任意阶小。取共轭后作缩放 Fourier 反演，邻域内代价 \(O(k^3)\)，邻域外用非驻相积分给出可积的任意阶衰减。

### 3.2　比较体自己耗尽散射口径

取[第 50 轮的口径波](../../experiments/danus/signed-runs/round50-budget/f521b3bcfa436c87.md)
\[
 J_F(\omega,X)=(2\pi)^{-2}\int_{\omega^\perp}
 \widehat F(\omega,t)\beta(t/k)
 e^{-ik(\omega\sqrt{1-|t|^2/k^2}+t/k)\cdot X}\,dt ,
\]
其中 \(F\) 是避开 \(\omega=d_0\) 的有向直线光滑紧支试验，\(\widehat F\) 对横向位置取正号 Fourier 变换，\(\beta\) 是零附近为一且支于半径 \(1/2\) 内的实径向截断。提出 \(e^{-ik\omega\cdot X}\) 后首项是 \(F(\omega,P_\omega X)\)，可展开到任意阶，口径外任意阶小。沿子列得到正测度 \(\mu\)，满足
\[
 \int |F|^2\,d\mu=\lim (4\pi)^{-2}\int_{S^2}
      \left|\int g J_F\,dX\right|^2\,d\omega,\qquad \mu(\text{全部})\le |Q|.
\]
这是对比较体的体源 \(g\) 直接应用口径证明。任何在 \(Q\) 邻域为一的横向截断，取足够小的固定 \(\rho\) 后在 \(g\) 的投影上都有余量。因此重现前向值的高阶项包含截断的正阶导数而消失，任意高阶余项足以压过 \(g\) 的质量。光学恒等式仍用原物理远场。先取极限再缩截断。

该积分在模长下可用远处正端读数 \(I_+(F)\) 替换，即 \(U_O\) 对 \(L(\chi_+ J_F)\) 在正端截断导数带上的积分，\(\chi_+\) 沿 \(\omega\cdot X\) 从一降为零。对 \(p+\chi w_O\) 沿整管用 Green，负端对入射及出射核非驻，侧面项任意阶小，便得此式。

反射线管从比较体真顶片 \(Y(u)\) 横截出射时，在管内用 \(U_O\)，于壁上发射第 3.1 节短反射试验，初相位 \(-\omega\cdot Y\)，初振幅取 \(J_F\) 的各阶项。于是
\[
 I_+(F)=ik\int e^{ik(d-\omega)\cdot Y}
       F(\omega,P_\omega Y)(d-\omega)\cdot\nu\,dS_Y
       +\text{同相位的有界光滑振幅项}+O_N(k^{-N}).
\]
按[饱和计算](../../experiments/danus/signed-runs/round50-saturation/7b51d4cb734134c5.md)的第 2、4 步，角向平方积分中，核由横截割线投影得到 \(C(1+k|u-u'|)^{-4}\) 控制，故有界项在角向 \(L^2\) 中趋零。主项置 \(u'=u+z/k\)，作切向 Fourier 反演，Jacobian 为曲面面积因子乘 \(|\omega\cdot\nu|\)。用 \((d_0-\omega)\cdot\nu=2d_0\cdot\nu\) 和 \((2\pi)^2/(4\pi)^2\)，在小口径有
\[
 \int |F|^2d\mu
   =\int_{\rm patch}|F(v_Y,P_{v_Y}Y)|^2 |d_0\cdot\nu|\,dS_Y,\quad
 v_Y=d_0-2(d_0\cdot\nu)\nu .                                               \tag{5}
\]
方向定法向，有向直线只交对应支撑面一次，故映射单射。用紧子片穷尽 \(\operatorname{int}Q\)，各片贡献合为 \(|Q|\)，测度上界迫使 \(\mu\) 恰是极限顶图按此反射映射推前的水平面积。**本节没有使用 (3)，也没有用参考体上未控制的另一份实场。**

### 3.3　参考体只配对实相

在第 3.1 节的 \(y=y_D(n)\) 附近，选口径中心 \(\omega_0=d_0+2c_0n\)，穿过 \(y\)。从参考壁到正端的平行管限制在第 2 节有界能量的帽内。与 \(2v_D=aU_D+\bar a\overline{U_D}\) 配对。正端只有 \(aI_+(F)\) 留下，因为 \(\omega_0\ne-d_0\)，且共轭出射核的动量指向负端。

同迹反射试验此时须沿 \(R=-\omega+2(\omega\cdot\nu_D)\nu_D\) 继续到 \(y-Td_0\) 附近的大球板。给定有限 \(T\)，可先固定它再缩图。对切向量 \(\ell,\ell'\)，
\[
 (P_R\ell')\cdot D_\ell R
     =2(\omega\cdot\nu_D)\,\ell'\cdot D_\ell\nu_D .
\]
这是正定对称型。初始横截 Gram 阵与它乘 \(t\ge0\) 的和仍正定，射线坐标始终局部可逆。中心段紧且单射，缩图后整段管嵌入。正法向分量还使全管留在同一受控帽中。

由同迹和 Green，两次试验的体积分相同到任意阶。反射远板上的 \(w_O\) 与 \(\bar p\) 非驻，\(\overline{w_O}\) 恰由 (4) 消掉。故只余 \(ap\)，可以折回参考壁，恢复第 3.2 节同一主积分乘 \(a\)。由于 \(|a|=1\)，(5) 在该 \(D\) 片同样成立。这里没有对未经控制的一份 \(q_D\) 使用高阶余项。

**支撑恢复。** [饱和计算第 5 步](../../experiments/danus/signed-runs/round50-saturation/7b51d4cb734134c5.md)仅需 (5) 的局部相等和比较侧推前式。取 \(c_0=-d_0\cdot n,\ v=d_0+2c_0n\)。参考片每根线都在测度支撑中，取比较侧逼近线的顶点极限，得到 \(K\) 的支撑
\[
 x(n)=y(n)+t(n)v,\qquad t=(h_K-h_D)/c_0 ,
\]
\(h\) 表示线性支撑高度。连续选点由两侧支撑不等式夹出 \(dh_K=x\cdot dn\)，从而支撑唯一，\(d(c_0(h_K-h_D))=0\)。在切平面有
\[
 dx=dy+t\big(2c_0 I+(2/c_0)P_n d_0\otimes P_n d_0\big).
\]
\(dx\) 半正定，\(dy\) 正定。参考线的法向密度为 \(c_0\det dy\)，比较顶面的水平投影面积公式给上界 \(c_0\det dx\)，故 \(dx\) 正定。此后可局部反演，比较侧密度取到该上界，行列式相等迫使 \(t=0\)。实际比较壁的顶图在此投影内片光滑收敛，逆 Gauss 映射同样收敛。

## 4　用二阶模长定位，将两壁薄隙转成矛盾

### 4.1　为何能超过 \(1/k\)

在已恢复的较小法向盘上用实际 \(d\) 置 \(c=-d\cdot n,\ \omega=d+2cn\)。支撑点 \(y_E=h_E n+\nabla h_E\)，支撑微分 \(R_E=\nabla^2 h_E+h_E I\) 一致正定，导数在球面上取。远板实试验 \(\psi\) 取在 \(y_D+T\omega\) 近旁。记 \(I_E=\int_0^\infty\psi(y_E+t\omega)\,dt\)，则共同读数有两种展开
\[
 \int U_E\psi e^{-ik\omega\cdot X}\,dX
 =-\frac{i\pi}{k}e^{ik(d-\omega)\cdot y_E}
   \left(\sqrt{\det R_E}\,I_E+\frac{iB_E}{k}+O(k^{-2})\right),\qquad
                           B_E\in\mathbb R,\quad B_E=O(1).                \tag{6}
\]

用第 3.1 节的受迫平行试验替换口径波。在 \(O\) 配完整场、取短反射管，在 \(D\) 配 \(2v_D\)、取长反射管后除以 \(a\)。由第 3.3 节，两次均为
\[
 -2ik\int U_E\psi e^{-ik\omega\cdot X}\,dX
      =\int_{\partial E}(B\partial_\nu p-p\partial_\nu B)dS+O_N(k^{-N}).
\]
取 \(\psi\) 实，则平行及反射输运的第 \(j\) 个系数都是 \(i^j\) 乘实函数。壁积分提出 \(ik e^{ik(d-\omega)\cdot Y}\)，振幅为 \((d-R)\cdot\nu\) 乘反射振幅再加 \(i/k\) 乘其法导，故同样有此奇偶性。驻点首项 \(2c I_E\)，切向相位 Hessian \(2cR_E^{-1}\)，二维驻相因子 \(i\pi\sqrt{\det R_E}/(kc)\)。用相位平均 Hessian 的实正平方根作坐标，化为半径平方的一半，极角平均后分部积分。对实振幅，驻相第一修正相对首项另带 \(i/k\)，端点各阶导数由实 Taylor 展开给出。再分部两次及离驻非驻积分即可一致控制余量。这给 (6) 的常数及实性。

取缩放模长的平方，消掉一阶修正，得
\[
      \det R_D I_D^2-\det R_O I_O^2=O(k^{-2}).
\]
先取横向截断在两线附近恒一、轴向积分为一；再逐个乘 \(1+(P_\omega(X-y_D))_j\)。后者沿两线积分均远离零。于是
\[
 \det R_D-\det R_O=O(k^{-2}),\qquad P_\omega(y_D-y_O)=O(k^{-2}).
\]
令 \(\delta=h_D-h_O\)。投影式给 \(\nabla(c\delta)=O(k^{-2})\)，在固定小盘上写 \(\delta=C_k/c+e,\ \|e\|_{C^1}=O(k^{-2})\)。二维恒等式
\[
 \det R_D-\det R_O=\tfrac12(\operatorname{cof}R_D+\operatorname{cof}R_O)
                                     :(\nabla^2\delta+\delta I)
\]
乘非零非负紧支光滑权积分，对 \(e\) 的 Hessian 分部一次。因 \(\nabla^2(1/c)+I/c=2I/c+2\,dc\otimes dc/c^3\) 正定，\(C_k\) 的系数有正下界，故 \(C_k=O(k^{-2})\)。这就得到 \(y_D-y_O=O(k^{-2})\)，没有求导任何振荡余项。以 \(-d\) 作竖轴，在固定较小底盘上的两张真顶图 \(f_D,f_O\) 满足
\[
                         |f_D-f_O|\le C k^{-2}.                          \tag{7}
\]

### 4.2　薄隙内的实场衰减，允许横交

在 \(f_O-f_D\) 每一符号区域的两图之间，取**下壁自己的** \(v_E=\Re(aU_E)\)。两端皆零，因为每根竖线的上端以上属于公共无界外域，Rellich 和连续性给上端零值及由上方取的导数一致。分两种符号分别作估计，不把上下场生硬延过自身壁。

取底盘紧支截断 \(\eta\)。对每一符号的开隙有
\[
 \int|\nabla(\eta v_E)|^2=k^2\int|\eta v_E|^2+\int|\nabla\eta|^2|v_E|^2,
 \qquad \|\eta v_E\|_2\le C k^{-2}\|\nabla(\eta v_E)\|_2 .
\]
第一式的零边界试验可由实值截断 \(\operatorname{sgn}(\eta v_E)(|\eta v_E|-s)_+\) 逼近。它在开隙内紧支，趋于原函数于 \(H^1\)，无需接缝正则。第二式是逐线 Poincaré 与 (7)。吸收 \(k^2\) 项后，每缩小一次固定底盘，场的 \(L^2\) 都赢 \(k^{-2}\)。用任意多层预定底盘迭代，得到其中场和梯度均任意阶小。

下壁场在自身光滑图上方的 Hessian 一致不超过 \(C k^5\)，因为以 \(1/k\) 缩放内球或边界半球，\(L^2\) 到二阶导的点值因子只需 \(O(k^{7/2})\)。两种壁的上方都有归一能量界。考察 \(O\) 端点处的竖导数，它等于下壁实场的竖导数。宽度至少为 \(k^{-8}\) 时，在相邻的 \(k^{-8}\) 长线段平均，导数的平方积分由 \(k^8\) 乘隙内梯度能量及 \(O(k^{-6})\) 控制。宽度小于 \(k^{-8}\) 且非零时，用 Rolle 与二阶导界直接得 \(O(k^{-3})\)。等高点集在底盘零测，因为不同匹配体的公开共同壁点必横交，见[可达相切排除](../../experiments/danus/single-wave-uniqueness/first-results/bc4270826eed634a.md)。法向对竖直余弦有正下界，故小片上
\[
                                \|\Re(aq_O)\|_2=o(1).                     \tag{8}
\]

在同一斜片取底盘固定的非负非零光滑紧支振幅 \(b\)，作初相位 \(-d\cdot Y\) 的短试验，出射射线梯度直接取 \(-d\)，法向分量为正。Green 和体源分离给
\[
           \int q_O b e^{-ikd\cdot Y}\,dS=2ik\int b\,d\cdot\nu\,dS+O(1).
\]
反号初相位 \(d\cdot Y\) 则用梯度 \(d-2(d\cdot\nu)\nu\)，壁上留下 \(2d\cdot Y\) 的非驻相积分。故对 \(\Re(aq_O)\) 配第一个试验，所得是 \(aik\int b\,d\cdot\nu\,dS+O(1)\)，模长至少为常数乘 \(k\)，与 (8) 矛盾。这就证明 (3) 下的局部序列版。

## 5　平面片例外由反向直线消掉

回到光滑紧族。取 \(\bar O\to\bar E\) 光滑收敛子列及 \(d\to d_0\)。有 \(K=\bar E+[0,\infty)d_0\)，而 \(Q\) 有内点。由凸性，任何紧内盘的稍大盘最终都在实际投影内，可以用有限个投影点构成的包围多边形证明。实际顶点属于有界的 \(\bar O\)，凹性给一致局部斜率界；极限顶点的逼近给局部一致收敛。支撑法向竖直分量有正下界，必为真壁法向，因此边界嵌入的光滑收敛给内盘上的光滑图收敛。并且 \(H\subset\operatorname{int}Q\)。否则同一个最高真壁点将有竖直及横向两个不同支撑法向，与光滑性矛盾。

若比较体弱星形，取 \(z\in\bar O\) 使全壁 \((x-z)\cdot\nu_O\ge0\)。把
\[
 2\Re\big(\overline{(x-z)\cdot\nabla U_O+U_O}\,\nabla U_O\big)
          +(k^2|U_O|^2-|\nabla U_O|^2)(x-z)
\]
的散度在至远球的流体中积分。散度为 \(|\nabla U_O|^2+k^2|U_O|^2\)，壁通量为 \(-(x-z)\cdot\nu_O|q_O|^2\le0\)，远球贡献由共同远场和参考大球估计为 \(O(k^2)\)。这给 (1)。一般情形已有 (1) 时，同样由远球估计可扩大外球。

只剩 \(P_{d_0}\bar D\subset H\)。由第 3.2 节，\(\mu\) 仍然恰是比较体极限顶图的反射线推前。现在取一条完整直线，与 \(C=\operatorname{conv}\bar D\) 有正距，方向避开 \(\pm d_0\)。在小口径管内将 \(2\Re(a w_D)\) 配 \(L\) 作用于两端和侧边均截断的 \(J_F\)，由方程得零。第 2 节给侧边紧集能量界，故侧项任意阶小。远处正端共轭出射项非驻，负端出射项非驻。其余两项分别是 \(a\) 乘正端读数、\(\bar a\) 乘反向线正端读数的共轭，因为
\[
 F_{\rm rev}(-\omega,b)=\overline{F(\omega,b)}
 \quad\Longrightarrow\quad
 J_{F_{\rm rev}}(-\omega,X)=\overline{J_F(\omega,X)} .
\]
故两读数等模至任意阶，角向平方积分给 \(\mu\) 在这些直线上的反向对称性。**用的是避开 \(C\) 的完整直线，不能只看某一段没有碰壁。**

取横向单位向量 \(e\)，令 \(n_s=(e-sd_0)/\sqrt{1+s^2}\)，\(s>0\) 小，取 \(\bar E\) 在此法向的任意支撑点 \(y_s\)。它也支撑 \(K\)，投影必在 \(\operatorname{int}Q\)，否则又有两个法向。且
\[
 e\cdot y_s\longrightarrow\max_Q e\cdot u>\max_H e\cdot u .
\]
方向 \(\omega_s=d_0-2(d_0\cdot n_s)n_s\) 趋于 \(d_0\)，对每个小正 \(s\) 却避开 \(\pm d_0\)。过 \(y_s\) 的这条反射线属于 \(\operatorname{supp}\mu\)，由内盘上推前的连续性即得。因 \(C\) 有界，任何可能交点的线参数一致有界，而有界参数处的横向高度仍比 \(H\) 高出固定余量。所以这条整线避开 \(C\)，反向亦在支撑中。

固定 \(s\)，用真实顶面反射线逼近这条反向线。取有界顶点的极限得同一条线上的 \(z_s\in\bar E\)，支撑法向为 \((-\omega_s-d_0)/|-\omega_s-d_0|\)。当 \(s\downarrow0\)，子列极限必是最高点，但 \(e\cdot z_s\to\max_Q e\cdot u\)，与 \(H\) 的余量冲突。这里先固定 \(s\) 再取口径极限，未在前向奇点上取测度读数。

两种情形都已排除某一实相次指数的序列。若 (2) 不能一致成立，以 \(\epsilon=1/j,\ k\ge j\) 选反例即可得到这样的序列，所以统一定理成立。

## 6　两种不同的谱结论

取固定实截断 \(\chi\)，在 \(B_R\) 为一，紧支于 \(B_{R+1}\)。实二维空间
\[
                     \chi\,\operatorname{span}_{\mathbb R}
                                \{\Re U_D,\Im U_D\}
\]
延零穿过 \(D\)。它在任意上述 \(B\cap X\) 上都属于 Dirichlet Laplacian 定义域，因为物理壁零迹、离人工壁有正距、域内 Laplacian 属 \(L^2\)。每个单位向量都是一份 \(\chi\Re(aU_D)\) 归一化，分母由 (2) 至少为 \(e^{\epsilon k}\)。[第 51 轮截断计算](../../experiments/danus/signed-runs/round51-rigid-window/5b9b7a1415ef9de3.md)给交换子残差至多 \(C(1+k)e^{-\epsilon k}\)，故谱窗外的投影范数至多该量乘 \(e^{\epsilon k/4}\)，最终小于 \(e^{-\epsilon k/4}\)。谱投影在整个实二维空间单射，且保持实结构，于是窗口复秩至少二。截断有界开集的 Dirichlet 解算器由延零到大立方体的紧嵌入而紧。

对真实出射极点另给[第 44 轮解算器输入](../../experiments/danus/signed-runs/round44-lift/5bcc184273d9d049.md)。要求固定球 \(B_R\) 上输入输出截断的 \((-\Delta_X-z^2)^{-1}\) 在正实射线附近有亚纯延拓，主部有限秩，局部实轴及上侧无极点，高频 \(k\) 的单位邻域内极点数至多 \(k^C\)。对每个固定 \(A>0\)，在 \(|z-k|\le1/2\) 且离全部极点至少 \(e^{-(A+2)k}\) 处，要求解算器范数的 \(\log^+\) 至多 \(k^{C_A}\)。

取 \(A=\epsilon,\ r=e^{-\epsilon k}\)。前驱给 \(U_D,\bar U_D\) 到同一极点主部联合复值域的距离均至多为固定多项式乘 \(e^{\epsilon k/2}\)，已用大球远场界。把 \(\Re U_D,\Im U_D\) 所张实平面正交归一，两标准正交向量各自仍是模一实相除以范数。由 (2)，它们到该值域的距离均小于 \(e^{-\epsilon k/3}\)。它们也复正交，故在值域上的投影平方和大于一，复维至少二。前驱还证明联合维数至多为能量坐标 \(z^2\) 下留数的秩之和。**单极点、高阶极点和多极点不能仅按个数区分。**

## 7　独立核验与未决部分

| 结果 | Danus 事实 | 核验 | 原始回执 |
|---|---|---|---|
| 单实相恢复斜向支撑及上游板 Fourier 消去 | [d8c04e09f42f98b6](../../experiments/danus/signed-runs/round52-rigid-front/d8c04e09f42f98b6.md) | [6979147d03d733b7](../../experiments/danus/signed-runs/round52-rigid-front/verification.json) | [记录](../../experiments/danus/signed-runs/round52-rigid-front/receipt.json) |
| 二阶模长定位和薄隙实场排除 | [313b96de5cebf385](../../experiments/danus/signed-runs/round52-rigid/313b96de5cebf385.md) | [916f61a57ec893b1](../../experiments/danus/signed-runs/round52-rigid/verification.json) | [记录](../../experiments/danus/signed-runs/round52-rigid/receipt.json) |
| 消除平面片例外和秩二谱窗 | [2fe52d51a36a2046](../../experiments/danus/signed-runs/round52-rigid-window/2fe52d51a36a2046.md) | [80295f3f676eec02](../../experiments/danus/signed-runs/round52-rigid-window/verification.json) | [记录](../../experiments/danus/signed-runs/round52-rigid-window/receipt.json) |

三项均由原生 Danus 独立数学文本审稿通过，未用 Lean 内核验证。秩二是必要条件。对参考体有极近的双重或成簇陷获态、比较族无受控迎波面、比较体凸影与能量条件同时失效的情形，以及一般固定低频单束问题，这里均未给出完整排除或严格反例。
