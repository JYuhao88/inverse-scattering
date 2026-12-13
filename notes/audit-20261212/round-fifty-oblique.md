# 第五十轮　斜入射相位与任意迎波支撑片上的矛盾

[总报告](round-fifty.md) · [出射能量和支撑恢复](round-fifty-aperture.md) · [全方向原稿](../../experiments/danus/signed-runs/round50-oblique/fe0b6736d2d5e070.md) · [审稿记录](../../experiments/danus/signed-runs/round50-oblique/verification.json)

## 1　定理

固定非空、有界、连通、光滑 \(D\subset\mathbb R^3\)，外域连通。任取固定开球 \(B_R\supset\bar D\) 与 \(M>0\)。在下述传播法则下，对满足
\[
 \|U_D\|_{L^2(B_R\setminus\bar D)}\le k^M
\]
的实验，存在 \(k_0(D,R,M)\)，使任意 \(k\ge k_0\)、任意单个实单位方向 \(d\)，均不存在不同的有界光滑凸域 \(O\) 与 \(D\) 同测。若 \(D\) 弱星形，即某 \(z\in\bar D\) 使 \((X-z)\cdot\nu_D\ge0\) 在整壁成立，可省去场界，阈值只依赖 \(D\)。这里使用同一 \(p=e^{ikd\cdot X}\)，两次总场各自零 Dirichlet 迹，散射修正满足 Sommerfeld 条件，全部观察方向的复远场相同。比较体逐个有界即可。

更一般地，比较体也可为非凸，只需满足原题的光滑性、连通性与外域连通性。排除 \(k\to\infty\) 的同测序列时，只用下列三个条件。
* \(J=\bar O+[0,\infty)d\) 是凸集，即沿入射线从迎波面起向下游补齐所得的闭集凸。
* \(\sup_J(-d\cdot X)\) 有统一上界。
* 每个固定球内且在 \(J\) 外，\(\|U_O\|_2+\|\nabla U_O/k\|_2\) 一致有界。

当 \(O\) 凸时，[下游管约束](round-fifty-coupling.md)给出第二项。两体闭包必相交，否则在参考体外绕凸比较体的小平行体走即可证明共同外域连通，Rellich 后两个散射修正拼成整个出射解，必为零，与非零入射矛盾。取共同点 \(z\)，在 \(O\) 外用实乘子 \((X-z)\cdot\nabla U_O+U_O\)，实体壁的流体侧通量为 \(-(X-z)\cdot\nu_O|q_O|^2\le0\)。足够大固定球的外边界流体部分可用参考场替换，因在该球外且在 \(O\) 外有同时避开两凸集的逃逸射线。由[大球 Cauchy 估计](../../experiments/danus/signed-runs/round50-coupling/12d29493436ebd7c.md)控制通量，便有第三项。若 \(O\) 弱星形且在固定球内，[第 6 轮乘子](round-six-star.md)也自动给出后两项。

**传播输入**只用于 \(D\)。对光滑固定壁上零迹、局部 \(H^1\)、波动算子右端光滑达壁的分布解，能量 \(b\) 波前位于压缩特征集并沿极大广义折射线双向传播。内点自由传播，横截时镜面反射且保持时间频率和切向动量，严格绕射点沿自由线，贴壁区间按边界测地线。无该波前则各阶时间和切向导数局部在 \(H^1\)。见 [Vasy 定理 8.1](https://virtualmath1.stanford.edu/~andras/psmcrrb.pdf#page=49) 与[第 11 轮核对](round-eleven-reach.md)。本文不重证外部传播定理。

## 2　找到一处两张图都能用的壁片

假设同测，取子列 \(d\to d_0\)。选任意严格迎波且有严格二次支撑的固定法向 \(n\)，即 \(c_*=-d_0\cdot n>0\) 且某支撑点 \(Y_0\) 有 \(n\cdot(X-Y_0)\le-a|X-Y_0|^2\) 于 \(\bar D\)，\(a>0\)。这种法向在开迎波半球内稠密。全篇不要求 \(n=-d_0\)。

由[支撑恢复](round-fifty-aperture.md)，局部极限 \(K\) 在 \(Y_0\) 附近与参考体共用严格正曲率顶图。在附近各严格迎波法向，实际 \(J\) 的高度趋于 \(K\) 的相应支撑高度。否则取逃远的支撑点，通过连接一个有界点得到 \(K\) 的无穷射线。有界投影和上游高度迫使该射线沿 \(d_0\)，与迎波法向的支撑高度有下界冲突。

现可对固定 \(n\) 用[第 45 轮第 (ii) 项](../../experiments/danus/signed-runs/round45-rigidity/0f22026231117439.md)，四个辅助法向均可落在上述小片内。该结果给出小片上的解析性、与 \(\bar O\) 的距离下界 \(b_k=(\log k/k)^{2/3}\)，以及 \(h_D(n)-h_O(n)>b_k\)。该文证明在此严格支撑片上的反射展开还给出 \(q_D/(-2ik)=cp+O(k^{-1})\)，其中 \(q_E\) 为总场沿实体外法向的导数，\(c=-d\cdot\nu_D\)。

以 \(Y_0\) 为原点，\(e=-d\) 为竖直方向，绝对相位不变。顶图为 \(z=g(u),h(u)\)，分别属于 \(D,J\)。由[支撑恢复第 4 节](round-fifty-aperture.md)，后者亦为 \(O\) 的真壁，且 \(H=g-h\to0\) 于固定小盘的 \(C^1\)。**补足符号检查**，距离只给出 \(|H|\ge b_k\)。在 \(u=0\) 处，\(Y_0\) 与 \(O\) 顶点的 \(n\) 高度差为 \(H(0)(e\cdot n)\ge b_k\)，故 \(H(0)>0\)，由整盘连通得 \(H\ge b_k\)。这是对[先前中心版](../../experiments/danus/signed-runs/round50-support/f8db1274cdd57b6e.md)省写步骤的补证。

以下记 \(G=-g,\ m=c(-\nabla g,1),\ c=(1+|\nabla g|^2)^{-1/2}\)，\(Q=q_O/(-2ik)\)。\(\nabla^2G\) 一致正定。斜率有界，需要小斜率时改用 \(n\) 为竖轴的图。两图面积可比。在间隙 \(h<z<g\) 内，\(U=U_O\) 两壁为零，上壁法导就是 \(q_D\)，因为其上方竖线通至无穷，可用 Rellich 与连续延拓。

## 3　用相邻小盘控制局部误差

存在留在固定小区间内的正半径 \(r\)，使
\[
 A=\int_{|u|<r}H\,du,\qquad l=A^{.005},\qquad
 \int_{|u|<r+10l}H\,du\le 2A .
\]
从小固定半径 \(r_0\) 开始，每次失败则半径增 \(10l\)，质量至少翻倍。增量之和由几何级数控制为总盘质量的 \(.005\) 次幂乘常数，趋于零，故会在 \(2r_0\) 以前停下。记 \(B_j\) 为半径 \(r+jl\) 的水平盘，\(A=o(1),\ A\ge c_1 b_k,\ k^{-1}\le C A^{1.5}\)。

因 \(h\) 凹，\(\nabla^2 H\ge-CI\)。在 \(B_9\) 各点取顺梯度半盘，半径 \(\min(\epsilon\sqrt H,l)\)。其上厚度不低于中心一半。若截到 \(l\)，则 \(A\ge c_2 l^4\)，不可能。故
\[
 \sup_{B_9}H\le C\sqrt A,\qquad \sup_{B_8}|\nabla H|\le C A^{.25}.
\]
第二式沿梯度走 \(A^{.25}\) 得到。相邻盘之间的光滑截断取值在 \([0,1]\)，各固定正幂的 \(j\) 阶导数均控制在 \(C_jl^{-j}\)。

在 \(B_6\) 上为一、支于 \(B_7\) 的截断记为 \(\theta\)。目标是
\[
 \|Q-cp\|_{L^2(\text{下壁在 }B_6\text{ 的部分})}\le C A^{.23}. \tag{1}
\]
由[盖体外局部测试](../../experiments/danus/signed-runs/round50-rigid-source/a1fd31e40a7718f5.md)有 \(\|Q\|_2\le C\)。在真实间隙用散度为零的应力
\(S_{ij}=2\operatorname{Re}(\partial_iU\overline{\partial_jU})-\delta_{ij}(|\nabla U|^2-k^2|U|^2)\)。
对于二阶以内导数 \(O(l^{-2})\) 的局部乘子 \(V\)，
\[
 \int_D V\cdot m\,|q_D/k|^2 dS-\int_O V\cdot\nu_O\,|q_O/k|^2 dS
 =2\operatorname{Re}\int_{\rm gap}\sum_{ij}k^{-2}
 \partial_iU\overline{\partial_jU}\partial_i V_j+O(k^{-1}l^{-2}).
\]
左侧仅局部顶图。标量项利用两壁零迹分部给所列误差。

* 取 \(V=\theta^{.7}(z-g)m\)，把 \(m\) 沿竖直线延拓。主项为 \(2\int\theta^{.7}|m\cdot\nabla U/k|^2/c\)，其余系数和边界通量至多 \(C\sqrt A/l=CA^{.495}\)，故主项亦为此阶。
* 取 \(V=\theta^{.8}m\)。切向二次项由正曲率控制，混合系数为 \(O(\theta^{.75}/l)\)。Young 不等式使负部代价至多前一步的主项乘 \(C/l^2\)。用 \(1-m\cdot\nu_O=O(|\nabla H|^2)\)，得
\[
 \int_O\theta^{.8}|Q|^2dS\le\int_D\theta^{.8}c^2dS+O(A^{.485}).
\]
右边可换成下壁同一加权面积，展开图面积因子，线性部分分部花费 \(O(\sqrt A/l)\)，二阶项用梯度上界。
* 在下壁上方用测试 \(\theta^{.8}c\bar p\)，在高于整个 \(J\) 的固定带内截断。水平残差 \(O(l^{-2})\)。高带中用[盖体外源](round-fifty-rigidity.md)的固定尺度版本，源在该带下方，合相位的竖直导数至少一。竖直分部不打到水平权，故高带散射误差任意阶小。由 Green 公式
\[
 \int_O\theta^{.8} c Q\bar p\,dS=\int\theta^{.8}c\,du+O(k^{-1}l^{-2}).
\]
结合前两项展开平方得到 (1)。

## 4　保留反射相位差

令 \(Y(y)=(y,g(y)),\ v=d+2cm,\ X=Y(y)+tv(y)\)，\(\psi=d\cdot Y+t\)，\(\nabla\psi=v\)。短程反射坐标一致可逆。令 \(A_0\) 满足 \(2v\cdot\nabla A_0+A_0\operatorname{div}v=0\)，上壁值为一。取两种截断 \(\phi\)，小截断在 \(B_0\) 为一、支于 \(B_1\)，大截断在 \(B_2\) 为一、支于 \(B_3\)。均令
\[
 a=A_0\phi(y),\qquad F=a(v-d),\qquad
 \delta(u)=d\cdot X-\psi(X)\quad\text{于 }X=(u,h(u)).
\]
间隙内 \(t\le0,\ |t|+|y-u|\le C H(u)\)。沿射线相对顶图的高度导数在上壁为一，因为 \(v_z-\nabla g\cdot v_{\rm hor}=1\)。间隙内支撑落在 \(B_4\)，由 \(O(\sqrt A)=o(l)\) 和横截性可知。

对两张实际顶图 \(E=D,O\)，有
\[
 \int_E q_E a e^{-ik\psi}dS
 =ik\int_E a(d-v)\cdot\nu_E\, e^{ik(d\cdot X-\psi)}dS+o(kA).\tag{2}
\]
参考壁直接用法导展开。下壁转到以 \(n\) 为竖轴的小斜率图，用[短程公式](../../experiments/danus/signed-runs/round50-rigid-source/a1fd31e40a7718f5.md)，尺度 \(s=k^{-.999},\ L=ks\)。先将振幅乘 \(l\)，其 \(j\ge1\) 阶导数 \(O_j(l^{1-j})\) 满足 \(O_j(s^{1-j})\) 要求。公式中壁值及除以 \(k\) 的导数误差还原后均为 \(O(LB/l)\)。其中 \(B\) 为平滑图误差，有
\[
 \int B\le Cs,\qquad B\le C(s+\operatorname{osc}_{Cs}\text{图梯度}).
\]
局部权版本把误差支撑限制在 \(B_5\) 上方。两个图坐标双 Lipschitz，斜率是相应法向的光滑函数，故在支撑上 \(B\le C(s+A^{.25})\)。用 (1) 分开 \(cp\) 与 \(Q-cp\)，(2) 的误差除以 \(k\) 后至多
\[
 O(k^{-5}/l)+C\frac L l\left(s+A^{.23}\sqrt{s A^{.25}}\right)=o(A).
\]
最紧的一项是 \(k^{-.4985}A^{.350}=O(A^{1.09775})\)。

直接在间隙中以 \(U\) 和 \(ae^{-ik\psi}\) 用 Green 公式。仅余 \(e^{-ik\psi}\Delta a\) 体积残差，两张壁配对差为 \(O(l^{-2})=o(kA)\)。将 (2) 除以 \(-ik\) 取实部并用散度定理，
\[
 \int_{\rm gap}\operatorname{div}F+
 \int_O F\cdot\nu_O\,\big(1-\cos(k\delta)\big)dS=o(A).\tag{3}
\]
两法向接近保证壁项非负。上壁相位差为零，竖直导数为 \(-2c^2\)，故
\[
 \delta=2c^2H+O(H^2),\qquad |\nabla\delta|\le C A^{.25}\quad\text{在 }B_6 .
\]
对大截断，\(F\cdot\nu_O\) 在 \(B_1\) 有固定正下界，而 \(|\operatorname{div}F|\le C/l\)，支撑内间隙体积 \(O(A)\)。因此
\[
 \int_{B_1}(1-\cos(k\delta))\,du\le C A/l.\tag{4}
\]

## 5　斜入射的关键一步

改用小截断。上壁 \(\operatorname{div}(A_0(v-d))=-(v+d)\cdot\nabla A_0=0\)，因为 \(v+d\) 切于上壁。沿 \(d\) 微分标记得 \(D_Xy[d]=v_{\rm hor}=2c^2\nabla G\)，沿 \(v\) 微分为零。于是
\[
 \operatorname{div}F\big|_D=-2c^2\nabla G\cdot\nabla\phi .
\]
竖直变化代价为 \(O(H/l^2)\)。用 \(\int_{B_4}H^2=O(A^{1.5})\)，有
\[
 \int_{\rm gap}\operatorname{div}F
 =-\int\delta\,\nabla G\cdot\nabla\phi\,du+o(A)
 =\int\phi\delta\,\Delta G\,du+
   \int\phi\nabla G\cdot\nabla\delta\,du+o(A).
\]
第一项至少 \(c_3 A\)，因为 \(\Delta G>0\) 有统一余量，\(\delta\ge c_4H\)，且 \(\phi\) 在 \(B_0\) 上为一。第二项无法直接定号。使用精确恒等式
\[
 \nabla\delta=k^{-1}\nabla\sin(k\delta)+(1-\cos(k\delta))\nabla\delta.
\]
前一项分部，后一项用 (4) 和梯度上界，得
\[
 \left|\int\phi\nabla G\cdot\nabla\delta\,du\right|
 \le C\big((kl)^{-1}+A^{.25}A/l\big)=o(A).
\]
故 (3) 中第一项有严格正的主项，第二项非负，矛盾。无需决定 \(k\delta\) 靠近哪个整周，也无需让入射方向正对壁面。任意高频同测序列都能取到上述方向极限与支撑片，故频率阈值对全体方向统一。

**核验边界。** 本篇定理通过 Danus 文字审稿。独立代理检查了固定法向的厚度符号、旋转图、缩小支撑时的导数损失、两次截断和相位分部。局部压力、反射测试和波前传播均未做 Lean 形式化。
