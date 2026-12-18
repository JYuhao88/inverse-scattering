# 第 638 轮　小开口球内的任意结构，单束在共振窗外排除一切比较件

[637 双壁常模](modulus-637.md) · [旧球零集](../ball-nodal-rigidity.md) · [旧夹逼](../hausdorff-near-ball.md) · [537](cavity-537.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

## 1　结论及首模读数

固定半径 \(a\)，正闭频带 \(J=[k_-,k_+]\)，要求
\[
                 k_+^2<\lambda_2^D(B_a).
\]
设原题合法体 \(I\subset B_a\) 在球面有小开口。具体令 \(S=\partial B_a,\ E=S\setminus\bar I\)，
\[
 \delta=\inf\{\|\chi\|_{H^{1/2}(S)}^2:\ \chi\text{ 实},\
                                        \chi\ge1\ \text{a.e. 于 }E\}.
\]
若 \(E\) 为空，则 \(I=B_a\) 由外域连通，已知唯一。以下取非空 \(E\)。由 \(H^{1/2}\supset\) 光滑截断及局部尺度估计，有限固定数目的半径 \(\epsilon\) 帽给 \(\delta=O(\epsilon)\)（例如用 \(L^2,H^1\) 插值）。\(|E|\le C\delta\)。不要求 \(I\) 是薄壳或包含任何固定球。

在 \(H=\{v\in H^1(B_a):v=0\text{ a.e. 于 }I\}\) 上如 [637 §4](modulus-637.md) 定义
\[
 A(v,z)=(\nabla v,\nabla z)-\langle T_0\gamma v,\gamma z\rangle,\quad
 D_k(v,z)=\langle(T_k-T_0)\gamma v,\gamma z\rangle .
\]
\(\gamma\) 是球迹，内积第一槽线性。取 \(A\) 对 \(L^2\) 的首值 \(\lambda\)，首模 \(\phi\ge0\)，\(\|\phi\|_2=1\)，记 \(m=\int_S\gamma\phi>0\)。非负性、正质量的理由与 637 相同。任一球迹在 \(S\setminus E\) 几乎处处为零，因为把 \(v\) 跨球面延拓后从实际光滑体内部的零值给零迹。也可在两面重合的密度点用局部图和一维切片验证。

**定理。** 存在仅依赖 \(a,J\) 的 \(\delta_0,C_0>0\)。当 \(\delta<\delta_0\)，若有任意不同合法比较件在某 \(k\in J,d\in S^2\) 同测，则首值简单，且必有
\[
 \boxed{\quad|\lambda-k^2-\Re D_k(\phi,\phi)|\le C_0m^2,\qquad
                    \lambda-k^2\ge c\,m^2/\delta>0 .\quad}           \tag{1}
\]
这里 \(c>0\) 同样只依赖 \(a,J\)。故所有 \(k^2\ge\lambda\) 都严格排除，特别是 637 为实现双壁常模所选的**同一薄壳、同一波数**，一换回原纯束即与任何其他合法体不同测。比较件不受直径、波数尺度、位置、拓扑、相交或解析性限制。以下证明也说明为什么 (1) 的另一侧仍需分析。

## 2　小球迹便足够

存在 \(b=b(a,J)>0\)，使任一 \(I\subset B_a\) 的真实总场若满足 \(\|\gamma u\|_{L^1(S)}<b\)，则在该实验中没有任何不同的同测件。

反设一列球迹趋零，有不同同测件。取子列 \(k_j,d_j\to k,d\)。在球外，总场为球的真实解加以 \(\gamma u_j\) 为数据的出射外延。由 [637 §6](modulus-637.md) 将球外 DtN 移到光滑 Green 核，对每个离球有正距的外域紧集，余项逐阶趋零，且在 \(r\ge 2a\) 为 \(o(1)/r\)。球解远区也有一致的 \(p_j+O(1/r)\) 界。因此球外足够远处没有零点。

记 \(G_j\) 为无界公共外域，\(K_j=\mathbb R^3\setminus\bar G_j\)。\(\partial G_j\) 在球外的点都在比较件壁上，且由公共外域连续极限是 \(u_j\) 的零点。故 \(K_j\) 有固定包围球。精确球解在开外域的零集是局部有限的纬圆及轴点，由[球零面分类](../ball-nodal-rigidity.md) 中 \((r,\mu)\) 同时全纯零集在 \(r>a\) 离散得到。每个不在零集的球外点均有一条避开这些零的紧路径到远区，沿所用紧环带只需绕开有限条圆和点。局部一致收敛使这条路径最终也避开 \(u_j=0\)，从而完全留在 \(G_j\)。控制收敛得
\[
                            |K_j\setminus B_a|\longrightarrow0.
\]
这一步不把隐藏口袋里的场设为相同。

因两体不同，\(K_j\) 中必有非空差室，即 \(K_j\) 与某侧原外域相交的一个开分支。那一侧总场在室内为 Dirichlet 模，零迹截断如 [634 §3](rough-634.md)。实虚部线性独立，否则实线性关系延拓至那一件的整个外域，在无穷远违反纯行波。对两实模正交归一后补零，得到两列 \(H^1\) 有界函数，支于固定球，梯度 Gram 为 \(k_j^2\operatorname{Id}\)。取强 \(L^2\) 及弱 \(H^1\) 极限，两极限仍正交归一且支在闭球 \(\bar B_a\) 内，故在 \(H^1_0(B_a)\)。对任意线性组合用能量下半连续，得 \(\lambda_2^D(B_a)\le k^2\)，矛盾。证明了小迹准则。


## 3　静态与辐射修正之间的严格距离

取 \(k_+^2<\Lambda<\lambda_2^D(B_a)\)。当 \(\delta\) 足够小，\(A\) 的第二值至少为 \(\Lambda\)。否则两正交模的 \(H^1\) 有界，球迹因支撑缩小在极限为零，再作 §2 的两维比较即矛盾。若首值亦至少为 \(\Lambda\)，则 \(A-k^2\) 在全空间上一致强制。记 \(K_k=T_k-T_0\)。由 [637 式 (2)–(5)](modulus-637.md)，在固定正紧带
\[
 \|K_k\gamma v\|_\infty\le C\|v\|_{H^1},\qquad
 \|\gamma v\|_1\le C\sqrt\delta\|v\|_{H^1}.
\]
故 \(D_k\) 的形式范数趋零。真实总场在球内补零满足
\[
 (A-k^2)(u,z)-D_k(u,z)
       =\langle\partial_r p-T_k\gamma p,\gamma z\rangle=:F(z).       \tag{2}
\]
完整平面波在球内解齐次方程，右边只有球面驱动。括号中的光滑函数在 \(k,d\) 上一致有界。强制情形直接给 \(\|u\|_{H^1}=O(\sqrt\delta)\)，由 §2 已排除。

故同测时 \(\lambda<\Lambda\)，首值简单，\(\|\phi\|_{H^1}\le C\)。记 \(M=\gamma\phi\ge0\)。对所有角阶 \(\ell\ge1\)，由 637 的 \(G_\ell(t)=\sum b_jt^{-2j},\ t=ka\) 得
\[
  \Re K_{k,\ell}
   =\frac1a\left(\ell+\frac{tG_\ell'(t)}{2G_\ell(t)}\right)
   =\frac{\sum_{j=0}^{\ell-1}(\ell-j)b_jt^{-2j}}{aG_\ell(t)}
   \ge \frac{c_1}{1+\ell} .
\]
只保留 \(j=\ell-1\)，用 \(b_{\ell-1}/b_\ell=1/(2\ell-1)\) 及 637 式 (4) 即得，一致性使用 \(k_->0\)。零阶实部为零。故
\[
 \Re D_k(\phi,\phi)\ge c_2\|M\|_{H^{-1/2}}^2-Cm^2
                  \ge c_2 m^2/\delta-Cm^2.                          \tag{3}
\]
末步以 §1 容量的可行 \(\chi\) 和 \(M\) 配对。无需知道 \(m\) 的下界。


球面算子无共轭对称和 \(M\ge0\) 又给
\[
 |D_k(v,\phi)|+|D_k(\phi,v)|=o(1)m\|v\|_{H^1}.
\]
这里用 637 式 (5) 的小量，证明只需迹支撑面积趋零。分解 \(u=c_*\phi+w,\ w\perp\phi\)。由补空间强制性、(2) 及小形式界，
\[
   \|w\|_{H^1}\le C\sqrt\delta+o(1)|c_*|m,\qquad
   |(\lambda-k^2-D_k(\phi,\phi))c_*|
                       \le C m+o(1)m\|w\|_{H^1}.
\]
若有同测，\(b\le\|\gamma u\|_1\le |c_*|m+C\sqrt\delta\|w\|_{H^1}\)，所以 \(|c_*|m\ge b/2\) 当 \(\delta\) 充分小。第二式除以 \(|c_*|\) 即得 (1) 第一式（甚至可保留虚部），代入 (3) 得第二式。反之若 \(k^2\ge\lambda\)，同样两式直接给 \(|c_*|m=O(\delta)\) 和 \(\|\gamma u\|_1=O(\delta)\)。

## 4　真共振窗的外场

\(T_k-T_0\) 的虚部各阶非负，零阶为 \(k\)，故 \(\Im D_k(\phi,\phi)\ge k m^2/|S|\)。由上面两式吸收小量，无论调谐程度如何，
\[
                     |c_*|m=O(1),\qquad\|w\|_{H^1}=o(1).             \tag{4}
\]
取任何假设同测且 \(\delta\to0\) 的序列。取子列 \(k,d\to k_0,d_0\)，\(M\,dS/m\rightharpoonup\mu\) 为球上概率测度，\((\lambda-k^2-\Re D_k(\phi,\phi))/m^2\to t\) 实且有限。记 \(Z_\mu\) 为球外 Poisson 延拓，\(A_\mu\) 其远幅，频率 \(k_0\)。由 637 式 (13) 与 (15) 可对测度定义，出射通量给
\[
 \frac{\Im D_k(\phi,\phi)}{m^2}\longrightarrow
      J_0=k_0\int_{S^2}|A_\mu|^2>0,\qquad
 \frac{F(\phi)}m\longrightarrow 4\pi A_\mu(-d_0).
\]
后一式由球外表示中对 \(y\) 的核取远幅，正好是 \(\partial_r p-T_{k_0}p\)。因此
\[
    c_*m\to \beta=\frac{4\pi A_\mu(-d_0)}{t-iJ_0},\qquad
    u\longrightarrow U_{B_a,k_0,d_0}+\beta Z_\mu\quad(r>a).          \tag{5}
\]
收敛在离球紧集逐阶成立，远场余量一致。不同同测件强迫 \(|\beta|\ge b/2\)。637 十二孔的 \(\mu\) 已由对称性确定，\(A_\mu\) 处处非零。故这种放宽到一般实调谐的试验并不自动收敛到球解。在该系列中首模只依赖几何，固定 \(t\) 后实方程 \(\lambda-k^2-\Re D_k(\phi,\phi)=t m^2\) 在 1 附近有解，由 \(\lambda\to1\)、\(\Re D_k=o(m)\) 一致及连续性即得。对这些解 (4) 和 (5) 不需假设同测。因此剩余窗口确实有非零的真实出射修正。未断言它有第二张壁。

以上为纸笔证明。强制与窗口尺度有独立内部推导，尚无外部评审或 Lean 全链核验。

