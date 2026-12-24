# 第 1488 轮　固定中间件的互补散射弧、两实相与未知内件族的统一排除

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [有限秩反查](cayley-976.md) · [固定频率正型](n-1381.md) · [单弧](power-1415.md) · [两实相](nested-1468.md)

**内部纸笔候选。** 对任意严格嵌套 \(I\Subset O\)，在中间放一个独立已知的声软件 \(I\Subset D\Subset O\)。下文均取原题光滑合法件。无须移动原件，也无须夹层 \(O\setminus\bar I\) 有任何谱隙。第 1 节的两组有限本征函数可以排除指定方向。第 2 节可完全去掉其中一件的散射资料。第 4 节给出含无对称三重共振夹层的有效族。未证每对都有产生排除的中间件。

[Albicker–Griesmaier，定理 5.3](https://publikationen.bibliothek.kit.edu/1000123682/87679145#page=15) 用容许有限负指标的远场比较作 Dirichlet 障碍的形状刻画。[Eckmann–Pillet](https://arxiv.org/abs/chao-dyn/9405001) 的内外谱对偶讨论平面单件的变频问题。此处使用固定三维频率和中间件两侧的不同相对算子。单纯知道只有有限个不利方向不够，下面要取得这些方向在入射点的两实列。

## 1　有限角谱检验

归一同 [1415](power-1415.md)。记 \(S_X=1+i k F_X/(2\pi)\)，\(Cf(\omega)=\overline{f(-\omega)}\)，\(J_X=CS_X\)。定义
\[
 U=S_I^*S_D,\qquad V=S_D^*S_O,\qquad
 T_\theta(W)=\Im W-\cot\theta(1-\Re W),\qquad 0<\theta<\pi .
\]
各用 \(J_I\) 实、\(J_O\) 实的复正交归一特征基表示 U、V 的非一谱。确实 \(J_X\) 是反幺正对合，\(J_I U J_I=U^*, J_O V J_O=V^*\)，故各自每个特征空间保持。除一以外的本征函数光滑。对单位本征函数 e、对应本征值 \(e^{i\psi}\), \(0<\psi<2\pi\)，取
\[
 r_e(d)=(\Re e(d),\Im e(d))^t,\quad
 t_\theta(\psi)=\sin\psi-\cot\theta(1-\cos\psi).
\]
t 严格正恰在 \(0<\psi<2\theta\)。这条开弧只有有限根，由 [1381 第二节](n-1381.md) 的实部有限负谱和离 1 的紧性即得。

对 U 用 \(\pi-\theta\)，对 V 用 \(\theta\)。两边各取**全部**严格正项，另各任选有限多个严格负项，合成
\[
 B(d)=\sum_U t_{\pi-\theta}(\psi)r_e(d)r_e(d)^t+
       \sum_V t_\theta(\psi)r_e(d)r_e(d)^t .                       \tag{1}
\]
若 I、O 在 d 精确同测，必有 \(B(d)\succeq0\)。若两个子夹层中任一个在 \(k^2\) 非 Dirichlet 共振，则 \(B(d)\succ0\)。特别两弧全部正项的实向量合起来必须张成二维。对每一固定严格嵌套对，都能选满足这一附加条件的 D，例如取 O 向内的足够薄平行领作为外子夹层，沿法线的一维 Poincaré 估计即够。此项只为严格性。

证明。记 \(\delta=\delta_d\)，对实列 \(x=(x_1,x_2)^t\) 令
\[
 z=(x_1+i x_2)/2,\qquad g_X=z\delta+\bar z J_X\delta.
\]
内积第一槽共轭。该列在各自实基上的系数恰为 \(r_e(d)^t x\)。对精确同测有 \(S_I\delta=S_O\delta\)，故 \(g_I=g_O=g\) 且 \(S_Ig=S_Og\)，后者用 \(S_XJ_X=C\)。于是 \(Vg=U^*g\)，从而
\[
 \langle g_I,T_{\pi-\theta}(U)g_I\rangle+
 \langle g_O,T_\theta(V)g_O\rangle=0 .                             \tag{2}
\]
上述均为平滑核配对，例如 V 项为
\((\Im+\cot\theta\,\Re)\langle g,(V-1)g\rangle\)，没有单独取点质量的平方。先在二范数空间删去未取的非正谱，再由平滑核逼近点质量，得 (1)。若等号在 \(x\ne0\) 成立，则逐项补入遗漏的负根可知其系数全零。相应非共振侧的 \((W-1)g\) 是光滑函数，且正交于 \(\ker(W-1)\)，故在有限多非一根内。减去有限个相应特征向量后得球面分布核元。由 [1381 式 (3)](n-1381.md) 或直接 Rellich 加子夹层零迹，这个分布核为零。然而 g 有 d 和 \(-d\) 两颗非零原子，矛盾。证明未用点质量在角谱基上的平方可和性。

## 2　去掉一件的所有散射资料

设有已知的 \(A\Subset I\Subset D\Subset O\)，允许 \(A=\varnothing\)。写
\[
 Q_{A,D,\gamma}(v)=\int_{D\setminus\bar A}(|\nabla v|^2-k^2|v|^2)
   -\langle f,\Re\Lambda_D f\rangle+\cot\gamma\langle f,\Im\Lambda_D f\rangle,
 \quad f=v|_{\partial D}.
\]
空间是 \(H^1(D\setminus\bar A)\) 内迹零，\(\Lambda_D\) 为沿 D 外法向的出射 DtN。取 \(p=\operatorname{ind}_- Q_{A,D,\pi-\theta}\)。令 \(B_V(d)\) 是 (1) 只留 V 侧所得矩阵，仍可任选有限个负项。若同测则
\[
 \boxed{\ n_{\le0}(B_V(d)) + N_<(D\setminus\bar I)\ \le\ p.\ }       \tag{3}
\]
这里 \(N_<\) 计严格低于 \(k^2\) 的双壁 Dirichlet 根，未知内件时可取零下界或用任一已知上包件 \(I\subset I_+\Subset D\) 给下界。特别 \(p=0\) 时，**只用 D、O 就必须有 \(B_V(d)\succ0\)**，无论 I 的拓扑和内谱如何。检验用的是给定辅助几何的多入射算子，不声称可由实验的一列恢复。

事实上 [1415 式 (8)](power-1415.md) 给
\[
 Q_{I,D,\gamma}(u_I(g))=-\frac{4\pi}{\tau}
       \langle g,T_\gamma(U)g\rangle,\qquad \tau=k/(2\pi),
\]
其中 \(u_X\) 是 X 单件总场。由 (2)，在 \(B_V(d)\) 的非正空间，\(u_I(g)\) 的这一型取 \(\gamma=\pi-\theta\) 为非正。\(u_I(g)=2\Re(z u_I(\delta))\) 为实，映射对实列单射，由唯一延拓和 Herglotz 单射或两颗入射原子得出。加入 \(D\setminus\bar I\) 的全部严格低根，它们与解在此型下正交，且线性独立于解空间。向 I 补零后整个实非正空间嵌入 \(Q_{A,D,\gamma}\) 的定义域。虽然后一型可能有核，补零空间和核的交为零，因为弱核元在 \(D\setminus\bar A\) 满足 Helmholtz 方程，在开集 \(I\setminus\bar A\) 零。故到负空间的投影单射，证 (3)。实、复指标相同，因出射 DtN 的双线性互易使两 Hermitian 部均保持实函数。

反向也能去掉未知外件。若 \(I\Subset D\Subset O\Subset B\)，取 \(p'=\operatorname{ind}_-Q_{D,B,\theta}\)，则相同方式有
\[
                    n_{\le0}(B_U(d))+N_<(O\setminus\bar D)\le p'.  \tag{4}
\]
把 \(u_D(g)\) 从 \(O\setminus\bar D\) 经外迹的出射解接至 \(B\setminus\bar O\)。由 Green 公式其实部能量和虚部通量恰把 \(Q_{D,O,\theta}\) 变为 \(Q_{D,B,\theta}\)，低根接零。这里用复空间，对原实列映射复线性延拓。两颗原子使两列入射复线性独立，故相应的 D 总场也独立。它们未必实，但 (2) 对复化后的 x 仍成立，U 的实基压缩矩阵实对称，故复化保持非正性。与大域核交零的理由改为大域核元在 B 壁满足
\(\partial_\nu v=(\Re\Lambda_B-\cot\theta\,\Im\Lambda_B)f\)，而接出的场在同一壁满足 \(\partial_\nu v=\Lambda_B f\)。相减、用 \(\Im\Lambda_B\) 严格正得 \(f=0\)，再用 Cauchy 唯一性。不能把这里的外延改作零延拓。

## 3　有严格反号时的统一真远幅间隙

在 (3) 的 \(p=0\) 情形，若某单位实列 x 有 \(x^t B_V(d)x\le-\eta<0\)，则存在与未知 I 无关的 \(c>0\) 使
\[
                 \|(F_O-F_I)\delta_d\|_{L^2(S^2)}\ge c .           \tag{5}
\]
常数可在 \(\eta\) 固定、O 的指定列有一致 \(C^1\) 界、A 和 D 固定时统一。这里并不以近同测推出精确同测。

先证内件列有一致 \(C^1\) 界。略减 \(\pi-\theta\) 至 \(\gamma'>0\) 后，\(Q_{A,D,\gamma'}\) 强制。它是原非负型加上正倍虚部通量，新核必同时属于原核并有零外迹，因而 Cauchy 数据为零。强制主部加紧型见 [1381 第二节](n-1381.md)，故无核即有一致下界。把 \(v=u_I(\delta)\) 在 I 补零，沿 D 壁有 \(\partial_\nu v=\Lambda_D f+q_D\)，\(q_D\) 为 D 总场压力，故
\[
 Q_{A,D,\gamma'}(v)=(\Re-\cot\gamma'\,\Im)\langle f,q_D\rangle
                       \le C\|v\|_{H^1}.
\]
这里取虚部用到体能量实。于是 v 一致有界，D 外的出射差由 f 给出，角远幅的一切固定阶导数均有界。

对每个 X 令 \(a_X=S_X\delta\)。分开使用 \(g_X\)，设
\[
 b_X=S_Dg_X=z S_D\delta+\bar z S_D C a_X,\qquad
 c_X=(S_X-S_D)g_X=z a_X+\bar z C\delta-b_X .
\]
\(c_X\) 光滑，\(b_X\) 的原子部分与 X 无关。则 \((\Im+\cot\theta\,\Re)\langle b_X,c_X\rangle\) 在 X 为 O 时为 V 压缩，在 X 为 I 时为 U 的互补压缩取负。前者至多 \(-\eta\)，后者由 \(Q_{A,D,\pi-\theta}\ge0\) 至少为零。二者都是单列 \(F_X\delta\) 在连续函数有界集上的一致 Lipschitz 函数，常数只用 D、k、角和列界。这就给出一致的上确界范数差，再由 \(C^1\) 界得 (5)。该论证没有用 \(S_I\) 在分布空间上一致有界的先验。

## 4　一次有限角谱试验排掉含三重根的整族

取 \(k=1,\ A=\varnothing,\ D=B_1(0),\ \theta=1\)。令
\[
                 c-\arctan c=\pi+\tfrac12-\arctan(\tfrac12).
\]
则对 \(O=B_c(0)\) 的充分小 \(C^2\) 法图邻域中的所有合法光滑外件，(5) 对**全部**合法 \(I\Subset B_1(0)\) 及所有 d 同时成立。以 \(I=B_{1/2}\) 为例，原夹层恰有三重临界根。

实球谐的 \(\ell\) 阶上 \(S_{B_r}\) 为 \(e^{-2i\phi_\ell(r)}\)，其中
\[
 \phi_\ell(0)=0,\qquad
 \phi_\ell'(r)=\frac1{r^2|h_\ell^{(1)}(r)|^2},\qquad
 r^2|h_\ell^{(1)}(r)|^2
 =\sum_{j=0}^\ell\frac{(2j)!}{4^j(j!)^2}
                 \frac{(\ell+j)!}{(\ell-j)!}r^{-2j}.
\]
前两式由散射径向解的出入比 \(-\bar h_\ell^{(1)}/h_\ell^{(1)}\) 和 Wronskian 得。末式也可由 \(r h_\ell^{(1)}\) 是 \(e^{ir}\) 乘 \(1/r\) 多项式、模方 P 满足 \(P'''+4(1-L/r^2)P'+4L P/r^3=0\)，\(L=\ell(\ell+1)\)，从常数 1 递推得到。故相位增量随阶严格减小。\(\phi_0(r)=r,\ \phi_1(r)=r-\arctan r\)。

D 的全部相位增量至多 1，故 \(Q_{\varnothing,D,\pi-1}\) 对所有正则球解非负，由角模截断或 [1415 式 (8)](power-1415.md) 即得。由于 \(\lambda_1(D)=\pi^2>1\)，任意 \(H^1(D)\) 函数按同迹正则解与零迹余项正交分解，得 \(p=0\)。

现在 \(V=S_D^*S_{B_c}\)。有 \(\pi+1<c<4.6\)，由代入、\(\arctan(1/2)>11/24\) 与 \(\arctan(1/4.6)>1/4.6-1/(3\cdot4.6^3)\) 即得。于是：

* 零阶相位增量 \(c-1\) 在 \((\pi,3.6)\)，本征角 \(4\pi-2(c-1)>2\)。
* 一阶增量 \(\pi+\phi_1(1/2)-\phi_1(1)\) 在 \((\pi-1,\pi)\)，本征角在 \((0,2)\)。
* 更高阶增量不超过 \(\phi_2(4.6)=4.6-\pi+\arctan(13.8/18.16)<\pi-1\)。这里用 \(r>\sqrt3\) 的二阶 Hankel 显式相位，反正切可用 \(s-s^3/3+s^5/5\) 上界。因此本征角均大于 2。

由此也见将 D 换成 \(B_{1/2}\) 时，只有一阶增量恰为 \(\pi\)，即所述三重根。对当前 D，(1) 的 V 部只需保留一阶三根和零阶一根。取标准实球谐 Y，则 \(J_O\) 实本征函数为
\[
                  e_{\ell m}=e^{i(\ell\pi/2+\phi_\ell(c))}Y_{\ell m}.
\]
一阶三根在任意 d 给出的实向量共线。取单位 x 垂直此线，零阶项严格负，因为相位差 \(\pi/2-\arctan c\in(0,\pi/2)\)，且零阶球谐恒定非零。反号余量与 d 无关。这里单看正弧的三重计数无法排除两列。

严格反号对外件的小 \(C^2\) 法图扰动保持。直接用第 3 节的完整 V 压缩即可，无须追踪简并本征向量。散射列在球面上连同任一固定阶角导数对小法图连续且对 d 一致，由固定大球出射 DtN 截断、变域拉回后的有界可逆性和球外表示得出。甚至可对 \(I=B_{1/2}\) 同时保三重根并破坏全部对称。把临界三维谱簇拉回并选实正交移动标架，其实对称矩阵的一阶外法图导数为 \(h\mapsto -C(\int h(\omega)\omega_i\omega_j\,dS)_{ij}\)，\(C>0\)，由 Dirichlet 形导公式得。零阶和二阶共六个球谐给同构，故给任一小的其余模可由隐函数定理调回单位矩阵。可取三个线性无关方向上互不相交、半径各异的光滑帽函数，帽内解析、边缘平坦、外部为零，扣去零阶二阶再作上述调节。法图的非解析集恰为这三个小圆，保留内球的欧氏等距须逐圆固定、因而恒等。这里要求的是整对无共同对称。构造只为校验检验的适用范围，不产生任何同测件。

