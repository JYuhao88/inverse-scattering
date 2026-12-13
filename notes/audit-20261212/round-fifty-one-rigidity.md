# 第五十一轮 · 严格支撑帽的局部能量与指数门槛

[第 50 轮斜相位](round-fifty-oblique.md) · [反射口径](round-fifty-aperture.md) · [凸盖外局部测试](round-fifty-rigidity.md) · [大球出射界](round-fifty-coupling.md)

## 1　固定参考体，比较体可以任意变化

令 \(D\subset\mathbb R^3\) 为固定非空、有界、连通的 \(C^\infty\) 域，外域 \(X=\mathbb R^3\setminus\bar D\) 连通，允许非凸和陷获。取开球 \(B_R\supset\bar D\)。与 \(D\) 比较的 \(O\) 满足相同的光滑性和连通性要求，允许逐次变化。两次散射均为同一 \(p(x)=e^{ikd\cdot x}\)，\(k>0,\ d\in S^2\) 实单位向量，\(U_E=p+w_E\) 为零 Dirichlet 总场，\(w_E\) 为 Sommerfeld 出射修正。\(q_E=\partial_{\nu_E}U_E\) 的法向取实体外法向。等数据指全部观察方向的复散射远场相同。

**指数门槛。** 在下述固定壁传播输入下，存在只依赖 \(D,R\) 的 \(\epsilon>0,k_0\)。对每个 \(k\ge k_0\) 及每个 \(d\)，若不同的光滑**凸**体 \(O\) 与 \(D\) 等数据，则必须同时有
\[
 \|U_D\|_{L^2(B_R\cap X)}>e^{\epsilon k},\qquad
 \|q_D\|_{L^2(\partial D)}>e^{\epsilon k}.                       \tag{1}
\]
比较体无需统一尺寸、位置、内球、曲率或导数界。前一轮要求固定的多项式上界才能排除，(1) 涵盖任何次指数增长，甚至允许某个固定正指数以下的增长。指数及起始频率均为存在性结论。第 5 节用它得到无需场界的全方向频率排除。

同一结论也适用于允许背侧非凸的 \(O\)，但需加以下条件。取固定 \(M>0\) 及按 \(D,R\) 选取的充分大固定 \(L\)，要求
\[
 J=\bar O+[0,\infty)d\text{ 凸},\qquad
 \sup_J(-d\cdot x)\le M,\qquad
 \|U_O\|_{L^2(B_L\setminus J)}+\|\nabla U_O/k\|_{L^2(B_L\setminus J)}\le M .
 \tag{2}
\]
此时 \(\epsilon,k_0\) 可再依赖 \(M,L\)，\(J\setminus\bar O\) 内无场界要求。

**传播输入。** 仍只对固定 \(D\) 采用[第 11 轮的局部传播法则](round-eleven-reach.md#4波动方程输入与真实振幅)。对局部 \(H^1\)、零 Dirichlet 迹、\((\partial_t^2-\Delta)u\) 光滑至壁的分布，能量 \(b\) 波前位于压缩特征集，在方程成立的开时空区域沿极大广义折射线双向传播。内点自由，横截镜面反射保持时间频率及切向动量，严格绕射处掠切沿自由线，贴壁区间服从边界测地流。局部没有能量 \(b\) 波前则各阶时间和切向导数局部在 \(H^1\) 中。此输入仅在第 4 节用到。本文不重证这项外部输入。

## 2　控制朝向前方的帽，不必控制陷获区

本节只涉及一张物理壁，无须存在匹配体。取 \(n\in S^2\) 和 \(D\) 的任一 \(n\) 支撑点 \(y\)，给定固定 \(\eta>0\)，置
\[
 t=n\cdot(x-y)+\tfrac{\eta}{2}|x-y|^2,\qquad
 T=\nabla t,\qquad h=|T|^2 .
\]
设 \(A<B\) 固定，所有 \(T\cdot\nu_D<0\) 的壁点都满足 \(t\le A\)。取充分大的固定球，以下所有体积分均在球内的 \(X\) 中。

**局部引理。** 存在依赖以上固定参数的 \(\epsilon_1>0\)。若
\(\|q_D\|_{L^2(\{T\cdot\nu_D<0\})}\le e^{\epsilon_1 k}\)，则
\[
 \int_{t\ge B}\big(|U_D|^2+|\nabla U_D/k|^2\big)\,dx+
 \int_{\partial D\cap\{t\ge B\}}(T\cdot\nu_D)|q_D/k|^2dS\le C .
 \tag{3}
\]
无需在 \(T\cdot\nu_D\ge0\) 的壁上另设法导界。

取光滑非减函数 \(g=-1\) 于 \(t\le A\)，在 \(t\ge B\) 为零。设 \(0<\epsilon_0<1\) 为待选常数，记
\[
 f=\epsilon_0 k g(t),\qquad
 \lambda=f'(t),\quad\mu=f''(t),\quad\rho=f'''(t),\qquad
 v=e^f U_D,\qquad V=e^{2f}T.
\]
用散度为零的 Helmholtz 应力
\[
 S_{ij}=2\Re(\partial_i U_D\overline{\partial_j U_D})
          -\delta_{ij}(|\nabla U_D|^2-k^2|U_D|^2)
\]
与 \(V\) 配对。[大球 Cauchy 界](../../experiments/danus/signed-runs/round50-coupling/12d29493436ebd7c.md)给外球流量 \(O(k^2)\)，在内壁从流体向外取负的实体法向。令 \(\epsilon_1=\epsilon_0/2\)，则 \(T\cdot\nu_D<0\) 的不利项因 \(f=-\epsilon_0 k\) 总计有界，故
\[
 \int S:DV+\int_{\partial D} e^{2f}(T\cdot\nu_D)_+|q_D|^2\,dS
 \le C k^2 .                                                       \tag{4}
\]

写
\[
 H=\eta I+2\lambda T\otimes T,\qquad Q=3\eta+2\lambda h,\qquad
 DV=e^{2f}H,\quad\operatorname{div}V=e^{2f}Q.
\]
应力对角标量项由 \(\Delta |U_D|^2=2(|\nabla U_D|^2-k^2|U_D|^2)\) 分部两次，得到 \(-\tfrac12\int\Delta(\operatorname{div} V)|U_D|^2\)。内壁无边界项，外球上 \(\operatorname{div}V,\nabla\operatorname{div}V\) 分别为 \(O(k),O(k^2)\)，边项只花 \(O(k^2)\)。二次梯度项变成
\(2\int H(\nabla v-\lambda T v,\overline{\nabla v-\lambda T v})\)，再将交叉项分部一次。总计
\[
 \int S:DV=\int \left(2\eta|\nabla v|^2+4\lambda|T\cdot\nabla v|^2+
                  P|v|^2\right)+O(k^2),
\]
其中
\[
 \begin{aligned}
 P&=2\operatorname{div}(\lambda H T)+2\lambda^2 H(T,T)
          -\tfrac12 e^{-2f}\Delta(e^{2f}Q)\\
  &=2\eta\lambda^2 h+2\lambda\mu h^2-\rho h^2-8\eta\mu h-9\eta^2\lambda .
 \end{aligned}                                                     \tag{5}
\]
核算时用
\[
 \begin{aligned}
 \operatorname{div}(\lambda HT)&=3\eta^2\lambda+\eta\mu h+
                         4\lambda\mu h^2+10\eta\lambda^2 h,\\
 \nabla Q&=(2\mu h+4\eta\lambda)T,\qquad
 \Delta Q=2\rho h^2+14\eta\mu h+12\eta^2\lambda.
 \end{aligned}
\]
三次项恰好消掉。**不能扔掉 \(2\lambda\mu h^2\)**，因为 \(\mu\) 在过渡段可能为负。因此得到的下界为
\(P\ge-C(\epsilon_0^2 k^2+\epsilon_0 k)\)。由 Helmholtz 方程乘 \(e^{2f}\overline{U_D}\) 取实部，
\[
 \int|\nabla v|^2
     =\int(k^2+\lambda^2 h)|v|^2+O(k).
\]
先选小的 \(\epsilon_0\) 再令 \(k\) 充分大，可用 \(\eta\int|\nabla v|^2+O(k)\) 吸收 (5) 的负部。由 (4) 得 (3)。

若 \(\log(2+\|q_D\|_2)=o(k)\)，每组固定参数最终均可用此引理。若只知球内总场次指数增长，固定壁局部零迹 \(H^2\) 估计和迹定理也给法导次指数界。以下两处用到 (3)。

* 若 \(y\) 为严格二次支撑点，即 \(n\cdot(x-y)\le-a|x-y|^2\) 于 \(\bar D\)，\(a>0\)，取 \(0<\eta<2a\)。因 \(T\cdot\nu_D\) 在 \(y\) 近旁为正，其负部与 \(y\) 分离，可以取 \(A<B<0\)。故在每个固定大球内，与开半空间 \(n\cdot(x-y)>-b\) 相交的整个外域中有界，\(b>0\) 取固定小常数。
* 记 \(C=\operatorname{conv}\bar D\)。对 \(x\notin C\) 取严格分离方向 \(n\)，支撑点 \(y\)，再取 \(\eta>0\) 充分小，则 \(\max_{\bar D}t<A<B<t(x)\) 可行。有限覆盖使每个与 \(C\) 有正净距的固定紧集上都有 (3) 的能量界。

## 3　用凸包投影面积完成反射口径比较

若 (1) 或给定 \(M,L\) 时的扩展断言不成立，令指数为 \(1/j\)，选 \(k\ge j\) 使至少一个范数不超过 \(e^{k/j}\)。取子列 \(d\to d_0\)，有 \(\log(2+\|q_D\|_2)=o(k)\)，故第 2 节每一固定局部结论都可用。

**比较侧。** 当 \(O\) 凸，[第 50 轮一般凸比较体的证明](../../experiments/danus/signed-runs/round50-generic/c8a7e8e581d4b11a.md)给出 (2) 的上游高度与局部能量界。该步骤只需远大球估计，与 \(D\) 近壁场界无关。具体地，下游管约束给上游高度。若闭体不交，在 \(D\) 外的路径可沿略扩大的凸 \(O\) 平行面绕路，则全空间能拼成出射解，矛盾。取两闭体公共点 \(z\)，对 \(O\) 用 \((x-z)\cdot\nabla U_O+U_O\) 的实乘子，壁通量为非正。在远大球面上的流体部分，由两严格分离平面的公切方向可逃向无穷，故用 \(U_D\) 的大球估计即可。条件 (2) 下的非凸情形，在 \(B_L\) 外且 \(J\) 外同样能避开球和 \(J\)，也有 \(U_O=U_D\)。因此两类比较体在每个固定球的 \(J\) 外都有统一的归一能量界，且可采用[第 50 轮凸盖外局部试验](../../experiments/danus/signed-runs/round50-rigid-source/a1fd31e40a7718f5.md)。其中所需 \(D\) 的环带多项式界取在充分大的球上。

**参考侧的替代体源。** 对任意固定小 \(r>0\)，取平滑截断 \(\chi=0\) 于距 \(C\) 不超过 \(r/4\) 处，距 \(C\) 超过 \(r/2\) 时为一。将 \(V_r=\chi w_D\) 延零。记
\[
 g_r=-(\Delta+k^2)V_r.
\]
这是固定紧支体源，不涉及 \(D\) 上的法导。截断导数支撑与 \(C\) 有正净距，由 (3) 得
\[
     \|g_r\|_1\le C_r k,\qquad
     V_r=\frac{e^{ik|\cdot|}}{4\pi|\cdot|}*g_r .
\]
在凸包外足够远处 \(V_r=w_D\)，所以任一 \(r\) 都给出同一物理远场，远场积分中 \(-q_D\,dS\) 可改成 \(g_r\,dx\)。先按固定口径选 \(r\)，再令 \(k\) 增大。没有假设 \(C_r\) 在 \(r\downarrow0\) 一致。

记 \(P_\omega=I-\omega\otimes\omega\)。取
\(Q=P_{d_0}C=\operatorname{conv}(P_{d_0}\bar D)\)。
在[第 50 轮口径上界](../../experiments/danus/signed-runs/round50-budget/f521b3bcfa436c87.md)中，取横向截断在 \(Q\) 邻域等于一。选足够小的 \(r\)，使旋转后截断在 \(g_r\) 的整个投影上仍有固定余量。则 Fourier 展开重现前向点值，因其高阶项含截断的正阶导数，余项能压过 \(\|g_r\|_1\) 的多项式。光学恒等式仍对物理远场 \(f\) 成立，故避开前向的任意闭角区域的极限平方质量至多为 \(|Q|\)。这一步得到的是**凸包投影面积**，没有把原投影的空洞扣掉。

按相同的角算子证明，抽取有向直线 \((\omega,b)\)、\(b\in\omega^\perp,\ \omega\ne d_0\) 上的正测度 \(\mu_*\)，总质量至多 \(|Q|\)。对光滑紧支试验 \(F(\omega,b)\)，采用前驱的精确 Helmholtz 波
\[
 J_F(\omega,x)=(2\pi)^{-2}\int_{\omega^\perp}
   \widehat F(\omega,t)\beta(t/k)
 e^{-ik(\omega\sqrt{1-|t|^2/k^2}+t/k)\cdot x}\,dt ,
\]
其中变换用正号无因子，径向 \(\beta\) 在零附近为一，从半径 \(1/2\) 起为零。则
\[
 \int |F|^2\,d\mu_*=
 \lim (4\pi)^{-2}\int_{S^2}
      \left|\int J_F(\omega,x)g_r(x)\,dx\right|^2d\omega.
\]
在固定有界集内 \(J_F\) 提出 \(e^{-ik\omega\cdot x}\) 后首项为 \(F(\omega,P_\omega x)\)，可展开任意阶。

**为什么两侧还能读同一口径。** 对照[饱和证明](../../experiments/danus/signed-runs/round50-saturation/7b51d4cb734134c5.md)的前两步。

1. 用 \(p+V_r\) 在整根直线管测试，Helmholtz 源项为 \(-g_r\)。在远处正负端的截面上它等于 \(U_D\)，负端由避开入射方向和出射层势的非驻相任意阶小，横向口径外同样任意阶小。于是得到前驱相同的正端读数。若小直线管避开 \(J\)，改用 \(U_O\) 在同一管内测试就没有源，故读数趋零。若管从 \(J\) 的真顶片横截离开，则在该片上方用 \(U_O\) 读到壁积分。两种情况都只在远端要求等场。
2. 在严格迎波的严格二次支撑点 \(y\) 取 \(n=\nu_D(y)\) 和 \(v=d_0-2(d_0\cdot n)n\)。因 \(n\cdot v>0\)，从真实参考壁至正端的口径管、以及短反射试验所在的管，都能缩在 (3) 给的同一半空间。这里可用真实 \(U_D\)，其局部场与固定阶导数均有多项式界。短试验从邻近壁点以 \(-\omega+2(\omega\cdot\nu_D)\nu_D\) 发射，正端截断位于相应全局支撑面以外固定正距离。缩小 \(r\) 后 \(g_r\) 的支撑仍有一半分离余量，此处可改用 \(V_r\) 计算非驻相项。余项只需帽内真场和真法导的多项式界。因而得到与前驱相同的局部公式
\[
 \int |F|^2\,d\mu_*
   =\int_{\rm patch}
     |F(v_Y,P_{v_Y}Y)|^2\,|d_0\cdot\nu_D(Y)|\,dS_Y,\qquad
 v_Y=d_0-2(d_0\cdot\nu_D(Y))\nu_D(Y).
 \tag{6}
\]

**凸包面积已经足够。** 取 \(J\) 的局部闭凸极限 \(K\)。若这些集合逃离一切固定球，(6) 在一个非零口径与无源直线管给出矛盾，故有非空子列极限。令 \(Q_1=\overline{P_{d_0}K}\)。若 \(Q\not\subset Q_1\)，取严格分离的横向支撑法向附近、几乎掠切的严格迎波二次支撑法向。此种法向稠密，因为支撑函数几乎处处可微，且可避开 Gauss 映射临界值。法向足够近时反射线的一端由上游高度界避开 \(K\)，其余全部由横向缺口避开 \(K\)，与 (6) 矛盾。这里用到的支撑高度在 \(D\) 和 \(C\) 上完全相同。

\(K\) 的凹顶图在投影内点几乎处处可微，实际 \(J\) 顶图在这些点附近的梯度收敛由双侧割线得到。顶点为 \(O\) 真壁点。第 50 轮的短程试验给 (6) 左边支配换成极限顶图后的右边，主项与误差的内积趋零即可。因出射方向定出法向，而射线与该支撑面只交一点，推前映射单射。取可数局部覆盖得到
\[
 |Q|\le |\operatorname{int}Q_1|\le \mu_*(\text{全部})\le |Q|.
\]
故 \(Q_1=Q\)，\(\mu_*\) 就是 \(K\) 顶面上的水平面积按反射方向及位置推前的测度。**这不推出 \(P_{d_0}\bar D\) 自身凸。**

在每个严格迎波二次支撑小片上，记 \(D\) 的支撑点为 \(y(n)\)，\(c=-d_0\cdot n\)，\(v=d_0+2cn\)。与 (6) 对照，得到 \(K\) 的连续支撑选取 \(x(n)=y(n)+\tau v\)，\(\tau=(h_K-h_D)/c\)。对支撑高度的双侧差分得支撑唯一且 \(\mathrm d(c(h_K-h_D))=0\)。在切平面
\[
 \mathrm dx=\mathrm dy+
       \tau\left(2cI+\frac2c P_n d_0\otimes P_n d_0\right).
\]
由面积公式先得 \(\det\mathrm dx\ge\det\mathrm dy>0\)，再由局部可逆得到两者相等。故 \(\tau=0\)。这正是[第 50 轮局部行列式比较](round-fifty-aperture.md)的条件。于是 \(K\) 顶面与 \(D\) 局部相同，实际 \(J\) 顶面在紧内片 \(C^1\) 收敛。严格迎波方向的相应支撑高度也收敛，否则连接一个有界点和逃远的极大点，将在 \(K\) 中给出一条支撑高度不降的无穷射线。投影有界且上游高度有界使此射线只能沿 \(d_0\)，与严格迎波矛盾。

## 4　传播只需受控半空间，再用斜相位闭合

在一个严格迎波的严格二次支撑点 \(y\)，[第 45 轮第二项](../../experiments/danus/signed-runs/round45-rigidity/0f22026231117439.md)还曾在反射展开中用到参考体场的多项式界。这里也可局部处理。先固定充分大的观察球并留出余量，再用 (3) 在扩大球中得到开半空间 \(n\cdot(x-y)>-b\) 内的控制。

从 \(y\) 附近向后追踪任一广义折射线，直到稍越过观察球，都在这个受控区域。否则取趋向 \(y\) 的起点和收敛速度。若初始极限向内，首次碰撞趋向 \(y\)。若向外或相切，极限半直线的每个正时间点由严格二次支撑避开 \(\bar D\)，所以若有首次碰撞仍只能趋向 \(y\)。局部正曲率下掠触为严格绕射，横截反射后则由相应的全局支撑平面直接逃逸。故任一极限自由段均在 \(n\cdot(x-y)\ge0\) 内。取到固定观察球稍外的紧时间段，得到所称结论。

因此[第 11 轮第 4.2 节](round-eleven-reach.md#42局部误差为什么可以微分到实壁)的倍增频率提升
\(\sum_j k_j^{-N}e^{-ik_jt}U_{D,j}(x)\)
只需在这个开时空区域定义。每个固定阶估计来自 (3) 和局部壁椭圆估计。在远观察球上，出射方向的波前检验可用 \(V_r=w_D\) 和多项式质量的 \(g_r\)，由通常的相位梯度分离排除入射动量。回追路径均在上述区域，故其余直接波、反射波、零迹误差的传播和时间抽取步骤不变。在更小横截短管内得到直达与反射展开，真实误差在壁上达到 \(C^1\) 任意幂小。

第 3 节给第 45 轮所需的中心和四个辅助法向支撑高度上界。其余步骤只用上述局部展开、实际匹配和解析穿壁，故一块固定小片上有实解析性、与 \(\bar O\) 的距离超过 \(b_k=(\log k/k)^{2/3}\)、中心支撑高度退距超过 \(b_k\) 及
\[
 \frac{q_D}{-2ik}=(-d\cdot\nu_D)p+O(k^{-1}).
\]
在以 \(-d\) 为竖轴的盘上取 \(D,J\) 的顶图 \(g,h\)，中心方向支撑保证 \(H=g-h\) 在中心为正，距离与连通性给整盘 \(H\ge b_k\)，第 3 节给 \(H\to0\) 于 \(C^1\)。

最后套用[第 50 轮斜相位证明的第 2–5 步](../../experiments/danus/signed-runs/round50-oblique/fe0b6736d2d5e070.md)。这几步在真实夹层内都只测试 \(U_O\)，其能量已由 (2) 或凸体估计控制。局部压力比较、短程试验和夹层 Green 公式只再使用上壁的法导展开。具体而言，记 \(A\) 为一小盘上 \(H\) 的积分，\(l=A^{.005}\)。大截断给
\(\int(1-\cos(k\delta))\le CA/l\)，其中 \(\delta\) 是下壁入射相位与上壁发出反射相位的差。小截断用
\[
 \nabla\delta=k^{-1}\nabla\sin(k\delta)
             +(1-\cos(k\delta))\nabla\delta
\]
把切向余量降到 \(o(A)\)。于是散度项有正的 \(A\) 阶下界，与非负壁项相加却须为 \(o(A)\)，矛盾。该矛盾否定了本节前的次指数反例列，给出 (1) 中统一的正指数。

## 5　无需排除陷获的全方向频率窗

本节对固定 \(D\) 与所有光滑凸比较体陈述，不再要求真实场上界。保留第 1 节的固定壁传播输入。

### 5.1　一个实向量命中全部人工截断

另记
\[
 C_D=\{(1-s)x+sy:x,y\in\bar D,\ 0\le s\le1\}.
\]
这里是所有闭弦的并，可能小于第 3 节的凸包。任意预先固定有界开邻域 \(N\supset C_D\cap\bar X\)。存在 \(c>0,k_0\)，仅依赖 \(D,N\)，在任一 \(k\ge k_0\) 的匹配下，对**每一个**有界开集 \(B\supseteq N\)，\(B\cap X\) 上的 Dirichlet Laplacian 都必须有特征值属于
\[
                 [k^2-e^{-ck},\,k^2+e^{-ck}] .                      \tag{7}
\]
更强地，有同一个实单位向量支撑于 \(N\) 内的紧集，限制、正交投影至此窗、再延零后与原向量的二范数之差至多 \(e^{-ck}\)。此向量为真实总场的一份实相乘固定截断后归一化。这里未得到两份同时独立的实相。

先取充分大固定 \(R\)，使第 2 节所引大球出射估计在半径 \(R\) 及以外都成立。设
\[
 M_D=\|U_D\|_{L^2(B_R\cap X)}>e^{\epsilon k},\qquad u=U_D/M_D
\]
并在实部、虚部中取 \(v\) 使其球内范数至少 \(1/\sqrt2\)。

若 \(N\supset\bar B_{R+2}\)，可直接取 \(c=\epsilon/4\)。选实光滑截断 \(\chi=1\) 于 \(B_R\)，紧支于 \(B_{R+1}\)。则 \(\chi v\) 在任一截断区域上都属 Dirichlet 算子的定义域，因它在人工边界附近为零，在物理壁上零迹且分布拉普拉斯在 \(L^2\) 中。由外环带上的固定大球估计，
\[
  \|(-\Delta-k^2)(\chi v)\|_2\le C(1+k)e^{-\epsilon k}.
\]
故归一化后，谱定理给窗外范数至多 \(C'(1+k)e^{-(\epsilon-c)k}\le e^{-ck}\)。任意有界开域都可延零至更大立方体，Dirichlet 预解算子紧，非零投影必给特征值。

一般的 \(N\) 使用[第 31 轮弦集局部化的证明](../../experiments/danus/signed-runs/round31-window/0ec0fd412d51d067.md)。该前驱定理针对固定两体，此处只在固定的 \(D\) 上核查局部化输入，不能直接用其两体常数。归一法导 \(q_D/M_D\) 的 \(L^1\) 范数至多多项式，来自固定球内局部椭圆估计。原物理远场的球面 \(L^2\) 范数一致有界。归一化出射与入射单层作用于同一归一法导的差，由核的球面平均等于归一远场的 Herglotz 积分乘 \(O(k)\)。因此在每个固定外域紧集上，两种符号的负单层都能代表 \(u\)，误差为 \(e^{-\epsilon k}\) 乘固定多项式。

在 \(X\setminus C_D\) 内的固定紧集上，任给 \(x,\xi\)，两种符号至少一种满足
\[
 \inf_{y\in\partial D}\left|\pm\frac{x-y}{|x-y|}-\xi\right|\ge b>0 .
\]
否则紧性给出从 \(x\) 出发的两相反射线都击中 \(\bar D\)，矛盾。对 \(|\xi|\le2\)，以 \(e^{-k|z-x|^2}\) 乘小球截断局部化 \(u(z)\)，对 \(k\xi\) 作 Fourier 积分。选择上述辐射号，每个 \(y\) 有一个坐标方向使相位导数模有统一正下界。在固定小立方体内沿该坐标作小的复平移，距离平方根解析，分离余量使相位获得一次于平移量的指数衰减，高斯只损失二次量。竖边及立方体外有高斯指数衰减。对 \(|\xi|>2\) 可直接用出射单层及精确入射项，仍有一致的指数界。另在实轴分部十次得多项式乘 \((1+|\xi|)^{-10}\)，两界取几何平均后 Fourier 反演得紧集上 \(|u|\le C e^{-a k}\)，其中 \(a>0\)。

所以可取 \(\chi\) 紧支于 \(N\cap B_R\)，在 \(C_D\cap\bar X\) 邻域为一。其导数支撑在 \(X\) 内的部分与弦集分离，Caccioppoli 给出同样的指数梯度界，缩小指数即可。于是 \(\|\chi v\|\ge1/2\)，归一化残差至多 \(e^{-a' k}\)，取 \(c=a'/3\) 作同一谱投影即得 (7)。

### 5.2　一次谱计算排除全部方向

固定上述任一 \(B\subset(-L,L)^3\)，记 \(\lambda_j\) 为 \(B\cap X\) 的 Dirichlet 特征值，计重数。对大 \(K\)，把 \([K,2K]\) 内**任意方向与任意不同光滑凸体**可能匹配的所有波数合起来，仍包含于
\[
 \bigcup_{K-1\le\sqrt{\lambda_j}\le2K+1}
 \left[\sqrt{\lambda_j}-\frac{e^{-cK}}K,\
       \sqrt{\lambda_j}+\frac{e^{-cK}}K\right].                     \tag{8}
\]
这是 (7) 分解平方差的结果。由极小极大原理及边长 \(2L\) 的立方体谱，区间数至多
\(\big(2L(2K+1)/\pi\big)^3\)，总长度至多
\(2\big(2L(2K+1)/\pi\big)^3 e^{-cK}/K=O_L(K^2e^{-cK})\)。
这里给出的是窗口公式，未计算具体几何的正指数或起始波数。落入窗口只是必要条件。

再固定任意 \(k_j\to\infty\)，满足某个 \(\alpha>0\) 下 \(k_j\ge c_0 j^\alpha\)。除去 Hausdorff 维数为零的尺度集合，任意 \(t>0\) 的参考体 \(tD\) 在这些频率上，充分靠后都同时对全部方向、全部不同光滑凸比较体唯一。因为缩放把匹配变为 \(D\) 在 \(t k_j\) 的匹配，对任意固定紧区间 \(t\in[a,b]\subset(0,\infty)\)，有限个二进频段覆盖 \([a k_j,b k_j]\)。(8) 除以 \(k_j\)，得到 \(O_{a,b}(k_j^3)\) 个半径 \(O_{a,b}(e^{-ca k_j}/k_j^2)\) 的区间。对任意 \(s>0\)，各区间直径的 \(s\) 次幂对全部 \(j\) 求和收敛，故上极限集合的 \(s\) 维 Hausdorff 测度为零。最后用可数紧区间穷尽正半轴。此处须预先选定频率列，不是同时排除所有连续频率。

### 5.3　增加极点输入后的真实出射约束

本小节**另加**[第 44 轮出射预解算子输入](../../experiments/danus/signed-runs/round44-lift/5bcc184273d9d049.md)。设在 \(X\) 上的 Dirichlet 预解算子 \((-\Delta_X-z^2)^{-1}\) 从 \(B_R\cap X\) 延零输入并限制输出回此球，所得 \(L(z)\) 在正实轴附近亚纯延拓，主部有限秩，在实轴及上侧局部无极点。对大 \(k\)，距离 \(k\) 小于 1 的极点数至多 \(k^C\)。对每个固定 \(A>0\)，在 \(|z-k|\le1/2\) 且距所有极点至少 \(e^{-(A+2)k}\) 时有 \(\log^+\|L(z)\|\le k^{C_A}\)。

取 \(A=\epsilon\)，\(r=e^{-\epsilon k}\)。前驱给 \(U_D,\bar U_D\) 与圆盘 \(|z-k|\le r\) 内所有 Laurent 主部系数像的同一复线性和之距离，均至多 \(C k^m e^{\epsilon k/2}\)。用的仍是原远场有界。取上述实相并除以它的球内二范数，得到一条实单位向量与此复空间的距离至多 \(e^{-\epsilon k/3}\)。所以该圆盘必须含真实出射极点。此结论只检查固定 \(D\)，与选用什么人工截断无关。(7) 和 (8) 不需要本小节的附加输入。

## 6　核验与限度

| 内容 | Danus 事实 | 独立审稿 | 回执 |
|---|---|---|---|
| 指数权下的局部能量 | [567058a88a865cfc](../../experiments/danus/signed-runs/round51-rigid-weight/567058a88a865cfc.md) | [a6b4cb0916ed8486](../../experiments/danus/signed-runs/round51-rigid-weight/verification.json) | [记录](../../experiments/danus/signed-runs/round51-rigid-weight/receipt.json) |
| 全方向正指数门槛 | [b42b89325e7c23db](../../experiments/danus/signed-runs/round51-rigid/b42b89325e7c23db.md) | [95a946388acf3710](../../experiments/danus/signed-runs/round51-rigid/verification.json) | [记录](../../experiments/danus/signed-runs/round51-rigid/receipt.json) |
| 频率窗、尺度集与有条件的真实出射极点 | [5b9b7a1415ef9de3](../../experiments/danus/signed-runs/round51-rigid-window/5b9b7a1415ef9de3.md) | [46d5e6bf5181e493](../../experiments/danus/signed-runs/round51-rigid-window/verification.json) | [记录](../../experiments/danus/signed-runs/round51-rigid-window/receipt.json) |

以上均经一次独立 Danus 数学文本审稿，未作 Lean 内核验证。第 2 节没有假设整体传播或非陷获。第 3 节使用凸包投影的面积上界，足以恢复严格支撑片，无法据此推出原投影凸。指数权不能随意加大，式 (5) 的 \(2\lambda\mu h^2\) 项限制可吸收的指数。第 5 节给出任意陷获固定参考体与所有光滑凸体比较时的无场界排除，但窗口内的高频、一般非凸比较体及固定低频原题尚未解决。
