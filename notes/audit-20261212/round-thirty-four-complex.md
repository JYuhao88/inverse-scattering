# 第三十四轮　任意重数下，用三条直线检验复指数的有限维轨道

[本轮总报告](round-thirty-four.md) · [实方向轨道](round-thirty-four-orbit.md) · [二维夹层的稳定线](round-thirty-four-stable.md) · [两壁分类](round-thirty-four-tensor.md)

[核验通过的命题和证明 01d2089cc7274af6](../../experiments/danus/signed-runs/round34-complex/01d2089cc7274af6.md) · [首次否决 b498054c83e4a1b4](../../experiments/danus/signed-runs/round34-complex/original/verification.json) · [修订复核 a59db148cd70d502](../../experiments/danus/signed-runs/round34-complex/verification.json) · [Lean 三线引理](../../InverseScattering/ConcentratedWall.lean)

## 1　结论

固定两个不同的三维非空有界连通光滑声软域 \(D,B\)，各自外域连通。记无界公共外域为 \(G\)，填充体为 \(K_0=\mathbb R^3\setminus G\)，取 \(\operatorname{int}K_0\setminus\bar D\) 的任一非空连通分量 \(L\)。在 \(k^2\) 处令 \(E\) 为该室完整的 \(H^1_0\) Dirichlet 特征空间。令实对称矩阵场 \(K\) 满足
\[
 n\cdot K(x)n=(x\times n)\cdot A(x\times n)
       +2(x\times n)\cdot Cn+n\cdot B_0 n
\]
其中 \(A,B_0\) 实对称，\(C\) 任意实矩阵。用 \(H=\operatorname{div}(K\nabla)\)。要求

* \(K\) 不是恒等矩阵的常数倍，在 **\(D\) 的完整壁**上 \(K\nu\parallel\nu\)；
* \(HE\subset E\)，且 \(H|_E\) 在体积内积下 Hermitian。

则对 \(z\cdot z=1\)（复双线性）及 \(k>0\)，若两体对 \(P_z=e^{ikz\cdot x}\) 有相同全观测复远场、总场零迹和 Sommerfeld 散射修正，必有 \(\Im z=0\)。这里允许先用复指数检验微分不变空间。只有实方向才是原题中的入射。

严格嵌套、有连通夹层时，若两张完整壁都保法线，第二项自动成立。此时把夹层全部模态的外壁法导经出射单层势映至外体内部。其最大微分不变子空间为零，**唯一尚可保留的情形**是两壁同轴旋转对称且 \(K\) 为标量阵加绕共同轴的旋转场张量平方的倍数。在此例外中，每一个共同特征向量都是轴向两个实平面波之一的倍数。未证明任一波实际存在，亦未排除广义特征向量。结论不需要 \(m=2,r=1\)，也不适用于只有标量场的双壁。

## 2　复指数增长锥和最高两阶

令 \(U=P_z+s\) 为 \(D\) 的总场。共用入射在差场中抵消，Rellich 引理和唯一延拓给公共场相等。和[实方向证明](round-thirty-four-orbit.md)一样，\(U|_L\in E\) 非零。记 \(H|_E\) 的特征多项式为 \(g\)，令 \(N=\deg g\)。旋转和平移微分与 Laplace 对易，在远处保持出射修正的 \(O(1/|x|)\) 阶。因此 \(g(H)U=0\) 延拓到 \(D\) 的整个外域。反设 \(z=X+iY\)，\(Y\ne0\)。在增长锥 \(x\cdot Y<0\) 内逐射线除以 \(P_z\)。于是有
\[
 T=P_z^{-1}H P_z,\qquad g(T)1=0
\]
其中后一等式由多项式在整个增长锥上逐射线趋零得到，\(T\) 表示共轭后的算子。令 \(m=x\times z\)。使多项式次数增加二的项只有乘以 \(-k^2 m\cdot A m\)。若非零，迭代最高阶不能抵消。因此它恒零。线性映射 \(x\mapsto m\) 的复像是 \(z^\perp\)。实系数二次式 \(v\cdot Av\) 同时被 \(z\cdot v\) 和 \(\bar z\cdot v\) 整除，两因子独立，所以 \(A=a(XX^{\mathsf T}+YY^{\mathsf T})\)，\(a\) 实。

记 \(l=m\cdot\bar z,\ R_z=(z\times x)\cdot\nabla\)。升一次的部分为
\[
 D_+=ika\,lR_z+\frac{ika}{2}(R_z l)-2k^2m\cdot Cz .
\]
后两项是乘法。由 \(g(T)1=0\) 的最高次项得 \(D_+^N1=0\)。

## 3　三条线消除两个整数

假设 \(a\ne0\)。取 \(z=(b,ic,0)\)，\(b=|X|,c=|Y|>0\)，\(b^2-c^2=1\)。令
\[
 u=(l-iR_z l)/2,\qquad v=(l+iR_z l)/2 .
\]
由 \(l=-2ibc x_3,\ R_zl=-2ibc(bx_2-icx_1)\) 得 \(u,v\) 独立且 \(R_z u=iu,\ R_z v=-iv\)。它们张满在 \(z\) 处消失的线性式。故作用在 \(u,v\) 的多项式上时
\[
 D_+=-ka(u+v)(u\partial_u-v\partial_v)+\alpha u+\beta v .
\]
在 \(v=0\) 和 \(u=0\) 两条线上，\(D_+^N1\) 的纯幂系数分别为
\[
 \prod_{j=0}^{N-1}(\alpha-ka j),\qquad
 \prod_{j=0}^{N-1}(\beta+ka j).
\]
故 \(\alpha=ka n,\ \beta=-ka n'\)，其中 \(n,n'\) 是非负整数。

**首次审稿找出的错误。** 至此只得
\[
 m\cdot Cz=-a(n-n')l/(4k)+ia(n+n'+1)(R_z l)/(4k).
\]
比较 \(x_3\) 系数实际给 \(C_{22}-C_{11}=a(n-n')/(2k)\)。此前误将它置零，支撑点方程就少了一项，没有严格矛盾。

**修复。** 在第三条直线 \(u+v=0\) 上，微分算子的向量场逐点为零。因此 \(D_+^N1\) 在这条线上等于 \(((\alpha-\beta)u)^N\)。于是 \(\alpha=\beta\)，由 \(ka\ne0\) 得 \(n=-n'\)，两者只能都为零。

这一步已在 Lean 中作为 **marker_orbit_three_lines** 验证。输入为齐次 Euler 等式、迭代递推和终项为零。证明直接计算 \((1,0),(0,1),(1,-1)\) 的递推。算子从 Helmholtz 场到该递推的化简仍是书面证明。

## 4　几何收尾

现在 \(m\cdot Cz=ia R_zl/(4k)\)。比较三项得 \(C_{31}=-ac/(2k)\ne0,\ C_{32}=0,\ C_{11}=C_{22}\)。在 \(D\) 的 \(x_1\) 最大和最小支撑点，保法线给
\[
 0=e_2\cdot K(x)e_1=C_{31}x_1+(B_0)_{21}.
\]
两支撑高度之差严格正，矛盾。故 \(a=0\)。

这时 \(D_+\) 是纯乘法，故 \(Cz\parallel z\) 且 \(HP_z=\lambda P_z\)。\(g(\lambda)=0\) 与 Hermitian 性给 \(\lambda\in\mathbb R\)。由完整 \(D\) 壁的保法线条件，\((H-\lambda)U\) 有零迹，又是齐次出射解，故为零。此后使用[稳定线证明第 4、5 节](round-thirty-four-stable.md)。该部分只需这两个特征方程、非零出射远场及一张完整保法线壁。球面散度排除 \(C\) 的非实特征值，支撑宽度和纬线 Fourier 系数排除剩余混合项，最终 \(K\) 只能是标量阵，与假设矛盾。

严格嵌套时非零有限维微分不变空间必有共同特征向量，Helmholtz 方程将它限制为上述指数。单层势跳跃给夹层内外拼接，故它必须为实方向。再用[实方向双壁定理](round-thirty-four-tensor.md)即得轴线结论。这个推论同时说明，为何尝试靠额外非标量二次积分证明 \(G_*>0\) 走错了方向。若稳定线还存在，它就只能落在 \(G_*=0\) 的一侧。
