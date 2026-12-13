# 第四十四轮　从双壁标量等式和单点导数上界提取实方向

[总报告](round-forty-four.md) · [第 41 轮复矩阵判据](round-forty-one-cross.md) · [第 43 轮平移惯性](round-forty-three-inertia.md) · [本轮二相迹定理](round-forty-four-coupling.md)

[事实 3c988577ab316696](../../experiments/danus/signed-runs/round44-measure/3c988577ab316696.md) · [核验 5824faa9d33dc19f](../../experiments/danus/signed-runs/round44-measure/verification.json) · [归档](../../experiments/danus/signed-runs/round44-measure/receipt.json) · [局部 Lean 核验](../../InverseScattering/WallMeasure.lean)

**问题。** 一阶矩阵即使严格成对且所有实组合同时反交换，也有[真实双壁反例](round-forty-four-balance.md)。若把配对延至任意阶，但只保留每个微分算子的一个复标量等式，还能恢复多少信息？

给定一对不同的候选体和频率，以下判据只用一个实半正定矩阵。无需指定候选相位平面或预先分解辐射核。任意非零可行矩阵都给出实际同测的实方向，不会把空间增长的复指数误判为物理入射。代价是要对全部常系数多项式微分检查标量等式和单点增长。若不可行，有一份只用有限项的正定证书。没有给出足够次数的先验上界，不能把本篇当成已解决了全体几何上的正性。

## 1　数据与检验

固定三维非空有界连通光滑域 \(D_1\ne D_2\)，各自外域 \(X_i\) 连通。对某个实单位 \(d\) 称同测，指同一个 \(k>0\)、同一 \(p_d=e^{ikd\cdot x}\) 入射、零总场迹、Sommerfeld 出射散射修正，在整个实球面有相同的复散射远场。记这样的方向集为 \(M\)。

令 \(G\) 为公共外域的无界分支，\(K=\mathbb R^3\setminus\bar G\)，\(Q_i=K\cap X_i\)。依据[完整拼接定理](round-thirty-eight-assembly.md)，排除公开共同开片与不连通的 \(K\) 后，使用完整实拼接空间 \(E\)。其中 \(W_i\) 是 \(Q_i\) 上 \(H^1_0\) Dirichlet 核元的零延拓，密度 \(q_i\) 光滑且实。在 \(K\) 内要求 \((-\Delta-k^2)W_i=-q_i\delta_{\partial D_i}\)，全空间还要求两等式之差成立。共同场 \(F_a=W_i(a)+S_i^+q_i(a)\) 在 \(K\) 内满足 Helmholtz 方程，在每一实体内都是相应单层势。映射 \(a\mapsto F_a|_K\) 复化后单射。若 \(E=0\) 已排除同测。

在 \(K\) 固定任意一个 \(x_0\)。对实 \(a\in E\)，写
\[
 \Im F_a=H_{v_a},\qquad H_\mu(x)=\int_{S^2}e^{ik\theta\cdot x}d\mu(\theta),
 \qquad v_a(\theta)=\frac{k}{16\pi^2}\int_{\partial D_i}e^{-ik\theta\cdot y}q_i(a)(y)\,dS_y.
\]
对密度记 \(H_g=H_{g\,dS}\)。此式用到了正弦单层核，两个壁面的结果相同。令 \(R(a)=\|v_a\|_2^2\)。若 \(R(a)=0\)，则层势远幅为零，由 Rellich 及连续性得 \(\gamma_1 F_a=0\)。有限维性允许取
\[
  \|\gamma_1F_a\|_{L^2(\partial D_1)}^2\le L R(a),\qquad
                C_0=4L/|\partial D_1|+16\pi .
\]
可在 \(R\) 的核的任一补空间上取上界。

在各实体内部取迹，法向沿实体外法线，外部 DtN 取出射号。定义双线性型
\[
 I_i(H,J)=\int_{\partial D_i}H(\partial_\nu J-\Lambda_i^+\gamma_iJ),
                  \qquad B=I_2-I_1 .
\]
由内域 Green 公式及出射 Wronskian 得对称性。严格嵌套时，内体取编号一，[标量迹证明](round-forty-four-coupling.md)中的 \(C(P,a;P,a)\) 正是 \(B(PF_a,PF_a)\)。横交时这里直接使用各完整实体的内场，不对穿越交线的零延拓作高阶微分。

取实矩阵 \(X\succeq0,\ X\ne0\)，写 \(X=\sum_{j=1}^s a_j a_j^{\mathsf T}\)，列实且独立。令 \(P\) 遍历复常系数微分多项式，\(\sigma_P(\theta)=P(ik\theta)\)。检验
\[
 \boxed{\quad
  \sum_j B(PF_{a_j},PF_{a_j})=0,\qquad
  \sum_j |PF_{a_j}(x_0)|^2\le C_0 \|\sigma_P\|_\infty^2 \sum_j R(a_j) .
 \quad}                                                             \tag{1}
\]
两式均为关于 \(X\) 的线性读数，与分解无关。右边使用实球面上的上确界。

**定理。** (1) 对某个 \(X\) 可行当且仅当 \(M\ne\varnothing\)。对每个可行 \(X\)，记 \(\rho_X\) 为 \(a\mapsto v_a\) 在 \(\operatorname{ran}X\) 上的实秩，则
\[
                       1\le\rho_X\le 2|M|.
\]
在指定方向的原问题中仍须核对提取出的方向，或使用第 41 轮的指定方向等式。

## 2　实平面波为什么通过

若有同测，则 \(F_x+iF_y=p_d\)。实列 \(x,y\) 独立，因为单相时一个非零平面波实投影会等于光滑密度的 Herglotz 波，其傅里叶变换不可能含有两个点质量。在 \(K\) 中
\[
       F_x-iF_y=\overline{p_d}+2iH_{v_x-i v_y}.
\]
右侧是整场。任一整 Helmholtz 波 \(J\) 有 \(B(p_d,J)=0\)。可将两零延拓之差的全空间方程与该整波配对，取在支撑邻域等于一的截断。故两个平方和等于 \(B(Pp_d,P(F_x-iF_y))=0\)。

令 \(R_0=R(x)+R(y)\)。迹不等式给 \(1\le2LR_0/|\partial D_1|\)。由 \(v_a(-\theta)=\overline{v_a(\theta)}\)，两实列密度的内积为实数，故 \(\|v_x-i v_y\|_2^2=R_0\)。分别估计两组复组合，再用平行四边形恒等式得
\[
 |PF_x(x_0)|^2+|PF_y(x_0)|^2
            \le (3/2+16\pi R_0)\|\sigma_P\|_\infty^2
            \le C_0R_0\|\sigma_P\|_\infty^2 .
\]
这个构造只把同一次照明的实虚部分开。

## 3　从任意可行矩阵恢复方向

若 \(\sum R(a_j)=0\)，(1) 迫使所有列在 \(x_0\) 处的全部导数为零。解析延拓和单射性给 \(X=0\)，矛盾。

记 \(F_j=F_{a_j}\)。对每列，\(\sigma_P\mapsto PF_j(x_0)\) 在球面多项式上是良定义且关于上确界有界的复线性泛函。用多项式一致稠密性和 Riesz 表示，吸收相位 \(e^{-ik\theta\cdot x_0}\)，得到有限复测度 \(\mu_j\)。对应的 \(H_{\mu_j}\) 与 \(F_j\) 在 \(x_0\) 有完全相同的 Taylor 系数，所以在连通 \(K\) 中恒等。无需假设这份测度为光滑函数，或每个单层势都可以整延拓。

令列测度 \(\mu=g\,dS+\mu_s\)，\(W\) 为 \(g\) 的本质值的复线性张成。对 \(\Im F_j\) 的表示用 Fourier 单射及 Lebesgue 分解，得到
\[
           2i(v_{a_j})_j=g(\theta)-\overline{g(-\theta)}
                    \qquad\text{面积几乎处处}.
\]
奇异部分在差中相消。由反足共轭，复线性依赖分成两份实依赖，所以 \(\rho_X\le2\dim_{\mathbb C}W\)。

写 \(D(\theta,\phi)=B(p_\theta,p_\phi)\)。它是实解析核。对固定 \(\theta\)，\(D(\theta,\cdot)\equiv0\) 恰好是同测。事实上用对称性把 \(p_\theta\) 放到第二槽，得到两个总场法导在 \(-\phi\) 的变换之差，乘 \(-1/(4\pi)\) 即为相应散射修正的远幅差。由有限维拼接和沿短线段的指数独立性，\(M\) 有限。

对 (1) 第一个等式作复双线性极化，得到积空间的零测度
\[
              D(\theta,\phi)\sum_j d\mu_j(\theta)d\mu_j(\phi)=0.       \tag{2}
\]
这里用到所有球面多项式乘积的稠密性和两壁算子对平面波数据的连续性。

取 \(\lambda=\sum_j|\mu_j|\)，\(h=d\mu/d\lambda\)。先以 \(\lambda\otimes\lambda\) 作 Fubini，固定 \(\lambda\) 几乎处处的 \(\theta\)，再对第二变量取面积绝对连续部分。得到
\[
           D(\theta,\phi)\,h(\theta)^{\mathsf T}g(\phi)=0
                  \qquad\text{对面积几乎处处的 }\phi .
\]
若 \(\theta\notin M\)，非平凡解析行只在零测集消失，故 \(h(\theta)^{\mathsf T}W=0\)。这一步保留了第一变量可能携带的所有原子。

于是每个 \(c\in W\) 产生的测度 \(c^{\mathsf T}\mu\) 都支撑在 \(M\)。由列独立性，映射 \(c\mapsto(c^{\mathsf T}\mu(\{d\}))_{d\in M}\) 单射，故 \(\dim W\le|M|\)。任取非零 \(c\) 就能取得至少一个同测方向。

## 4　正定证书与核的处理

把 \(X\) 归一化到 \(\operatorname{tr}X=1\)。若无同测，则这些闭约束在紧切片上交集为空，故已有有限子族交集为空。把它们的读数像与“等式为零、不等式左减右非正”的闭锥作严格分离。所得系数在不等式上非负，在等式实部及虚部上可任意取实数。按系数相加的实矩阵严格正定，因为可在每个实单位向量的秩一矩阵上测试。它与第 41 轮的 \(4m\) 阶复矩阵 \(Z\) 不同，二者在无匹配时都存在。此处未给有限阶误差下的求解算法。

**补充推论，未另行送审。** \(c^{\mathsf T}\mu\) 支于有限集，故 \(c^{\mathsf T}g=0\) 面积几乎处处。于是 \(W^{\mathsf T}W=0\)。取 Hermitian 正交单位基 \(c_\ell=(u_\ell+i v_\ell)/\sqrt2\)，由两种内积关系知全体 \(u_\ell,v_\ell\) 是实正交单位向量。将原分解列按这组向量及其正交补做实正交变换。每一对新列合成的内场是 \(M\) 中平面波的有限和，其余列的光滑辐射密度全为零。每对的另一复组合由第 2 节的公式也是整场，故每对各自满足标量等式。删掉所有余列只会减小不等式左端，保持右端不变。由此可得 \(0\ne X'\preceq X\) 仍可行且与 \(X\) 有相同辐射秩，\(\operatorname{rank}X'=2\dim W\)。若原实辐射映射单射，每个可行矩阵都必须具有偶秩。这里没有断言 \(\rho_X\) 总是偶数。

[Lean](../../InverseScattering/WallMeasure.lean)中把两种几乎处处分别作为两个过滤器，在给定截面等式、本质张成和解析行零集条件后核验支撑、原子单射与秩预算。测度表示、Fubini、PDE 拼接、极化与严格分离仍是书面论证。
