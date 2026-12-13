# 第六十五轮　把双壁相位流变成第 41 轮的严格矩阵

[整壁乘子](round-sixty-five-positive.md) · [第 41 轮原问题](round-forty-one-cross.md) · [共振时传回远场](round-forty-two-normal.md) · [本轮反模型](round-sixty-five-counter.md)

本稿给出**构造**。输入是静态的非严格半正定矩阵，严格余量来自出射向量场。我们能在两类夹层上证明输入条件，对一般壁形仍未知。符号 \(B_j,T_j\) 在这里分别指壁面相位矩与密度导数，区别于第 41 轮同名的远幅列。

## 一　从几何和真实列得到输入

取一个三维有界连通光滑实体 \(D\)，外域连通，\(k>0\)，\(\bar D\subset B_R\) 且整壁 \(\Gamma\) 上 \(s=x\cdot n\)，\(H=\operatorname{div}_\Gamma n\)，\(n\) 指向外域。\(Q\) 是 \(m\) 列光滑复密度，\(z\mapsto q=Qz\) 单射。原则上可取完整拼接在任一原壁上的列。严格嵌套时取外壁及完整夹层模态的外法导，单射性由 Cauchy 唯一性给出。

取下列厄米型，所有壁积分用面积元。令 \(V\) 为 \(n q\) 在外域逐分量的衰减调和延拓。
\[
\begin{split}
 j&=\Im(\bar q\nabla_\Gamma q),\quad J=\int_\Gamma [s j+n(x\cdot j)],\quad
 p=\int_\Gamma n |q|^2,\qquad N=\int_\Gamma s|q|^2,\\
 \mathcal D&=\int_{X_D}|\nabla V|^2-\int_\Gamma H|q|^2,\qquad
 P=kN+\mathcal D/(2k),\qquad B=J-kR p .
\end{split}
\]
对四阶分块厄米矩阵写 \(\pi(Z)=(\sum_{i=0}^3 Z_{ii},(Z_{0j}+Z_{j0})_{j=1}^3)\)，每块 \(m\) 阶。

**输入条件**为存在 \(G\succeq0\) 满足 \(\pi(G)=(P,-B)\)。特别地，只须找到 \(A\succ0\) 满足
\[
             P\succeq A+\tfrac14\sum_j B_j A^{-1} B_j .                   \tag{1}
\]
取行 \([A^{1/2},(-A^{-1/2}B_j/2)_j]\) 的 Gram，再把剩余半正定量加在第零对角块即可。标量条件 \(P[z]\ge|B[z]|\) 没有在此被当作矩阵条件。若 \(kN\) 已满足 (1)，可完全略去静态调和求解，见下节。

## 二　构造正定矩阵

[原生事实 93940b01a3f2019b](../../experiments/danus/signed-runs/round65-lift-full/93940b01a3f2019b.md) · [复核](../../experiments/danus/signed-runs/round65-lift-full/verification.json)

令 \(\Lambda\) 为按同一法向定义的出射外 DtN，
\[
 T_j=\frac{\nabla_{\Gamma,j}Q-Hn_jQ-\Lambda(n_jQ)}{ik},\qquad
 U=[Q,-T_1,-T_2,-T_3].
\]
对任意 \(z\) 解出射向量 Dirichlet 问题 \(Y|_\Gamma=nq\)。在[乘子式 (6)](round-sixty-five-positive.md) 中以 \(Y\) 代替 \(Z\)，相位取 \(\phi=R+\operatorname{dist}(x,\Gamma)\)，记通量向量为 \(\mathcal T\)。此处 \(Y\) 的三个分量分别出射，不要求存在真实入射。积分给
\[
 -\int_\Gamma\mathcal T\cdot n
 =\int_{X_D}|\nabla(e^{-ik\phi}Y)|^2
     -2k^2\int_{S^2} h_R|Y^\infty|^2
 >\int_{X_D}|\nabla V|^2\qquad(z\ne0),                                 \tag{2}
\]
其中 \(h_R(\omega)=\max_{y\in\Gamma}\omega\cdot y-R<0\)。第一项由 Dirichlet 极小性控制，第二项严格为正来自 \(Q\) 单射和外域 Rellich。选 \(R\) **严格大于**外半径，免去等号时远幅首项能否为常向量的讨论。

为算出密度修正行，把 \(g=\partial_n Y\) 暂写成 \(\nabla_\Gamma q-Hnq-ik t\)，实际值 \(t_j=T_jz\)。取 \(x_T=x-sn\)。定义 \(L_j z\) 使下式关于 \(t\) 的实线性部分为 \(2\Re\sum_j\langle L_j z,t_j\rangle\)，内积第一槽共轭线性。
\[
 \int_\Gamma\left[-s|g|^2
 -2\Re\big((\partial_{x_T}\overline{nq}+\overline{nq})\cdot g\big)
 +2kR\Im(\overline{nq}\cdot g)\right].
\]
将上式再加上不依赖 \(t\) 的 \(\int s(|\nabla_\Gamma(nq)|^2-k^2|q|^2)\) 即得内侧通量 \(-\int\mathcal T\cdot n\)。依赖 \(t\) 的二次项是 \(-k^2\int s |t|^2\)。代入形式值 \(t=dq\) 后，壁面分部积分给 \(\int H|q|^2-2k^2N+2k d\cdot B\)。比较相反的实单位向量，得到
\(L_j^*Q+Q^*L_j=2k B_j\)。这一步仅取壁上代数系数，没有令实际 \(T_jz=d_j q\)。

写
\[
 C=[k^2sQ/2,(k^2sT_j/2-L_j)_j],\quad
 E=\sum_i(U^*C+C^*U)_{ii}-2kP .
\]
行矩阵的伴随包含壁积分。交叉块中含 \(s\) 的两项抵消，且对角和为
\(k^2 Q^*sQ-k^2\sum_jT_j^*sT_j+\sum_j(T_j^*L_j+L_j^*T_j)\)。
代回通量得
\[
 E[z]=-\int_\Gamma\mathcal T\cdot n-\int_{X_D}|\nabla V|^2>0,\qquad
 \pi(U^*C+C^*U)=(E+2kP,-2kB).
\]
因而
\[
 \boxed{Z_q=(U-\tau C)^*(U-\tau C)
       +\tau\big[\operatorname{diag}_4(E)/4+2kG\big]-\tau^2 C^*C}
\]
在 \(\tau>0,\ \tau\|C\|^2<\lambda_{\min}(E)/4\) 时严格正定且
\(\pi(Z_q)=\pi(U^*U)\)。这里 \(\operatorname{diag}_4\) 表示同一块重复四次。若用 \(P_0=kN\) 取代 \(P\)，则 \(E_0=E+\mathcal D\succ0\)，因为外域散度旋度恒等式给 \(\mathcal D\ge0\)。这是直接推论。

**回到第 41 轮原矩阵。** 令 \(F=S_D^+ Q\) 取内侧，\(U_b=[F,(-\partial_j F/(ik))_j]\)，\(U_\infty\) 逐列取相同 Dirichlet 迹的外域出射远幅。整体符号不影响 Gram。在体列张成空间上 \(M=\partial_n-\Lambda\gamma\) 有界且 \(M U_b=U\)，所以
\[
 Z_b=U_b^*(1-\alpha M^*M)U_b+\alpha Z_q
\]
在 \(\alpha>0\) 充分小时严格并保持体积投影。按[第 42 轮第 2.2 节式 (1)](round-forty-two-normal.md)取四列 \(H_0\)，对全部箭形厄米测试 \(\mathcal A\) 有
\(\Re\operatorname{tr}(H_0^* U_\infty\mathcal A)=\operatorname{tr}(U_b^*U_b\mathcal A)\)。只在有限远幅列空间恢复值迹，未反演共振的内 Dirichlet 问题。取小 \(\rho>0\)，
\[
 Z_\infty=(U_\infty-\rho H_0/2)^*(U_\infty-\rho H_0/2)
                      +\rho Z_b-\rho^2 H_0^*H_0/4
\]
即有 \(\pi(Z_\infty)=\pi(U_\infty^*U_\infty)\)，且 \(Z_\infty\succ0\)。无须 \(Q\) 的辐射映射单射。完整拼接时若同测，非零物理列将使该投影与一个非零半正定箭形矩阵配对为零，矛盾。

## 三　能保证输入的两种机制

[原生事实 6cfbd052627700b5](../../experiments/danus/signed-runs/round65-margin/6cfbd052627700b5.md) · [复核](../../experiments/danus/signed-runs/round65-margin/verification.json)

按 \(x\mapsto kx\) 缩放到 \(k=1\)。取严格嵌套的非空有界连通光滑 \(I\Subset O\)，外域各自连通，\(\bar O\subset B_R\)，夹层 \(\Omega=O\setminus\bar I\) 连通。用夹层特征值一的完整复特征空间及体积 \(L^2\) 规范基，取 \(D=O\)。若空间为空由夹层归约已排除。下列任一条件足够得到
\[
          |N[w]-2|+|B[w]|\le1/4\qquad(\|w\|_{2,\Omega}=1).               \tag{3}
\]

* 有 \(a\ge1\)，两壁距离至少 \(4a\)，每个单位模态在距内体小于 \(3a\) 的夹层中的平方质量不超过 \(\delta a/R\)，其中 \(\delta>0\) 为普适小常数。
* 固定 \(0<b<t\)，\(\bar I\subset B_b,\ \bar B_t\subset O\)，且 \((1+R)\operatorname{cap}(\bar I)\) 足够小，阈值只依赖 \(b,t\)，球容量等于半径。

**第一种。** 取任意单位实 \(d\)，\(Z=(\nabla-id)w\)，使用相位为常数 \(R\) 的同一乘子 \(\mathcal T\)，加上
\(\mathcal C=\Re(\bar Z\operatorname{div}Z-(\bar Z\cdot\nabla)Z)\)。
利用 \(\operatorname{curl}Z=i d\times Z,\ \operatorname{div}Z=-i d\cdot Z\) 得
\[
 \operatorname{div}(\mathcal T+\mathcal C)=2|Z|^2,\quad
 \int_\Omega |Z|^2=2,\quad
 \int_{\partial O}(\mathcal T+\mathcal C)\cdot n=2(N-d\cdot B).
\]
中间一式用 \(x_j w\) 与 \(w\) 的 Dirichlet 配对消去 \(\int\bar w\nabla w\)，末式中曲率项精确抵消。取 \(\chi\) 在距内体 \(a\) 以内为零、\(2a\) 以外为一、其间线性。故
\[
 2(N-d\cdot B)=2\int\chi|Z|^2+\int\nabla\chi\cdot(\mathcal T+\mathcal C).
\]
记内侧 \(3a\) 邻域质量为 \(\mu\)。靠壁 Caccioppoli 给 \(\int(1-\chi)|Z|^2\le C\mu\)，过渡带对一阶导数再用内部 Caccioppoli，得该带上 \(\int(|Z|^2+|\nabla Z|^2)\le C\mu\)。通量绝对值由 \(CR(|Z|^2+|\nabla Z|^2)\) 控制，故
\(|N-d\cdot B-2|\le C R\mu/a\)。对全部实 \(d\) 取上确界即得 (3)。逐个模态的估计还说明，若真有匹配，**物理模态本身**在每个允许尺度都必须留有至少常数倍 \(a/R\) 的内侧质量。

**第二种。** 记 \(\eta=\operatorname{cap}(\bar I)\)，\(r=(b+t)/2\)。模态零延拓后 Kato 不等式给
\((\Delta+1)|w|\ge |q_I|\delta_{\partial I}\)，两壁的源同号。由 \(e^y|w(x)|\) 在四维次调和及体积归一，\(\|w\|_\infty\le C\)。以平衡势乘在 \(\bar B_b\) 附近为一、支在 \(B_r\) 内的非负截断测试。势的负拉普拉斯为正测度，在截断导数支撑上势及梯度均为 \(O(\eta)\)，势在 \(B_r\) 上的积分也是 \(O(\eta)\)。得到 \(\int_{\partial I}|q_I|\le C\eta\)。

取 \(w_0=w+S_I^+ q_I\)，内壁源抵消，在 \(B_t\) 内自由解方程。在 \(B_r\) 上两函数的 \(L^2\) 差为 \(O(\eta)\)，用到三维核局部平方可积。在 \(\partial B_r\) 附近差为 \(C^2\) 意义的 \(O(\eta)\)。比较 \(B_r\setminus\bar I\) 和实心 \(B_r\) 内两场的 \(\int|Z|^2\)，差为 \(O(\eta)\)。标量项由体积差估计，梯度项用 Green 化成标量项和球面配对，电流项用无散度将积分换成球面法流乘 \(x\) 的积分，内壁迹为零。球面通量差则为 \(O((1+R)\eta)\)。两域散度公式相减得到同阶的内壁通量界。再在整夹层积分，得 \(|N-d\cdot B-2|\le C(1+R)\eta\)，即 (3)。

**与反模型对照。** (3) 给 \(N\succeq7\,\mathrm{Id}/4\)，\(\|B_j\|\le1/4\)。取 \(A=\mathrm{Id}\) 即有 \(N\succeq A+\sum B_j A^{-1}B_j/4\)，同时处理全部复模态。固定任意检验阶数后，[反模型](round-sixty-five-counter.md)内球半径趋零、外体包含固定球且留在固定球内，满足第二种条件。故该构造虽通过共同迹、光学和指定阶数的精确检验，仍能从本节直接构造第 41 轮正定证书。小内体的物理不匹配已有别的证明。此处新增的是同一族上全模态的矩阵裕量及任意形状的内侧质量必要条件。未证明原远场矩阵的最小特征值也在退化中一致远离零。

**审查范围。** [构造初稿](../../experiments/danus/signed-runs/round65-lift/verification.json)因“完整拼接”假设未自含退回，定稿直接陈述任意单壁密度和嵌套应用。两壁交叉时应用须先取真实完整拼接，不能任取局部解拼在一起。[全空间裕量初稿](../../experiments/danus/signed-runs/round65-uniform/verification.json)误用中文稿编号，常相位代入在原生前驱的证明中编号为 (A)。两项均为纸笔论证，未由 Lean 内核验证。
