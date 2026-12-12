# 第二轮 A　双壁偶阶通量、有限阶恢复与显式严格对偶

[第二轮报告](round-two.md) · [上一轮张量](flux.md) · [奇矩独立复核](round-two-challenge.md) · [内点构造](round-two-sites.md)

## 1　从一条稳定线得到两面通量

固定 \(k>0\)，\(I,O\) 为非空有界连通光滑三维声软域，外域连通，\(\overline I\subset O\)，夹层 \(Q=O\setminus\overline I\) 连通。设 \(w_1,w_2\) 为 \(Q\) 上 \(k^2\) 处**整个**实 Dirichlet 本征空间的一组基。任一壁 \(\Gamma\) 都取各自实体的外法向 \(\nu\)，记 \(q_j=\partial_\nu w_j\)，
\[
 F_j(\omega)=-\frac1{4\pi}\int_\Gamma e^{-ik\omega\cdot x}q_j(x)dS .
\]
本页的 \(F_j\) 是远场列，内点笔记中同名的量为层势内场。用外壁 \(q_j\) 生成核为 \(e^{ik|x-y|}/(4\pi|x-y|)\) 的单层势，在 \(O\) 内的复张成为 \(E\)。其共同偏导稳定空间 \(E_\infty\) 假设一维。没有假设已发生物理匹配。

一维不变性使每个偏导都在直线上为标量。除去共同指数后梯度为零。由 Helmholtz 方程，故可取
\[
 p_z=e^{ikz\cdot x},\quad z=X+iY,\quad z\cdot z=1,\quad
 \gamma=|z|^2=1+2|Y|^2 .
\]
点积 \(z\cdot z\) 为双线性，\(|z|^2\) 才使用共轭。任一实平面波若在 \(E\) 中，必属于这条线。由[物理等价](pure-wave.md)，某个实方向匹配当且仅当 \(\gamma=1\)。复 \(z\) 在下面只作辅助入射。

取 \(w=c_1w_1+c_2w_2\) 使外壁势 \(S^+\partial_\nu w=p_z\) 于 \(O\)。在 \(Q\) 取 \(U=w\)，在外域 \(X_O\) 取 \(U=p_z+s,\ s=-S^+\partial_\nu w\)。值迹均零，单层势内减外的法向导数跳跃正好为密度，故拼成 \(X_I\) 上光滑解。记
\[
 A=\sum c_j F_j,\qquad \delta=\det[\Re c,\Im c].
\]
若 \(A\equiv0\)，由 Rellich 及值迹连续将使 \(p_z\) 在壁上消失。若 \(\delta=0\)，某个非零常数乘 \(U\) 在 \(Q\) 实值，从而在整个 \(X_I\) 实值。取与 \(X\) 点积非零且与 \(Y\) 点积非正的射线，入射项相位振荡而模不衰减，出射项衰减，矛盾。故 \(A\not\equiv0,\ \delta\ne0\)。

对 \(n\) 次实齐次多项式 \(p\) 记
\[
 M_n(p,p)=k^{-2n-1}\int_\Gamma
 [(p(\partial)w_1)\partial_\nu(p(\partial)w_2)
 -(p(\partial)w_2)\partial_\nu(p(\partial)w_1)]\,dS ,
\]
极化成对称双线性型。先微分后取迹。Green 公式分别用于模态与平面波、两个微分后模态，得到 \(F_j,M_n\) 在两张壁上分别相同。注意内壁实体外法向与夹层外法向相反。**两壁只给同一份通量数据。**

## 2　复方向下的精确补偿项

令 \(C=4\pi A(\bar z)/k\)，其中 \(A\) 由上述表面积分延拓。对包围球及 \(\xi\cdot\xi=1\)，有
\[
 \int [e^{-ik\xi\cdot x}\partial_\nu s-s\partial_\nu e^{-ik\xi\cdot x}]\,dS
 =-4\pi A(\xi).
\]
实方向由外域 Green 表示，复方向先在实球面局部坐标中用全纯唯一性，再沿二次曲面延拓。任何 \(\xi=X'+iY'\) 都可沿
\(\sqrt{1+t^2|Y'|^2}X'/|X'|+itY'\) 连到实球面。\(p(\partial)s\) 的实远场为 \((ik)^np(\omega)A(\omega)\)，同样延拓。此做法规避在无穷远把复指数当成有界振荡。

对 \(p(\partial)U\) 取虚部 Green 通量。在实体壁一侧为 \(k^{2n+1}\delta M_n(p,p)\)。在包围球上，整入射自身的通量由球内 Green 式恒零，散射自身项除以 \(k^{2n+1}\) 后极限为 \(\int p^2|A|^2\)。共轭入射与散射的双线性混合项为 \(-4\pi k^{2n}p(\bar z)^2 A(\bar z)\)，反向项为它的负共轭。故
\[
 \boxed{\quad\delta M_n(p,p)=\int_{S^2}p^2|A|^2-\Im(Cp(\bar z)^2).\quad} \tag{1}
\]
取 \(n=0,\ p=1\)，原场壁上为零，得到 \(t=\Im C=\int |A|^2>0\)。

定义 \(B_n(h)(p,q)=\int_{S^2}pq\,h\)，\(\mathcal R=\operatorname{span}_{\mathbb R}\{\Re(F_i\bar F_j)\}\)。因 \(F_j(-\omega)=\overline{F_j(\omega)}\)，该空间全为偶函数，且
\[
 h_0=\frac{|A(\omega)|^2+|A(-\omega)|^2}{2\delta}\in\mathcal R .
\]
在所有有序多重指标 \(i_1,\ldots,i_n\) 对应的单项式上排列矩阵，重复单项式保留。极化给出
\[
 R_n=B_n(h_0)-M_n=\delta^{-1}\Im(Cv_nv_n^{\mathsf T}),
 \qquad v_n=(\bar z)^{\otimes n}. \tag{2}
\]
转置没有共轭。这套冗余坐标保持秩，计算迹和 Frobenius 范数必须保持上述重复计数。

## 3　能区分方向的量和不能区分方向的量

写 \(v_n=a+ib\)。由双线性平方为一及 Hermitian 模平方为 \(\gamma^n\)，
\(a\perp b,\ |a|^2=(\gamma^n+1)/2,\ |b|^2=(\gamma^n-1)/2\)。所以
\[
 \delta R_n=t(aa^{\mathsf T}-bb^{\mathsf T})+\Re C(ab^{\mathsf T}+ba^{\mathsf T}).
\]
对 \(n\ge1\)，实方向时秩一，\(\operatorname{im}R_1=\mathbb R z\)。非实方向时在归一化 \(a,b\) 张成的平面上行列式为 \(-|C|^2(\gamma^{2n}-1)/4\)（对 \(\delta R_n\)），恰一正一负。因此
\[
 D_n=\frac{\operatorname{tr}(R_n^2)-(\operatorname{tr}R_n)^2}{2}
     =\frac{|C|^2(\gamma^{2n}-1)}{4\delta^2},
 \qquad D_1>0\ \Longrightarrow\ \gamma^2=D_2/D_1-1 .
\]
连续部分满足
\[
 \|B_n(h_0)\|_F^2=\iint h_0(\omega)h_0(\theta)(\omega\cdot\theta)^{2n}\,d\omega d\theta\to0
\]
因为两条对角集均零测。结合 \(\operatorname{tr}R_n=t/\delta\) 得 \(\lim\|M_n\|_F^{1/n}=\gamma\)。

反过来，**直接看 \(\delta M_n\) 的惯性永远区分不了这两种可能**。在齐次多项式空间上，连续矩部分正定，因为 \(A\) 在某个开片非零。减掉的矩阵只有一个正特征值，故有余维一的正子空间。一次型矩阵迹为 \(t-t=0\)，必有负方向 \(\ell\)。奇数阶把 \(\ell\) 乘上 \(\omega\cdot\omega\) 的合适幂仍为负方向。偶数阶 \(n\ge2\) 时 \((\omega\cdot\omega)^{n/2}\) 的二次值为零，但它与 \(\ell^2(\omega\cdot\omega)^{(n-2)/2}\) 的配对严格负，所以不在根空间中，稍作扰动得到负方向。因此每阶都恰一负、其余全正。冗余坐标的额外零特征值不计。

## 4　不用未知系数的有限阶分离

存在仅依赖 \(\mathcal R\) 的偶数 \(N\ge2\)，使任何非零 \(h\in\mathcal R\) 均有 \(\operatorname{rank}B_N(h)\ge5\)。固定非零 \(h\)，在其严格同号小片及对跖片中取五对不交小支撑，分别取非零连续偶函数。对应 Gram 阵定号。用球面多项式一致逼近再偶化，保留定号。乘 \(\omega\cdot\omega\) 的幂齐次化到同一个偶数阶。该性质在 \(h\) 的邻域保持，再用有限维单位球面的紧性取有限覆盖，统一齐次化得到 \(N\)。

现在只需求
\[
 h\in\mathcal R,\qquad \operatorname{rank}(B_N(h)-M_N)\le2.
\]
式 (2) 保证有解。两解相减的矩阵秩至多四，故 \(h\) 唯一，正是 \(h_0\)。恢复 \(R_1\) 后，异号即严格对偶，秩一即某实方向物理匹配。无向轴仍需由稳定线或[奇矩](round-two-challenge.md)定向。\(N\) 没有给出统一数值上界，且这里使用了稳定线的存在，不能把任意外测数据的低秩拟合当作认证。

## 5　显式 Hermitian 对偶

在 \(W=E+\sum_j\partial_j E\) 选内积，对第二个变量线性。取稳定线单位向量 \(u\)，补成 \(E\) 的标准正交基 \(u,v\)。写 \(\partial_j u=\lambda_j u,\ \lambda_j=ik z_j\)。某个 \(\partial_l v\) 在 \(E^\perp\) 的投影 \(r\ne0\)，否则 \(E\) 整体不变。设
\[
 \rho=\|r\|^2,\quad A_j=(\Re\lambda_j)uu^*,\quad
 m'=\sum_j\langle A_j u,\partial_j v\rangle,\quad b=-(m'/\rho)u+v/\rho,
 \qquad Y_j=A_j+\mathbf1_{j=l}(rb^*+br^*).
\]
这里 \(ab^*h=a\langle b,h\rangle\)。校正使两项交叉配对之和分别为 \(m'-m'=0\) 和零，\(v\) 的配对为一。对 \(f=xu+yv\) 得
\[
 2\Re\sum_j\langle Y_j f,\partial_j f\rangle
 =k^2(\gamma-1)|x|^2+2|y|^2 . \tag{3}
\]
若 \(\gamma=1\)，任何 Hermitian 选择都会在 \(u\) 上给零。故物理耗散 \(t>0\) 尚不足以给出严格性，需要迫使 \(Y=\Im z\ne0\)。

第 1–5 节见 [Danus 事实 120ee383b81f6623](../../experiments/danus/signed-runs/round2-even-moments/120ee383b81f6623.md) 与[独立审稿回执](../../experiments/danus/signed-runs/round2-even-moments/receipt.json)。[TwoModeStrictDual](../../InverseScattering/TwoModeStrictDual.lean) 验证抽象正对偶构造与稳定线判据。[TwoModeFluxSign](../../InverseScattering/TwoModeFluxSign.lean) 接收二次曲面约束及非零虚部，验证异号与严格对偶的等价性。连接到式 (2) 需取 Lean 参数 \(c_{\rm Lean}=-\bar C/\delta\)，因为 \(\Im(-\bar C z_i z_j)=\Im(C\bar z_i\bar z_j)\)。在有限维 \(W\) 上可任意线性延拓 \(\partial_j|_E\) 作自同态类型的输入，递减链只读取它在 \(E\) 上的值。Lean 未证明实际 Green 通量、层势等价或恢复所需的秩下界。

## 6　书面补充　固定矩空间的距离界

未另送审。令 \(\mathcal Z_j\) 为实对称秩至多 \(j\) 的矩阵，距离用 Frobenius 范数。记
\[
 \eta=\inf_{0\ne h\in\mathcal R}
 \frac{\operatorname{dist}(B_N(h),\mathcal Z_3)}{\|B_N(h)\|_F}>0,\qquad
 \epsilon=\inf_{h\in\mathcal R,Z\in\mathcal Z_1}\|B_N(h)-M_N-Z\|_F .
\]
第一项正由单位像球紧性与秩下界。因 \(Z-R_N\) 秩至多三，任何残差 \(e=B_N(h)-M_N-Z\) 满足 \(\|B_N(h-h_0)\|_F\le\|e\|_F/\eta\)。三角不等式及取 \(h=h_0\) 得
\[
 \frac{\sigma_2(R_N)}{1+\eta^{-1}}\le\epsilon\le\sigma_2(R_N).
\]
当且仅当非实谱方向时，该固定双壁的最佳秩一拟合具有正间隔。固定 \(\mathcal R,N\) 时 \(\epsilon\) 对 \(M_N\) 是 1-Lipschitz 的距离函数。没有控制 \(\eta\) 对几何变化的退化，也没有断言对实际测量噪声稳定。
