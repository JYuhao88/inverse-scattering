# 第 856 轮　用种子三处变形控制完整对称矩阵，真束外场的局部插值

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [855](resonance-855.md) · [71 几何输入](../../experiments/danus/signed-runs/round71-tail-family/89eb9402a59817d6.md) · [70 种子 §1](../../experiments/danus/signed-runs/round70-counter-seed/b7fe437f6b920dff.md) · [71 联合求根](../audit-20261212/round-seventy-one-tail.md)

**条件性纸笔定理。** 保留 855 的 71 几何输入。固定 \(k=1,d\)，\(A>\alpha\)。把球心置零，场除去入射常相位。令 \(s\) 是有限球谐阶出射波，即有限个 \(h_\ell^{(1)}(r)Y_{\ell m}\) 之和。远幅 \(a\) 用 \(e^{ir}/r\) 规范。若
\[
                   Q(s)=\|a\|_2^2-4\pi\Im a(d)=0,                 \tag{1}
\]
则有合法 \(J_n\) 全部紧含于同一 \(B_{r_0}\)，\(\alpha<r_0<A\)，其真实散射场在 \(|x|>A\) 局部光滑趋于 \(s\)，远幅也光滑趋于 \(a\)。若有限个连续实线性读数 \(Y\) 在有限多极方向 \(\ker dQ_s\) 上满射，可令每一项都满足
\[
                              Y(u^s_{J_n})=Y(s).                 \tag{2}
\]
连续性按上述两个光滑拓扑。一个固定公共外球上的 Cauchy 读数也可放在任意大于辅助半径的地方。这里不把同一件的波数或方向当成可调参数。

## 一　有限实对称响应

用 [855](resonance-855.md) 的 \(\alpha<r_0<b<A\)，其中 \(b\) 对应该文的 \(a\)。记 \(\Sigma=S_{r_0},\ \Gamma=S_b\)。薄领、内外转移算子及 \(D=L_{\rm in}-\Lambda,\ q=\partial_r U_{B_b}\) 全同 855。用 71 提供的常值或仿射内迹实双列 \(h(\xi)\)，\(\xi\) 在固定小闭盒内。令 \(P=Th\) 两列实且独立。以任意连续实对称 \(2\times2\) 矩阵 \(M(\xi)\) 为目标，我们先实现极限系统
\[
 Dg+P\beta=q,\qquad \int_\Gamma P^\top g+M\beta=0.               \tag{3}
\]
面积微分略去。齐次时第一行和 \(g\) 配对，交叉项为 \(-\beta^* M\beta\)，故 \(\Im\langle g,Dg\rangle=0\)，由严格的出射虚部 \(g=0\)，再由独立性 \(\beta=0\)。\(D\) 由薄层强制性和外球实部非正可逆，消去 \(g\) 后为二阶方阵，故 (3) 可逆，逆在紧参数集上一致有界，且对光滑输入光滑依赖。无需 \(M\) 可逆。

### 1. 固定坐标下的变形

在 71 的每个管径联合零点沿用 855 的 \(J_m,Q_m,C,f_m,\varepsilon_m,P_m\)，允许参数与零点一同变化。为实现 \(M\)，取支撑紧含于 \(B_{r_0}\) 的固定光滑实向量场的线性组合 \(X=X(\xi)\)，取
\[
                 \Phi_m(x)=x+\varepsilon_m^2 X(x).
\]
真实内件是 \(\Phi_m(J_m)\)。所有参数上充分晚时均为环境微分同胚。以 \(B_T,\ T>b\) 截断，拉回的体积型采用第一变量线性，第二变量共轭。写 \(a_0(v,w)=\int(\nabla v\cdot\nabla\bar w-v\bar w)\)。对零延拓到大球的函数有
\[
 a_m=a_0+\varepsilon_m^2 B_X+O(\varepsilon_m^4),\qquad
 B_X(v,w)=\int\left\{\nabla v\cdot[(\operatorname{div}X){\rm Id}-DX-DX^\top]
       \nabla\bar w-(\operatorname{div}X)v\bar w\right\}.
\]
余项按 \(H^1\times H^1\) 算子范数一致，直接展开 Jacobian、逆矩阵与质量项即可。由强 \(H^1\) 收敛，
\[
 (B_X(f_{mi},f_{mj}))_{ij}\longrightarrow (B_X(f_{Ci},f_{Cj}))_{ij}
         =-\int_{\partial C}(X\cdot\nu)\,(\partial_\nu f_C)^\top\partial_\nu f_C .
\]
等式由在光滑固定核上分部和零迹得到。按 70 种子，法导方向覆盖圆周，三处小片的秩一矩阵可取线性独立。取三支固定向量场，系数线性依赖于 \(M\) 即可令末式等于 \(M\)。变形在调好管径**之后**实施，不使用变壁法导对管径的一致微分，也不要求变形后壳谱仍然二重。

### 2. 模态测试与能量

将实际总场拉回记为 \(U_m\)，以未变形模态按原体积定义
\(c_m=\int_{Q_m}f_m^\top U_m,\ \beta_m=\varepsilon_m c_m,\ v_m=U_m-f_m c_m\)。
因 \(a_m(U_m,f_{mj})=0\)，而 \(a_0(v_m,f_{mj})=\varepsilon_m\int_\Gamma P_{mj}v_m\)，得
\[
 \int_\Gamma P_m^\top v_m+M_m\beta_m
                  =O(\varepsilon_m\|v_m\|_{H^1}),\qquad
 M_m=\varepsilon_m^{-2}(a_m(f_{mi},f_{mj}))_{ij}\to M.
\]
又有精确式
\[
 a_m(v_m,v_m)=\int_{S_T}\bar v_m\partial_r v_m+\beta_m^*M_m\beta_m,
 \qquad
 (\Delta+1)v_m=P_m\beta_m\,dS_\Gamma
                   \quad\text{在 }\Gamma\text{ 的固定双侧领圈}.       \tag{4}
\]
第一式由两个混合项皆零而来。第二式用变形远离 \(\Gamma\)，未变形模态补零的面源为负号。

逐子列令 \(\xi_m\to\xi\)，无界时再取发散子列用 \(\lambda_m=\|v_m\|_{H^1}^{-1}\) 归一，有界时取一。用两支固定光滑测试配对 (4) 的面源，因 \(P\) 两列独立可使配对矩阵可逆，故 \(\lambda_m\beta_m\) 有界。取极限 \(\beta\) 与弱 \(H^1\) 强 \(L^2\) 极限 \(v\)。在核内紧支测试中，变形误差为 \(O(\varepsilon_m^2\|\lambda_m v_m\|_{H^1}+\varepsilon_m|\lambda_m\beta_m|)\)。如 855 §四，余体积趋零和完整二重正交性给 \(v=0\) 于 \(B_{r_0}\)。领圈内自由，外部为 \(\lambda U_{B_b}\) 加上由球迹 \(g\) 产生的出射场，\(\lambda=\lim\lambda_m\)。取面跳量及模态测试的极限得到 (3)，第一行右端改为 \(\lambda q\)。

若 \(\lambda=0\)，则极限全零，包括 \(\beta\)。大球 Cauchy 数据光滑趋零，乘上 \(\lambda_m^2\) 后 (4) 的能量式给归一化梯度也趋零，矛盾。故无界不可能。未归一极限唯一，外侧局部各阶与远幅各阶收敛由内估计及固定球 Green 表示给出。参数与零点任取子列的论证保证对所有联合零点一致。取非零极限时，领圈加外部的能量修正正是 \(-\int_\Gamma\bar gP\beta=\beta^*M\beta\)。不能把它删去。

## 二　从光学等式恢复矩阵

取目标 \(U=p+s,\ g=U|_\Gamma,\ R=q-Dg\)。因 \(U\) 在闭领圈光滑，
\[
 R=T(U|_\Sigma),\qquad P=(\Re R,\Im R),\qquad \beta=(1,i)^\top .
\]
这已给 71 所需的内迹原像。\(P\) 两列必独立。高于 \(s\) 的角阶只来自纯入射，在以 \(d\) 为轴的实球谐方向上为 \(i^\ell\) 乘非零实数。确实 \(T_\ell\ne0\)，且 \(j_\ell(r_0)\ne0\) 对充分高阶成立，可由正则径向解若在 \(r_0\) 为零则角向能量至少为 \(\ell(\ell+1)/r_0^2\) 得出。偶、奇高阶分别保证实列和虚列。

令 \(G=(\Re g,\Im g)\)，取 \(M=-\int_\Gamma P^\top G\)。它对称当且仅当 \(\Im\int_\Gamma\bar g R=0\)。由 \(L_{\rm in}\) 自伴，这个虚部就是总场外向净流。其值为 (1) 左端，可由外球 Green 公式直接计算，纯束自身为零，散射自项为 \(\|a\|^2\)，交叉项为 \(-4\pi\Im a(d)\)，亦可逐阶用平面波展开和 Wronskian 计算。故 (3) 精确给出所需极限。

## 三　怎样得到逐件精确相等

取有限多极实方向 \(s_j\) 满足 \(dQ_s(s_j)=0,\ Y(s_j)=e_j\)。令 \(s(\xi)=s+\sum\xi_j s_j\)，内迹按第二节取实虚列，是允许的仿射族。矩阵改取 \(-\int P^\top G\) 的对称部分。因 \(Q(s(\xi))=O(|\xi|^2)\)，(3) 的残差为二阶，局部一致可逆使极限读数为 \(Y(s)+\xi+O(|\xi|^2)\)。固定充分小盒 \([-\rho,\rho]^m\)，再取几何阶段足够晚，令 \(Z=Y(u^s_{\Phi_m(J_m)})-Y(s)\)。在全部管径零点上 \(\|Z-\xi\|_\infty<\rho/2\)。

在整个管径盒和参数盒上实际读数连续。此处只需固定阶段，由 71 §4.3 的大球 Fredholm 论证，额外光滑环境变形仍给连续系数。取连续截断 \(\chi\) 在管径联合零集为一，在 \(\|Z-\xi\|_\infty\ge3\rho/4\) 时为零。给原管径余量追加 \(\chi Z+(1-\chi)\xi\)，每个坐标在相对面有严格反号，Poincaré–Miranda 给联合零点，此时 \(Z=0\)。令盒宽趋零、阶段按任意有限误差要求递增即得 (2)。没有从逐点近似直接推出精确相等。

[早期审计](../audit-20261212/xhigh.md) 已记载光学远幅闭包。本轮的用途是固定源区外的场、近场读数及后续精确化。两项输入为纸笔构造，独立核查了矩阵符号、压力满秩与内迹原像，未将整条几何链形式化。
