# 第二轮 A　一次真实微分即可判定三维以下的稳定空间

[第二轮报告](round-two.md) · [严格对偶的一般形式](differential-core.md) · [逐室约束](round-two-crossing.md)

这里的维数 \(m\) 是单层势像的复维数，物理空间始终为三维。\(k>0\)。设 \(K\subset\mathbb R^3\) 非空、有界、连通、Lipschitz，外域连通。取 \(m\ge1\) 个实 \(L^2\) 面密度，出射单层势的内场 \(F_j\) 复线性无关，写 \(E=\operatorname{span}_{\mathbb C}\{F_j\}\)。使用层势跨壁局部 \(H^1\) 性质。严格嵌套时取外实体 \(K=O\)，实密度取夹层在 \(k^2\) 的全部实 Dirichlet 模态的一组基的外壁法向迹，满足这些前提。

## 1　单个复方向已有维数代价

对任意 \(a\in\mathbb C^3\setminus\{0\}\) 和 \(\lambda\in\mathbb C\) 定义
\[
 V(a,\lambda)=\{g\in E:(a\cdot\partial-\lambda)g=0\}.
\]
则
\[
 \boxed{\quad 2\dim_{\mathbb C}V(a,\lambda)\le m .\quad} \tag{1}
\]
这里完全不要求 \(V\) 对三个偏导不变。

**证明。** 在实源基下记系数共轭为 \(J\)。若 \(g=Jg\) 在 \(V\) 中，则 \(g\) 有实密度 \(q\)。其虚部 \(H\) 由正弦核延拓成 Herglotz 整场，
\[
 H(x)=\frac{k}{16\pi^2}\int_{S^2}e^{ik\omega\cdot x}b(\omega)d\omega,\qquad
 b(\omega)=\int_{\partial K}e^{-ik\omega\cdot y}q(y)dS_y .
\]
公式由球面指数沿极角积分得到。实常系数算子
\(L=(a\cdot\partial-\lambda)(\bar a\cdot\partial-\bar\lambda)\)
消去 \(g\)，故在 \(K\) 消去 \(H\)，再由解析性在全空间消去 \(H\)。紧支测度的 Fourier 唯一性给出
\[
 (ik a\cdot\omega-\lambda)(ik\bar a\cdot\omega-\bar\lambda)b(\omega)=0 .
\]
也可在原点微分得到全部矩，再用球面多项式稠密性。两项仿射因子都不可能在球面的开片上恒零，故连续的 \(b\) 恒零。

同一个 \(b/(4\pi)\) 正是层势远场。由 Rellich 及外域连通，层势在外部为零，故 \(g\) 零迹，属于 \(H^1_0(K)\)。向外补零后仍满足原一阶方程，Fourier 支撑只能落在 \(ia\cdot\xi=\lambda\) 的零测仿射集。由 Plancherel 得 \(g=0\)。

若 \(V\cap JV\ne0\)，交空间在 \(J\) 下不变，用 \(u+Ju\) 和 \((u-Ju)/i\) 即得非零 \(J\) 不动向量，违反上段结论。故交空间为零，计维得 (1)。全程未假定 \(J\) 与微分交换。

## 2　第一次筛选

令 \(E_0=E,\ E_{s+1}=\{f\in E_s:\partial_j f\in E_s,\ j=1,2,3\}\)。若 \(0\ne f\in E_1\)，记
\[
 b_f=\dim_{\mathbb C}\operatorname{span}\{f,\partial_1f,\partial_2f,\partial_3f\}.
\]
当 \(b_f\le3\) 时，这四项有非平凡常系数线性关系，且导数项不全零。故存在 \(a\ne0,\lambda\) 使 \(a\cdot\partial f=\lambda f\)。真实内场的混合偏导可交换，使这四项均属于 \(V(a,\lambda)\)。于是
\[
 b_f\le3\quad\Longrightarrow\quad 2 b_f\le m . \tag{2}
\]
特别地，若 \(m\le3\)，每个这样的 \(f\) 都有 \(b_f=1\)，即为共同特征向量。两独立向量的和也必须是共同特征向量，迫使二者具有同一特征元组，除去同一指数后都是常数，矛盾。故
\[
 m\le3\quad\Longrightarrow\quad E_1=E_\infty,\qquad \dim E_1\le1 .
\]
这一结论排除了先有非特征向量通过第一次微分，然后在后续才被筛掉的可能。对 \(m\ge4\) 不能默认 \(b_f\le3\)。

## 3　直接构造严格对偶

给 \(W=E+\sum_j\partial_j E\) 选 Hermitian 内积。令 \(\Pi\) 是到 \(E\) 的正交投影，
\[
 H_j=(1-\Pi)\partial_j|_E,\quad G=\sum_j H_j^*H_j,\qquad
 L_j=H_j\Pi+(H_j\Pi)^* .
\]
于是 \(\ker G=E_1\)。真实微分先于投影，使用的量正是投影丢掉的分量。若 \(G\) 可逆，取 \(Y_j=L_j\)，对偶型为 \(2\langle f,Gf\rangle>0\)（\(f\ne0\)）。

若 \(m\le3\) 且 \(G\) 奇异，取单位核向量 \(u\)，则 \(\partial_j u=\lambda_j u\)。令 \(\alpha_j=\Re\lambda_j,\ A=\sum\alpha_j^2\)。若 \(A=0\)，每个 Hermitian 对偶在 \(u\) 上都为零。Helmholtz 方程给 \(\sum\lambda_j^2=-k^2\)，因此 \(u\) 恰为常数乘实方向单平面波。反之，实方向平面波一定在该核中。

若 \(A>0\)，先取 \(Y_j=\alpha_j I\)，记其对偶型的自伴矩阵为 \(B\)，\(M=\|B\|\)。在 \(f=xu+y,\ y\perp u\) 上用 \(2M|x|\|y\|\le A|x|^2+M^2\|y\|^2/A\)，下界为
\[
 A|x|^2-(M+M^2/A)\|y\|^2 .
\]
若 \(E=\mathbb C u\)，已经严格正。否则取 \(G|_{u^\perp\cap E}\) 最小特征值 \(\delta>0\)，置 \(Y_j=\alpha_j I+tL_j\)，选 \(2t\delta>M+M^2/A\) 即得严格正性。二维时还有[精确对角形式](round-two-moments.md)。

第 1–3 节的独立 AI 审稿见 [Danus 事实 b3f9ff0a980c2cdb](../../experiments/danus/signed-runs/round2-first-step/b3f9ff0a980c2cdb.md) 与[回执 016963dd959ec8e3](../../experiments/danus/signed-runs/round2-first-step/receipt.json)。以下替代证明与逐室加强未单独送审。

## 4　证明边界与逐室补充

[TwoModeFirstStep.lean](../../InverseScattering/TwoModeFirstStep.lean) 只需二维时 \(\lambda=0\) 的排除前提。三个导数在二维空间内必线性相关，Lean 验证存在一个非零复方向在该向量上消去，并用混合偏导交换和“非零方向不能消去整个 \(E\)”推出第一次筛选即稳定。后一个物理前提由第 1 节给出，未包含在 Lean 内核中。对 \(\lambda=0\) 还可令 \(a=A+iB\)，注意 \(H(x+sA+tB)\) 关于 \((s,t)\) 是有界整调和函数，必为常数，沿任一非零方向的衰减给出零。

**逐室加强，书面推导。** 在[逐室几何](round-two-crossing.md)的记号下，取任意室 \(L_0\)，其提取映射记作 \(R_{L_0}\)。可以把式 (1) 的右端替换为 \(m_{L_0}\)，不预设 \(V\) 中的内场能整延拓。证明如下。

若 \(R_{L_0}F=\overline{R_{L_0}H}\)，其中 \(F,H\in V(a,\lambda)\)，取该室邻接公共外域的一个光滑开面片（存在性见逐室笔记第 4.2 节）。两密度在那里满足 \(q_F=\bar q_H\)。故
\[
 B=S^+q_F-\overline{S^+q_H}
   =S^+(q_F-\bar q_H)+(S^+-S^-)\bar q_H
\]
可经该开片从 \(K\) 延拓至外域 \(G_{\rm ext}\)。这里 \(S^-\) 用入射核，第二项由正弦核给出整解。在 \(K\) 上 \(LB=0\)，因而在 \(G_{\rm ext}\) 也成立。于是该外域中 \(LS^+q_F\) 与 \(L\overline{S^+q_H}\) 相同，前者出射后者入射，只能为零。远场乘子在开稠密集非零，故原层势的远场也均零。由第 1 节末尾的零延拓论证，\(F=H=0\)。故 \(R_{L_0}|_V\) 单射且其像与共轭像只交于零，得到 \(2\dim V\le m_{L_0}\)。若只知某室维数至多三、总维数可达四，仍需单独处理 \(b_f=4\) 的情形。
