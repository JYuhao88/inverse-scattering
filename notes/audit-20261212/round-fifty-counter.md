# 第五十轮　允许非凸比较体的迎波面恢复与短管通量

[上轮凸体定理](round-forty-nine-flat.md) · [上轮有向直线读数](round-forty-nine-front.md) · [固定参考体的传播](round-eleven-reach.md)

## 1　结论与量词

固定非空有界光滑凸域 \(D\subset\mathbb R^3\)。比较体 \(O\ne D\) 是非空有界连通光滑域且外域连通，**允许非凸、横交和随 \(k,d\) 变化**。光滑指 \(C^\infty\)。两次实验各用同一束 \(p=e^{ikd\cdot X}\)，其中 \(d\) 为实单位向量，总场 Dirichlet 迹为零，散射修正满足 Sommerfeld 条件，比较全部方向的复远场。

沿用[第 49 轮第 1 节](round-forty-nine-flat.md)对固定参考体 \(D\) 的波前传播输入。固定 \(R,r,\delta,M>0\)，假设 \(D,O\subset B_R\)。令
\[
 C=\operatorname{conv}\bar O,\qquad
 \Sigma_\delta=\{X\in\partial O:\operatorname{dist}(X,\partial C)<\delta\}.
\]
要求
\[
 B_r(X-r\nu_O(X))\subset O\quad(X\in\Sigma_\delta),\qquad
 \|U_O\|_2+\|\nabla U_O/k\|_2\le M
 \quad\text{在 }B_{R+3}\setminus\bar O.
 \tag{1}
\]
法向从实体指向流体。若 \(O\) 对某个闭包内点弱星形，能量界由[第 6 轮](round-six-star.md)自动给出。内切球条件只管靠近凸包边界的真壁点，不要求整个实体等于凸包。它限制凸向主曲率大小，未给反向弯曲统一上界。

**定理。** 下列任一情形均存在统一高频阈值，对所有阈值以上的 \(k\)、所有实单位入射方向、所有符合所列条件的 \(O\) 排除同测。

1. \(D\) 的每个壁点至少一条主曲率非零。不加比较壁曲率积分界。事实上，对 \(d_j\to d_0\) 的序列只须在 \(-d_0\) 的所有支撑点满足这项条件。
2. \(D\) 允许两条主曲率同时为零。给定常数 \(N\)，要求 \(\int_{\Sigma_\delta}|\mathrm{II}_O|^{7/5}dS\le N\)。

阈值依赖于固定参考体和相应常数。严格内含 \(\bar O\subset D\) 时，容纳球自动固定。若仍想在该情形构造高频反例，第一种参考体迫使实际内体丧失均匀能量界或支撑附近的统一内切球。这里既未推出任意非凸体满足 (1)，也没有排除低频匹配。

## 2　从真壁恢复支撑高度

反设有匹配序列，取子列 \(k\to\infty,\ d\to d_0\)。[第 11 轮](round-eleven-reach.md)迫使 \(D\) 在全体 \(-d_0\cdot\nu_D>0\) 点局部实解析。若某个严格迎波支撑面包含一段非平凡线段，取该直线与闭实体交段的端点。它仍有相同法向，局部解析图沿该直线恒在支撑面上，应越过端点延续，矛盾。因此每个严格迎波法向的 \(D\) 支撑点唯一。另有[第 45 轮的迎波间距](../../experiments/danus/signed-runs/round45-rigidity/0f22026231117439.md)，在任一固定正迎波余量下最终有
\[
 h_D(n)-h_O(n)\ge(\log k/k)^{2/3},\qquad
 h_E(n)=\max_{\bar E}n\cdot X .
 \tag{2}
\]

### 2.1　内切球怎样给真实图

固定 \(c_*=-d_0\cdot n>0\)。任选 \(O_j\) 在 \(n\) 方向的真实支撑点 \(x_j\)，无须局部唯一，取子列 \(x_j\to x\)。以各 \(x_j\) 为原点、\(n\) 为上方，整个实体在 \(z\le0\)。壁点 \(X\) 高度若为 \(-b<z\le0,\ b<\delta\)，沿上方到凸包边界的距离至多 \(-z\)。其内切球也必须在支撑面下，故
\[
 1-\nu_O(X)\cdot n\le -z/r .
 \tag{3}
\]
取小固定 \(b\)。该层内每次竖线穿壁均从实体到流体，因此最多一次。中心内切球又保证每个小水平偏移 \(u\) 都有一个真顶点，顶图 \(h_j\) 满足
\[
 -C|u|^2\le h_j(u)\le0,\quad
 |\nabla h_j(u)|\le C|u|,\qquad D^2 h_j\ge -C I .
\]
最后一个不等式来自逐点与内切球上图比较。缩小固定盘可使斜率任意小。取子列后 \(h_j\) 一致收敛，极限半凸且几乎处处可微。在每个可微点处，给函数加 \(C|u|^2/2\) 后用两侧割线夹逼，得到趋近该点的任意图点上的梯度也收敛。

凡方向 \(w\cdot n\ge\beta>0\)，先令大图盘上斜率小于 \(\beta/8\)，再取足够小的内盘作为出发区域。射线沿大盘每单位时间相对顶图的上升至少为 \(\beta/2\)，在可能横向出盘前已高于零面且有固定余量，因启动深度只有 \(O(|u|^2)\)。这也是后面从短程正端截断点出发所需的**整个方向锥**的逃逸。若只有中心射线畅通，不能推出出射核相位非驻相。

### 2.2　短程反射试探依赖哪些凸性

记 \(q_O=\partial_{\nu_O}U_O\)。在真图上方用紧支竖向乘子积分无散度应力
\[
 2\Re(\partial_i U\overline{\partial_l U})
 -\delta_{il}(|\nabla U|^2-k^2|U|^2).
\]
壁通量是负的截断权乘 \((\nu_O\cdot n)|q_O|^2\)，体积分由 (1) 控制，故内盘 \(\|q_O/k\|_2\le C\)。选择 \(s=k^{-.99}\) 或标量试探可用 \(s=k^{-.999}\)，\(L=ks\)。对真图 \(h\) 的偶核平滑 \(h_s\)，置
\[
 B=s+\frac{|h_s-h|}{s}+|\nabla h_s-\nabla h|
   +s\fint_{|u'-u|\le Cs}|D^2 h(u')|du'.
\]
由半凸性 \(|D^2h|\le\Delta h+C\)，在缓冲盘和局部小盘积分，边界通量中可减任意常梯度。连同 Taylor 积分余项，得到
\[
 \|B\|_1\le Cs,\qquad B(u)\le C(s+\operatorname{osc}_{B_{Cs}(u)}\nabla h).
 \tag{4}
\]

[真顶图短程试探](../../experiments/danus/signed-runs/round49-rigid-top/ff5c9ba09ff917ae.md)的缩放反射、输运和壁面余项只用 (4)、横截性和真图的上方流体。还须重新核实正端截断。反射方向 \(R'=-\nabla\psi+2(N\cdot\nabla\psi)N\) 中 \(N\) 是平滑图上法向，\(|\nabla\psi|=1,\ n\cdot\nabla\psi\ge\beta\)。故 \(R'\cdot n\ge\beta/2\)。截断位置高于真图至少 \(c s\)，其附近法向未必是支撑法向。用上一节的锥，所有方向 \(w\cdot n\ge\beta/4\) 的射线到实体的距离一直至少 \(c' s\)，前段用小斜率和侧向缓冲，后段用已越过的支撑面。把散射场在实体 \(c's/8\) 邻域内截成零、距实体 \(c's/2\) 外保持原样，所得出射体源的 \(L^1\) 范数由 (1) 至多多项式增长。任一源点 \(Z\) 都在分离锥外，故截断处
\[
             |R'+(X-Z)/|X-Z||\ge c''>0 .
\]
尺度化分部每次得 \(L^{-1}\)，正阶距离导数一致有界，取充分多固定次即可。这样原试探的标量余项和角内积界都成立。

### 2.3　逐个支撑点读出位置

记 \(v=d_0+2c_* n\)，\(P_\omega\) 为正交投影至 \(\omega^\perp\)。对 \((v,P_v x)\) 附近的光滑紧支口径 \(f\)，令
\[
 I(\omega)=\int_{\rm top}q_O f(\omega,P_\omega X)e^{-ik\omega\cdot X}dS.
\]
取 \(\beta\) 小于 \(c_*\) 的足够小固定倍数。由逃逸锥，口径可沿平行管传至固定远截面。按[有向直线计算](round-forty-nine-front.md#31局部极限和角度公式)，分层平面核为 \(O((1+k|X-X'|)^{-4})\)，角度 \(L^2\) 误差 \(O(k^{-1})\)。低处各层只用与角度无关的真图上方示性函数，高处整个口径都在逃逸锥中。

另一边，短程试探给主项
\[
 ik\int_{\rm top} f(\omega,P_\omega X)(d-\omega)\cdot\nu_O
                     e^{ik(d-\omega)\cdot X}dS
\]
余项与主项的角内积为 \(o(1)\)。将平方范数中第二图点设为 \(u'=u+\xi/k\)，角积分给可积控制 \(C(1+|\xi|)^{-4}\)，几乎处处的割线与法向收敛允许切平面线性化。对 \(DY^t(\omega-d_0)\) 作傅里叶反演，主项平方范数趋于
\[
 4(2\pi)^2\int_{\rm lim} |f(v_Y,P_{v_Y}Y)|^2
                     |d_0\cdot\nu_Y|dS_Y,\qquad
 v_Y=d_0-2(d_0\cdot\nu_Y)\nu_Y .
\]
口径在中心线附近为一则严格正，因极限斜率在中心附近至多 \(C|u|\)。

远截面上 \(U_O=U_D\)。中心 \(x+Tv\) 在 \(n\) 方向已经高于 \(D\)，其后向直达腿也不碰 \(D\)。若 \(D\) 的 \(n\) 支撑点 \(y\) 不满足 \(P_v y=P_v x\)，参考体两相在这里的梯度都与 \(v\) 分离，收缩口径后反复分部会迫使 \(I\) 范数趋零。这一矛盾给出 \(y-x=t v\)。

取凸包 Hausdorff 极限 \(K\)。在几乎每个迎波法向两支撑函数可微，故 \(x,y\) 分别唯一。令 \(J_*=h_D-h_K\)，则
\[
 J_*=t c_*,\qquad \nabla_{S^2}J_*=t(d_0)_{\tan},\qquad
 \nabla_{S^2}(c_*J_*)=0 .
\]
Lipschitz 乘积在开半球为常数，在赤道趋零，故 \(h_K=h_D\)。这使 \(K\) 在每个严格迎波法向也有唯一的支撑点。取竖轴 \(-d_j\) 的收敛移动标架，按第 2.1 节取中心真顶图。极限 \(D\) 顶图小盘的每个点都对应一个固定严格迎波法向，取该法向的真支撑点必趋于这个点，缩小盘即可由层内唯一性保证这些点落在中心真图上。由一致 Lipschitz 和半凸割线得到真图 \(C^1\) 收敛。这里没有把凸包的平面片当作真实壁片。


## 3　短程试探给出的通量上界

在移动标架上用 \(g,h\) 表示 \(D,O\) 顶图，\(G=-g,\ H=g-h\)。由 (2)，\(H\ge(\log k/k)^{2/3}\)，且 \(H\to0\) 于 \(C^1\)。由 \(D^2 H\le C I\)，沿负梯度走固定小倍的梯度长度，由 \(H\ge0\) 得 \(|\nabla H|^2\le C H\)。这与[上轮](round-forty-nine-flat.md)比较体凸性给的 Hessian 下界方向相反，不能推出沿半圆射线 \(h\) 不增。

取小固定 \(a_1>0\)，令 \(\phi=\chi(G)\)，\(\chi\) 从一非增至零，在 \([0,a_1]\) 为一，从 \(2a_1\) 起为零，各正幂光滑。唯一极限支撑保证四倍子水平集留在盘内。令
\[
 \zeta=k^{-1/2},\quad W=|\nabla G|^2/\sqrt{G+\zeta},\quad
 A=\int W\phi^{1.01} H\,du .
\]
因 \(G/C\le|\nabla G|\le C\sqrt G\)，且存在固定开片上 \(0<G<a_1\) 保持严格余量，\(A=o(1)\) 且 \(A\ge c_1(\log k/k)^{2/3}\)。

令 \(Y=(y,g(y)),\ m=c(-\nabla g,1),\ c=(1+|\nabla g|^2)^{-1/2},\ v=d+2cm\)。在短的双侧无焦坐标 \(X=Y+t v\) 上定义
\[
 \psi=d\cdot Y+t,\quad J=\det D_{y,t}X,\quad A_0=J^{-1/2},\qquad
 w(y)=\phi(y)(C_0-\sqrt{G(y)+\zeta}),\quad a=A_0w,\quad F=a(v-d).
\]
相位保留绝对坐标平移项，\(C_0\) 足够大且固定。\(J(y,0)=1\)，\(\nabla\psi=v\)，\(2v\cdot\nabla A_0+A_0\operatorname{div}v=0\)。在竖直间隙 \(h(u)\le z\le g(u)\) 中，\(t\le0\)，\(|t|\le CH(u)\)，\(u=y+2tc^2\nabla G(y)\)，故 Taylor 展开给 \(G(u)\le G(y)\)，\(\phi(y)\le\phi(u)\)。

要在两壁 \(E=D,O\) 上证
\[
 \int_E q_E a e^{-ik\psi}dS =
 ik\int_E a(d-v)\cdot\nu_E e^{ik(d\cdot X-\psi)}dS+o(kA).
 \tag{5}
\]
对 \(D\) 用 \(q_D=-2ikcp+O(1)\)。对 \(O\) 取 \(s=k^{-.999},L=ks\)，由第 2.2 节，误差除以 \(k\) 后至多
\[
 O(k^{-5})+C L\int (1+|Q|) B(\phi^{.99}+s^4)\,du,\qquad
 Q=q_O/(-2ik).
 \tag{6}
\]
振幅 \(l\ge1\) 阶导数为 \(O_l(k^{(l-1)/4})\)，不超过相应的 \(s^{1-l}\) 尺度。任意固定阶的 \(\phi\) 导数可拆幂估为 \(O_l(\phi^{.99})\)。结合 \(\phi(y)\le\phi(u)\) 与 \(\phi^{.99/4}\) 的 Lipschitz 性，物理 \(Cs\) 邻域权至多 \(C(\phi(u)^{.99}+s^4)\)。

**情形 2。** 图斜率小，\(D^2h\) 的 \(L^{7/5}\) 范数有界。偶核平滑、积分 Taylor 余项和平移给 \(\|B\|_{7/5}\le Cs\)。因 \(B\) 有界，\(\|B\|_2\le C s^{.7}\)。于是 \(L\|B\|_2=O(k^{-.6983})=o(A)\)，(5) 成立。

**情形 1。** 取固定水平方向，使 \(G\) 沿它的二阶导数在整小盘有正下界。可得
\[
 \sup\phi^{.42}H\le C A^{.36},\qquad
 \sup\phi^{.23}|\nabla H|\le C A^{.18},\qquad
 \int\phi^{.8}|Q-cp|^2du\le C A^{.36}.
 \tag{7}
\]
事实上在 \(H(u)=b_0>0,\phi(u)>0\) 处，利用 \(\sqrt H\) 的一致 Lipschitz 性，半径 \(\varepsilon\sqrt{b_0}\phi(u)^{.01}\) 的整盘上 \(H\ge b_0/2,\ \phi\ge c_2\phi(u)\)。若 \(G(u)\ge a_1/2\)，则 \(A\ge c_2 b_0^2\phi(u)^{1.03}\)。其余情况小盘内 \(\phi=1\)，且可设 \(b_0\ge\zeta\)，否则 \(b_0=O(A^{.36})\)。若 \(G(u)\ge\sqrt{b_0}\)，小盘内 \(W\ge c_2 b_0^{.75}\)。若 \(G(u)<\sqrt{b_0}\)，则 \(\sqrt{G+\zeta}\le C b_0^{.25}\)，且盘中固定面积比例上 \(|\nabla G|\ge c_2\sqrt{b_0}\)。因为沿所选平行线一阶导数以一致正速率增加，违反该界的弦内长度至多 \(C c_2\sqrt{b_0}\)。两种情况均得 \(A\ge c_3 b_0^{2.75}\)。由此及 \(|\nabla H|^2\le CH\) 得前两项。

第三项可沿用[双乘子压强比较](round-forty-nine-flat.md#3用竖直乘子代替正曲率)的后半。这里竖直逃逸使 \(U_O\) 在间隙上壁也为零，且法导等于 \(q_D\)。用 \(\phi^{.7}(z-g)m\) 乘应力，余系数 \(O(\phi^{.6}H)\)，下壁有无权压强界，得到
\(\int_{\rm gap}\phi^{.7}|m\cdot\nabla U_O/k|^2\le C A^{.36}\)。
再用 \(\phi^{.8} e_z\)，以 \(U_z=\nabla g\cdot\nabla_u U+(m\cdot\nabla U)/c\) 配方，得
\(\int\phi^{.8}|Q|^2du\le\int\phi^{.8}c^2du+C A^{.36}\)。
对光滑水平截止 \(b\)，用 \(b\bar p\) 在高于容纳球处截断，散射场在此等于参考散射场，逐源相位的竖直导数至少为一，得到混合式
\(\int b Q\bar p\,dS=\int b\,du+O(k^{-1})\)。
代 \(b=\phi^{.8}c^2\)，\(c^2dS-c\,du\) 的密度为光滑系数乘 \(\nabla H\) 加 \(O(|\nabla H|^2)\)。对 \(cp\) 部分分部，对 \(Q-cp\) 用 Young 吸收小倍平方项，得 (7)。

由 (4) 及 \(h=g-H\) 知 \(\sup\phi^{.23}B\le C(A^{.18}+s)\)。于是 (6) 至多
\[
 O(k^{-5})+CL\left(s+s^4+A^{.18}
           \left(\int\phi^{1.18}B^2du\right)^{1/2}\right)
 \le O(k^{-5})+CL(s+s^4+\sqrt s A^{.27})=o(A).
\]
其中 \(k^{-.4985} A^{-.73}\to0\)。这完成 (5)。

两场同用 \(ae^{-ik\psi}\) 在固定小正 \(t\) 带截断，截断带上竖直逃逸到公共无界外域。Green 配对中带上导数项相同，余残差 \(e^{-ik\psi}\Delta a\) 仅付 \(O(k^{1/4})=o(kA)\)。在 \(D\) 上相差为零，在 \(O\) 上 \(F\cdot\nu_O\ge0\)，由 (5) 及三角不等式
\[
 \int_D F\cdot\nu_D\,dS-\int_O F\cdot\nu_O\,dS\le o(A).
 \tag{8}
\]

## 4　用两次分部代替向外单调性

即使没有 (7) 的 \(\sup H\) 界也能得到正通量。取 \(t=-\tau,\ 0\le\tau\le T(y)\)，其中 \(T\) 是到达 \(O\) 真顶图的时间。隐式方程为
\[
 g(y)-T v_z(y)-h(y-T v_h(y))=0.
\]
对 \(T\) 的导数一致小于负常数，所以 \(T\asymp H(y)>0,\ T\to0\) 于 \(C^1\)。隐式二阶式中 \(D^2h\) 带负号，由 \(D^2h\ge-CI\) 得 \(D^2T\le CI\)，于是 \(|\nabla T|^2\le CT\)。

令 \(b=\nabla G(y), S=D^2G(y)\)，\(P\) 为 \(2c^2 b\) 对 \(b\) 的导数，\(B_0=I+t P S\)，置
\[
 \sigma=v_z-(-b^t+t D_y v_z) B_0^{-1}v_h .
\]
直接分块求逆给
\[
 J=\det B_0\,\sigma,\quad
 D_X y[d]=m_0 B_0^{-1} b,\quad D_X t[d]=-1/\sigma,\quad
 m_0=2c^2/\sigma .
\]
有 \(\sigma=1+O(|t||b|^2)\)，且固定 \(S,t\) 后 \(J\) 对 \(b\) 为偶函数。由 \(A_0=J^{-1/2}\) 及 \(A_0|_{t=0}=1\)，
\[
 \partial_b A_0=O(|t||b|),\qquad
 \partial_S A_0=-t N .
\]
矩阵微分用对称矩阵上的 Frobenius 配对。\(N\) 光滑且一致正定，因为 \(b=0\) 时 \(J=\det(I+2tS)\)，在 \(b=t=0\) 延拓得 \(N=I\)。

输运方程给
\[
 \operatorname{div} F=-A_0 d\cdot\nabla_X w-
                  w(v+d)\cdot\nabla_X A_0 .
\]
第一项乘 \(J\) 后至少 \(c_4\phi W\)，因 \(B_0^{-1}\) 接近恒等、\(\chi\) 非增。积分至少 \(c_5 A\)。在 \(G\ge a_1/4\) 上第二项可逐点吸收，因为 \(v+d\) 在 \(t=0\) 切于壁、\(A_0=1\) 且 \(W\) 在该部支撑内有固定正下界。取光滑 \(0\le\theta(G)\le1\)，在 \(G\le a_1/4\) 为一，在 \(G\ge a_1/2\) 为零。只需控制带 \(\theta\) 的实际损失。

由于 \(D_X y[v]=0,\ D_X t[v]=1\)，用 \(t=-\tau\) 展开链式法则得
\[
 (v+d)\cdot\nabla_X A_0
 =\tau m_0\sum_{i,a,b'} N_{ab'}G_i G_{iab'}
       +O(\tau|\nabla G|^2+\tau^2|S||\nabla G|).
\]
第二个余项来自 \(B_0^{-1}b-b=O(\tau|S||b|)\)。令
\[
 K=\theta w\int_0^T \tau J m_0 N\,d\tau\ \ge c_6\theta T^2 I .
\]
由 \(\partial_{ab'}(|\nabla G|^2/2)=\sum_i(G_i G_{iab'}+G_{ia}G_{ib'})\)，主损失恰为
\[
  \tfrac12\int\operatorname{div}\operatorname{div}K\,|\nabla G|^2
     -\int\sum_{i,a,b'} K_{ab'}G_{ia}G_{ib'} .
 \tag{9}
\]
无边界项。第二项有利，用 Young 吸收 \(C\int\theta T^3|S||\nabla G|\)，总余项至多 \(C\int\theta(T^2+T^4)|\nabla G|^2\)。

为核实 (9) 第一项，写 \(K(y)=\widehat K(y,T(y))\)。固定上限的偏导满足
\[
 \begin{aligned}
 |\widehat K_{yy}|&\le C_{a_1}T^2(1+1/\sqrt{G+\zeta}),&
 |\widehat K_{yT}|&\le C_{a_1}T,\\
 |\widehat K_{TT}|&\le C,&
 0\le\widehat K_T&\le CT I .
 \end{aligned}
\]
最后两项不用微分截止，常数与 \(a_1\) 无关。含 \(D^2T\) 的项为 \(\widehat K_T:D^2T\)，只需其上界 \(CT\)，无需控制负特征值。结合 \(|\nabla T|^2\le CT\)，得到
\[
 \operatorname{div}\operatorname{div}K
 \le CT+C_{a_1}\big(T^{3/2}+T^2/\sqrt{G+\zeta}\big)
\]
在 \(G\le a_1/2\) 上，外部为零。乘 \(|\nabla G|^2\) 后，第一项积分至多
\(C\sqrt{a_1+\zeta}\int_{G\le a_1/2} T W\)。
其余项连同上述余项对固定 \(a_1\) 为 \(o(1)\int_{G\le a_1/2}T W\)。先取小 \(a_1\)，再增大 \(k\)，可保留至少一半正项。横向无通量，散度定理使 (8) 左端至少 \(c_7 A\)，矛盾。

## 5　对上轮前驱及焦点猜想的反驳式复核

* 重新核对 [Vasy 定理 8.1](https://virtualmath1.stanford.edu/~andras/psmcrrb.pdf#page=49)、[定义 1.1](https://virtualmath1.stanford.edu/~andras/psmcrrb.pdf#page=5)、[第 7 页的正则性范围](https://virtualmath1.stanford.edu/~andras/psmcrrb.pdf#page=7) 与 [Le Rousseau 等定义 1.3](https://msp.org/apde/2017/10-4/apde-v10-n4-p07-s.pdf#page=9)。实际需要的是零迹、右端光滑情形的能量波前沿极大广义折射线传播。一般只保证波前由这样的曲线组成，不能擅自改为每一条可选曲线都携带波前。凸参考体的后追逐条检验，包括无限阶平坦切触。未用排除无限阶接触之后才有的全局流唯一性。无波前只直接给切向和时间正则性。[第 11 轮第 4.2 节](round-eleven-reach.md)以倍增频率隔离误差，最后通过零迹椭圆估计取法向导数，避免把一般的 \(b\) 正则性当作全方向正则性。
* 横向越界用[第 6 轮共同根投影](round-six-tube.md)，同时追踪两个共轭等式，依赖连通载体、平方根分支的局部延拓和边界阈值的严格余量。由越界开球中的每条轴线离开有界分支需经过零点，才能推出与有内点投影冲突。单根本身不构成矛盾。[穿壁步骤](../../experiments/danus/signed-runs/round11-edge/52e51b14fe7f6931.md)仅在已到达的正则迎波片上使用，未假定封口公共分量上处处等场。
* 真正穿壁到 \((\log k/k)^{2/3}\) 需要[解析反射估计](../../experiments/danus/signed-runs/round45-transfer/b073eba513bac328.md)。重核反射核方程中 \(k^2\) 的消去、对易子和双重积分的 \(((n-1)!)^2\) 分母。指数损失 \(e^{C k h^{3/2}}\) 在任意固定倍该深度仅是多项式。关键是[第 45 轮](../../experiments/danus/signed-runs/round45-rigidity/0f22026231117439.md)先用解析输运和四维修正把快速小误差变成精确零迹解。普通的光滑渐近展开不能直接穿壁。第 49 轮对移动真图的角测度与压强核算未发现新的致命问题。
* 反射的焦点猜想还缺从固定短管到第二张零面的实际传播。即使球面正入射，沿中心线的首项振幅来自 \(\det(I+tL)^{-1/2}\)，它在焦点失去光滑逆坐标。该公式自身无法给出焦点处真实场奇性、全场能量集中或阻止相位抵消的下界。一般非凸内体还可能出现遮蔽和局部能量放大。本文没有把猜想用作前提，矛盾在无焦的固定短管内完成。若全平坦而无第 1 节第二项的积分界，(4) 只有 \(\|B\|_2=O(\sqrt s)\)，在 (6) 中不够。单靠半凸顶图也不能复制上轮沿半圆不增的估计。

## 6　证据

| 结论 | Danus 事实 | 核验 | 归档 |
|---|---|---|---|
| 非凸比较体支撑恢复 | [4034ee9f9c851de0](../../experiments/danus/signed-runs/round50-counter-front/4034ee9f9c851de0.md) | [d114386785e57403](../../experiments/danus/signed-runs/round50-counter-front/verification.json) | [原始回执](../../experiments/danus/signed-runs/round50-counter-front/receipt.json) |
| 单侧内切球与通量排除 | [91288e820763b61b](../../experiments/danus/signed-runs/round50-counter/91288e820763b61b.md) | [1709377263cb9201](../../experiments/danus/signed-runs/round50-counter/verification.json) | [原始回执](../../experiments/danus/signed-runs/round50-counter/receipt.json) |

第 1–4 节是这两次独立 AI 文本审稿的中文推导，第 5 节是本轮独立的逐步复核。固定参考体的传播法则列为外部输入。未把上述 PDE、凸几何和渐近误差交给 Lean 内核。
