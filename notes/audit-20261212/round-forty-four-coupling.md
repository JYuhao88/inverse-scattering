# 第四十四轮　两个实相的全阶标量迹平衡迫使出现稳定指数

[上一轮双壁惯性](round-forty-three-inertia.md) · [完整拼接](round-thirty-eight-assembly.md) · [微分稳定核](differential-core.md) · [二重时的实方向判别](round-forty-four-growth.md)

[Danus 事实 e94927a9a859ca6d](../../experiments/danus/signed-runs/round44-coupling/e94927a9a859ca6d.md) · [文本核验 af2d8e14b70863a5](../../experiments/danus/signed-runs/round44-coupling/verification.json) · [回执](../../experiments/danus/signed-runs/round44-coupling/receipt.json)。本稿未作 Lean 内核验证。

**结论。** 在固定严格嵌套双壁上，取两个固定的独立实夹层模态。对任意实常系数多项式微分，只要求两份双壁复二次型的和为零。若两相至少一相有辐射，则这两个实模态对应的单层内场中，某个复组合本身落在共同微分稳定核中。完整夹层重数为二时，它必是单个指数。无需预给方向，也不要求先证明任一导数在原内场空间中。

此处的平衡包括**所有阶且共用同一对模态**。上一轮的一阶矩阵正负惯性平衡没有这么强。指数也可能含有空间衰减或增长，单用本定理还不能把它当作实入射方向的匹配。下一篇给出二重时用谱增长识别实方向的办法。

## 1　输入与命题

设 \(I\Subset O\) 是三维非空有界连通光滑声软域，各自外域和夹层 \(Q=O\setminus\overline I\) 都连通。取固定 \(k>0\)。原问题比较同一束 \(e^{ikd\cdot X}\) 入射，\(d\) 为实单位向量，总场 Dirichlet 迹为零，散射修正满足 Sommerfeld 条件，按 \(e^{ikr}/r\) 归一的全方向复远场。

令 \(E\) 是 \(Q\) 在 \(k^2\) 的**完整实** Dirichlet 本征空间，\(m=\dim E\)。记 \(\Gamma_i=\partial i,\ i=I,O\)，\(\nu_i\) 始终指向实体外部。对 \(w\in E\) 记
\[
 q_i(w)=\partial_{\nu_i}w,\qquad F_w=S_O^+q_O(w)|_O,\qquad
 S_i^+q(X)=\int_{\Gamma_i}\frac{e^{ik|X-Y|}}{4\pi|X-Y|}q(Y)\,dS_Y .
\]
这些映射复线性延伸。写 \(E_F=F(E_{\mathbb C})\)，
\[
 E_{\rm st}=\{H\in E_F:\ PH\in E_F\ \text{对每个常系数多项式微分 }P\}.
\]
该空间是 \(E_F\) 中对三个偏导共同不变的最大子空间。

记 \(\Lambda_i\) 为真实出射外 Dirichlet 到法导算子。对从夹层一侧取值的
\(p_i(P,w)=\gamma_i Pw,\ s_i(P,w)=\partial_{\nu_i}Pw\)，
定义上一轮平移矩阵向高阶的延伸
\[
 C(P,w;R,v)=
 \int_{\Gamma_I}p_I(P,w)[\Lambda_I p_I(R,v)-s_I(R,v)]
 -
 \int_{\Gamma_O}p_O(P,w)[\Lambda_O p_O(R,v)-s_O(R,v)] .               \tag{1}
\]
所有乘积均双线性，不取复共轭。这里 \(P,R\) 直接作用于空间坐标 \(X\)，其实系数指在 \(\partial_1,\partial_2,\partial_3\) 中展开的系数为实。

**标量迹定理。** 取独立的 \(x,y\in E\)，假设 \(\Im F_x,\Im F_y\) 不同时为零。若
\[
                 C(P,x;P,x)+C(P,y;P,y)=0
                   \quad\text{对任意实 }P,                            \tag{2}
\]
则 \(F_x+iF_y,\ F_x-iF_y\) 中至少一个属于 \(E_{\rm st}\)。特别地，存在
\[
                 c e^{\zeta\cdot X}\in E_{\rm st},\qquad
                 c\ne0,\quad \zeta\cdot\zeta=-k^2 .
\]
最后一个点积双线性。若 \(m=2\)，则 \(\dim_{\mathbb C} E_{\rm st}=1\)，而被选中的组合本身就是该指数。

## 2　两份外 DtN 如何变成一个有界域内的复对称配对

对光滑到 \(\overline O\) 的 Helmholtz 解定义
\[
 N_i H=\partial_{\nu_i}H-\Lambda_i\gamma_iH,\qquad
 I_i(H,L)=\int_{\Gamma_i} H\,N_i L,\qquad
 B=I_O-I_I .
\]
内域 Green 公式及两出射解在无穷远处的 Wronskian 消失，给出复对称性。单层跳跃和夹层零延拓给
\[
               F_w=w+S_I^+q_I(w)\quad\text{于 }Q .
\]
映射 \(w\mapsto F_w\) 单射。若内场为零，外场由零迹和出射唯一性也为零，故 \(q_O=0\)，再由夹层 Cauchy 唯一性得到 \(w=0\)。

有精确式
\[
                    C(P,w;R,v)=B(P F_w,R F_v).                      \tag{3}
\]
事实上 \(s_i(R,v)-\Lambda_i p_i(R,v)=N_i(RF_v)\)，因为被扣掉的 \(R S_I^+ q_I(v)\) 在每一体外都出射。第一槽再扣掉 \(U=P S_I^+q_I(w)\)，令 \(L=RF_v\)。由 \(\Lambda_i\) 对称及 \(U\) 出射，
\[
 \int_{\Gamma_i}U N_i L
     =\int_{\Gamma_i}(U\partial_{\nu_i}L-L\partial_{\nu_i}U).
\]
右侧对两壁相同，这是对 \(Q\) 上两解使用 Green 公式。差中两项抵消，给出 (3)。

令 \(H_g(X)=\int_{S^2}e^{ik\theta\cdot X}g(\theta)\,dS_\theta\)。有
\[
  B(H,H_g)=0\quad(\forall g\in L^2(S^2))
                      \quad\Longrightarrow\quad H\in E_F .           \tag{4}
\]
由对称性，条件等价于两层 \(S_i^+N_iH\) 的全远场相同。这两层在实体内部各等于 \(H\)，在外部是以 \(\gamma_iH\) 为迹的出射解。由 Rellich 及外域唯一延拓，两解在 \(O\) 外一致。取 \(H\) 减内体出射解，其在 \(Q\) 的限制是 Dirichlet 模态，外壁法导为 \(N_OH\)，故其单层内场就是 \(H\)。

**原英文稿勘误。** 第 1 步在 (2) 后将单层自身的远场写成了负号。按本项目的核与远场约定，正确式为
\[
 (S_i^+N_iH)^\infty(\omega)
   =\frac{1}{4\pi}\int_{\Gamma_i}e^{-ik\omega\cdot X}N_iH(X)\,dS_X .
\]
只有散射修正 \(-S_i^+N_iH\) 的远场带负号。两张壁在该步用同一整体符号，比较的是两者的相等性，因此不影响 (4) 及后续结论。归档原件保持原样。

反过来，每个 \(H=F_w\in E_F\) 都满足 \(B(H,L)=0\) 对所有这样的 \(L\) 成立。这源于 \(N_i H=q_i(w)\) 和 \(Q\) 内的 Green 公式。特别地，\(B(H_g,H_h)\) 作为两份 Herglotz 密度的双线性型，其核
\[
                  \mathcal K(\theta,\phi)=
     B(e^{ik\theta\cdot X},e^{ik\phi\cdot X})
\]
实解析且不恒零。若恒零，(4) 会把无限维 Herglotz 场空间送进有限维 \(E_F\)。因此该核在乘积球面上几乎处处非零。

## 3　实部能量只容许有限维失控

\(B\) 在 \(O\) 中 \(H^1\) Helmholtz 解上有界。对于**实值**解 \(H\)，有
\[
        \Re B(H,H)\ge c\|H\|_{H^1(O)}^2-C\|H\|_{L^2(O)}^2 ,
                         \qquad c>0.                                  \tag{5}
\]
外体分量的体积项为 \(\int_O(|\nabla H|^2-k^2|H|^2)\)。在包住 \(O\) 的球上，出射 DtN 实部非正。按[上一轮的实型估计](round-forty-three-inertia.md)，在外环积分可知 \(-\Re\int_{\Gamma_O}H\Lambda_O H\) 的下界是负的紧半范数平方。严格包含使内体分量的绝对值直接受 \(C\|H\|_{L^2(O)}^2\) 控制，因为到 \(\Gamma_I\) 可用 Helmholtz 内点估计。最后紧项由任意小倍的 \(H^1\) 范数平方加常数倍的 \(L^2\) 范数平方吸收，得到 (5)。

写 \(U_a=\Re F_a,\ V_a=\Im F_a\)，其中 \(a=x,y\)。正弦核公式
\[
 \frac{\sin(k|Z|)}{4\pi |Z|}
      =\frac{k}{16\pi^2}\int_{S^2}e^{ik\theta\cdot Z}\,dS_\theta
\]
说明 \(V_a\) 是光滑密度的整 Herglotz 波。记 \(\sigma_P(\theta)=P(ik\theta)\)。实多项式微分 \(P\) 保持实值，有
\(\|PV_a\|_{H^1(O)}\le C\|\sigma_P\|_{L^2(S^2)}\)。
令 \(T(P)=(PU_x,PU_y)\)，取 (2) 的实部，代入 (3)、(5)，用 Young 不等式吸收实虚交叉项，得到
\[
       \|T(P)\|_{H^1(O)}
             \le C\big(\|T(P)\|_{L^2(O)}+\|\sigma_P\|_{L^2(S^2)}\big).
                                                                       \tag{6}
\]
这里没有声称原复型对复值解本身强制。用到了两份真实外域和严格的内外分离。

## 4　图闭包中无需假定微分有界

把角向 \(L^2\) 看成实 Hilbert 空间，取
\[
 \mathcal G=\overline{\{(\sigma_P,T(P)):P\text{ 为实多项式微分}\}}
          ^{\,L^2(S^2)\times L^2(O;\mathbb R^2)},\qquad
 \mathcal V=\{v:(0,v)\in\mathcal G\}.
\]
式 (6) 可用于两项之差，因此图中两坐标按 \(L^2\) 收敛时，第二坐标自动在 \(H^1\) 收敛。在 \(\mathcal V\) 上有 \(\|v\|_{H^1}\le C\|v\|_2\)，紧嵌入给出 \(\mathcal V\) 有限维。若 \(\sigma_{P_n}\to0,\ T(P_n)\to v\)，则
\[
 \sigma_{\partial_jP_n}=ik\theta_j\sigma_{P_n}\to0,\qquad
 T(\partial_jP_n)=\partial_j T(P_n)\longrightarrow\partial_jv
                         \quad\text{在 }L^2 .
\]
所以 \(\mathcal V\) 对每个偏导都不变。这里先把极限提升到 \(H^1\)，取一次微分后回到 \(L^2\)。

记 \(\pi\) 为 \(L^2\) 到 \(\mathcal V\) 的正交投影。则
\[
                 \|(1-\pi)T(P)\|_2\le C\|\sigma_P\|_2 .             \tag{7}
\]
若否，在闭图内扣掉 \((0,\pi T(P))\)，把剩余第二坐标归一至一，得到第一坐标趋零的序列。式 (6) 给出第二坐标在 \(H^1\) 中有界。取强 \(L^2\) 收敛子列，极限既是 \(\mathcal V\) 的单位向量又正交于它，矛盾。

取非零实一元多项式 \(b\) 消去 \(\partial_1|_{\mathcal V}\)，例如其特征多项式；若 \(\mathcal V=0\)，取 \(b=1\)。则 \(b(ik\theta_1)\) 在球面上几乎处处非零。下文也用 \(b\) 表示 \(b(\partial_1)\)。

对 \(a=x,y\)，两个 \(bF_a\) 都是 \(L^2\) 密度的 Herglotz 场。证明在固定 \(X_0\in O\) 先看 \((PbU_a)(X_0)\)。由 \(b\pi T(P)=0\)，(7) 和固定阶内点估计，该值被 \(C\|\sigma_P\|_2\) 控制。虚部来自光滑密度，同样成立。对复系数 \(P\) 亦成立，因为系数共轭在球面对应等距映射 \(p(\theta)\mapsto\overline{p(-\theta)}\)，故拆出的两个实系数部分的符号范数均不增大。由多项式稠密性和有界线性泛函表示，
\[
               (PbF_a)(X_0)=\int_{S^2}\sigma_P(\theta)h_a(\theta)\,dS
                              \qquad(h_a\in L^2).
\]
取全部单项式，在 \(X_0\) 的导数与密度为 \(e^{-ik\theta\cdot X_0}h_a\) 的 Herglotz 场完全相同。内点解析性与连通性给出全 \(O\) 上的等式。

## 5　复迹平衡把两份密度压到同一条各向同性直线

记 \(bF_a=H_{g_a}\)。因 \(b\) 为实系数且符号几乎处处非零，\(V_x,V_y\) 不同时为零保证 \(g_x,g_y\) 至少一个非零。按 (3) 对 (2) 极化并复线性延伸，
\[
          B(P F_x,R F_x)+B(P F_y,R F_y)=0
                            \quad\text{对任意 }P,R .                  \tag{8}
\]
令 \(P,R\) 均含因子 \(b\)。所得恒等式说明
\[
 \mathcal K(\theta,\phi)
       [g_x(\theta)g_x(\phi)+g_y(\theta)g_y(\phi)]=0
                                                  \quad\text{几乎处处}.
\]
这里先用两变量多项式乘积的稠密性，再用第 2 节的解析核非零性。由 Fubini 固定一个非零二向量作为第二个变量的值，知几乎所有二向量在同一条复直线上。该直线对双线性点积必须各向同性。至多把 \(y\) 改为 \(-y\)，有
\[
         H=F_x+iF_y,\qquad L=F_x-iF_y,\qquad bH=0,\quad bL\ne0 .
\]
\(H,L\) 是两份单层内场的复组合，不要把 \(L\) 误写为 \(\overline H\)。

把 (8) 改写成 \(B(PH,RL)+B(PL,RH)=0\)。取 \(R=bQ'\)，只剩 \(B(PH,Q'bL)=0\)。对固定的 \(P\)，实解析函数 \(\theta\mapsto B(PH,e^{ik\theta\cdot X})\) 乘上 \(bL\) 的非零密度后消去全部多项式试验。故该解析函数恒零，由 (4) 得
\[
                       PH\in E_F\qquad\text{对任意 }P .
\]
于是 \(0\ne H\in E_{\rm st}\)。其导数轨道有限维且对三个交换偏导不变，逐次取特征空间可得共同特征向量。解三个一阶方程得到 \(c e^{\zeta\cdot X}\)，Helmholtz 给出 \(\zeta\cdot\zeta=-k^2\)。

当 \(m=2\)，若全部 \(E_F\) 都稳定，则 \(E_F+\overline{E_F}\) 是有限维微分不变空间，却含非零 \(L^2\) 密度 Herglotz 场 \(V_a\)。此空间上 \(\partial_1\) 的特征多项式将消去该密度，与符号几乎处处非零矛盾。所以此时 \(\dim E_{\rm st}=1\)，被选中的 \(H\) 本身是指数。

## 6　原题为何满足假设

若同一个真实入射方向匹配，取内体的总场限制到夹层，记作 \(w=x+iy\)。由 Rellich 及唯一延拓，\(w\) 在两壁为零，故确实来自 \(E_{\mathbb C}\)。两个实相独立，否则某个非平凡实相在内体整个外域为零，与沿 \(d\) 射线的振荡及出射修正衰减矛盾。由层势表示，\(F_w=e^{ikd\cdot X}\)。因此 \(P F_w\) 始终为 \(F_w\) 的倍数，在 \(B\) 的零空间内，代回 (3) 即得 (2)。

若两个 \(V_a\) 均为零，正弦核延拓给两个外单层场的虚部在全空间为零。实值出射场只能是零，于是内场组合也在壁上为零，这与不消失的平面波矛盾。故原题确实触发上述定理。

若只在自己挑选的一组实基上测得迹不平衡，还不能排除另一对实组合。要作方向无关的排除，必须覆盖全部可行相位组合。本文没有证明任意固定几何上这样的平衡都不可能。
