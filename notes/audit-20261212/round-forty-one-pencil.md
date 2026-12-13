# 第四十一轮　用整壁一阶残差恢复体内数据

[总报告](round-forty-one.md) · [半正定判据](round-forty-one-cross.md) · [低秩严格证书](round-forty-one-strict.md) · [两壁同时零移位](round-forty-one-zero.md)

## 1　哪些共振会造成假阳性

设 \(D\) 是三维非空光滑有界连通实体，外域连通。取任意 \(m>0\) 维复空间 \(U\)，元素为光滑至闭包的 Helmholtz 解，\(k>0\)。令 \(z\in\mathbb C^3\) 本身带频率，实际方向对应 \(z=ikd\)。在有限系数空间中写
\[
 P(z)f=\nabla f-zf=R,\qquad L(z)f=R|_{\partial D}=b.
\]
这里 \(P\) 是体内一阶矩阵，和单层势的源方程算子分开记。对完整拼接空间取 \(f=S_D^+q|_D\)，则 \(ik T_j-z_j B\) 正是 \(b_j\) 经负的出射 Dirichlet 到远幅映射所得。整球、任意非空开角窗及已验证能分离各列空间的有限读数都能固定线性地反求此处的迹坐标。没有跨几何的有界逆保证。

**结论。** 存在次数至多二的矩阵多项式 \(A_i(z)\)，使
\[
                        z_i P(z)=A_i(z)L(z).                         \tag{1}
\]
若实体没有非零 Helmholtz 解在整壁上全梯度为零，\(P\) 本身已是 \(L\) 的一次多项式矩阵左乘。因而任何非零复点处，包括真实单波特征曲面上，边界与体内检验的局部行模、全部子式理想相等。在不含原点的紧集上各奇异值两侧可比，常数依赖固定数据和所选范数。任一非零失秩点必满足 \(z\cdot z=-k^2\)，核恰为相应指数的一条线。

[证明 39f287996f8a86a7](../../experiments/danus/signed-runs/round41-pencil/39f287996f8a86a7.md) · [核验 9f03cc6d4d036e07](../../experiments/danus/signed-runs/round41-pencil/verification.json)

**证明。** 设 \(N\) 为 \(D\) 的 Dirichlet 核，\(\Pi\) 为逐分量正交投影。对任一光滑 Helmholtz 解 \(h\)，\((1-\Pi)h\) 只依赖值迹，\(\Pi\partial_i h\) 也只依赖值迹。后者因为在 \(h\in N\) 时
\(2\partial_i h=(\Delta+k^2)(x_i h)\perp N\)。
取 \(U_0=(1-\Pi)R,\ W=\Pi R,\ V_0=\Pi\operatorname{curl}R\)。\(U_0,V_0\) 都是 \(b\) 的固定线性函数。由 \(\operatorname{curl}R=z\times R\)，
\[
  \operatorname{curl}W=z\times U_0-(1-\Pi)\operatorname{curl}U_0,
               \qquad z\times W=V_0 .
\]
在 \(N^3\) 内选旋度核的线性补，第一式就以 \(b\) 的一次矩阵多项式给出该补上的分量 \(W_1\)。

旋度核中的 \(H\) 满足 \(H=\nabla h,\ h=-\operatorname{div}H/k^2\)，由旋度平方恒等式即得。于是 \(h\) 在边界常值且零法导。这里边界连通来自实体和外域的连通性及闭曲面分离定理。取边界常数为零会由 Cauchy 唯一性给 \(h=0\)，故该核至多一维。核为零时已得到一次恢复。否则固定非零生成元 \(H\)。对常向量 \(a\in\mathbb C^3\)，\(a\mapsto a\times H\) 单射。若非零 \(a\) 使其为零，则 \(H=a h_0,\ h_0\in N\)，且 \(\nabla h_0\) 平行于 \(a\)。取实方向同时垂直于 \(a\) 的实、虚部，沿该方向的每条域内线段到端点用零迹，得 \(h_0=0\)。故写 \(W-W_1=t H\) 后，可由
\((tz)\times H=V_0-z\times W_1\) 用固定左逆恢复全部 \(tz_i\)。这就给出 (1)。

记两矩阵的极大子式理想为 \(I_P,I_L\)，\(\mathfrak n=(z_1,z_2,z_3)\)。在原点 \(P(0)\) 满列秩，梯度恒零的解只能为零。局部化后 \(P\) 的行生成自由模，由 (1) 得 \(L\) 的行模包含自由模乘 \(\mathfrak n\)。模掉 \(\mathfrak n\) 后秩为 \(m\) 或 \(m-1\)，后一情形恰是 \(U\) 含上述非零全梯度零壁值解。常数换基后该情形的行模由前 \(m-1\) 个单位行及最后一个单位行乘各 \(z_i\) 生成。比较各极大理想处的局部化，得
\[
 I_L=I_P\quad\text{或}\quad I_L=\mathfrak n I_P
\]
分别对应两种情况。唯一可能多出的点是原点，且它是单点重数一。它不在原问题的特征曲面上。

## 2　实方向的恢复常数在高频一致

这项估计不要求 \(D\) 的外域连通。令 \(k\ge1,\ z\cdot z=-k^2\)，点积双线性，范数用 Hermitian 长度。对全部光滑 Helmholtz 解，均有
\[
 \boxed{\quad \|\nabla f-zf\|_{L^2(D)}
       \le C_D\,\frac{|z|}{k}\,
             \|\nabla f-zf\|_{L^2(\partial D)} . \quad}             \tag{2}
\]
实方向时 \(|z|/k=1\)，无须避开内部本征频率，也无须限制重数。取 \(e^{-ikd\cdot x} f\) 的均值并用 Poincaré 不等式，还得到其到常数的 \(H^1(D)\) 距离上界。此处未把导数迹的范数换成远场范数。

[证明 8f8970fe46bcf4dd](../../experiments/danus/signed-runs/round41-uniform/8f8970fe46bcf4dd.md) · [核验 8cb901cb17e1265a](../../experiments/danus/signed-runs/round41-uniform/verification.json) · [代数核验](../../InverseScattering/WaveMoment.lean)

令 \(M_z(x)=zx^{\mathsf T}+xz^{\mathsf T}-(z\cdot x)I\)。直接计算
\[
 \tfrac12(\Delta+k^2)(M_zR)
 =z\operatorname{div}R+\nabla(z\cdot R)-(z\cdot\nabla)R
 =-k^2 z f-(z\cdot z)\nabla f=k^2 R.                                \tag{3}
\]
取正交归一的 Dirichlet 基 \(-\Delta\phi_l=\lambda_l^2\phi_l\)，内积第一项线性。对实体外法向，Green 公式为
\[
 \begin{aligned}
 (k^2-\lambda_l^2)(R,\phi_l)
    &=\int_{\partial D} b\,\partial_\nu\bar\phi_l,\\
 2k^2(R,\phi_l)
    &=(k^2-\lambda_l^2)(M_z R,\phi_l)-
        \int_{\partial D} M_z b\,\partial_\nu\bar\phi_l.
 \end{aligned}                                                       \tag{4}
\]
恰共振时第二式给出第一式缺失的系数。固定有限维输入空间时，这就是特征曲面上一次矩阵多项式的恢复公式。

为摆脱谱间距，对 \(\lambda_l\in[n,n+1)\) 上的任一线性组合 \(v\)，有
\(\|\nabla v\|\le(n+1)\|v\|\) 和 \(\|(\Delta+n^2)v\|\le(2n+1)\|v\|\)。
取闭域内光滑向量场 \(X\)，在壁上等于外法向。将张量
\[
 2\Re(\partial_i v\,\overline{\partial_j v})
      -\delta_{ij}(|\nabla v|^2-n^2|v|^2)
\]
与 \(X\) 配对做散度积分。张量的散度为
\(2\Re((\Delta+n^2)v\,\overline{\partial_j v})\)，边界通量为 \(|\partial_\nu v|^2\)，因此
\(\|\partial_\nu v\|_{\partial D}\le C_D(n+1)\|v\|_D\)。
对偶给任意壁数据与该频带中所有法导配对的平方和开方上界。

令 \(\rho=|z|/k\ge1,\ 0<\epsilon\le1/4\)。对 \(|\lambda_l-k|\ge\epsilon\) 的系数，用 (4) 第一式逐带估计，至多五个近邻频带各付 \(C/\epsilon\)，其余按 \(C/(|n-k|-1)\) 平方求和。故远离部分至多 \(C\|b\|/\epsilon\)。对其余频率用第二式及 Bessel 不等式，得
\[
     2k^2\|\Pi_{\rm near} R\|
       \le 3k\epsilon\|M_z R\|+Ck\|M_z b\|
       \le C_D k^2 \rho(\epsilon\|R\|+\|b\|).
\]
取 \(\epsilon=c_D/\rho\)，固定 \(c_D\) 足够小就能把体积项移到左边，完成证明。固定共振频率，若 \(f\) 是非零 Dirichlet 模态，则 \(b=\nu\partial_\nu f\) 固定，而沿无界复特征点有 \(\|R\|\ge|z|\|f\|-\|\nabla f\|\)，因此不能对一般复参数删掉增长因子。

**与严格性的关系。** 该估计把体内实向残差的正下界传到单壁，避免共振处退化。但匹配时两者同时为零，尚需证明体内下界。[外域估计](round-forty-one-orbit.md)适用于纯出射场，单层势跨壁有法向跳量，不能直接把内、外残差认成相等。
