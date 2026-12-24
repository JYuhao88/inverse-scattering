# 第 1508 轮　沿轴连接排除的逆审及去掉倒数法向矩条件

[主稿](waist-1508.md) · [公共壁荷](common-1007.md) · [Morawetz 乘子](collar-1432.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

**纸笔复核及加强候选。** 主稿所列几何、两侧差室谱隙及中心局部极限条件下，沿轴排除的推理通过。可把主稿 (1) 整体替换为
\[
            (x-4Re_3)\cdot\nu_i(x)\ge0
                    \quad (x\in\partial D_i\setminus B_h).          \tag{A}
\]
允许左端为零，不要求其倒数可积，不要求外段面积有界。代价是先得到较粗的 \(A=O(R^2)\)，然后多消一次轴向矩。以下给出原估计复核及加强版完整证明。没有处理长管横向谱隙失效、远端严重倒扣或中心材料极限出现密封腔的情形。

## 一　几何与原乘子

记 \(e=e_3,\ P=e^{iz},\ Y=x-4Re,\ r=|Y|\)，沿用[主稿第一节](waist-1508.md)其余条件。局部归一化取 \(A=1+\sum_i\|U_i\|_{L^2(B_{h+b+10})}\)，其中 b 为管横向半径上界。\(U_i\) 为向材料补零的总场，\(v_i=U_i-P\) 在外域为散射场，\(\mu_i=q_i\,dS,\ q_i=\partial_{\nu_i}U_i\)。取全变差和 \(M=\|\mu_1\|+\|\mu_2\|\)。

反设存在同测列。设 \(G\) 为无界公共外域，\(Q_i=X_i\setminus\bar G,\ w_i=U_i-1_GU_i,\ H=|w_1|+|w_2|\)。需用[公共壁荷一、二节](common-1007.md)对相异合法连通同测对的结论
\[
   w_i\in H_0^1(Q_i),\qquad
   |\mu_1|+|\mu_2|\ \le\ (\Delta+1)H .                              \tag{B}
\]
特别 Q 包含各自全部有界公共口袋。不能只在单侧相减的材料区用该式。每个 \(Q_i\subset B_{CR}\)，在 \(h<z<2R\) 又都落在 \(|x'|\le b\)，因超出柱面可沿同高度径路逃逸。(B) 取等于一的紧支截断给
\[
                           M\le \int H .                            \tag{C}
\]
在中心固定球上取局部非负截断得 \(\|\mu_i\|_{B_{h+b+8}}\le CA\)。Caccioppoli 估计给 \(\int_{B_{h+b+8}}|\nabla U_i|^2\le C A^2\)，用零迹测试即可。若两件有共同分离分量，(B) 会失效。

在一件外域中省略下标。取 \(\phi=\phi(r)\)，用
\[
 J(v)=2\Re\big((Y\cdot\nabla\bar v+\bar v+i\phi\bar v)\nabla v\big)
                              +Y(|v|^2-|\nabla v|^2).
\]
齐次方程给
\[
 \operatorname{div}J(v)=|\nabla v|^2+|v|^2
                              -2\phi'(r)\Im(\bar v\partial_r v).
\]
对 \(\phi=r\) 即为主稿的非负平方。对下文的 \(\phi=\max(r,R_*)\) 也非负，且在内球中为能量。J 连续，不产生界面项。各固定实验在无穷远的通量趋零，由出射展开可逐个 R 先取无穷极限。

令 \(\chi=0\) 于 \(B_{h+1}\)，外于 \(B_{h+2}\) 为一，\(0\le\chi\le1\)。积分时内界法向是 \(-\nu\)。设 \(m=Y\cdot\nu\)，直接代 \(v=-P,\nabla v=q\nu-\nabla P\) 给
\[
 J(v)\cdot\nu=m|q|^2
         -2\Re\big((Y\cdot\nabla\bar P+\bar P+i\phi\bar P)q\big)
         +J(P)\cdot\nu .                                            \tag{D}
\]
\(m\Re(\bar q\partial_\nu P)\) 两项相消。原假设下用 \(\phi=r\)，中项由 \(\tfrac12 m|q|^2+CR^2/m\) 控制，(1) 给 \(\int\chi\,dS\le CR^2\)。故 \(\int\chi m|q|^2\le CR(A^2+R^2)\)，再用 Cauchy–Schwarz 及中心界即 \(M\le CR(A+R)\)，符号及幂次均正确。

## 二　弱星形就足够

现在只设 (A)。取 \(R_*=(C+10)R\) 使 \(B_{CR}\subset\{r<R_*\}\)，\(\phi=\max(r,R_*)\)。在有截断的一侧由散度公式
\[
 \int_{X}\chi\operatorname{div}J(v)
         =-\int_{\partial D}\chi J(v)\cdot\nu
                          -\int_X\nabla\chi\cdot J(v).
\]
右端第二项模至多 \(CR A^2\)。在 (D) 中丢掉带负号的非负二次项，中项模至多 \(CR\|\mu_i\|\)。最后一项无需控制面积，利用 P 在实体内也解齐次方程，
\[
       \int_{\partial D}\chi J(P)\cdot\nu
          =\int_D(2\chi+\nabla\chi\cdot J(P)),\qquad
       \left|\int_{\partial D}\chi J(P)\cdot\nu\right|\le CR^3 .
\]
因 \(\phi\) 在整个实体内恒定，\(\operatorname{div}J(P)=2\)。这样得到
\[
 \sum_i\|U_i\|^2_{L^2(B_{CR})}
                       \le C R(A^2+M+R^2).
\]
这里先估外域散射场，再加 P，截断空缺部分由 A 控制。故 (C) 及体积界给
\[
 M\le C R^2(A+\sqrt M+R),\qquad
 \boxed{\ M\le C R^2(A+R^2)\ }.                                     \tag{E}
\]
这是整个加强所需的唯一新全局出射估计。

## 三　截面谱隙如何控制每一件的实际压力

对 \(h+3<s<2R-3\)，\(\theta=\zeta(z)e^{-\eta|z-s|}\)，\(\zeta\) 取主稿两端截断。由 \(H_0^1(Q_i)\) 中的紧支逼近，几乎每一 z 切片确在相应截面的零迹空间。将 \(\theta^2\bar w_i\) 用作测试，横向谱隙给
\[
 \delta\|\theta w_i\|_2^2\le \|\nabla(\theta w_i)\|_2^2-\|\theta w_i\|_2^2
                                      =\|\theta'w_i\|_2^2.
\]
吸收 \(2\eta^2<\delta\)。左端截断层由 A 控制，右端用 \(U_i=P-\Phi*\mu_i\) 及单位球内平移一致的基本解二范数界，给 \(C(1+M)\)。故
\[
 \|H\|_{L^2(|z-s|<1)}
       \le C\big(A e^{-\eta(s-h)}+(1+M)e^{-\eta(2R-s)}\big).
\]
同界在任意固定厚度的内子层由有限覆盖成立。以 (B) 作截断测试，写 \(\sigma_i=1_{\{z<R\}}\mu_i,\ \tau_i=\mu_i-\sigma_i\)。由 (E) 得某个 \(a>0\)
\[
  \int e^{a|y|}d|\sigma_i|(y)\le CA,\qquad
        \|\tau_i\|\le CR^2(A+R^2),\qquad
        \operatorname{supp}\tau_i\subset \{y_3\ge R,\ |y|\le CR\}.     \tag{F}
\]
此外在腰间 \(p=Rte,\ \alpha\le t\le\beta,\ 0<\alpha<\beta<1\) 时
\[
            \int_{|y-p|<1}|p-y|^{-1}\,d|\mu_i|(y)
                            \le C(A+1+M)e^{-cR}.                    \tag{G}
\]
确实 \(\cos|y-p|/(4\pi |y-p|)\) 乘半径 1 至 1.5 的截断，非负且在单位球内与 Newton 核可比。作用于 (B)，奇点贡献 \(-H(p)\le0\)，余项由固定厚度的层界给出。在 p 上先正磨光，最后用 Fatou 即可。这里避免了对细管半径或法导最大值的假设。

## 四　从远幅分离两端，并得到 \(A=O(R^2)\)

若沿子列 \(A/R^2\to\infty\)，则由光学定理及 \(F_i=-(4\pi)^{-1}\widehat\mu_i|_{S^2}\) 有
\[
          \|F_i/A\|_2^2\le C M/A^2\to0.
\]
约定 Fourier 核为 \(e^{-i\omega\cdot y}\)。取共同子列使 \(\sigma_i/A\) 弱收敛到有限测度 \(\sigma_i^\infty\)。由 (F) 有一致指数矩，傅里叶变换在球面上一致收敛且极限实解析。远端归一化测度 \(\lambda_i=\tau_i/A\) 的总变差 \(O(R^2)\)，方向 \(\widehat y\) 在 \(\omega_3\ge1/C\) 内。对支于 \(|\omega_3|<1/(2C)\) 的光滑测试，球面相位无驻点，任意次分部积分给 \(\widehat\lambda_i\to0\) 于该带的分布意义。因此 \(\widehat{\sigma_i^\infty}\) 在带内为零，解析性迫其在整球为零。再由总远幅小得到
\[
                         \widehat\lambda_i|_{S^2}\to0
                              \quad\text{于 }L^2(S^2).              \tag{H}
\]

**远端反传的高阶余项。** 仅用一次驻相余量 \(O(R^{-2})\) 还不足以乘上述 \(O(R^2)\) 的总变差。取光滑 \(\chi_-\) 在 \(\omega_3\le-1/(2C)\) 为一，在 \(\omega_3\ge-1/(4C)\) 为零。对固定紧集内的 x 及 (F) 的远端 y，令 \(q=(y-x)/|y-x|,\ d=|y-x|\)。有
\[
 \int_{S^2}\chi_-(\omega)e^{i\omega\cdot(x-y)}\,dS_\omega
              =\frac{2\pi e^{id}}{i d}+O_N(d^{-N})                  \tag{I}
\]
对任意 N 一致。以 q 为极轴，在 \(t=\omega\cdot q\) 上取 \(\chi_-\) 的纬圈积分。它在 \(-1\) 的固定邻域恒 \(2\pi\)，在 \(1\) 的固定邻域恒零；中段各阶导数一致有界。一次分部积分取下端点，余下导数紧支于中段，可继续任意次。这里要把 x 纳入相位。于是 \(\Phi(x-y)\) 等于左端乘 \(i/(8\pi^2)\) 加任意逆幂误差。由 (H) 与 \(N>2\)，\(\Phi*\lambda_i\to0\) 于每个紧集一致。原稿的 \(O(R)\) 归一化远端变差只用首项和二次余量已经足够。

由 (F) 的紧性与基本解平移的局部二范数连续性，
\[
             U_i/A\ \longrightarrow\ -\Phi*\sigma_i^\infty
                                      \quad\text{强 }L^2_{\rm loc}.  \tag{J}
\]
具体可先舍去指数小尾，再把紧 y 集到观测球二范数空间的连续函数 \(y\mapsto\Phi(\cdot-y)\) 用有限维单位分解一致逼近。该收敛保留 A 定义中的中心质量。

**指数尾源的无源半空间。** 此处普通紧支源的 Rellich 结论不能直接照搬。设 \(\sigma=\sigma_i^\infty\)，支于 \(y_3\ge-h\)，有指数矩，\(\widehat\sigma=0\) 于实单位球。对 \(x_3<-h-1\) 作水平 Fourier 变换，
\[
 \mathcal F_{x'}(\Phi*\sigma)(\xi,x_3)=
    \frac{i e^{-i\gamma x_3}}{2\gamma}
       \int e^{-i\xi\cdot y'} e^{i\gamma y_3}\,d\sigma(y),\qquad
    \gamma=\sqrt{1-|\xi|^2},\quad \Im\gamma\ge0 .
\]
平方根在内圆取正。可先用波数 \(1+i\epsilon\)，水平变换后解一维出射方程，令 \(\epsilon\downarrow0\)。圆周 \(|\xi|=1\) 附近分母的逆至多 \(C|1-|\xi|^2|^{-1/2}\)，局部可积，间隔一保证大频尾可积。无额外圆周分布。内圆上的积分由远幅为零而消失。任取实单位横向 d，令 \(\xi=d\cos\zeta,\ \gamma=\sin\zeta\)。积分关于 \(\zeta\) 在 \(0\) 附近全纯，且在整个正虚轴每个有限点附近全纯，因 \(\Im\gamma\ge0\) 的轴段有下方支撑和指数矩。由实小正角上的零值，沿正虚轴延拓到 \(\xi=d\cosh u,\ \gamma=i\sinh u\)。故外圆亦为零，势在下方开半空间为零。

由局部距离函数收敛，\(\operatorname{supp}\sigma_i^\infty\subset K_i\)。补集连通给势在整个补集为零。再由 (J) 的强收敛及 \(1_{D_i}\to1_{K_i}\) 的局部一范数收敛，势在 \(K_i\) 上亦几乎处处为零，因各 \(U_i\) 在自身材料补零。与 A 的归一化矛盾。故 \(A=O(R^2)\)。若保留原稿 (1)，同证只需反设 \(A/R\to\infty\)，得 \(A=O(R)\)。

## 五　轴向矩消去

此时 \(M=O(R^4)\)，中心指数矩 \(O(R^2)\)。选 \(\varphi\in C_c^\infty((\alpha,\beta);\mathbb R)\) 使
\[
       \int\varphi=1,\qquad
       \int\varphi(t)t^{-1}\,dt=\int\varphi(t)t^{-2}\,dt=0.
\]
这些函数在该段线性独立，故存在有符号的测试函数。在第一件闭材料中的轴段，
\(0=\int\varphi(t)e^{-iRt}U_1(Rte)\,dt\)，入射贡献为一。

远端 \(y_3\ge R\) 时令 \(d(t)=|te-y/R|\)。有 \(d\ge1-\beta,\ d'(t)-1\le-1\)，各需用的导数一致有界。对 \(\varphi(t)e^{iR(d(t)-t)}/(4\pi R d(t))\) 作四次分部积分，积分为 \(O(R^{-5})\)，乘远端变差为 \(O(R^{-1})\)。

中心在 \(|y|\le\alpha R/2\) 时一致有
\[
 e^{-iRt}\Phi(Rte-y)=\frac{e^{-iy_3}}{4\pi}
   \left[\frac1{Rt}+\frac{y_3+i|y'|^2/2}{R^2t^2}\right]
                     + O\big(R^{-3}(1+|y|^4)\big).
\]
余项可直接对实相位用 \(|e^{i\theta}-1-i\theta|\le\theta^2/2\)，不要求整个截断球上的相差小。两项均被矩消去，余项按 (F) 积分为 \(O(R^{-1})\)。其余中心源若离轴点至少一，由指数矩抛掉，近于一则用 (G)。故零等式右侧为 \(1+O(R^{-1})\)，矛盾。若用原稿的锋利界，中心只需消去 \(1/t\) 一项，远端只需两次分部积分。

本证明只需一件包含该轴段。甚至每个 t 只需至少一件包含轴点，另一件的场在那里等于其差室补零值，由 (B) 及局部次调和均值和 (5) 指数小，仍可用同一件积分。没有要求两壁共用同一根外露杆。

## 六　量词边界

中心极限的距离收敛用于约束支撑，材料占据条件独立用于 (J) 的内部消失。只有闭材料的 Hausdorff 极限是一个实心闭体，不能推出材料指示函数在内部趋于一。细网格的极细实管可在 Hausdorff 意义充满整个球，同时材料体积趋零。该几何例只反查这一推论，并非同测对。若只取局部弱星 \(1_{D_i}\rightharpoonup\rho_i\)，只要 \(\rho_i>0\) 在 \(K_i\) 上几乎处处，同样由强二范数收敛推出内部消失。中心极限有额外有界补分量时，下方半空间的零值未必能传入，故没有由此删除补集连通条件。
