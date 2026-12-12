# 第五轮　从外部法向导数的虚部到两壁可达性

[第四轮切向判据](round-four-cauchy.md) · [边界微分生成元](../boundary-generators.md) · [两壁单层传递](../two-wall-density-transfer.md)

**结果。** 假设严格嵌套且完整夹层重数为二，两壁确实匹配同一指数入射。即使共轭方向的切向残差不在[第四轮的有限维空间](round-four-cauchy.md)内，一个固定实轴上的法向导数虚部仍给出两壁的同一光滑 Herglotz 入射。从这一个入射作多项式微分，并允许加入共轭，可以任意逼近两壁上独立指定的密度。然而，如果两端目标是夹层模态的法向迹，能**精确达到**的只有同一个模态的两端。两端相差一个单位模态时，两支外壁源的范数都至少按 \(\varepsilon^{-1+o(1)}\) 的下界增长。

这解释了用逼近来反证的一处缺口。匹配假设要求的是同一夹层模态，恰落在精确传递所允许的位置。下面没有从稠密性推出真实匹配，也没有排除一般障碍物。

## 1　记号和量词

固定 \(k>0\)。令 \(I,O\subset\mathbb R^3\) 为非空有界连通光滑域，外域均连通，\(\overline I\subset O\)，夹层 \(Q=O\setminus\overline I\) 连通。\(k^2\) 的**全部**实 Dirichlet 特征空间维数为二。两壁 \(\Gamma_D=\partial D\) 都用从各自实体指向外部的法向 \(\nu\)。记
\[
 X_D=H^{-1/2}(\Gamma_D;\mathbb C),\qquad
 T_D=\{\partial_\nu w|_{\Gamma_D}:w\in\ker(-\Delta_Q^{\rm Dir}-k^2)_{\mathbb C}\}.
\]
两端的迹映射都单射，因为 Dirichlet 值已为零。

暂假设存在 \(z\in\mathbb C^3,\ z\cdot z=1\) 使 \(p_z(x)=e^{ikz\cdot x}\) 的两散射远场一致，点积按双线性延拓。原题只允许实 \(z=d\)，指定入射时还必须是给定的 \(d\)。允许复 \(z\) 只是为了检查以下限制能否区分二者。[稳定空间](round-two.md)维数为一时，其联合指数由该直线确定。下文直接取匹配为假设，故无须额外的对称性或谱筛选。

总场为 \(U_D=p_z+s_D\)，\(s_D\) 出射，各壁上 \(U_D=0\)。记 \(q_D=\partial_\nu U_D\)，公共散射远场为 \(A\)，采用 \(e^{ikr}/r\) 归一化。Rellich 与唯一延拓给 \(U_I|_Q\) 为夹层模态，其两端分别给 \(q_I,q_O\)。\(A\) 实解析且不恒零，否则非消失的 \(p_z\) 要在壁上为零。

设 \(P_D^\pm\) 是核 \(e^{\pm ik|x-y|}/(4\pi|x-y|)\) 的单层势限制在 \(D\) 内。令
\[
 \begin{split}
 B_D f(\theta)&=\frac1{4\pi}\int_{\Gamma_D}e^{-ik\theta\cdot y} f(y)\,dS_y,\qquad
 Cg(\theta)=\overline{g(-\theta)},\\
 H g(x)&=\int_{S^2}e^{ik\theta\cdot x}g(\theta)\,d\theta,\qquad c=k/(2\pi).
 \end{split}
\]
面积归一为 \(4\pi\)，分布采用双线性配对。\(Q_D g\) 是以 \(Hg\) 入射的总 Neumann 迹，\(F_Dg\) 是该入射的散射远场。\(G_D f\) 单指外部 Dirichlet 值为 \(f\) 时出射解的远场。切勿把三种远场 \(B_D,F_D,G_D\) 混同。

单层的正弦恒等式和内外胶合给
\[
 \begin{split}
 P_D^+-P_D^-&=ic\,H B_D,\qquad P_D^+Q_Dg=Hg,\qquad B_D Q_Dg=-F_Dg,\\
 P_D^+q_D&=p_z,\quad B_D q_D=-A,\quad
 P_D^+\bar q_D=\bar p_z-ic H C A .
 \end{split}                                                     \tag{1}
\]
这里与下文的内部等式均限制到相应实体内。胶合使用内部入射场与外部负散射场，法向导数之差正好是总场的法向导数。在 \(X_D\) 上，内部单层像为零蕴含外部 Dirichlet 值为零，再由外域唯一性和弱法向跳跃得密度零。遇到实体本身的内部 Dirichlet 共振也可使用。

若 \(p_z,\bar p_z\) 的某一线性组合在 \(D\) 内等于 \(L^2\) 密度的 Herglotz 场，则由解析延拓在全空间相等。沿 \(\Re z/|\Re z|\) 这条实轴，两相频率是 \(\pm k|\Re z|\)，右侧沿轴按纬度积分后由 Riemann–Lebesgue 引理趋于零。因此两系数均零。由重数二和式 (1) 得
\[
 T_D=\operatorname{span}_{\mathbb C}\{q_D,\bar q_D\},\qquad
 T_D\cap Q_D(L^2(S^2))=\{0\}.                                      \tag{2}
\]
对 \(L^2\) 入射，\(Q_D\) 由式 (1) 及 Fourier 唯一性单射。于是 \(\Delta=F_I-F_O\) 在 \(L^2(S^2)\) 上也单射，因为匹配会给出 \(Q_O g\in T_O\)。互易性给 \(\Delta^*=C\Delta C\)，故 \(\Delta\) 值域稠密。互易性也可直接用 \(P_D^+ q_{D,\theta}=p_\theta\) 和单层核的转置对称性，交换 \(\int_{\Gamma_D}p_{-\omega}q_{D,\theta}\) 中的两个入射方向。

## 2　虚部的常数与共轭残差

以 \(\Lambda_D^\pm\) 记出射和入射外部 Dirichlet 到 Neumann 算子。令
\[
 K_D=\frac{\Lambda_D^+-\Lambda_D^-}{2i}.
\]
双线性 Green 恒等式给 \(\Lambda_D^+\) 转置对称，故 \(\Lambda_D^-=(\Lambda_D^+)^*\)。于是
\[
 K_D f=\frac{k}{4\pi}\,Q_D C G_D(\bar f),\qquad
 \langle K_D f,f\rangle=k\|G_D f\|_2^2.                            \tag{3}
\]
第二式左端按光滑时的 \(\int\bar f K_D f\) 解释。第一式把同一 Dirichlet 值的出射解减去入射解，再除以 \(2i\)。此场壁值为零，入射球波系数为 \(i\overline{G_D(\bar f)(\omega)}/2\)。对光滑 \(g\)，沿纬度分部积分，\(Hg\) 的入射球波系数为 \(2\pi i g(-\omega)/k\)，故取式 (3) 的密度后只剩出射项。第二式由外域通量给出。先对光滑值证明，再连续延拓至 \(H^{1/2}\)。这给 \(K_D=kG_D^* G_D\)，尤其 \(K_D\) 单射。若 \(H^{1/2}\) 的某个元素消去所有 \(Q_D(L^2)\)，代入它自己的 \(K_D\) 像得到这个元素为零，故 \(Q_D(L^2)\) 在 \(X_D\) 中稠密。

取任一非零实向量 \(a\)。因为 \((\partial_a-ik a\cdot z)U_D\) 出射，在壁上为 \((a\cdot\nu)q_D\)，
\[
 \begin{split}
 G_D((a\cdot\nu)q_D)(\omega)&=ik\,a\cdot(\omega-z) A(\omega),\\
 h_D:=K_D((a\cdot\nu)\bar q_D)&=Q_D g_a,\quad
 g_a(\theta)=\frac{ik^2}{4\pi}a\cdot(\theta+\bar z)\,\overline{A(-\theta)}.
 \end{split}                                                       \tag{4}
\]
\(g_a\) 是两壁的**同一个**球面密度，实解析且几乎处处非零。

为看清式 (4) 和原切向残差的关系，用 \(\mathcal D_D=(P_D^+)^{-1}\nabla P_D^+\)。对光滑值，由[生成元公式](../boundary-generators.md)
\[
 \mathcal D_D f=\nabla_\Gamma f-(\operatorname{div}_\Gamma\nu)\nu f-\Lambda_D^+(\nu f).
\]
取 \(\mathcal D_D q_D=ikzq_D\) 的共轭并改回出射算子，就有
\[
 \mathcal D_D\bar q_D=-ik\bar z\,\bar q_D-2iK_D(\nu\bar q_D).
\]
原题 \(z=d\) 实时，[第四轮](round-four-cauchy.md)的残差因此满足
\[
 R_d(\bar q_D)=2i\,\nu\times\big(K_D(\nu\bar q_D)+kd\,\bar q_D\big).
\]
以下使用未作叉积的校正项 \(h_D\)。这里没有假设切向残差仍在第四轮的有限维空间 \(\mathcal X\) 中，也没有主张仅从叉积能恢复被消去的法向分量。

## 3　稠密生成与精确可达

令
\[
 L^\pm f=\partial_{\nu_I}P_O^\pm f|_{\Gamma_I}
             -\Lambda_I^\pm(P_O^\pm f|_{\Gamma_I}),\qquad J=L^+-L^- .
\]
这就是[两壁传递公式](../two-wall-density-transfer.md)。两壁相隔正距离，\(L^\pm:X_O\to X_I\) 有界，\(P_I^\pm L^\pm f=P_O^\pm f\) 于 \(I\)。夹层模态向两边延零，所得分布源分别为外、内法向迹的一正一负，故两种 \(L^\pm\) 都把同一模态的外迹送至内迹。

记 \(M^+\) 是所有
\[
 \big(p(\mathcal D_O)h_O,\ p(\mathcal D_I)h_I\big)
\]
的复线性张成，\(p\) 是两壁共用的任意三元多项式。\(M^-=\overline{M^+}^{\,\rm conj}\) 表逐点共轭。则在 \(X_O\times X_I\) 中
\[
 \operatorname{cl}(M^\pm)=\operatorname{graph}L^\pm,\qquad
 \operatorname{cl}(M^++M^-)=X_O\times X_I.                           \tag{5}
\]
各导数对就是 \(Q_D[p(ik\theta)g_a]\)。因为球面多项式稠密且乘以 \(g_a\) 的值域稠密，这些入射在 \(L^2\) 中稠密。再用 \(Q_O(L^2)\) 的稠密性与 \(L^+Q_O=Q_I\) 得到第一张图，共轭给另一张图。

为证明两图之和稠密，定义反线性算子 \(\mathcal U_D g=Cg-ic C F_D g\)。式 (1) 给 \(Q_D\mathcal U_Dg=\overline{Q_Dg}\)，所以 \(\mathcal U_D\) 为有界对合。于是
\[
 J Q_O=Q_I(1-\mathcal U_I\mathcal U_O)
       =Q_I\mathcal U_I(\mathcal U_I-\mathcal U_O).
\]
由于 \(\mathcal U_I-\mathcal U_O=-ic C\Delta\) 的值域稠密，\(J\) 也有稠密值域。两图之和包含 \((0,J f)\) 以及一整张图，得式 (5)。

不过
\[
 P_I^+J f=ic\,H(B_O f-B_I L^- f).                                 \tag{6}
\]
这是由同号传递与式 (1) 直接相减所得。由式 (2)，\(J(X_O)\cap T_I=0\)。若两图之和的一个元素落在 \(T_O\times T_I\)，先减掉与其外迹对应的同一模态的双迹，余项必为 \((0,J f)\)，故为零。这证明
\[
 (\operatorname{graph}L^+ +\operatorname{graph}L^-)\cap(T_O\times T_I)
  =\{(\partial_{\nu_O}w,\partial_{\nu_I}w):w\ \text{为同一夹层模态}\}.
\]
此处右边用的是**完整图之和**。若只允许有限次多项式操作形成 \(M^++M^-\)，由式 (2) 与共轭公式，每个分量都在 \(Q_D(L^2)\)，故与 \(T_O\times T_I\) 的交仅为零。

## 4　单位模态偏差的代价

对任意 \(\|t\|_{X_I}=1,\ t\in T_I\)，若
\[
 \|f^++f^-\|_{X_O}+\|L^+f^++L^-f^--t\|_{X_I}\le\varepsilon ,
\]
则每个 \(0<\delta<1\) 都有 \(\varepsilon_0>0\)，使 \(0<\varepsilon<\varepsilon_0\) 时
\[
 \min(\|f^+\|_{X_O},\|f^-\|_{X_O})\ \ge\ \varepsilon^{-1+\delta}.       \tag{7}
\]
阈值可以依赖固定几何、波数、指数方向和 \(\delta\)，对单位模态 \(t\) 一致。该结论衡量外壁密度本身的范数，没有假定多项式次数或系数归一。

确实，\(\|Jf^+-t\|\le C_0\varepsilon\)。写 \(t=\alpha q_I+\beta\bar q_I\)，则 \(|\alpha|+|\beta|\) 一致有界且有正下界。固定 \(x_0\in I\)，取实单位向量 \(b\perp\Re z,\Im z\)，令
\[
 \rho=|\Re z|\ge1,\quad \xi=\Re z/\rho+ib,\quad
 D_n u=(ik)^{-n}(\xi\cdot\nabla)^n u(x_0).
\]
有 \(\xi^2=0,\ \xi\cdot z=\xi\cdot\bar z=\rho,\ |\xi\cdot\theta|\le1\)。下列两个估计所用常数可取相同的 \(C>1\)。
\[
 |D_nP_I^+e|\le C^{n+1}n!\|e\|_{X_I},\qquad
 |D_n H B_D f|\le \frac{C^{n+1}}{n!}\|f\|_{X_D}.                    \tag{8}
\]
前者沿复直线 \(x_0+s\xi\) 对单层核用 Cauchy 估计。因到内壁有正距离，平方根在正实距离处的分支可在统一小圆盘内选取，连同一次壁面导数均有界，故控制 \(H^{1/2}\) 范数。后者用 \((\xi\cdot\theta)^n\) 是纯 \(n\) 阶球谐函数，故与 \(e^{ik\theta\cdot(x_0-y)}\) 的所有低于 \(n\) 阶 Taylor 项正交。余项连同一次 \(y\) 导数都由 \(C^{n+1}/n!\) 控制，再与壁面密度配对。校正项 \(H C A\) 也满足后一个估计，因为 \(C A=-B_I\bar q_I\)。

将式 (8) 用于式 (1)、(6) 及误差，有
\[
 \rho^n|\alpha p_z(x_0)+(-1)^n\beta\bar p_z(x_0)|
 \le C^{n+1}\left(n!\varepsilon+\frac{1+\|f^+\|}{n!}\right).
\]
每两个相邻阶中总有一阶左端有统一正下界。取
\[
 N=\left\lfloor(1-\delta/2)\frac{\log(1/\varepsilon)}
                                      {\log\log(1/\varepsilon)}\right\rfloor
\]
并在 \(N,N+1\) 中选这一阶。此时 \(\log(n!)=(1-\delta/2+o(1))\log(1/\varepsilon)\)，故第一项趋零，第二项迫使 \(\|f^+\|\) 超过式 (7) 右端且比例趋于无穷。由外端误差也得到 \(\|f^-\|\) 的结论。对一般两端夹层模态目标，先减掉外迹所确定的同一模态的双迹，再按内迹残差大小归一，即得对应的固定目标结论。没有证明此下界最优。

## 5　一个轴恢复复结构的适用范围

这是另行推导，未包含在送审命题中。以 \(\Pi_D\) 表示模去 \(T_D\) 的商映射，取任一非零实轴 \(a\)，在实模态迹空间上定义
\[
 \begin{split}
 B_{D,a}f&=\Pi_D K_D((a\cdot\nu)f),\\
 A_{D,a}f&=\Pi_D\big[\partial_{a_T} f-(\operatorname{div}_\Gamma\nu)(a\cdot\nu) f
                -\tfrac12(\Lambda_D^++\Lambda_D^-)((a\cdot\nu)f)\big].
 \end{split}
\]
在匹配假设下，\(B_{D,a}\) 单射，因为式 (2)、(3) 先给 \((a\cdot\nu)f=0\)，再由 \(a\cdot\nu\ne0\) 的非空开片和模态 Cauchy 唯一性得到 \(f=0\)。由 \((A_{D,a}-i B_{D,a})q_D=0\)，有唯一实线性算子
\[
 J_0(\Re q_D)=-\Im q_D,\qquad J_0(\Im q_D)=\Re q_D,\qquad
 A_{D,a}=B_{D,a}J_0,\quad J_0^2=-1 .
\]
从任一固定轴可恢复同一个 \(J_0\)。这只是匹配时一阶导数不离开模态空间的推论，复指数同样通过，不能计作新的排除。

单壁三个轴合成六列的独立性还需排除法向关系，不能把固定轴单射直接套三次。**两壁合用则六列独立。** 用同一实模态基识别两壁，若合并后有非零关系，可取实关系，故存在 \(a\in\mathbb C^3\setminus\{0\}\)，使两壁均有 \(\Re((a\cdot\nu)q_D)=0\)。这是由商映射上的关系先用式 (2)、(3) 消去 \(K_D\) 得到。取式 (4) 中的轴改为 \(\bar a\)，该式对复轴按线性延拓成立。于是 \(h_D\) 在两壁都纯虚，且为同一非零球面密度 \(g_{\bar a}\) 的 \(Q_D\) 像。两端的 \(\mathcal U_Dg_{\bar a}\) 均须等于 \(-g_{\bar a}\)，故 \(\Delta g_{\bar a}=0\)，与式 (2) 推出的单射性矛盾。该论证要求两壁的关系相同，未证明任意单壁六列独立。

**与前几轮的差别。** [第三轮角度导数](round-three-pressure.md)研究的是远场上的角导数闭包，[跨壁代价](round-three-cost.md)考察高阶试验归一化的代价。这里固定一个物理虚部项，在两张壁的密度空间上同时考察出射图、入射图、两图之和的闭包及精确相交，误差是 \(H^{-1/2}\) 双壁残差。证明没有排除真正需要的同模态双迹。要靠此路径反证，仍需从真实匹配推出某个不同模态组合可由两张图以受控代价逼近的独立条件。

## 6　验证记录

第 1 至 4 节中两张传递图的闭包、两图之和的稠密性、同模态相交和式 (7) 已获 Danus 独立 AI 审稿接受，见[事实 a6436c7282144a44](../../experiments/danus/signed-runs/round5-cauchy/a6436c7282144a44.md) 和[回执 3101eee6e21dc60d](../../experiments/danus/signed-runs/round5-cauchy/receipt.json)。残差展开、第 3 节末的有限操作补充和第 5 节不在送审结论内。全文未经 Lean 内核验证。
