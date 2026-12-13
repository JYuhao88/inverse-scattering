# 第四十九轮　任意可见秩下协方差与通量检验的准确性

[前轮严格证书](round-forty-eight-gram.md) · [前轮二阶可见像](round-forty-eight-covariance.md) · [完整双壁拼接](round-thirty-eight-assembly.md) · [单壁 SDP](round-forty-one-cross.md)

## 1　结论、物理量词与边界

[全秩事实 eeb8c2e6ba88bd81](../../experiments/danus/signed-runs/round49-coupling-all/eeb8c2e6ba88bd81.md) · [提案](../../experiments/danus/signed-runs/round49-coupling-all/proposal.json) · [核验 5db19fddedfe444b](../../experiments/danus/signed-runs/round49-coupling-all/verification.json) · [回执](../../experiments/danus/signed-runs/round49-coupling-all/receipt.json)

固定 \(k>0\)。\(D\subset\mathbb R^3\) 是任意非空、有界、连通的光滑域，外域也连通。设 \(z\in\mathbb C^m\mapsto f_z\in C^\infty(\bar D)\) 是复线性单射，每列均在 \(D\) 中满足 \((\Delta+k^2)f_z=0\)。记
\[
 P=\frac{\nabla}{ik},\quad
 Bz=R\gamma f_z,\quad T_jz=R\gamma P_j f_z,\qquad j=1,2,3 .
\]
\(\gamma\) 是内值迹，读数 \(R\) 在全部值迹、全部一阶导数迹的**联合**张成上单射。可以直接取迹，也可以取带负号的外 Dirichlet 数据至出射远幅映射，再只在有限列的联合像上工作。允许 \(B\) 有核。

**全秩结论。** 非零半正定厄米矩阵 \(X\) 满足
\[
 \sum_j T_j X T_j^*=B X B^*,\qquad T_j X B^*=B X T_j^*\quad(1\le j\le 3)                    \tag{1}
\]
当且仅当 \(X\) 是真实平面波列的秩一平方和。可以取
\[
 X=\sum_{a=1}^{\operatorname{rank}X} z_a z_a^*,\qquad
 f_{z_a}=c_a e^{ik d_a\cdot x},\quad 0\ne c_a\in\mathbb C,\qquad d_a\in S^2\subset\mathbb R^3
\]
且方向两两不同。没有假定壁解析、法向映射处处可逆、两壁对称、内 Dirichlet 谱简单，或限制 \(\operatorname{rank}(BXB^*)\)。一般情形没有推断 \(\operatorname{rank}(BXB^*)=\operatorname{rank}X\)。

**回到原题。** 给定两个不同的三维光滑声软体，均非空、有界、连通且各自外域连通。匹配指对同一束 \(e^{ikd\cdot x}\)、同一实单位方向 \(d\)，两体总场零 Dirichlet 迹，散射修正 Sommerfeld 出射，全部方向的复散射远场相同。按[完整拼接](../../experiments/danus/signed-runs/round38-joint/d2bdc43b5f38550b.md)先处理填充内域不连通、存在共同暴露开片、拼接空间为零的排除。在剩余情况，取两实体的任意一个为 \(D\)，用**完整**拼接在该体内给出的 \(f_z\)。[第 41 轮拼接与物理识别](../../experiments/danus/signed-runs/round41-cross/aa5b8f07c45e8026.md)已证明这一映射单射且其中的平面波恰为实际匹配列。由[厄米分离和严格 Gram 构造](../../experiments/danus/signed-runs/round48-tilt/70f0a8c1c9bcfd53.md)，现对全部秩都有
\[
 \begin{aligned}
 &\text{该几何、频率下没有任何实方向匹配}\\
 &\qquad\Longleftrightarrow\
 \exists\,W=W^*,\ G_j=G_j^*,\quad
 \sum_j T_j^*WT_j-B^*WB+i\sum_j(B^*G_jT_j-T_j^*G_jB)\succ0 .
 \end{aligned}                                                                            \tag{2}
\]
权允许不定。若给定指定方向，仍需检验 \(T_jz=d_j Bz\) 的三式是否在同一非零列上成立。(2) 解决原先的高秩伪解问题。一般光滑双壁上真实秩一列是否存在仍开放。

## 2　把全部误差放回真实内 Dirichlet 核

写 \(X=CC^*\)，其中 \(C\) 有 \(r=\operatorname{rank}X\) 个独立列。作右酉变换，使 \(BC=[U,0]\)，\(U\) 有 \(\ell=\operatorname{rank}(BXB^*)\) 个独立列。由 (1) 第一式各项半正定，\(\operatorname{ran}(T_j C)\subseteq\operatorname{ran}(U)\)。再用第二式得到
\[
 T_j C=[U D_j,U E_j],\quad D_j=D_j^*,\qquad
                         \sum_j(D_j^2+E_jE_j^*)=I_\ell .
\]
若 \(\ell=0\)，各列 Cauchy 数据全零，违背唯一延拓。记 \(C\) 的实际内场行为 \([V,Z]\)，可见迹 \(F=\gamma V\) 的列独立，\(\gamma Z=0\)。用读数的联合单射性得到
\[
 P_j V=V D_j+Z E_j^*+Y_j,\qquad P_j Z=V E_j+L_j.                                   \tag{3}
\]
\(Z,Y_j,L_j\) 的所有列都在**整个**内 Dirichlet 零核 \(\mathcal H\) 中。没有预设 \(Y_j,L_j\) 属于 \(Z\) 张成的子空间。空的不可见块按零处理。

任意 \(h\in\mathcal H\) 有 \(2\partial_j h=(\Delta+k^2)(x_j h)\)，而 \(x_j h\) 也是零迹。故 Green 公式给
\[
                            P_j\mathcal H\perp\mathcal H .                           \tag{4}
\]
展开 \(\sum P_j^2V=V\)，代入 (3) 并用归一式消掉 \(V\)，得
\[
       \sum P_j Y_j=-\sum \big((Z E_j^*+Y_j)D_j+L_j E_j^*\big)=0.                     \tag{5}
\]
最后一个等号是因为前两边正交。下面把 \(Y_j\) 作为三行，记其矩阵为 \(Y\)。它的每一列都是零迹、无散的 Helmholtz 向量场。

## 3　球上的独立论证

[事实 fb27acecc1648715](../../experiments/danus/signed-runs/round49-coupling/fb27acecc1648715.md) · [核验 f15e9de30181fdd7](../../experiments/danus/signed-runs/round49-coupling/verification.json) · [原生回执](../../experiments/danus/signed-runs/round49-coupling/receipt.json)

若 \(D\) 为球，实际内延拓与像包含已足以推出 \(r=\ell\)。设球心在原点，半径 \(R_0\)。每一给定正频率的 Dirichlet 核若非零，只有一个球谐阶 \(n\)。分离变量给正则径向因子 \(j_l(kr)\)。解释为何不同阶的球贝塞尔函数无公共正零点。用
\[
 j_{l+1}(s)=\frac{2l+1}{s}j_l(s)-j_{l-1}(s),\quad
 j_0=\sin s/s,\quad j_{-1}=\cos s/s .
\]
递推可逆，故相邻两阶不能同零。在 \(j_l(s)=0\) 处，\(j_{l+m}(s)\) 为 \(j_{l+1}(s)\) 乘一个关于 \(1/s\) 的 \(m-1\) 次有理系数多项式，\(m\ge2\) 时最高项非零。若有公共零点则 \(s\) 为非零代数数。但递推还使 \(j_l(s)=0\) 成为 \(\sin s,\cos s\) 的非平凡实代数系数线性关系，迫使 \(e^{2is}\) 代数，违反 Hermite–Lindemann 定理。

假设 \(Z\ne0\)。取 \(E_j\) 各列经 \(D_i\) 的任意有限字作用后的张成 \(W_0\)。从 \(V E_j=P_j Z-L_j\) 开始，利用 \(V D_i u=P_i(Vu)-(Z E_i^*+Y_i)u\)，得 \(V W_0\) 由 \(\mathcal H\) 的有限阶导数组合而成，且
\[
                     P_i(V W_0)\subset V W_0+\mathcal H .                          \tag{6}
\]
所有元素都是有限阶球谐和。若最高阶为 \(q\)，某一偏导必有非零 \(q+1\) 阶项。事实上最高项为 \(a(r)H_q(x)\)，\(H_q\) 为调和齐次多项式，\(a=j_q(kr)/r^q\) 非常数。\(x_j H_q\) 的最高调和部分为
\[
               x_j H_q-\frac{|x|^2}{2q+1}\partial_j H_q .
\]
把这三个式子分别乘 \(x_j\) 求和即知不可能全零。先用在 \(Z\) 得 \(V W_0\) 至少含 \(n+1\) 阶，再用在此有限维空间的最高阶，违反 (6)。

此时 \(Z\) 为空。(3) 的边界关系给 \(\partial_\nu V=ikF D_\nu\)。对各列 Green 分部并取实部，用 \(D_\nu\) 厄米得 \(\sum_j\|P_j V\|^2=\|V\|^2\)，范数对列求和。由 (5) 和 \(Y_j\) 零迹又有 \(\sum_j\langle P_j V,Y_j\rangle=0\)。比较 \(\sum_j\|V D_j\|^2=\|V\|^2\) 与 \(VD_j=P_j V-Y_j\)，得 \(Y=0\)。

## 4　一般壁上的奇异厄米矩阵铅笔

以下设 \(D\) 不是球。反设 \(Y\ne0\)，记
\[
 W_1=\left(\bigcap_j\ker Y_j\right)^\perp\subseteq\mathbb C^\ell,\qquad
 A_a=i\big([D_j,D_l]+E_jE_l^*-E_lE_j^*\big),\qquad A(n)=\sum n_a A_a ,
\]
其中 \((a,j,l)\) 循环取 \((1,2,3)\)。把 \(Y_j\) 看作到函数空间的映射。记 \(q_j=(ik)^{-1}\gamma\partial_\nu Y_j\)，三行组成 \(q\)。交换 (3) 中的 \(P_j,P_l\) 再取迹，并对 (5) 的散度取迹，得到
\[
                  F A_a=-i(\nu\times q)_a,\qquad \nu^\top q=0 .                       \tag{7}
\]
叉积逐列计算，故 \(F A(\nu)=0\)。由 \(F\) 的列独立性，所有 \(A_a\) 在 \(W_1^\perp\) 上为零。厄米性使 \(W_1\) 不变，可限制到此空间。

任一实单位法向都在壁上出现，由沿该方向最大化高度即可。若限制后的 \(A(n)\) 有一个可逆值，附近法向的非空开壁片上 \(F\) 在 \(W_1\) 上为零。(7) 的法向与切向两式给出 \(q\) 在该开片上也消去 \(W_1\)。零迹列的局部 Cauchy 唯一性便迫使 \(Y\) 消去 \(W_1\)，矛盾。因此限制矩阵的行列式作为多项式恒零。

在有理函数域解线性方程，清分母，再取非零齐次部分。有非零 \(W_1\) 值齐次多项式 \(b(t)\)，使 \(A(t)b(t)=0\)，\(t\) 是独立的三维实变量。置 \(y(t,x)=Y(x)b(t)\)，其各分量系数都在 \(\mathcal H\) 中。由 \(W_1\) 的定义，\(y\) 不恒零。由 (5)、(7) 和 (4) 得
\[
                 P\cdot y=0,\qquad t\cdot(P\times y)=0 .                              \tag{8}
\]
第二式的左边迹是 \(t\cdot(\nu\times q)b(t)=i F A(t)b(t)=0\)，故是 Dirichlet 零模。它又由零模的导数组成，所以正交于全部零模。这里用到实在的体内延拓。单独的壁面矩阵恒等式没有这个推理步骤。

## 5　对任意次多项式核作消元

点积与叉积均作双线性运算。在以 Helmholtz 解为系数的 \(t\) 多项式上置
\[
 P_t=t\cdot P,\qquad L=P\cdot\partial_t,\qquad
 \mathcal B=t-P P_t .
\]
\(P_i\) 彼此交换，且 \(P\cdot P=1\)。由 (8)，\(\mathcal B\times y\) 与 \(P\) 的点积和叉积都为零。再用向量三重积即得 \(\mathcal B\times y=0\)。

设 \(y\) 齐次次数为 \(s\)。对 \(\mathcal B_i y_j-\mathcal B_j y_i=0\) 作 \(\sum_i\partial_{t_i}\)，得
\[
               (s+1)y=\mathcal B\,\operatorname{div}_t y + P_t L y .                   \tag{9}
\]
首乘积给 \((2+s)y_j-P_t L y_j\)，次乘积给 \(y_j-P_j(P\cdot y)+\mathcal B_j\operatorname{div}_t y\)。因 \([L,P_t]=1,\ [L,t_i]=P_i\)，有 \([L,\mathcal B_i]=0\)。所以 \(Ly\) 保留 \(P\cdot Ly=0,\ \mathcal B\times Ly=0\) 且次数低一。

零次情形由 (9) 得 \(y=0\)。归纳时将 \(Ly=\mathcal B\varphi_0\) 代回 (9)，即得
\[
     y=\mathcal B\varphi,\qquad
     \varphi=\frac{\operatorname{div}_t y+P_t\varphi_0}{s+1}.
\]
若 \(Ly=0\) 可取 \(\varphi_0=0\)。因此 \(y\ne0\) 迫使 \(s\ge1\)，且 \(\varphi\) 为 \(s-1\) 次齐次多项式，系数在实体内满足 Helmholtz 方程，未预设其零迹。取 \(h=P_t\varphi\)。因为 \(y\) 有零迹，
\[
                          \gamma P_i h=t_i\gamma\varphi .                            \tag{10}
\]

## 6　切向递推与非脐点

任取连通壁面坐标图 \(x=x(u_1,u_2)\)，记 \(x_a=\partial_{u_a}x,\ s_t=t\cdot x,\ h_0=\gamma h,\ h_1=\gamma\varphi\)。由 (10)
\[
 \partial_{u_a} h_0=ik(t\cdot x_a)h_1,\qquad
 (t\cdot x_1)\partial_{u_2}h_1=(t\cdot x_2)\partial_{u_1}h_1 .
\]
第二式来自交换坐标导数。两个独立线性形式互素，故 \(\partial_{u_a} h_1\) 被各自的 \(ik(t\cdot x_a)\) 整除，商是同一个低一次多项式。商的系数光滑，因为可在每点取 \(t\cdot x_1,t\cdot x_2,t\cdot\nu\) 为随点光滑变化的线性坐标，整除只需移掉一个幂次，且局部商由唯一性拼接。若被除式是零次，两偏导只能全零。如此递推得次数 \(s-j\) 的 \(h_j\)，满足
\[
 \partial_{u_a} h_j=ik(t\cdot x_a)h_{j+1},\qquad h_{s+1}=0 .
\]
在连通坐标图上
\[
 c_j(t)=\sum_{l=0}^{s-j}\frac{(-ik s_t)^l}{l!}h_{j+l}
\]
的两个偏导都逐项抵消，故为只依赖 \(t\) 的多项式。有限 Taylor 平移的逆式给
\[
 h_0=p(s_t;t),\quad h_1=\frac{p'(s_t;t)}{ik},\qquad
 p(\sigma;t)=\sum_{j=0}^s\frac{(ik\sigma)^j}{j!}c_j(t).
\]
撇号只对 \(\sigma\) 求导。当 \(t\cdot\nu(x)=0\) 时，体内恒等式 \(h=P_t\varphi\) 还能从壁上的切向导数读取，
\[
                 p(s_t;t)=\frac{|t|^2}{(ik)^2}p''(s_t;t).                             \tag{11}
\]
求导中固定 \(t\)，只在该点要求它相切。

非球形光滑闭壁有严格椭圆且非脐的一点。事实上到某内点距离最大的壁点由外切包围球给正定的 \(d\nu\)。若所有正定点都为脐点，在正定区域的连通分支上 \(d\nu=\lambda I,\ \lambda>0\)。交换法向的两坐标偏导可知 \(\lambda\) 常数。因此分支闭合，因极限点仍有同一正值且邻域局部连通。连通实体及连通外域给壁连通，故整壁有 \(\nu-\lambda x\) 常值，是球面。

现在在严格椭圆非脐点取一个非主方向的切向量 \(t_0\)。壁面映射
\[
                        x\longmapsto(t_0\cdot\nu(x),t_0\cdot x)
\]
的两切向梯度 \(d\nu(t_0),t_0\) 独立。带参数逆函数定理给出 \(t_0\) 的开邻域和一个共同实开区间，所有这些 \(t\) 的对应映射在同一坐标图内都覆盖 \((0,\sigma)\) 的此区间。因此 (11) 对该区间每个 \(\sigma\) 都成立。多项式不可能等于自身二阶导数乘常数，除非为零。再由 \(t\) 的多项式性得到 \(p\equiv0\)。

于是 \(h_0,h_1\) 都在此壁片上消失，(10) 给出 \(h\) 的零 Cauchy 数据。唯一延拓得 \(P_t\varphi=0\) 在 \(D\) 内恒成立。由
\[
              0=L^a P_t\varphi=P_t L^a\varphi+a L^{a-1}\varphi
\]
从高次向低次递推得 \(\varphi=0\)。这与 \(y\ne0\) 矛盾，故 \(Y=0\)。

## 7　消去最后的共振余项

令 \(Y=0\)。对 (3) 的 \(V\) 交换两导数，先用独立的值迹排除 \(V\) 的系数矩阵，得到
\[
 Z(E_i^*D_j-E_j^*D_i)+L_iE_j^*-L_jE_i^*=0.
\]
模掉 \(Z\) 的列空间，记 \(L_i'\) 为相应商映射，由上式和 (5) 得
\[
                  L_i'E_j^*=L_j'E_i^*,\qquad \sum L_i'E_i^*=0 .
\]
在有限维商空间取任意内积。用同一向量 \(b\) 作伴随检验，\(a_i=(L_i')^* b\) 满足
\[
                  E_j a_i=E_i a_j,\qquad\sum E_i a_i=0 .                             \tag{12}
\]
对满足 (12) 的任何常列三元组，置 \(u_i=Z a_i\)。(3) 给 \(u\) 的旋度、散度均落在 \(\mathcal H\) 内，又由 (4) 正交于它，故全为零。向量 Laplacian 恒等式与 \(k>0\) 给 \(u=0\)，再由 \(Z\) 的列独立性得全部 \(a_i=0\)。因此 \(L_i=Z N_i\)。

现在 \(P_i\) 在 \([V,Z]\) 上以矩阵
\[
 M_i=\begin{pmatrix}D_i&E_i\\E_i^*&N_i\end{pmatrix}
\]
作用。这些矩阵两两对易且 \(\sum_iM_i^2=I\)。将两组恒等式的右上块和相应左下块的伴随比较，得
\[
 E_i(N_j-N_j^*)=E_j(N_i-N_i^*),\qquad
                       \sum_i E_i(N_i-N_i^*)=0 .
\]
逐列使用 (12)，\(N_i\) 厄米。空的不可见块无须此步。三个对易厄米矩阵同时酉对角化，对角三元组实且模一。沿连通域积分一阶方程得到平面波，酉变换保持 \(CC^*=X\)。列独立性排除重复方向。反过来每个这样的秩一平方都直接满足 (1)。

## 8　反模型、两条独立路线及其限制

### 8.1　上一轮球面四维反模型能否补上 Green 配对

[原反模型](../../experiments/danus/signed-runs/round48-sphere/632bb06a58bf9cba.md)中第四个常数迹不与 \(\sin r/r\) 的球面法导正交。第 3 节所引[球面命题](../../experiments/danus/signed-runs/round49-coupling/proposal.json)还排除了任意同型修补。只考虑四维可见迹行 \(F\)，仅假定已知一个非零的真实不可见 Dirichlet 模 \(h\)，令 \(g=\partial_\nu h/(ik)\)。若有
\[
 F N=g\nu^\top,\quad
 \partial_v F=ik F D_v,\qquad D_v=\sum_j v_jD_j,\quad
 \int_{\partial D}\bar g F\,dS=0
\]
对所有壁面切向 \(v\) 成立，第一式与法向满射使 \(4\times3\) 矩阵 \(N\) 满列秩，因为 \(g\) 在稠密集非零。由第 3 节 \(g(-x)=\epsilon g(x)\)，\(\epsilon=(-1)^n\)。行
\(F_\epsilon(x)=(F(x)+\epsilon F(-x))/2\) 在 \(N\) 的固定一维左核中，写作 \(a(x)u\)。

沿实单位切向 \(v\) 微分第一式，右乘 \(v\)，在对径点使用完全相同的环境向量 \(v\)。两式按奇偶性组合给
\[
                 ik a(x)uD_v N v=g(x)/R_0 .
\]
任意两法向有公共实单位切向，故在 \(g\ne0\) 上 \(a/g\) 是同一个非零常数。由连续性及对径变换，\(0=\int\bar g F_\epsilon\) 与 \(\int |g|^2>0\) 矛盾。这里没有要求其余四列已经在体内延拓。[另一份一般曲面证明](../../experiments/danus/signed-runs/round49-normal/159dfef405023438.md)进一步在秩四去掉球面条件，使用了 \(D_j\) 的厄米性。

### 8.2　无散关系空间很小时的中间证明

令 \(\mathcal S=\{(h_j)\in\mathcal H^3:\sum P_jh_j=0\}\)。若 \(\mathcal S=0\)，(5) 已直接给 \(Y=0\)。中间稿还单独推到 \(\dim\mathcal S\le4\)（包含 \(\dim\mathcal H\le4\)）。其方法是对第 4 节的奇异铅笔先排除一次多项式核，再用低维伴随矩阵或秩二分块分析。第 5、6 节的任意次消元取代了这一步。

[中间稿](../../experiments/danus/signed-runs/round49-coupling-curl/proposal.json)有[独立审稿 correct](../../experiments/danus/signed-runs/round49-coupling-curl/verification.json)，但[网关返回 HTTP 500](../../experiments/danus/signed-runs/round49-coupling-curl/receipt.json)，没有事实号。全秩稿直接证明所需恒等式，不以此中间稿为前驱。

### 8.3　仅一体轴对称时有更强的秩结论

[事实 5fde575f7c4e2622](../../experiments/danus/signed-runs/round49-coupling-axis/5fde575f7c4e2622.md) · [核验 0935b900ef90c515](../../experiments/danus/signed-runs/round49-coupling-axis/verification.json) · [回执](../../experiments/danus/signed-runs/round49-coupling-axis/receipt.json)

若仅 \(D\) 绕某轴旋转对称，还能推出每个 (1) 的解都有 \(r=\ell\)。第二体、场空间和读数均可不对称。独立证明如下。

取轴向坐标 \(z\)，柱坐标 \((\rho,\theta,z)\)，令 \(P_\pm=P_x\pm iP_y,\ D_\pm=D_x\pm iD_y\)。反设存在不可见列。将可见空间限制到第 3 节的 \(W_0\)，它对厄米 \(D_j\) 是约化子空间，包含所有 \(E_j\) 的像，(3) 与归一式保留。因整个 Dirichlet 核在轴旋转下不变且有限维，其元素仅有有限多个角频。微分只会让角频移动至多一阶。故限制后的 \(V\) 各列是有限角频和。若所有值迹均只有零频，(3) 会使非零不可见列的法导乘法向向量在旋转圆上固定，与横向法向随角度旋转矛盾。

记 \(V^{(m)}\) 为保留 \(e^{im\theta}\) 的角投影。必要时翻转角向，使**值迹**有最高正频 \(M\)。\(\gamma V^{(M+1)}=0\) 已够用，无需体内该频率为零。对 \(D_z\) 的任一特征列 \(v\)，取 \(f=V^{(M)}v\)，特征值为 \(\lambda\)。由 (3)
\[
 t=P_+f\in\mathcal H,\quad h=(P_z-\lambda)f\in\mathcal H,\qquad
          P_z t-P_+ h=\lambda t .
\]
由 (4)，若 \(\lambda\ne0\)，则 \(t=0\)。若此时 \(f\) 值迹非零，在离轴小盒有 \(f=(x+iy)^M a(z)\)，\(a''+k^2a=0\)，沿连通体内延拓该式。\(h\) 零迹迫使 \(a'=ik\lambda a\)，因为实体所穿过的每个高度都有离轴壁点。故 \(\lambda=\pm1\)，归一式迫使 \(D_xv=D_yv=0\)。于是 \(\gamma P_- f=0\)，与 \(P_-f=2M(x+iy)^{M-1}a(z)/(ik)\) 矛盾。

所以最高可见频只取 \(\lambda=0\)。由 \(\gamma P_z V^{(M)}=\gamma P_+V^{(M)}=0\) 得
\(\gamma V^{(M)}=(x+iy)^M c\)，其中 \(c\ne0\) 为常行。事实上除去角因子与 \(\rho^M\) 后，轴、径向导数在壁上同时为零。离轴壁连通，因为光滑旋转不变壁上的轴点局部为水平切面的图心，只有有限多个，去掉它们不会断开连通曲面。

置 \(v_0=c^*/(cc^*)\)，重新取 \(f=V^{(M)}v_0\)，\(P_0=(x+iy)^M\)，则 \(f\) 的壁上 Cauchy 数据与 \(P_0\) 完全相同。由 \(P_z f,P_+f\in\mathcal H\)，
\[
                f=P_z^2 f+P_-P_+ f\perp\mathcal H .
\]
再取 \(v=V^{(M-1)}D_-v_0,\ a=cD_+D_-v_0\)。(3) 给 \(l=P_-f-v\in\mathcal H\)，所以 \(\gamma v=2M(x+iy)^{M-1}/(ik)\) 非零，\(a=\|D_-v_0\|^2 cc^*>0\)。同样 \(P_+v-af\in\mathcal H\)。但 \(P_+v=f-P_z^2 f-P_+l\perp\mathcal H\)，于是体内严格有 \(P_+v=af\)。

离轴写 \(f=(x+iy)^M u,\ v=(x+iy)^{M-1}w\)。壁上 \(u=1,\ u_\rho=u_z=0,\ w=2M/(ik)\)。体内方程给
\[
 w_\rho=ik a\rho u,\qquad w_{zz}+w_{\rho\rho}+(2M-1)w_\rho/\rho+k^2w=0 .
\]
在离轴壁上 \(w_\rho\ne0\)，故恒值 \(w\) 的子午线不能有高度临界点。取局部图并令 \(\psi(z)=\rho(z)^2/2\)，则壁上
\[
 w_z=-ik a\psi',\quad w_{z\rho}=0,\quad w_{\rho\rho}=ik a,\quad
                    w_{zz}=2ikM(1-a).
\]
沿图微分第一式得 \(\psi''=-2M(1-a)/a\)。由连通性，各局部二次式一致。最高最低点只能在轴上，所有中间高度都与离轴壁相交，于是 \(\psi\) 介于两根之间为正，壁为旋转椭球。

用 \(f-P_0\) 与任意实 \(|\xi|=k\) 的 \(e^{i\xi\cdot x}\) 配对，得 \(\int_D P_0 e^{i\xi\cdot x}=0\)。若赤道半轴为 \(A\)，极半轴为 \(B_0\)，中心高 \(z_0\)，椭球示性函数的 Fourier 积分为
\[
 A^2B_0 e^{iz_0\xi_z}
 H\big(A^2(\xi_x^2+\xi_y^2)+B_0^2\xi_z^2\big),\qquad
 H(s)=\int_{B_1}e^{i\sqrt{s}t_1}dt .
\]
偶次矩全正使 \(H\) 是非多项式整函数。作 \((\partial_{\xi_x}+i\partial_{\xi_y})^M\) 后，除原前因子外得到 \((2A^2)^M(\xi_x+i\xi_y)^M H^{(M)}\)。若 \(A\ne B_0\)，则 \(H^{(M)}\) 在一个实开区间恒零，矛盾。故 \(D\) 是球。第 3 节已对球排除 \(r>\ell\)，完成反证。

### 8.4　可见秩下降的精确例子及双壁限制（本节未单独送审）

**为什么一般不能断言 \(r=\ell\)。** 取 \(k=1\)，在球面概率面积上积分得
\[
           \int_{S^2} e^{id\cdot x}\,d\mu(d)=\frac{\sin |x|}{|x|}.
\]
在半径 \(\pi,2\pi\) 周围取不交的小闭环带，使右边在每个带内径向导数严格同号且与零有正间隔，两端值异号。球面作足够细的有限分割，取各块面积为权、块中方向为点，再将这个有限概率测度与其对径像取平均。合并重复点后所得
\[
                  p(x)=\sum_{j=1}^s c_j e^{id_j\cdot x}
\]
为实函数，\(c_j>0\)，各方向不同。因被积函数及一阶导数在球面与两闭环带的乘积上一致连续，有限和可在两带同时 \(C^1\) 逼近球面平均。故各射线上每个带中恰好有一个简单根，隐函数定理给两个严格嵌套的实解析星形闭壁。它们是以该固定有限和为入射时**精确**零散射的两个障碍物。逼近只用于产生壁，固定这些根图之后没有零迹误差。

对其中任一体，单独取所有 \(e^{id_j\cdot x}\) 为内场列，彼此线性独立，因为可沿一般直线限制到不同的一维频率。\(X=I_s\) 满足 (1)，但 \(B(c_j)_j=0\)，故 \(r>\ell\)。[第 48 轮四维反模型](../../experiments/danus/signed-runs/round48-sphere/632bb06a58bf9cba.md)缺少完整内延拓且没有真实平面波列。本例有真实内延拓，(1) 的解本身就是平面波平方和。没有证明这些单个平面波各自都在同一对实体上匹配，因此本例不能用于反驳单束平面波唯一性。

**在完整拼接上，两壁必须同时为实解析。** 若完整拼接上某个解有 \(r>\ell\)，第 1 节分解得到 \(r\) 个在同一对实体上分别匹配的实方向。其值迹有非平凡线性关系，因此有一份非零有限平面波和 \(p\) 在所选壁上消失。对这个组合入射，所选体零散射，各单波的匹配性和线性性给另一体散射远场也为零。由 Rellich 与外域连通，另一体的散射场也恒零，所以同一个 \(p\) 在另一壁上同样消失。注意这一整段只对 (1) 的解空间中真有共振降秩时成立，未声称整个 \(B\) 必然单射。

任一这样的光滑壁在每一点都实解析，包括 \(\nabla p=0\) 处。这里给出局部理由。取 \(p\) 的一个非零实分量 \(u\)，原点处把壁写为 \(z=\psi(y)\)，\(\psi(0)=0,\ \nabla\psi(0)=0\)。\(u\) 的首个非零齐次项 \(P_n\) 调和且在切平面消失，所以 \(\partial_zP_n(y,0)\) 不恒零，否则由调和递推整个 \(P_n\) 为零。转动切坐标并取小闭区间 \(s\in[a,b]\) 使 \(\partial_zP_n(1,s,0)\ne0\)。函数
\[
                    t^{-n}u\big(t(1,s),t h\big)
\]
解析跨过 \(t=0\)，在那里 \(h=0\) 是简单根。带参数解析隐函数定理和区间紧性给 \(\psi(t(1,s))\) 共同的正收敛半径与系数上界 \(C R^{-j}\)。其 \(j\) 次齐次 Taylor 项在 \((1,s)\) 上是次数至多 \(j\) 的多项式。在 \([a,b]\) 上取 \(j+1\) 个等距点作 Lagrange 插值，因第 \(l\) 项分母模为 \(((b-a)/j)^j l!(j-l)!\)，分子系数绝对值和至多 \((1+\max(|a|,|b|))^j\)，得全部 Taylor 系数有统一指数上界。故 \(\psi\) 的形式级数收敛到解析图 \(\psi_0\)。

由同喷射，\(u(y,\psi_0(y))\) 解析且平坦，故恒零。除去最大次的因子 \(z-\psi_0(y)\)，得余因子 \(v\)。若 \(\psi\ne\psi_0\) 的开集积到原点，\(v(y,\psi(y))\) 在其上恒零，所有导数在原点都为零。于是 \(v(y,\psi_0(y))\) 也恒零，违反最大整除次数。因此 \(\psi=\psi_0\)。特别是任一物理壁存在一个非解析点，就有 \(\ker B\cap\operatorname{ran}X=0\) 对所有 (1) 的解成立。

**进一步的方向下界。** 非零有限实方向平面波和若消失在光滑有界非空体的整壁上，其去掉零系数和重复方向后的支撑数至少为七。因此在真实内延拓模型中，(1) 的任何 \(r>\ell\) 解都要求 \(\ell\ge6,\ r\ge7\)。事实上在上面的 \(r\) 个平面波中取极小相关的值迹子族，其大小至多 \(\ell+1\)。以下证明支撑数断言，允许系数为复数且 \(k>0\) 任意。

设 \(p=\sum_{j=1}^s c_j e^{ik d_j\cdot x}\) 满足整壁零迹。各 \(d_j\) 的实仿射张成必为三维，否则存在非零方向 \(v\) 使所有 \(d_j\cdot v\) 相等。沿 \(v\) 的直线平移仅给 \(p\) 乘公共相位，每条穿过体内的线都碰壁，迫使 \(p\) 在开集上为零。取一个严格椭圆开片，缩小到法导处处非零，因零 Cauchy 数据不能在开片上成立。局部选光滑相位 \(\theta(x)\)，使
\[
 \gamma_j=e^{-i\theta(x)} c_j e^{ikd_j\cdot x},\qquad
             \sum_j d_j\gamma_j\in\mathbb R^3 .
\]
这是因为 \(\nabla p/(ik)\) 在壁上是实法向乘一个非零复标量。又 \(\sum\gamma_j=0\)。令 \(A\) 为列 \((1,d_j^\top)^\top\) 组成的实矩阵，秩四。取 \(\ker A\) 的实基为矩阵的列，记其行为 \(b_j^\top\)，则
\[
       \Im\gamma_j=b_j\cdot t(x),\qquad t(x)\in\mathbb R^{s-4}.
\]
映射 \(x\mapsto(\gamma_j)\) 的壁上实微分秩为二，因为各比值 \(\gamma_j/\gamma_1\) 的相位差微分为 \(k(d_j-d_1)\cdot dx\)。逐个缩小非空开片，使每个 \(\Re\gamma_j\) 要么处处非零，要么恒零。后一种分量因模固定而局部恒定，前一类由虚部和符号决定。故 \(t\) 的微分秩至少二，得到 \(s\ge6\)。

若 \(s=6\)，\(t\) 的像含二维开集，因而不存在恒零实部的分量（非零常数不能是 \(b_j\cdot t\) 在开集上的值）。写 \(w_j=|c_j|\) 和实部符号 \(\epsilon_j\)。在此开集上
\[
          \sum_j\epsilon_j w_j\sqrt{1-((b_j/w_j)\cdot t)^2}=0 .
\]
各根号自变量严格为正的公共条带交是凸的，含原点，故恒等式传到原点。将 \(b_j/w_j\) 按相差正负号分组。在一般过原点直线上，各组线性形式斜率的平方互异。比较偶次 Taylor 系数，Vandermonde 可逆给出每组 \(\sum \epsilon_j w_j=0\)，包括零向量组。因此每组至少两个指标。

对任一非零组取垂直该组行向量的非零 \(t\)。向量 \((b_j\cdot t)_j\) 是非零仿射关系，至少有四个非零项，因为球面上三不同点不共线。该组以及零组总数因此至多两个。遂无零组，共有三组、每组恰两项。组内模相等、实部符号相反。若两行相反则 \(\gamma_l=-\gamma_j\)，迫使 \(d_l-d_j\) 的线性高度在开片恒定，违反严格椭圆性。因此两行相同，\(\gamma_l=-\bar\gamma_j\)。各对比较后，同理知所有对的 \(d_l+d_j\) 相同。每对的半差都与公共中心正交，而半差张满三维，故中心为原点。此时共同相位 \(e^{2i\theta(x)}\) 为常数，转一个全局相位后每对指数之和都是实余弦乘正振幅。

三对轴向独立，故作可逆实仿射变换后零集为 \(\sum_{j=1}^3 a_j\cos x_j=0,\ a_j>0\)。每个正值点都可逐坐标连续移至三个余弦同时取一、途中总值不减的位置，再沿系数最小的坐标整条线保持严格正。负值点同样可以保持严格负地连到无穷远。取实体内任一非零点便与整壁零迹矛盾，排除 \(s=6\)。

## 9　审查与读数边界

- 全秩证明依赖第 3 节的球面结果以及前轮的列分解、双壁识别和有限维分离。轴对称强化、四维可见像壁面论证以及网关未入图的低维稿均非其必需前驱。[主稿审查记录](../../experiments/danus/signed-runs/round49-coupling-all/verification.json)与[校验清单](../../experiments/danus/signed-runs/round49-coupling-all/SHA256SUMS)已归档。另一次独立交叉审查逐式检查了主稿、球面、分离和装配前驱，未发现错误。这些是文字证明与 AI 审查，未声称 Lean 已验证相应 PDE 或代数。
- **逐组离散读数推论，未单独送审。** 送审主稿中 \(R\) 取联合单射。逐式核查可把此处放宽为同一个 \(R\) 分别对 \(\operatorname{span}[\gamma f,\gamma P_jf]\) 单射，\(j=1,2,3\)。理由是从协方差推出像包含以后，每一条 \(T_j C=[U D_j,U E_j]\) 只须在自己的那一组恢复为迹等式，恢复之后全部推导都在函数空间中。选择坐标旋转须在恢复原三个分量以后。由[第 41 轮离散读数证明](../../experiments/danus/signed-runs/round41-cross/aa5b8f07c45e8026.md)，三组每组维数至多 \(2m\)，在同一非空开角窗中几乎每个 \(2m\) 元观测组同时分离三组。具体地，每组可逐次选点降低核维数，得到一个非零的解析评价子式。对各组非零子式的零测例外集取有限并即可。这不保证 \(2m\) 点在所有四块的联合张成上单射。离散组合是对固定候选几何的辅助读数，不能把真实测量的全方向远场相等假设换成有限点相等。
