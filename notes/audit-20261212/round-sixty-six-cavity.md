# 第六十六轮　空腔节域分割与第 41 轮矩阵的路径构造

[严格矩阵问题](round-forty-one-cross.md) · [完整拼接](round-thirty-eight-assembly.md) · [静态输入的反例](round-sixty-six-counter.md) · [本轮报告](round-sixty-six.md)

**结论。** 在下述趋近空腔的实体列上，若所有取值矩阵之差都不能严格分离，则极限波数必须命中真实腔室的 Dirichlet 谱。还必须有**同一个实本征函数**，使充填体在腔室中的部分趋于该函数若干完整节域的并。只要排除这个几何条件，就能实际构造第 41 轮矩阵。例子包括本轮在两张壁上击穿全部静态相位检验的真实二重夹层。

全程固定每次实验的波数 \(k>0\) 和一个实单位入射方向 \(d\)，比较两非空有界连通光滑三维声软域，各自外域连通，入射 \(e^{ikd\cdot x}\)，总场零迹，散射修正 Sommerfeld 出射，观测全方向复散射远幅。极限中允许 \(k_n\to k>0\)。在严格嵌套 \(I\Subset O\) 情形用连通夹层 \(\Omega=O\setminus\bar I\) 在 \(k_n^2\) 处的全部复 Dirichlet 模态，按体积 \(L^2\) 规范化。\(q_D\) 取实体 \(D\) 指向流体的法导，\(L_D=S_D^+q_D\)，层核为 \(e^{ik_n r}/(4\pi r)\)。夹层模态零延拓为 \(w=L_O-L_I\)。记 \(F=L_O|_O\) 的整行列函数。任一真实匹配必给出 \(Fz=e^{ik_n d\cdot x}\) 于整个 \(O\)。

## 一　由取值差显式构造原矩阵

[路径提升 37b84467465b8c98](../../experiments/danus/signed-runs/round66-path/37b84467465b8c98.md) · [复核](../../experiments/danus/signed-runs/round66-path/verification.json)

更一般地，\(F\) 为连通开集 \(K\) 上一行 \(m\) 个 Helmholtz 解，可取完整拼接的共同场。选 \(D\subseteq K\) 为一张原壁的实体，要求内侧限制光滑到壁。若存在有限个点和实数使
\[
 L=\sum_s a_s(F(x_s)^*F(x_s)-F(y_s)^*F(y_s))\succ0,\qquad x_s,y_s\in K,       \tag{1}
\]
则任意一张原壁上都能构造严格证书。

令 \(p_j=\partial_j F/(ik)\)，\(U=[F,-p_1,-p_2,-p_3]\) 作为到 \(L^2(D)\) 的行映射。对 \(x\in K\)，用 \(e_x\) 表示在 \(\operatorname{ran}U\) 上先延拓后取值。由唯一延拓这在有限维列空间有定义。取 \(K\) 中从 \(y_s\) 至 \(x_s\) 的折线 \(\gamma_s\)，设
\[
 C=[0,C_1,C_2,C_3],\qquad
 C_j=ik\sum_s a_s\int\dot\gamma_{s,j}(t)\, e_{\gamma_s(t)}^* F(\gamma_s(t))\,dt.
\]
\(F^*C_j\) 为反厄米矩阵。记 \(\pi\) 读出四个对角块之和及三组 \(0j,j0\) 块之和，则
\[
 \pi(U^*C+C^*U)=(L,0,0,0).
\]
对角和是沿路径的 \(ik\sum_j\dot\gamma_j(F^*p_j-p_j^*F)\) 积分，恰为模平方矩阵的端点差。因此当 \(\tau>0,\ \tau\|C\|^2<\lambda_{\min}(L)/4\) 时
\[
 Z_b=(U-\tau C)^*(U-\tau C)+\tfrac\tau4\operatorname{diag}_4(L)-\tau^2 C^*C
 \succ0,\qquad \pi(Z_b)=\pi(U^*U).
\]
令 \(R\) 逐列取 \(U\) 的 Dirichlet 迹所产生的出射远幅，\(T\) 在联合远幅列空间恢复这些值迹。写 \(f=\gamma F,\ v_j=\gamma p_j,\ n=\sum\nu_j v_j,\ s=x\cdot\nu\)，\(\nu\) 为实体外法向。按[第 42 轮体积恒等式](round-forty-two-normal.md)取
\[
 H=T^*[s f,(s v_j-2x_jn+(2i/k)\nu_j f)_j].
\]
对第 41 轮所有箭形测试 \(\mathcal A\)，有 \(\Re\operatorname{tr}(H^*R\mathcal A)=\operatorname{tr}(U^*U\mathcal A)\)。所以取正的 \(\rho\) 满足 \(\rho\|H\|^2<4\lambda_{\min}(Z_b)\)，
\[
 Z_\infty=(R-\rho H/2)^*(R-\rho H/2)+\rho Z_b-\rho^2 H^*H/4
\]
严格正定且 \(\pi(Z_\infty)=\pi(R^*R)\)。这里允许单层远幅有核及内 Dirichlet 共振。取值在候选几何的计算场上进行，无须增加入射。内场评价和远场恢复的范数可能沿退化几何发散，不能把 (1) 的一致裕量搬到最终矩阵上。

## 二　先看局部通道和任意截断球

[通道定理 91099f1358a23804](../../experiments/danus/signed-runs/round66-trap/91099f1358a23804.md) · [复核](../../experiments/danus/signed-runs/round66-trap/verification.json)

固定 \(O_n\subset B_R\)，连通开集 \(V\supset\{|x|>R\}\)，球 \(\bar B\subset V\cap B_R\)，\(|O_n\cap B|\ge v>0\)。若所有夹层单位模态在 \(\Omega_n\cap V\) 的平方质量一致趋零，而
\[
 \inf_{X\succeq0,\ \operatorname{tr}X=1}
                 \operatorname{osc}_{O_n}(F_n X F_n^*)\longrightarrow0,     \tag{2}
\]
则对**任意固定** \(t>R\)，
\[
 \operatorname{dist}\big(k_n^2,\operatorname{spec}(-\Delta^D_{B_t\setminus\bar I_n})\big)
                   \longrightarrow0 .
\]
只须一个截断半径上保持正谱距即可排除。相应地给定正谱距、体积下界和紧正频带，有统一正容差与取值差裕量。以下各段若无模态，直接由夹层归约排除，故只讨论 \(m_n>0\)。

**证明要点。** 维数由包围球计数有界。对角化 (2) 中的 \(X\) 并把特征值平方根乘进模态，得到至多固定多个正交列 \(w_j\)，平方范数和一，第一列范数有正下界。每列都有分布不等式
\[
 (\Delta+k_n^2)|w_j|\ \ge\ |q_I|\delta_{\partial I_n}+|q_O|\delta_{\partial O_n}.      \tag{3}
\]
两项同号，由内部 Kato 和边界模长的一阶法向展开得到。正源质量有界，在 \(V\) 中局部趋零。取弱测度极限，层势在局部 \(L^2\) 强收敛，因去掉距离 \(r\) 内的核奇性只付 \(O(\sqrt r)\) 的代价。外层势各极限在 \(V\) 解析且远处衰减。由 \(|O_n\cap B|\ge v\) 和振幅差趋零，极限模平方和在正体积集为常数。解析性迫使它在 \(V\) 为常数，衰减迫使常数为零，所以外层势各列在**整个移动的** \(\bar O_n\) 上一致趋零。

第一列的内层势 \(u_n=L_{nI}\) 在 \(\bar I_n\) 上一致小，在夹层上 \(L^2\) 质量不消失，包围球外局部趋于零。取 \(f_n=\chi u_n\)，截断支在 \(B_t\)，在 \(\bar B_R\) 邻域为一，则 \((\Delta+k_n^2)f_n=-q_I\delta_{\partial I_n}+r_n,\ \|r_n\|_2\to0\)。把复值 \(f_n\) 径向投影到半径 \(s_n>\sup_{\bar I_n}|u_n|\) 的闭盘，取 \(s_n\to0\)，得 \(p_n\)。用该投影在两个实方向上的导数特征值介于零和一，及跳跃公式，
\[
 \|\nabla p_n\|_2^2\le\Re\int\nabla f_n\cdot\nabla\bar p_n
 \le s_n\left(\int|q_I|+\|r_n\|_1+k_n^2\|f_n\|_1\right)\to0.
\]
因此 \(f_n-p_n\in H^1_0(B_t\setminus\bar I_n)\) 非退化，方程残差在 \(H^{-1}\) 趋零。谱展开即得结论。

**恢复 (1)。** 若 (2) 左侧统一大于 \(c_0>0\)，则所有点差矩阵及其负的闭凸包对每个迹一半正定矩阵的支撑值至少 \(c_0\)。有限维凸极小极大定理给凸包中有矩阵 \(\succeq c_0\,\mathrm{Id}\)。在普通凸包中逼近并用 Carathéodory，至多 \(m_n^2+1\) 个有序点差足以保留一半裕量。反之若无一致裕量就取子列满足 (2)。只用取值差作充分分离，未声称任意零振幅协方差都是真实入射。

## 三　允许共振、任意重数和直径无界

[嵌套空腔 4d79727ca4b287e4](../../experiments/danus/signed-runs/round66-nodal-retry/4d79727ca4b287e4.md) · [复核](../../experiments/danus/signed-runs/round66-nodal-retry/verification.json) · [初次网关故障](../../experiments/danus/signed-runs/round66-nodal/receipt.json)

固定光滑有界连通 \(C\Subset S\)，各自外域连通，\(M=S\setminus\bar C\) 连通。若
\[
 |M\setminus I_n|\to0,\qquad
 \operatorname{cap}(\bar I_n\cap F)\to0\quad(F\Subset C\ \text{紧}),\qquad
 \liminf_n\lambda_1(O_n\setminus\overline{S_{-h}})>k^2 ,                  \tag{4}
\]
其中 \(S_{-h}=\{x\in S:\operatorname{dist}(x,\partial S)>h\}\)，\(0<h<\operatorname{dist}(\bar C,\partial S)/3\) 固定，谱按 \(H^1_0\) 定义。末项也可用 \(\limsup|O_n\setminus S|<4\pi(\pi/k)^3/3\) 代替，选足够薄的领圈用 Faber–Krahn 即可。

若 (2) 成立，则 \(k^2\) 必为 \(C\) 的本征值，并可抽子列使 \(O_n\cap C\) 按测度收敛到同一个非零实 Dirichlet 本征函数的若干完整节域的非空并。简单谱时极限体积只能在有限张子集和表中。这个结论也适用于原始物理匹配列，因为它们给出迹一秩一的零振幅协方差。

1. 单位模态 \(w_n\) 的梯度有界。由材料填充和 Sobolev，任何弱极限在 \(M\) 为零。选光滑 \(\chi\) 在 \(\overline{S_{-h}}\) 邻域为零、在 \(S\) 外为一、在材料领圈紧集内过渡。令 \(g=\chi e^{a\min(\operatorname{dist}(x,S),T)}\)。则
\[
 \int(|\nabla(gw_n)|^2-k_n^2|gw_n|^2)=\int|\nabla g|^2 |w_n|^2.
\]
   右端至多为趋零的过渡项加 \(2a^2\|g w_n\|_2^2\)，以外部谱距吸收。令 \(T\to\infty\) 得外部指数加权质量趋零。故有全局强 \(L^2\) 紧性、统一 \(L^1\) 界，极限支撑在 \(\bar C\)。维数也有界，否则可抽出任意多个固定能量界下的正交极限。
2. 仍用 (3) 和第 2 节的协方差分解。现在远源半径 \(R\) 外对紧集的贡献为 \(O(1/R)\)，因总变差有界。两层势的极限在 \(C\) 的连通外域解析。材料固定球中 \(O_n\) 占比趋一，故第 2 节的常数论证仍适用。每一外层势在 \(\bar O_n\) 一致小。
3. 取不退化的第一列，\(u_n=L_{nI}\) 在 \(\bar I_n\) 一致小，局部 \(L^2\) 极限 \(u\) 支撑在 \(\bar C\)，且不为零。局部能量恒等式的额外壁项为 \(\Re\int\psi q_I\bar u_n\)，由壁面一致小和总变差有界趋零。由此 \(u\in H^1_0(C)\)。由容量收敛在 \(C\) 内移除 \(\bar I_n\) 后测试，得 \((\Delta+k^2)u=0\)。
4. 在 \(C\) 中 \(w_n+1_{O_n}u_n=1_{O_n}L_{nO}\)。令 \(w\) 为模态强极限，取几乎处处收敛子列，得 \(1_{O_n}\to-w/u\) 于 \(u\ne0\) 处。后者是局部 \(H^1\) 二值函数。任取非零实相 \(v=\Re(e^{i\alpha}u)\)，每个 \(v\ne0\) 的分支都在 \(u\ne0\) 内，故其上商恒定。实零集体积零，且 \(w\ne0\)，得到非空节域并。按正高度截断各节域限制再施加极小极大原理，可知节域有限。

## 四　横交与隐藏接触

[完整拼接定理 45178cfdc3a08cd5](../../experiments/danus/signed-runs/round66-cross-retry/45178cfdc3a08cd5.md) · [复核](../../experiments/danus/signed-runs/round66-cross-retry/verification.json) · [初次网关故障](../../experiments/danus/signed-runs/round66-cross/receipt.json)

令 \(G\) 为公共无界外域，\(K=\mathbb R^3\setminus\bar G\)，\(Q_i=K\setminus\bar D_i\)。要求 \(K\) 连通，公共暴露交点横交，隐藏接触不受约束。[第 38 轮](round-thirty-eight-assembly.md)给完整实空间的复化，按 \(\sum_i\|W_i\|_2^2\) 规范，\(W_i\) 为 \(Q_i\) 上的零延拓模态。记 \(L_i=S_i^+q_i\)，\(F=W_1+L_1=W_2+L_2\)，在 \(K\) 内满足自由方程。

取同一 \(S\)，允许两个固定腔室 \(C_i\Subset S\) 彼此相交或为空，非空时光滑有界连通且外域连通。每个有差室的指标要求
\[
 |(S\setminus\bar C_i)\setminus D_{in}|\to0,\quad
 \operatorname{cap}(\bar D_{in}\cap B)\to0\quad(B\Subset C_i\ \text{紧}),\quad
 \liminf_n\lambda_1(Q_{in}\setminus\overline{S_{-h}})>k^2 .
\]
\(h\) 比每个非空腔室到外壁间距的三分之一还小。在 (2) 改用 \(K_n\) 与完整拼接列。则至少一个非空腔室 \(C_i\) 在 \(k^2\) 共振，且**充填体** \(K_n\cap C_i\) 依测度趋于相应实本征函数的非空节域并，允许抽子列。

关键是全空间测度不等式
\[
 (\Delta+k_n^2)(|W_1|+|W_2|)
             \ge |q_1|\delta_{\partial D_1}+|q_2|\delta_{\partial D_2}.      \tag{5}
\]
两个模长各自给非负分布。在 \(K\) 内每一张壁由自身模态供给 Kato 边界项，即使两壁内部重合也逐项成立。在暴露的单张壁 \(i\) 上，\(W_i\) 两侧都为零，另一列 \(W_j=L_i-L_j\) 在材料侧的法导是 \(q_i\)，所以由**另一列**供给相应壁项。暴露交线对两壁面积零，非负测度不会遗漏负项。于是第 3 节的指数紧性和层势步骤对两列都适用。先在材料领圈向无穷远的通道内推出共同列在 \(K_n\) 一致小，再用各自材料填充得到极限层势支撑在各自 \(\bar C_i\)。对非零极限列在 (4) 后的第 4 步把 \(1_{O_n}\) 换成 \(1_{K_n}\) 即得分割。该推理没有将公共无界外域中的场相等延续到任意隐藏口袋。

若上述必要条件不成立，(1) 对 \(K_n\) 中点成立，第一节传回任一原壁的第 41 轮矩阵。几何前提缺失时，这一极限方法没有给出严格性。

## 五　一小片埋藏球面已经足够

[局部球面 17aa48baf6a472f0](../../experiments/danus/signed-runs/round66-patch/17aa48baf6a472f0.md) · [复核](../../experiments/danus/signed-runs/round66-patch/verification.json)

在第 3 节的条件下，另取闭球 \(\bar B_a(y)\subset C\)。若 \(\partial C\) 关于 \(y\) 是光滑非常半径图，且存在一个以球面点为中心、紧含于 \(C\) 的小球 \(U\)，使 \(O_n\cap U\) 依测度趋于该球面的一侧，则无须假定 \(k^2\) 避开 \(C\) 的谱即可得一致取值差裕量和逐体严格远场证书。

若节域并在这个小球内恰占一侧，其实本征函数必在整片界面上为零。任何非零点都会给一个零点自由的小邻域跨过两侧。由解析性，整球面为零。在球内展开为正则球谐，只有 \(j_\ell(ka)=0\) 的角阶能出现。由[不同阶正零点分离](../../experiments/danus/signed-runs/round65-counter-jets/ebf960b862f2acb2.md)至多一阶。因此该函数由延拓在整个 \(C\) 等于 \(j_\ell(kr)Y_\ell(\omega)\)。在 \(Y_\ell\ne0\) 的稠密方向上，外壁半径须落在径向因子的离散零集中，连续性迫使半径为常数，矛盾。

**同时检验静态反模型。** 对[本轮反驳第 2 节](round-sixty-six-counter.md)取缩放前几何，先固定充分大的 \(a\)，令 \(b=a+\pi\)，再固定充分小的非零 \(t\)，最后缩小两条贯孔的孔径。取 \(S=B_{b+1}\)，\(C=\{r<b+tP_2(\theta_3)\}\)。材料损失体积趋零，内体从未进入 \(C\)。外侧比较域在厚度 \(1+h\) 的球环中，首值至少 \(\pi^2/(1+h)^2\)，超过趋近一附近的波数平方。离开极点取球面片，实际界面在该处就是 \(r=a\)。因此这些完整二重夹层同时满足两件事。

* 所有允许相位和原点下，两壁的静态半正定输入都不可能成立。
* 取值矩阵差有一致正裕量，并能按第 1 节逐体构造第 41 轮严格证书。

当 \(t\) 和孔径一起退化到零时，极限可能是常半径，这个反证不能照搬。这里没有证明静态输入在真实稳定维数一的分支必败或必成。

全篇为纸笔与独立 AI 复核。最初的 [cross](../../experiments/danus/signed-runs/round66-cross/receipt.json) 和 [nodal](../../experiments/danus/signed-runs/round66-nodal/receipt.json) 都在审稿后遇到网关 HTTP 500，重投后才计作入图。Lean 核验见[本轮汇总](round-sixty-six.md)。
