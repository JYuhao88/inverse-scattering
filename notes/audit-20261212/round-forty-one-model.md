# 第四十一轮　两类真实夹层对半正定检验的限制

[精确检验与符号](round-forty-one-cross.md) · [完整拼接](round-thirty-eight-assembly.md) · [短射线方法](round-forty-one-phase.md)

这里研究[一阶 SDP](../../experiments/danus/signed-runs/round41-cross/aa5b8f07c45e8026.md)的两个不同量词。两类实体的外壁都是单位球，内壁都是光滑实解析径向图，夹层连通。所有角积分取球面面积，出射远幅按 \(e^{ikr}/r\) 归一。

| 检验 | 保留的物理条件 | 实际发生的现象 |
|---|---|---|
| 先定任意有限接收集，再选几何与频率 | 真实双壁、完整夹层、\(M>0\)、两项能量和前向光学平衡都精确 | 离散成本在指定方向为零，全角最优成本趋于 1 |
| 两张壁分别取完整球面 | 两壁严格凸，实际存在同一个光滑 Herglotz 入射使两体同测。其密度积分为 1，总变差趋于 1，外壁两项能量和前向光学平衡精确 | 指定方向的两份归一成本同时趋于零，每一份始终严格为正 |

两项定理都取**完整夹层重数 \(m=1\)**。这一层允许最精确地检验抽样和统一裕量的风险。两族都没有任何真实单束平面波匹配。按微分稳定空间的记法，两族在构造的充分大波数下都有 \(r=0\)，并未进入 \(m=2,r=1\) 的核心悬案。第一族不影响固定候选后几乎任意 \(2m\) 个接收方向的定理。第二族不影响固定候选的严格正定二择。两族都在改变波数与几何。

## 1　共用记号与球面公式

设 \(O=B_1(0)\)，\(I\Subset O\)，夹层 \(Q=O\setminus\overline I\) 有实负的 Dirichlet 模态 \(w\)，本征值为 \(k^2\)。由基态的正性和简单性，完整本征空间就是 \(\mathbb Cw\)。把两个实体依次取为 \(I,O\)，第二个差室为空。记 \(q_I,q_O\) 为从夹层取的法导，法线均指向**实体外部**。延零后有
\[
 (-\Delta-k^2)W=-q_I\delta_{\partial I}+q_O\delta_{\partial O}.
\]
两壁分离，密度由此唯一确定，完整拼接空间恰好一维。用出射单层 \(S_D\) 写即
\[
                      W+S_I q_I=S_O q_O.                              \tag{1}
\]
这由两端差为全空间出射齐次解得到。任何平面波匹配都会迫使内体总场在外壁为零，从而在 \(Q\) 中等于 \(w\) 的复倍数。乘一个常数相位使它实值，再把虚部延拓到连通内体外域，沿入射轴看无穷远处的平面波加衰减项即矛盾。

令 \(G_D\) 把外域出射解的 Dirichlet 迹送到远幅，\(q=q_O\)。写
\[
\begin{aligned}
 B(\omega)&=-\frac1{4\pi}\int_{S^2} e^{-ik\omega\cdot y}q(y)\,dS_y,\\
 T_D&=\omega B-\frac{G_D(\nu_D q_D)}{ik},\\
 M_D&=\|B\|^2+\sum_j\|T_{D,j}\|^2,\qquad
 K_{D,j}=2\Re\langle B,T_{D,j}\rangle .
\end{aligned}                                                          \tag{2}
\]
由式 (1)，两壁的 \(B\) 一致。只用外壁时省略下标。\(m=1\) 时 SDP 的可行集为 \(X=1/M,\ |Y|\le X\)，故
\[
 L_{\min}=1-|K|/M,\qquad L(d)=1-d\cdot K/M
            =\frac{\sum_j\|T_j-d_j B\|^2}{M}.                          \tag{3}
\]
其中 \(d\in S^2\) 为预先给定的实方向。

下面列出球面算子所需的估计。\(q_\ell\) 表示第 \(\ell\) 阶球谐投影，\(j_\ell,h_\ell\) 分别为球 Bessel 与第一类球 Hankel 函数。由分离变量和球面平面波展开，
\[
 B[q]_\ell=-(-i)^\ell j_\ell(k)q_\ell,\qquad
 (G_O f)_\ell=g_\ell f_\ell,\qquad
 g_\ell=\frac{(-i)^{\ell+1}}{k h_\ell(k)}.
\]
对于 \(k\ge1\)，
\[
 \|B\|_{2\to2}\le C k^{-1/2},\qquad
 \|G_O\|_{2\to2}\le1,\qquad \|G_O\|_{2\to\infty}\le Ck .              \tag{4}
\]
第一式用 \(B^*B\) 的核 \(\operatorname{sinc}(k|x-y|)/(4\pi)\)，绝对行、列积分均为 \(O(k^{-1})\)。其余两式可直接核验。设 \(z=xh_\ell(x)\)，\(L=\ell(\ell+1)\)，则 \(z''+(1-L/x^2)z=0\)。把
\[
 z=(-i)^{\ell+1}e^{ix}\sum_{j=0}^{\ell} c_j x^{-j}
\]
代入，得 \(c_0=1\) 和 \(c_{j+1}=(j(j+1)-L)c_j/(2i(j+1))\)。所以 \(u=|z|^2\) 只含偶次逆幂。由 \(u'''+4(1-L/x^2)u'+4Lu/x^3=0\) 得
\[
 u=\sum_{s=0}^{\ell}a_s x^{-2s},\quad a_0=1,\qquad
 a_{s+1}=\frac{(2s+1)(L-s(s+1))}{2(s+1)}a_s.
\]
系数全正，故 \(|g_\ell|\le1\)。当 \(\ell\ge4k\) 时，前 \(\lfloor\ell/2\rfloor\) 步中每步 \(a_{s+1}/(a_s k^2)>2\)。尾部按几何级数衰减，配合第 \(\ell\) 阶标准正交球谐在一点的平方和 \((2\ell+1)/(4\pi)\)，得式 (4) 最后一项。

特别地，\(g_1=e^{-ik}/(1+i/k)\)。常密度给出
\[
 kB[1]=-\sin k,\qquad kT[1]=\omega(-\sin k+i g_1)
                         =\omega(i\cos k+O(k^{-1})).                   \tag{5}
\]

## 2　任意预定有限接收集的精确误判

[Danus 事实 8652bf56135d8c11](../../experiments/danus/signed-runs/round41-model/8652bf56135d8c11.md) · [核验 f05ee0b819fb054f](../../experiments/danus/signed-runs/round41-model/verification.json) · [重试回执](../../experiments/danus/signed-runs/round41-model/receipt.json) · [首次 HTTP 500 存证](../../experiments/danus/signed-runs/round41-model/gateway-error/receipt.json)

第一次审稿给出 correct 后网关返回 HTTP 500，未生成事实编号。上列事实来自重试。本文两项定理均为 Danus 独立文本核验，未经 Lean 内核验证。

给定非空有限集 \(F\subset S^2\) 与 \(d\in S^2\)。不妨增补 \(d\) 和所有反足点得到 \(A\)。对每个充分大的整数 \(n\)，存在
\(k\in J_n=[n\pi+\pi/6,n\pi+\pi/3]\) 和第 1 节的真实夹层，使
\[
\begin{gathered}
 \|q-1\|_\infty=O(k^{-1}),\qquad
 |B(\omega)|=\rho/k,\qquad T(\omega)=d B(\omega)\quad(\omega\in A),\\
 \|B\|_{L^2(S^2)}^2=\sum_j\|T_j\|_{L^2(S^2)}^2=4\pi\rho^2/k^2,\qquad
 k\|B\|_{L^2(S^2)}^2=4\pi\Im B(d),\qquad \tfrac13\le\rho\le\tfrac9{10}.
\end{gathered}                                                         \tag{6}
\]
内壁半径一致为 \(1-\pi/k+O(k^{-2})\)。等式中的 \(B\) 是实际模态的负单层远幅。这里没有声称它来自平面波散射。能量与前向光学公式由构造精确满足。

### 2.1　用短出射射线控制有限点

沿用[短射线截断方法](../../experiments/danus/signed-runs/round41-phase/55b4ac26c9341611.md)。固定 \(a\in A\)，把光滑函数 \(b\) 支撑在避开 \(a\cdot y=0\) 的小片上，令
\[
 R(y)=\begin{cases}
 a,&a\cdot y>0,\\
 a-2(a\cdot y)y,&a\cdot y<0.
 \end{cases}
\]
在负半球另要求反射方向 \(R(y)\) 避开 \(A\)，只排除了有限点。对每个 \(\omega\in A\) 有
\[
 \frac{G_O(b e^{ik a\cdot y})(\omega)}{k}
    =-\frac{i}{2\pi}\mathbf1_{\omega=a}
            \int_{a\cdot y>0}(a\cdot y)b(y)\,dS_y+O(k^{-1}).            \tag{7}
\]
验证时取 \(x=y+tR(y)\)，\(t\ge0\) 很小。由 \(y\cdot R>0\) 它是正则坐标。相位 \(\phi(x)=a\cdot y+t\) 满足 \(\nabla\phi=R(y)\)，因为沿 \(t\) 和沿两个切向的微分均吻合。取紧支测试函数
\[
 v=\chi(t)e^{ik\phi}(b_0+k^{-1}b_1),\qquad
 (2\nabla\phi\cdot\nabla+\Delta\phi)b_j=i\Delta b_{j-1}.
\]
这里 \(\chi\) 在零附近为一，在坐标片末端前消失，\(b_{-1}=0,\ b_0|_{t=0}=b,\ b_1|_{t=0}=0\)。输运方程沿 \(t\) 为常微分方程，振幅支撑在同一小片上方。于是 \(f=(\Delta+k^2)v\) 等于紧支的 \(O(k^{-1})\) 项加
\[
                   e^{ik\phi}(2ik\chi'(t)b_0+O(1)),
\]
后一项支撑离开壁面，去掉指数后余项各固定阶导数有界。

把 \(f\) 向球内补零，\(\Phi=e^{ik|x|}/(4\pi|x|)\)，则 \(v+\Phi*f\) 在外域齐次、出射。卷积项在球面上的迹 \(E\) 为 \(O(k^{-1})\)。残项直接用核的局部可积性。截断项的相位 \(\phi(x)+|x-y'|\) 对所有球面点 \(y'\) 都无驻点，否则 \(y'\) 在出射射线正向的更远处，违反 \(y\cdot R>0\)。在紧支上一致反复分部即可。故
\[
 G_O(b e^{ik a\cdot y})(\omega)
    =(4\pi)^{-1}\int e^{-ik\omega\cdot x} f(x)\,dx-G_O(E)(\omega).
\]
末项由式 (4) 为 \(O(1)\)。积分中的截断项只有在正半球且 \(\omega=a\) 时出现驻相，此时 \(\phi=a\cdot x,\ b_0=b(y),\ dx=(a\cdot y)dS_y\,dt\)，利用 \(\int\chi'=-1\) 即得式 (7)。

### 2.2　实密度的有限插值

每对反足点取一个代表 \(a\)，让 \(d\) 也在其中。在 \(a\) 的正半球选四个实光滑小片函数，使
\[
       \left(\int(a\cdot y)y b(y)\,dS_y,\ \int b\,dS\right)
\]
为四个实线性无关的列。在负半球选三个，使 \(\int |a\cdot y| y b\,dS\) 为三个实线性无关的列。可先选点评价再用归一化小片逼近。这利用了常数与 \((a\cdot y)y_j\) 在任意开片上线性无关，延拓到赤道后先消去常数即可。要求每片对 \(\pm a\) 都满足式 (7) 的避让条件，也避开任何平行于非零向量 \(\pm a-\omega\) 的球面点，仍只多排除有限点。

所有小片记为 \(b_h\)，所属代表记为 \(a_h\)。用复系数 \(c_h\) 写实密度
\[
       q=1+k^{-1}\sum_h
        \big(c_h b_h e^{ik a_h\cdot y}
                           +\overline{c_h b_h e^{ik a_h\cdot y}}\big).
\]
对每个代表同时控制七个复数 \(G_O(yq)(a),G_O(yq)(-a),kB(a)\)。增量作为实线性映射按算子范数趋于分块可逆映射。具体地，记 \(P_a,N_a\) 为这一组的正负小片指标。前三个数的增量趋于
\(-\frac i{2\pi}\sum_{h\in P_a}c_h\int |a\cdot y|y b_h\,dS\)，接下来的三个趋于
\(-\frac i{2\pi}\sum_{h\in N_a}\bar c_h\int |a\cdot y|y b_h\,dS\)，末个趋于
\(-\frac1{4\pi}\sum_{h\in P_a\cup N_a} c_h\int b_h\,dS\)。
第一、二项来自式 (7)，末项所有其他相位在球面上非驻。先解负侧三个系数，再解正侧四个系数即可。

为得到向内延拓的真实夹层，**必须在精确解线性系统之前**先把小片乘指数换为有限次球面多项式。对整个 \(J_n\) 固定 \(N=\lceil(n+1)\pi\rceil\)，用小片函数的 \(N\) 阶球谐截断乘指数的 \(10N\) 阶 Taylor 截断，配对项仍取共轭。前者用球面 Laplace 反复分部以及式 (4) 中的球谐平方和，后者用实轴余项 \(k^{10N+1}/(10N+1)!\)，均有超任意幂的一致精度。所得球面次数至多 \(11N\)。由式 (4)，输出极限不变，逆矩阵一致有界，且在 \(J_n\) 内连续依赖 \(k\)。

现在指定
\[
 kB(d)=\rho\sqrt{1-\rho^2}+i\rho^2,\qquad kB(a)=\rho\quad(a\ne d\text{ 的代表}),
 \qquad G_O(yq)(\omega)=ik(\omega-d)B(\omega).
\]
反足处 \(B(-a)=\overline{B(a)}\) 由实密度自动给出。目标输出及常密度输出一致有界。精确解得的 \(c_h\) 连续依赖 \(k,\rho\)，且它们与 \(\rho\) 导数均有界。换成上述截断后得到
\[
             \|q-1\|_\infty+\|\partial_\rho q\|_\infty=O(k^{-1}).
\]

### 2.3　两项全角能量与真实内壁

由式 (4) 得
\[
    k\|B[q]-B[1]\|_2+k\|T[q]-T[1]\|_2=O(k^{-1/2}),
\]
对 \(\rho\) 微分后仍成立。由式 (5)，
\[
 E_B=\frac{k^2\|B\|_2^2}{4\pi}=\sin^2 k+O(k^{-1/2}),\qquad
 E_T=\frac{k^2\|T\|_2^2}{4\pi}=\cos^2 k+O(k^{-1/2}).
\]
误差的 \(\rho\) 导数也有同阶界。\(J_n\) 上 \(1/4\le\sin^2 k\le3/4\)。固定 \(k\) 时 \(E_B-\rho^2\) 严格递减且在两端异号，唯一根 \(\rho(k)\) 连续。沿这条曲线，\(E_T-E_B\) 在 \(J_n\) 两端异号，故能使两项同时等于 \(\rho^2\)。由 \(B(d)\) 的选法，前向光学平衡随之成立。

从 \(r=1\) 的 \(w=0,\ \partial_r w=q\) 在有限球谐空间中向内解 Helmholtz。令 \(t=k(1-r),\ u(t,y)=-kr w(r,y)\)，则
\[
 u_{tt}+u+(kr)^{-2}\Delta_{S^2}u=0,\qquad u(0)=0,\qquad u_t(0)=q .       \tag{8}
\]
在 \(0\le t\le4\) 上，最后一个算子对该有限维空间的一致范数有与 \(k\) 无关的界。事实上，任一点的球面 Laplace 是两条正交大圆二阶导数之和。次数 \(L\) 的大圆三角多项式在虚高 \(s\) 处的模至多为实轴范数乘 \(e^{L|s|}\)，用 Laurent 多项式乘 \(z^L\) 以及反序式的最大值原理即可。用半径 \(1/L\) 的 Cauchy 界估二阶导数为 \(O(L^2)\)，而 \(L\le11N=O(k)\)。对式 (8) 的一阶系统用 Gronwall，与初始速度 1 的解比较得
\[
              u=\sin t+O(k^{-1}),\qquad u_t=\cos t+O(k^{-1})
\]
一致成立。在零附近和 \(\pi\) 附近用导数符号，在中间用正性，第一个正根就是单根实解析图 \(\tau(y)=\pi+O(k^{-1})\)。取内壁半径 \(1-\tau(y)/k\)。夹层内 \(w<0\)，第 1 节的所有条件都满足。

对 \(F\) 上总质量 \(4\pi\) 的任何正权重，式 (6) 给出和全角完全相同的 \(M=8\pi\rho^2/k^2\)，但有限点 \(K=Md\)。全角的 \(K/M=O(k^{-1/2})\)，因为常密度的 \(B[1]\) 与 \(T_j[1]\) 正交，扰动误差已在上面控制。式 (3) 给出两种相反的判定。这里坏接收集是预先给定的，实际壁和频率随后选取。若固定几何后重新选取能分离各列的接收集，就不会遇到这个问题。

## 3　双壁全角成本同时逼零

[Danus 事实 529b3d3b34d088d7](../../experiments/danus/signed-runs/round41-cap/529b3d3b34d088d7.md) · [核验 33aefadd1c34e19d](../../experiments/danus/signed-runs/round41-cap/verification.json) · [回执](../../experiments/danus/signed-runs/round41-cap/receipt.json)

给定任意 \(d\in S^2\)。下述构造同时满足
\[
 \frac{K_I}{M_I}\longrightarrow d,\qquad
 \frac{K_O}{M_O}\longrightarrow d,\qquad
 \|B\|_2^2=\sum_j\|T_{O,j}\|_2^2,\qquad k\|B\|_2^2=4\pi\Im B(d).        \tag{9}
\]
两份 \(M_D\) 均严格正。此时 \(B\) 还是两体对**同一份实际光滑 Herglotz 入射**的共同散射远幅。入射及其极限为
\[
 p_g(x)=\int_{S^2}e^{ik\omega\cdot x}g(\omega)\,dS_\omega,\qquad
 \int g\,dS=1,\qquad \|g\|_1\to1,\qquad g\,dS\rightharpoonup\delta_d .
\]

### 3.1　先固定球面多项式次数

取严格正的实球面多项式 \(q\)。在以下大波数计算中，先让它属于固定次数、系数紧且有统一正下界的一族。所有常数都允许依赖这族多项式。仍用式 (8)，此时 \((kr)^{-2}\Delta_{S^2}\) 在固定空间上是 \(O(k^{-2})\) 的小量。常数变易公式和方程给出
\[
 u=q\sin t+O(k^{-2}),\qquad
 \tau=\pi+O(k^{-2}),\qquad
 R=1-\tau/k=1-\pi/k+O(k^{-3}).
\]
这些界对每个固定光滑范数成立。根的导数界由隐式微分和 \(q\) 的正下界得到。大波数下内壁 \(R(y)y\) 与单位球在 \(C^2\) 上充分接近，所以严格凸。其外法线为 \(y+O(k^{-3})\)，并且
\[
                         q_I(R(y)y)=-q(y)+O(k^{-1}).
\]
这里在根上 \(\partial_r w=u_t/r\)，梯度垂直于壁面，因而是实体法导取负号。夹层模态 \(w<0\) 一如前节。

式 (1) 中 \(S_Oq\) 在球内可延为全空间解。用下标 0 代表还未缩放的量，令
\[
           (g_0)_\ell=\frac{i^{1-\ell}k h_\ell(k)}{4\pi}q_\ell .
\]
确实，内侧单层第 \(\ell\) 阶为 \(ik h_\ell(k)j_\ell(kr)q_\ell\)，外侧为 \(ik j_\ell(k)h_\ell(kr)q_\ell\)，由 Wronskian \(j_\ell h_\ell'-j_\ell' h_\ell=i/x^2\) 有正确的单位法导跳跃。第 \(\ell\) 阶平面波积分给 \(4\pi i^\ell j_\ell(kr)q_\ell\)，所以 \(p_{g_0}=S_Oq\) 在 \(O\) 内成立。用式 (1) 还得到 \(p_{g_0}=S_I q_I\) 在 \(I\) 内成立。故
\[
                      U_D=p_{g_0}-S_D q_D
\]
是各自的实际外域总场，法导就是所用的 \(q_D\)。二者的出射修正在 \(O\) 以外完全一致，内体总场在 \(Q\) 内等于 \(w\)。

上述整延拓也适用于第 2 节每个固定例子中的有限球谐密度。因为入射角密度光滑，整场沿实空间远处衰减，且由 \(B\ne0\) 非零。若一维拼接空间微分稳定，这个整场将满足三条标量常系数一阶方程，必为单指数，不能沿所有实射线衰减。这给出了两族 \(r=0\) 的直接检验。

### 3.2　两张物理壁的首项

对固定次数使用第 1 节的有限 Hankel 式，得
\[
\begin{aligned}
 kB_0(\omega)&=\tfrac i2\big(e^{ik}q(-\omega)-e^{-ik}q(\omega)\big)+O(k^{-1}),\\
 kT^0_O(\omega)&=\tfrac{i\omega}2\big(e^{ik}q(-\omega)+e^{-ik}q(\omega)\big)+O(k^{-1}),\\
 4\pi e^{-ik}g_0(\omega)&=q(-\omega)+O(k^{-1}),\qquad
 \int g_0\,dS=e^{ik}\int q\,dS/(4\pi).
\end{aligned}                                                          \tag{10}
\]
末个等号由零阶精确成立。固定 \(q\) 对 \(k\) 微分，前两式的误差仍为 \(O(k^{-1})\)。

为了把 \(T\) 的估计转到内壁，取 \(O\) 的 Dirichlet 数据 \(y_jq\)，把其出射解按有限球谐乘子 \(h_\ell(kr)/h_\ell(k)\) 向内延至 \(R(y)y\)。因 \(k(R-1)=-\pi+O(k^{-2})\)，内壁上的值为 \(-y_jq+O(k^{-1})\)，与 \(\nu_{I,j}q_I\) 差 \(O(k^{-1})\)，均按 \(C^1\) 计。这个误差在远幅 \(L^2\) 中仍是 \(O(k^{-1})\)，理由如下。

若 \(v\) 为内体外域出射解，\(h,j\) 为其壁值与实体法导，置 \(Z=x\cdot\nabla v+v-ik|x|v\)。直接求散度得
\[
 \operatorname{div}\left(2\Re(\bar Z\nabla v)
                   +x(k^2|v|^2-|\nabla v|^2)\right)
                 =|\nabla v-ik\widehat x v|^2 .
\]
在无穷远 \(Z=O(r^{-2})\)，\(\partial_r v=(ik-r^{-1})v+O(r^{-3})\)，空间切向梯度为 \(O(r^{-2})\)，故外球通量趋于零。取实体法向后，内壁上以下表达式的积分非正，
\[
 (x\cdot\nu)(|j|^2+k^2|h|^2-|\nabla_T h|^2)
          +2\Re\left(\overline{x\cdot\nabla_T h+h-ik|x|h}\,j\right).
\]
由 \(x\cdot\nu\ge1/2,\ |x|\le1\)，得 \(\|j\|_2\le C(k\|h\|_2+\|\nabla_T h\|_2)\)。Green 公式另给 \(k\|G_I h\|_2^2=\Im\int\bar h j\)。应用于上述差值，即得
\[
                        \|T^0_I-T^0_O\|_2=O(k^{-2}).                  \tag{11}
\]

记 \(Q_0=\int q,\ P=\int q^2,\ C=\int q(\omega)q(-\omega)>0\)。把式 (10) 的和、差项分别作平方与实混合积，由式 (11) 得
\[
\begin{aligned}
 k^2(\|B_0\|_2^2-\|T_O^0\|_2^2)&=-C\cos(2k)+O(k^{-1}),\\
 k^2M_D^0&=P+O(k^{-1}),\\
 k^2K_D^0&=-\int_{S^2}\omega q(\omega)^2\,dS+O(k^{-1}) .
\end{aligned}                                                          \tag{12}
\]
最后两式同时适用于内外壁。第一式的误差对 \(k\) 微分仍同阶。最后一式的负号来自
\(\omega(q(-\omega)^2-q(\omega)^2)/2\) 的积分。

### 3.3　两项精确等式与对角取列

取大整数 \(N\)，再取 \(0\le\alpha\le1\)。使用
\[
             x=\frac{1-d\cdot y}{2},\qquad
             q=x^N-\alpha x^{2N}+N^{-3}.
\]
固定 \(N\)，整族下界为 \(N^{-3}\)，因而 \(C\) 有严格正下界。取充分大的 \(n\)，式 (12) 第一行在 \(J_n\) 中严格递增，且左右端异号。唯一根 \(k(\alpha)\) 连续，沿此根有 \(\cos(2k)=O_N(k^{-1})\)。

取 \(\lambda=4\pi e^{-ik}/Q_0\)，同时缩放 \(w,q_D,B_0,T^0_D,g_0\)。这样 \(\int g=1\)，且不改变 \(K_D/M_D\)。沿根曲线，外壁两项能量已相等。由式 (10) 的前向值和式 (12) 得
\[
 \frac{Q_0^2}{8\pi^2}\left(4\pi k\Im B(d)-k^2\|B\|_2^2\right)
                     =Q_0 q(-d)-P+O_N(k^{-1}).
\]
由 \(\int x^j=4\pi/(j+1)\)，一致有
\[
 \frac N{4\pi}\big(Q_0 q(-d)-P\big)
  =(1-\alpha/2)(1-\alpha)
      -\big(1/2-2\alpha/3+\alpha^2/4\big)+o(1).
\]
在 \(\alpha=0,1\) 两端分别趋于 \(1/2,-1/12\)。所以先让 \(N\) 大，再让 \(n\) 充分大，可在根曲线上把前向光学公式也调到精确。

一致地，\(Q_0,P\) 均与 \(1/N\) 同阶，概率密度 \(q(-\omega)/Q_0\) 和 \(q(-\omega)^2/P\) 均向 \(d\) 集中。每个 \(N\) 选递增的 \(n\)，使式 (12) 的两个比值与 \(-\int\omega q^2/P\) 的误差、式 (10) 给出的 \(\|g-q(-\omega)/Q_0\|_1\) 以及内壁半径与 \(1-\pi/k\) 之差的 \(k^2\) 倍在所有 \(C^s,\ s\le N\) 的范数都小于 \(1/N\)。这证明了式 (9) 和所述弱收敛，总变差也趋于 1。

**尺度限制。** 每个实例的 \(k^2\) 都精确落在第一夹层特征值上。厚度约为半个波长，绝对厚度按 \(1/k\) 缩小。上面没有对多项式次数给出统一频率阈值，也没有稳定于失谐的小间隔结论。若用相似变换固定波数，外体半径会趋于无穷。密度弱收敛只控制固定连续测试函数，而壁上的 \(e^{ik\omega\cdot x}\) 随 \(k\) 改变，不能据此把这些同测入射直接换成给定平面波。

## 4　完整二重数的待证变化

本节仅记后续检验方向，未提交审稿，未计作结论。把第三节的标量数据换成
\(q_1=y_1 p(y_3),\ q_2=y_2 p(y_3)\)，其中 \(p\) 为严格正的实多项式，极轴 \(e_3\) 取靠近给定 \(d\)。球面 Laplace 作用在 \(y_j p(y_3)\) 上保留 \(y_j\) 因子和相同的剩余算子。对剩余因子用式 (8)，可在两个方位一阶模态上获得同一张近球内壁。这时夹层特征值不再是整个夹层的首特征值。

需要另证的关键是**整个**夹层恰为二重，尤其要排除方位零阶共振。考虑在 \(p=1\) 处向 \(1+s y_3^2\) 变动。\(y_j y_3^2\) 去掉一次球谐投影后等于 \(y_j(y_3^2-1/5)\)（\(j=1,2\)），预期内壁的一阶径向变化与 \(y_3^2-1/5\) 成比例，对方位零阶的旧模态 \(y_3\) 有非零配对。仍须核查这一分裂经过调频、接近目标集中剖面和其他谱支时能否保留。

即使二重计数成功，两列产生的整场也都在轴上消失，因而拼接空间若只有这两列，稳定核仍为零。两列的入射角密度都积分为零，不能直接继承第三节的质量一极限。此构想只能用来检验完整二重数下的裕量，离 \(r=1\) 的单波实现仍有额外缺口。
