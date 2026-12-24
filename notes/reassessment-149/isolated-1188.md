# 第 1188 轮　孤立平面真对的余维二提升及横向暗点的曲率检验

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [1070 平面起点和大环返回](lift-1070.md) · [1068 环核与带权传播](audit-meridian-1068.md)

**证据等级。** 新的条件性纸笔定理，待独立复核。没有找到所需的平面纯束真对。第一条定理允许第 1070 轮的一阶右逆条件失败。在两平移之外还剩一个核方向、两条余行且横向返回给出一个非退化椭圆时，**平面真对在指定解析图内模平移孤立，当且仅当可以用趋近它的一列有限大环实现精确三维同测**。第二条定理处理余行只有一条而横向远幅为零的情形。此时先出现一个不能靠大环相位改变的实数，若它为零，再用角导数检验下一阶。两条结论的否定方向均限于同一解析图和大环极限。

## 一　几何、参数和两个判据

取 \(k=1,\ X=(x,y),\ P=e^{iy},\ E=e^{ix}\)。设 \(F\) 在
\(e^{-\delta}<|w|<e^{2\ell+\delta}\) 上全纯单叶，\(\ell,\delta>0\)。半径 \(1,e^\ell\) 的圆像分别围出 \(I\Subset O\)。假设平面声软体 \(I\) 在纯束 \(P\) 下的真实总场在 \(\partial O\) 完整为零。没有辅助屏、附加源或介质。下面的额外单叶宽度和一阶秩条件仅为这一构造的假设。

沿用 [1070 §二](lift-1070.md) 的实参数空间 \(\mathcal X\)。固定整数 \(s\ge6\) 和充分小的 \(\alpha>0\)。令 \(p=(\tau-\ell,h)\)，其中
\[
 h_\tau(w)=h_0+\sum_{n\ge1}\left(A_nw^{-n}+B_n(w e^{-2\tau})^n\right),\qquad
 F_p(w)=F(w)+wF'(w)h_\tau(w),
\]
\[
 \|p\|=|\tau-\ell|+|h_0|+
 \sum_{n\ge1}(1+n)^s e^{\alpha n}(|A_n|+|B_n|).
\]
\(h_0\) 实，\(A_n,B_n\) 复。取 \(w=e^{\tau u+i\theta},\,0\le u\le2\)。小球内 \(F_p\) 仍单叶，\(u=0,1\) 是两真壁，所围两盘记 \(I_p,O_p\)，\(u=2\) 为辅助圈。理由是固定图在稍大紧环上的差商模有正下界，正负 Laurent 幂的差商逐项受上述范数控制，且环上有严格单叶余量。

令 \(V_p(H)\) 是平面内件 \(I_p\) 在整 Helmholtz 入射 \(H\) 下的物理总场拉回。置 \(\mu(u)=\min(u,2-u)\)，定义
\[
 (\mathcal G_\tau v)_n(u)=e^{(\alpha+\tau\mu(u))|n|}v_n(u),\qquad
 Y_s=\ell^1_{(1+|n|)^s}(\mathbb Z;\mathbb C),
\]
\[
 N_p(H)=(\mathcal G_\tau V_p(H))(1),\quad M(p)=N_p(P),\quad N=N_0 .
\]
\(N_p\) 对入射复线性。绕轴旋转用 \(\rho=R+x,\ z_{\rm ax}=y\)。轴向入射 \(e^{iz_{\rm ax}}\) 时，三维内件真实轴对称总场先乘 \(\sqrt{(R+x)/R}\) 再拉回得 \(V_{R,p}\)，同样取值记 \(M_R(p)\)。本稿中 \(R\) 取充分大的连续实数。记
\[
 b^\flat_\tau=\sum_n b_n e^{-(\alpha+\tau)|n|}e^{in\theta},\qquad
 Lb=\Im\int_0^{2\pi}\overline{b^\flat_\ell}\,\partial_u V_0(P)(1,\theta)\,d\theta .
\]
\(L\ne0\)，否则外壁 Cauchy 数据全零。固定 \(Le=1\)，令
\[
 \Pi=1-eL,\quad Y^0=\ker L,\quad A=D(\Pi M)(0):\mathcal X\longrightarrow Y^0.
\]
这里及下文的形导、投影和商空间均按实数取。假设 \(A\) Fredholm。实际可用 [1070 §五](lift-1070.md) 的移位符号可逆且绕数零检验指数一。下述定理直接写明所需核和余核维数，不依赖该指数公式。

令 \(G(X,Y)=i H_0^{(1)}(|X-Y|)/4\)，内件组合层采用核 \((\partial_{\nu_Y}-i)G\)，法线指向实体外。记 \(\sigma_{p,H}\) 为该组合层外迹等于 \(-H|_{\partial I_p}\) 的密度。令
\[
 H_\eta(X)=e^{i(x\cos\eta+y\sin\eta)},\quad
 B_{p,\eta}\sigma=\int_{\partial I_p}(\partial_{\nu_Y}-i)H_\eta(Y)\,\sigma(Y)\,ds_Y,
\]
\[
 \gamma=\frac{e^{-i\pi/4}}{4\sqrt\pi},\qquad
 d_p(\eta)=\gamma B_{p,\eta}\sigma_{p,P},\qquad d=d_0 .
\]
这里 \(d\) 是横向返回系数函数。按 Hankel 远区式，它是平面远幅 \(a_{I_p}(-(\cos\eta,\sin\eta);e_y)\) 在 \(p=0\) 时乘固定非零常数。撇号只对 \(\eta\) 求导。

**定理 A（余维二）。** 设 \(\dim\ker A=3,\ \dim Y^0/\operatorname{ran} A=2\)。记商映射为 \(C:Y^0\to\mathcal C=Y^0/\operatorname{ran}A\)。假设
\[
 T:\mathbb C_{\mathbb R}\longrightarrow\mathcal C,\qquad
 T(z)=C\Pi\big(z\,d(0)N(E)\big)                                             \tag{1}
\]
是同构。则以下两件事等价。

1. 原平面双壁在上述参数小邻域的全部平面纯束同测双壁中模共同平移孤立。
2. 存在 \(R_j\to\infty,\ p_j\to0\)，使对应的有限三维旋转双壁精确同测。

若成立，实际对每个充分大的整数 \(n\) 均可取 \(R=n\pi+O(1)\)。这里孤立性允许任意高阶的非线性阻碍，不要求找出最低阶数。在局部维数和 (1) 成立时，若得到了二维双壁的非平移连续族经过基点，反会排除这种提升。

**定理 B（余维一，横向远幅为零）。** 设 \(\dim\ker A=2,\ \dim Y^0/\operatorname{ran}A=1,\ d(0)=0\)。取非零连续实泛函 \(\lambda\) 于 \(Y^0\)，\(\ker\lambda=\operatorname{ran}A\)，记 \(\Lambda=\lambda\Pi\)，以及
\[
 J(X)=xP(X)/2 .
\]
\(J\) 是整 Helmholtz 解。若 \(\Lambda N(J)\ne0\)，则没有定理 A 第 2 项的序列。若 \(\Lambda N(J)=0\)，第七节给出一条三阶充分判据。其特别简洁的情形为
\[
 \Lambda N(E)=\Lambda(iN(E))=0,\qquad
 d'(0)\ne0,\qquad
 \big(\Lambda N(H'_0),\Lambda(iN(H'_0))\big)\ne(0,0).                       \tag{2}
\]
在这些条件下，仍有定理 A 第 2 项的精确三维提升。这里 \(H'_0=iyE\)。条件 (2) 用两份角导，横向远幅和余行对横向波的零阶响应可同时消失。

## 二　严格固定两平移，不对带权转角作用作 Fréchet 求导

以 \([f]_0\) 表示 Laurent 常数项。令
\[
 \kappa(p)=[F_p-F]_0\in\mathbb C,\qquad \mathcal S=\{\kappa=0\}.
\]
\(\kappa\) 对实参数解析。这可直接在 \(|w|=1\) 上看出，\(\tau\) 的变化仅见于指数衰减的正幂一侧。平移速度 \(v\in\mathbb C\) 在基点由 \(\dot\tau=0\) 和
\[
 \dot h(w)=v/(wF'(w))-i c,\qquad c=\Im[v/(wF')]_0
\]
给出。额外项为切向转角，且 \([wF']_0=0\)。此二实维子空间 \(\mathcal D\) 上 \(D\kappa(0)\) 就是 \(v\mapsto v\)。它属于 \(\ker A\)，因平移后的平面总场只需相应平移并乘常相位 \(e^{i\Im v}\)，转角仅改参数。此处只需在固定基准图上求导，固定 \(F\) 和 \(1/(wF')\) 均有严格带宽余量。因此 \(\mathcal S\) 在基点有解析坐标 \(p=\Phi(\xi)\)，\(\xi\in\mathcal X_*=\ker D\kappa(0)\)，\(\Phi(0)=0,\ D\Phi(0)\xi=\xi\)，可沿 \(\mathcal D\) 用隐函数定理取得。

还须说明任意小参数代表的几何可移到这个截面，且移后仍是小参数。给定 \(p\)，取 \(v=-\kappa(p)\)，令
\[
 \widetilde F(w)=F_p(e^{i\varphi}w)+v,\qquad
 \widetilde h(w)=\frac{\widetilde F(w)-F(w)}{wF'(w)} .
\]
\(\widetilde F\) 的常数项已固定。只需令 \(\Im[\widetilde h]_0=0\)。这一标量在 \(p=0,\varphi=0\) 处对 \(\varphi\) 的导数为一。常数项在实单位圆积分，角变换后的 \(h_\tau\) 在该圆有固定正指数余量，故此标量对小参数和小角解析。唯一的小角 \(\varphi(p)\) 由此确定。

在整份系数范数中，转角对任一固定 Laurent 列等距且强连续。正幂先乘 \(e^{2\tau n}\) 再用 \(e^{\alpha|n|}(1+|n|)^s\) 的统一权，负幂只用后一权，所得全 Laurent 范数为代数范数，因为该权次乘。固定解析因子 \(F,wF',1/(wF')\) 及其小角转动在该范数一致有界，且转动趋零时回到原因子。这就给出 \(\|\widetilde p\|\to0\)，其中 \(\widetilde p=(\tau-\ell,\widetilde h)\)。没有声称转角在同一带权空间对任意图可微。三维时同步把 \(R\) 改为 \(R-\Re v\)，几何只剩轴向平移 \(\Im v\)，精确同测性不变。

若两份小图表示相同的有序双壁，两个环的保角同构保持内外边界。其模的对数为内端零、外端另一模数的调和函数，故正比于 \(\log |w|\)。由绕数一可知两模数相同，同构仅剩转角。小图之间的这个角必小，否则取极限会违反 \(F\) 在内圆单叶。若两图仅差共同平移，先比较常数项消去该平移，再用上述小角唯一性。故 \(\mathcal S\) 确实在邻域内一一表示模平移后的几何。特别地，截面上的平面零点孤立与定理 A 第 1 项一致。

## 三　解析性、带权值和物理复零迹

这里补足从一阶连续可微升级到实解析所需的估计。第六节要用它排除一元剩余函数在零点无限平坦而又不恒零的情形。所有复杂化只用于局部参数估计，真实几何、势和通量都在实参数上取。

**平面组合层。** 在内圈上 \(F_p(e^{i\theta})\) 是到每一固定 \(C^j\) 的实解析函数。可将实参数复化，对共轭出现的位置按独立的实坐标复化。弧长密度与单位外法线用基点的正平方根延拓。参数差 \(\Delta=\theta-\theta'\) 上的平方距离 \(D\) 可写成 \(4\sin^2(\Delta/2)\) 乘一个光滑因子，实基点该因子有正下界，复杂化小球内仍有统一的对数分支。源法导 \(\partial_{\nu_Y}D\) 同样可提出 \(4\sin^2(\Delta/2)\)，因一阶项为法切点积零。这些除法从固定足够高阶的曲线范数到连续核有界，可用沿参数线段的 Taylor 积分余项。Hankel 核在零附近为 \(D\) 的解析函数加解析函数乘 \(\log D\)，在离零的正实紧段邻域全纯。因此组合层外迹除固定半跳外，是连续系数核加连续系数乘 \(\log|2\sin(\Delta/2)|\) 的核，两系数对参数解析。后者奇性一致可积，故在 \(C^0\to C^0\) 算子范数解析。基点外迹可逆由 [1068 §五](audit-meridian-1068.md) 的外出射唯一性、内部阻抗虚部和紧核论证给出。局部逆由 Neumann 级数解析。因而 \(\sigma_{p,H}\)、\(d_p(\eta)\) 及辅助圈固定小复管内的场和有限阶空间导数都对参数实解析。辅助圈取值点与内圈有正距。以下只用有限维的整入射族或其有限阶角导，均可在该管一致控制。

**带权传播。** 写 \(Z_j=\ell^1_{(1+|n|)^j}(C[0,2])\)。在变换后坐标，乘法卷积的额外系数为
\[
 e^{-(\alpha+\tau\mu(u))(|n_1|+|n_2|-|n_1+n_2|)} .
\]
变换后的 \(h_\tau\) 两列扣掉原系数权后分别含
\(e^{-n\tau(u-\mu(u))},\,e^{-n\tau(2-u-\mu(u))}\)。在 \(\tau\) 的小复盘中 \(\Re\tau>0\)，这些乘子统一有界。共轭图在实参数上先翻转频率并共轭系数，再作参数复化，乘子相同。固定 \(F,wF'\) 有严格 Laurent 余量。逐项 Cauchy 估计给乘法和图映射在相应 Banach 空间的收敛幂级数，尤其 \(\mathcal G_\tau F_p\) 在 \(Z_s\)，\(\mathcal G_\tau(wF_p')\) 在 \(Z_{s-1}\) 中解析。

方程为
\[
 (\partial_u^2+\tau^2\partial_\theta^2+\tau^2 Q)V=0,\qquad
 Q=|wF_p'|^2
\]
或三维时再给 \(Q\) 乘 \(1+1/(4(R+\Re F_p)^2)\)。左端零迹，右端用 \((\partial_u+i)V(2)=g\)。无势逆的第 \(m=|n|\ge1\) 模分母为
\(k_m\cosh(2k_m)+i\sinh(2k_m)\)，\(k_m=m\tau\)。提出 \(k_m e^{2k_m}\) 后在小复盘对所有 \(m\) 一致离零，高模由极限 \(1/2\)，有限模由实基点非零。按 [1070 §二第 2 步](lift-1070.md) 展开体源和端值核，变换后的各项指数为 \(-m\tau a\)，其中 \(a\ge0\)，分别来自 \(\mu(u)-\mu(v)\le|u-v|\) 和 \(\mu(u)\le2-u\)。因此两核有一致 \(C/m\) 界，零模仿射解无奇性。由同一个复盘的 Cauchy 估计得到从 \(Z_{s-1}\) 体源和 \(Y_{s-1}\) 端值到 \(Z_s\) 的算子解析性，端值已乘 \(e^{\alpha m}\)。

基点势有 \(Z_s\) 宽度，乘势再用体源逆在 \(Z_s\) 紧，高模小尾及有限模等度连续分别由刚才的 \(1/m\) 和积分核给出。实势的齐次核为零，因虚部给辅助圈零迹，继而由端条件有零 Cauchy 数据。还原经典解由逐模方程及一维插值给出。Fredholm 逆和局部逆级数给完整传播的解析性，且三维势与平面势在变换后的 \(Z_{s-1}\) 差 \(O(R^{-2})\)。后一点可对 \((1+\Re F_p/R)^{-2}\) 用代数幂级数。

实际 \(g\) 的计算先把辅助圈基点 \(F(e^{2\tau+i\theta})\) 和它的两个实坐标的解析延拓放进上述固定复管。取 \(\alpha\) 和参数盘足够小，在 \(2\alpha\) 角带仍有余量。场在基点处的空间 Taylor 系数在此带有 \(CB^j\) 界，\(j\) 为总次数，因此其 \(Y_s\) 范数在只取 \(\alpha\) 宽度后有同型界。增量在 \(\alpha\) 带权代数中为 \(O(\|p\|)\)，逐阶代入绝对收敛。对 \(\partial_u\) 只降一级，用 \(wF'_p\) 即可。这样得到 \(M,N_p(H)\) 的实解析性。以下的辅助圈误差只要在固定复管有 \(O(b_R)\) 界并在三维势中另有 \(O(R^{-2})\) 差，取中圈值的 \(Y_s\) 误差即为 \(O(b_R+R^{-2})\)。在固定参数复邻域一致估计时，缩小参数球后图导误差亦同阶。

**复零迹的恢复。** 实参数上积分方程和拉回真实场一致，由齐次端问题唯一性可知。实势及内端零迹给
\(\Im\int\overline{V(1,\theta)}\partial_u V(1,\theta)\,d\theta=0\)。
若 \(\Pi M_R(p)=0\)，则 \(M_R(p)=c e,\ c\in\mathbb R\)。代入得 \(c\) 乘
\(\Im\int\overline{e^\flat_\tau}\partial_u V_{R,p}(1)\)，后一因子在 \(p\to0,\ R\to\infty\) 时趋于一。这里中圈物理法导收敛也可直接由离开内圈的组合层估计得到。故小邻域中 \(M_R=0\)。平面同理。反向由严格嵌套、Rellich 和外域唯一性，同测与内件总场的外壁完整零迹等价。

## 四　环核两项展开

记 \(\varepsilon=R^{-1/2},\ \zeta=e^{2iR}\)，
\(D=(X-Y)\cdot(X-Y),\ Y=(x',y'),\ m=2\sqrt{(R+x)(R+x')}\)。归一三维环核为
\[
 G_R=\frac1{2\pi}\int_0^m
 \frac{e^{i\sqrt{D+v^2}}}{\sqrt{D+v^2}}\,
 \frac{dv}{\sqrt{1-v^2/m^2}} .
\]
无末权且上限无穷给 \(G\)，见 [1068 §五](audit-meridian-1068.md)。有
\[
 G_R-G=
 \gamma\zeta\left.\left[
 \varepsilon-i\varepsilon^3\left(\tfrac14\partial_\eta^2+\tfrac5{16}\right)
 \right]\big(H_\eta(X)H_{-\eta}(Y)\big)\right|_{\eta=0}
 +O(\varepsilon^4).                                                        \tag{3}
\]
余项在内圈组合层外迹的 \(C^0\to C^0\) 算子范数和辅助圈固定复管取值范数成立，包括源法导和所需的离壁导数。特别是没有 \(\varepsilon^2\) 的核项。

**小段。** \(0\le v\le1\) 时末权与一之差为 \(O(v^2/R^2)\)。扣完两核后积分值为 \(O(R^{-2})\)，对 \(D\) 一导为 \(O(R^{-2}(1+|\log D|))\)，这是积分 \(v^2/(D+v^2)^{3/2}\) 的界。在内圈上 \(\partial_{\nu_Y}D=O(D)\)，法导余项可积。离壁趋于实壁亦无新跳，因 \(|\partial_{\nu_Y}D|=O(\sqrt D)\)。参数复杂化时 \(D\) 仍在正实扇区且其模与参数差平方可比，以上积分用 \(|D|\) 同样成立，法线在内圈上的二阶消失保持。离壁复管取 \(\Re D\) 有正下界。因而整段在所需范数余项均为 \(O(R^{-2})\)，小复邻域的 Cauchy 估计也给图导控制。

**大段的改道。** 先取 \(m,D\) 实，\(D\ge0\)。记 \(f(v)=e^{i\sqrt{D+v^2}}/\sqrt{D+v^2}\)，\(W_m(v)=(1-v^2/m^2)^{-1/2}\)，沿 \(1<v<m\) 取正支。把有限积分在上半平面改为从 \(1\) 向上的竖线减从 \(m\) 向上的竖线。末端小圆积分为 \(O_m(\sqrt r)\) 而趋零，截高后的上边由指数衰减消失。无末权的实轴尾同样等于从 \(1\) 向上的竖线，可先在右侧截到 \(b\)，右竖线积分 \(O(1/b)\)。所以大段差乘 \(2\pi\) 为
\[
 i\int_0^\infty f(1+it)(W_m(1+it)-1)\,dt
 -i\int_0^\infty f(m+it)W_m(m+it)\,dt .                                 \tag{4}
\]
这些式子在 \(m-2R\) 的任一固定有界复盘及实 \(D\in[0,D_*]\) 的小复邻域内解析延拓。确切地，在首线 \(D+(1+it)^2\) 对实 \(D\) 无零，紧段可统一延拓，尾部平方根取与 \(1+it\) 渐近者。末线 \(|m+it|\gtrsim R+t\)，取趋近 \(m+it\) 的根。两处末权分别由正支延续和下式的显式分解给出。有限段左边可沿 \(1+(m-1)s\) 积分，只有可积的末端平方根。故实参数等式由解析延拓对所需复参数也成立。首线上的 \(f\) 受 \(Ce^{-t}/(1+t)\) 控制，\(|W_m(1+it)-1|\le C(1+t)^2/R^2\)，后者在 \(t\) 小于 \(R/2\) 用级数，在较大时用 \(|1-(1+it)^2/m^2|\gtrsim1+t^2/R^2\)。首项为 \(O(R^{-2})\)。

末线有
\[
 W_m(m+it)=e^{i\pi/4}\sqrt{\frac{m}{2t}}
 (1+it/(2m))^{-1/2}.
\]
对 \(0<t<R/2\) 直接展开
\[
 -i f(m+it) W_m(m+it)
 =
 \frac{e^{im-t-i\pi/4}}{\sqrt{2mt}}
 \left[1+\frac{iD/2-5it/4}{m}
          +O\left(\frac{(1+t)^2}{R^2}\right)\right].
\]
其中 \(-it/m\) 来自分母，\(-it/(4m)\) 来自末权，\(iD/(2m)\) 来自相位。更远的尾部由 \(Ce^{-t}/\sqrt{Rt}\) 控制。利用 \(\Gamma(3/2)/\Gamma(1/2)=1/2\)，末线含 \(1/(2\pi)\) 的贡献是
\[
 \frac{e^{im-i\pi/4}}{2\pi}\sqrt{\frac{\pi}{2m}}
 \left(1+\frac{iD/2-5i/8}{m}+O(R^{-2})\right).
\]
把 \(m=2R+x+x'-(x-x')^2/(4R)+O(R^{-2})\) 代入，首项为
\(\gamma\varepsilon\zeta E(X)E(Y)\)，括号中相对的 \(1/R\) 系数为
\[
 -\frac{x+x'}4+\frac{i(y-y')^2}4-\frac{5i}{16}.
\]
这正是 (3) 角导表达式的系数。大段的导数界在略小复邻域由 Cauchy 估计给出，结合小段即证 (3)。

## 五　真实反馈、规范内的值域方程

将 \(\partial_{\nu_Y}-i\) 作用于 (3) 并积分。对内圈密度 \(\sigma\) 定义两份整入射
\[
 K_{1,p}\sigma=\gamma E\, B_{p,0}\sigma,\qquad
 K_{3,p}\sigma=-i\gamma
 \left.\left(\tfrac14\partial_\eta^2+\tfrac5{16}\right)
      \big(H_\eta B_{p,-\eta}\sigma\big)\right|_{\eta=0}.
\]
仅出现 \(E,H'_0,H''_0\) 的张成。有限环的真实组合层密度记作 \(\sigma_R\)，省略其 \(p\) 依赖。外迹问题在小图上统一可逆，由平面外迹逆及 (3) 的算子小扰动得到，且 \(\|\sigma_R\|_{C^0}\le C\)。这份归一组合层除回 \(\sqrt{(R+x)/R}\) 后，按 [1068 §五物理层](audit-meridian-1068.md) 正是三维双层和单层，密度依次为
\[
 \sqrt{R/(R+x')}\,\sigma_R,\qquad
 \sqrt{R/(R+x')}\left(\frac{\nu_\rho}{2(R+x')}-i\right)\sigma_R .
\]
因此在轴上光滑并满足三维 Sommerfeld 辐射。入射归一后为
\(P+\varepsilon^2 J+O(\varepsilon^4)\)。定义
\[
 \mathscr H=P+\varepsilon^2J+
       \varepsilon\zeta K_{1,p}\sigma_R+
       \varepsilon^3\zeta K_{3,p}\sigma_R .
\]
由内圈边界方程及平面外迹逆，
\[
 \sigma_R=\sigma_{p,\mathscr H}+O_{C^0}(\varepsilon^4),\qquad
 M_R(p)=N_p(\mathscr H)+O_{Y_s}(\varepsilon^4).                             \tag{5}
\]
第二式先在辅助圈复管由 (3) 和第一式取得，再经第三节传播，因势差 \(O(R^{-2})\)。这里 \(K_{1,p}\) 和 \(K_{3,p}\) 都用真实未知密度，已包含全部多次返回。正号来自平面外迹的右端为负入射。各步在固定小参数复邻域有统一界，缩小实球后也给一阶图导估计。特别
\[
 M_R(p)=M(p)+\varepsilon\zeta\, d_p(0)N_p(E)+O_{C^1_p(Y_s)}(\varepsilon^2). \tag{6}
\]
对大实数 \(R\) 这些映射连续，直接由积分式、局部逆及第三节的传播得到，无需对快速相位求一致导数。

取任一有界实投影 \(Q:Y^0\to\operatorname{ran} A\)。限制到第二节截面，令
\[
 A_*=A|_{\mathcal X_*},\qquad
 \mathcal X_*=\ker A_*\oplus\mathcal Z
\]
为固定闭补分解。因 \(\mathcal D\subset\ker A\)，\(\operatorname{ran} A_*=\operatorname{ran} A\)，\(A_*|_{\mathcal Z}\) 有有界逆。定理 A 下写 \(\ker A_*=\mathbb R v\)，\(v\ne0\)。定理 B 下此核为零，以下直接取 \(a v=0\)。平面方程
\[
 Q\Pi M(\Phi(av+b))=0,\qquad b\in\mathcal Z
\]
有唯一小解 \(b=b(a)\)，实解析，\(b(0)=b'(0)=0\)。有限环方程把 \(M\) 换为 \(M_R\)，在同一小邻域有唯一小解 \(b_R(a)\)，连续依赖 \(a,R\)，满足 \(b_R(a)-b(a)=O(\varepsilon)\) 一致。具体地，以 \((A_*|_{\mathcal Z})^{-1}\) 左乘方程，从 \(b\) 减去所得值为迭代。由 (6) 和小邻域选取，其 \(b\) 导数范数小于 \(1/2\)，原点值足够小而保持同一闭球。压缩及两次迭代映射之差给出这些结论。每个足够靠近基点的真零点在截面中必在该解上。

## 六　余维二的双向结论

令
\[
 g(a)=C\Pi M(\Phi(av+b(a))),\qquad
 g_R(a)=C\Pi M_R(\Phi(av+b_R(a))).
\]
\(g\) 为一个实变量到实二维空间的解析函数，\(g(0)=g'(0)=0\)。由 (6) 及 \(C A=0\)，
\[
 g_R(a)=g(a)+\varepsilon T(\zeta)+o(\varepsilon)
 \quad\text{当 }a\to0,\ R\to\infty .                                    \tag{7}
\]
事实上平面项中两次 \(b\) 代入之差由均值公式和 \(C A=0\) 为 \(o(1)\|b_R-b\|\)，余下系数连续，故 (7) 对任意同时趋近的参数序列成立。

若平面真对模平移不孤立，第二节及值域唯一性给 \(g\) 在零附近有趋零的非零根。于是两实分量均恒零。由 (1)，\(\min_{|z|=1}\|T(z)\|>0\)，(7) 排除三维趋近零点，连同第二节的重选 \(R\) 和截面，即是否定方向。

若平面真对模平移孤立，存在有限 \(j\ge2\) 及 \(b_*\ne0\) 使
\[
 g(a)=a^j b_*+O(|a|^{j+1}).
\]
令 \(R=n\pi+\phi/2,\ a=R^{-1/(2j)}u\)。在有界的 \((u,\phi)\) 小邻域，
\(R^{1/2}g_R(a)\) 一致趋于
\[
 \mathcal F(u,\phi)=u^j b_*+T(e^{i\phi}).
\]
取 \(\beta=T^{-1}b_*\ne0\)，则 \(u_*=|\beta|^{-1/j}>0,\ e^{i\phi_*}=-\beta/|\beta|\) 为根。经 \(T^{-1}\) 后两偏导为 \(j u_*^{j-1}\beta\) 和 \(i e^{i\phi_*}\)，实线性独立。故小闭圆盘边界上的 \(\mathcal F\) 绕原点一次，方向可正可负。统一逼近保持此绕数，任何无零的连续盘内延拓都会给零绕数，矛盾。因此对每个足够大的 \(n\) 存在精确根。值域方程和商方程合起来给 \(\Pi M_R=0\)，由第三节复迹为零。整个论证不要求 \(g_R\) 对相位的导数收敛。

## 七　横向远幅为零时的三阶检验

现在取定理 B 的假设。由于 \(d(0)=0\)，(6) 在 \(p=0\) 的值为 \(O(\varepsilon^2)\)。第五节的压缩估计改进为
\[
 p_R=\Phi(b_R(0))=O(\varepsilon^2).
\]
先对任意 \(p=O(\varepsilon^2)\) 展开 (5)。由
\(K_{1,p}\sigma_{p,P}=d_p(0)E=O(\varepsilon^2)\)，把
\(\sigma_R-\sigma_{p,P}\) 的范数在右端所乘 \(O(\varepsilon)\) 项吸收，得
\[
 \sigma_R=\sigma_{p,P}+O(\varepsilon^2)
          =\sigma_{0,P}+O(\varepsilon^2),\qquad
 \sigma_R=\sigma_{p,P}+\varepsilon^2\sigma_{0,J}+O(\varepsilon^3).
\]
各圈密度均用相同的参数角拉回。将其代回 (5) 可见 \(M_R(p)=M(p)+\varepsilon^2 N(J)+O(\varepsilon^3)\)。于是
\[
 p_R=\varepsilon^2 v_2+O(\varepsilon^3),\qquad
 v_2=-(A_*)^{-1} Q\Pi N(J) \in\mathcal X_* .                            \tag{8}
\]
这里 \(A_*:\mathcal X_*\to\operatorname{ran}A\) 同构。若 \(\Lambda N(J)=0\)，则 \(Q\Pi N(J)=\Pi N(J)\)，因而 \(v_2\) 不依赖投影选择。

把 \(d_p(0)\) 对 \(p\) 的基点导数记为 \(\dot d[v]\)。由
\[
 \gamma H_\eta B_{0,-\eta}\sigma_{0,P}=H_\eta d(-\eta),\qquad d(0)=0
\]
求两次角导得
\[
 K_{3,0}\sigma_{0,P}
   =-\tfrac i4 d''(0)E+\tfrac i2 d'(0)H'_0.
\]
而 \(K_{1,p_R}\sigma_R\) 的 \(\varepsilon^2\) 系数为
\((\dot d[v_2]+\gamma B_{0,0}\sigma_{0,J})E\)。定义
\[
 \mathcal B=
 \left(\dot d[v_2]+\gamma B_{0,0}\sigma_{0,J}-\tfrac i4 d''(0)\right)N(E)
             +\tfrac i2 d'(0)N(H'_0).
\]
利用 \(\Lambda M(0)=0,\ \Lambda DM(0)=0\)，故
\(\Lambda M(p_R)=O(\|p_R\|^2)=O(\varepsilon^4)\)。在其余各项可按 (8) 取相应阶的值，得到
\[
 \Lambda M_R(p_R)=
 \varepsilon^2\Lambda N(J)+\varepsilon^3\Lambda(\zeta\mathcal B)
                       +O(\varepsilon^4).                              \tag{9}
\]
特别地，这里没有遗漏 \(K_1\) 的反复作用。它在真实密度中的首个可能贡献已含在 \(\sigma_R-\sigma_{p,P}\) 内，且在 \(d(0)=0,\ p=O(\varepsilon^2)\) 下其二阶密度系数只来自 \(J\)。

若首项实数非零，(9) 除以 \(\varepsilon^2\) 后统一离开零，任意可能趋近的零点均已由第二、五节纳入，故无提升。若首项为零且
\[
             \big(\Lambda\mathcal B,\Lambda(i\mathcal B)\big)\ne(0,0),     \tag{10}
\]
右侧第二项是非平凡的一次实谐波，取相差 \(\pi\) 的两个相位得到相反严格号。大实半径下 \(p_R\) 连续，中值定理在其间给精确零点。因为 \(\ker\lambda=\operatorname{ran}A\)，配合值域方程仍有 \(\Pi M_R=0\)。(2) 正好使 (10) 中的 \(N(E)\) 项全部消失而另一项非零。

注意 \(J\) 项不能直接以旋转协变消掉。平面入射 \(e^{i(y\cos\eta+x\sin\eta)}\) 和双壁同步刚体旋转，微分只给 \(\Lambda N(ixP)=0\)。这一形变可以在基点用解析图表示，因速度为刚体转动，除以 \(wF'\) 后再减去纯虚常数作切向重参数即可。令
\[
 l(\eta)=\Lambda N(e^{i(y\cos\eta+x\sin\eta)})
          -i\Lambda\big(iN(e^{i(y\cos\eta+x\sin\eta)})\big).
\]
则 \(l(0)=0,\ l'(0)=2i\Lambda N(J)\)。所以在横向远幅为零时，原入射方向上这个复响应的单零点足以排除提升。没有证明单零一定出现，也不能从实线性泛函对 \(ixP\) 沉默推到对 \(xP\) 沉默。

## 八　实际几何与结论边界

在第六或第七节所得任一个足够大的有限半径上，\(I_p\Subset O_p\) 的闭包均处于 \(\rho=R+x>0\) 一侧。两件旋转体是有界连通的实心环体，边界实解析。其外域连通，因为子午开半平面去掉一个紧内嵌闭盘仍连通，转回空间并加入轴不会分开外域。两件严格嵌套且不同。第五节的内件物理纯束场在外壁有精确复零迹，限到外件的外部仍有同一入射和出射散射项，故由 Dirichlet 外域唯一性就是外件物理解。全方向复远幅相同。若远幅为零，Rellich 将迫使纯束在内壁为零，矛盾。旋转和空间尺度变换允许任意指定的正波数和实单位入射方向。

定理 A 用唯一剩余核方向上的非线性项消掉第二行，需要 (1)。若返回椭圆降为线段，本稿没有相应的双向判定。定理 B 在 (9) 两阶系数同时消失时不作判断。二者均没有证明任何一对二维纯束真壁存在或它的秩符合要求。第 1006 轮的分离反射件不能代入。以此为途径解决原题仍需一个符合这里几何、谱和响应假设的真实样本，并复核整条分析链。
