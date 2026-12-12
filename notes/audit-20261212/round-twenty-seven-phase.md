# 第二十七轮　用相邻两阶确定平面波的方向和相位

[上轮同阶抵消和集中](round-twenty-six-coherent.md) · [第二轮奇矩压力](round-two-challenge.md) · [第三轮四维差项](round-three-gap.md) · [全阶微分迹下界](round-twenty-five-mixed.md)

**在给定模型中怎样找出所有可能的入射。** 若夹层完整实重数为二，在任意一个内点取两列单层势的三阶调和导数，可把所有真实入射缩至至多两条无向轴。再选一个一般内点，只在该点同时取三阶和四阶，就能判定每个正负方向并解出真实模态系数。给定方向时直接用后一个点。这个结论推广到任意有限重数。

**对上轮判据的修正。** 单个模态只要在整个内体外域可延拓且有辐射矩，高阶平移的归一化输出就会集中在内壁。无需有第二张零壁，入射也无需是平面波。要识别单束相位，可以把相邻阶联系起来，再用一次压力给无向轴定向。在双模、稳定核一维且辐射 Gram 奇异的分支，还可直接分析原两壁微分迹的中间奇异值与相邻阶的算子乘积。

本页用已给的几何和全部夹层模态作精确数学检验。一般点指对固定数据去掉 Lebesgue 零测集。未给所有几何共用的采样点或统一的数值误差阈值。也未证明这些检验在每一对不同几何上都会失败。

## 1　一个点筛轴，少数点确定方向

\(I,O\) 为非空有界连通的三维光滑声软域，外域各自连通，\(\bar I\subset O\)，夹层 \(Q=O\setminus\bar I\) 连通。固定 \(k>0\)，设 \(w=(w_1,\ldots,w_m)^t\) 为 \(Q\) 上 \(k^2\) 处**完整** Dirichlet 实本征空间的任意实基，\(m\ge1\)。在外壁 \(\partial O\) 取实体外法向 \(\nu\)，定义
\[
 q=\partial_\nu w,\quad
 F(x)=\int_{\partial O}\frac{e^{ik|x-y|}}{4\pi|x-y|}q(y)\,dS_y,\qquad x\in O.
\]
用 \(T=\nabla/(ik)\)，\(\mathcal H_N\) 取复齐次调和多项式的**确切** \(N\) 阶，按球面面积 \(L^2\) 范数归一。写
\[
 C_N(x)p=p(T)F(x)\in\mathbb C^m,\qquad E_N(d)p=p(d).
\]
取真实单平面波 \(P_d=e^{ikd\cdot x}\)，\(d\in S^2\)，总场 Dirichlet 零迹，散射修正满足 Sommerfeld 出射条件。匹配指同一波下两体在全观测球的复散射远场相同。

选 \(N\ge1\) 满足
\[
                  2N>(m+2)(m-1),\qquad s=\lceil(m+1)/3\rceil .      \tag{1}
\]
在任意一点 \(x_0\in O\) 保留 \(E_N(d)\) 落入 \(C_N(x_0)\) 复行空间的无向轴，至多 \(m\) 条。每轴两个方向都保留。对几乎每组 \(s\) 个点 \(x_i\in O\)，通过以下线性系统的方向**恰为全部真实匹配方向**，
\[
 \boxed{\quad c^t C_l(x_i)=e^{ikd\cdot x_i} E_l(d),\qquad
             l=N,N+1,\quad 1\le i\le s .\quad}                       \tag{2}
\]
一个方向只取同一个 \(c\in\mathbb C^m\)。通过时 \(c\) 唯一，\(\Re c,\Im c\) 正是物理实二维平面的基。所有采样均可限制在任意固定内球中。若方向预先给定，无需首点筛轴。

**从层势回到物理。** 各 \(F_j\) 在 \(O\) 内解析且独立。若 \(c^t F=0\)，外部同一层势也零迹出射，故在外部恒零。法向跳跃给 \(c^t q=0\)，夹层零 Cauchy 数据给 \(c^t w=0\)。若物理匹配，Rellich 和延拓使内体总场 \(U\) 在 \(Q\) 等于某 \(c^t w\)。将 \(O\) 内的 \(P_d\) 与外部负散射场胶合，正好得到 \(c^t F=P_d\)。反向若这个等式成立，外部 \(P_d\) 减去同一层势的值迹为零，法向迹是 \(c^t q\)。接上 \(Q\) 内的 \(c^t w\) 即为内体总场。推导不要求 \(O\) 本身避开内部共振。若 \(\Re c,\Im c\) 相关，则 \(U\) 的某个实相位在夹层恒零，沿内体外域延拓到无穷远，与沿 \(rd\) 射线不衰减的正弦振荡矛盾。

### 1.1　为什么只有有限条轴

任意 \(m+1\) 条不同实轴在 \(\mathcal H_N\) 上的评价独立。反设相关，转动坐标使每个方向都不平行第三轴。取
\[
 a(t)=(1-t^2,i(1+t^2),2t),\qquad a(t)\cdot a(t)=0.
\]
将评价关系作用于 \((a(t)\cdot\omega)^N\)，得到一组相关的多项式。选其中极小相关子族 \(f_j=(a(t)\cdot d_j)^N,\ 1\le j\le L\)，\(2\le L\le m+1\)。每个二次式的判别式为 \(4|d_j|^2\)，有两个简单根。不同轴的根对互不相交，因为两条独立实轴的复共同正交补是一个实非空方向的复张成，不含非零空向量。

任取 \(L-1\) 项作 Wronskian，皆非零且两两只差非零常数因子。确实可先线性消元到次数互异，首项含非零 Vandermonde 行列式，再用极小相关性。不同次数和求导阶数给 Wronskian 的次数上界 \((L-1)(2N-L+2)\)。在每个根上选含对应列的 Wronskian，至少消失至 \(N-L+2\) 阶。于是总零数下界为 \(2L(N-L+2)\)，由 (1) 严格超过次数上界。矛盾。因而至多 \(m\) 维行空间只含至多 \(m\) 条这样的轴。真匹配必通过首点，因为 \(P_d(x_0)\ne0\)。

### 1.2　为什么相邻两阶就能分开三个场

取连通开集上 \(b\le3\) 个复线性无关的 Helmholtz 场，组成列 \(f\)。对任意 \(N\ge1\)，其 \(N,N+1\) 两阶调和导数在几乎每点联合给出秩 \(b\)。以下用复双线性空向量 \(a\) 记
\(R_j(a)=(a\cdot T)^j f,\ R_0=f\)。
\((a\cdot\omega)^j\) 张满 \(\mathcal H_j\)。用多项式微分配对，若调和多项式与全部这些幂正交，则它在空锥为零，必被 \(\omega\cdot\omega\) 整除。按 \(\omega_3\) 除法再取两个根即可看出整除。乘以该二次式与 Laplace 算子互为转置，调和子空间上的配对由实正定配对复化而非退化，故该多项式为零。

若泛秩不足，在一小球上按最大非零子式可取解析的非零系数列 \(c(x)\)，使 \(c^t R_N=c^t R_{N+1}=0\)。假定已知 \(c\) 消去 \(j,j+1\) 两阶，\(j\ge1\)。则
\[
 (h\cdot\omega)(a\cdot\omega)^j-
       \frac j{2j+1}(h\cdot a)(\omega\cdot\omega)(a\cdot\omega)^{j-1}
\]
是调和齐次式。沿常向量 \(h\) 微分 \(c^tR_j(a)=0\)，用 \(T\cdot T=1\) 和高一阶消去式得到
\[
 (\partial_h c)^t R_j(a)=-\frac{ikj}{2j+1}(h\cdot a)c^t R_{j-1}(a). \tag{3}
\]
固定评价点，把两侧看成 \(h\) 到空锥上函数的线性映射。左侧可对系数模掉 \(c\)，秩至多 \(b-1\le2\)。右侧最后因子若非零则秩三，因为在空锥非空开片上为零的线性式必为零。这迫使 \(c\) 再消掉低一阶。递降至零阶，再由调和分解和 Helmholtz 方程得 \(c\) 消去直至 \(N+1\) 阶的全部普通导数。

普通零、一、二阶导数的累积泛秩从一开始。若最终仍小于 \(b\le3\)，其中必有相邻两级泛秩相等。取同时达到这些泛秩的子球，较低一级的列空间便对坐标微分封闭，因为生成列的导数已在其中，且按固定子式可取解析展开系数。故某一点的所有 Taylor 列均落在该点的真子空间，取一个常数行消去这些列，与解析性及独立性矛盾。于是联合泛秩已满，一项非零解析子式的零集是零测集。

现在对每个候选 \(d\) 考察 \(\operatorname{span}_{\mathbb C}\{F_1,\dots,F_m,P_d\}\)。一次选其中三个独立场或剩余的全部场，用上述结论，一般点至少消去三维自由度或直接使余核为零。接着在余核内重做。因此存在 \(s\) 个点使联合采样单射，解析子式保证几乎每组点都如此。交上有限多个候选的满测集，(2) 恰等价于 \(c^t F=P_d\)。

## 2　用高阶确定轴，再用一次压力给它定向

这一段只取某个真实匹配的**物理实二维平面**内的任意实基 \(w_1,w_2\)，不再要求它张满整个夹层。若 \(m=2\)，直接用全基。固定 \(x\in O\)，记
\[
 \begin{aligned}
 b_N^0&=\sqrt{(2N+1)/(4\pi)},\qquad D_N=C_N(x)/b_N^0,\\
 G_N&=\tfrac14\Re(D_ND_N^*+D_{N+1}D_{N+1}^*),\\
 M_j&=-k^{-1}\int_{\partial O}\nu_j q q^t\,dS,\qquad
             \ell_{N,j}=\operatorname{tr}(G_N^{-1}M_j).
 \end{aligned}
\]
令 \(J_{N,j}\) 表示乘 \(\omega_j\) 再正交投影至 \(\mathcal H_{N+1}\)。取
\[
 A_{N,j}=D_{N+1}J_{N,j}D_N^*,\quad
 H_{N,ij}=\Re\operatorname{tr}(A_{N,i}^*A_{N,j}),\quad
 \mathsf P_N=H_N/\operatorname{tr}H_N.
\]
则 \(G_N\) 最终正定且逆一致有界，\(\mathsf P_N\) 最终有定义，
\[
 \boxed{\quad
 \mathsf P_N=dd^t+O(C^N/N!),\qquad
 \frac{\mathsf P_N\ell_N}{|\mathsf P_N\ell_N|}
       =d+O(C^N/N!).\quad}                                         \tag{4}
\]
最后一个分母有严格正下界。这条恢复式不依赖辐射 Gram 是否奇异。

**证明。** 在该平面上写 \(w=aU+\bar a\bar U\)，其中 \(a\) 为复二列向量，\(B=[\Re a,\Im a]\) 可逆。记 \(\mathcal H h=\int_{S^2}e^{ik\omega\cdot x}h(\omega)dS_\omega,\ \lambda=ik/(8\pi^2)\)。由出入单层势之差，
\[
 F=aP_d+\bar a P_{-d}+\lambda\bar a\mathcal H[B_{\bar U}],\qquad
 B_{\bar U}(\omega)=\int_{\partial O}e^{-ik\omega\cdot y}\partial_\nu\bar U(y)dS_y .
\]
取 \(t=P_d(x),\ \epsilon=(-1)^N,\ v_\epsilon=at+\epsilon\bar a\bar t\)，用 \(k_{N,d}\) 表示 \(E_N(d)\) 的单位 Riesz 核。球谐加法公式给评价范数 \(b_N^0\)，紧源密度乘以相位在球面作 \(N-1\) 次 Taylor 逼近并用正交性消去，得
\[
 D_N=v_\epsilon k_{N,d}^*+O(C^N/N!),\qquad
 G_N=G+O(C^N/N!),\quad G=\Re(aa^*)=BB^t .
\]
两个 \(v_\epsilon\) 都非零。由旋转不变性和纬向递推，
\[
 \langle k_{N+1,d},J_{N,j}k_{N,d}\rangle
       =\frac{N+1}{\sqrt{(2N+1)(2N+3)}}d_j.
\]
所以 \(A_{N,j}\) 正好等于右侧标量乘 \(v_{-\epsilon}v_\epsilon^*\)，再加 \(O(C^N/N!)\)。共同因子的范数上下有界且下界为正，归一化给 (4) 的第一式。

写 \(U=c^t w\)，则 \(c^t a=1,\ c^t\bar a=0\)，从而 \(c=B^{-t}(1,-i)^t/2\)，\(\Re(cc^*)=G^{-1}/4\)。由[第二轮的奇矩恒等式](../../experiments/danus/signed-runs/round2-odd-pressure/2b841f2bb4883df0.md)对坐标函数取值，使用其对物理两相的证明即可，
\[
 \operatorname{tr}(G^{-1}M_j)=4c^*M_j c
     =8k\int_{S^2}(d_j-\omega_j)|A(\omega)|^2\,dS_\omega ,
\]
其中 \(A\) 是出射振幅。此向量与 \(d\) 的点积严格正，因为 \(A\) 不恒零，且 \(1-d\cdot\omega\) 仅在一个点为零。由连续求逆和归一化即得第二式。这里恢复的是有向入射，不能仅凭两个相邻阶的球面能量区分 \(d,-d\)。

第 1、2 节见 [Danus 事实 1fc9589a2afcdd08](../../experiments/danus/signed-runs/round27-direct/1fc9589a2afcdd08.md)和[独立文字核验 a84424a6b33b9de5](../../experiments/danus/signed-runs/round27-direct/verification.json)。[AngularFilter.lean](../../InverseScattering/AngularFilter.lean) 的 `adjacentJet_descent` 核验式 (3) 左侧不能单射的线性代数步骤，`axisWronskian_surplus` 核验 Wronskian 零数严格超过次数的整数不等式。空锥与调和分解、解析泛秩、物理层势和相位恢复仍由书面证明承担。

## 3　哪些集中现象自动成立

此节放开重数与匹配，\(u\) 为整个内体外域 \(X=\mathbb R^3\setminus\bar I\) 上的 Helmholtz 解，光滑至内壁。取 \(\Sigma\) 为外壁稍向内的一张平行面，按其所围区域的外法向，定义
\[
 B_u(\omega)=\int_\Sigma
  (e^{-ik\omega\cdot y}\partial_\nu u-u\partial_{\nu_y}e^{-ik\omega\cdot y})\,dS_y .
\]
用 \(\gamma\) 同时取内外壁迹，范数为两壁面积 \(L^2\) 直和。若 \(B_u\ne0\)，则对所有足够大的 \(N\)，
\[
 R_N p=\gamma p(T)u,\qquad
 \|R_N p\|_2\ge N!e^{-CN}\|p\|_2,\qquad
 \|\gamma_{\partial O}p(T)u\|_2\le Ce^{-cN}\|R_Np\|_2 .                \tag{5}
\]
\(R_N\) 像上的正交投影 \(\Pi_N\) 强收敛至零，对任一固定光滑测试函数，\(\|\Pi_N f\|_2=O_M(N^{-M})\) 对每个 \(M>0\) 成立。它没有要求 \(u\) 在任何壁上为零。

**证明。** 将 \(u\) 在 \(\bar I\) 邻域截成零，在大球外保持不变，再从截断场减去其紧支撑源的出射势，得到全空间 Helmholtz 解 \(E\)。原外域 \(u=E+s_0\)，其中 \(s_0\) 出射。记 \(C_\pm\) 为 \(B\) 积分中用基本解 \(\Phi^\pm(x-y)=e^{\pm ik|x-y|}/(4\pi |x-y|)\) 替换测试指数的层势。整场的外矩为零，出射场的外矩是远场乘 \(-4\pi\)，故 \(B_{p(T)u}=pB_u\)。

\(W=p(T)u\) 投影掉整个夹层 Dirichlet 本征空间 \(V\) 后记为 \(W_0\)。由夹层正交补上的零迹 Dirichlet 逆和 Green 公式，
\[
 \|W_0\|_{L^2(Q)}+\|W_0\|_{C^1(\Sigma)}\le C\|\gamma W\|_2 .
\]
对单位 \(p\)，\(|B_u|\) 有正下界的固定小片和[上轮的大圆插值](round-twenty-six-coherent.md)给出 \(\|pB_u\|_2\ge e^{-CN}\)。取 \(l=\lceil D N/\log(N+2)\rceil\)，\(D\) 充分大，将 \(B_u\) 一致逼近至 \(l\) 次，误差 \(C^l/l!=e^{-DN+o(N)}\)。正交性使 \(\ge N-l\) 的高阶部分保留至少 \(e^{-C'N}\) 的下界。反过来 \(B_{W_0}\) 的该部分至多为 \((C^N/N!)\|\gamma W\|\)，因为可逼近至 \(N-l-1\) 阶且 \(N^{l+1}\le e^{C'N}\)。被去掉分量的矩在固定有限维空间 \(B(V)\) 中，全范数由相减至多 \(C(1+\|\gamma W\|)\)，故其高阶部分有同样的阶乘因子。比较即得 (5) 的下界。

现在归一化 \(\|\gamma W\|=1\)，有 \(\|p\|\le C_1^N/N!\)。对任意固定大 \(R\)，\(E\) 在任意固定紧集周围有半径 \(R\) 的有界复多圆盘延拓。只需用足够大包围球的内部 Green 表示，使复距离平方实部始终正。对 \(s_0\) 用固定球上的外部 Green 表示，则在充分远的一个实球周围也有这样的延拓。由实极化及加法公式，\(p\) 的齐次代表系数绝对值之和至多 \(C_2^N\|p\|\)，\(C_2\) 与 \(R\) 无关。故 Cauchy 估计给 \(p(T)E\) 在原紧集、\(W\) 在远球上的共同上界 \(C_R(C_1C_2/(kR))^N\)。固定足够大的 \(R\) 即可。

在 \(\Sigma\) 内侧有 \(C_+W=p(T)E\)，外侧有 \(W=p(T)E-C_+W\)。对 \(B\Subset I\) 的固定小球，映射
\[
              V\ni v\longmapsto (B_v,C_+v|_B)
\]
单射。若两项均为零，外层势由 Rellich 消失，稍大一张平行面的内层势在 \(B\) 也为零，故在所围连通域内为零，两张面的层势在中间环带相减给 \(v=0\)。全场 \(W\) 和余项 \(W_0\) 的这两项数据都有界，有限维性控制被去掉的模态。因此 \(\|W\|_{L^2(Q)}\le C\)，用外侧公式得到 \(X\) 的每个固定紧集上的一致界。

[上轮三球与领内测试](../../experiments/danus/signed-runs/round26-strong/e9b21d1f0367cb2c.md)的条件至此全部满足。对四维调和提升 \(e^{kb}W(x)\) 作有限球链传播，从远球传回任意固定紧集仍指数小，包含整个外壁。内壁距 \(t\) 的法向领内，以半径 \(t/16\) 和步长比例 \(15/16\) 迭代三球，有 \(|W|\le Ct^{-2}\exp(-cNt^\alpha)\)，\(\alpha=\log2/\log(16/15)\)。对固定内壁测试函数，选零迹、法导为测试函数的领内辅助函数，由法向 Taylor 递推使 Helmholtz 余项达到任意 \(O(t^l)\)。在 \(t<N^{-1/(2\alpha)}\) 用夹层 \(L^2\) 界，其余用指数界。Green 公式得任意负幂配对界，取所有单位输出上确界并用稠密性得到投影结论。

## 4　辐射 Gram 奇异时的两组输入

回到 \(m=2\)，并假定外层势像 \(E_0=\operatorname{span}_{\mathbb C}\{F_1,F_2\}\) 的共同微分稳定核维数为一。即令 \(E_{i+1}\) 为 \(E_i\) 中全部一阶偏导仍属于 \(E_i\) 的元素，\(\dim\bigcap_i E_i=1\)。由[第三轮校准](../../experiments/danus/signed-runs/round3-quadratic-gap/c63da9488f6a20d4.md)，其指数 \(P_z=e^{ikz\cdot x}\) 满足 \(z\cdot z=1\)（双线性平方），且有对应的内体总场 \(U=P_z+s\) 在两壁为零，\(s\) 出射。\(U,\bar U\) 张满夹层复本征空间。这里允许非实 \(z\) 以识别偏离原问题的情形，真正匹配仍须 \(z\) 实，指定方向时还须 \(z=d\)。

另设两实模态的 \(B\) 矩之 \(L^2(S^2)\) Gram 奇异。实模态的矩满足反足共轭对称，故该 Gram 为实矩阵。\(B_U=-4\pi A\) 不恒为零，故有唯一一条实核直线。改用 \(L^2(Q)\) 实正交归一基 \((u,w)\)，取 \(B_u\ne0,\ B_w=0\)。写
\[
 w=aU+\bar a\bar U,\qquad a\ne0,\qquad
 v=a\gamma P_z,\quad v_\epsilon=v+\epsilon\bar v .
\]
这里 \(a\) 为标量，\(\epsilon=(-1)^N\)。\(v,\bar v\) 线性无关，否则在整张闭壁上 \(e^{2ik\Re z\cdot x}\) 为常数，违反非零 \(\Re z\) 的投影有非退化区间。

考察原始两壁微分迹
\[
 L_N(p,q)=\gamma[p(T)u+q(T)w]=R_Np+M_N q,\qquad p,q\in\mathcal H_N .
\]
这里 \(M_N\) 表示第二列，和第 2 节的三个压力矩阵不同。记 \(n=2N+1\)，\(2n\) 个奇异值按降序排列，令
\[
 \sigma=\operatorname{arsinh}|\Im z|,\qquad
 b_N^2=\frac{2N+1}{4\pi}\,\mathsf L_N(\cosh(2\sigma)),
\]
\(\mathsf L_N\) 是在一处取值为一的 Legendre 多项式。对充分大的 \(N\)，有下列完整分组。

| 组别 | 维数 | 奇异值范围 |
|---|---:|---|
| 大值 | \(n\) | \(s_n\ge N!e^{-CN}\) |
| 中间值，\(z=d\) 实 | \(h=1\) | \(s_{n+1}/b_N=\|v_\epsilon\|+O_M(N^{-M})\) |
| 中间值，\(z\) 非实 | \(h=2\) | \(s_{n+1}/b_N,s_{n+2}/b_N\) 等于 \([v,\bar v]\) 两个奇异值加 \(O_M(N^{-M})\) |
| 其余小值 | \(n-h\) | \(C^{-N}/N!\le s_j\le C^N/N!\) |

中间值两行择一，误差对任意 \(M>0\) 成立。实方向时 \(b_N=b_N^0\)，非实时 \(b_N\asymp N^{1/4}e^{\sigma N}\)。因而 \(\lim N^{-1}\log s_{n+1}=\sigma\)，可以在用 \(b_N\) 归一化之前读出它。由[四维型校准](round-three-gap.md)，恰有两项中间值时 \(\mathfrak g\not\equiv0\)，只有一项时 \(\mathfrak g\equiv0\)。尚未排除后一情形。

### 4.1　为什么第二列只剩一个或两个中间值

由 \(C_+-C_-=\lambda\mathcal H B\)，且 \(B_w=0\) 使 \(C_+w\) 在 \(\Sigma\) 外侧为零，外侧 Green 公式给出
\[
 w=aP_z+\bar a P_{-\bar z}+\lambda\bar a\mathcal H[B_{\bar U}]
\]
在夹层的一片环带成立，继而在整个 \(Q\) 成立。得到
\[
 M_N q=q(z)v+\epsilon q(\bar z)\bar v+D'_N q,\qquad
                  \|D'_N\|\le C^N/N! .                            \tag{6}
\]
误差仍由紧源 Taylor 逼近和正交性给出。

全部方向的下界也适用于非实 \(z\)。在基 \(U,\bar U\) 中写 \(W=p(T)U+q(T)\bar U\)，其模态余项 \(W_0=W-a' U-b'\bar U\)。在内球 \(B\Subset I\) 上，\(C_+W_0,C_-W_0\) 具有相同的两个平面项，余下分别为
\(\lambda\mathcal H[(q-b')B_{\bar U}]\) 与 \(-\lambda\mathcal H[(p-a')B_U]\)。取
\(\chi(\omega)=1-(\Re z\cdot\omega)^2/|\Re z|^4\)，用 \(\chi(T)\) 同时消去两个平面项。左侧范数由 \(C\|\gamma W\|\) 控制，右侧对两个非零固定密度用[第二十五轮球谐下界，英文式 (4)](../../experiments/danus/signed-runs/round25-mixed/d5caf61756e49900.md)，
\[
 \|\mathcal H[P b_0]\|_{L^2(B)}\ge C^{-N}\|P\|_2/N! ,
\]
其中 \(P\) 次数至多 \(N\)，\(b_0=\chi B_U\) 或 \(\chi B_{\bar U}\)。该估计仅用解析密度的次水平集界、紧源 Taylor 尾和球 Bessel 乘子的下界。\(p,q\) 为恰好 \(N\ge1\) 阶，减常数不能降低其范数。固定换基即得倒阶乘下界。

### 4.2　同时控制两列，不把一个大误差乘回去

评价 \(p\mapsto p(z)\) 的 Riesz 核为
\[
 K_{N,z}(\omega)=\tfrac{n}{4\pi}\mathsf L_N(\omega\cdot\bar z),
 \qquad \|K_{N,z}\|=b_N,\qquad k_{N,z}=K_{N,z}/b_N .
\]
这由实球面加法公式多项式延拓得到。非实情形下两个单位核 \(k_{N,z},k_{N,\bar z}\) 的内积为 \(1/\mathsf L_N(\cosh(2\sigma))\)，指数趋零。事实上令 \(\eta=\cosh(2\sigma)>1,\ t_0=\sqrt{\eta^2-1}\)，
\[
 \mathsf L_N(\eta)=\pi^{-1}\int_0^\pi(\eta+t_0\cos t)^N\,dt .
\]
对小参数求几何级数后以半角正切代换积分即可得到 Legendre 生成函数。被积基数除以 \(\eta+t_0\)，全区至多 \(e^{-ct^2}\)，零点附近至少 \(1-Ct^2\)。所以 \(\mathsf L_N(\eta)\asymp e^{2\sigma N}/\sqrt N\)，归一化积分集中至 \(t=0\)。由此及积分下微分，
\[
 b_N/b_{N+1}\longrightarrow e^{-\sigma},\qquad
 \mathsf L_N'(\eta)/(N\mathsf L_N(\eta))\longrightarrow1/t_0 .
\]

简记 \(R=R_N,\ M=M_N,\ \Pi=\Pi_N\)，以 \(R^\dagger\) 表 Moore–Penrose 逆。有精确分解
\[
 [R,M]=[R,(1-\Pi)M]\begin{pmatrix}1&R^\dagger M\\0&1\end{pmatrix}.
\]
由 (5)、(6)，三角因子及其逆距恒等至多 \(C^N/N!\)。极小极大原理使两侧与第一因子对应的奇异值相对误差至多同一量级。第一因子的两列值域正交。由 (5) 对固定光滑 \(v,\bar v\) 的投影估计，
\[
 (1-\Pi)M/b_N=v k_{N,z}^*+\epsilon\bar v k_{N,\bar z}^*
                       +O_M(N^{-M}).
\]
中间值的首项随即由单位核 Gram 得到。其余小值的上界则直接将 (6) 的有限秩主项去掉，再对 \(D'_N\) 作范数不增投影。这样保留了倒阶乘误差。

## 5　原两壁迹的相邻阶耦合

取中间值对应的右奇异子空间正交投影 \(Q_N\)，令 \(Z_N=L_NQ_N/b_N\)。两列输入上都按第 2 节定义 \(J_{N,j}\)。对每个固定奇偶性 \(\epsilon=(-1)^N\)，在两壁 \(L^2\) 上有算子范数极限
\[
 \begin{split}
 Z_{N+1}J_{N,j}Z_N^*
  &\longrightarrow \tfrac12 d_j v_{-\epsilon}v_\epsilon^*,
                               && z=d\text{ 实},\\
  &\longrightarrow \tfrac12\big[(e+if)_jvv^*-(e-if)_j\bar v\bar v^*\big],
                               && z=e\cosh\sigma+if\sinh\sigma,\quad \sigma>0.
 \end{split}                                                        \tag{7}
\]
这里 \(e,f\) 为实正交单位向量，\(xy^*\) 表示 \(g\mapsto x\langle y,g\rangle\)，内积第二槽线性。三个极限算子在实方向时张成一条复直线，非实时张成复二维。非实时各极限算子的迹的虚部合成向量 \(\|v\|^2 f\)，保留了 \(\Im z\) 的朝向。任意实正交归一换基只在输入侧复合一个与 \(J_{N,j}\) 交织的酉变换，故式 (7) 的乘积不依赖所选实正交归一基。这里计算的是整个奇异子空间的算子，相邻两阶不用分别选择奇异向量的符号或复相位。

**证明。** 令 \(Q_N^0\) 投影到 \((0,k_{N,z}),(0,k_{N,\bar z})\) 的张成空间，在实方向时只取一条直线。对任一中间奇异值 \(s\) 及相应的单位右、左奇异向量 \(x=(x_1,x_2),y\)，由两条奇异方程，
\[
 \|x_1\|\le(s+\|M\|)/s_{\min}(R),\qquad
 \|\Pi y\|\le s/s_{\min}(R),\qquad s x_2=M^*y .
\]
由 (6) 最后一式右侧在点评核张成空间外的分量至多 \(\|D'_N\|\)。两投影等秩且秩至多二，故 \(\|Q_N-Q_N^0\|\le C^N/N!\)。不能把这点误差直接乘回可能极大的第一列。改用 \(\Pi y\) 的估计控制 \(\Pi L_NQ_N/b_N\)，再用
\((1-\Pi)L_NQ_N=(1-\Pi)M[0,1]Q_N\)
控制余项。于是仅在第二列上作用的主项为
\[
 Z_N=v k_{N,z}^*+\epsilon\bar v k_{N,\bar z}^*+O_M(N^{-M}) .
\]

对 \(z'=z\) 或 \(\bar z\)，计算
\(\langle k_{N+1,z},J_{N,j}k_{N,z'}\rangle\)。
齐次调和多项式 \(H\) 的乘积 \(x_jH\) 的 \(N+1\) 阶调和部分是
\(x_jH-(x\cdot x)\partial_j H/(2N+1)\)。
核的齐次代表为
\[
 K_{N,z'}(x)=\frac n{4\pi}(x\cdot x)^{N/2}
           \mathsf L_N((x\cdot\bar z')/\sqrt{x\cdot x}).
\]
它是多项式。在 \(x=z\) 处用平方根取值为一的局部支求导，令 \(t=z\cdot\bar z'\)，得所求矩阵元为
\[
 \frac{n}{4\pi b_N b_{N+1}(2N+1)}
 \left[(N+1)z_j\mathsf L_N(t)+(t z_j-\bar z'_j)\mathsf L'_N(t)\right].
\]
实方向时极限为 \(d_j/2\)。非实时交叉项 \(t=1\) 的导数系数为零，整项指数小。对角项 \(t=\eta\)，由第 4 节的积分极限，
\[
 \frac{e^{-\sigma}}2
 \left(z_j+\frac{\eta z_j-\bar z_j}{\sqrt{\eta^2-1}}\right)
       =\tfrac12(e_j+if_j).
\]
第二个对角项为其共轭，且相邻两阶的奇偶号相反。代入得到 (7)。算子秩一致有界，故迹也收敛。

第 3 至 5 节见 [Danus 事实 b0bfa109f63b7654](../../experiments/danus/signed-runs/round27-phase/b0bfa109f63b7654.md)和[独立文字核验 c7937f1783cd24c7](../../experiments/danus/signed-runs/round27-phase/verification.json)。[首轮审稿](../../experiments/danus/signed-runs/round27-phase/gateway-error/verification.json)已给出 correct，随后[网关 HTTP 500](../../experiments/danus/signed-runs/round27-phase/gateway-error/receipt.json)使该次未入图。上述事实来自重投，属于 AI 文字审查，未由 Lean 核验。

## 6　两个未单独送审的检验

### 6.1　中间右奇异向量的球面二阶矩

设 \((p,q)\) 是中间右奇异子空间任意单位向量。上节证明使它离第二列的单位点评核张成空间至多 \(C^N/N!\)。则一致地有
\[
 \int_{S^2}\omega\omega^t(|p|^2+|q|^2)\,dS
 \longrightarrow
 \begin{cases}
 (I_3+dd^t)/4,&z=d\text{ 实},\\
 (ee^t+ff^t)/2,&\sigma>0.
 \end{cases}
\]
实方向的极限满秩，复方向的极限秩二。

令 \(L_a=-i(a\times\omega)\cdot\nabla_{S^2}\)，其中 \(a\) 为实单位向量。对 \(H\in\mathcal H_N\) 沿 \(a\) 取方位阶分解，逐阶用纬向递推，得
\[
 \int (a\cdot\omega)^2|H|^2\,dS
   =\frac{(2N(N+1)-1)\|H\|_2^2-2\|L_aH\|_2^2}{(2N-1)(2N+3)} .
\]
每个方位阶 \(l\) 上，系数来自
\(((N+1)^2-l^2)/((2N+1)(2N+3))+(N^2-l^2)/((2N+1)(2N-1))\)。
实方向的核绕 \(d\) 轴对称，沿轴矩趋向 \(1/2\)，两个横向相同且和趋向 \(1/2\)。

非实方向取轴 \(a=e\times f\)。\(z\) 由 \(e\) 绕此轴转过复角 \(i\sigma\) 而得，第 \(l\) 方位阶谐波在 \(z\) 处的值为其在 \(e\) 处的值乘 \(e^{-l\sigma}\)。因此评价核在 \(|l|\le(1-\delta)N\) 上的平方质量至多
\[
 \frac{(2N+1)e^{2(1-\delta)\sigma N}}{4\pi b_N^2}\longrightarrow0
\]
对任意固定 \(0<\delta<1\) 成立。共轭核亦然，两核渐近正交，故整个单位球上 \(\|L_aH\|^2/N^2\to1\)。三个正交轴的导数能量之和为 \(N(N+1)\)，任意垂直于 \(a\) 的单位轴上的相对能量都趋零。代入上式并极化得结论。

### 6.2　另一半输出集中在哪里

这一步只用到 \(w\) 有整延拓及 \(L_N\) 的单射性。记 \(Y_N=\operatorname{ran}L_N\)，在这个两壁 \(2n\) 维子空间上把外壁能量相对于双壁能量的 Rayleigh 商按特征值降序排列为 \(\lambda_1,\dots,\lambda_{2n}\)。对充分大的 \(L\) 和 \((L+1)^2<n\)，
\[
       \lambda_{n-(L+1)^2}\ge1-Ce^{-cL},\qquad
       \lambda_{n+1}\le Ce^{-cN}.                                    \tag{8}
\]
例如可以取 \(L=\lfloor N^{1/3}\rfloor\)。因此这些特征值的等权经验测度趋于 \((\delta_0+\delta_1)/2\)。此处只用了相对能量，不是原迹算子的奇异值分布。

第二式直接用 (5) 的 \(n\) 维子空间。对第一式，在 \(\bar I\) 内部选一点 \(x_*\)，要求第二列的整场 \(H=q(T)w\) 在 \(x_*\) 处的零至 \(L\) 阶调和导数消失。这至多给 \(\sum_{j=0}^L(2j+1)=(L+1)^2\) 个复约束，且因调和分解等价于所有这些阶的普通导数消失。余下子空间的输出维数至少 \(n-(L+1)^2\)。

对这类 \(H\) 有 \(\|H\|_{L^2(O)}\le C\|\gamma_{\partial O}H\|_2\)，常数与 \(L,N\) 无关，只需 \(L\) 充分大。将 \(H\) 投影掉整个 \(O\) 的 Dirichlet 本征空间，余项的 \(L^2(O)\) 和每个固定内点导数由外壁迹控制。对被投掉的有限维空间，某个固定有限阶 \(L_0\) 的全部内点导数已单射，因为全部 Taylor 系数都零的解必为零，下降子空间最终稳定。在 \(L\ge L_0\) 时，这些导数由余项的对应导数取负给出，故投影分量也受控。

归一化输出后，\(e^{kb}H(x)\) 的四维调和展开在 \((x_*,0)\) 消失至 \(L\) 阶，从固定球缩到一半的球，球谐正交给 \(O(2^{-L})\) 的范数上界。由 \(O\) 内的固定球链和三球不等式，内壁上的整场有 \(O(e^{-cL})\) 上界。极小极大原理给 (8)。这个反向集中同样可能由场的可延拓性自动产生，不能把两个方向的集中当成两份独立的物理相位证据。
