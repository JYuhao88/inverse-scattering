# 第三十七轮　不同的平移检验不能各自占满模态空间

[本轮报告](round-thirty-seven.md) · [Danus 证明](../../experiments/danus/signed-runs/round37-directions/7583b82b5a275269.md) · [审稿 73e1fda23aef1263](../../experiments/danus/signed-runs/round37-directions/verification.json)

## 1　对每一列选不同方向

固定光滑有界连通三维域 \(O\)，外域连通，\(k>0\)。取 \(m\ge1\) 个光滑**实**密度，假设它们在 \(O\) 内的出射单层势复线性独立，张成 \(E\)。对非零 \(a\in\mathbb C^3\) 记
\[
  \mathcal R(a)=\{F\in E:\partial_a F\in E\},\qquad
  \partial_a=a\cdot\nabla .
\]
则有
\[
 \boxed{\quad\dim_\mathbb C\operatorname{span}
                      \bigcup_{a\ne0}\mathcal R(a)\le m-1.\quad}       \tag{1}
\]
没有假定 \(\partial_a F\) 正比于 \(F\)。每个方向只要有一个非零向量通过检验，就已提供了一个属于并集的向量。

反设能选出一组复基 \(F_j\) 各自有方向 \(a_j\ne0\) 使
\(\partial_{a_j} F_j=\sum_l C_{jl}F_l\)。常系数微分算子可交换，乘伴随矩阵得
\[
       P(\partial)F_j=0,\qquad
       P(\partial)=\det(\operatorname{diag}(\partial_{a_j})-C).
\]
\(P(ik\omega)\) 不可能在实单位球面恒零。否则对第三坐标作多项式除法，单位圆盘内的两个实根消去余项，故 \(P(ikx)\) 被 \(x\cdot x-1\) 整除。最高次项 \((ik)^m\prod_j(a_j\cdot x)\) 必被 \(x\cdot x\) 整除。三元二次型秩三，在复数上不可约，与非零线性因子分解矛盾。

换回实密度基。实算子 \(P(\partial)\bar P(\partial)\) 消去各场的虚部，系数共轭在这里并未作用于解。虚部是正弦单层势，为全空间 Herglotz 波。由延拓和球面 Fourier 唯一性，其连续密度只能支在球面乘子零集上。但两个因子各自在开稠密集非零，故密度全零。这个密度与出射单层的远场只差非零常数。由 Rellich 与外域连通性，各层势在外域消失，于是 \(E\) 内所有场的壁值均为零。

现在 \(F_j,\partial_{a_j}F_j\) 同时零迹，后者在壁上为 \((a_j\cdot\nu)\partial_\nu F_j\)。沿 \(a_j\) 实部或虚部中非零的那个方向取支撑点，就有一开片上 \(a_j\cdot\nu\ne0\)。零 Cauchy 唯一性给 \(F_j=0\)，矛盾。这一步解释了为何仅仅得到非辐射性还不够，必须回到每一列的真实微分关系。

## 2　重数二时的降秩方向

由 (1)，\(m=2\) 时所有非零 \(\mathcal R(a)\) 都是**同一条线**。把零方向添到通过检验的方向集合中，结果是一个复线性子空间，因为只须检查该线上固定的 \(F\ne0\) 是否有 \(\partial_aF\in E\)。

若两个独立方向 \(a,b\) 通过，则 \(F,\partial_aF,\partial_bF\) 有线性关系。故 \(F\) 对某个非零复平移是本征函数，另外两列由偏导可交换也在同一本征空间。[第二轮实源维数界](round-two-first-step.md)给此空间至多一维。因此 \(F\) 对这两个方向分别都是本征函数。三个独立方向通过则直接给出稳定指数。这样[上轮的六方向检验](round-thirty-six-inverse.md)可缩短为三个独立的单方向检验。三次秩亏不可能由三个不同核造成。

## 3　给定实轴时只用两次平移和一次旋转

再设 \(I\Subset O\) 满足原嵌套题设，夹层连通，完整 Dirichlet 重数二。上文取两列实基的外壁法导为密度。以 \(T\) 为内到外的出射 Dirichlet 传递。对壁向量场 \(V\) 使用[上轮的缺陷算子](round-thirty-six-inverse.md)
\[
       \Delta_V f=(V\cdot\nu_O) f-T((V\cdot\nu_I)T^* f).
\]
在完整外壁法导空间上，它的核对应满足 \(V\cdot\nabla F\in E\) 的内场，适用于刚体生成元。

对任一实单位 \(d\)，固定另外两个独立实向量 \(a,b\)，其张成面 \(S\) 不能垂直 \(d\)。例如取 \(a=d,\ b\perp d,\ |b|=1\)。在全部二重夹层上，以下检验同时通过，等价于 \(+d,-d\) **至少一个**能匹配。

1. 两个平移算子 \(\Delta_a,\Delta_b\) 各自的复秩都小于二。
2. 取第一项的公共核生成元，旋转算子 \(\Delta_{d\times x}\) 消去它。

证明如下。取共同生成元的内场 \(F\)，对每个 \(u\in S\) 都有 \(\partial_uF=\lambda_uF\)。写 \(R_d=(d\times x)\cdot\nabla\)。取 \(c\) 为 \(d\) 在 \(S\) 内的正交投影，则 \(c\ne0,\ d\times c\in S\)。由
\[
    \partial_cR_d F=R_d\partial_cF+\partial_{d\times c}F\in E
\]
可知 \(R_dF\in\mathcal R(c)\)，故也是 \(F\) 的倍数。对任何 \(u\in S\) 取交换子，得 \(\partial_{d\times u}F=0\)。当 \(d\in S\) 时取不平行的 \(u\)，得到第三个独立方向。当 \(d\notin S\) 时 \(d\times S=d^\perp\)，再用 \(c\) 即可。因此 \(F\) 是指数，旋转导数为自身倍数迫使指数向量平行于 \(d\)，由 Helmholtz 方程只能为 \(\pm ikd\)。反向由稳定指数立刻验证。

最后必须核对 \(\partial_dF=ikF\) 才是指定的正向。秩检验的每一列都是定义在整张壁上的函数，未将其声称为有限点测量。该推导没有证明真实几何必须违反哪一项，也没有把重数二换成一般重数。

## 4　任意重数时与衰减核的直接联系（书面补充）

在严格嵌套情形，取任一非零**实**方向 \(a\)。令 \(h=\dim_{\mathbb C}\ker B\)，其中 \(B=(T-\bar T)/(2i)\) 作用于内壁光滑数据。则
\[
               2\dim_{\mathbb C}\mathcal R(a)\le m+h .
\]
事实上，将 \(\mathcal R(a)\) 拉回夹层模式空间，在这里取复共轭。两子空间的交共轭封闭，取其实基。对其中每个实模式，因平移通过，\(T\) 将实内壁值 \((a\cdot\nu_I)\partial_{\nu_I}w\) 送到实外壁值，故该输入属于 \(\ker B\)。这个输入映射单射，因为沿 \(a\) 取支撑点，若输入恒零就有一张开片上零 Cauchy 数据。再由交空间维数至少是 \(2\dim \mathcal R(a)-m\) 得证。

实际上不同实方向和不同实模式产生的这些输入的**联合**张成维数也至多 \(h\)。结合[上轮差异室维数](round-thirty-six-inverse.md)，只要它们能给出 \(m-1\) 个独立输入，单波匹配即不可能。对于已知 \(m=2,r=1\) 的几何，已有 \(h=0\)，所以实模式一个都不能单独通过平移，真正通过的只能是复组合。本节未单独送审。
