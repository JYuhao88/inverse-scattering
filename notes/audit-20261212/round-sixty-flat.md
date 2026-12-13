# 第六十轮　高重数的局部一阶观测和低实秩分解

[研究报告](round-sixty.md) · [Danus 事实 019e877cba25472e](../../experiments/danus/signed-runs/round60-flat/019e877cba25472e.md) · [独立审查](../../experiments/danus/signed-runs/round60-flat/verification.json)

## 1　结论

设 \(F\) 为三维连通开集上 \(m\) 个独立复 Helmholtz 解组成的行，\(k>0\)。假设 \(\Im F\) 有实全空间 Helmholtz 延拓且在无穷远一致趋零。实际单壁实密度出射层满足这一条件。给定 \(0\ne X=X^*\succeq0\)，若下列观测在任意一个非空内开球上各自恒定
\[
 FXF^*,\qquad \Im((\partial_iF)XF^*),\qquad
 G_{ij}=\Re((\partial_iF)X(\partial_jF)^*),
\]
且 \({\rm rank}_{\mathbb R}(\Re X)\le5\) 或 \(G\) 奇异，则
\[
 X=\sum_{\ell=1}^{r} z_\ell z_\ell^*,\qquad
 Fz_\ell=c_\ell e^{ikd_\ell\cdot x},\qquad r={\rm rank}_{\mathbb C}X ,
\]
其中 \(c_\ell\ne0\)，实单位方向互异且在同一过原点的平面内。逆向这样的分解直接给恒定观测和奇异 \(G\)。已知 \(G\) 奇异时无需虚部的延拓或衰减。

这类观测使用同一点的值和一阶导数。只要求 \(FXF^*\) 恒定时，以下论证没有给出一般高秩分解。

## 2　为何三维正定度量被排除

取满列秩分解 \(X=CC^*\)，令 \(f=FC\)。由独立性可将正常数 \(ff^*\) 归一为一，同时按比例缩放 \(G\)。迭代作用 \((\Delta+2k^2)/2\) 得有序导张量平方和 \(|\nabla^j f|^2=k^{2j}\)。故 Taylor 级数收敛于全空间，所有恒等式实解析延拓成立。

假定 \(G>0\)。实空间 \(L=\{v C:v\in\mathbb R^{1\times m}\}\subset\mathbb C^r\) 的维数为 \({\rm rank}_{\mathbb R}\Re X\)，这是行向量的实 Gram 秩。令 \(H\) 为 \(\Im F\) 的整延拓。实线性约束 \(f-iHC\in L\) 由解析性延拓至全空间。取任意趋于无穷的平移序列，逐阶一致导数界给出局部光滑收敛子列，其极限 \(g\) 取值于 \(L\)，满足 \(|g|=1,\ g_i\cdot g_j=G_{ij}\)，其中用实欧氏内积及偏导下标。

若 \(\dim L\le5\)，将其等距嵌入五维。线性换自变量使 \(G=I\)。微分常度量并置换下标，得 \(g_{ij}\) 垂直于三条切向量，在 \(g\) 上的投影系数为 \(-\delta_{ij}\)。固定一点，余下至多一个法向 \(n\)。正交对角化该法向上的实对称矩阵后，点上
\[
 g_{ij}=0\quad(i\ne j),\qquad g_{ii}=-g+a_i n.
\]
分别将 \(g_{ii}\cdot g_j=0\) 沿 \(j\) 微分、\(g_{ij}\cdot g_j=0\) 沿 \(i\) 微分，相减得 \(g_{ii}\cdot g_{jj}=|g_{ij}|^2\)。故三对 \(i\ne j\) 都有 \(1+a_i a_j=0\)，实数中不可能。于是 \(G\) 必奇异。

## 3　从平面到精确波分解

零方向给出 \(\partial_v f=0\)，旋转后只用两变量。点积以下为复双线性，取
\[
 D=\partial_x+i\partial_y,\quad E=\partial_x-i\partial_y,\quad
 M_n=(D^n f)\cdot\bar f .
\]
\(M_0=1\)。模长恒定给出 \((\partial_j f)\cdot\bar f\) 的实部为零，流恒定给出虚部恒定，故 \(M_1\) 恒定。用 \(DEf=-k^2 f\) 和共轭场的同一方程，当 \(n\ge2\) 时
\[
 EM_n=-k^2M_{n-1}+(D^n f)\cdot E\bar f
     =D[(D^{n-1}f)\cdot E\bar f]
     =D(EM_{n-1}+k^2 M_{n-2}).
\]
归纳得 \(EM_n=0\)，而每个 \(M_n\) 有界。由平面 Liouville 定理它恒定。交换 \(D,E\) 同理。混合项以 Helmholtz 方程降阶，故 \((\partial^\alpha f)\cdot\bar f\) 全部恒定。在 \(x\) 处展开 \(f(y)\)，得 \(f(y)f(x)^*\) 仅依赖 \(y-x\)。

平移 \(f(x)\mapsto f(x+h)\) 保持所有 Gram 矩阵，在行张成空间上线性延拓为酉变换。因列独立，行张成整个 \(\mathbb C^r\)。取有限个基行可知变换连续。共同酉对角化交换族，各分量为非零常数乘平面的连续酉特征标，方程使频率长度为 \(k\)。方向重复会违背独立性。将相同酉变换作用于 \(C\)，恢复归一化，得到所述分解。

## 4　与第 41 轮的关系

在[完整拼接](round-thirty-eight-assembly.md)的连通情形中，取任一实体内开球。若 \(m\le5\)，以上十个实观测的差所对应的 Hermitian 矩阵实张成空间中，存在严格正定元当且仅当没有任何实方向匹配。确实，分离定理使严格正定元不存在等价于有非零半正定 \(X\) 消灭全部差。第 1 节使其分解出至少一个真实平面波，每项均须通过完整拼接。任何真波反向都给秩一解。有限维保证至多 \(m^2\) 个观测差足够，点位依赖于给定场。没有得到仅用其中标量观测的同一结论，也未将此处的权限制为实对称。

若 \(m>5\)，则排除伪解仍须处理 \(G>0\) 且 \({\rm rank}_{\mathbb R}\Re X\ge6\)。即使全部伪解都被排除，真实平面波秩一协方差也自动满足局部约束。[第 41 轮单壁判据](round-forty-one-cross.md)不需这一维数门槛。本篇给出一套只用球内同点观测的检验，未独立排除真实匹配。
