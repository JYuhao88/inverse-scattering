# 第 131 轮　只从上方逼近的双谱条件

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [第 130 轮混合矩 §5](round-130-moments.md) · [第 119 轮球稿 §§8–10](round-119-ball.md)

## 1　同测小体的检验

用波数作长度单位，\(k=1\)，远幅按 \(e^{ir}/r\) 记为 \(A\)，球面用通常面积。任意实单位入射方向。定义
\[
     G_\xi[A]\,(\omega)=\tfrac12\big(\xi A(\omega)+\bar\xi\,
                         \overline{A(-\omega)}\big),\qquad |\xi|=1,
       \qquad P_{\ge L}=\sum_{\ell\ge L}\Pi_\ell ,
\]
其中 \(\Pi_\ell\) 为球谐投影。原点选在探测球心 \(z\)，故用
\(A^z(\omega)=e^{i(\omega-d)\cdot z}A(\omega)\)。

**定理一。** 给定 \(\eta>0\)。存在 \(L_0(\eta)\)、绝对常数 \(C,c>0\)。若原题实体 \(I\) 实现远幅 \(A\)，且对于某整数 \(L\ge L_0\) 和某 \(t\) 有
\[
 1\le t\le L/C,\qquad
 \bar I\subset\bar B_{t/2}(z),\qquad
 \inf_{|\xi|=1}\|P_{\ge L}G_\xi[A^z]\|_2
                  \ge\eta(1+\|A\|_2),                              \tag{1}
\]
则真空域 \(B_t(z)\setminus\bar I\) 的 Dirichlet 谱在
\[
                        (1,1+e^{-cL})                              \tag{2}
\]
内按重数至少两项。即使一处已有任意重的特征值，也不能算入这两项。对每个满足条件的探测半径结论同时成立，可只取其中一次作反证。更精确的线性无关性见 §4。对给定外体 \(O\) 的同测内体，(1) 中只需用 \(O\) 的普通复远幅。无需先在 \(O\) 内延拓，也允许互不包含。

**大球附近。** 存在绝对 \(b_0,c_0,c_1,c_2>0\)。若
\[
 b\ge b_0,\quad
 \|A-A_{B_b}\|_2\le c_0 b,\qquad
 \bar I\subset\bar B_{t/2}(z),\quad 1\le t\le c_1 b ,
\]
则对任意这样的 \(z,t\) 必有至少两项在 \((1,1+e^{-c_2 b})\)。
\(B_b\) 的球心任意。因而缺少这两项的比较体与大球有至少 \(c_0 b\) 的普通远幅距离。与[第 119 轮 §10](round-119-ball.md)的第二特征值检验相比，这里允许任意多低模，探测半径还可随 \(b\) 成比例增加。原单位时所有半径乘 \(k\) 再代入，远幅同样乘 \(k\)，谱区间两端乘 \(k^2\)。若给定 \(O\) 落在该开邻域内，则排除一切不满足上述谱条件的同测小体。未断言未知小体必会缺少这两项。

## 2　用静态填充辨认极点方向

先对任意 \(I\Subset D\) 的光滑夹层 \(\Omega=D\setminus\bar I\) 做计算。\(u\) 为实 Helmholtz 解，在内壁取零，在外壁取 \(g\)。\(w\) 取同数据的调和解，\(Q(u)=\int_\Omega(|\nabla u|^2-u^2)\)，\(E(w)=\int_\Omega|\nabla w|^2\)。取实正交归一的 Dirichlet 本征基 \(\psi_j\)，以 \(w_j\) 记 \(w\) 的系数，特征值记作 \(\lambda_j\)。则
\[
 Q(u)=\int_{\partial D}g\partial_\nu u
      =E(w)-\sum_{\lambda_j\ne1}
                    \frac{\lambda_j}{\lambda_j-1}|w_j|^2 .           \tag{3}
\]
确实 \(u-w\) 零迹，\((\lambda_j-1)(u-w)_j=w_j\)，同频项 \(w_j=0\)。又 \(Q(u,u-w)=0\)，\(Q(u,w)=E(w)-\langle u,w\rangle\)，给出 (3)。该论证不依赖对不相容迹定义内侧 DtN。负谱侧的极点只会提高右端。故若 \(P_+\) 为 \(1<\lambda_j<2\) 的投影，且 \(w\) 在 \(1<\lambda_j<1+\delta\) 上投影为零，\(0<\delta<1\)，就有
\[
             Q(u)\ge -2\|w\|_2^2-2\delta^{-1}\|P_+w\|_2^2 .           \tag{4}
\]
以下证明高角阶迫使 \(Q(u)\) 很负，同时 \(P_+w\) 相对迹范数指数小，两个真实相都如此。

## 3　高角阶迫使外面通量为负

在 \(z\) 为原点的坐标，忽略入射常值相位，记复总场为 \(U\)。对每个 \(\xi\) 取 \(u=\Re(\xi U)\)，\(g=u|_{r=t}\)，
\(M=\|g(t\,\cdot)\|_{L^2(S^2)}\)，\(N=1+\|A\|_2\)。以下球面投影均用单位球坐标。写 \(m=\lfloor L/2\rfloor\)。我们证明存在绝对 \(c>0\)，增大 \(C,L_0(\eta)\) 后有
\[
 \begin{split}
  tM &\ge e^{c L}N,\qquad
  \|P_{<m}g\|_{L^2(S^2)}\le e^{-cL}M ,\\
  Q(u)&\le -c t L M^2.                                              \tag{5}
 \end{split}
\]
各行的 \(c\) 随时可以减小。

设 \(h_\ell=j_\ell+i y_\ell\)，\(H_\ell(t)=|t h_\ell(t)|^2\)。由[球稿 §5](round-119-ball.md) 的正系数和逐阶递推，
\[
 H_\ell\ge1,\quad |h_{\ell+1}|\ge|h_\ell|,\qquad
 |h_{\ell+1}|\ge\big((2\ell+1)/t-1\big)|h_\ell| .
\]
最后一式对 \(\ell\ge1\) 直接用三项递推和三角不等式。故在 \(m\le\ell<L\) 每步倍率至少四。球外出射部分的实相系数为
\[
      \Re(\xi c_{\ell p})j_\ell+\Re(i\xi c_{\ell p})y_\ell,\qquad
      c_{\ell p}=i^{\ell+1}A^z_{\ell p}
\]
（实球谐基）。由反足奇偶性，第二组系数乘 \(-i^{-\ell}\) 恰为 \(G_\xi[A^z]\) 的系数。平面波展开及正交性给 \(|j_\ell(t)|\le1\)。因此在 \(\ell\ge L\) 有 \(|y_\ell(t)|\ge |h_L(t)|/2\)，且
\[
 M\ge\tfrac12 |h_L(t)|\eta N-\|A\|_2-\sqrt{4\pi},\qquad
 \|P_{<m}g\|_2\le\sqrt{4\pi}+|h_m(t)|\|A\|_2.
\]
这里 \(t|h_L|\ge4^{L-m}t|h_m|\ge4^{L-m}\)，得到 (5) 首行。

设 \(\tau_\ell=h_\ell'(t)/h_\ell(t)\)。Wronskian 和正系数给出
\[
     \Im\tau_\ell=1/H_\ell,\qquad
     -\Re\tau_\ell=\frac{1+\overline j_\ell}{t},
\]
其中 \(\overline j_\ell\) 是以 \(H_\ell=\sum_{j=0}^\ell a_{\ell j}t^{-2j}\) 各项为权的下标 \(j\) 的均值。在 \(\ell\ge m,\ j<\lfloor\ell/2\rfloor\) 时相邻项比
\[
 \frac{(2j+1)(\ell(\ell+1)-j(j+1))}{(2j+2)t^2}\ge 2 .
\]
故至少一半权在 \(\lfloor\ell/2\rfloor\) 及以上，\(-\Re\tau_\ell\ge c L/t\)。对所有阶又有 \(-\Re\tau_\ell\le(\ell+1)/t\)。

令 \(D\) 的球谐乘子为 \(\Re\tau_\ell\)。则
\[
              \partial_r u|_{t}=Dg+e,\qquad \|e\|_2\le C' N .
\]
实相运算遗漏的出射虚部乘子模为 \(|h_\ell|/H_\ell\le1/t\)，而入射在单位角度的 \(H^1\) 范数为 \(O(1+t)\)，径向导数有界。用 \(Q(u)=t^2\int g\,\partial_r u\)，首行吸收 \(O(t^2MN)\)，证明 (5)。

## 4　薄谱窗内的投影必须有实秩二

在 \(\Omega=B_t\setminus\bar I\) 上取 §2 的调和解 \(w\)。有
\[
       \|w\|_2^2\le C' t^3 M^2/L,\qquad
          \|P_+ w\|_2^2\le e^{-cL} M^2.                            \tag{6}
\]
第一式先以球内调和延拓 \(w^0\) 代替，平方积分为
\(t^3\sum_\ell\|\Pi_\ell g\|_2^2/(2\ell+3)\)，由 (5) 即得。对 \(r\le t/2\)，逐项有 \((r/t)^\ell\) 衰减，用加法公式及 (5) 得 \(|w^0|\le C'e^{-cL}M\)。因此 \(w-w^0\) 在内壁绝对值至多此数，外壁为零，最大值原理控制整个误差。

对 \(1<\lambda_j<2\) 的每个归一模态，在无障碍环 \(t/2<r<t\) 分离变量。写 \(s=t-r\)，
\(y(s)=(t-s)(\psi_j)_{\ell p}(t-s)\) 满足
\[
 y(0)=0,\qquad y''=\big(\ell(\ell+1)/(t-s)^2-\lambda_j\big)y .
\]
当 \(\ell\ge m\) 时括号至少为 \(\ell^2/(4t^2)\)。若初导数非零，按其符号定向后解严格递增，用常系数方程的正核比较，
\[
 |y(s)|\ge |y'(0)|\, (2t/\ell)\sinh(\ell s/(2t)).
\]
因此由 \(s\in[t/4,t/2]\) 上的积分及 \(\sum_{\ell p}\int|y|^2\le1\)，
\[
       \|P_{\ge m}\partial_r\psi_j(t\,\cdot)\|_2\le C'e^{-cL}.
\]
用了 \(y'(0)=-t(\partial_r\psi_j)_{\ell p}(t)\) 和 \(t\ge1\)。全法导的实面积二范数一致有界。例如取径向场 \(X=\chi(t-r)\partial_r\) 在壁内宽 \(1/4\) 的领中，壁上为单位法向，外层以外为零，导数一致有界。对 \(\psi_j\) 作 Rellich 积分，外壁项为 \(\int|\partial_r\psi_j|^2\)，体项以 \(C'\int(|\nabla\psi_j|^2+|\psi_j|^2)\) 控制。内壁完全不出现。

由 \(\lambda_j w_j=-t^2\int g(\omega)\partial_r\psi_j(t\omega)d\omega\)，低角阶用 (5)，高角阶用上式，故 \(|w_j|\le C't^2e^{-cL}M\)。模数至多 \(C't^3\)，因外包立方体有显式 Dirichlet 谱。把多项式吸收入指数得 (6)。

若 \(w\) 在 (2) 上投影为零，取 \(\delta=e^{-c' L}\)，\(c'\) 小于 (6) 中指数常数，由 (4)
\[
              Q(u)\ge -(C't^3/L+2e^{-(c-c')L})M^2 .
\]
这与 (5) 矛盾，只须 \(L/t\) 的绝对下界足够大。这里第一式中高阶和的常数为绝对数，\(\eta\) 只影响从何处吸收指数误差。对每个单位实相投影均非零，从二维实空间到该谱窗的实线性映射因而单射。这就是定理一。等价地，(2) 内的壁法导在两个实际外球迹上的配对矩阵须有秩二。

## 5　普通 \(L^2\) 数据与大球

使用[第 119 轮 §9](round-119-ball.md)已经证明的前向小帽估计，存在绝对 \(a_1,a_2>0\)，球面上以入射方向为中心、角半径 \(a_1/b\) 的帽 \(E_b\) 上有
\[
       \|G_\xi[A_{B_b}]\|_{L^2(E_b)}\ge a_2 b,\qquad
                        \|A_{B_b}\|_2=O(b).
\]
对平移只多模一因子和实相的重选。若 \(\|A-A_{B_b}\|_2\le a_2 b/4\)，则每个相位都保留至少 \(3a_2 b/4\)，因全球二范数下 \(G_\xi\) 为压缩。对任何中心，从加法公式
\[
 \|P_{<L}G_\xi[A^z]\|_{L^2(E_b)}
       \le |E_b|^{1/2}\frac{L}{\sqrt{4\pi}}\|A\|_2\le C'L .
\]
取 \(L=\lfloor c_3 b\rfloor\) 且 \(c_3>0\) 充分小，即得 (1) 的角条件，\(\eta>0\) 绝对。定理一给出所述结论。这里未将一个点值的接近当成全帽接近。

## 6　没有固定外壁时的混合矩强制性

这一节不要求 (1)。将[单侧容器检验](round-131-three.md)改为只限制实际外体的流体可达性，同时得到相对远幅误差的发散。仍取 \(I\Subset O\subset B_R\)，设 \(\Omega=O\setminus\bar I\)，只假设
\[
        \operatorname{spec}(-\Delta_\Omega^D)\cap(1,1+s)=\varnothing,
                         \qquad s>0 .                                \tag{7}
\]
外体族满足[第 65 轮 §1 的两项流体条件](round-sixty-five-cauchy.md)，常数和函数统一，在 \(B_T,\ T>R+2\) 内使用。具体说在任意流体点的充分小 \(r\) 邻域内有距外体至少 \(cr\) 的点。对任意 \(\eta,a>0\)，两个距实体至少 \(a\) 的流体点若距离小于 \(\delta(\eta)\)，可在首点的 \(\eta\) 邻域内以净空 \(\beta(a,\eta)>0\) 的路径连接。前提中的 \(\delta\) 与 \(a\) 无关。无需两壁的统一正间距、统一曲率、内体流体条件或一以下的谱隙。

设 \(V\) 在 \(\Omega\) 是 Helmholtz 解，内壁零迹，在 \(O\) 外是同迹的纯出射解，内体补零，远幅为 \(B\)。令 \(P\) 为夹层所有 \(\lambda_j\le1\) 模态的质量正交投影，输出在夹层外补零。写
\[
 q(V)=\int_{B_T}(|\nabla V|^2-|V|^2)
       -\Re\int_{\partial B_T}\bar V\,\partial_r V,\qquad W=V-PV .
\]
对任意 \(D>0\)，存在统一有限阶 \(J\)，只要某一方向 \(\theta\) 上 \(J_\theta^J B=0\)，就有
\[
   q(V)\ \ge\ \frac{s}{2(2+s)}\|W\|_{H^1(B_T)}^2+D\|B\|_2^2.           \tag{8}
\]
也可以取所有低于 \(J\) 阶球谐矩为零。特别对真实 \(V=U_I-U_O\)（各自补零），若再有前向值相等，则
\(q(V)=2\Im\int\overline{A_O}B\)
由[混合矩 (3)](round-130-moments.md)及外圈 Green 公式得到。故只要余差非零，喷射阶数趋于无穷迫使该虚部除以 \(\|B\|^2\) 趋于正无穷，前提仅为 (7) 和上述外体条件。若 \(B\equiv0\)，实际夹层场已在核中，\(W=0\)，不能据此判同体。

**证明。** 因 \(PV\) 零迹且原夹层方程齐次，
\[
                 q(W)=q(V)+Q_\Omega(PV)\le q(V).                    \tag{9}
\]
若 (8) 不成立，取反列令 \(J\to\infty\)，按 \(W\) 在 \(B_T\) 的 \(H^1\) 范数归一（若为零，(9) 已足够），抽取弱 \(H^1\) 强 \(L^2\) 极限 \(W_*\)。单位外法向上球出射 DtN 实部非正，故
\[
          q(V)\ge q(W)\ge 1-2\|W\|_{L^2(B_T)}^2 .
\]
同时取 \(\bar O_j\) 的 Hausdorff 极限 \(K\)。按[第 65 轮 §2](round-sixty-five-cauchy.md)，\(B_T\setminus K\) 连通，\(K^\circ\) 内的每个紧集最终都在 \(O_j\) 内（先对紧集的小闭增厚用闭包包含），且每个边界点每个小尺度有固定比例的外部球。在固定无源外环有内点光滑收敛，故各阶远幅导数收敛。取 \(\theta\) 收敛子列，极限远幅在该点全阶为零，依解析性恒零。用低球谐矩时结论相同。Rellich 与连通性给 \(W_*=0\) 在 \(B_T\setminus K\)。注意 \(W\) 在外体外就是原出射解。

**如何保留任意移动的内孔。** 对 \(K^\circ\) 取离边界距离截断 \(\chi_\epsilon\)，在距补集小于 \(\epsilon\) 时为零，大于 \(2\epsilon\) 时为一，梯度至多 \(2/\epsilon\)，在补集取零。由固定比例外球及球 Poincaré，
\[
             \|W_*\,\nabla\chi_\epsilon\|_2\longrightarrow0 .
\]
具体用边界上极大 \(\epsilon\) 分离网的 \(4\epsilon\) 球覆盖薄层。每个球内有正比例区域上 \(W_*=0\)，故该球内质量平方至多 \(C\epsilon^2\) 乘梯度能量，重叠次数有界。边界零体积，薄层总梯度能量趋零。也涵盖 \(K^\circ\) 为空的情形，此时 \(W_*=0\)。

对固定 \(\epsilon\)，\(Z_j=\chi_\epsilon W_j\in H^1_0(\Omega_j)\) 最终成立，因支撑进入 \(O_j\)，且没有改变内孔上的零值。由 \(P_j W_j=0\)、强质量收敛及 (7)，
\[
 \begin{split}
 \|\nabla Z_j\|_2^2
 &\ge(1+s)\big(\|Z_j\|_2^2-\|P_j Z_j\|_2^2\big),\\
 \|P_j Z_j\|_2&\le\|(1-\chi_\epsilon)W_j\|_2,\qquad
 \|\nabla Z_j\|_2\le \|\nabla W_j\|_2+\|W_j\nabla\chi_\epsilon\|_2 .
 \end{split}
\]
先 \(j\to\infty\) 后 \(\epsilon\downarrow0\)，得
\(1-\|W_*\|_2^2\ge(1+s)\|W_*\|_2^2\)。
故 \(\liminf q(V_j)\ge s/(2+s)\)，而远幅已强趋零，矛盾。整个论证没有用 \(\Omega_j\) 的统一迹提升常数，也不要求内孔的 Hausdorff 极限代表其有效介质。

## 7　整段探测半径上的代价

在定理一中取共同满足 (1) 的非退化闭区间 \(J\) 的各半径，固定中心和 \(L\)，令 \(T=\max J\)。存在某个 \(t\in J\)，使 (2) 内谱子空间任一 \(L^2\) 标准正交基的外球法导平方积分之和不超过
\[
                          C'T^3 e^{-cL}/|J| .                        \tag{10}
\]
此时 §4 的两列配对仍须满秩。确实按序号排列的特征值沿半径不增，局部 Lipschitz，因为可在外领径向变换、拉回质量和能量，再用极小极大。序号至多 \(C'T^3\)，由最大包围立方体计数。每条序号曲线落在 (2) 内的总降幅至多窗宽。几乎每点同时可微，任一完整重根簇各导数的和等于负的外球法导平方积分和。为看最后一步，将边界速度为单位径向、内壁附近恒零的变换拉回。在孤立簇上以小围道积分的谱投影继续一组质量正交基再正交归一，簇和为能量矩阵之迹。微分基向量的贡献由质量归一消去，余下为能量导数减特征值乘质量导数。在每个基函数上分部积分，体项由本征方程为零，边界项恰为负法导平方。此推导不需单根。对半径积分、有限求和和取均值即得 (10)。

## 8　依赖和证据

[Albicker 与 Griesmaier 的障碍物单调性工作](https://publikationen.bibliothek.kit.edu/en/1000117730)研究平面波叠加的远场算子与修正算子的特征值关系。此处 (1) 使用一束给定行波的两个实相，(2) 测量实际空隙的 Dirichlet 谱。(3) 的静态分解、(6) 的球领和 (9) 的投影为本文直接推导。未主张方法或结果的文献优先权。

[UpperPoleWindow](../../InverseScattering/UpperPoleWindow.lean) 验证了 (3)–(4) 所需的单系数分侧界及有限部分和，含同频系数，并验证 (9) 的二次型比较。[全库及三条公理报告](../../experiments/devcloud/20261215T223311Z-889e84b7/run.log)仅用标准三项。未形式化 PDE、级数极限、几何紧性或谱流。§§1–6 有独立 AI 复核。仍未排除容纳两个上侧窄谱模的强困陷几何，也未证明有限检验所得 \(B=0\) 迫使同体。
