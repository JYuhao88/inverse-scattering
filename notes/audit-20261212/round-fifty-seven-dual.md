# 第五十七轮　双壁正定权、Pauli 分解与横交排除

[第 41 轮物理识别](round-forty-one-cross.md) · [第 48 轮严格 Gram 构造](round-forty-eight-gram.md) · [第 49 轮任意秩的通量检验](round-forty-nine-coupling.md)

## 1　结论和改进的范围

设 \(D_1,D_2\) 是两个不同的非空有界连通三维光滑域，各自外域 \(X_i=\mathbb R^3\setminus\overline D_i\) 连通。固定任意 \(k>0\)。实验入射为同一束 \(p_d=e^{ikd\cdot x}\)，\(d\in S^2\) 为实单位向量。总场零 Dirichlet 迹，散射修正满足 Sommerfeld 出射条件。匹配指全观察方向的复散射远场完全相同。

令 \(G\) 为 \(X_1\cap X_2\) 的无界连通分支，\(K=\mathbb R^3\setminus\overline G\)，\(Q_i=K\cap X_i\)。以下假设 \(K\) 连通，且位于 \(\overline G\) 的两壁交点均横截，允许没有这样的交点。使用[完整拼接空间](round-thirty-eight-assembly.md) \(E\)，设 \(m=\dim_{\mathbb C} E>0\)。记
\[
 P_j=\partial_j/(ik),\quad \gamma f=(f|_{\partial D_1},f|_{\partial D_2}),\qquad
 Bz=R\gamma f_z,\quad T_jz=R\gamma P_j f_z .
\]
按任意固定基把 \(E\) 写成系数列 \(z\mapsto f_z\)。两壁取各自的内部迹，\(R\) 在值迹与全部一阶导数迹的联合张成上单射。可以直接取双壁迹，也可以把两个外 Dirichlet 数据至出射远场的算子取直和，限于上述有限维范围。权允许在两张壁、不同观测角之间耦合。所有辅助计算针对给定的候选体，不要求额外物理实验。

记 \(N=(h_1,\ldots,h_n)\) 为 \(\ker B\) 在 \(K\) 上的实际场基行。以下条件只涉及**两壁同时零迹**的列。
\[
 Z_j=Z_j^*\in\mathbb C^{n\times n},\qquad
       \sum_{j=1}^3(P_jN)Z_j=0
 \quad\Longrightarrow\quad Z_1=Z_2=Z_3=0.                            \tag{C}
\]
更换 \(N\mapsto NA\) 时，对 \(Z_j\) 作逆合同变换，故条件与基无关。

**正定权定理。** 在 (C) 下，不存在任何实单位方向的匹配，当且仅当存在 \(H\succ0,\ G_j=G_j^*\) 使
\[
 \boxed{\quad
 \sum_j T_j^* H T_j-B^* H B+
 i\sum_j(B^*G_jT_j-T_j^*G_jB)\succ0 .
 \quad}                                                               \tag{1}
\]
第 49 轮在任意可见秩下证明了允许 \(H\) 不定的等价式。本轮把 \(H\) 要求为**正定**，仍允许三个通量权 \(G_j\) 不定，并改用联合读数。单壁的正权不能照搬，见[第 48 轮第 4 节](round-forty-eight-gram.md)。本轮提供的充分条件包括以下几类。

* \(n\le2\)，或 \(\{(a_j)\in(\mathbb C^n)^3:\sum_j(P_jN)a_j=0\}\) 的复维数至多二。可见秩及两体各自的内谱重数都不受限。
* 两壁至少有一个横截交点，包含藏在 \(K\) 内的交点。此时不限制任何秩。
* 严格嵌套时，若内壁有一个非实解析点，或任一实体通过第 7 节的体积分矩检验，也不限制可见秩。

这里排除的是**正定权相对于不定权的额外障碍**。如果存在实际匹配列，任何权都不能使 (1) 成立。尚未证明一般几何中这样的物理列不存在。指定方向不匹配也不能据此断言其他方向都不匹配。

第 8 节给出逐次降维的正权构造。第 9、10 节进一步问，若已有真实匹配，能否只留下这些列张成的零空间。对 \(m\le5\) 可以做到。更一般的结论以式 (8) 的二阶入射列为完整障碍，需要 (C) 和双壁值迹在微分稳定空间上单射。

## 2　为什么必须同时使用两壁

先回忆 \(E\) 的定义。写 \(L=-\Delta-k^2\)，\(w_i\in H^1_0(Q_i)\) 为弱零模，\(W_i\) 为其全空间零延拓，\(q_i\) 为各自整张光滑壁上的光滑复密度。要求
\[
 LW_i=-q_i\delta_{\partial D_i}\ \text{于 }K,\qquad
 L(W_1-W_2)=-q_1\delta_{\partial D_1}+q_2\delta_{\partial D_2}
                         \ \text{于全空间}.
\]
用核 \(e^{ikr}/(4\pi r)\) 的出射单层 \(S_i^+\)，置 \(f=W_i+S_i^+q_i\) 于 \(K\)。[完整拼接](../../experiments/danus/signed-runs/round38-joint/d2bdc43b5f38550b.md)和[单波识别](../../experiments/danus/signed-runs/round41-cross/aa5b8f07c45e8026.md)给出有限维性、在 \(K\) 上的 Helmholtz 方程，以及 \(p_d\in E\) 与真实匹配的等价性。

**零迹余项仍在原拼接中。** 若
\[
 h\in E+\sum_j P_j E,\qquad \gamma h=0,
\]
则 \(h\in\operatorname{span}N\)。事实上，在 \(\partial K\subset\partial G\) 的任一点附近，\(K\) 是一体的内侧或两体内侧之并。横交处的局部外象限连通，且碰到 \(G\)，所以属于 \(G\)。单壁处同理。每个 \(f\) 从各自体内看是光滑密度单层势，在物理内侧光滑至壁。因此 \(h\) 在 \(K\) 中光滑，一阶导数全域有界，连续零值到 \(\partial K\)，在 \(K\) 内的两壁也为零。限制到各 \(Q_i\) 后，沿最近边界点的线段可得线性距离衰减，故用距离截断与磨光得到 \(H^1_0(Q_i)\) 归属。

令 \(q_i=\partial_{\nu_i}h\) 从实体内部取，\(\nu_i\) 指向实体外。Green 公式给 \(L(\mathbf1_{D_i}h)=q_i\delta_{\partial D_i}\)。取
\(W_i=\mathbf1_K h-\mathbf1_{D_i}h\) 即得两组拼接等式。单层势等于该实体的零延拓，因为后者解同一出射源方程。拼接场在实体内等于 \(h\)，由连通延拓在 \(K\) 中也相同。仅在一壁消失的余项不必具有这个性质。

## 3　正锥分离和 Pauli 分解

若有实际匹配，则某 \(x\ne0\) 使 \(T_j x=d_j Bx\)，立刻否定 (1)。反过来假设 (1) 不可行。允许 \(H\succeq0\) 也不可行，否则加小正倍恒等即可。按[第 48 轮实迹分离](../../experiments/danus/signed-runs/round48-tilt/70f0a8c1c9bcfd53.md)，将这些输出的凸锥与开正定锥分离，得 \(0\ne X\succeq0\) 满足
\[
          \sum_j T_j X T_j^*\preceq B X B^*,\qquad
                 T_j X B^*=B X T_j^* .                                \tag{2}
\]
因为 \(H\) 被限制在正锥内，第一式只有不等号，不能直接用第 49 轮的等号定理。

取满列秩分解 \(X=CC^*\)，右酉变换使 \(BC=[U,0]\)，其中 \(U\) 有 \(\ell\) 个独立列。像包含与通量等式给 \(T_i C=[U D_i,U A_i]\)，这里开始用 \(D_i\) 表示 \(\ell\) 阶厄米矩阵，实体改称第一体、第二体。若 \(\ell=0\)，所有列在第一体上有零 Cauchy 数据，与单射性矛盾。记 \(V\) 为前 \(\ell\) 个实际场的基行，第 2 节给
\[
                    P_i V=V D_i+N B_i                                  \tag{3}
\]
其中 \(B_i\in\mathbb C^{n\times\ell}\)。不必把 \(N\) 的所有列放入 \(X\) 的像，也不需要用 \(\sum D_i^2\preceq I\)。

在第一体的 \(L^2\) 中令 \(\Pi\) 为投影到 \(\operatorname{span}N\) 的正交补，置 \(J=\Pi V,\ E_i=P_i N\)，都视为从系数空间到函数空间的映射。由可见迹独立性 \(J\) 单射。各 \(E_i\) 与 \(N\) 正交，因为对任一内 Dirichlet 零模 \(h\) 有 \(2\partial_i h=(\Delta+k^2)(x_i h)\)，而 \(x_i h\) 也为零迹，可与任一零模作 Green 配对。

取 Pauli 矩阵
\[
 \sigma_1=\begin{pmatrix}0&1\\1&0\end{pmatrix},\quad
 \sigma_2=\begin{pmatrix}0&-i\\i&0\end{pmatrix},\quad
 \sigma_3=\begin{pmatrix}1&0\\0&-1\end{pmatrix}.
\]
对三元组 \(D_i,B_i,E_i,P_i\)，记 \(D_b=\sum_i\sigma_i\otimes D_i\) 等。对单个映射 \(V,N,J\) 用 \(V_b=I_2\otimes V\) 等。反对易关系给 \(P_b^2=I\) 于两分量 Helmholtz 解上，故 \(E_b=P_bN_b\) 单射。对 (3) 再求一次 \(P_b\)，投影消去 \(N\) 后得到
\[
                      E_b B_b=J_b(I-D_b^2).
\]
特别是 \(E_bB_bJ_b^*\) 自伴。由于 \(E_b\) 单射，存在厄米 \(Z\) 使 \(B_bJ_b^*=Z E_b^*\)。例如用 \(E_b\) 的 Moore–Penrose 左逆及其伴随夹住该自伴算子，利用原算子及其伴随的像都在 \(\operatorname{ran} E_b\) 即可。

唯一展开 \(Z=I_2\otimes R_0+\sum_i\sigma_i\otimes Z_i\)，系数均厄米。取两分量的偏迹，用 \(\operatorname{tr}(\sigma_i\sigma_j)=2\delta_{ij}\) 得 \(\sum_i Z_i E_i^*=0\)。取伴随后用 (C)；在第一体内成立的 Helmholtz 恒等式自动传到 \(K\)。于是
\[
                         B_i J^*=R_0 E_i^*.                             \tag{4}
\]
关键是 \(R_0\) 可能不定。下一节通过惯性差提取至少一个实方向。

## 4　补全微分轨道，用不定惯性提取实方向

酉对角化 \(R_0\)，把非零的 \(r\) 个坐标排在前面。记相应的场行为 \(N'\)，可逆部分为 \(R'\)。由 \(J^*\) 满射及 (4)，\(B_i\) 的其余行全零。由伴随等式知 \(E_i\) 的前 \(r\) 列落在 \(J\) 的像内，故
\[
 P_i N'=V C_i+N L_i,\qquad B_i=\binom{R' C_i^*}{0}.
\]
记 \(B'_i=R' C_i^*\)，\(L_i\) 的上下两块为 \(L_i',L_i''\)。在 \(V\) 上交换两偏导并对二阶平方求和，用 (3) 后比较 \(N\) 的末块，有
\[
 L_i'' B_j'=L_j'' B_i',\qquad \sum_iL_i''B_i'=0 .
\]
对上述等式取伴随，\(R'(L_i'')^*\) 的任意对应列 \(a_i\) 满足
\[
                 C_j a_i=C_i a_j,\qquad\sum_i C_i a_i=0 .            \tag{5}
\]
所有满足 (5) 的三元组都是零。实际上 \(P_jN'a_i-P_iN'a_j\) 和 \(\sum_iP_iN'a_i\) 属于 \(\operatorname{span}N\)，又与它正交。于是向量场 \((N'a_i)_i\) 的旋度和散度都为零。各分量既调和又解正波数 Helmholtz 方程，只能为零。这给出 \(L_i''=0\)。

由此 \([V,N']\) 在三个微分下闭合，作用矩阵为
\[
 M_i=\begin{pmatrix}D_i&C_i\\R'C_i^*&L_i'\end{pmatrix},
 \qquad [M_i,M_j]=0,\qquad\sum M_i^2=I .
\]
比较对易式的右上块与反序对易式左下块的伴随右乘 \((R')^{-1}\)，再对平方和做同样计算，得
\[
 C_i Q_j=C_j Q_i,\qquad \sum_i C_i Q_i=0,\qquad
 Q_j=L_j'-R'(L_j')^*(R')^{-1}.
\]
逐列用 (5) 得 \(Q_i=0\)。故 \(H_0=\operatorname{diag}(I_\ell,R')\) 可逆且 \(M_i H_0=H_0 M_i^*\)。若 \(r=0\)，以上结论直接由 (3) 得到。

**可见维数严格大于补入的维数。** 若 \(r>0\)，取第一壁外接球接触点附近的开片，曲率比较给可逆 Gauss 微分。缩小开片，使一个法向分量处处非零，另一分量与它的比值有非零切向梯度。\(N'\) 各列的法导在每个开片上独立，否则零迹与 Cauchy 唯一性矛盾。将这些法导分别乘三个法向分量，总张成维数至多 \(\ell\)，因为它们正比于 \(P_iN'\) 的迹。该维数必大于 \(r\)。否则除以那个非零法向分量，原 \(r\) 维空间将对上述比值的乘法不变，后者的特征多项式就必须在比值的一个开区间上为零，不可能。若 \(r=0\) 已有 \(\ell>0\)。

现在 \(M_i\) 关于非退化厄米型 \(H_0^{-1}\) 自伴，且正惯性大于负惯性。对易矩阵可同时上三角化。取实向量 \(t\)，使所有非实联合对角元的 \(t\) 投影都非实，并使不同的联合对角元投影不同。只需避开有限个真子空间。若 \(t\cdot M\) 没有实特征值，则上下半平面对应的广义特征空间各自全迷向。因为通过厄米配对移项，\(t\cdot M-\lambda\) 的高次幂在另一侧变为 \(t\cdot M-\bar\lambda\) 的高次幂，在同半平面的块上可逆。这两个全迷向空间张满整个空间，会使正负惯性相等，矛盾。

在实特征值空间中取共同特征向量，其三元组由 \(t\) 的选取必为实，平方和恒等式给模长一。相应的非零场属于**原来的完整拼接**，在连通 \(K\) 上积分一阶方程即为实方向平面波的非零倍数。这证明 (1)。

**小核检验。** 若 \(n\le2\)，或第 1 节的无散三元组空间维数至多二，则任一违反 (C) 的堆叠矩阵 \([Z_1;Z_2;Z_3]\) 秩至多二。因厄米性，三个矩阵都支于同一至多二维子空间。约化到该子空间，令 \(q\) 是对应的 \(N\) 法导行。零迹给 \(q(x)Z(\nu(x))=0\)，\(Z(t)=\sum t_i Z_i\)。Gauss 映射满射，若某个实参数值可逆，就会在壁上开片有 \(q=0\)，违反 Cauchy 唯一性。一维时这迫使所有系数为零。二维时每个非零系数都是秩一厄米矩阵，若两个像线不同，实线性组合有秩二。故共用同一条像线，在对应线性形式非零处 \(q\) 消去这条线，仍然矛盾。

[正定权定理 296a3a19953a7be4](../../experiments/danus/signed-runs/round57-dual/296a3a19953a7be4.md) · [核验 920b7f11bf954e76](../../experiments/danus/signed-runs/round57-dual/verification.json)

## 5　无散关系必给出有限次多项式 Cauchy 数据

这一步和下一节用回 \(D_i\) 表示实体。若 (C) 失败，先约化到 \(Z_i\) 公共核的正交补。其上线性铅笔 \(Z(t)\) 对所有实 \(t\) 都奇异，理由与上一节相同。设其有理函数域秩为 \(s\)，则 \(1\le s\le n-1\)。选 \(s\) 个主元行和列，再添一列，以带符号的 \(s\) 阶子式构造非零 \(s\) 次齐次多项式列 \(b(t)\)，满足 \(Z(t)b(t)=0\)。记
\[
 y_i=N Z_i b(t),\qquad P=(P_1,P_2,P_3).
\]
\(y\) 非恒零，否则公共核约化与列独立性矛盾。它在两壁都为零，且 \(P\cdot y=t\cdot y=0\)。这里点积和叉积均用双线性形式。

置 \(z=P\times y\)，则 \(P\cdot z=0,\ P\times z=-y,\ t\cdot(P\times z)=0\)。用[第 49 轮的多项式消元](round-forty-nine-coupling.md)，令
\[
 P_t=t\cdot P,\quad \mathcal Q=t-P P_t,\quad \mathcal D=P\cdot\partial_t .
\]
由 \(\mathcal Q=P\times(t\times P)\) 得 \(\mathcal Q\times z=0\)。对 \(\mathcal Q_i z_j-\mathcal Q_j z_i\) 作 \(\sum_i\partial_{t_i}\)，得
\[
 (s+1)z=\mathcal Q\operatorname{div}_t z+P_t\mathcal D z .
\]
因 \([\mathcal D,\mathcal Q_i]=0\)，\(\mathcal D z\) 满足相同两式而次数降一。零次时上式强制 \(z=0\)。归纳时若 \(\mathcal D z=\mathcal Q\phi_0\)，则取 \(\phi=(\operatorname{div}_t z+P_t\phi_0)/(s+1)\)。于是
\[
                 z=\mathcal Q\phi,\qquad y=t\times P\phi ,
\]
\(\phi\) 的系数在 \(K\) 内解 Helmholtz 方程，关于 \(t\) 的次数为 \(s-1\)。

每张壁上 \(\gamma P\phi=t h_1\)，这里 \(h_1\) 由多项式整除得到，次数为 \(s-2\)，当 \(s=1\) 时为零。写 \(h_0=\gamma\phi\)。在壁坐标 \(x(u_1,u_2)\) 中 \(x_a=\partial_{u_a}x\)，有
\(\partial_{u_a}h_0=ik(t\cdot x_a)h_1\)。交换两偏导得
\[
 (t\cdot x_1)\partial_{u_2}h_1=(t\cdot x_2)\partial_{u_1}h_1 .
\]
两形式互素，故可递推
\(\partial_{u_a}h_j=ik(t\cdot x_a)h_{j+1}\)，直到 \(h_s=0\)。以 \(t\cdot x_1,t\cdot x_2,t\cdot\nu\) 为变动线性坐标，商的系数光滑。取
\[
 c_j(t)=\sum_{l=0}^{s-1-j} \frac{(-ik t\cdot x)^l}{l!}h_{j+l}.
\]
切向偏导全部抵消，故 \(c_j\) 在图上是常系数多项式。逆向有限 Taylor 平移得到
\[
 p(\sigma;t)=\sum_{j=0}^{s-1}\frac{(ik\sigma)^j}{j!} c_j(t),\qquad
 h_0=p(t\cdot x;t),\quad h_1=p'(t\cdot x;t)/(ik).
\]
所以 \(\phi\) 与环境函数 \(p(t\cdot x;t)\) 在该壁有相同的值和完整一阶梯度。相邻图在重叠开片上对开集中的 \(t\) 有 \(t\cdot x\) 取遍某个区间，两多项式相同。由壁连通性，每一壁有全局的 \(p_i\)。两壁是否共用同一个多项式，不能预先假定。

## 6　任一横截交点排除整个铅笔

取这样的交点附近的一条横交弧。两体内部相交的开象限逼近弧上每一点，所以 \(\phi\) 的各阶导数从两个体内有共同极限。对与交线切向不正交的实 \(t\)，\(t\cdot x\) 在弧上有区间值域。故 \(p_1(\sigma;t)=p_2(\sigma;t)\)，记为 \(p\)。

两张壁上 \(\phi-p(t\cdot x;t)\) 梯度都为零，其 Hessian 在交线上必须同时消去两个切平面。再用方程知共同 Hessian 同时等于
\[
       -\big(|t|^2p''(t\cdot x;t)+k^2p(t\cdot x;t)\big)
                      \nu_i\nu_i^{\mathsf T},\qquad i=1,2 .
\]
横交迫使标量为零。由于 \(t\cdot x\) 取遍区间，这只能是零多项式，进而 \(p=0\)。于是 \(\phi\) 在第一壁开片的 Cauchy 数据为零，故在 \(K\) 内为零。这样的 \(t\) 有开集，恒等性给出 \(y=0\)，矛盾。这就证明全部横交情形均有 (C)，不要求交线来自 \(G\) 一侧。

[横交定理 152513cd4ec8b70d](../../experiments/danus/signed-runs/round57-dual-cross/152513cd4ec8b70d.md) · [核验 88f0e58152d05641](../../experiments/danus/signed-runs/round57-dual-cross/verification.json)

## 7　严格嵌套时的内壁解析性与有限矩检验

设 \(\overline I\subset O\)，\(K=O\)。若 (C) 失败，则 \(n\ge3\)。对任一实体 \(D\in\{I,O\}\) 及任意实单位 \(t\)，下列 \(n-1\) 个关于 \(\omega\in S^2\) 的函数必复线性相关：
\[
               \int_D(t\cdot x)^j e^{ik\omega\cdot x}\,dx,
                         \qquad 0\le j\le n-2.                          \tag{6}
\]
事实上第 5 节的多项式 \(p\) 对 \(y(t)\not\equiv0\) 的参数必非零，否则 \(\phi(t)\) 由零 Cauchy 数据恒零。故
\[
 R(\sigma;t)=k^2p(\sigma;t)+|t|^2p''(\sigma;t)
\]
是次数至多 \(n-2\) 的非零多项式。\(u=\phi-p(t\cdot x;t)\) 在该壁同时有零值和零法导，且 \((\Delta+k^2)u=-R(t\cdot x;t)\)。与平面波 Green 配对即给相关性。有效 \(t\) 在单位球上开稠密。取任意 \(n-1\) 个评价方向，所得行列式由连续性处处为零，从而所有 \(t\) 都有相关性。反过来，若单个 \(t\) 与某组有限评价使 (6) 满列秩，即可断定 (C)。测试只计算几何积分。

**内壁每一点必实解析。** 这一步仅作用于严格内嵌的内壁。任取 \(x_0\in\partial I\)，选 \(y(t)\not\equiv0\) 且 \(t\) 不平行该点法向的单位参数。取局部坐标 \(x=x_0+(Y,z)\)，壁图 \(z=g(Y)\)，\(g(0)=0,\nabla g(0)=0\)，\(t=(t',t_3)\)。由于 \(\phi\) 在整个 \(O\) 内解方程，\(u=\phi-p\) 在该点完整邻域解析。设 \(R\) 在 \(t\cdot x_0\) 的零点重数为 \(b\)，非零时取 \(b=0\)。乘适当单位相位取实部，仍记为 \(u\)，方程右端首项为 \(c(t'\cdot Y+t_3z)^b,\ c\ne0\)。

\(u\) 的 Taylor 首项 \(Q\) 必为 \(b+2\) 次。更低首项将是调和多项式且在切平面有零 Cauchy 数据，矛盾；更高首项不能生成给定源。于是
\[
 Q(Y,0)=\partial_zQ(Y,0)=0,\qquad
                   \partial_z^2Q(Y,0)=c(t'\cdot Y)^b .
\]
选正长度闭区间使 \(t'\cdot(1,s)\) 在其上非零。
\[
          \tau^{-(b+1)}\partial_z u(\tau,\tau s,\tau h)=0
\]
解析跨过 \(\tau=0\)，在该处有简单根 \(h=0\)。解析隐函数定理和有限覆盖给出统一收敛半径，系数按 Cauchy 估计有一致指数上界。对实小量 \(\tau\)，根必为 \(g(\tau,\tau s)/\tau\)。

若 \(g_j\) 是 \(g\) 的 \(j\) 次齐次 Taylor 项，则 \(|g_j(1,s)|\le CA^j\) 在该区间上成立，因而全部系数都有指数上界。具体取长 \(\ell\)、\(|s|\le M\) 的区间上 \(j+1\) 个等距节点作 Lagrange 插值。第 \(i\) 节点的分母模为 \((\ell/j)^j i!(j-i)!\)，分子系数绝对值和至多 \((1+M)^j\)。求和并用 \(j^j/j!\le e^j\) 即得。于是 Taylor 级数在零点附近收敛到解析函数 \(g_*\)。

还需排除同一 Taylor 级数对应的平坦差。由于 \(g,g_*\) 各阶导数一致，\(u(Y,g_*(Y))\) 和 \(\partial_z u(Y,g_*(Y))\) 为 Taylor 级数全零的解析函数，因而局部恒零。分解
\(\partial_z u(Y,z)=(z-g_*(Y))A(Y,z)\)，商 \(A\) 解析。若 \(g\ne g_*\) 的开集积聚到零，则 \(A(Y,g(Y))\) 在这些开集上为零，故在原点各阶导数为零。但该复合函数的 Taylor 首项等于
\(\partial_z^2u(Y,g_*(Y))\) 的首项 \(c(t'\cdot Y)^b\)，矛盾。由此得到内壁处处解析，包括源恰在所查点消失的情况。

[内壁与矩条件 53c29c6c9a294035](../../experiments/danus/signed-runs/round57-dual-inner/53c29c6c9a294035.md) · [核验 d0e0e2b1129a5651](../../experiments/danus/signed-runs/round57-dual-inner/verification.json)

## 8　任意给定系数的投影构造

[事实 559e69a1aee9b302](../../experiments/danus/signed-runs/round57-dual-project/559e69a1aee9b302.md) · [核验 4abbb46c15ffb7f1](../../experiments/danus/signed-runs/round57-dual-project/verification.json)

满足 (C) 且没有任何真实匹配时，可把 (1) 中的 \(-B^*HB\) 换成 \(-\alpha B^*HB\)，对任意给定的有限 \(\alpha>0\) 取到严格正权。反向在 \(\alpha\ge1\) 时成立，因为匹配列 \(p\) 的二次值为 \((1-\alpha)\|Bp\|_H^2\)。权可以依赖 \(\alpha\)，并没有统一归一化的谱间隙。

还可直接沿子空间递降构造。记 \(L_\alpha(H,G)\) 为更换系数后的 (1) 左端，令 \(W=\mathbb C^m\)。每步若 \(W\ne0\)，作如下选择。

1. 若某一 \(T_j W\not\subset BW\)，取 \(H\) 为 \((BW)^\perp\) 上的正交投影，\(G=0\)。则 \(L_\alpha\) 压缩在 \(W\) 上半正定且非零。用该压缩的核替代 \(W\)。
2. 若所有 \(T_j W\subset BW\)，在 \(W\) 上寻找非零半正定的纯通量压缩 \(L_\alpha(0,G)\)。找到时同样取其核。若找不到，厄米矩阵空间中这一通量子空间与迹一正半定紧凸集不交，严格分离给出 \(W\) 上的正定矩阵 \(X_W\) 正交于所有通量。将它在 \(W^\perp\) 补零，取因子 \(C\) 满足 \(\operatorname{ran}C=W\)。由于 \(T_jW\subset BW\)，(3) 至第 4 节全部适用，提取出真实实方向列。

若没有匹配，在至多 \(m\) 次降维后到达零空间。将各步倒序合并，每次给前一步的型乘上充分大的正数。它在当时的核上为零，在正交补上严格正，已有型在核上严格正，Schur 补给出整个前一空间上的严格正。最后只需向 \(H\) 加充分小的正倍恒等。所得 \(H\) 是若干相嵌子空间的投影正组合加恒等项。这一构造仍需精确的完整组装及有限维半正定可行性判定。

上述投影链可独立于 \(\alpha\)。设 \(E_\infty\) 为 \(E\) 中对三偏导同时不变的最大子空间。在 (C) 下，若 \(\gamma|_{E_\infty}\) 单射，**即使已有真实匹配**，只要 \(0<\alpha<1\) 就总有严格正权。否则分离给出式 (2)，第一式右边改为 \(\alpha BXB^*\)，从而第 3 节有 \(\sum_i(D_i^2+A_i A_i^*)\preceq\alpha I\)。第 4 节补入的 \(N'\) 在 \(E_\infty\) 中而零迹，只能为空。于是 \(V\) 本身微分不变，\(\sum_i D_i^2=I\)，矛盾。故该参数范围的严格证书不能用于排除真实匹配。

## 9　剥去全部真实列时的精确核判据

[无核判据 3f6b06f3011d440c](../../experiments/danus/signed-runs/round57-dual-jet/3f6b06f3011d440c.md) · [核验 abfb37d4d2927c63](../../experiments/danus/signed-runs/round57-dual-jet/verification.json)

令 \(A\subset E\) 为**所有真实匹配平面波列**的复张成，允许 \(A=0\)。目标是
\[
          H\succ0,\quad G_j=G_j^*,\qquad L_1(H,G)\succeq0,\quad\ker L_1(H,G)=A.       \tag{7}
\]
这比只看 \(A^\perp\) 上的压缩更强，因为必须消去与 \(A\) 相连的全部混合块。

先设 \(\ker B=0\)。**任意预先给定的 \(H\succ0\)** 都能在某组 \(G_j\) 下达成 (7)，当且仅当下面的二阶情形不存在。固定 \(x_0\in K\)，记 \(y=x-x_0\)。要求某个真实匹配方向 \(d\)、某个非零实对称矩阵 \(S\succeq0\) 和 \(b\in\mathbb R^3\) 满足
\[
 \begin{gathered}
 S d=0,\qquad 2d\cdot b+\operatorname{tr}S=0,\\
 u_a=p_d\,ik\,a\cdot y\in E\quad (a\in\operatorname{ran}_{\mathbb R}S),\qquad
 v=p_d\left(ik\,b\cdot y-\frac{k^2}2 y^\top S y\right)\in E .             \tag{8}
 \end{gathered}
\]
式 (8) 的球面意义如下。取 \(S=\sum_l a_la_l^\top\)，至多两项，分配 \(b=\sum b_l\) 使 \(d\cdot b_l=-|a_l|^2/2\)。将 \(d+t a_l+t^2b_l\) 归一化到单位球，得到实曲线 \(d_l(t)\)。保持 \(x_0\) 处入射值不变，展开 \(p_d(x_0)e^{ikd_l(t)\cdot y}\)，一次项为 \(u_{a_l}\)，二次系数之和为 \(v\)。秩二时只要求二次项的和落入 \(E\)，不能擅自要求两条曲线分别成立。这里没有假定某个邻近方向也同测。

**固定 \(H\) 的消去。** 由第 2 节，读数把 \(W=E+\sum P_i E\) 与读数空间同构。把 \(H\) 拉回并任意延拓成 \(W+\sum P_i W\) 上的厄米型 \(h\)，第一变量取共轭线性。在 \(W\) 上定义厄米型
\[
 g_i(u,v)=\frac{h(u,P_i v)-h(P_i u,v)}{2i}.
\]
通量贡献为 \(h(f,f)-\sum_i h(P_i f,P_i f)\)，因为 \(\sum P_i^2 f=f\)。故 \(L_1(H,g)=0\)，调整 \(G\) 后可达的全体型恰是纯通量子空间。这里没有向读数额外加入二阶数据。还得到 \(L_\alpha(H,g)=(1-\alpha)B^*HB\)。

**分离时保留混合块。** 在 \(E\) 的系数空间取 \(Q\) 为 \(A^\perp\) 的投影。若 (7) 失败，必有厄米 \(X\)，满足
\[
          QXQ\succeq0,\quad QXQ\ne0,\qquad T_i X B^*=B X T_i^*.                  \tag{9}
\]
事实上，把纯通量子空间与所有消去 \(A\) 的型组成的子空间相交，在后一空间内与正定的补块作分离。将得到的非零半正定补块补零后，利用两子空间交的正交补是两正交补的和，便可填入 \(A\) 行列使其正交通量。反向用迹配对即可。\(X\) 全体未必半正定。换基时 \(X\) 作逆合同变换，补块条件的含义是 \(X\) 在消去 \(A\) 的线性泛函上半正定且非零。

**判别 (9)。** \(B\) 单射，(9) 给 \(T_i\operatorname{ran} X\subset B\operatorname{ran} X\)，在 \(W\) 中还原后知 \(\operatorname{ran}X\subset E_\infty\)。取 \(P_i|_{E_\infty}=M_i\)，则 \(M_iX=XM_i^*\)。分解为联合广义特征空间。两特征组 \(z,w\) 之间的块除非 \(z=\bar w\)，否则必为零，因为某个坐标的方程是非零标量加幂零算子。非实组的对角块为零，又在补块内，故由半正性消去。每个实组 \(d\) 满足 \(|d|=1\)，共同特征线由 \(p=p_d\) 张成。

取有非零补块的一个实组，以 \(p\) 为首列，其余列在 \(x_0\) 取零值。写
\[
 M_i-d_i I=\begin{pmatrix}0&r_i\\0&L_i\end{pmatrix},\qquad
 X_d=\begin{pmatrix}c&v^*\\v&Q_0\end{pmatrix},\qquad Q_0\succeq0,\ Q_0\ne0 .
\]
由 \(L_iQ_0=Q_0L_i^*\) 知 \(L_i\) 在 \(\operatorname{ran}Q_0\) 上既幂零又相似于厄米阵，故 \(L_iQ_0=0\)。还有 \(L_i v=Q_0 r_i^*,\ r_i v=b_i\in\mathbb R\)。分解 \(Q_0=\sum u_l u_l^*\)，记 \(a_{il}=r_i u_l\)，得
\[
 (P_i-d_i)u_l=a_{il}p,\qquad
 (P_i-d_i)v=b_i p+\sum_l\overline{a_{il}}u_l .
\]
第一式积分得到 \(u_l=p\,ik\,a_l\cdot y\)。交换第二式的两次求导，\(S=\sum_l a_l a_l^*\) 对称，故为实半正定矩阵。积分第二式及使用 Helmholtz 方程即得 (8)。非零 \(u_l\) 有 \(a_l\ne0\)，而 \(\operatorname{ran}_{\mathbb C}S\) 恰是这些向量的复张成。

反之，在 (8) 中取实分解 \(S=\sum_l a_l a_l^\top\)，用系数列置
\[
                 X=pv^*+vp^*+\sum_l u_{a_l}u_{a_l}^* .
\]
以上一阶式表明它在这些列张成的不变空间中满足 \(M_i X=XM_i^*\)。所以即使 \(B\) 有核，它也正交于通量和协方差两部分，后者用 \(\sum M_i^2=I\)。若 \(L_1\succeq0\)，则 \(L_1 p=0\)，迹配对给出 \(\sum_l u_{a_l}^*L_1u_{a_l}=0\)。这些一阶列全部也被消去。非零一阶列属于真正的广义特征向量，在 \(A\) 之外。这证明 (8) 在任何满足设定的几何上都是 (7) 的障碍。

## 10　允许存在零迹列，完整维数至多五时无附加条件

[事实 c6fbaa1037ba2a79](../../experiments/danus/signed-runs/round57-dual-deflate/c6fbaa1037ba2a79.md) · [核验 ec30d84938b96114](../../experiments/danus/signed-runs/round57-dual-deflate/verification.json) · [初稿退回 c07c2882aa4891d0](../../experiments/danus/signed-runs/round57-dual-deflate/original/verification.json)

初稿将第 9 节的核验号误作事实号，审稿端无法核查引用。将该编号改为事实号后复审通过，数学内容未变。本篇各项核验均为原生 Danus 独立 AI 文字审查，未由 Lean 内核验证。

在 (C) 且 \(\gamma|_{E_\infty}\) 单射时，**存在** \(H\succ0\) 和通量权使 (7) 成立，当且仅当 (8) 不出现。这里允许 \(\ker B\ne0\)，不能再预先指定 \(H\)。在 \(m\le5\) 时，(7) 总有解，不另加 (C) 和稳定空间单射性假设。

**不定分离矩阵。** 若 (7) 失败，将第 9 节的分离用于所有配对 \((H,L_1(H,G))\)，先与满足 \(L_1 A=0\) 的线性空间相交，再在该空间中与两个块 \(H\succ0\)、\(L_1|_{A^\perp}\succ0\) 分离。按上一节的正交补填入混合块，得到厄米 \(X\) 满足
\[
 QXQ\succeq0,\qquad T_i X B^*=B X T_i^*,\qquad
       \Delta=BXB^*-\sum_i T_i X T_i^*\succeq0,\qquad (QXQ,\Delta)\ne(0,0).    \tag{10}
\]
\(X\) 可不定，不能直接取正平方根。

令 \(U\) 的列为所有真实匹配平面波，每方向取一列。这些列独立，对任一有限组，在一条方向投影互异的直线上即能区分。取 \(\mathcal C=\operatorname{ran}X+A\)。将 \(X\) 换为 \(X+tUU^*\)，任意实 \(t\) 均不改变 (10) 的检验量。对一般 \(t\)，新 \(X\) 在 \(\mathcal C\) 上可逆，\(BXB^*\) 在 \(B\mathcal C\) 上也可逆。只需检验两行列式在复参数 \(t=i\) 处非零。第一式的核向量由虚部知垂直于 \(A\)，再由核方程得其垂直于 \(\operatorname{ran}X\)，故为零。第二式若有核向量 \(z\in B\mathcal C\)，同理 \(B^*z\perp A\)，且 \(BXB^*z=0\)。由 \(QXQ\succeq0\) 得 \(XB^*z\in A\)。\(B\) 在 \(A\) 上单射，故 \(XB^*z=0\)，于是 \(z\perp B\mathcal C\)。

对 \(z\perp B\mathcal C\)，因 \(T_i A\subset BA\)，有 \(T_i^*z\perp A\)。由 \(\Delta\succeq0\)，各项非负的和 \(\sum_i(T_i^*z)^*X(T_i^*z)\le0\)。于是 \(XT_i^*z\in A\)，由通量等式其 \(B\) 读数为零，故 \(XT_i^*z=0\)。这就得到了 \(T_i\mathcal C\subset B\mathcal C\)。若 \(B\mathcal C=0\)，所有列的 Cauchy 数据全为零，与 (10) 矛盾。

**只用可逆性的 Pauli 补全。** 在 \(B\mathcal C\) 的正交坐标中置
\[
 \Gamma=BXB^*|_{B\mathcal C},\qquad V=XB^*\Gamma^{-1},\qquad D_i=T_i V .
\]
\(BV\) 是包含映射，\(D_i\Gamma=\Gamma D_i^*\)。沿用第 3 节记号，写 \(P_i V=V D_i+N F_i\)。此时 Pauli 恒等式为
\[
               E_b F_b=J_b(I-D_b^2).
\]
右乘 \(\Gamma_b J_b^*\) 后仍自伴。第 3 节的左逆分解、偏迹及 (C) 给 \(F_i\Gamma J^*=R_0 E_i^*\)。对角化 \(R_0\) 后，非活动的 \(F_i\) 行为零，活动行有 \(F_i'\Gamma=R'C_i^*\)，并有 \(P_iN'=V C_i+N L_i\)。比较非活动系数后右乘 \(\Gamma\)，得到
\[
 L_i''R'C_j^*=L_j''R'C_i^*,\qquad \sum_i L_i''R'C_i^*=0.
\]
第 4 节式 (5) 的旋度、散度论证仍给 \(L_i''=0\)。所以 \([V,N']\) 微分不变。由 \(\gamma|_{E_\infty}\) 单射，\(N'\) 为空，\(V\) 本身微分不变。又因 \(BA\subset B\mathcal C=\operatorname{ran}(BV)\)，同一单射性给 \(A\subset\operatorname{ran}V\)。此处未借用正惯性。

最后写 \(X=V\Gamma V^*+Y\)，则 \(BY=0\) 且 \(Y\succeq0\)。后者因为 \(\operatorname{ran}V\cap\ker B=0\)，可将 \(\ker B\) 上的任意泛函延拓为消去 \(V\) 的泛函，从而消去 \(A\)，用 \(QXQ\succeq0\) 检验的恰是 \(Y\)。由 \(D_i\Gamma=\Gamma D_i^*\) 和 \(\sum D_i^2=I\)，第一项对 \(\Delta\) 贡献为零。因此 \(-\sum T_i YT_i^*=\Delta\succeq0\) 迫使 \(Y=0\)，使用的是联合 Cauchy 唯一性。此时 \(X\) 支于 \(E_\infty\)，且 \(QXQ\ne0\)，第 9 节对 (9) 的联合广义特征空间论证给出 (8)。

**\(m\le5\) 的推论。** 令 \(r=\dim E_\infty\)、\(s=\dim(\ker B\cap E_\infty)\)。按[完整拼接](round-thirty-eight-assembly.md)把拼接中的 \(W_i,q_i\) 同时取共轭，得 \(E\) 上的反线性对合 \(J_0\)。稳定场由积分对易矩阵方程延拓为全空间指数多项式。若 \(f,J_0f\) 都在稳定空间，在每个实体内有 \(J_0 f-\bar f\) 为密度 \(\bar q_i\)、核 \(2i\sin(kr)/(4\pi r)\) 的层势。右边全空间解析且衰减，左边延拓后沿任一直线都是指数多项式，两端衰减只能恒零，见[第一轮直线论证](adversarial.md)。故该密度的出射和入射单层势相同，Rellich 给外侧为零，由连续性 \(Bf=0\)。对 \(E_\infty+J_0E_\infty\) 数维数即得 \(m\ge2r-s\)。

若 \(s>0\)，一条非零稳定零迹列的三偏导给出三个独立值迹，因其法导在任一开片上不恒零，而 Gauss 映射覆盖全部法向。故 \(r\ge s+3\)，推出 \(m\ge s+6\)，矛盾。于是 \(s=0,\ r\le2\)。式 (8) 若成立，零、一次和二次三种次数的列同处一个微分不变子空间，故 \(r\ge3\)，亦矛盾。若 \(B=0\)，联合 Cauchy 唯一性直接给严格正性。否则 \(n\le4\)，由[小支撑定理](../../experiments/danus/signed-runs/round57-support/f4c023e3f35fdffa.md)知 (C) 成立或为同心球；后者已有[严格正权](../../experiments/danus/signed-runs/round57-radial/58370a9ec7795e1a.md)。

本节只判定能否把所有真实匹配列精确留在零空间内。一般几何中这些列是否存在，及式 (8) 的二阶场能否物理实现，仍然开放。
