# 第 1304 轮　镜像对的单实相归约与倏逝开片上的实壁荷

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [1202 同向共壁](plane-1202.md) · [885 镜像口袋](channel-885.md) · [1296 强度](intensity-1296.md)

本稿考察真实单件 D 与其镜像，允许共同远幅随 D 改变。镜面上的一个实方程就能检测完整复同测。在 D 横跨镜面时，还可只取 D 的一份实壁荷，给出倏逝频率任意开片上的充要条件。若镜面还穿过隐藏流体或含正面积接触，条件中会出现唯一的一份实平面荷。对半空间内有序、无口袋的两件，最后给出只配一列实室模的等价问题。未找到非对称解。

## 一　外镜面的单实方程

用坐标 \(X=(x,y)\in\mathbb R\times\mathbb R^2\)，取
\[
 \Pi=\{x=0\},\quad S(x,y)=(-x,y),\quad d=(0,d'),\quad |d'|=1,
 \qquad P=e^{ikd'\cdot y}.
\]
取原题合法体 D，\(U=P+u^s\) 为真实总场，向 D 补零。\(SD\) 的真实场为 \(U\circ S\)。令 \(X_D=\mathbb R^3\setminus\bar D\)，\(G=(X_D\cap SX_D)_\infty\)，令 \(\Pi_\infty\) 为 \(\Pi\setminus\bar D\) 的平面无界分支。对任意预先选定的 \(\theta\in\mathbb R\)，以下条件等价。

1. D 和 \(SD\) 对 P 的全方向复远幅相等。
2. 在 \(\Pi\cap G\) 的一个非空相对开片上有 \(\partial_x\Re(e^{-i\theta}U)=0\)。
3. 在 \(\Pi_\infty\) 的一个非空相对开片上有 \(\partial_x|U|^2=0\)。
4. 在 \(\Pi_\infty\) 的一个非空相对开片上有 \(\Im(\bar U\partial_x U)=0\)。

同测时由 Rellich 与唯一延拓，\(U=U\circ S\) 于 G，故三个读数在整个 \(\Pi\cap G\) 为零。反之，条件 2 给 \(\Re[e^{-i\theta}(U-U\circ S)]\) 在该片零 Cauchy 数据，由唯一延拓在 G 恒零。两入射相消，括号内为转相后的纯出射解。沿每条远射线取两列半径使 \(kr\) 分别为整周及整周加 \(\pi/2\)，由实部为零得复远幅为零。

条件 3、4 中任一个由实解析性传到整个 \(\Pi_\infty\)。在镜面沿 \(X=r\omega,\ \omega=(0,\omega')\) 写
\[
 u^s=\frac{e^{ikr}}{r}a_\omega(1/r),\qquad
 \partial_x u^s=\frac{e^{ikr}}{r}b_\omega(1/r).
\]
两函数在零点附近解析，有一致正收敛半径。确实，真实散射项是紧壁荷的出射单层，核中的
\(\sqrt{1-2t\omega\cdot Z+t^2|Z|^2}\) 在 \(t=0\) 取一，减一后除以 t 仍解析，源点 Z 在固定紧集。先对观察变量求导的核也有同样性质。由 \(\partial_xP=0\)，
\[
     \bar U\partial_x U=
        e^{ikr(1-d\cdot\omega)} b_\omega(1/r)/r
               +\overline{a_\omega(1/r)}b_\omega(1/r)/r^2 .
\]
若 \(\omega\ne d\)，首项的频率严格为正。若 b 有首个非零系数，乘回相应的 r 幂，再取使首项实部或虚部分别为正负极值的半径列，得矛盾。因此 b 恒零，余下一个方向由连续性补齐。于是在远处镜面 \(\partial_x U=0\)，回到条件 2。这里用平面无界分支保证了沿镜面的解析传播，未把有障碍隔断的任意平面开片当成可传播到远处。

## 二　一份实压力与半空间条件

以下另设 \(D\cap\Pi\ne\varnothing\)，故有一个平面开片处在 D 的内部。无需假定镜面对壁处处横截。令 \(\nu_D\) 从 D 指向流体，固定上述任一相角，取
\[
 f=\Re(e^{-i\theta}U),\quad p=\Re(e^{-i\theta}\partial_{\nu_D}U),
 \quad \rho=p\,dS_{\partial D},\qquad
 \mu=1_{\{x>0\}}(\rho-S_*\rho).
\]
推前测度用星号。特别 \(\rho-S_*\rho=\mu-S_*\mu\)，即使原壁在镜面上有正面积也成立。记
\[
 K_\Pi=\Pi\setminus(D\cup G),\qquad
 E_p(\xi)=\int_{x>0}e^{-x\sqrt{|\xi|^2-k^2}-i\xi\cdot y}\,d\mu(x,y)
                   \qquad(\xi\in\mathbb R^2,\ |\xi|>k).
\]
平面认作 \(\mathbb R^2\)。\(K_\Pi\) 紧，可能包含隐藏流体截面及壁上的点。取任一非空开集 \(B\subset\{|\xi|>k\}\)。

**定理。** 第一节的同测等价于存在实 \(\tau\in L^\infty(\Pi)\)，支于 \(K_\Pi\)，使
\[
                     E_p(\xi)=\widehat\tau(\xi)\quad(\xi\in B),
 \qquad \widehat\tau(\xi)=\int e^{-i\xi\cdot y}\tau(y)\,dy .           \tag{1}
\]
此 \(\tau\) 唯一。特别地，只要 \(E_p=0\) 在 B 成立，不论 \(K_\Pi\) 大小均足以推出同测。若 \(|K_\Pi|_2=0\)，这个无平面荷条件也必要，例如镜面与壁横截且 \(\Pi\setminus\bar D\) 全在 G 时。不能只检查壁外可达性而忽略镜面上的正面积接触。

还可将 (1) 换成一个实方程。取 \(y_0\) 在 \(\operatorname{supp}\mu\) 的平面投影与 \(K_\Pi\) 的联合闭凸包之外，则只须
\[
                \Re\!\left[e^{i\xi\cdot y_0}
                       (E_p(\xi)-\widehat\tau(\xi))\right]=0
                         \qquad(\xi\in B).                           \tag{2}
\]
这里保留真实 D 的一次正问题。任意试验荷通过 (1) 并不能代替物理压力。

## 三　从开片到全镜面的分布法导

用 \(L=\Delta+k^2,\ \Phi(X)=e^{ik|X|}/(4\pi |X|)\)，故 \(L\Phi=-\delta_0\)。平面荷写 \(\tau\delta_\Pi\)。置
\[
       \eta=\mu-\tau\delta_\Pi,\qquad
       A=\Phi*\mu,\qquad r=\Phi*(\rho-S_*\rho)=A-A\circ S .
\]
先证 (1) 等价于 \(\Phi*\eta\) 在充分大的球外为零。考虑整函数
\[
       J(z,w)=\int e^{-wx-iz\cdot y}\,d\eta(x,y),\qquad
       w^2=z_1^2+z_2^2-k^2 .
\]
所写约束是光滑连通的复二次曲面。在右侧非零的底空间，两点可用复直线绕过有限个禁点相连，绕光滑分支点一周可换根，分支点本身由连续性接上。(1) 是正根图上一个实开片的零值。以 z 作局部复坐标，逐变量恒等定理给复开片零值，继而整曲面为零。在 \(w=ik\omega_x,\ z=k\omega_y\) 得 \(\widehat\eta(k\omega)=0\) 于单位球面。由出射势的远幅公式及 Rellich 即得球外为零。反向用同一曲面，在 \(\omega_x>0\) 取 \(z=k\omega_y\) 的实开片开始即可。

为核对 (2)，令 \(T(x,y)=(x,2y_0-y)\)。由实荷性，(2) 意味着 \(\eta+T_*\eta\) 的上述读数为零。其出射势在大球外为零。两份支撑由经过 \(y_0\) 的一条平面直线沿 x 延成的平面严格分开，留有空带。在该带两个势之和处处为零，由大球外沿空带延拓即可。故在无 \(\eta\) 的一侧取 \(\Phi*\eta\)，在另一侧取 \(-\Phi*(T_*\eta)\)，可于空带拼成整空间出射齐次解。此解为零，故原势在无 \(\eta\) 的一侧为零，延至大球外得 (1)。反向显然。

以下明确全平面法导的取法。对紧支有限测度 \(\mu\) 且 \(\mu\) 在 \(\Pi\) 无质量、支在闭正半空间，\(\partial_x A(x,\cdot)\) 从两侧趋向同一平面分布 \(\Theta\)。事实上，对平面测试 \(\psi\in C^\infty_c\)，把核先对 y 积分。令 \(a=x-x_Z,\ R_a=(a^2+|y-y_Z|^2)^{1/2}\)，导数核为
\[
       \frac{a e^{ikR_a}(ikR_a-1)}{4\pi R_a^3}.
\]
对有界 a 和紧集源点，乘 \(\psi\) 后绝对积分一致受控，因
\(\int_0^\infty |a|s(a^2+s^2)^{-3/2}ds=1\) 对 \(a\ne0\) 成立。于 \(a=0\) 指定任一有界积分代表，不影响几乎处处的切片，因导数核在三维局部可积。对非镜面源点，\(x\to0\) 时最终离开奇点。用总变差支配收敛得两侧同一极限，包括测试函数随 x 光滑变化时。因此
\[
             \operatorname{Tr}_{\Pi}\partial_x r=2\Theta .           \tag{3}
\]
这一步允许支撑任意贴近镜面，未对截出的半壁荷假设光滑延拓。

若 (1) 成立，\(\Phi*\eta=0\) 在整个 \(x<0\)，由球外唯一延拓。故在负侧 \(A=\Phi*(\tau\delta_\Pi)\)。在 \(x=-\epsilon\) 后者的导数核为
\[
 \frac{\epsilon}{4\pi(\epsilon^2+|y|^2)^{3/2}}
              e^{ik(\epsilon^2+|y|^2)^{1/2}}
              (1-ik(\epsilon^2+|y|^2)^{1/2}).
\]
前一分式质量 \(1/2\)，向原点集中，后两因子的积在原点趋一，紧集上差值为 \(O(\epsilon^2+|y|^2)\)。测试后取极限得到正号 \(+\tau/2\)。由 (3) 得
\[
              \boxed{\operatorname{Tr}_{\Pi}\partial_x r=\tau}
                     \quad\text{于整个平面分布意义}.                  \tag{4}
\]
由于 \(\rho-S_*\rho=\eta-S_*\eta\)，r 还在大球外为零。不同平面荷若通过同一开片检验，(4) 已给唯一性。取 \(\tau=0\) 时也可读成实余弦单层在镜面的平均法导为零，奇差 r 消去了镜面上可能有的原荷。

## 四　真实场补回另一相，反向切出平面荷

先从 (1) 出发。令 \(F=f-f\circ S\)。真场补零的分布方程给 \(Lf=\rho\)，从而
\[
                   H=F+r,\qquad LH=0\quad\text{于 }\mathbb R^3 .
\]
H 是整解析奇解。\(D\cap SD\) 包含 \(D\cap\Pi\) 的空间邻域，那里 \(F=0\)。故在这个非空平面开片上 \(H=0,\ \partial_x H=\tau=0\)，后一式用 (4) 与支撑条件。Cauchy 唯一性给 \(H=0\) 于全空间。因此 \(F=-r\) 在大球外为零，由第一节的实出射读数得到完整复同测。在这个方向上，要求 \(\tau\) 在 \(D\cap\Pi\) 的一个非空开片为零就够。若 D 不穿过镜面，本步失去整解的零 Cauchy 初值。

反之，若同测，则 F 在 G 为零，紧支。由分布卷积 \(r=\Phi*LF=-F\)，故 r 是实的局部 Lipschitz 函数，沿镜面为零。两侧分布迹 (3) 存在，且由有界一阶导数给出有界实密度，记为 \(\tau\)。r 在 \(D\cap SD\) 和 G 都为零，故 \(\operatorname{supp}\tau\subset K_\Pi\)。还须核对半空间截断方程
\[
                 L(1_{\{x>0\}}r)=-\mu+\tau\delta_\Pi .              \tag{5}
\]
用一维平滑阶跃 \(\chi_\epsilon\) 逼近正半轴指标，令其导数为支于 \((-\epsilon,\epsilon)\) 的非负单位质量近似恒等核。分布乘积公式给
\[
 L(\chi_\epsilon r)=\chi_\epsilon Lr+
         \chi_\epsilon'\partial_x r+\partial_x(\chi_\epsilon'r).
\]
第一项趋于 \(-\mu\)，因 \(Lr=-(\rho-S_*\rho)\) 在镜面无质量。第二项由 (3) 趋于 \(\tau\delta_\Pi\)。末项趋零，因为 r 在紧集上为 \(O(|x|)\)。这证明 (5)。左边是紧支分布受 L 作用，故 \(\widehat\eta(k\omega)=0\)。第三节的反向延拓给 (1) 在所有 \(|\xi|>k\) 成立。

平面荷可逐区核查。在镜面上的隐藏流体内 \(\tau=-2\partial_x f\)。在 \(\Pi\cap\partial D\) 上，横截点集平面零测，其余点 \(\nu_D=\pm e_x\)，沿 x 两侧一边实体、一边流体，故几乎处处 \(\tau=-(\nu_D\cdot e_x)p\)。这些式子由 \(r=-F\) 的单侧导数和有界收敛得到。于是无荷条件在给定同测对上恰要求这份迹也为零。没有由公开同场推出隐藏流体中的镜像同场。

## 五　有序镜像对只需一列实室模

给出不含平面未知荷的一个调壁问题。设 \(X_D\cap SX_D=G\) 连通，\(\partial D\) 与镜面横截，D 在正半空间一侧较小。准确地，设
\[
 Q=\{x>0\}\cap(SD\setminus\bar D),\quad
 \Gamma_{\rm in}=\partial D\cap\{x>0\},\qquad
 \Gamma_{\rm out}=S(\partial D\cap\{x<0\}).
\]
假设 Q 非空、有界 Lipschitz，两开面分别在 \(SD\) 及 \(X_D\) 内，且除公共棱外恰为 Q 的全部边界。记 \(n_Q\) 为室外法向。在这些假设和第二节穿面条件下，同测等价于存在实 \(v\in H^1_0(Q)\) 使
\[
   Lv=0\ \text{于 }Q,\qquad
   \partial_{n_Q}v=
   \begin{cases}
       -p & \Gamma_{\rm in},\\
       p\circ S & \Gamma_{\rm out}.
   \end{cases}                                                     \tag{6}
\]
两份数据合起来按整个边界的弱法导等式理解。p 取一次预定实相，无需另给第二相。

确实同测时取 \(v=f|_Q\)。第一面室外法向是 \(-\nu_D\)，第二面朝向 G，f 在那里由真实外域光滑贯穿，且在 G 与 \(f\circ S\) 相同。故迹为零且法导如式，棱无额外荷。反过来，(6) 使 \(L(1_Qv)=\mu\)，因零延拓的边界源为负室外法导。于是 \(\widehat\mu(k\omega)=0\)，即 (1) 可取 \(\tau=0\)。第四节自动补回完整复匹配。由此任何精确通过 (6) 的非对称合法 D 都给出原题反例，且在每个非空室分支上第二实相也必出现，由外域唯一延拓及单束在远处的相位变化知两相独立。单个实本征值条件或任意试验压力不能替代 (6) 中的真实壁压。
