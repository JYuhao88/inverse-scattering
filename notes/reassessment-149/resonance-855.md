# 第 855 轮　固定包围球内的二重腔使真实单束在整个远区放大

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [71 几何及投影](../audit-20261212/round-seventy-one-tail.md) · [642 固定模板](scale-642.md) · [645 首模窗](window-645.md)

## 一　结论及依赖

取 \(k=1\)，任意一个实单位方向 \(d\)，固定 \(A>\alpha\)，其中 \(\alpha\) 是球 Bessel 函数 \(j_1\) 的第一正零，约为 \(4.493409\)。以下用第 71 轮的**几何实现**，独立推导失谐后的物理极限。存在一列合法光滑连通声软体 \(I_L\Subset B_A\)，每件外域连通，波数和入射方向不变。令 \(u_L=e^{id\cdot x}+u_L^s\)，远幅记 \(a_L(\omega)\)。对充分大的整数 \(L\) 有常数 \(c>0\) 使
\[
 \begin{split}
 \inf_{r\ge A} r\,\|u_L^s(r\,\cdot)\|_{L^1(S^2)}&\ge c\sqrt L,\qquad
 \inf_{r\ge A} r\,|u_L^s(rd)|\ge c L,\\
 \|a_L\|_{L^1(S^2)}&\ge c\sqrt L,\qquad |a_L(d)|\ge c L .
 \end{split}                                                         \tag{1}
\]
对每个固定 \(b>A\)，同一列有
\[
                        \|u_L\|_{L^1(S_b)}\longrightarrow\infty .
\]
这里的球面 \(S_b=\partial B_b\) 以实际面积积分。更强地，任何预给的有限 \(b_L\ge A\) 只要 \(b_L=o(L)\)，在 \(b_L d\) 点的散射场模趋于无穷。固定任意大的远处起点都不能给仅依赖包围半径的场界。没有得到任一完整外壁上的单位模或指定复迹。

**旧输入。** 直接使用 [Danus 事实 89eb9402a59817d6 的 statement](../../experiments/danus/signed-runs/round71-tail-family/89eb9402a59817d6.md)，对应 [71 §3，特别是式 (6)](../audit-20261212/round-seventy-one-tail.md)。其前件为 [70 二重种子](../../experiments/danus/signed-runs/round70-counter-seed/b7fe437f6b920dff.md) 和 [70 薄球环传输](../../experiments/danus/signed-runs/round70-pressure-tail/fdcebd1c7b91eab0.md)。这些是项目已有的纸笔几何构造。以下未将 71 §一所声称的有限远场控制强化成全方向控制，也不使用其固定波数匹配的结论。关键在于几何事实允许**任意固定的光滑实双列内迹**，包括非常高但固定的单个球谐阶。无须该双列接近外球真实压力。以下推导以这一几何输入成立为前提。

## 二　两张固定球与标准化

选 \(\alpha<r_0<a<A\)，取 \(a-r_0\) 足够小。记 \(\Gamma=S_a,\ \Sigma=S_{r_0},\ W=B_a\setminus\overline B_{r_0}\)。令 \(S\) 为三维 \(\|v\|_6\le S\|\nabla v\|_2\) 的 Sobolev 常数。要求 \(\lambda_1(W)>1\) 且 \(S^2(2|W|)^{2/3}<1\)，均可由薄度保证。还可要求对所有在内球面为零的 \(H^1(W)\) 函数有
\[
                  \|v\|_2^2\le\tfrac12\|\nabla v\|_2^2 .
\]
确实沿半径从 \(r_0\) 积分，用 \(a^2/r_0^2\) 控制面元比即可。

本节全部算子在波数一处。\(L_{\rm in}\) 将 \(W\) 内界零、外界值 \(g\) 的解送到外界沿半径增大方向的导数。\(T\) 将内界值 \(h\)、外界零送至同一导数。\(\Lambda\) 是 \(B_a\) 外部的出射 Dirichlet–Neumann 算子，仍沿半径增大方向。记
\[
          D=L_{\rm in}-\Lambda,\qquad
          q=\partial_r U_{B_a}|_\Gamma ,
\]
其中 \(U_{B_a}\) 是同一束的外球真实总场。由旋转不变性三算子在各阶球谐上均为标量，按阶下标 \(\ell\) 标记。\(T_\ell\) 为非零实数，否则径向方程的外端零 Cauchy 数据会令非零内迹消失。薄带不等式和 Green 公式给 \((L_{\rm in})_\ell>0\)。写 \(h_\ell=j_\ell+i y_\ell=h_\ell^{(1)}\)。有
\[
 \Lambda_\ell=\frac{h_\ell'(a)}{h_\ell(a)},\qquad
 \Re\Lambda_\ell\le-1/a,\qquad
 \Im\Lambda_\ell=\frac1{a^2|h_\ell(a)|^2}.
\]
实部由 [640 球 Hankel 正系数](angles-640.md) 或 [851 §四](cloud-851.md) 的 \(x^2|h_\ell(x)|^2\) 非增得到，虚部来自 \(j_\ell y_\ell'-j_\ell' y_\ell=1/x^2\)。特别地
\[
       \Re D_\ell>0,\qquad
       \Im D_\ell=-1/(a^2|h_\ell(a)|^2)<0 .                          \tag{2}
\]

先固定一个 \(L\ge1\)。在单位球上取实正交归一的同阶二列 \(Y=Y_L^d\)、\(Z\)，其中
\[
 Y(\omega)=\sqrt{\frac{2L+1}{4\pi}}\,\mathsf P_L(d\cdot\omega)
\]
为归一的轴对称 Legendre 球谐。由加法公式 \(Z(d)=0\)。令
\[
 P=(Y/a,Z/a)\quad\hbox{于 }\Gamma,\qquad
 \delta=(\Re D_L)^{-1}>0 .
\]
列向量按面积 \(dS_\Gamma=a^2d\omega\) 归一，故 \(P^\top P\) 积分为二阶单位矩阵。因 \(T_L\ne0\)，在 \(\Sigma\) 上取 \((Y/a,Z/a)/T_L\) 就给 \(Th=P\)。该内迹的范数可依赖 \(L\)，下文先固定它再做所有细管极限。

## 三　真实物体及其失谐量

上述球、薄领、连通性和半径严格余量满足 71 几何事实的全部输入。取不随参数变的 \(h\)，其为允许的仿射族。由该事实每一级的管径盒及严格对面符号，Poincaré–Miranda 给出至少一个联合零点，任选其一，不需连续选支。得到光滑连通 \(J_m\Subset B_{r_0}\)，外域连通，\(Q_m=B_a\setminus\bar J_m\) 连通。存在 \(\varepsilon_m\downarrow0\)（必要时取子列）、固定光滑核 \(C\Subset B_{r_0}\) 以及在 \(Q_m\) 上的实正交规范行 \(f_m=(f_{m1},f_{m2})\)，满足

* \(f_m\) 是 Dirichlet 特征值 \(1\) 的完整二重实基。核 \(C\) 上 \(1\) 也恰二重，基为 \(f_C\)。
* \(f_m\) 零延拓后强 \(H^1(\mathbb R^3)\) 趋于 \(f_C\)。\(|Q_m\triangle(C\cup W)|\to0\)，每个核内紧集最终包含于 \(Q_m\)。
* \(P_m=\varepsilon_m^{-1}\partial_r f_m|_\Gamma\to P\)，每个固定 \(C^j(\Gamma)\) 阶均成立。

现在定义
\[
   k_m=\sqrt{1-\varepsilon_m^2\delta},\qquad I^{(L)}_m=k_m J_m .
\]
去掉有限个初项使 \(0<k_m<1\)，\(k_m\to1\)。真正实验一直是在 \(I^{(L)}_m\) 上以 \(k=1\) 入射 \(e^{id\cdot x}\)。在下面的辅助坐标 \(x=k_m y\) 中，同一问题是 \(J_m\) 上波数为 \(k_m\)、入射 \(e^{ik_m d\cdot y}\) 的散射，称其总场为 \(U_m\)。未对同一件索取多频数据。该缩放不改变连通性或光滑性，且所有真实件仍在 \(B_{r_0}\) 内。

## 四　失谐后重新推导极限系统

在固定 \(B_T,\ T>a\) 内将 \(U_m\) 向实体补零，\(f_m\) 向 \(Q_m\) 外补零。置
\[
 c_m=\int_{Q_m} f_m^\top U_m,\quad
 \beta_m=\varepsilon_m c_m,\quad v_m=U_m-f_m c_m .
\]
注意 \(c_m,\beta_m\) 是复二列。用 \(U_m\) 与壳模的双线性 Green 公式，\((\Delta+k_m^2)f_m=-\varepsilon_m^2\delta f_m\) 在 \(Q_m\) 内成立，得
\[
 \int_\Gamma P_m^\top v_m\,dS=-\delta\beta_m .                      \tag{3}
\]
在 \(\Gamma\) 的固定双侧开领上，零延拓 \(f_m\) 的拉普拉斯另有面源 \(-\varepsilon_m P_m\,dS_\Gamma\)，故
\[
 (\Delta+k_m^2)v_m=P_m\beta_m\,dS_\Gamma+
                             \varepsilon_m\delta f_m\beta_m .        \tag{4}
\]
这里体项只在内侧。对 \(U_m\) 的方程用 \(f_m\) 测试，由模态在壳两端为零知混合能量为零。扣除模态后剩
\[
 \int_{B_T}(|\nabla v_m|^2-k_m^2|v_m|^2)
   =\int_{S_T}\bar v_m\,\partial_r v_m\,dS+\delta|\beta_m|^2 .       \tag{5}
\]
(3) 的负号和 (5) 的正号都由 \(1-k_m^2=+\varepsilon_m^2\delta\) 决定。不能沿用 71 精确调谐时的零右端。

若 \(H^1(B_T)\) 范数有发散子列，令 \(\lambda_m=\|v_m\|_{H^1}^{-1}\) 沿该列，否则令 \(\lambda_m=1\)。取 \(\lambda_m v_m\) 弱 \(H^1\)、强 \(L^2\) 子列极限 \(v\)。由 (3) 和固定球面迹，\(\lambda_m\beta_m\) 有界，取极限 \(\beta\)。记 \(\lambda=\lim\lambda_m\in\{0,1\}\)。

在 \(B_{r_0}\setminus\bar C\) 内流体余量的体积趋零，一致 \(L^6\) 界给 \(v=0\)。核内紧集上 (4) 的体项同样成立且在归一化后趋零，故 \(v\) 在 \(C\) 内解波数一的方程，且有零迹。由 \(v_m\) 与两模的正交和核的完整二重得 \(v=0\) 于 \(C\)。故极限在薄领 \(W\) 的内壁为零，外迹记为 \(g\)。在 \(|y|>a\) 上极限由 \(\lambda U_{B_a}\) 加上出射外延 \(g\) 给出。为核对无穷边界，可在 \(a<s<T\) 固定球附近用内估计取光滑收敛，对扣去 \(\lambda_m e^{ik_m d\cdot y}\) 后的出射解用该球面的 Green 表示，得向外任一固定球的 Cauchy 收敛，含 \(S_T\)。

由 (4) 的外导数减内导数跳量及 (3) 得
\[
            Dg+P\beta=\lambda q,\qquad
            \int_\Gamma P^\top g\,dS+\delta\beta=0 .               \tag{6}
\]
消去 \(\beta\)，得
\[
       (D-\delta^{-1}\Pi_P)g=\lambda q,\quad
       \Pi_P g=P\int_\Gamma P^\top g\,dS .
\]
\(\Pi_P\) 为正交投影。齐次解必为零，因为 (2) 的虚部处处严格负，有限秩修正为实自伴。亦可逐球谐投影验证。不存在关于 \(L\) 的统一逆界要求。

若 \(\lambda=0\)，则 \(g=\beta=0\)，从而 \(v=0\)。将 (5) 乘 \(\lambda_m^2\)，外球项和末项均趋零，且体积二范数趋零，迫使归一化列的一阶范数也趋零，矛盾。故未归一列有界，\(\lambda=1\)，所有子列极限的外部解唯一。这就从真实散射得到 (6)。

## 五　只放大一个指定角阶

以下用单位球角系数。面积规范下沿 \(Y/a\) 的正交投影算子，写回角函数后等于单位球上沿 \(Y\) 的投影算子。两种坐标的标量系数相差因子 \(a\)。令 \(g_{\rm base}=D^{-1}q\)，其物理外解为固定球 \(B_{r_0}\) 的总场 \(U_{\rm base}\)，因为在 \(\Gamma\) 零跳量且在 \(\Sigma\) 零迹。由 (6) 和 \(Z(d)=0\)，极限外场只有 \(Y\) 这一个方向偏离基准。

平面波的 \(Y\) 系数为 \(B_L j_L(r)\)，其中
\[
 B_L=4\pi i^L Y(d),\qquad |B_L|=\sqrt{4\pi(2L+1)} .
\]
外球压力的 \(Y\) 系数由 Wronskian 给出
\[
 q_Y=B_L[j_L'(a)-j_L(a)h_L'(a)/h_L(a)]
                     =\frac{-iB_L}{a^2 h_L(a)} .
\]
由 (2) 和 \(\delta^{-1}=\Re D_L\)，实际极限球迹
\[
 g_Y=\frac{q_Y}{D_L-\delta^{-1}}
     =B_L\,\overline{h_L(a)} .
\]
其外部修正在 \(Y\) 方向的出射系数为
\[
 \frac{g_Y-B_Lj_L(a)}{h_L(a)}
    =B_L\frac{-i y_L(a)}{h_L(a)}.
\]
扣去基准球在该阶的出射系数，故极限散射波为
\[
 V_L^*(r,\omega)=U_{\rm base}^s(r,\omega)+C_L h_L(r)Y(\omega),
 \qquad
 C_L=B_L\left(\frac{-i y_L(a)}{h_L(a)}
                   +\frac{j_L(r_0)}{h_L(r_0)}\right).              \tag{7}
\]
对固定正半径 \(s\)，\(|j_L(s)|\le1\) 可由平面波 Legendre 积分得到，而
\(|h_L(s)|\ge(2L-1)!!/s^{L+1}\) 由模平方多项式最高项得到。因此 \(|C_L|/|B_L|\to1\)。尤其 \(C_L\) 的量级是 \(\sqrt L\)。没有把极小的辐射虚部置零。它恰是 (6) 仍可逆而输出很大的原因。

## 六　回到真正波数一，整段远区同时取极限

设 \(\widetilde u^{\,s}_{m,L}(x)=U_m^s(x/k_m)\)。由 §四，任取固定 \(a<s<A\)，在 \(S_s\) 上的真实波数一散射 Cauchy 数据收敛至 (7) 的数据。因为 \(k_m\to1\) 且极限前的收敛在双侧开领光滑成立，复合坐标与一阶导数缩放无问题。以波数一的球面 Green 表示在 \(r\ge A\) 取界，核及源变量一次导数乘 \(r\) 仍有统一界，故对每个固定 \(L\)
\[
     \sup_{r\ge A,\,\omega\in S^2}
          r\,|\widetilde u^{\,s}_{m,L}(r\omega)-V_L^*(r,\omega)|
                                   \longrightarrow0.               \tag{8}
\]
此处先缩放再比较外尾，避免不同径向振荡频率在无穷区间不能一致逼近的问题。对每个 \(L\) 选足够晚的 \(m(L)\) 使 (8) 左端小于 \(1/L\)，取 \(I_L=I^{(L)}_{m(L)}\)。可同时要求 \(k_{m(L)}\to1\)。几何精度可以任意依赖 \(L\)。

为核对球面一范数，\(T_L^{\rm Ch}(t)=\cos(L\arccos t)\) 在 \([-1,1]\) 上模不超过一，最高系数为 \(2^{L-1}\)，而 \(\mathsf P_L\) 的最高系数为 \(2^{-L}\binom{2L}{L}\)。用低阶正交性，
\[
 \|Y\|_1\ge\int_{S^2} Y(\omega)T_L^{\rm Ch}(d\cdot\omega)\,d\omega
     =\sqrt{\frac{4\pi}{2L+1}}\frac{2^{2L-1}}{\binom{2L}L}
        \longrightarrow\frac{\pi}{\sqrt2}.
\]
基准球的 \(r|U_{\rm base}^s|\) 在 \(r\ge A\) 一致有界。又 \(r|h_L(r)|\ge1\) 来自模平方多项式常数项。用 (7)–(8)、上一式和 \(Y(d)=\sqrt{(2L+1)/(4\pi)}\) 得 (1) 前两式。对每个已选的实际障碍物令 \(r\to\infty\)，即得远幅两式。固定球上
\[
       \|u_L\|_{L^1(S_b)}
                 \ge c b\sqrt L -4\pi b^2 .
\]
若需要给定特别大的球面读数，还可在下界中使用上节的双阶乘项。放大在轴向的逐点结论由 \(r|u_L^s(rd)|\ge cL\) 直接得到。

## 七　为什么有限低模与正负部不排除

这一族只需要一个固定二重核，管道数和细度却可随 \(L\) 变化。内核的变号模态在入口处分配符号，再沿不同细管搬到所需的出口。因此核内特征方向数有界没有给出输出角阶上界。71 使用精确同频共振，令 (3) 右侧为零，得到投影约束。这里保留 \(O(\varepsilon_m^2)\) 的谱差恰好在 (6) 中产生一个不消失的实项。

[640](contact-640.md) 与 [645](window-645.md) 的关键是首模非负，645 还要求间隙第二根在 \(k^2\) 上方有统一间隔。本构造由辅助球里的二重值 \(1\) 和其下的首根给出，缩放后差为 \(O(\varepsilon_m^2)\)，没有上述间隔。[642](scale-642.md) 的高频常数依赖固定模板，本文逐件改变几何。真实读数 (1) 反驳一般固定 \(A\) 的一致界，但不能由它推出整张外壁上都能得到 \(V=-p\)。本稿没有得出 \(A=\alpha\) 时的结论，也没有给出原题反例。


## 八　定位

[旧审计](../audit-20261212/xhigh.md) 已记录 3c95b1d8f47d6793 的光学远幅闭包，不重复主张远幅稠密性。此处在任意指定 \(A>\alpha\) 的球内，沿同一固定方向以一次标量失谐选择一个角阶，控制**整个** \(r\ge A\) 上的两个下界。与 [853](trace-853.md)、[854](sign-854.md) 合并，严格阈值两侧行为相反，等号仍悬而未决。原稿由独立 AI 推导，主线复核了 71 的几何输入、(3)–(5) 的符号、球谐归一化、Chebyshev 常数和远区极限的次序。
