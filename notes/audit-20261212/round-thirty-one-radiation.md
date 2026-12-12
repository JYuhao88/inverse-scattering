# 第三十一轮　实平面波的十二项辐射检验与有限阶代价

[第 30 轮双壁耗散差](round-thirty-slice.md) · [内体弦段集中](round-eight-nested.md) · [双实相的波束检验](round-thirty-beam.md)

**结果。** 实平面波匹配时，任意实相的全部常系数微分试验在两壁产生的辅助出射远场，可由任一壁的三个一阶和九个二阶试验控制。按实球面符号上确界归一，代价至多 \(Ck^2\)。若要求不随波数增长的比较常数，则 \(O(k)\) 阶已经足够。无需给壁源加任何预设上界，也无需知道照明方向来构造这十二项。

高频下至少一个单位实模态必须在两壁同时表现为全部阶数的辐射都指数小。若能从夹层几何证明每个单位实模态的十二项辐射有次指数下界，便可排除高频匹配。本节未证明每个几何都有这种下界。另给出真实单壁对照，说明常数因子下的阶数不能单凭单壁出射性对所有几何统一改为 \(o(k)\)。

[英文主定理](../../experiments/danus/signed-runs/round31-radiation/proposal.json) · [Danus 事实 f48a5fbdf1c77df3](../../experiments/danus/signed-runs/round31-radiation/f48a5fbdf1c77df3.md) · [独立 AI 核验 b9df0ccc69b1b221](../../experiments/danus/signed-runs/round31-radiation/verification.json)

## 1　检验量与物理量词

固定两个三维有界、连通、光滑声软体 \(I\Subset O\)，两者各自外域连通，夹层 \(\Omega=O\setminus\bar I\) 连通。一次实验取 \(k>0\)，实单位方向 \(d\)，入射 \(P_0=e^{ikd\cdot x}\)，零 Dirichlet 总场迹和 Sommerfeld 出射修正。假定两体的完整复远场在同一实验相等，记为 \(A\)，远场归一化为 \(e^{ikr}/r\)。内体总场 \(U=P_0+s\) 在外壁以外等于外体总场，所以在夹层中满足两壁零迹。

令 \(w=\alpha U+\bar\alpha\bar U\)，只看 \(w\) 在夹层内的限制。实、虚两相线性无关，否则沿 \(d\) 的远处振荡与实相恒零矛盾。若完整实重数 \(m=2\)，这就遍历全部实模态。任意重数时涉及两相的结论仅适用于此平面，但下文的高频最小值检验仍可对完整实特征空间使用。

取任意常系数微分多项式 \(P\)，记 \(p(\omega)=P(ik\omega)\)。对 \(D=I,O\)，令 \(T_D(P,w)\) 为外域辅助出射解的远场，该解在 \(\partial D\) 上的 Dirichlet 数据是夹层一侧 \(Pw\) 的值迹。只需使用两份原模态的法导、切向微分及 Helmholtz 递推来构造测试数据。记
\[
 \begin{split}
 R_{D,N}(w)&=\sup_{\substack{P\text{ 实系数},\ \deg P\le N\\
                                  \|p\|_{L^\infty(S^2)}\le1}}
                                  \|T_D(P,w)\|_2,\qquad
 R_{D,\infty}=\sup_N R_{D,N},\\
 G_D(w)^2&=\sum_{j=1}^3 \|T_D(\partial_j/k,w)\|_2^2+
       \sum_{j,l=1}^3 \|T_D(\partial_j\partial_l/k^2,w)\|_2^2,\\
 b&=\frac{\displaystyle\int_{S^2}(1-(d\cdot\omega)^2)|A(\omega)|^2\,dS}
                  {\|A\|_2^2}.
 \end{split}
\]
球面 \(L^2\) 范数使用面积元，总面积 \(4\pi\)。二阶求和对有序指标计数。不同次序产生同一算子时可复用同一解。辅助外域求解依赖候选几何，不是从单次测量直接读出的新数据。

对每次匹配，\(A\) 解析非零，故 \(b>0\)。任意选 \(D,D'\in\{I,O\}\)，可以分取两壁，有
\[
 \begin{aligned}
 \tfrac23 b |\alpha|\,\|A\|_2
   &\le G_D(w)\le\sqrt{12}\,R_{D,2}(w)
        \le\sqrt{12}\,R_{D,\infty}(w)\le 4\sqrt{12}\,|\alpha|\,\|A\|_2,\\
 R_{D,\infty}(w)&\le (6/b)\,G_{D'}(w).
 \end{aligned}                                                       \tag{1}
\]
固定几何后，所有 \(k\ge1\) 的匹配还有
\[
 \boxed{\quad R_{D,\infty}(w)\le C k^2 G_{D'}(w),\qquad
           R_{D,\infty}(w)\le8\sqrt2\,R_{D',\lceil Ck\rceil}(w).\quad} \tag{2}
\]
常数可依几何，不依 \(d\) 或那次选取的 \(w\)。特别是 \(m=2\) 时，(1) 同时约束整个二维实平面。若同一实模态在一壁的某个归一化试验响应超过另一壁十二项所给上界，该方向必不可能匹配。

## 2　二阶怎样防止两相抵消

以 \(F_D\) 表示 Herglotz 入射
\(\int_{S^2}e^{ik\omega\cdot x}h(\omega)\,dS_\omega\)
产生的散射远场算子，
\(L_D=1+ikF_D/(2\pi)\) 为等距算子。这是球面驻相给出的出、入振幅 \(2\pi h(\omega)/(ik),-2\pi h(-\omega)/(ik)\) 与总场虚通量守恒的直接结果。记 \(W(\omega)=\overline{A(-\omega)}\)。对允许复系数的辅助算子有
\[
 T_D(P,U)=(p-p(d))A,\qquad
 T_D(P,\bar U)=L_D[W(p-p(-d))].                                      \tag{3}
\]
前式用 \(PU-p(d)U\) 消去入射，后式先取 \(P\bar U-p(-d)\bar U\)，再减去密度
\(-ikW(p-p(-d))/(2\pi)\) 的物理总场。这会消去全部入射型球波且不改值迹。[上一轮第 6 节](round-thirty-slice.md)已有这两项的书面推导。由等距性和三角不等式立得 \(R_{D,\infty}\le 4|\alpha|\|A\|_2\)。

**实系数还原。** 对同一壁的两个实 Dirichlet 迹 \(f,g\)，对应出射远场的复 \(L^2\) 内积是实数。事实上，外部 Dirichlet 到 Neumann 算子 \(\Lambda\) 按双线性配对对称，所以
\[
 2ik\langle A_D[f],A_D[g]\rangle=
 \int_{\partial D}\big(f\Lambda g-\overline{\Lambda f}\,g\big)\,dS
 \in i\mathbb R .
\]
故对实模态 \(w\) 及两个实系数算子 \(P_1,P_2\)，混合 \(P=P_1+iP_2\) 所得模平方恰为两个实试验的模平方之和。并且
\[
 p_1(\omega)=\tfrac12(p(\omega)+\overline{p(-\omega)}),\qquad
 p_2(\omega)=\tfrac1{2i}(p(\omega)-\overline{p(-\omega)}),
\]
分别有 \(\|p_j\|_\infty\le\|p\|_\infty\)。

取 \(t=d\cdot\omega\)，同时用三个符号
\[
 p_j=(1+t)\omega_j,\qquad P_j=-i\partial_j/k-\partial_j\partial_d/k^2.
\]
把 \(U,\bar U\) 的三份出射远场分别排成向量 \(X,Y\)。由 (3) 和换元 \(\omega\mapsto-\omega\)，
\[
 \begin{split}
 \|X\|^2-\|Y\|^2
 &=\int_{S^2}\big(|(1+t)\omega-2d|^2-|(1-t)\omega|^2\big)|A|^2\,dS\\
 &=4 b \|A\|_2^2,\qquad \|X\|+\|Y\|\le6\|A\|_2 .
 \end{split}
\]
因而 \(\|\alpha X+\bar\alpha Y\|\ge \tfrac23 b|\alpha|\|A\|_2\)。上面的实系数还原把混合平方和拆成三项一阶与三项方向二阶。用 \(|d|=1\) 和 Cauchy 不等式，把每个 \(\partial_j\partial_d\) 的平方控制在所有 \(\partial_j\partial_l\) 的平方和内，得到 \(G_D\) 的下界。十二个实算子本身的球面符号模均不超过一，(1) 证毕。

## 3　从外壁上的模一到一致角带宽

下面证明所有 \(k\ge1\) 的匹配满足
\[
     e^{-Ck}\le\|A\|_2\le C,\qquad
     \|A\|_\infty\le Ck\|A\|_2,\qquad b\ge c/k^2.                      \tag{4}
\]
这是两套壁信息共同作用的地方。用[固定参考体的指数界 c60379cf6e6bc180](../../experiments/danus/signed-runs/round24-budget/c60379cf6e6bc180.md)证明第一步，内壁总场法导 \(q_I\) 满足 \(\|q_I\|_1\le e^{C_0 k}\)。允许一般光滑陷获体。

取固定球 \(B_{R_0}\) 包含 \(\bar O\)，固定 \(R>4eR_0\)。内体散射场 \(s\) 在远球壳 \(R<|x|<R+1\) 上的 \(L^2\) 范数至少 \(e^{-C_1 k}\)。为证明它，在外壁取固定点 \(x_0\)。由匹配，\(|s(x_0)|=|P_0(x_0)|=1\)。取从该点到远球壳中部的固定紧路径，完全位于内体的开外域。令 \(s(x)e^{kt}\) 作四维调和提升，沿 \(t=0\) 的路径选有限个等半径球，后球的二倍球包含前球，全部四倍球都与内体有正间距，末球投影落在所选球壳。提升函数在每个四倍球上的 \(L^2\) 范数至多 \(e^{C k}\)，由单层表示得到。首球范数由中心值和均值性有正下界。逐球用半径比 \(1,2,4\) 的调和三球不等式传播下界，再去掉有界高度的提升，得到所称的指数下界。这里没有将 \(s\) 穿过物理内壁延拓。

以 \(A_l\) 表示 \(l\) 阶球谐投影。由
\[
     A(\omega)=-\frac1{4\pi}\int_{\partial I}e^{-ik\omega\cdot y}q_I(y)\,dS_y
\]
减去次数小于 \(l\) 的 Taylor 项并用实变量余项，得
\(\|A_l\|_2\le C e^{C_0 k}(eR_0 k/l)^l\)（\(l\ge1\)）。
球壳上的出射径向展开，第 \(l\) 项为 \(e^{ikr}A_l/r\) 乘
\[
 \sum_{j=0}^{l}\frac{i^j(l+j)!}{j!(l-j)!(2kr)^j}.
\]
把展开代入径向常微分方程即可核对。因 \((l+j)!/l!\le(2l)^j\)，乘子模至多 \((1+l/(kr))^l\)。故当 \(l\ge Lk,\ L>4eR_0\)，合并后的球壳范数至多 \(C e^{C_0k}2^{-l}\)。取 \(L\) 充分大，整个尾和小于前述下界的一半。低阶乘子至多 \(e^{C_L k}\)，正交性遂给 \(\|A\|_2\ge e^{-C_2 k}\)。

再取更大的固定截断 \(L' k\)。加法公式给
\(\|A_l\|_\infty\le\sqrt{(2l+1)/(4\pi)}\|A_l\|_2\)，故可使上确界的尾和小于 \(e^{-C_2k}\)。整个低阶空间的点评价范数至多 \((1+L'k)/\sqrt{4\pi}\)，得到 \(\|A\|_\infty\le Ck\|A\|_2\)。用光学定理 \(k\|A\|_2^2=4\pi\Im A(d)\) 即得 \(\|A\|_2\le C\)。两个球帽 \(1-t^2\le\delta/k^2\) 的总面积至多 \(4\pi\delta/k^2\)。固定充分小的 \(\delta>0\)，它们之外至少剩下半数平方质量，因此 \(b\ge\delta/(2k^2)\)。

## 4　常数因子及十二项检验

由 (4) 与 (1) 已得 (2) 的第一式。为得第二式，用 Legendre 多项式 \(\mathsf P_l\) 组成峰值符号
\[
 p_N(\omega)=\frac{1}{(N+1)^2}
             \sum_{l=0}^{N}(2l+1)\mathsf P_l(d\cdot\omega).
\]
它可用复系数 \(N\) 阶算子实现。由加法公式
\[
 \|p_N\|_\infty=p_N(d)=1,\quad
 \|p_N\|_2=\sqrt{4\pi}/(N+1),\quad p_N(-d)=(-1)^N/(N+1).
\]
代入 (3) 得
\[
 \|T_D(P_N,w)+\alpha A\|_2\le
 \frac{|\alpha|}{N+1}\left(2\sqrt{4\pi}\|A\|_\infty+\|A\|_2\right).
\]
取 \(N=\lceil Ck\rceil\) 并放大固定 \(C\)，右端至多 \(|\alpha|\|A\|_2/2\)。再拆回两个实系数算子，至少有一个试验的响应不小于 \(|\alpha|\|A\|_2/(2\sqrt2)\)。与 (1) 的全阶上界比较得到第二式。

最后，[722bcdbb4b87de1e](../../experiments/danus/signed-runs/round8-nested/722bcdbb4b87de1e.md) 的单束情形给
\(\|U\|_{L^2(\Omega)}\ge e^{c_0k}\) 对充分高频匹配成立。在实、虚两相中取范数较大者并规范到一。所得 \(w\) 满足 \(|\alpha|\le e^{-c_0k}/\sqrt2\)。用 (1)、(4)，同一个 \(w\) 在两壁都满足
\[
                   R_{I,\infty}(w)+R_{O,\infty}(w)\le e^{-ck}.
\]
因此任意重数下均有必要条件
\[
  \boxed{\quad\min_{\substack{w\in\ker_{\mathbb R}(-\Delta_\Omega^{\rm Dir}-k^2)\\
                  \|w\|_{L^2(\Omega)}=1}}
                 (G_I(w)^2+G_O(w)^2)^{1/2}\le e^{-c'k} .\quad}       \tag{5}
\]
在实正交归一基上，这个最小值就是十二个操作在两壁的实 Gram 矩阵之和的最小特征值开平方。若沿一列固定几何的候选频率它有次指数下界，则序列充分靠后无匹配。此结论只要求一个模态同时小。要让归一化的两相张成平面全部小，仍须用[上轮波束证明](round-thirty-beam.md)等另行控制较小的实相。

## 5　阶数代价的真实单壁对照

[英文对照及证明](../../experiments/danus/signed-runs/round31-cloud/proposal.json) · [Danus 事实 38c38c7838e63a65](../../experiments/danus/signed-runs/round31-cloud/38c38c7838e63a65.md) · [独立 AI 核验 6bc015e2b4c8f9a6](../../experiments/danus/signed-runs/round31-cloud/verification.json)

对充分大的整数 \(k\) 可以取随 \(k\) 变化、均在同一个固定球内的连通光滑声软体 \(D_k\)，外域连通，牛顿容量有统一正下界。对同一个实单位方向 \(d\)，记实际平面波散射总场为 \(U\)，远场为 \(A\)。用该体壁外侧的实相 \(w=\alpha U+\bar\alpha\bar U,\ \alpha\ne0\) 定义上文同样的辅助辐射量。则
\[
 \|A\|_2\asymp k^{-1},\quad
 \|\operatorname{dist}_{S^2}(\cdot,d)A\|_2\le Ck^{-2},\qquad
 0<R_\infty(w)<\infty,\quad
 \frac{R_N(w)}{R_\infty(w)}\le C N/k .                              \tag{6}
\]
角距离取单位球大圆距离。这样在 \(k\operatorname{cap}D_k\to\infty\) 时，仍不能只靠单壁声软条件统一保证 \(o(k)\) 阶取到全阶的固定正比例。这些体没有给出固定几何的阶数最优性，更没有构成两体平面波反例。

### 5.1　固定总权的小球阵列

在 \(Q_0=(0,1)^3\) 内取处处正的 \(\rho\)，向外延零后 \(C^\infty\)，积分一。以 \(h=k^{-5}\) 为网格边长，格心 \(y_i\) 处各放半径 \(a_i=h^3\rho(y_i)\) 的球，先保留为互相分离的球族。写
\[
 a_*=\max a_i=O(h^3),\quad K(x)=e^{ik|x|}/|x|,\quad d\sigma=dS/(4\pi).
\]
先证明球族的真实远场为
\[
  A_0(\omega)=-\widehat\rho(k(\omega-d))+E(\omega),\qquad
  \|E\|_2=O(k^{-2}),\qquad
  \widehat\rho(\zeta)=\int e^{-i\zeta\cdot y}\rho(y)\,dy .           \tag{7}
\]
不能直接丢弃球间耦合，因为 \(\sum_i a_i\to1\)。

积分算子 \(f\mapsto\int_{Q_0} K(x-y)\rho(y)f(y)dy\) 的 \(L^2\) 算子范数是 \(O(1/k)\)。把核乘固定光滑径向截断 \(\chi\)，令其在所有涉及距离上等于一。以 \(b_0=|\zeta|\) 记频率模，卷积乘子为
\[
          \frac{4\pi}{b_0}\int_0^\infty
                    e^{ikr}\chi(r)\sin(b_0 r)\,dr .
\]
当 \(b_0\ge k/2\) 直接取绝对值，其余时对 \(e^{ikr}\) 分部积分一次，利用
\(|\sin(b_0r)|\le b_0 r\)，再除以 \(b_0\)。零频处用连续极限。用 Plancherel 即得。

在范数平方 \(h^3\sum_i |u_i|^2\) 下，矩阵
\((Mu)_i=\sum_{j\ne i} a_j K(y_i-y_j)u_j\)
也有范数 \(O(1/k)\)。把序列等距识别为格上阶梯函数。用格心取值且令对角块为零，核误差在两个变量的 Schur 积分均为 \(O(h^2+kh)\)。格心距在 \(5h\) 内时，由可积的奇性和有限近邻数得 \(O(h^2)\)。其余区域令 \(r=|x-y|\)，点态差至多
\(C h(r^{-2}+(k+1)/r)\)，在有界立方体上积分即可。

### 5.2　从单层方程到球面限制估计

在第 \(i\) 个单位球面上把未知密度写成原单层源密度乘 \(a_i\) 的 \(g_i\)。边值方程为
\[
 \int\frac{e^{ik a_i|\xi-\eta|}}{|\xi-\eta|}g_i(\eta)d\sigma(\eta)
 +\sum_{j\ne i} a_j\int
   K(y_i-y_j+a_i\xi-a_j\eta)g_j(\eta)d\sigma(\eta)
  =e^{ikd\cdot(y_i+a_i\xi)} .
\]
序列仍用权 \(h^3\)，输入为各球 \(L^2\)，输出为 \(H^1\)。对角项的零频部分按球谐乘 \(1/(2l+1)\)，是固定有界同构。其扰动范数为 \(O(ka_*)\)，由 \((e^{i\delta r}-1)/r\) 及一阶弱导数在 \(0\le r\le2\) 上都为 \(O(\delta)\) 得到。

非对角项以球均值为输入并作常输出时主项为 \(M\)，误差块范数至多
\(C a_j a_*(r_{ij}^{-2}+k/r_{ij})\)，其中 \(r_{ij}=|y_i-y_j|\)。一阶微分对 \(\xi\) 多给 \(a_i\)。用距离 \(mh\) 处厚度为 \(h\) 的球壳中至多 \(O((m+1)^2)\) 个格心，误差的行列和都是 \(O(a_*(1+k))\)。右侧换为 \(e^{ikd\cdot y_i}\) 的代价为 \(O(ka_*)\)。因而大 \(k\) 时方程可逆，解满足
\[
       g_i=e^{ikd\cdot y_i}+u_i,\qquad
       \left(h^3\sum_i\|u_i\|_2^2\right)^{1/2}=O(1/k).
\]
对应散射解是这个单层势的负值。其远场
\(-\sum_j a_j\int e^{-ik\omega\cdot(y_j+a_j\eta)}g_j(\eta)d\sigma(\eta)\)
中去掉小位移 \(a_j\eta\) 的误差一致为 \(O(ka_*)\)。常数主项由中点求积给出 (7) 的 Fourier 变换，代价 \(O(kh)\)。

令 \(f\) 是 \(u_j\) 的球均值对应的阶梯函数，\(\|f\|_2=O(1/k)\)。其远场和
\(\int_{Q_0}e^{-ik\omega\cdot y}\rho(y)f(y)dy\)
相差至多 \(O(kh\|f\|_2)\)。此处还须再节省一个 \(1/k\)。该积分算子乘其伴随，核为
\(\widehat{\rho^2}(k(\omega-\omega'))\)，至多 \(C(1+k|\omega-\omega'|)^{-4}\)。球面两侧的 Schur 积分均为 \(O(k^{-2})\)，所以原算子范数为 \(O(k^{-1})\)，完成 (7)。由于 \(\widehat\rho(0)=1\) 且迅速衰减，主项在 \(c/k\) 球帽上给出 \(L^2\) 范数下界，球面积分给出 \(O(1/k)\) 上界及角距离加权后的 \(O(1/k^2)\)。这两项估计在计入 \(E\) 后保持。

### 5.3　连接球族并保持正容量

对每个固定 \(k\)，用最近邻网格边组成生成树，以细管连接球并在接头光滑向外圆整。球以外的边段彼此分离，在每个球上接头也分离。管径可小到使整体包含原球族且位于闭球族和树的任意小邻域。接头局部可将以边为轴的两个径向轮廓的最大值在交点附近从上方光滑化。树的加厚体是拓扑球，内外均连通。

此处不需要细管上的任何统一正则估计。固定 \(k\)，该树仅有有限边，每条线段的 \(H^1\) 容量为零。在线段距离 \(\delta^2\) 内取一，在 \(\delta\) 外取零，中间对距离的对数线性插值，管状积分给 Dirichlet 能量 \(O(1/|\log\delta|)\)，\(L^2\) 范数趋零。有限加和并截断得到全树的截断函数。

把总场向实体内补零，取包含障碍物且有余地的大球 \(B\)。若细管趋零时 \(L^2(B)\) 范数无界，除以一列发散范数。由零边界值的局部截断能量估计，归一化延拓在 \(B\) 中局部一致 \(H^1\) 有界，可取局部强 \(L^2\)、弱 \(H^1\) 收敛子列。极限在原球内为零，在球族以外满足方程。后一点先在远离树处成立，再将光滑测试乘以一减去上述容量截断所得的函数，按 \(H^1\) 逼近即可。极限跨过原光滑球壁属于 \(H^1\)，所以其 Dirichlet 迹为零。在 \(B\) 内包住所有体的固定球面上，内部正则性给光滑收敛。对散射部分用该面上的出射 Green 表示，收敛延至 \(\partial B\) 的内外邻域。归一化入射趋零，故极限为齐次出射解，却保持 \(L^2(B)\) 范数一，与唯一性矛盾。已有一致上界后同一证明无需归一化，得到原球族的散射场，进而得到远场收敛。给每个 \(k\) 选管足够细，让远场 \(L^2\) 误差至多 \(k^{-3}\)。

在第 \(i\) 个原球面上放质量 \(a_i/\sum_j a_j\) 的均匀面测度，总质量为一。各球自能之和为 \(1/\sum a_j\)，互能由牛顿球壳公式和上面的 \(1/r_{ij}\) 网格和一致有界。这份概率测度支于新实体闭包，得到所要求的牛顿容量正下界。

### 5.4　读出所需阶数

两条 (3) 的证明也逐字适用于单壁外侧实相。对任一不超过 \(N\) 阶、实球面符号上确界至多一的 \(P\)，限制到大圆并用三角多项式 Bernstein 不等式，
\[
       |p(\omega)-p(d)|\le N\,\operatorname{dist}_{S^2}(\omega,d).
\]
结合反足方向上的同一估计及等距性，得 \(R_N(w)\le 2|\alpha|N\|\operatorname{dist}_{S^2}(\cdot,d)A\|_2\)。反向令
\(p_m(\omega)=((1+d\cdot\omega)/2)^m\)。
符号几乎处处趋零，在 \(d\) 取一，在 \(-d\) 取零。对应复算子输出趋于 \(-\alpha A\)。拆回实系数，用三角不等式已有 \(R_\infty\ge|\alpha|\|A\|_2/2\)。合并即得 (6)。

第 1 至 4 节与第 5 节分别经过独立 Danus 文本审核，均未进行 Lean 内核验证。结论的剩余缺口是一般匹配几何上 (5) 的反向可观测性。随频率变化的单壁阵列只检验单壁估计的限度，不能代替在同一固定双壁上证明这种反向估计。
