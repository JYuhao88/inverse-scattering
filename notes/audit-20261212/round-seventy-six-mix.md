# 第七十六轮　多入口能在整球面逼近真实复压力

[第 71 轮的有限观测配平](round-seventy-one-tail.md) · [第 75 轮的四通路与压强失配](round-seventy-five-multi.md) · [入口矩的必要条件](round-seventy-five-moments.md)

## 1　实际实现的量词

第 75 轮四根管的出口有整片压强趋零，因而不能逼近外壁的真实压强。本轮允许通路、入口及出口数目随精度增加。构造在**整张球面**同时配平两列法导的极限和真实激发系数，另外控制同一几何的完整正传递算子。每次实验仍用一束固定平面波。

令 \(k\) 是球 Bessel 函数 \(j_1\) 的首个正零，\(d\) 是任意固定实单位方向。置
\[
 \delta=1/n,\quad R=1+\delta/2,\quad I_n=B_R,\quad\Gamma_n=\partial I_n.
\]
\(U_X\) 为入射 \(e^{ikd\cdot x}\) 的声软总场，散射修正出射。总场向实体补零，\(A_X\) 表示散射远幅。同心球面上的法向均沿半径增加。用径向投影识别各个球面，记 \(q_n=\partial_\nu U_{I_n}\)，\(q\) 是单位球的相应法导。给出任意 \(B_n,J_n\to+\infty\)，任意 \(1\le C_n<\infty\) 满足 \(C_n^{-1}\to c\)，并在每个 \(n\) 预先指定任意有限列复 \(L^2(S^2)\) 观测权重。

可以选取光滑声软实体 \(X_n\Subset I_n\)。内体、其外域及 \(Q_n=I_n\setminus\overline X_n\) 均连通。两体的壁都在 \(||x|-1|\le\delta\)，且 \(\overline B_{1-\delta}\subset Q_n\)。在 \(X_n\) 外域中，从半径 \(1+2\delta\) 至 \(1-2\delta\) 的每条可求长路径都有
\[
              \int\frac{ds}{\operatorname{dist}(x,\overline X_n)}>J_n .
\]
Dirichlet 谱按重数计，恰有
\[
                \lambda_1(Q_n)<\lambda_2(Q_n)=\lambda_3(Q_n)=k^2<\lambda_4(Q_n).
\]
取实正交规范模态行 \(f_n\)，令 \(c_n=\int_{Q_n}f_n^\top U_{X_n}\)，\(Z_n=f_n c_n\) 补零，\(L_n=\operatorname{diag}(1,C_n^{-1})\)，\(P_{0,n}=(\Re q_n,\Im q_n)\)。存在 \(\varepsilon_n>0\) 趋零使
\[
 \begin{aligned}
  L_n\varepsilon_n c_n&\longrightarrow(1,i)^\top,\\
  \varepsilon_n^{-1}(\partial_\nu f_n)L_n^{-1}-P_{0,n}&\longrightarrow0,\\
  \partial_\nu Z_n-q_n,\quad U_{X_n}|_{\Gamma_n},\quad
  \partial_\nu U_{X_n}-q_n,\quad A_{X_n}-A_{I_n}&\longrightarrow0,\\
  \|U_{X_n}-Z_n-U_{I_n}\|_{H^1(B_4)}&\longrightarrow0 .
 \end{aligned} \tag{1}
\]
函数收敛除最后一行均取任意固定 \(C^\ell\) 范数。实线性映射 \(z\mapsto\Re(zZ_n)\) 至 \(L^2(Q_n;\mathbb R)\) 的两个奇异值都超过 \(B_n\)，比值为 \((1+o(1))C_n\)。换成室内真实总场也成立。每个列出的远幅差积分都精确为零，另一个积分特意取非零，所以 **\(A_{X_n}\not\equiv A_{I_n}\) 对每个构造出的 \(n\) 成立**。这一点禁止把近似解当作唯一性的反例。

对 \(b=1-t\)，在 \(Q_n\setminus\overline B_b\) 解同频率 Helmholtz 方程，内球给 \(g(\omega)\)，其余壁给零。设解为 \(v\)，\(\mu=dS/(4\pi)\) 是单位球概率面积，写
\[
 \mathcal T_{n,t}g(\xi)=-\partial_\nu v(R\xi)
           =\int K_{n,t}(\xi,\omega)g(\omega)\,d\mu(\omega).
\]
这里输入是用来检测几何的任意试验函数，物理激发仍由 \(d\) 唯一指定。记 \(\Phi_0(\omega)=a(\omega_1,\omega_2)\)，\(a>0\)，为单位球前两个正径向因子双极子模式的内向法导行，\(M=\int\Phi_0^\top\Phi_0\,d\mu=(a^2/3)\operatorname{Id}\)。

**第一种混合。** 以上性质可以与如下极限同时成立。对每个 \(t=t_n\to0,\ \delta/t\to0\)，每个连续实 \(g\)，整张外壁上一致有
\[
 \frac t{\varepsilon_n}\mathcal T_{n,t}g(\xi)
 \longrightarrow\int [H-(\Re q(\xi),c\Im q(\xi))M^{-1}\Phi_0(\omega)^\top]
                                      g(\omega)\,d\mu(\omega). \tag{2}
\]
固定 \(H\) 取得充分大，方括号至少为一，其质量恒为 \(H\)。给定出口的传递概率对所有来源方向都有正下界的极限密度。

[物理主稿 5152a4ae015161d4](../../experiments/danus/signed-runs/round76-mix/5152a4ae015161d4.md) · [核验 fb8c44117e8925b2](../../experiments/danus/signed-runs/round76-mix/verification.json) · [回执](../../experiments/danus/signed-runs/round76-mix/receipt.json)

## 2　同一套真管道同时传递正输入和两列有号模式

[构造 e26e0c6033563bca](../../experiments/danus/signed-runs/round76-mix-family/e26e0c6033563bca.md) · [核验 bc550d95409dda9d](../../experiments/danus/signed-runs/round76-mix-family/verification.json) · [回执](../../experiments/danus/signed-runs/round76-mix-family/receipt.json)

本节先固定 \(n\)，网格指标用 \(m\)。取充分薄的外领圈 \(A=\{r<|x|<R\}\)，\(\tau=R-r<\delta/8\)，\(\Sigma=\partial B_r\)。核心 \(C\Subset B_r\) 是[轴向扰动后重标度的球](../../experiments/danus/signed-runs/round70-counter-seed/b7fe437f6b920dff.md)。取负参数，使横向二重簇在轴向模之下且恰在 \(k^2\)。径向图满足 \(\|s_n-1\|_{C^2}\le\delta/16\)，且可任意更接近一。记核心模态的内向法导为 \(\Phi_n\)。绕第三轴半周反号，故
\[
 \int\Phi_n\,d\mu=0,\qquad M_n=\int\Phi_n^\top\Phi_n\,d\mu\to M .
\]
在 \(C\setminus\overline B_b\) 令 \(H_{b,g}\) 是内值 \(g\)、外值零的解，其在 \(\partial C\) 的内向法导为 \(\Phi_{b,g}\)。取 \(b_0=1-t_0,\ b_1=1-\delta\)，\(t_0>0\) 固定充分小，\(b\in[b_0,b_1]\)。取 \(t_0\) 时要求
\(k^2 S^2(2|I_n\setminus B_{b_0}|)^{2/3}<1\)，其中 \(\|u\|_6\le S\|\nabla u\|_2\)。这样所有尾部零边问题都有共同谱隙及比较原理。\(T\) 把领圈内值送到外壁法导，外值零，故 \(-T\) 为正。

对任意光滑严格正密度 \(w(x,\omega;z)\)，允许它对有限闭立方体中参数 \(z\) 仿射，设 \(W_z[V]\,(x)=\int w(x,\omega;z)V(\omega)\,d\mu\)。存在连续的光滑实体族，只依赖管半径参数 \(s\)，有一组连续方程 \(F_m(s,z)=0\)，对应半径的两端面上严格异号。在全部零点上一致有
\[
 \frac{\partial_\nu f_m}{\varepsilon_m}\to T W_z[\Phi_n],\qquad
 \frac{\mathcal T_{m,b}g}{\varepsilon_m}\to -T W_z[\Phi_{b,g}] . \tag{3}
\]
此处 \(0<\varepsilon_m<1/m\)，收敛在任意固定阶外壁光滑范数中，第二式对固定光滑 \(g\) 和全部 \(b\) 一致。以下列出相对于[第 71 轮几何构造](../../experiments/danus/signed-runs/round71-tail-family/89eb9402a59817d6.md)的关键改动。

1. 剖分 \(\Sigma\times S^2\)，每格选一对代表点 \((x_i,\omega_i)\)，两端各自互异。以 \(m_i(z)\) 记 \(w\,dS_x\,d\mu\) 的格质量。三维中有限根光滑弧可以彼此错开，在端点垂直出入，接通核心和领圈。远离这组入口仍能选三个核心控制片，使其 Hadamard 导数矩阵张成实对称二阶矩阵空间。原因是赤道上两列法导方向遍历整圈。先固定网格、控制和路线，再令半径小。沿用前驱的谱调谐，谱簇保持恰为二，零半径极限的室是 \(C\cup A\)。对内值问题，在内球附近减去光滑提升，余项用零延拓、紧支试验恢复与能量收敛。球面有正净空，故 \(b\) 移动时同一论证按子列给一致收敛。
2. 取正参照解 \(H_{b_0,1}\)，其内向法导 \(B=\Phi_{b_0,1}\) 由 Hopf 引理有正下界。每个入口作小球横切，避开控制。先缩切面再缩管径。对有号模态或给定输入，对应的极限法导记作 \(V\)，则实际场在切面上等于参照场乘 \(V(\omega_i)/B(\omega_i)\)，误差至多为参照场乘任意小的 \(\theta_m\)。在边缘用公共零壁处 \(C^1\) 收敛并沿法向积分，避免除以零值。有限测试表、紧区间上的 \(b\) 可统一取精度。
3. 在切面以外的公共尾部只保留第 \(i\) 个切面的参照数据，得正解 \(U_i\)，其余切面置零。比较原理将上述相对误差传至所有出口。令 \(a_{ji}\) 为 \(U_i\) 在 \(\Sigma\) 上第 \(j\) 个出口盘的积分。它连续，\(a_{ii}\) 在半径零时为零，正半径时严格正。对 \(j\ne i\)，在出口 \(j\) 外一圈固定小邻域的侧边，领圈 Poisson 核给上界 \(C\sum_l a_{li}\)。该邻域连同自身管和入口帽的其余边值为零，由[小体积比较](../../experiments/danus/signed-runs/round70-pressure-tail/fdcebd1c7b91eab0.md)可在内部取两倍上界。乘以出口盘面积再相加，充分缩小允许半径后，
\[
         \sum_{j\ne i}a_{ji}\le\theta_m a_{ii}.
\]
4. 取 \(F_i=a_{ii}-\varepsilon_m m_i(z)B(\omega_i)\)。上端面紧性容许先选小 \(\varepsilon_m\) 使符号正，再抬高下端面至严格正半径且符号仍负。零点处，除以 \(\varepsilon_m\) 后主项质量为 \(m_i V(\omega_i)\)，串扰总变差在 \(\theta_m\to0\) 时消失。由此获得 \(\Sigma\) 上弱收敛。最后才把整个正半径盒中的实体光滑化，按前驱用共同内逼近、填有界补分量和控制片重调谱，保持连通性，令 \(\Sigma\) 上迹误差 \(o(\varepsilon_m)\)。仍用原辅助方程。隔开的两壁间核光滑，故有 (3)。用含常数一的可数稠密表，正比较还给任意固定连续输入的推广。

## 3　为什么同一组实体会激发正确的两列

在每个固定 \(n\)，把外球的真实总场延到 \(\Sigma\)，实虚部组成 \(h_0\)。球面散射级数的次数 \(\ell\) 修正项含因子
\[
 -(2\ell+1)i^\ell j_\ell(kR)
             \frac{h_\ell^{(1)}(k|x|)}{h_\ell^{(1)}(kR)} .
\]
半径在一附近的紧区间内，正则因子阶乘衰减，Hankel 比至多指数增长，故在共用邻域光滑延拓。于是 \(Th_0=P_{0,n}\)，且 \(h_0/\tau\to-(\Re q,\Im q)\)。

沿用[领圈控制定理](../../experiments/danus/signed-runs/round71-tail-control/f5358db687d47097.md)。\(L\) 是内值零时的外界 Dirichlet 到法导映射，\(\Lambda\) 是出射外域映射，法向都沿半径增加。对 \(P\) 接近 \(P_{0,n}\)，求解
\[
      (L-\Lambda)g+P\beta=q_n,\qquad \int_{\Gamma_n}P^\top g\,dS=0. \tag{4}
\]
基点解 \(g=0,\ \beta=(1,i)^\top\)。先把观测权重约化到复基，另加一个独立权重。令 \(Gg\) 为外域迹 \(g\) 的远幅。由 (4) 的线性化对这些读数满射和 \(T\) 在每个有限光滑范数中的稠密性，取仿射实二列 \(h(z)\)，中心 \(h_0\)，使 \(P(z)=Th(z)\) 时 \(Gg\) 的读数向量在 \(\|z\|_\infty\le\rho\) 内距 \(z\) 小于 \(\rho/4\)。先逼近微分的右逆，再缩小 \(\rho\)，可同时让 \(\|h-h_0\|_{C^2}\le\tau/n\) 和 \(P-P_{0,n}\) 在指定有限阶中尽量小。

现在用
\[
 w(x,\omega;z)=\tau H+h(z)(x)L_n M_n^{-1}\Phi_n(\omega)^\top . \tag{5}
\]
固定 \(H\) 充分大时 \(w/\tau\ge1\)。由零均值与 Gram 矩阵定义，\(W_z[\Phi_n]=h(z)L_n\) 精确成立。故 (3) 给出两列目标 \(P(z)L_n\)。

为核对这两列和实际照明的关系，取辅助方程零点列，\(z\) 沿子列收敛。对 \(v_m=U_{X_m}-f_mc_m\)，Green 恒等式及零延拓给出
\[
\begin{aligned}
 \int_{B_4}(|\nabla v_m|^2-k^2|v_m|^2)
     &=\int_{\partial B_4}\overline{v_m}\partial_\nu v_m,\\
 \int_{\Gamma_n}(\partial_\nu f_m)^\top v_m&=0,\\
 (\Delta+k^2)v_m&=(\partial_\nu f_m)c_m\,dS_{\Gamma_n}
                    \quad\text{在 }\Gamma_n\text{ 附近}.
\end{aligned}
\]
按[真实外场传递证明](../../experiments/danus/signed-runs/round71-tail/3a83e58ffa58a529.md)，若无界先按 \(H^1\) 范数归一。跳跃式用两个独立测试控制归一后的 \(\varepsilon_m c_m\)，因固定 \(n\) 的 \(P L_n\) 满列秩。核心内极限与完整二重簇正交，因而为零，核心和领圈外没有剩余流体体积。领圈与出射解的极限满足 (4)，将 \(P\) 换成 \(P L_n\)；若已归一，入射项消失。正交条件把极限能量式中的界面项消掉，得到强收敛，排除无界归一化。直接代入可见此换列不影响 \(g\)，将系数换成 \(L_n^{-1}\beta\)。这就得到 \(L_n\varepsilon_m c_m\to\beta\) 和相应外部 Cauchy 数据收敛。

在辅助零点集上令实际读数与极限差小于 \(\rho/4\)，将原有权重的目标取为零，新增权重目标取模小于 \(\rho/4\) 的非零数。由连续性，在该零点集的一个邻域上，实际读数减目标与 \(z\) 的距离小于 \(3\rho/4\)。在此邻域内用连续截断把实际差值过渡到 \(z\)，零点集上维持原值。把所得向量和 \(F_m\) 联立，Poincaré–Miranda 的相对面异号条件成立，给出联合零点。无需在 \(z\) 上连续挑选管径方程的根。

固定 \(n\) 先缩小控制盒，再选足够晚的 \(m\)，才允许 \(n\) 增大。各次都可把 (1) 中误差压至 \(1/n\) 以下，包含乘 \(L_n^{-1}\) 后的误差。实相位矩阵乘 \(\varepsilon_n\) 后为 \(L_n^{-1}\) 乘 \(\operatorname{diag}(1,-1)+o(1)\)，奇异值的相对误差趋零，亦可令小者超过 \(2(1+B_n)\)。投影外的 \(H^1\) 误差不影响结论。中层 \(1+\delta/8<|x|<1+\delta/4\) 避开核心与 \(A\)，其中流体体积趋零。若中间三分之一仍有统一正净空，就会容纳正体积球。故固定 \(n\) 可强迫所有路径在此付出 \(J_n\) 以上的代价。

## 4　靠近核心的每个截面

固定一个光滑测试 \(g\)。在 \(b<r'<s_n(\omega)\) 用
\[
                  g(\omega)\frac{s_n(\omega)-r'}{s_n(\omega)-b}
\]
插值。若 \(t\to0,\ \delta/t\to0\)，其 Helmholtz 余项是 \(O_g(1/t)\)。屏障 \(C_g(r'-b)(s_n-r')/t\) 的分子负拉普拉斯为 \(2+O(t+\delta)\)，两端为零。对正负误差作比较再取外端法导，得到导数误差 \(O_g(1)\)。因 \(s_n-b=t+O(\delta)\)，所以 \(t\Phi_{b,g}\to g\) 一致。对外领圈同法得到 \(-\tau T\) 在一致有界的 \(C^2\) 数据族上误差 \(O(\tau)\) 地逼近恒等算子，误差取上确界范数。

把 (5) 除以 \(\tau\) 即趋向 (2) 中的核。将 \((t/\tau)W_z[\Phi_{b,g}]\) 输入 \(-\tau T\)，输出变量的两阶导数只落在 \(w/\tau\) 上，故可用上述一致估计。每个固定 \(n\) 选网格时已对全部 \(b\in[b_0,b_1]\) 和稠密表前 \(n\) 项要求 (3) 的误差小于 \(1/n\)。常数一输入的极限质量 \(H\) 和正性把极限延至所有连续 \(g\)。这证明 (2)，包括 \(t\) 任意缓慢趋零的序列。

## 5　第二种混合可任意接近各向同性

[全核结果 87eb86c3cc12e472](../../experiments/danus/signed-runs/round76-mix-iso/87eb86c3cc12e472.md) · [核验 a78abc8aa48aae89](../../experiments/danus/signed-runs/round76-mix-iso/verification.json) · [回执](../../experiments/danus/signed-runs/round76-mix-iso/receipt.json)

另取一列几何。令 \(C_n\to\infty\) 或 \(C_n\equiv1\)，给任意 \(\eta_n\downarrow0\)。保留第 1 节的所有几何、频率、物理和有限读数结论，用下式取代 (2)。写
\[
       A_b=\frac{bk}{\sin(kt)},\qquad
       D_\tau=\frac rR\frac{k}{\sin(k\tau)}.
\]
可令 \(\gamma_n/\varepsilon_n\to\infty,\ \gamma_n/\delta\to0\) 且
\[
 \sup_{\delta\le t\le t_0}
   \left\|\frac{K_{n,t}}{\gamma_n A_b}-1\right\|_{C^n(S^2\times S^2)}
        <\eta_n. \tag{6}
\]
这里同时控制两端的角导数，无 \(t\) 导数要求。含端点 \(t=\delta\)，也覆盖固定小深度。有限 \(n\) 并未断言核恰好秩一。

**角点源的合法性。** 在 (3) 中先固定 \(n\) 和有限阶 \(N\)，输入换成相对于概率面积的点质量及其中心角坐标导数，至 \(N\) 阶。选 \(b_1<b_*<\min s_n\)。在 \(b<|x|<b_*\) 取内侧给定点源、外侧零值的 Poisson 解，乘径向截断，在 \(b_1\) 附近及以内恒为一，在 \(b_*\) 前归零，过渡区域严格隔开两端。余项是支于固定带中的紧光滑源族。事实上计算过渡带中 Poisson 核，可取极点在带内的 Green 函数，对源坐标在内壁取法导并换算面积；极点附近减去局部截断基本解后只有光滑体源。由统一谱隙和固定过渡带的径向拉回，解及其所有所需角导数对参数连续。

在切面和出口只需处理抵消余项的零边校正。第 2 节的能量收敛、局部 \(C^1\) 收敛与正参照比较对紧源族一致成立，完全不要求点源本身具有有限能量。对光滑输入积分可恢复唯一解，故所得导数确实是核的导数。把点源情形的核心法导记成 \(\Phi_{b,\omega}(u)\)，\(u\) 是核心壁的角坐标。于是
\[
 \frac{K_{m,b}(\xi,\omega)}{\varepsilon_m}
 =-T\!\left[\int w(\,\cdot\,,u;z)\Phi_{b,\omega}(u)\,d\mu(u)\right]\,(R\xi)+o(1) \tag{7}
\]
对固定 \(n,N\) 在两端联合 \(C^N\) 中成立，对全部 \(b\) 和零点一致。

**量级的选取。** 球环的径向解直接给 \(-T1=D_\tau\)。核心恰为单位球时，\(\int\Phi_{b,\omega}(u)\,d\mu(u)=A_b\)，因为它由旋转对称为常数，再对输入取平均得到径向解
\(b\sin(k(1-r'))/[r'\sin(kt)]\)。固定 \(n\) 取 \(N=n\)，使核心任意光滑地逼近单位球且保持精确二重谱。穿孔后的内球环有谱隙，不受完整球三重本征值影响。故上述平均与 \(A_b\) 的相对 \(C^n\) 误差在整个 \(b\) 区间小于 \(\eta_n/4\)。

在已定控制盒上将 (5) 的 \(H\) 换成 \(H_n\ge n\)。由于 \(\Phi_n\) 均值零，有号目标不变。(7) 右侧第二项对 \(H_n\) 独立而在当前紧参数集上有界。令 \(H_n\) 足够大，把该项与 \(\tau H_nD_\tau A_b\) 之比压到 \(\eta_n/4\) 以下。最后才取网格，使 (7) 的相对误差也小于 \(\eta_n/4\)，同时取第 3 节全部物理要求和联合方程的根。设 \(\gamma_n=\varepsilon_n\tau H_nD_\tau\)，可再令 \(\gamma_n<\delta^2\)，而 \(\tau D_\tau\to1\)。这就证明 (6)。

## 6　方向信息藏在哪个量级

以下是 (7) 的纸笔推论，未另作 Danus 审查。仍可保留 (6)，同时把它的首个有方向性的项写出。设 \(D_{1,b}\) 是单位球环 \(b<|x|<1\) 上，内值为一次球谐、外值零时，负外法导与该球谐之间的比例。由球面对称及分离变量，这个数与一次球谐的选择无关。第 4 节的球形插值给 \(tD_{1,b}\to1\)，故 \(D_{1,b}/A_b\to1\)。记
\[
      S_{n,t}(\xi,\omega)=
      \frac{D_{1,b}}{A_b} P_{0,n}(\xi)L_n M^{-1}\Phi_0(\omega)^\top .
\]
可以在所有 \(\delta\le t\le t_0\) 上同时达到
\[
 \frac{K_{n,t}}{A_b}=\gamma_n-\varepsilon_n S_{n,t}
                                     +o_{C^n}(\varepsilon_n). \tag{8}
\]
这里 \(o_{C^n}\) 指每个 \(n\) 按相应有限阶选取误差。证明只调整选参顺序。

令 \(J_b(\omega)=\int\Phi_{b,\omega}(u)\,d\mu(u)\)，
\(D_b(\omega)=\int\Phi_n(u)^\top\Phi_{b,\omega}(u)\,d\mu(u)\)。将 (5) 代入 (7)，主项恰为
\[
       \tau H_nD_\tau J_b(\omega)
              -P(z)(\xi)L_n M_n^{-1}D_b(\omega).
\]
在球形种子上，\(J_b=A_b\)，\(D_b=D_{1,b}\Phi_0^\top\)。后一等式可先用内壁数据 \(g\) 检测。球环传递在单位球角坐标下按球谐次数对角化，故对输出取一次球谐矩只保留输入的同次分量。对于接近球形的种子，第 5 节的分离点源论证使上述两式在固定 \(n\) 的 \(C^n\) 中对 \(b\) 一致逼近。

先固定 \(\tau\) 和所需的误差。按球形目标 \(\|S_{n,t}\|_{C^n}\) 的有限上界选 \(H_n\) 充分大，使相对误差预算还有余量。保证正性只需 \(h/\tau\) 的上确界与种子、逆矩阵的一致零阶界。再把实际种子取得足够近，使 \(J_b/A_b-1\) 即使乘 \(\tau H_nD_\tau\) 后仍任意小，且 \(M_n^{-1}D_b/A_b\) 达到所需精度。接着利用基点 \(Th_0=P_{0,n}\) 缩小控制盒，最后压低 (7) 的绝对误差。每步都在固定 \(n\) 进行，所以能把 (8) 中除以 \(\varepsilon_n\) 的余项做得任意小。有限读数仍按第 3 节处理。

设 \(\rho_{n,t}(\xi,\omega)=K_{n,t}(\xi,\omega)/\mathcal T_{n,t}1(\xi)\) 是归一化概率密度。因 \(\int S_{n,t}\,d\mu(\omega)=0\)，(8) 还给
\[
     \frac{\gamma_n}{\varepsilon_n}(\rho_{n,t}-1)=-S_{n,t}+o(1)
\]
一致成立。因而即使所有出口的归一化传递都任意接近均匀概率，保留的微小一次球谐分量乘上室内真实增益后仍能给出非平凡外压。若 \(C_n\) 很大，第二相还要再按其增益放大，所需误差可在固定 \(n\) 时选得比 \(C_n^{-1}\) 更小。单靠归一化概率趋于一致或占优模态相位接近，缺少对误差乘真实增益的控制。

本构造仅处理固定入射和逐次变化的几何，管数、最小孔径、控制盒大小与增益之间均无统一代价界。它既未令全部角度的远幅精确相等，也未取得同一物体对全部有限测试的精确通过。三项原生回执记录的是 Danus 独立文字审稿，未作 Lean 内核验证。
