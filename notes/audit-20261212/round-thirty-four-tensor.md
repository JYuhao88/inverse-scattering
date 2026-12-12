# 第三十四轮　两张固定光滑壁的共同二次积分

[算子的有限维轨道](round-thirty-four-orbit.md) · [横交时的一间局部差异室](round-thirty-four-facet.md) · [早期三轴共焦定理](../confocal-scattering-commutation.md)

[英文稿](../../experiments/danus/signed-runs/round34-tensor/proposal.json) · [事实 46bcb949e11f6b3b](../../experiments/danus/signed-runs/round34-tensor/46bcb949e11f6b3b.md) · [独立 AI 核验 2eaace5fcac1bb57](../../experiments/danus/signed-runs/round34-tensor/verification.json) · [原始回执](../../experiments/danus/signed-runs/round34-tensor/receipt.json)。本稿为纸笔证明，未作 Lean 内核验证。

## 1　全频判据

取三维非空有界连通光滑声软体 \(I\Subset O\)，两体各自外域和夹层连通。固定任意原点。对 \(A,B\) 实对称、\(C\) 任意实矩阵，以
\[
 n\cdot K(x)n=(x\times n)\cdot A(x\times n)
                  +2(x\times n)\cdot Cn+n\cdot Bn                   \tag{1}
\]
定义实对称矩阵场 \(K\)。取所有在两壁满足
\[
                       K(x)\nu(x)\parallel \nu(x)                   \tag{2}
\]
的这样的**矩阵场**所成的空间 \(\mathcal V\)，其中 \(\nu\) 是实体外法向。称为二次积分，是因为沿直线运动 \(x\mapsto x+tn\)，式 (1) 右侧不变，而 (2) 恰使它在该壁的镜面反射 \(n\mapsto n-2(n\cdot\nu)\nu\) 下也不变。物理散射的证明不使用几何光学近似。

若存在任何一次 \(k>0,\ d\in S^2\) 实的平面波匹配，零总场迹、Sommerfeld 出射、完整复远场相同，则必有
\[
 \boxed{\quad
 \mathcal V=\mathbb R\,\mathrm{Id}\quad\text{或}\quad
 \mathcal V=\mathrm{span}_{\mathbb R}\{\mathrm{Id},V_0\otimes V_0\},
       \qquad V_0(x)=d\times(x-c).
 \quad}                                                            \tag{3}
\]
第二种情形两体必须关于同一条 \(c+\mathbb R d\) 旋转不变。

因而若 \(\dim\mathcal V\ge3\)，或者空间中有一个非标量元无法写成标量矩阵加上同一真实对称轴的旋转场平方的实倍数，就排除**所有正频率和全部实方向**。仅用到两张固定壁，没有重数、严格凸性或分离变量假设。若空间只有标量矩阵，则本判据不提供额外限制。不能把通常的无二次积分情形判成已排除。

## 2　归一及旋转块消失时的困难

假定匹配。给定任一上述 \(K\)，用[前驱 fc4bd0ac0c49e444](../../experiments/danus/signed-runs/round34-orbit/fc4bd0ac0c49e444.md)对整个夹层应用 \(\operatorname{div}(K\nabla)\)，记算子为 \(H\)。两壁上的 (2) 保证它保持夹层完整本征空间，且体积内积下 Hermitian。内体物理总场 \(U\) 满足
\[
              HU=-k^2(d\cdot Bd)U,\quad A=\alpha d d^\mathsf T,\quad
              Cd\parallel d,\qquad C|_{d^\perp}\text{ 的双线性型对称}. \tag{4}
\]
若 \(C=0\)，同一事实已给出 (3) 对这个场的结论。

取 \(d=e_3\)，从 \(C\) 中减去适当标量矩阵不改变 \(K,H\)，可令 \(Cd=0\)。水平旋转后可写
\[
                           C=\begin{pmatrix}
                              b_1&0&0\\0&b_2&0\\u&v&0
                           \end{pmatrix}.
\]
若 \(\alpha\ne0\)，将原点平移水平向量 \(c\)，\(C\) 变为 \(C+A[c]_\times\)，其中 \([c]_\times n=c\times n\)，\(B\) 变为另一实对称矩阵。可据此令 \(u=v=0\)。平移只需同步改写平面波常相位与远场坐标。

现在专门讨论 \(\alpha=0\)。记 \(f(\omega)\) 为散射远场，\(\omega\in S^2\)，令
\[
                   Z(\omega)=(C\omega)\times\omega .
\]
在远场上，\(H\) 的混合项作用为 \(ik(2 Z\cdot\nabla_{S^2}+\operatorname{div}_{S^2}Z)\)，因为每个旋转生成元都是无散的。其余项是实乘子。取 (4) 的散射部分，乘 \(\bar f\) 后取虚部，
\[
                 \operatorname{div}_{S^2}(|f|^2 Z)=0 .             \tag{5}
\]
若 \(\omega\) 是 \(C\) 的某单重严格极端特征值 \(\beta\) 的实单位特征向量，即 \(\beta\) 大于或小于其余两个值，则 \(Z(\omega)=0\)。切面线性化 \(J_0\) 为先压缩 \(C-\beta\mathrm{Id}\) 到切面再右叉乘 \(\omega\)。按包含 \(\omega\) 的正交基作分块三角分解，其行列式为其余两个谱差的乘积，严格为正。因此必须有 \(\operatorname{tr}J_0=0\)。否则两个线性化特征值的实部同号且严格。取 \(|f|^2\) 在该点实局部坐标中的首个非零齐次项 \(p\)。它存在，因远场实解析且不恒为零。最低阶的 (5) 给
\[
        \nabla p(y)\cdot J_0 y+(\operatorname{tr}J_0)p(y)=0 .
\]
沿 \(e^{tJ_0}y\) 趋于零的时间方向，\(p\) 的值为 \(e^{-t\operatorname{tr}J_0}p(y)\)，若 \(p(y)\ne0\) 则无界，矛盾。这个论证允许远场恰好在该特征方向消失。

直接计算 \(\operatorname{div}_{S^2}Z=-u\omega_2+v\omega_1\)。若 \(b_1\) 是非零单重极端值，其特征向量正比于 \((1,0,u/b_1)\)，故 \(v=0\)。同理 \(b_2\) 为非零单重极端值时 \(u=0\)。

## 3　用相反支撑点处理重根和零根

仍取 \(\alpha=0\)。在任一实体上选方向 \(n\) 的最大、最小支撑点，取二者之差为 \(X\)。不要求点唯一。记
\[
        w=n\cdot X>0,\quad P=\mathrm{Id}-n n^\mathsf T,\quad
        J a=n\times a,\quad c_n=n\cdot Cn .
\]
两点的外法向为 \(n,-n\)。由
\(K(x)n=(Cn)\times x+C^\mathsf T(x\times n)+Bn\)
在两点分别投影并相减，得到
\[
             (c_n\mathrm{Id}-P C^\mathsf TP)J(PX)=w J(PCn).         \tag{6}
\]
这里 \(B\) 已消掉。

* 若 \(b_1=b_2\)，再水平旋转令 \(v=0\)。取 \(n=e_1\)，(6) 与 \(e_2\) 点乘，左侧为零，右侧为 \(-wu\)。故 \(u=0\)，也覆盖两个值都为零。
* 若 \(b_1,b_2\) 严格异号，各为非零单重极端值，上节已给 \(u=v=0\)。
* 其余情形可重标轴并在必要时用 \(-K\)，设 \(b_1>b_2\ge0\)。由 (5) 得 \(v=0\)。取 \(n=(\sin\theta,0,\cos\theta)\)。若 \(b_2>0\)，则
  \(c_n=b_1\sin^2\theta+u\sin\theta\cos\theta\)
  在 \(0<\theta<\pi/2\) 某处达到 \(b_2\)。此时 (6) 与 \(e_2\) 点乘左侧为零，因 \(Ce_2=b_2 e_2\)。而 \(PCn\) 在 \(e_1,e_3\) 平面内且非零，因为该平面上 \(C\) 的特征值只有 \(b_1,0\)。右侧不为零，矛盾。因此这种不等正根也被排除。若 \(b_2=0,\ u\ne0\)，选 \(\sin\theta\ne0,\ b_1\sin\theta+u\cos\theta=0\)，此时同样 \(c_n=0\)，\(Cn\) 在此平面内非零且垂直于 \(n\)，又矛盾。

至此两种 \(\alpha\) 下均已归一到 \(u=v=0\)。

## 4　赤道支撑函数与两壁的间隔

写 \(D=\operatorname{diag}(b_1,b_2)\)。本节 \(J\) 表示水平面上的 \(Ja=d\times a\)。取任一水平单位法向 \(n\)，\(t=Jn\)，支撑点写作 \((X,z)\)。将 (2) 分别与 \(d,t\) 点乘得
\[
 \begin{aligned}
 X\cdot JDn+d\cdot Bn&=0,\\
 -\alpha(X\cdot t)(X\cdot n)+(t\cdot Dt-n\cdot Dn)z+t\cdot Bn&=0 .
 \end{aligned}                                                       \tag{7}
\]
若 \(D\) 不定，取 \(n\cdot Dn=0,\ Dn\ne0\)，则 \(JDn\parallel n\)。在相反两点用第一式相减与正宽度冲突。若 \(\operatorname{rank}D=1\)，设 \(b_1\ne0,\ b_2=0\)。对 \(n_1\ne0\)，相反支撑点之差的第二坐标必为零。让 \(n\to e_2\)，由直径有界可得宽度趋零，与实体含有正半径小球冲突。\(D=0\) 已归入前驱的纯项情形。必要时取 \(-K\)，以下设 \(D\) 正定。

有唯一水平点 \(X_0\) 使 \(X_0\cdot JDn+d\cdot Bn=0\) 对全部水平 \(n\) 成立。故 \(X-X_0\parallel Dn\)。记 \(n=(\cos\theta,\sin\theta,0)\)，将任一体的水平支撑函数减去 \(X_0\cdot n\) 得 \(h(\theta)\)。该函数 Lipschitz，每个可微点由左右支撑比较，有 \(h'=(X-X_0)\cdot t\) 对任一支撑点成立。于是几乎处处有
\[
          h'=h\,\frac{t\cdot Dn}{n\cdot Dn},\qquad
          h=R\sqrt{n\cdot Dn},\qquad
          X=X_0+\frac{R Dn}{\sqrt{n\cdot Dn}}.                       \tag{8}
\]
第二式通过绝对连续性积分得到，常数 \(R>0\) 来自正宽度。第三式由第一条支撑关系和支撑值可知，适用于**每个方向的每个支撑点**。严格嵌套给出 \(0<R_I<R_O\)。这里只确定水平凸包的支撑函数，没有假设三维体本身凸。

若 \(\alpha\ne0\)，在 \(n=(1,1,0)/\sqrt2\) 及 \(-n\) 上取 (7) 第二式，这两次 \(z\) 的系数都为零。代入 (8) 对两个方向取平均得
\[
          t\cdot Bn=\alpha\big[(X_0\cdot t)(X_0\cdot n)+R^2(t\cdot Dn)\big].
\]
两壁再相减，因 \(R_I\ne R_O\)，必有 \(t\cdot Dn=0\)，故 \(b_1=b_2\)。若 \(\alpha=0\)，两个不等正根在 (6) 已经排除。

## 5　剩余混合项为什么必须消失

现在 \(D=b\,\mathrm{Id},\ b\ne0\)。若 \(\alpha\ne0\)，在所有水平方向上用两壁的 (7) 第二式相减得 \(X_0\cdot t=0\)，故 \(X_0=0\)。若 \(\alpha=0\)，把原点平移至 \(X_0\)，只改变 \(B\)，同样可取 \(X_0=0\)。再由 (7) 第一、二式 \(d\cdot Bn=t\cdot Bn=0\)，即 \(B=\gamma\mathrm{Id}+\eta dd^\mathsf T\)。由 \(\sum_j R_jT_j=0\)，物理算子化为
\[
              H=\alpha R_d^2-2b R_d\partial_d+\gamma\Delta+\eta\partial_d^2 .
\]
同步平移远场原点，在纬线 \(s=d\cdot\omega\) 上取方位 Fourier 系数 \(f_m(s)\)。式 (4) 给
\[
             [-\alpha m^2+2bkm s+\eta k^2(1-s^2)]f_m(s)=0 .
\]
至少一个系数在某开区间不为零。相应多项式恒零，故 \(\eta=0\)，且因 \(b\ne0\)，只能有 \(m=0\)。远场于是轴对称。旋转导数消去入射且消掉散射远场，由 Rellich 消掉两个总场。两壁法导皆在稠密集非零，故 \(V_0=d\times x\) 在两壁相切。

但此时 \(K\nu\) 切向部分正是 \(-b(d\cdot\nu)V_0\)。靠近实体高度最大点，必有不在轴线上的光滑壁点满足 \(d\cdot\nu\ne0\)，与 \(b\ne0\) 矛盾。故只有归一化后的 \(C=0\) 分支。每个非标量元都由同方向的一条真旋转轴产生，而有界体不能有两条平行且不同的对称轴，否则两次半周转动的复合是非零平移。反向，真对称轴的旋转平方显然满足 (2)，证明 (3)。

## 6　固定壁上的二十列检验与实例范围

本节是便于实施与对照的书面推论，未单独送审。

式 (1) 的系数共有 \(6+9+6=21\) 个实参数，只需去掉 \(C\) 的标量自由度。由关于 \(x\) 的齐次次数分别比较，若 \(K\equiv0\)，先得 \(B=0\)；\(x\times n\) 可以取遍任意向量，故 \(A=0\)；最后每个 \(Cn\) 都平行于 \(n\)，故 \(C\) 为标量。取 \(\operatorname{tr}C=0\) 后得到二十维空间。

选择其任一实基 \(K_j\)，对每张壁计算列向量函数 \(u_j=(\mathrm{Id}-\nu\nu^{\mathsf T})K_j\nu\)。设
\[
                  M_{ij}=\sum_{D=I,O}\int_{\partial D}u_i\cdot u_j\,dS .
\]
则 \(\ker M=\mathcal V\)。若秩至多 17，排除全部匹配。若秩为 18，任选非标量核元。它必须满足
\[
 A=\alpha dd^{\mathsf T},\qquad C=-\alpha d(d\times c)^{\mathsf T},\qquad
 B=\gamma\mathrm{Id}+\alpha(d\times c)(d\times c)^{\mathsf T}
\]
且 \(\alpha\ne0\)。由 \(A\) 读出候选方向对，取垂直 \(d\) 的轴点 \(c=d\times(C^{\mathsf T}d)/\alpha\)。这时几何条件还直接给出真对称性。离轴处 \(V_0\) 必处处相切或平行于法线，两个选项在每个离轴连通分量上不能切换。若某分量上平行于法线，距轴函数在它的闭包取得正最大值。该点离轴，且仍在同一分量上，而径向单位向量在该点相切，距轴函数沿它的导数为一，矛盾。若矩阵秩为 19，这一检验没有给出限制。所有这些秩指精确秩，不是机器精度下的阈值秩。

例如取 \(a_1<a_2<a_3<\lambda_I<\lambda_O\)，两壁为 \(\sum x_j^2/(\lambda_D-a_j)=1\)。设 \(B_*=\operatorname{diag}(a_1,a_2,a_3)\)，
\(K=|x|^2\mathrm{Id}-xx^\mathsf T-B_*\)。用非单位法向 \(n=(\lambda_D\mathrm{Id}-B_*)^{-1}x\) 得 \(x\cdot n=1,\ Kn=(|x|^2-\lambda_D)n\)。因此 \(A=\mathrm{Id}\) 已经由前驱排除匹配。这个例子也在[旧共焦结论](../confocal-scattering-commutation.md)中，不能计为新形状。另一方面，任意一对绕同一轴的旋转体都容许旋转平方这一非标量元，对这种轴平行方向不能仅由它否定匹配。尚未在严格嵌套光滑整体壁中证明 (2) 提供超出既有共焦族的另一个非轴型实例。[局部面稿](round-thirty-four-facet.md)给出两个完整实体均非共焦椭球的横交实例，使用的是任意一室的局部判据，不能冒充全壁 (2) 的实例。
