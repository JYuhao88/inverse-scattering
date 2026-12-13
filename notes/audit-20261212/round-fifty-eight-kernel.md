# 第五十八轮　严格正定权的额外障碍究竟是哪一列

[本轮总览](round-fifty-eight.md) · [上一轮投影和 Pauli 矩阵](round-fifty-seven-dual.md) · [双壁共振](round-fifty-seven-moment.md) · [常值出射响应](round-fifty-eight-capacitance.md)

## 1　精确结论

取两个三维非空有界连通光滑声软域 \(I\Subset O\)，各自外域连通。给定 \(k>0\)。匹配专指同一束 \(p_d=e^{ikd\cdot x}\)、实单位方向 \(d\)、零总场 Dirichlet 迹、散射修正满足 Sommerfeld 条件时，所有观察方向的复散射远场完全相同。以下先排除同心球，该情形已有[显式严格正定权](round-fifty-seven-pencil.md)。

沿用[完整拼接](round-thirty-eight-assembly.md)。嵌套情形可具体取夹层 \(Q=O\setminus\overline I\) 的全部 Dirichlet 本征函数 \(w\)，在 \(k^2\) 处令
\[
 f=w^{0}+S_I^+ q_I=S_O^+ q_O\quad\text{于 }O,\qquad
 q_I=\partial_{\nu_I}w,\quad q_O=\partial_{\nu_O}w .
\]
\(w^0\) 向 \(I\) 零延拓，法线从各自实体指向外，层势核为 \(e^{ik|x-y|}/(4\pi|x-y|)\)。令 \(E\) 为全部这样的 \(f\) 的复空间。非零候选才需要下述检验。两壁联合值迹为 \(B\)，对 \(P_i=\partial_i/(ik)\) 的迹取 \(T_i\)，使用同一线性读数，在全部值迹和导数迹联合张成上单射。记
\[
 m=\dim E,\quad n=\dim\ker B,\quad b=\operatorname{rank}B=m-n,\qquad
 \mathcal T=(T_1,T_2,T_3)^{\mathsf T}.
\]
迹核的场基行 \(N\) 在 \(L^2(I)\) 中正交归一。所有在 \(O\) 上光滑至壁且同时在两壁零迹的 Helmholtz 解都在这个核中，证明见[上一轮第 2 节](round-fifty-seven-dual.md)。

**定理。** 在 \(n\le9\) 或 \(b\le7\) 时，存在厄米矩阵 \(H\succ0,\ G_i=G_i^*\) 使
\[
 \sum_i T_i^*H T_i-B^*HB+i\sum_i(B^*G_iT_i-T_i^*G_iB)\succ0                 \tag{1}
\]
当且仅当同时满足

1. 没有任何实单位方向匹配。
2. \(\ker\mathcal T=0\)。

因此覆盖 \(m\le17\)，也可只控制两块中一块而允许另一块任意大。更一般地，第 3 节的特定矩阵铅笔最大秩不超过七即可。若已有第 57 轮条件 (C)，这一部分没有秩限制，尤其保留横交结果。

第 2 条是明确的线性单射性。违反它的列是**已经属于 \(E\)** 的共同 Schiffer 场，即在两张壁各取非零常值且梯度全零的 Helmholtz 解。给定这类解，仍须检验两壁外部常值出射场是否续接。[单体响应的必要条件](round-fifty-eight-capacitance.md)可先做筛选。上一轮的 (C) 会排除所有内部共同 Schiffer 场，未利用入射场能否由出射层势装配。这里无需假设内部 Schiffer 问题已解决，也未证明两种假设在真实几何上严格分离。

**对偶信息。** 仅假定第 2 条，在上述维数范围内，所有
\[
 X\succeq0,\qquad T_iXB^*=BXT_i^*,\qquad
 \Delta=BXB^*-\sum_i T_iXT_i^*\succeq0                                  \tag{2}
\]
的可见协方差 \(BXB^*\) 恰好构成全部真实匹配波列 \((Bp_d)(Bp_d)^*\) 的非负组合锥。只有 \(X=0\) 给零读数。此处没有声称每个 \(X\) 本身都分解成真实匹配波。第 49 轮的等式约束与这里的不等式要区分。

## 2　从投影得到正核

[原生审稿 cb08fb28149b37b4](../../experiments/danus/signed-runs/round58-kernel/cb08fb28149b37b4.md) · [核验](../../experiments/danus/signed-runs/round58-kernel/verification.json)

令 \(0\ne X=CC^*\) 满足 (2)，取满列秩分解并右乘酉矩阵，使 \(BC=[U,0]\)，\(U\) 有 \(\ell\) 个独立列。由 (2) 有 \(T_iC=U[D_i,A_i]\)，\(D_i=D_i^*,\ \sum_iD_i^2\preceq1\)。若 \(\ell=0\)，所有列的 Cauchy 数据消失，矛盾。对应 \(U\) 的场基行 \(V\) 满足
\[
 P_i V=V D_i+N B_i .
\]
令 \(E_i=P_iN,\ A=N^*V,\ J=V-NA\)，星号用 \(L^2(I)\)。由 Dirichlet 交换子和分部积分，
\[
 N^*E_i=0,\quad E_i^*E_j=E_j^*E_i,\quad\sum E_i^*E_i=1,\quad
 C_i=E_i^*J=N^*P_iV=A D_i+B_i .
\]
投影 \(\sum_iP_i^2V=V\) 得 \(\sum_i C_iD_i=A\)，投影混合偏导给 \(C_i D_j=C_jD_i\)。

对三元组取 \(S_\sigma=\sum_i\sigma_i\otimes S_i\)，单个矩阵取自旋因子上的恒等。由 Pauli 反对易关系
\[
 E_\sigma^* E_\sigma=1,\qquad E_\sigma B_\sigma=J_\sigma(1-D_\sigma^2).
\]
\(E_\sigma B_\sigma J_\sigma^*\) 自伴，故可由等距 \(E_\sigma\) 压缩得到
\[
 Z=B_\sigma J_\sigma^* E_\sigma=1\otimes R+\sum_i\sigma_i\otimes Z_i,\qquad
 J_\sigma B_\sigma^*=E_\sigma Z.
\]
\(R,Z_i\) 都厄米。取标量和三项 Pauli 分量，分别有
\[
 \sum_i E_i Z_i=0,\qquad
 J B_i^*=E_iR+i\sum_{j,l}\epsilon_{ijl}E_j Z_l .                        \tag{3}
\]
尤其
\[
 R=\sum_i B_i C_i^*
   =\sum_i B_iB_i^*+A(1-\sum_iD_i^2)A^*\succeq0 .                       \tag{4}
\]
第 57 轮曾允许 \(R\) 不定。这里必须使用 (2) 中不等式的方向，该改进不能移用于不定分离矩阵。式 (4) 的矩阵部分见 [Lean](../../InverseScattering/KernelFaces.lean)。

设 \(d=P^x-\overline P^{\,y}\)、\(e=P^x+\overline P^{\,y}\)，其中 \(\overline P^{\,y}=-\partial_y/(ik)\)。在本节 \(d\) 是两点同时平移的微分算子。置
\[
 W(x,y)=V(x)V(y)^*+N(x)R N(y)^*,\qquad Y_l(x,y)=N(x)Z_lN(y)^* .
\]
由 (3) 展开，得到
\[
 d W=-i e\times Y+H_0,\quad
 (H_0)_i=N(x)(B_i A^*-A B_i^*)N(y)^*.
\]
两变量各自满足 Helmholtz，故 \(d\cdot e=0\)。又由 (3) 及伴随有 \(d\cdot Y=0\)。分别取 \(e\) 的散度、\(d\) 的旋度得 \(e\cdot H_0=0,\ d\times H_0=0\)。在 \(I\times I\) 中，作用于第一变量与作用于第二变量的项正交，因为 \(N^*E_j=0\)。故只看第一变量也有散度和旋度全零。此时各分量调和且满足正波数 Helmholtz，只能为零。分变量唯一延拓给出
\[
                         dW=-i e\times Y .                             \tag{5}
\]
若 \(Y=0\)，由 (4) 分解 \(W=F(x)F(y)^*\)，使 \(F\) 为 \(E\) 中独立列。式 (5) 给 \(P_i F=F M_i\)，因为变动 \(y\) 时 \(F(y)^*\) 张满相应列空间。再代回可知 \(M_i\) 自伴、彼此对易，且平方和为恒等。共同酉对角化及连通性给出实单位方向波。两侧取迹后 \(N\) 项消失，得到所需的可见协方差分解。

## 3　控制实际出现的矩阵铅笔

令 \(Z(t)=\sum t_i Z_i\)，\(r_Z=\max_{t\in\mathbb R^3}\operatorname{rank}Z(t)\)。

**先用核维数。** [同一组三元组的分类 784d70cd5dc69ded](../../experiments/danus/signed-runs/round58-rank/784d70cd5dc69ded.md)。若 \(Z\) 的三元组非零，[上一轮法线刚性](round-fifty-seven-pencil.md)给出 \(r_Z\le n-2\)。设 \(r_Z\le7\)，压去公共核得到大小 \(s\) 的铅笔。取一个非零 \(r_Z\) 阶子式，每次增加一列构造带符号的余子式核向量。按[外幂分解](round-fifty-seven-moment.md)除去行公因子，得到 \(s-r_Z\) 个齐次次数至多三的核列 \(b(t)\)，它们在一般实参数下独立。

对**每一列**重复上轮多项式消元，
\[
 (N Z_i b(t))_{i=1}^3=t\times P\phi(x;t).
\]
\(\phi\) 的两壁 Cauchy 数据各等于某个 \(p_D(t\cdot x;t)\) 的值与梯度，代入之前总次数不超过二。两壁的空间次数若都非零，体积一阶及二阶矩刚性给出两个球，有公共 Dirichlet 模时必须同心。因此总有一壁的空间次数为零。由 Cauchy 唯一性，\(\phi\) 是参数标量倍的共同 Schiffer 场 \(\psi\)。在内壁归一到一后由实系数方程和 Cauchy 唯一性，这个 \(\psi\) 为实且与列无关。其梯度在两壁为零。

于是上述所有核列在固定一般 \(t\) 下，都被同一单射 \(b\mapsto (NZ_i b)_i\) 映入一条直线。故 \(s-r_Z=1\)。对 \(t\times P\psi\) 应用这个单射的固定左逆，即得一次核列 \(Lt\)。在严格椭圆开片的一般点，法导行的伴随属于 \(\mathbb C L\nu\)。这些行张满全部坐标空间，故 \(s\le3\)。低秩分类给 \(s=3,r_Z=2\)。由 \(L^*Z(t)L\) 从左右消去 \(t\) 可知系数全交替，\(N(L^*)^{-1}\) 无旋，从而为同一个 Schiffer 场的梯度乘常数。存在非零实 \(c\) 满足
\[
          Y_l(x,y)=i c\sum_{a,b}\epsilon_{lab} g_a(x)\overline{g_b(y)},
          \qquad g_j=P_j\psi .                                       \tag{6}
\]
这里比“另有一个秩二铅笔”更强。式 (5) 需要原来的那一组矩阵。

**也可改用可见维数。** [可见秩定理 d7a3b7bedbc53c3b](../../experiments/danus/signed-runs/round58-visible/d7a3b7bedbc53c3b.md)。假设 \(\ker\mathcal T=0,\ \ell\le7\)，只需处理 \(N\) 非空。三个 \(D_i\) 无共同核，否则 \(V\) 的非零组合被 \(\mathcal T\) 消去。断言对一般正交单位对 \(u,v\)，\(D(u),D(v)\) 也无共同核。

若不成立，令 \(t\) 是其平面的法向。下式在一般 \(t\) 有非零解，
\[
                         D_i b(t)=t_i q(t).                           \tag{7}
\]
确实，\(t\otimes q\) 属于 \(D_i\) 竖直堆叠的像是对 \(q\) 的线性条件，系数关于 \(t\) 一次。以非零子式求解并清分母，可取多项式解。对独立的 \(s,t\)，比较
\[
 t_i b(s)^*q(t)=b(s)^*D_i b(t)=s_i q(s)^*b(t).
\]
故 \(b\) 全体值与 \(q\) 全体值的张成正交。若 \(q\) 张成维数至少二，取两个独立分量多项式 \(f,g\)。六个 \(t_i f,t_i g\) 至多有一个独立线性关系，因为 \(L f=M g\) 的非零一次形式 \(L,M\) 必互素。于是 \(b\) 至少张成五维。由 \(\ell\le7\)，\(q\) 至多张成二维。

若为一维，可另取常值 \(q\)。若为二维，\(D_i\) 堆叠的像与 \(\mathbb C^3\otimes\operatorname{span}\{q(t)\}\) 的交维数至少五，故在后一个空间中至多一条线性约束。对 \(L(t)q_1+M(t)q_2=0\) 取 \((-M,L)\)，无约束时取常列。这就重新得到了齐次次数至多一的 \(q\)，用固定左逆得齐次次数至多二的 \(b\)。

在任一壁，\(P_i(Vb)=t_i Vq\)。交换局部坐标偏导得
\((t\cdot x_1)\partial_2(Vq)=(t\cdot x_2)\partial_1(Vq)\)，其中 \(x_a\) 为切向量。互素性及次数给 \(\partial_a(Vq)=c(t\cdot x_a)\)，此处 \(c\) 不依赖 \(t\)，再交换一次偏导知其为常数。因此 \(Vb\) 的 Cauchy 数据来自次数至多二的多项式 \(p_D(t\cdot x;t)\)。一壁空间次数为零会使 \(Vb\) 为固定场乘参数标量，另一壁的梯度又要平行于一般 \(t\)，只能全零，违背 \(\mathcal T\) 单射。两壁空间次数都正则由同一体积矩论证得同心球矛盾。断言得证。

最后对正向正交标架 \(u,v,t\)，有
\[
 Z(t)=i[B(u)C(v)^*-B(v)C(u)^*] .
\]
此处 \(B(u)\) 为余项 \(B_i\) 的线性组合。由 \(C_iD_j=C_jD_i\)，横排矩阵 \([C(u),C(v)]\) 消去竖排 \(D(v),-D(u)\)。后者一般有秩 \(\ell\)，所以前者秩至多 \(\ell\)。故 \(r_Z\le\ell\le7\)。只控制了 (2) 产生的特定铅笔，未对高维 \(N\) 的任意无散关系作此断言。

## 4　同时平移和指数多项式

[主定理 da7764228294d478](../../experiments/danus/signed-runs/round58-positive/da7764228294d478.md) · [核验](../../experiments/danus/signed-runs/round58-positive/verification.json)

若 (6) 发生，代入 (5)，用
\(\sum_l\epsilon_{ijl}\epsilon_{lab}=\delta_{ia}\delta_{jb}-\delta_{ib}\delta_{ja}\)、
\(P_jg_i=P_ig_j,\ \sum_j P_jg_j=\psi\)，得
\[
 L=W-c\big(\psi(x)\overline{\psi(y)}+
             \sum_j g_j(x)\overline{g_j(y)}\big),\qquad d L=0 .        \tag{8}
\]
具体地，修正括号的第 \(i\) 个同时平移导数为
\[
 g_i(x)\overline{\psi(y)}-\psi(x)\overline{g_i(y)}
 +\sum_j\big((P_i g_j)(x)\overline{g_j(y)}-g_j(x)\overline{(P_i g_j)(y)}\big).
\]
无需 \(L\) 正定。所有 \(g_j\) 都在值迹核中。若 \(\mathcal T\) 单射，\(\psi\notin E\)，故对 \(y\) 一侧用消去 \(\overline E\)、在 \(\bar\psi\) 取一的泛函即可提取 \(-c\psi\)。在有限维函数空间中点值张满对偶空间，因而 \(\psi\in\operatorname{span}\{L(\cdot,y)\}\)。该空间对每个偏导不变，因为 \(x\) 导数等于负的 \(y\) 导数，且有限维空间对逐点收敛封闭。在基中积分对易常矩阵的一阶系统，得到全空间指数多项式延拓。这和[非平面临界片定理](round-fifty-eight-spectrum.md)矛盾。因此 \(Y=0\)，第 2 节给出可见锥的单方向分解。反向由 \(T_i p_d=d_i Bp_d\) 直接验证。

若没有任何匹配，则 (2) 只有零解。将 \((H,G)\mapsto (H,\text{式 (1) 左侧})\) 的线性像与开正锥分离，若无正定证书，就存在非零半正定对 \((Y_0,X)\) 消去该像。任取 \(G_i\) 给通量等式，任取 \(H\) 给 \(Y_0=\Delta\)，从而 \(X\ne0\)，矛盾。必要性由匹配波或 \(\ker\mathcal T\) 中的非零列代入 (1) 即得。

**结论边界。** 单射性不能消去真实平面波列。任一指定 \(d\) 的波已经属于 \(E\) 时，它的导数迹是 \(d_i Bp_d\)，不会落进 \(\ker\mathcal T\)。即使 \(m=2\) 时 (6) 的旁路已排除，仍须独立排除真实的实特征方向。
