# 第七十二轮　单束配平只剩一个光学标量时，几何会怎样退化

[第七十一轮真实有限读数配平](round-seventy-one-tail.md) · [第七十轮临界球上的平滑近同测](round-seventy-pressure.md) · [第六十九轮弱静态实现](round-sixty-nine-realize.md)

三维声软总场 \(U_X\) 在实体 \(X\) 内补零，入射固定为 \(e^{ikd\cdot x}\)，\(k>0\)，\(d\) 为实单位向量。散射修正出射，远幅按 \(e^{ikr}/r\) 归一。本文实体均非空、有界、光滑、连通、外域连通，所有数据都是这一次真实实验的远场。写
\[
 F=A_J-A_I,\quad Z=\int_{S^2}\overline{A_I}F\,d\omega,\qquad
 W=4\pi\Re F(d)+2k\Im Z .
\]
以下两个实标量取自同一个复数。光学定理给出
\[
 4\pi F(d)-2ikZ=W+i k\|F\|_2^2 .                                      \tag{1}
\]
若 \(Z=0,\ \Re F(d)=0\)，则只剩正的前向虚部可能暴露不同测。若进一步 \(\Im F(d)=0\)，全角必同测。

本轮结论分四种情形。

* 严格内含的薄管调谱构造中，屏蔽层残液体积趋零时，固定外体与固定 \(k,d\) 的完整同测不可能。即使只想令 \(W\le0\)，也需要一条从**上方**指数贴近 \(k^2\) 的额外本征值。精确调到 \(k^2\) 的夹层模态一条也抵不上。
* 对靠近同一真实静态中心的有序实体，\(W\) 给出严格的符号和真实场差的平方大小。两侧可同时移动。横交时另给出一壁固定的场范数估计。
* 以内外包含方向 \(J\subset I\) 比较时，任意固定球 \(I\) 及紧正频段，在体积缺损充分小时，已有一个固定有限阶的实线性远场读数能严格区分。小球上可以不限制缺损。
* 若允许两侧各有突出，在统一正曲率、径向函数有共同复邻域的一个紧光滑族中，能精确配平任意预设前 \(N\) 阶球谐、整个 \(Z\)、\(\Re F(d)\) 和体积，同时指定第 \(N+1\) 阶的一项非零。所缺的 \(\Im F(d)\) 恰为二阶小量。序列极限两体重合。

## 1　屏蔽领圈的上方谱窗

[事实 568791887f5ff00d](../../experiments/danus/signed-runs/round72-tail-screen/568791887f5ff00d.md) · [核验 3b7a65fdd7c88182](../../experiments/danus/signed-runs/round72-tail-screen/verification.json)

固定外实体 \(I\)、连通外壁 \(\Gamma\)、\(k,d\) 和任意 \(\delta>0\)。在 \(I\) 内记 \(p=\operatorname{dist}(x,\Gamma)\)。取固定 \(t,a>0\) 令 \(t+a\) 充分小，位于光滑法向领圈中。记
\[
 A_s=\{0<p<t+s\},\quad \Sigma=\{p=t\},\quad B=\{p>t\},\quad
 J\Subset B,\quad Q=I\setminus\bar J,\quad
 \eta=|Q\cap\{t<p<t+a\}|.
\]
内体 \(J\) 无统一曲率、面积和解算子界。令 \(\Lambda\) 表示 \(\Gamma\) 外侧出射 Dirichlet 到 Neumann 映射，法向指向 \(I\) 外。记 \(g=U_J|_\Gamma\)、\(q_\theta=\partial_n U_I^\theta\)。由 Green 公式和时间反演，
\[
 4\pi F(\omega)=\int_\Gamma g q_{-\omega},\qquad
 \bar q_d=q_{-d}+\frac{k}{2\pi i}
             \int_{S^2}\overline{A_I(\omega)}q_{-\omega}\,d\omega .
\]
第二式中的叠加仅用作检验。其入射项来自
\[
 \int b(\omega)e^{-ik\omega\cdot x}\,d\omega
   =\frac{2\pi}{ikr}\big(b(-\hat x)e^{ikr}-b(\hat x)e^{-ikr}\big)+O(r^{-2}).
\]
选 \(b=k\overline{A_I}/(2\pi i)\) 恰好恢复时间反演后的入射球波。剩余为零边值出射解。由 \(\partial_n U_J=q_d+\Lambda g\)，写 \(E(v)=\int_Q(|\nabla v|^2-k^2|v|^2)\)，得到
\[
 W=E(U_J)-\Re\int_\Gamma\bar g\,\Lambda g .                            \tag{2}
\]

### 1.1　精确同测先在固定浅层失败

[第 55 轮外域估计](../../experiments/danus/signed-runs/round55-counter-phase/6bd9767f74e71dd8.md)给 \(\Re\int\bar g\,\Lambda g\le C_I\|g\|_2^2\)。沿法向积分，令 \(t+a\) 足够小，凡 \(u\) 在 \(A_a\) 内侧零迹就有
\[
 \int_{A_a}\left(|\nabla u|^2-(k^2+\delta)|u|^2\right)
       -C_I\|u|_\Gamma\|_2^2\ \ge c\|u\|_{H^1(A_a)}^2.                 \tag{3}
\]
若有 \(\eta_j\to0\) 且全角同测，由 Rellich 和延拓所有 \(U_{J_j}\) 在 \(A_0\) 相同。取任一个成员，其 \(J_j\Subset B\)，故给出了共同解跨过 \(\Sigma\) 的固定深度延拓。共同解在 \(\Gamma\) 为零，不能在整张 \(\Sigma\) 为零，否则由 (3) 在 \(A_0\) 消失。选 \(\Sigma\) 上一个开片和向内的小深度，使这份延拓在对应带内全不为零。任何其他 \(J_j\) 在该开片法线上的首次触点都应被同一解延拓到，但该点物理总场必须为零，矛盾。因此该带全部未被填充，\(\eta_j\) 不能趋零。这里固定的是 \(I,k,d,t,a\)，没有对移动外壁主张相同结论。

### 1.2　穿越残液的指数衰减

取 \(Q\) 的实规范 Dirichlet 模态 \(f_\ell\)、本征值 \(\lambda_\ell\) 和 \(r_\ell=\partial_n f_\ell|_\Gamma\)。称 \(\lambda_\ell\le k^2+\delta\) 为低模态。补零到 \(I\)。把 \(t+a/2<p<t+a\) 分为 \(n\) 层，厚 \(L=a/(2n)\)，记第 \(i\) 层流体体积 \(m_i\) 和 \(f_\ell^2\) 积分 \(v_i\)，从 \(i=0\) 开始向内计数。令 \(\chi_i\) 在更靠外侧等于一，第 \(i\) 层线性下降至零，更内等于零。由本征方程和 (3)，
\[
 c\|\chi_i f_\ell\|_{H^1}^2\le
 \int |\nabla\chi_i|^2 f_\ell^2\le L^{-2}v_i.
\]
据此在固定域 \(I\) 用 Sobolev，
\[
 v_{i-1}\le C m_{i-1}^{2/3} L^{-2}v_i,\qquad
 v_0\le\left[C L^{-2}\Big(\frac{\eta}{n-1}\Big)^{2/3}\right]^{n-1}.
\]
取 \(n=\lfloor\varepsilon/\sqrt\eta\rfloor\)，\(\varepsilon\) 固定充分小，方括号小于 \(1/2\)。再用 \(i=0\) 估计和 \(\Gamma\) 附近固定域的边界正则性，得到
\[
 \|f_\ell\|_{H^1(A_{a/2})}^2+\|r_\ell\|_2^2\le C e^{-c/\sqrt\eta}.       \tag{4}
\]
域单调性给出低模态数的一致上界。

### 1.3　实功的正负分解

令 \(c_\ell=\int_Q U_J f_\ell\)，\(\Pi\) 为低模态 \(L^2\) 投影，\(v=U_J-\Pi U_J\)。取 \(\chi^2+\theta^2=1\)，在 \(A_{a/4}\) 上 \((\chi,\theta)=(1,0)\)，在 \(A_{a/2}\) 外为 \((0,1)\)。对 \(\chi v\) 用 (3)，\(\theta v\) 则有两边零迹，可按 Dirichlet 谱展开，
\[
 E(\theta v)\ge c_\delta\|\theta v\|_{H^1}^2-
     C\sum_{\rm low}\left|\int_Q(\theta-1)v f_\ell\right|^2 .
\]
后一项由 (4) 控制。分解能量时损失的
\(\int(|\nabla\chi|^2+|\nabla\theta|^2)|v|^2\)
至多为 \(C\eta^{2/3}\|v\|_{H^1(I)}^2\)。两项可吸收。

这里在外壁有非零迹，不能用梯度正交。应直接以两壁零迹模态测试方程，得 \(E(U_J,f_\ell)=0\)，故 \(E(v)=E(U_J)+E(\Pi U_J)\)。向模态一侧分部又得 \((\lambda_\ell-k^2)c_\ell=-\int_\Gamma g r_\ell\)。于是 (2) 给
\[
 W+\sum_{k^2<\lambda_\ell\le k^2+\delta}
       \frac{|\int_\Gamma g r_\ell|^2}{\lambda_\ell-k^2}
 \ \ge\ c\big(\|v\|_{H^1(Q)}^2+\|g\|_{H^{1/2}}^2\big)
       +\sum_{\lambda_\ell<k^2}(k^2-\lambda_\ell)|c_\ell|^2 .            \tag{5}
\]
若 \(W\le0\)，则有一项
\[
          0<\lambda_\ell-k^2\le C\|r_\ell\|_2^2\le C' e^{-c/\sqrt\eta}. \tag{6}
\]
否则上方各项总和可吸收，且 \(g\ne0\)，故 \(W\ge c'\|g\|_{H^{1/2}}^2>0\)。若此时 \(F\) 还精确消去 \(0,\ldots,N\) 阶，因 \(q_{-\omega}=(\partial_n-\Lambda)e^{-ik\omega\cdot x}\)，在固定壁上把指数截到 \(N\) 阶，所得球谐多项式近似有 \(H^{-1/2}\) 误差 \(\le C D^N/N!\)。由最佳投影，
\[
 \|F\|_2\le C D^N\|g\|_{H^{1/2}}/N!,\qquad
 W/\|F\|_2^2\ge c''(N!/D^N)^2 .                                        \tag{7}
\]

**和第 71 轮的衔接。** 在该轮的固定 \(A_0\) 与固定种子 \(C\Subset B\) 上，取 \(a\) 小到不碰 \(C\)。管道及附加流体体积趋零。Dirichlet 空间收敛到 \(H^1_0(C\cup A_0)\)，因为补零弱极限在其外消失，任一紧支光滑函数最终可用。固定域紧嵌入和极小极大给谱收敛。\(k^2\) 在极限种子完整二重，领圈无共振，而各阶段已调到完整二重，故上方有统一间隙。这是 (7) 的应用。特别是这些族无法令 \(\Re F(d)\) 与 \(\Im Z\) 同时为零。第 71 轮的有限读数结论只分别允许含前向值而不含 \(\overline{A_I}\) 的权重空间，或有该权重而不含前向值，二者没有冲突。

## 2　弱静态邻域中的有序比较和横交范数

[事实 32e37a6bb7c4731a](../../experiments/danus/signed-runs/round72-tail-static/32e37a6bb7c4731a.md) · [核验 132016fc6c3fce23](../../experiments/danus/signed-runs/round72-tail-static/verification.json)

固定 \(D,I,J\Subset B_L\Subset B_T\) 中的参考中心 \(D\) 与两个包围球，允许 \(I,J\) 同时变化。定义 \(V_X=1\) 于 \(\bar X\)，外域解衰减的 \((-\Delta+1)V_X=0\)，取全空间测度 \(\mu_X=(-\Delta+1)V_X/(4\pi)\)，包括体积部分。若
\(\mu_I,\mu_J\rightharpoonup\mu_D\)，则在任意固定紧正频段上对全部实入射方向一致，有
\[
 W=
 \begin{cases}
 +(1+o(1))\|U_J-U_I\|_{H^1(B_T)}^2,& J\subsetneq I,\\
 -(1+o(1))\|U_J-U_I\|_{H^1(B_T)}^2,& I\subsetneq J .
 \end{cases}                                                         \tag{8}
\]
无需两壁严格分开。真包含时范数非零，因一体有一开放部分在另一体外，而总场不能在连通外域的开集消失。于是存在共同弱邻域，在其中 \(W\) 单独就能严格区分有序几何。恒等式中的 \(A_I\) 用作已知权重，并非有限阶球谐。

写 \(H=H^1(B_T)\)、\(X_J=\{v\in H:v=0\text{ 于 }J\}\)。在上述有序情形，或固定 \(I=D\) 而 \(J\) 允许任意横交，都还有
\[
 \|U_J-U_I\|_H^2=(1+o(1))\left(
   \|v\mapsto\int_{\partial I}q_I\bar v\|_{X_J^*}^2
       +\operatorname{dist}_H(U_I,X_J)^2\right).                        \tag{9}
\]
这里 \(q_I\) 表示外侧物理法导。横交时没有主张 \(W\) 的符号。

**证明。** 测度弱收敛给 \(V_X\to V_D\) 强 \(H^1(\mathbb R^3)\)，因为方程确定弱极限，平方范数等于 \(4\pi\) 倍测度总质量。设 \(w=U_J-U_I\)，\(z=w/\|w\|_H\)。沿子列令频率、方向收敛，\(z\rightharpoonup z_*\)。有序时 \(z\) 在小体 \(Y\) 为零，固定 \(I=D\) 横交时 \(z\) 在 \(D\cap Y,\ Y=J\) 为零。对 \(\phi\in C_c^\infty(D)\) 使用测试 \(z\phi\)，
\[
 \int \nabla V_Y\cdot\nabla(z\phi)+V_Yz\phi=0 .
\]
强弱配对得 \(\int_D z_*\phi=0\)。

记 \(T_k\) 为大球精确出射映射，取
\[
 \mathcal B_k(u,v)=\int_{B_T}\big(\nabla u\cdot\nabla\bar v-k^2u\bar v\big)
                        -\int_{\partial B_T}\bar v T_k u .
\]
对支撑远离 \(\bar D\) 且允许到达球面的光滑 \(\psi\)，测试
\[
        \psi \frac{1-V_I}{1-V_D}\frac{1-V_J}{1-V_D}.
\]
它在两体上同时消失，紧支撑范围内分母正下界和比值一致有界给强 \(H^1\) 收敛到 \(\psi\)。两场相减后入射完全消去。因此 \(z_*\) 解 \(D\) 外部零迹出射问题，必为零。大球两侧有固定自由环带，出射延拓和内正则性给 \(z|_{\partial B_T}\to0\) 强 \(H^{1/2}\)。出射延拓的一致界也可由第 4 节的 Hankel 式得到，径向商在 \(T\le r\le T+1\) 受 \(C(T/r)^{\ell+1}\) 控制，径向导数另损失 \(1+\ell\)。结合 \(L^2\) 紧性，
\[
 \mathcal B_k(z,v)=\langle z,v\rangle_H+o(1)\|v\|_H .
\]
现由全域 Green 公式，
\[
 \mathcal B_k(w,v)=\int_{\partial I}q_I\bar v-\int_{\partial J}q_J\bar v.
\]
限制到 \(X_J\)，其范数为 \(\|P_{X_J}w\|_H+o(\|w\|_H)\)。另有 \((1-P_{X_J})w=-(1-P_{X_J})U_I\)，故正交分解给 (9)。

最后用 \(I\) 对方向 \(-\omega\) 的场与 \(U_J\) 作双线性 Green 配对，补零正好处理接触。大球上的入射与出射交叉项由互易性给
\[
 4\pi F(\omega)=\int_{\partial I} U_J q_I^{-\omega}
                    -\int_{\partial J} U_I^{-\omega}q_J .
\]
按第 1 节的时间反演组合，
\[
 W=\Re\left(\int_{\partial I}U_J\bar q_I-\int_{\partial J}\bar U_I q_J\right).
\]
而 \(\Re\mathcal B_k(w,w)\) 取这两项的和。有序时恰有一项因零迹消失，得到 (8)。

## 3　体积缺损小的球，一项有限角测试足够

[事实 1a837f178d64d766](../../experiments/danus/signed-runs/round72-tail-inner/1a837f178d64d766.md) · [核验 c8a271d9905395f0](../../experiments/danus/signed-runs/round72-tail-inner/verification.json)

固定球 \(I=B_b\)，任取 \(0<k_0\le k\le K<\infty\)。存在统一 \(N,\varepsilon,c>0\)，对每个 \((k,d)\) 可选单个次数不超过 \(N\)、\(L^2\) 一致有界的复球谐多项式 \(\rho_{k,d}\)。对**所有** \(J\subsetneq I,\ |I\setminus J|<\varepsilon\)，都有
\[
 \Re\int_{S^2}\rho_{k,d}F\ge c\|U_J\|_{H^1(I)}^2>0.                     \tag{10}
\]
允许深槽、接触、任意曲率及复杂拓扑。若 \(Kb<\pi/2\)，可去掉体积条件。权重不依赖 \(J\)。

取 \(u=U_J|_I,\ g=u|_\Gamma\)，\(V_J=\{v\in H^1(I):v=0\text{ 于 }J\}\)。由紧支延拓测试，减去外域部分得到
\[
 B(u,v)=\int_I(\nabla u\cdot\nabla\bar v-k^2u\bar v)
        -\int_\Gamma\bar v\,\Lambda g=\int_\Gamma\bar v\,q_d,
 \quad v\in V_J .
\]
所以 \(u\) 的范数还下控右边在 \(V_J\) 上的对偶范数。因 \(\|v\|_2^2\le C|I\setminus J|^{2/3}\|v\|_{H^1}^2\)，边界 \(L^2\) 紧迹和第 1 节的外域估计给小缺损时的统一强制性。在球上有 \(-\Re\Lambda\ge1/b\)，来自 \(x^2|h_\ell^{(1)}(x)|^2\) 为 \(x^{-2}\) 的非负系数多项式。又沿径向对 \(rv\) 用单端零 Poincaré，
\[
     \int_I|\nabla v|^2+b^{-1}\int_\Gamma |v|^2
               \ge(\pi/2b)^2\int_I|v|^2 ,
\]
故小球上对全部内体成立。

关键是**相对误差**逼近。若能令
\[
 p=\int_{S^2}\rho(\omega)q_{-\omega}\,d\omega
          =\bar q_d(1+a),\qquad \|a\|_{C^1(\Gamma)}\le\tau ,
\]
则把 \(a\) 延拓到固定实体，在上式测试 \(a u\)。由有界性，\(4\pi\Re\int\rho F\) 与 \(\Re B(u,u)\) 之差至多 \(C\tau\|u\|_{H^1}^2\)。固定充分小的 \(\tau\) 即得 (10)。

在球上记 \(x=kb,\ t=d\cdot n\)。第 4 节公式说明 \(b q_d=Q_x(t)\) 为整函数，所有 Legendre 系数均非零。对 \(Q_x^\#(t)=\overline{Q_x(\bar t)}\)，固定 \(x_0\) 选半径大于一、无边界零点的圆。对邻近 \(x\) 把其内部所有零点连重数提出为首一多项式 \(D_x\)，由辩值原理计算幂和可知系数连续。商 \(H_x\) 在闭圆盘无零，在 \([-1,1]\) 上模有一致下界。用统一 Taylor 截断逼近 \(H_x\) 及一阶导数，再乘回 \(D_x\)，可跨越所有零纬度控制相对误差。紧频段取有限覆盖，球谐加法公式将所得多项式以有限个非零乘子反演为权重 \(\rho\)。

任意固定光滑 \(I,k,d\) 也可使用 (10)，条件是 \(q_d\) 无零或只有有限个孤立零 \(y_j\)，且局部有 \(|q_d|\ge c_j\operatorname{dist}(\cdot,y_j)^{m_j}\)。球结论没有这一附加假设。一般壁上，由球谐多项式权重得到的 \(p\) 在任意有限 \(C^s\) 中稠密。事实上若分布泛函消掉所有 \(p\)，则消掉所有方向的法导。将此泛函作用于外域 Dirichlet Green 核的壁法导，可得零远幅出射解，故消失。于是泛函消去任意紧支体源解的壁法导。给定光滑目标法导，先在壁上指定零值并用方程递推高阶法向 Taylor 系数使残余源消失到 \(j>s+3\) 阶，截掉贴壁源以 \(H^j\) 逼近。由椭圆正则性恢复目标，故原泛函为零。取 \(s>2+2\max m_j\) 并用有限个固定函数修正各零点到 \(s-1\) 阶的喷射，再除以 \(\bar q_d\) 即可保 \(C^1\) 相对误差。

## 4　统一正曲率紧族中只剩一个光学标量的反向检验

[事实 14fd3d1739058b0b](../../experiments/danus/signed-runs/round72-tail/14fd3d1739058b0b.md) · [核验 5eeca6a080b686db](../../experiments/danus/signed-runs/round72-tail/verification.json)

取 \(I=B_b\)。存在至多可数集 \(E\subset(0,\infty)\)，当 \(kb\notin E\) 时，任取 \(d\) 及 \(N\ge0\)，令 \(P_N\) 为 \(0,\ldots,N\) 阶角投影，\(Y\) 为以 \(d\) 为极轴的 \(N+1\) 阶、方位一阶余弦型实规范球谐。对所有充分小的实 \(s\)，有光滑严格凸体 \(J_s\)，使
\[
 |J_s|=|I|,\qquad P_N F=0,\qquad Z=0,\qquad
 \Re F(d)=0,\qquad \int Y F=s .                                      \tag{11}
\]
可要求变化只在任意给定的非空角向开片，或另选球谐多项式径向图。\(s\ne0\) 时两体各有突出。余下的
\[
             \Im F(d)=\frac{k}{4\pi}\|F\|_2^2=\Theta_N(s^2)>0
\]
由 (1)、所指非零角矩和光滑依赖给出。这里仅指两侧分别有突出，不主张所有接缝都横截。

### 4.1　有限个真实法图控制的满秩性

令 \(J\) 的径向图为 \(b+h(n)\)。在任意固定有限维光滑控制族中，截球到固定大球后拉回变分算子，外球条件不动，逆算子光滑依赖。Eulerian 导数具有迹 \(-h q_d\)，故
\[
 F'[h]\,(\omega)=-\frac1{4\pi}\int_{S^2}
           h(n)Q_x(d\cdot n)Q_x(-\omega\cdot n)\,dn .
\]
记 \(h_\ell=j_\ell+i y_\ell\) 为出射球 Hankel 函数，\(L_\ell\) 为 Legendre 多项式，\(x=kb\)。平面波分离和 Wronskian 给
\[
 Q_x(t)=\sum_{\ell\ge0}\frac{-i(2\ell+1)i^\ell}{x h_\ell(x)}L_\ell(t),\qquad
 A_I(\omega)=\frac i k\sum_{\ell\ge0}(2\ell+1)
        \frac{j_\ell(x)}{h_\ell(x)}L_\ell(d\cdot\omega).
\]
令 \(H_x=Q_x^\#-Q_x(-t)\)，其 Legendre 系数为
\[
 a_\ell=\frac{2i(2\ell+1)(-i)^\ell j_\ell(x)}
                         {x|h_\ell(x)|^2}.
\]
加法公式给 \(P_NF\) 与 \(Y\) 行的导数核，除非零常数外为 \(Q_x\) 乘各对应实球谐。\(Z\) 的核正比于 \(Q_x H_x\)，因为 \(\int\overline{A_I} Q_x(-\omega\cdot n)\,d\omega=(2\pi i/k)H_x\)。用这两条实行校正实前向行，得到 \(|Q_x|^2\)。体积行是常数。

逐个取余弦和正弦方位分量并除去 \((1-t^2)^{m/2}\)。\(m>0\) 块只剩 \(Q_x(t)\) 乘连续次数单项式的实虚部，\(m=1\) 余弦块多一项。零方位块有 \(Q_x t^j,\ 0\le j\le N\) 及 \(Q_xH_{x,>N}\) 的实虚部，并有两个独立检验 \(1,Q_xQ_x^\#\)。这里用已有行减去了 \(H_x\) 的前 \(N\) 阶。

### 4.2　为什么只有至多可数个例外

剥离方位因子后，所有关系均能延拓到实轴上任意 \(t=z/x\)。将单项式基换成 \((xt)^j\)。当 \(x\downarrow0\)，紧 \(z\) 集上一致有
\[
 Q_x(z/x)\longrightarrow (1+2iz)e^{iz},\qquad
 x^{-2N-3}H_{x,>N}(z/x)\longrightarrow C_N z^{N+1},\quad C_N\ne0.
\]
为核对极限，可用有限展开
\[
 h_\ell(x)=-i(2\ell-1)!!x^{-\ell-1}e^{ix}
 \sum_{r=0}^{\ell}\frac{(-ix)^r}{r!}
              \prod_{a=0}^{r-1}\frac{2(\ell-a)}{2\ell-a}.
\]
指数及求和的乘积随 \(\ell\to\infty\) 在紧集上趋一。又
\(|j_\ell(x)|\le C |x|^\ell/(2\ell+1)!!\)，
\(|L_\ell(t)|\le[C(1+|t|)]^\ell\)。缩放后第一列每项由 \(C(2\ell+1)C_z^\ell/(2\ell-1)!!\) 控制，第二列在 \(\ell>N\) 还多出 \((2\ell+1)!!(2\ell-1)!!\) 分母。代入 \(L_\ell\) 首项即得两个极限。

因 \(e^{iz},e^{-iz},1\) 在多项式系数下独立，所有极限块实线性独立，零方位块还包括 \(1,1+4z^2\)。在有限实点取值，可得极限非奇异矩阵。正 \(x\) 上对应行列式实解析且不恒零，坏点离散。取全部 \(N\) 和各块之并至多可数。球面的实解析性把独立性带到任何开片。以片内光滑速度或全局球多项式速度测试，均能取有限个控制使导数方阵非奇异。逆函数定理给出 (11)。

### 4.3　紧化的限度

每个 \(N\ge1\) 选非零 \(s_N\) 足够小，使多项式变化量在复三维半径三闭球上的模小于 \(\varepsilon 2^{-N^2}\)。在参数 \(2^{-N}\) 处放置宽度 \(2^{-N-3}\) 的光滑不交凸起，峰值为一，以这些多项式为系数。每个固定参数导数仅损失 \(O_j(2^{Nj})\)。再按体积比的三次方根恢复等体积，不改变采样点。这样得到同一条紧 \(C^\infty\) 路径，径向图在共同复邻域内一致有界。固定充分小的 \(\varepsilon\) 给统一正曲率。极限参数处整条路径的变化量所有阶导数都为零。极限实体就是球 \(I\)。

**另一个未单独送审的推论。** 在有限维紧光滑参数流形上，若实体局部由光滑法图描述，且每个非零参数速度均产生非零法向速度，则不能沿参数对角线发生这种精确配平。任意固定 \(k,d\) 的形导数若远幅为零，Rellich 给导数场零，壁上 \(h q_d=0\)。\(q_d\) 不可能在任何开片恒为零，故连续 \(h=0\)。紧单位切丛像与零有正距离，球谐投影在该紧像上一致逼近恒等，故某个固定有限阶就保留导数的统一正下界。再由有限坐标图上的一致一阶余项，得到近对角线的局部下界。它不排除离对角线有正距离的全角匹配。

## 5　复核边界

四项均经原生 Danus 独立文字核验，链接见各节，每项首次提交即接受，归档 SHA256SUMS 已核对。这些是纸笔证明的 AI 审阅，不是 Lean 对外域 PDE、紧化或全定理的内核验证。第 1 节对第 71 轮具体种子的应用与第 4.3 节末的非退化参数推论均未另行送审。

本轮没有得到固定不同光滑障碍物在全角同测的反例。第 1 节固定领圈，第 2 节需要同一静态中心，第 3 节有限阶结论需要指定几何或法导条件，第 4 节仅在靠近对角线的交错几何中实现逼近。一般光滑障碍物的单平面波唯一性仍未解决。
