# 第 1432 轮　严格凸大曲壳中入射方向的分离与室内守恒流

[大曲壳主稿](slab-1432.md) · [逐方向共振集的定量法](spread-1432.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

## 一　不限制单个方向共振集的大小

沿用[主稿](slab-1432.md)第一节的全部几何、同测和归一化约定，特别是固定正连续厚度 \(L\)，\(l\le L\le M\)，波数一，两条带内允许任意实际壁形，\(R\to\infty,\ \epsilon\to0\)。令
\[
 \mathcal R_\omega=\{y\in\Sigma:-L(y)\omega\cdot n(y)\in\pi\mathbb N_+\}.
\]

**定理。** 若参考凸体 K 严格凸，即其边界不含非退化线段，则所有非零同测入射 \(g=\delta_d+\nu\) 满足
\[
        \frac{E}{B}=\frac{(\|\nu\|_{\rm TV}-1)_+}
                            {R^{-1}\|w\|_{L^2(W)}}\longrightarrow+\infty .
                                                               \tag{C1}
\]
这里 w 是内件总场在夹层 W 的限制，向两侧补零。方向 d 和有限复测度 \(\nu\) 均可随 R 变。无需一致正曲率。更一般地，下列两个条件合用就够。

1. \(\Sigma\) 无非空平面开片。
2. 对不同单位方向 \(\omega,\eta\)，\(\mathcal R_\omega\cap\mathcal R_\eta\) 无内点。此条也可换为 \(L\in BV(\Sigma)\)，此时仍保留 L 连续，允许不同方向在同一开片共振。

严格凸时第二条中的无内点条件自动成立。否则在某小连通开片上两共振整数分别固定为 \(j,k\)，于是 \(\omega/j-\eta/k\) 为恒定非零切向量。它在该片内的短积分曲线是直线段。相同论证允许任意不存在恒定非零切向量开片的光滑凸参考面。单个 \(\mathcal R_\omega\) 可以含大开片，例如在朝向入射的一个非掠开片上安排 \(L=\pi/(-\omega\cdot n)\)，再将 L 正连续地延至全表面。

以下反设存在 \(E/B\) 有界的序列。由主稿第四节 \(A\le CS,\ S\le CE\)，可用
\[
 u_R=w/B,\qquad
 \|u_R\|_\infty+S/B\le C,\qquad
 \int_{\mathbb R^3}|u_R|^2=\int_{\mathbb R^3}|\nabla u_R|^2=R^2. \tag{C2}
\]
最后等式来自两壁零迹和 \((\Delta+1)w=0\) 于 W。每个壁光滑即可，不要求沿序列一致光滑。

## 二　入射测度按 \(1/R\) 角尺度分解

先证明对每个光滑函数 \(b(y,\omega)\) 有共同的子列和分解
\[
 \begin{split}
 F_R(b)(y)&=\frac1B\int e^{iRy\cdot\omega}b(y,\omega)\,dg(\omega)\\
   &=\sum_{i}e^{iRy\cdot\theta_{i,R}}\,f_i(y)b(y,\theta_i)
                                  +o_{L^2(\Sigma)}(1),             \tag{C3}\\
 \theta_{i,R}&\to\theta_i\in S^2,\qquad
 R|\theta_{i,R}-\theta_{h,R}|\to\infty\quad (i\ne h),\qquad
 f_i\in C(\Sigma),\quad\sum_i\|f_i\|_\infty<\infty .
 \end{split}
\]
指标至多可数，允许不同指标有相同的极限方向。所有中心均取在单位球面。若采取无限次子列，个别中心在有限个初始项上的值任意补齐。沿该列还成立
\[
 \lim_R\|F_R(b)\|_2^2=\sum_i\int_\Sigma |f_i(y)b(y,\theta_i)|^2\,dS_y .
                                                                  \tag{C4}
\]

**远离对角的衰减。** 任意连续振幅的紧族 \(\mathcal F\subset C(\Sigma)\) 满足
\[
 \sup_{c\in\mathcal F,\ |p|>T}\left|\int_\Sigma c(y)e^{iy\cdot p}\,dS_y\right|
                     \longrightarrow0\quad(T\to\infty).             \tag{C5}
\]
用反证抽出 \(p/|p|\to e\) 及振幅一致收敛的子列。静点集 \(n(y)=\pm e\) 分别落在两个支撑平面中的接触面。每个接触面凸，若含三个不共线点就含一个平面三角形，违背第一条。故二者均为面积零集。删去其任意小面积邻域，在余处相位的切向梯度除以 \(|p|\) 有统一正下界。用光滑截断及光滑逼近振幅后一次分部即证。由此对固定 b，核
\[
 \mathcal K_R(\omega,\eta)=\int_\Sigma b(y,\omega)\overline{b(y,\eta)}
                             e^{iRy\cdot(\omega-\eta)}\,dS_y
\]
在 \(R|\omega-\eta|>T\) 上绝对值一致不超过 \(\gamma_b(T)\to0\)。

**指定原子附近。** 用主稿第三节的 \(\alpha=R(\omega-d),\,N=\{|\alpha|\le1\}\) 及 \(a_0,b_0,D,S\)。取 \(\theta_{0,R}=d\to\theta_0\)。指定原子和 \(\nu|_N\) 在解调后的共同振幅为
\[
 p_R(y)=\frac{1}{B}
 \left(a_0+i y\cdot b_0+
       \int_N(e^{iy\cdot\alpha}-1-i y\cdot\alpha)\,d\nu\right).
\]
由 (C2)，此族在固定有界 y 集上一致有界且一阶导数一致有界，故在 \(\Sigma\) 上可取一致极限 p。把该部分的乘子 \(b(y,\omega)\) 换为 \(b(y,d)\)，误差一致为 \(O_b(S/(RB))\)。确实，对沿弦延拓的 b 展开一阶，线性项用
\[
 \left|\int_N\alpha e^{iy\cdot\alpha}\,d\nu\right|\le |b_0|+C D,
\]
余项用 \(D/R^2\)。这与主稿 (6) 中的二阶抵消相同。随后可把 \(b(y,d)\) 换为 \(b(y,\theta_0)\)。这里没有假定 \(\|\nu|_N\|_{\rm TV}/B\) 有界。

**其余部分的紧集抽取。** 记 \(\sigma_R=\nu|_{S^2\setminus N}/B\)，由 (C2) 有 \(\|\sigma_R\|_{\rm TV}\le C\)。对任意已有中心 \(\vartheta_R\to\vartheta\)，将 \(\sigma_R,|\sigma_R|\) 同时由 \(\omega\mapsto R(\omega-\vartheta_R)\) 推到 \(\mathbb R^3\)，抽子列在紧支连续测试下趋向 \(\rho,\rho^+\)。有 \(|\rho|\le\rho^+\)。可取 \(T_R\to\infty,\ T_R/R\to0\)，使截在 \(|q|\le T_R\) 的两个推前分别紧且弱收敛到这两个极限，正测度总量趋近 \(\rho^+(\mathbb R^3)\)。具体用递增到无穷且边界为 \(\rho^+\) 零集的球，依次等到每个固定球内质量误差小于其序号的倒数，再逐步放大截取半径。正测度的紧性控制复测度的尾部。

把这一块从 \(\sigma_R\) 删除。它对 (C3) 的贡献是
\[
  e^{iRy\cdot\vartheta_R} b(y,\vartheta)
                \int_{\mathbb R^3}e^{iy\cdot q}\,d\rho(q)+o_{C(\Sigma)}(1).
\]
这是紧性和有界 q 上测试函数族紧性的直接结果。先在 \(\theta_{0,R}\) 作此操作，将所得振幅与 p 相加为 \(f_0\)。

对每一步剩余测度 \(\sigma_R'\)，令
\[
 \mathcal M=\lim_{T\to\infty}\limsup_R
             \sup_{\vartheta\in S^2}|\sigma_R'|(B(\vartheta,T/R)).
\]
若 \(\mathcal M>0\)，可固定充分大的有限 T，取子列和中心，使该球内质量至少为 \(\mathcal M/2\)。照上段抽取，因闭球在推前空间中紧，极限正测度质量至少为 \(\mathcal M/2\)。新中心与任何旧中心在 R 倍尺度的距离均趋于无穷，因为每次旧中心的截取半径在该尺度趋于无穷。每个固定有限步数下，各块在原球面互不相交，故全部极限正质量之和不超过 C。这既给出振幅上确界之和有限，也给出无限抽取时每一步的 \(\mathcal M\to0\)。若某步 \(\mathcal M=0\) 则停止。无限步取嵌套子列的对角列，每个有限阶段之后的上极限界仍有效。

对任一固定阶段的剩余测度，展开平方，用 \(\mathcal K_R\) 的远近划分，得到
\[
 \limsup_R\left\|\int e^{iRy\cdot\omega}b(y,\omega)\,d\sigma'_R(\omega)
              \right\|_2^2\le C_b\mathcal M+C^2\gamma_b(T).
\]
先令 T 趋无穷，再令已抽取块数增大，余项消失。极限振幅级数尾在一致范数下也消失，故得 (C3)。子列的选择仅涉及测度。对任意两项交叉积分应用 (C5)，再用级数绝对一致收敛，即得 (C4)。

## 三　从压力恢复各个入射方向的室场

在 \(\Sigma\) 的局部正交标架中，取 \(a\in C_c^\infty(\{|\xi|<1\})\)，令
\[
 b(y,\omega)=\psi(y)\mathbf1_{\omega\cdot n(y)<0}\,a(\omega_T(y)),
\]
其中 \(\psi\) 光滑紧支于标架片内。由于 a 的支集避开掠射，b 光滑延零到整个乘积空间。此时 \(F_R(b)=\psi G_a/B\)。按主稿 (2)–(5)、(7)–(8)，取 \(m=B\)，(C2) 使所有中心均满足主稿 (4)。在任意中心收敛列上可再抽取一个平板极限 v，且
\[
 \frac{G_a(y)}{B}\longrightarrow
   \int_{\mathbb R^2}K_a(x,0)\partial_z v(x,0)\,dx,\qquad
 K_a(x,0)=\int\frac{i a(\xi)}{2\sqrt{1-|\xi|^2}}
                  e^{-ix\cdot\xi}\frac{d\xi}{(2\pi)^2}.              \tag{C6}
\]
这里的 z 属于单个切平面坐标。

若 \(\theta_i\cdot n(y_0)<0\) 而 \(y_0\notin\mathcal R_{\theta_i}\)，由 L 连续可将 \(\psi,a\) 选成分别在 \(y_0,(\theta_i)_T(y_0)\) 附近恒一，且 a 的支集与主稿 (5) 的 \(\mathcal Z(L(y))\) 对 \(\operatorname{supp}\psi\) 内所有 y 不交。只涉及有限多个 j，含共振圆缩成原点的情形。于是 \(F_R(b)\) 一致趋零，否则违例中心的子列违反 (C6)。由 (C4) 及连续性有 \(f_i(y_0)=0\)。故定义
\[
 h_i(y)=\mathbf1_{\theta_i\cdot n(y)<0} f_i(y),\quad
 \kappa_i(y)=-\theta_i\cdot n(y),\quad
 V_i(y)=\theta_i-(\theta_i\cdot n(y))n(y).
\]
每个 \(h_i\) 连续，因其非零须在 \(\mathcal R_{\theta_i}\)，特别有 \(\kappa_i\ge\pi/M\)，临掠一带恒为零。以下暂允许多个不同方向在同一点起作用，且对极限相同的多个中心也保留各自振荡相位。

为恢复**室场和导数**，在有限个标架片内取光滑 \(\psi\)，使它们等于一的开集覆盖 \(\Sigma\)。每片取乘子 a 的可数稠密族，按紧支子盘穷竭并用各阶导数拓扑。由 (C3) 再取一个子列，使对几乎每个固定 y，全体这些测试的误差逐点趋零。固定这样的 y。从任意后续子列可再取子列，使所有 \(e^{iRy\cdot\theta_{i,R}}\to\zeta_i\) 且得到同一子列的平板极限 v。由 (C6) 得
\[
 \int K_a(x,0)\partial_zv(x,0)\,dx
       =\sum_{i:h_i(y)\ne0}\zeta_i h_i(y)a((\theta_i)_T(y))        \tag{C7}
\]
对全部测试成立，两边均为连续分布。令 \(\xi_i=(\theta_i)_T(y)\)。由主稿 (5) 支集严格在单位盘内，(C7) 完全确定法导
\[
 \partial_z v(x,0)=-2i\sum_i\kappa_i(y)\zeta_i h_i(y)e^{ix\cdot\xi_i}.
\]
这里排除了支在原点的导数分布等附加项。结合上端零迹和 Cauchy 唯一性，得到
\[
         v(x,z)=-2i\sum_i e^{ix\cdot\xi_i}\sin(\kappa_i(y) z)\zeta_i h_i(y).
\]
此式的符号由 (C6) 的 \(i/(2\kappa)\) 给定。因为 \(\sum_i\|h_i\|_\infty<\infty\) 且所有频率有界，任意固定阶导数级数一致绝对收敛，右端确为平板中的齐次解。

令 \(\Pi_y\) 为向 \(T_y\Sigma\) 的正交投影，\(X_R=Ry+z n(y)\)，其中 \(-L(y)<z<0\)。对几乎每个上述 y 和每个此范围内的 z，有
\[
 \begin{split}
 u_R(X_R)&=\sum_i P_{i,R}(y,z)+o(1),\\
 \Pi_y\nabla u_R(X_R)&=\sum_i i V_i(y)P_{i,R}(y,z)+o(1),\\
 P_{i,R}(y,z)&=-2i\,e^{iRy\cdot\theta_{i,R}}h_i(y)\sin(\kappa_i(y)z).
 \end{split}                                                       \tag{C8}
\]
确实，固定点周围小球最终位于 W 内，由局部强二范数收敛及齐次内估计有本征方程解的 \(C^1\) 内收敛。若 (C8) 失败，可从违例列再次取相位和平板极限，级数尾由 \(\sum_i\|h_i\|_\infty<\infty\) 控制，与刚才的显式解矛盾。这一步未沿 y 微分振幅或 (C3) 的误差。

## 四　无源流的极限

对每个不同的极限方向 \(\theta\)，定义
\[
 m_\theta(y)=2L(y)\sum_{i:\theta_i=\theta}|h_i(y)|^2,\qquad
 V_\theta=\nabla_\Sigma(y\cdot\theta),\qquad
 J=\sum_\theta m_\theta V_\theta .
\]
这些密度连续非负，级数一致绝对收敛。我们证明
\[
              \int_\Sigma\sum_\theta m_\theta\,dS=1,\qquad
                           \operatorname{div}_\Sigma J=0 .          \tag{C9}
\]

记 \(j_R=\operatorname{Im}(\overline{u_R}\nabla u_R)\)。由 W 内齐次实系数方程和两壁零迹，\(\operatorname{div}j_R=0\) 在全空间分布成立。也可直接在 W 的弱式中测试实光滑函数乘 \(\overline{u_R}\)，取虚部。取 \(\varphi\in C^\infty(\Sigma;\mathbb R)\)，在管内沿法线延为 \(\varphi(y)\)，在管边截断且截断层避开 W。在 W 中该测试的空间梯度为
\[
             R^{-1}\nabla_\Sigma\varphi(y)+O_\varphi(R^{-2}),
\]
且切于 \(T_y\Sigma\)。由 (C2) 有 \(\int |j_R|\le R^2\)。将散度测试等式乘 R 再除 \(R^2\)，得
\[
 R^{-2}\int j_R(X)\cdot\nabla_\Sigma\varphi(y)\,dX=o(1).           \tag{C10}
\]
管体积元是 \(R^2(1+O(R^{-1}))dS_y\,dz\)。对固定 \(0<\delta<l/3\)，在 \(-L(y)+\delta\le z\le-\delta\) 上 (C8) 两行的左侧一致有界。理由是 L 一致连续，固定物理小球内脚点移动 \(O(1/R)\)，故这些点最终拥有半径仅依赖 \(\delta\) 的室内球，再用 (C2) 和内估计。于是可用有界收敛把 (C8) 代入归一化质量与 (C10) 的积分。所删两端薄层含两条实际误差带，归一化体积为 \(O(\delta+\epsilon)\)，由 (C2) 知质量贡献为 \(O(\delta+\epsilon)\)，流贡献由 Cauchy 不等式为 \(O(\sqrt{\delta+\epsilon})\)。级数表达式也一致有界，故先令 R 趋无穷再令 \(\delta\downarrow0\) 允许在整个理想层上积分。

展开有限部分的乘积。不同指标交叉项先对 z 积分，所得振幅连续，应用 (C5) 和 (C3) 中的尺度分离，积分趋零。即便 \(\theta_i=\theta_j\) 也如此。级数尾由绝对一致收敛控制。每个对角项只在共振处有贡献，在那里
\[
       \int_{-L(y)}^0 4\sin^2(\kappa_i(y)z)\,dz=2L(y).
\]
质量对角项即 \(2L|h_i|^2\)，流对角项即其乘以 \(V_i\)。由 (C2)、(C10) 得 (C9)。

## 五　不同方向的正集不交

记 \(U_\theta=\{m_\theta>0\}\)，它是 \(\mathcal R_\theta\) 内的开集。若不同方向共振集的交无内点，则不同 \(U_\theta\) 显然不交。

现考虑只要求 \(L\in C(\Sigma)\cap BV(\Sigma)\) 的替代条件，BV 表示分布切向梯度为有限向量测度。用 L 本身测试 (C9) 得
\[
                         \int_\Sigma J\cdot dD_\Sigma L=0.          \tag{C11}
\]
为说明此步，取有限光滑分片，将每片截断后的 L 在坐标中卷积光滑化再相加。光滑近似在 \(L^1\) 收敛，其梯度的 \(L^1\) 范数由 L 的 BV 范数乘固定常数控制，因每片卷积前的导数为有限测度且切向度量系数有界。故梯度测度分布收敛并有一致总变差界，能配对连续向量场 J。对光滑近似应用 (C9) 并取极限即得 (C11)。

在 \(U_\theta\) 上，共振整数 j 局部恒定，故
\[
             L=\frac{-j\pi}{\theta\cdot n},\qquad
 V_\theta\cdot\nabla_\Sigma L
    =\frac{j\pi}{(\theta\cdot n)^2}
               \langle V_\theta,(D_\Sigma n)V_\theta\rangle\ge0 .
\]
这里 \(D_\Sigma n\) 是光滑外法向的切向微分，凸性使它自伴半正定。L 在各 \(U_\theta\) 上光滑，在其并集外 J 恒零。因此 (C11) 是非负项的积分和，奇异导数测度没有贡献。逐项连续性给出每个 \(U_\theta\) 内 \((D_\Sigma n)V_\theta=0\)，即 \(\nabla_\Sigma(\theta\cdot n)=0\)。

若不同方向的正集相交，在一个公共连通小开片上它们与 n 的内积均为负常数。两方向不能互为反足，因此线性独立。两个独立平面与单位球的共同交点至多有两个，故连续的 n 在该片上恒定，违反无平面开片条件。这样也得到不同正集不交。

## 六　连续正集上的输运矛盾

固定 \(\theta\)，记 \(m=m_\theta,\ V=V_\theta,\ U=\{m>0\}\)。在 U 上其他方向密度全零，因而 (C9) 给
\[
                          \operatorname{div}_\Sigma(mV)=0\quad\text{于 }U .
\]
不能直接对 U 的边界作分部。这里用光滑完整流 \(Y_t\)（由 V 生成）和面积 Jacobian \(D_t>0\)。只要从 y 到 \(Y_ty\) 的整段轨迹留在 U，
\[
                          m(Y_t y)D_t(y)=m(y).                      \tag{C12}
\]
证明时先在 y 的小邻域取任意光滑紧支测试 \(\phi\)，使支集的整段流像仍在 U 内。对 \(\int m(x)\phi(Y_{-s}x)\,dS_x\) 关于 s 微分，利用流不变向量场和局部散度等式，导数为零。换元给 (C12)，连续性使等式逐点成立。此论证也适用于 V 的零点。

若从 U 内出发在有限正时间或负时间首次到达边界，(C12) 及 \(D_t\) 在有限时间内的正上下界迫使终点 m 仍为正，矛盾。故 U 双向不变，补集也双向不变，在补集上 (C12) 两边全零。于是 (C12) 全局成立，全局 \(\operatorname{div}_\Sigma(mV)=0\)。测试 \(y\mapsto y\cdot\theta\)，得
\[
                           \int_\Sigma m |V|^2\,dS=0 .
\]
若 U 非空，则有非空开片上 \(V=0\)，该片落在平面内，违反第一条。故每个 \(m_\theta=0\)，与 (C9) 的总质量一矛盾，证毕。

本结论对单个方向的共振集没有零面积要求，但没有给出 (C1) 的发散速率。若存在平面开片，(C5) 和末步排除都可能失效。若不同方向在同一开片共振且 L 仅连续、无 BV 控制，(C11) 仍需另证。此处亦未处理任意固定几何。
