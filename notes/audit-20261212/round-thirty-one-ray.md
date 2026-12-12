# 第三十一轮　投影完全重叠时的反射线和公共远场代价

[上轮双向波束](round-thirty-beam.md) · [本轮谱推论](round-thirty-one-window.md) · [本轮主报告](round-thirty-one.md)

## 1　结论

固定两个不同的非空有界连通三维光滑域，各自外域连通。记 \(G\) 为两闭体之外的无界分支，\(K=\mathbb R^3\setminus G\)。一次匹配指固定 \(k>0\) 和实单位 \(d\)，同一 \(P=e^{ikd\cdot x}\) 入射，声软零总场迹，散射修正 Sommerfeld 出射，全方向复远场相同，记为 \(A\)。各体从实体指向流体的总场法导为 \(q_D\)。不预设匹配存在。

给定 \(d_0\)，取任一平行 \(d_0\) 的联合支撑平面，在其上任选一条平行于 \(d_0\) 且遇到闭体的直线。沿 \(d_0\) 第一接触点所在体称为 \(O\)，另一体称为 \(I\)。这是局部命名，不假定哪一个包含另一个。定义
\[
 \begin{split}
 T&=\inf_{\mu}\|\mu\|_{\rm TV}, \qquad
  \operatorname{supp}\mu\subset K,\qquad
  -\frac1{4\pi}\int e^{-ik\omega\cdot y}\,d\mu(y)=A(\omega)
       \quad(\omega\in S^2),\\
 m_D(a)&=\int_{\partial D}|\Re(aq_D)|\,dS,\qquad |a|=1 .
 \end{split}
\]
这里允许有限复测度。各体的 \(q_D\,dS\) 以及 \(G\) 的公开壁源都可用。在 \(d_0\) 的一个邻域内，充分高频的一切匹配满足
\[
 \boxed{\ \|q_I\|_1\ge e^{ck},\qquad T+\min_{|a|=1}m_I(a)\ge e^{ck}.\ }       \tag{1}
\]
进一步，对所有单位 \(a,b\in\mathbb C\)，
\[
        |\Im(\bar a b)|\le2e^{-ck}\big(m_I(a)+m_O(b)\big).               \tag{2}
\]
若两体各有一个法导次指数增长的实相，二者的无向相位必须指数接近。若 \(T\) 次指数增长，\(I\) 的每个实相都指数大。这个 \(T\) 可能小于任何一个具体壁源的代价。式 (1) 容许完全相同的两个横向投影。

## 2　方向任意时怎样选直线

[可达相切定理](../../experiments/danus/single-wave-uniqueness/first-results/bc4270826eed634a.md)排除两体在同一支撑点相切。过首个接触点的上游闭半线与 \(\bar I\) 正距离分离。该点附近的壁片从流体侧可达无穷，故由 Rellich 和延拓，\(I\) 总场在这片壁上为零。只要有一次匹配，该次的总场在此实解析，梯度非零点在壁上相对开且稠密，否则零 Cauchy 数据强制零解。于是片上有稠密开集是解析壁图。

取 \(s\) 轴沿 \(d_0\)，高度轴沿支撑法向 \(n\)，另一横坐标记 \(z\)，首点为原点。写上壁图为 \(h=f(s,z)\le0\)。有
\[
                f(s,0)=-C s^m+O(s^{m+1}),\qquad m\ge2\ \text{偶},\quad C>0 .
\]
否则 \(I\) 总场沿线无限阶为零，解析延拓至上游无穷将与入射模一矛盾。仅需整条上游半线避开 \(I\)。

将首个试验点 \(Y\) 取在 \(s=-t,z=0\)，固定足够小的 \(t>0\)。记 \(a_0=mCt^{m-1}\)，\(R_Yu=u-2(u\cdot\nu_Y)\nu_Y\)。令 \(v=R_Yd_0\)。沿 \(v\) 把 \(s\) 方向速度归一，得到横向与高度斜率
\[
           W=-f_z V,\qquad V=\frac{2f_s}{1-f_s^2+f_z^2},
           \qquad V=(2+o(1))a_0,\quad W=O(a_0t).
\]
向前约 \(t/(2m)\) 即越过支撑平面，此前壁面上升率至多 \((1+o(1))a_0\)。向后整段依靠上游分离避开 \(I\)。普通入射线可能在下游命中 \(I\)，新反射线两端都不会。

沿这条线往回走到 \(s=-bt\)，直线高度减壁图高度再除以 \(Ct^m\)，连同固定有界区间的导数趋于
\[
                   F(b)=b^m-1-2m(b-1).
\]
横向位移 \(O(a_0t^2)\) 贡献的高度误差为 \(O(a_0t^3)\)。\(F\) 在 \(b>1\) 只有一根 \(B\)，且 \(B^{m-1}>2\)。故从 \(Y\) 反向入体，再在 \(b(t)=B+O(t)\) 处横截出体，称为 \(Z\)。更远处没有额外交点。事实上，对 \(Lt\le |s|\le\delta,\ s<0\)，直线高度至少 \(-C'(t^m+a_0|s|)\)，壁高至多 \(-(C/2)|s|^m+O(a_0t|s|^2)\)，先取 \(L\) 大再取 \(\delta,t\) 小。再远则用上游无接触的紧性。

从 \(Z\) 反射 \(v\)，新高度斜率为 \((2B^{m-1}-2+o(1))a_0\)，大于局部壁图的上升率 \((B^{m-1}+o(1))a_0\)。它在 \(s\) 增量
\[
       \left[\frac{B^m}{m(2B^{m-1}-2)}+o(1)\right]t<Bt
\]
内越过支撑平面。因此沿该方向逃逸，且不平行 \(d_0\)。从 \(Y\) 反射 \(-v\) 则正好变成 \(-d_0\)，同样逃逸。所有这些射线离壁后都在 \(G\) 内。

还要使两端同时处于解析片。给定入射方向，\(Y\mapsto Z\) 是局部微分同胚。在 \(z=0\)，第二点水平坐标为 \(s'=-t b(t)\)、\(z'=-(b(t)-1)tW\)。光滑 Taylor 除法和根的单性给出 \(\partial_t s'=-B+O(t),\partial_t z'=O(a_0t)\)。将
\[
             f(s',z+(s'+t)W)=f(-t,z)+(s'+t)V
\]
对 \(z\) 微分，\(\partial_zs'\) 的系数为 \((B^{m-1}-2+o(1))a_0\)，其余项 \(O(t)\)，故 \(\partial_z s'=O(t/a_0)\)，\(\partial_z z'=1+O(t)\)。行列式非零。略动 \(Y\) 使两点同时在稠密解析部分，固定该 \(Y\)，对邻近 \(d\) 用 \(v=R_Yd\)，各严格余量保留。

[Danus 几何事实 b11911f331b51bd3](../../experiments/danus/signed-runs/round31-ray/b11911f331b51bd3.md) · [审稿](../../experiments/danus/signed-runs/round31-ray/verification.json)。[Lean](../../InverseScattering/SpecularPhase.lean)给出任意整数接触阶的严格割线比较与第二交点的斜率差。

## 3　只在公共外域内使用代表源

任取 \(T\) 定义中的 \(\mu\)，\(M=\|\mu\|_{\rm TV}\)。令 \(S=\Phi_k*\mu\)，出射核为 \(e^{ik|x|}/(4\pi|x|)\)。只在 \(G\) 中由远场恢复 \(U=P-S\)，其中 \(U\) 是共同实际总场。未要求空腔或实体内部也相等。

令 \(u=v,-v\) 分别定向。两束均以 \(Y\) 为原点，\(x-Y=p+su\)，取[上轮的归一化整波束](round-thirty-beam.md)
\[
 H_u=\frac{k^2}{4\pi^2}\int_{S^2}\chi_u(\omega)
      e^{ik\omega\cdot(x-Y)-k(1+\omega\cdot u)}\,dS_\omega,\qquad H_{-v}=\bar H_v .
\]
角截断取在 \(-u\) 附近的反足小帽并在极点附近为一。固定有界的纵坐标上，离轴正距离的波束及各固定阶导数一致指数小，还可附加任意横向衰减幂。轴附近主项是 \(k b e^{ik\psi}\)，
\[
         \rho^2=(1-is)^2-p\cdot p,\quad \rho|_{p=0}=1-is,\quad
         b=(2\pi\rho)^{-1},\qquad\psi=-i(\rho-1).
\]
轴外有固定间隔时 \(|\Re\rho|\le 1-\delta\) 对某个 \(\delta>0\) 成立。

取纵向截断 \(\lambda\)，覆盖整个 \(K\) 时为一，在其前方远端有限薄板上降至零。记 \(L=\Delta+k^2\)。由出射与出射的 Green 恒等式，
\[
 \int H_u\,d\mu=-\int S[\Delta,\lambda]H_u
       =\int_{\rm 板} U[\Delta,\lambda]H_u+O(e^{-ck}).
\]
这里与上轮正向波束不同，\(u\) 与 \(d\) 不平行，平面波的横向 Fourier 读数离开角帽极点，故入射项指数小。

在该定向的最后出口 \(X\) 前方，仅于 \(G\) 内取细管，\(X=Y\) 或 \(Z\)。令 \(E=\chi(p)\lambda H_u\)，\(\chi\) 在轴旁恒一并于管侧截掉。在管外延零，除壁面外无跳跃。薄板积分换成 \(\int U LE\) 的误差至多 \(C(1+M)e^{-ck}\)。在出口短领圈反射，作与 \(E\) **完全同迹**的 \(F\)。用[解析输运证明](round-thirty-beam.md)中的相位 \(\phi\)，中心射线上 \(\nabla\phi=R_X(-u)\)。输运振幅截到 \(\lfloor\epsilon k\rfloor\) 阶，横向截断导数落在正虚部区域，纵向截断导数集中在离壁正距离的小带。由同一阶乘主量及随阶数变化的光滑截断，除小带项外，残差指数小。壁上剩余的指数小误差连同二阶导数一起作光滑领圈提升，从而两试验精确同迹。这一步避免用未知的实际法导放大误差。

由 \(U=0\) 和两试验同迹，\(\int U LE=\int U LF\)。在小带内，\(\phi+|x-y|\) 对 \(y\in K\) 一致无驻点，否则 \(y\) 在逃逸射线前方。因此 \(\int S LF=O(Me^{-ck})\)。此估计按单个 \(y\) 的核作解析分部积分再对 \(\mu\) 积分，允许奇异源。对 \(Z\)，\(\phi+d\cdot x\) 也无驻点，故反向读数指数小。

对 \(Y\)，反射方向恰为 \(-d\)。对 \(P\) 精确分部积分，
\[
       \int P LF=\int_{\partial O}(F\partial_\nu P-P\partial_\nu F).
\]
主项为 \(ik^2 b (d\cdot\nu-\partial_\nu\phi)e^{ik(\psi+d\cdot x)}\)。中心系数中 \(b=1/(2\pi)\)，法向差为 \(2d\cdot\nu\ne0\)。相位切向一阶导数为零，虚部 Hessian 正定。用 \(k^{-1/2}\) 缩放两个壁面参数，除以 \(k\) 再去掉中心相位，极限为非零系数乘复高斯积分。将虚部二次型化为单位阵，再正交对角化实部，可见积分非零。余项的绝对值积分为 \(O(1)\)，估计对邻近方向一致。最终得到
\[
         \left|\int H_v\,d\mu\right|\ge c'k-C(1+M)e^{-ck},\quad
         \left|\int\bar H_v\,d\mu\right|\le C(1+M)e^{-ck}.              \tag{3}
\]

## 4　两实相与同一远场

将 (3) 的读数转移到 \(q_I\,dS\)，以 \(a\) 乘第一项、\(\bar a\) 乘第二项的共轭后相加。左侧是 \(2\int H_v\Re(aq_I)\)，而 \(\partial I\) 远离整条线。故 \(c'k\le C e^{-ck}(1+M+m_I(a))\)。取下确界给出 (1) 第二式。第一式仍用[上游首点](../union-support-first-hit.md)的单层势检验，上游半线避开 \(I\)，在附近解析片上对相位 \(|x-y|-d\cdot x\) 作切向复平移即可。

若 \(\delta=|\Im(\bar a b)|>0\)，有 \(z=\lambda\Re(az)+\gamma\Re(bz)\)，两系数模都为 \(1/\delta\)。对 \(q_I\) 使用这个分解，将第二个实相换到外壁，利用同测的反向读数处理共轭密度。所得混合测度也是 \(T\) 的候选，故 \(\delta T\le m_I(a)+m_O(b)\)。用 (1) 消去 \(T\) 得 (2)。\(\delta=0\) 时直接成立。

[Danus 公共源事实 2b323311752f47e9](../../experiments/danus/signed-runs/round31-common/2b323311752f47e9.md) · [审稿](../../experiments/danus/signed-runs/round31-common/verification.json)。[Lean](../../InverseScattering/SpecularPhase.lean)验证两实读数的行列式恢复和最后消元。所有波束、边界与几何论证均为纸笔证明。
