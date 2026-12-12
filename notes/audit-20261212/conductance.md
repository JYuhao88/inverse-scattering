# B 线 · 从壁旁电导到单参数壁面检验

固定原题任意 \(k>0\)、单位方向 \(d\)、非空有界连通光滑声软域 \(D\subset\mathbb R^3\)，外域 \(X=\mathbb R^3\setminus\overline D\) 连通。取实际总场
\[
 u=e^{ikd\cdot x}+u^s,\qquad(\Delta+k^2)u=0\quad\text{于 }X,\qquad
 u|_{\partial D}=0 ,
\]
其中 \(u^s\) 向外辐射。写 \(\rho=|u|\)、\(\sigma=\rho^2\)、\(h=(1+|x|^2)^{-1}\)、\(q=\partial_\nu u\)，法向 \(\nu\) 指向 \(X\)。令 \(N=\{x\in X:\rho>0\}\)，其无界连通分支记 \(\Omega\)，有界分支记 \(C_1,\dots,C_m\)。取固定 \(R>1\)，使 \(\overline D\subset B_R\) 且在 \(|x|\ge R\) 有 \(1/2\le\rho\le 2\)。半径存在来自一致的散射衰减和入射模长一。远端连通，故无界分支唯一。各 \(C_j\subset B_R\)，边界上 \(u\) 连续取零。有限性已有 `d8352ab801b2abc0` 第 2 步，下面也直接证明。

**本轮结果。** 壁旁非零球到远处有正电导，当且仅当它在 \(\Omega\)。所有电导消失的分支恰好给出一个实二次型的全部零模。由此可用固定截断域上的一族严格正电导方程检验整面物理壁是否属于 \(\overline\Omega\)，并控制误差为 \(O(t)\)。检验只用一次正问题的场，没有假设零集光滑，也无需预知分支数目。**没有证明检验极限对每个物理实验恒为零。** 物理流线是否闭合也不能代替电导判定。

## 1. 一般性核定理与全域估计

对实 \(\phi\in C_c^\infty(X)\) 定义
\[
 E(\phi)=\int_X\sigma|\nabla\phi|^2,\quad
 H=\overline{\{u\phi:\phi\in C_c^\infty(X;\mathbb R)\}}^{\,H^1(X;\mathbb C)},\quad
 Q(w)=\int_X (|\nabla w|^2-k^2|w|^2).
\]
\(H\) 是实线性空间。以 \(\bar u\phi^2\) 测试 Helmholtz 方程并取实部，展开乘积梯度，得到
\[
 Q(u\phi)=E(\phi),\qquad Q|_H\ge0 .
\]
复乘子一般会产生相位交叉项，不能在这里扩大空间。由非负性，\(Q\) 的实极化形式在任一零模与任一 \(H\) 元素上为零。

**核定理。** 有
\[
 Z=\{w\in H:Q(w)=0\}
  =\operatorname{span}_{\mathbb R}\{u\,1_{C_j}:1\le j\le m\},\quad m<\infty .
 \tag{1}
\]
且存在依赖本实验的有限常数 \(K\)，使
\[
 \int_\Omega h\sigma\phi^2+
  \sum_j\int_{C_j}\sigma|\phi-a_j|^2\le K E(\phi),
 \qquad a_j=\frac{\int_{C_j}\sigma\phi}{\int_{C_j}\sigma}.
 \tag{2}
\]

**证明。** 取 \(0\le\chi\le1\) 光滑，在 \([0,1]\) 恒零，在 \([2,\infty)\) 恒一。对任一有界分支 \(C\)，取
\[
 b_{C,\epsilon}=\chi(\rho/\epsilon)\ \text{于 }C,\qquad
 b_{C,\epsilon}=0\ \text{于其余部分}.
\]
因 \(\partial C\) 上连续零值，其支撑紧含于 \(C\)，故这是光滑测试函数，且
\[
 E(b_{C,\epsilon})\le 4\|\chi'\|_\infty^2
     \int_{C\cap\{0<\rho\le2\epsilon\}}|\nabla u|^2\to0 .
 \tag{3}
\]
用到 \(|\nabla\rho|\le|\nabla u|\) 和有界集上的光滑正则性。\(ub_{C,\epsilon}\to w_C=u1_C\) 于 \(L^2\)，差的 \(Q\) 值由两项能量之和的两倍控制，故也在 \(H^1\) 收敛。这给出 \(w_C\in Z\)，并且 \(u|_C\in H^1_0(C)\)。若有无限个分支，归一化后的 \(w_C\) 两两 \(L^2\) 正交，梯度范数均为 \(k\)，补零后支撑在同一闭球。由有界球内的紧嵌入不可能。补零合法，因为 \(H\subset H^1_0(X)\)。

反之，取 \(u\phi_n\to w\in Z\) 于 \(H^1\)，则 \(E(\phi_n)\to0\)。在每个紧含于 \(N\) 的球内可除以 \(u\)，得到 \(w/u\) 是实值且弱梯度为零，故在每个分支为实常数。无界分支上的常数由远区下界及平方可积性必为零。在 \(X\setminus N\) 上，\(L^2\) 收敛直接给出 \(w=0\) 几乎处处。得到 (1)。

在从 \(R\) 起的每条射线上分部积分，
\[
 \int_R^\infty\phi^2\,dr
 =-R\phi(R)^2-2\int_R^\infty r\phi\,\partial_r\phi\,dr
 \le 2\left(\int_R^\infty\phi^2\,dr\int_R^\infty r^2|\partial_r\phi|^2\,dr\right)^{1/2}.
\]
球面积分给 \(\int_{|x|\ge R}h\sigma\phi^2\le64E(\phi)\)。特别地，固定环带 \(R\le |x|\le2R\) 上的 \(\|u\phi\|_2^2\) 受常数乘 \(E(\phi)\) 控制。

若 (2) 不成立，取左端归一、\(E(\phi_n)\to0\) 的序列。选光滑径向截断 \(\zeta\)，在 \(B_R\) 恒一，在 \(B_{2R}\) 外恒零，设
\[
 v_n=u\zeta\phi_n-\sum_j a_{jn}w_{C_j}.
\]
归一化和远环估计给出 \(L^2\) 有界。由零模极化，
\[
 Q(v_n)=E(\zeta\phi_n)
 \le 2\|\zeta\|_\infty^2 E(\phi_n)
 +2\|\nabla\zeta\|_\infty^2\int_{R\le|x|\le2R}\sigma\phi_n^2\to0 .
\]
因此补零后 \(v_n\) 在 \(H^1\) 有界且支撑在固定闭球 \(\overline B_{2R}\)，取子列弱 \(H^1\)、强 \(L^2\) 收敛。在 \(X\) 上极限 \(v\) 属于弱闭实空间 \(H\)，由下半连续性 \(v\in Z\)。各 \(v_n\) 与 \(w_{C_j}\) 都正交，故 \(v=0\)。归一化左端在 \(B_R\) 内至多为 \(\|v_n\|_2^2\)，在球外由射线估计也趋零，矛盾。这里没有使用无界外域上的紧嵌入。

## 2. 电极、单位流与物理壁

对正半径闭球 \(B\Subset N\)，定义
\[
 c(B)=\inf_{\phi\in C_c^\infty(X;\mathbb R),\ \phi=1\ {\rm near}\ B}E(\phi).
\]
若 \(B\subset C_j\)，式 (3) 直接给 \(c(B)=0\)。若 \(B\subset\Omega\)，式 (2) 给
\[
 c(B)\ \ge K^{-1}\int_B h\sigma>0.
\]
故 \(c(B)>0\iff B\subset\Omega\iff w|_B=0\) 对全部 \(w\in Z\) 成立。开连通分支是道路连通的，判别等价于存在通往远端的无零路径。把零电位改为固定大球外恒零，或固定远区另一闭球附近恒零，结论仍成立。限制只会增大下确界，而分离时式 (3) 仍给零代价。两电极应互不相交。若直接以物理壁为电极，厚 \(\delta\) 的截断层代价为 \(O(\delta)\)，因为 \(\rho=O(\delta)\)。壁旁的非零小球是必要区分。

**固定源的对偶。** 对任意满足 \(\int_X h^{-1}\sigma f^2<\infty\) 的实 \(f\)，存在实流 \(J\) 使
\[
 \operatorname{div}J=\sigma f,\qquad
 J=0\ \text{于 }\{\sigma=0\}\ \text{几乎处处},\qquad
 {\cal D}(J)=\int_N |J|^2/\sigma<\infty
\]
的充要条件为 \(\int_{C_j}\sigma f=0\) 对每个 \(j\) 成立。电流和源均补零至全空间，散度按分布理解。必要性以 \(b_{C,\epsilon}\) 测试并用 (3) 与加权 Cauchy–Schwarz 即得。充分性由 (2) 得到
\[
 |L(\rho\nabla\phi)|^2
 =\left|-\int_X\sigma f\phi\right|^2
 \le K E(\phi)\int_X h^{-1}\sigma f^2 .
\]
这里在每个 \(C_j\) 内减去 \(a_j\)。取实 \(L^2\) 中加权梯度闭包上的 Riesz 代表 \(g\)，则 \(J=\rho g\) 为所求，并且
\[
 \min{\cal D}(J)=\|g\|_2^2
   =\sup_{E(\phi)>0}\frac{|\int_X\sigma f\phi|^2}{E(\phi)} .
\]
其余可行流除以 \(\rho\) 并在零集补零后，投影到该闭包都等于 \(g\)。全空间散度等式可先用测试乘以壁旁零、距离 \(2\delta\) 后为一的截断，再令 \(\delta\downarrow0\)。截断梯度的加权能量为 \(O(\delta)\)，其他项由局部可积性收敛，无额外壁面汇。特别地 \(f=1_B/\int_B\sigma\) 给定单位源，存在流恰好等价于 \(c(B)>0\)。

**自由分配的单位源。** 另要求 \(-\int_X J\cdot\nabla\phi=1\) 对每个电极试验 \(\phi\) 成立，即散度支撑在 \(B\)，总质量一。允许源为分布。取一个电极试验 \(p\)，令 \(M\) 为所有在 \(B\) 邻域为零的实测试函数的加权梯度的 \(L^2\) 闭包。设 \(g=P_{M^\perp}(\rho\nabla p)\)，则 \(c(B)=\|g\|_2^2\)。正电导时 \(-\rho g/c(B)\) 实现最小耗散 \(1/c(B)\)。下界直接来自 Cauchy–Schwarz，零电导时不存在有限耗散单位流。两个对偶中均无需假设最优势可光滑跨过零集。

**壁面判别。** 对 \(w\in Z\) 取 (1) 给出的连续代表，定义
\[
 Tw(y)=\lim_{s\downarrow0} w(y+s\nu(y))/s .
\]
在 \(q(y)\ne0\) 处，法坐标公式 \(u(z+s\nu)=s(q(z)+O(s))\) 给出连通无零外领，它属于唯一分支。此分支是 \(\Omega\) 当且仅当 \(y\in\overline\Omega\)。因此 \(Tw_{C_j}\) 在此局部等于 \(q\) 或零。在 \(q(y)=0\) 处由 \(|w_{C_j}|\le|u|\) 得极限零，由 \(|Tw_{C_j}|\le|q|\) 得连续性。正则点在壁上稠密，否则在一片开壁上 Dirichlet 和 Neumann 数据同为零，跨壁补零给出局部 Helmholtz 解，唯一延拓与远端下界矛盾。于是
\[
  T|_Z=0\quad\Longleftrightarrow\quad\partial D\subset\overline\Omega
  \quad\Longleftrightarrow\quad
  \text{每个 }q\ne0\text{ 点的充分小无零外领中有正电导球}.
 \tag{4}
\]
(4) 允许存在接触不到正则壁片的有界分支。要求 \(Z=0\) 更强。


## 3. 无需识别分支的单参数检验

以下是本轮在送审后得到的推论。坐标取固定长度单位。选固定 \(Y=B_{2R}\setminus\overline D\) 和小于管状邻域宽度的 \(t>0\)，取
\[
 f_t=3t^{-3}1_{\{x\in X:\operatorname{dist}(x,\partial D)<t\}},\quad
 F_t(v)=\int_Y(\sigma+t^{10})|\nabla v|^2+t^4\int_Y h\sigma v^2,
 \qquad L_t(v)=\int_Y \sigma f_t v .
\]
定义
\[
 \mathcal A(t)=t^4\sup_{0\ne v\in H_0^1(Y;\mathbb R)}
   \frac{L_t(v)^2}{F_t(v)} .
\]
对于每个固定 \(t>0\)，系数有严格下界，可直接在固定域上解
\[
 -\operatorname{div}((\sigma+t^{10})\nabla z_t)+t^4h\sigma z_t=\sigma f_t,
 \qquad z_t|_{\partial Y}=0,\qquad
 \mathcal A(t)=t^4L_t(z_t).
\]
存在唯一性由有界域 Poincaré 不等式和 Lax–Milgram 定理得到，最后一式用能量内积的 Cauchy–Schwarz 并取 \(v=z_t\)。系数下界随 \(t\) 退化，没有宣称数值条件数一致有界。

令 \(\Gamma_j\subset\partial D\) 为 \(q\ne0\) 且局部外领属于 \(C_j\) 的点，记
\[
 M_j=\int_{C_j}h\sigma>0,\qquad P_j=\int_{\Gamma_j}|q|^2\,dS.
\]
则有
\[
 \boxed{\quad \mathcal A(t)=\sum_{j=1}^m \frac{P_j^2}{M_j}+O(t) .\quad}
 \tag{5}
\]
右端的常数依赖本实验，不给出对所有障碍物一致的误差。每个非空 \(\Gamma_j\) 相对开且 \(P_j>0\)，故 \(\mathcal A(t)\to0\) 恰好等价于 (4)。左端不需要预先找到任何 \(\Gamma_j\) 或 \(C_j\)。

**证明。** 先估计 \(P_{jt}=L_t(1_{C_j})\)，这里将 \(L_t\) 视作积分，未要求指示函数属于 \(H^1\)。壁的紧致光滑性给出法坐标中一致的
\[
 u(y+s\nu)=s q(y)+O(s^2),\qquad dx=(1+O(s))\,ds\,dS .
\]
若 \(|q(y)|>A t\) 且 \(A\) 大于上述余项常数，整条 \(0<s<t\) 的线段无零，属于同一外领分支。积分时 \(3t^{-3}\int_0^t s^2 ds=1\)，该点的贡献与 \(1_{\Gamma_j}(y)|q(y)|^2\) 相差 \(O(t)\)。若 \(|q(y)|\le At\)，两者分别为 \(O(t^2)\)，无需判定线段经过哪些分支。故
\[
 P_{jt}=P_j+O(t),\qquad \int_Y h^{-1}\sigma f_t^2=O(t^{-3}) .
 \tag{6}
\]

由密度只需对 \(C_c^\infty(Y;\mathbb R)\) 求上确界，测试补零到 \(X\)。由实数倍缩放，
\[
 \mathcal A(t)=\sup_v\{2L_t(v)-t^{-4}F_t(v)\}.
\]
令 \(a_j^*=\int_{C_j}h\sigma v/M_j\)，在各有界分支减去该常数，在 \(\Omega\) 保持原值，所得余项记 \(v_0\)。按最小二乘性与 (2)，\(\int_X h\sigma v_0^2\le K E(v)\)。因此
\[
 2L_t(v)-t^{-4}F_t(v)
 \le\sum_j(2a_j^*P_{jt}-M_j(a_j^*)^2)
   +2O(t^{-3/2})\sqrt{E(v)}-t^{-4}E(v)
 \le\sum_j P_{jt}^2/M_j+O(t).
\]
仅在带权积分中减去分支均值，未对跨分支指示函数求导。

为给出下界，先量化 (3)。对 \(p=\Re u\) 或 \(\Im u\) 在 \(C=C_j\) 上，以截断 \(T_a(p)=\max(-a,\min(a,p))\in H^1_0(C)\) 测试弱方程，得到
\[
 \int_{C\cap\{|p|<a\}}|\nabla p|^2
   =k^2\int_C p T_a(p)\le k^2 a\int_C |p| .
\]
取 \(a=3\epsilon\)，相加可知 \(\int_{C\cap\{\rho\le2\epsilon\}}|\nabla u|^2=O(\epsilon)\)。故
\[
 E(b_{C,\epsilon})=O(\epsilon),\qquad
 \int_X|\nabla b_{C,\epsilon}|^2=O(\epsilon^{-1}).
\]
取 \(\epsilon=t^5\)，再取 \(v=\sum_j(P_j/M_j)b_{C_j,\epsilon}\)。各截断紧含于 \(Y\)，支撑互不相交。梯度项在 \(t^{-4}F_t\) 中总计 \(O(t)\)，质量项至多为 \(\sum_j P_j^2/M_j\)。截掉部分 \(\sigma\le4\epsilon^2\)，在壁源积分中总代价为 \(O(t^{-2}\epsilon^2)=O(t^8)\)。由 (6)，
\[
 2L_t(v)-t^{-4}F_t(v)\ge\sum_j P_j^2/M_j-O(t).
\]
这完成 (5)。若 \(m=0\)，下界直接取 \(v=0\)。

**真正缺少的估计。** 由 (5)，对某个实验若能以独立的物理信息证明 \(L_t(z_t)=o(t^{-4})\)，即可推出所有正则壁片可达。若存在不可达正则壁片，解必满足 \(L_t(z_t)\sim c t^{-4}\)，其中 \(c>0\)。在 (2) 中直接丢掉均值或断言正则化椭圆常数与 \(t\) 无关，都会预先排除待检验的情形。此检验用了指定障碍物的正问题，不能直接由未知障碍物的远场数值代入。

## 4. 物理电流、涡旋与封闭流管

物理流 \(j=\operatorname{Im}(\bar u\nabla u)\) 满足 \(\operatorname{div}j=0\)。在 \(N\) 中局部写 \(u=\rho e^{i\theta}\)，则
\[
 j=\sigma\nabla\theta,\qquad
 \Delta\rho+(k^2-|\nabla\theta|^2)\rho=0 .
\]
局部相位梯度拼成闭一形式，其周期为 \(2\pi\) 的整数倍。任一有界分支上 \(\int_C |j|^2/\sigma\le\int_C|\nabla u|^2<\infty\)。以 (3) 的截断乘光滑测试传递散度，可知 \(j1_C\) 补零后仍无散度。它没有单位源，不能替代第 2 节中的流。

若该分支所有周期为零，则有光滑实相位提升。以 \(b_{C,\epsilon}\arctan\theta\) 测试散度，右端的截断误差至多
\[
 (\pi/2)\left(\int_C |j|^2/\sigma\right)^{1/2}
           E(b_{C,\epsilon})^{1/2}\to0 .
\]
左端是 \(\int_C b_{C,\epsilon}\sigma|\nabla\theta|^2/(1+\theta^2)\)。因此相位恒定，某个非平凡实正交分量在开集为零。唯一延拓把它传播到 \(X\)，与远端入射相位反复取 \(0,\pi/2\) 矛盾。每个有界分支都必须有非零绕数。这个必要条件已有[相位绕数证明](../chamber-phase-winding.md)，这里展示其与能量截断的关系。

### 一束平面波和无损点散射产生闭流管，但电导仍为正

只在本例中把光滑声软障碍换成原点的无损点相互作用。用柱坐标 \((s,\varphi,z)\)，\(r=(s^2+z^2)^{1/2}\)，令
\[
 U=e^{ikz}+i\,e^{ikr}/(kr),\qquad r>0 .
\]
这是穿孔全空间上的精确 Helmholtz 解，散射部分向外辐射。近零 \(U=i/(kr)+O(r)\)，余项径向导数有界，因此小球上的净流为 \(O(r)\)，由守恒又知任意半径净流为零。远场 \(i/k\) 也满足光学定理 \(4\pi\,\Im A(d)/k=\int_{S^2}|A|^2=4\pi/k^2\)。模长和平衡相位条件给出全部零点
\[
 kr=1,\qquad kz=1-\pi/2 .
\]
这是一条离轴圆环。去掉原点和该环后仍连通，任意非零闭球可由紧的非零路径接到远环。沿路径用有限个重叠开球，球内 \(\sigma\) 有正下界。若存在能量趋零的电极测试，球内 Poincaré 不等式使其趋近各球的均值，重叠部分迫使相邻均值之差趋零。起始球可取在电极内部，均值为一，末端球可取在远环，射线估计迫使均值趋零，矛盾。这一论证避开奇点，不套用物理壁假设。

在子午面环点附近，
\[
 e^{-ikz}U=1+i e^{i(kr-kz)}/(kr)
\]
在坐标 \((kr,kz)\) 中于零点的微分为 \((1-i)d(kr)+i\,d(kz)\)。从 \((s,z)\) 到 \((kr,kz)\) 的 Jacobi 行列式为 \(k^2s/r>0\)，故 \((\Re U,\Im U)\) 的二维微分可逆。令该行列式在环点取值为 \(b\ne0\)，中心偏移为 \((\xi,\eta)\)。电流无方位分量，子午面线性项为
\[
 (j_s,j_z)=b(-\eta,\xi)+O(\xi^2+\eta^2).
\]
由 \(\partial_s(sj_s)+\partial_z(sj_z)=0\) 得局部流函数 \((\partial_s\Psi,\partial_z\Psi)=(s j_z,-s j_s)\)。其 Hessian 为 \(s_0 b I\)，其中 \(s_0>0\) 为环半径。故在非退化极值旁有一族正则闭等值线，每条都是闭流线，绕轴旋转给出不透流环面。取流管内部的非零小球，即使穿过该面没有物理通流，变分单位流仍可穿过。

此例保留真实单平面波、辐射与总流守恒，缺少光滑声软壁。它反驳单靠这些条件把物理流线的逃逸性等同于电导；它不构成原题的障碍物实例。

### 真声软球和分布入射产生零电导分支

只在本例中把单一入射换成 Herglotz 波。令 \(j_1(x)=\sin(x)/x^2-\cos(x)/x\)，\(a_1<a_2\) 为其头两个正零点，取
\[
 U(x)=j_1(kr)\,(x_1+i x_2)/r,\qquad D=B_{a_1/k}.
\]
原点奇性可去。对球面平面波积分 \(4\pi j_0(kr)\) 作 \(\partial_1+i\partial_2\) 微分可得
\[
 U(x)=\frac{1}{4\pi i}\int_{S^2}(\omega_1+i\omega_2)e^{ik\omega\cdot x}\,d\omega .
\]
这是实际声软球的正问题，取散射场为零即可。\(a_1<kr<a_2\) 去掉转轴后是有界非零分支，电流为 \(|U|^2\nabla\varphi\)，非轴流线全为圆，绕数一。截断 (3) 证明该分支内的球电导为零。此模型有光滑壁和准确的局部方程，却失去物理平面波的远区正下界。两个对照不能拼接为原题反例。

## 5. 审核范围和下一步

- Danus 独立审稿接受 [事实 `2896cdc8c6e1033b`](../../experiments/danus/signed-runs/pivot-conductance/2896cdc8c6e1033b.md)，验证号 `c000dcb0e890b9c5`，前驱 `d8352ab801b2abc0`。[回执与逐项记录](../../experiments/danus/signed-runs/pivot-conductance/receipt.json) 对应 (1)–(4)、固定源对偶和通往无穷远的电导判据。该审核来自 AI，未在 Lean 内核中验证。
- 有限远端电极、自由分配单位源的投影公式、式 (5) 的单参数检验和两个模型均属本稿的独立推导，未包含在这次 Danus 提案中。没有以数值拟合论证极限。

**回到原问题。** 如果对每个物理实验都能证明 (4) 的等价条件成立，则可如下得到原量词唯一性。这一逻辑推论也在本次送审范围外。

设 \(D_1,D_2\) 等远场，记 \(X_i\) 为各自外域、\(G\) 为公共外域 \(X_1\cap X_2\) 的无界分支。Rellich 引理和唯一延拓给出 \(u_1=u_2\) 于 \(G\)。从远端沿 \(\Omega_1\) 的任一连续路径前进，若首次触及另一壁，则此前都在 \(G\)，故由连续性 \(u_1\) 在触点也取零，矛盾。交换可知 \(\Omega_1=\Omega_2=\Omega\subset G\)。

若两壁均在 \(\overline\Omega\)，则各壁都避开对方内部。若两域有交点，连通性迫使互相包含。下证其余情形，即两开域不交时，即使闭包接触也不可能等远场。

公共外域的任一连通分支 \(V\) 都满足 \(\partial V\subset\partial D_1\cup\partial D_2\)。事实上，公共外域在每个内点含有一个连通小球，故不同分支不能在内点积聚。障碍内部也不包含分支边界点。假设存在 \(V\ne G\)。这时其边界不能有仅在一面壁上的点。否则在该点附近，取避开另一闭障碍的小图坐标邻域，公共外域是连通的单侧区域，它既遇到 \(V\)，又因该点属于 \(\overline\Omega\) 而遇到 \(G\)，矛盾。于是 \(\partial V\subset\partial D_1\cap\partial D_2\)，这使得 \(V\) 在连通的 \(X_1\) 中既开又闭，仍矛盾。

故 \(G=X_1\cap X_2\)，两个场在 \(X_1\cup X_2\) 上可以拼接。由于两个开域不交，每一个都避开另一个的闭包。故
\[
 \mathbb R^3\setminus(X_1\cup X_2)
 =\overline D_1\cap\overline D_2
 =\partial D_1\cap\partial D_2 .
\]
尚缺的只有这些接触点。在其每一点上，从共同 \(\Omega\) 接近可知两个场的全部单侧导数一致，函数值都为零。用这些共同值和导数补齐函数与其导数，得到全空间 \(C^2\) 解。具体地，在固定接触点对各自光滑至壁的函数取单侧 Taylor 展开，可先用光滑局部延拓至壁的另一侧。两组一阶展开相同，沿来自任一侧或接触集本身的序列均成立，故补齐的函数可微，梯度等于补齐的一阶导数。对梯度重复即可，二阶导数连续性也由两侧连续性得到。此论证不要求接触集面积为零。补齐的解由连续性仍满足 Helmholtz 方程，去除入射后是全空间辐射解，必为零。但入射波在任何壁上都不为零，矛盾。

因此可集中攻克 \(\mathcal A(t)\to0\) 的全称命题。它是足够条件。若某个合法实验出现正极限，只证实存在被隔开的正则壁片，仍需构造第二个可实现障碍物才能否定唯一性。
