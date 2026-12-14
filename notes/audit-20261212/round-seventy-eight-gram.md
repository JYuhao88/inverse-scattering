# 第 78 轮　真实散射修正与四个刚体微分的联合正性

[主报告](round-seventy-eight.md) · [实对角块分离例](round-seventy-eight-fixed.md) · [纬圈与微分关系](round-seventy-eight-divisor.md) · [第 64 轮压力配平](round-sixty-four-positive.md)

## 1　单壁输入与输出

给定一个三维非空有界连通光滑声软域 \(D\)，外域连通，\(k>0\)，实单位向量 \(d\)。置 \(P=e^{ikd\cdot x}\)，\(U=P+s\)，\(U|_{\partial D}=0\)，\(s\) 满足 Sommerfeld 条件，远幅 \(A\) 按 \(e^{ikr}/r\) 的系数归一。法向 \(n\) 指向流体，\(q=\partial_n U\)。

取所有实刚体场 \(X=p+r d\times x\)，允许任意平移，包括 \(p\cdot d\ne0\)。记 \(h_X=X\cdot n,\ a_X=p\cdot d,\ X_T=X-h_Xn\)。以下量由一张壁上的 \(q\) 确定，壁面积分省略测度。
\[
\begin{split}
 N &= k\|A\|_{L^2(S^2)}^2,\qquad A(\theta)=-(4\pi)^{-1}\int_{\partial D} e^{-ik\theta\cdot x}q,\\
 M_X&=\int_{\partial D}h_X |q|^2,\\
 Q_X&=\int_{\partial D}h_X\Im(\bar q X_T\cdot\nabla_\Gamma q)-k a_X M_X,\qquad
 Q_{XY}=(Q_{X+Y}-Q_X-Q_Y)/2.
\end{split} \tag{1}
\]
负单层远幅式由总场在材料内补零得到。记 \(\mathcal T\) 为这些实刚体场中在整张壁上相切的子空间，\([X,Y]=DY\,X-DX\,Y\)。

**严格检验。** 对任意模 \(\mathcal T\) 线性无关的 \(X,Y\)，记
\[
 A_1=NQ_X-M_X^2/4,\quad B_1=NQ_Y-M_Y^2/4,\quad
 C_1=NQ_{XY}-M_XM_Y/4 .
\]
则
\[
 A_1>0,\qquad A_1B_1>C_1^2+N^2M_{[X,Y]}^2/16.                \tag{2}
\]
若两实体对同一束入射全复远场相同，则 \(\mathcal T\) 和 (1) 的全部量也相同。无须对称、谱简单、严格嵌套或辐射矩阵满秩。切向子空间至多一维，非零恰为存在平行 \(d\) 的连续旋转轴的情形。这里固定同一坐标原点，两壁不能各选不同的中心再直接比较条目。

## 2　为什么出现交换子

对外域出射解取第一变量共轭的配对
\[
 B(f,g)=(2i)^{-1}\int_{\partial D}
        (\bar f\partial_n g-g\partial_n\bar f)
      =k\int_{S^2}\overline{f^\infty} g^\infty .
\]
等式由截断外域 Green 公式和远场展开给出。引入 \(V_X=(X\cdot\nabla-ik a_X)U\)。常数项恰消去入射波的纵向导数。旋转保持半径，平移作用于最前阶径向相位，故
\[
 V_X^\infty=ik p\cdot(\theta-d) A+r\partial_\phi A .
\]
层势的远处展开允许这些微分。由 \(U=0,\ \partial_n^2U=-Hq,\ H=\operatorname{div}_\Gamma n\) 和 \(DX\) 反对称，得
\[
 V_X=h_X q,\qquad
 \partial_n V_X=X_T\cdot\nabla_\Gamma q-(Hh_X+ik a_X)q.
\]
代入有
\[
 B(s,s)=N,\quad B(s,V_X)=iM_X/2,\quad
 B(V_X,V_Y)=Q_{XY}+M_{[X,Y]}/(4i).                         \tag{3}
\]
中间一式用 \(s=-P,\ \partial_n s=q-ik(n\cdot d)P\)，将 \(-\bar P X_T\cdot\nabla_\Gamma q\) 分部积分，利用 \(\operatorname{div}_\Gamma X_T=-Hh_X\) 和 \(X_T\cdot\nabla_\Gamma\bar P=-ik(a_X-h_X n\cdot d)\bar P\)。末式的纯虚项原为
\[
 (4i)^{-1}\int_{\partial D}(h_XY_T-h_YX_T)\cdot\nabla_\Gamma |q|^2 .
\]
括号内向量的面散度等于 \(-n\cdot[X,Y]\)，第二基本形式的两项因对称相消。漏掉此项会丢失 (2) 中的第二个平方。用远幅端计算 (3) 即知条目两壁一致。

## 3　严格性要排除复系数依赖

若 \(c s+V_X\) 远幅为零，允许 \(c,p,r\) 为复。\(A\) 不恒零，否则外域出射唯一性和声软壁上非零入射矛盾。若 \(r=0\)，仿射函数 \(c+ik p\cdot(\theta-d)\) 在球面开片为零，故 \(c=p=0\)。若 \(r\ne0\)，在非空开区间的纬圈 \(t=d\cdot\theta\) 上，标量一阶方程的非零解必须周期，故
\[
 \frac{c+ik(p\cdot d)(t-1)}r\in i\mathbb Z .
\]
连续性迫使 \(p\cdot d=0\)。由 Rellich，\(c s+V_X\) 在外域为零。在高度最大点 \(n=d\)，所以 \(h_X=0\)，但 \(s=-P\ne0\)，故 \(c=0\)。于是 \(h_Xq=0\)。任何开片上 \(q\) 不可能恒零，否则跨片补零和唯一延拓矛盾。故 \(X\) 的实虚部处处切壁。非零实平移在其线性函数取最大值处不可能相切。剩下的实切向场只能生成绕平行 \(d\) 的直线的旋转，且两个独立的旋转会相减得到平移。反过来紧壁上的切向刚体流保持实体，散射唯一性给出 \(V_X=0\)。

故全 Gram 的核恰为切向空间的复化。去掉 \(s\) 上的正交投影并乘 \(N>0\)，两列的 Gram 对角元为 \(A_1,B_1\)，非对角元为 \(C_1+NM_{[X,Y]}/(4i)\)，给出 (2)。切向空间也由共同远幅确定。

## 4　与正定证书的距离

可把完整拼接给出的任意候选压力列组合代入 (1)。同一 \(d\) 与系数必须在两壁同时满足 (2)、(3) 和远幅表达式。对非共轴情形，去掉散射列后的四阶 Hermitian 矩阵必须严格正定。只要找到一个非零复方向使其二次型非正，即淘汰该候选。不能从一项压力测试失败直接宣布第 41 轮的四乘四分块矩阵已构造出来，须覆盖所有系数和方向。特别地，(2) 对真实单壁恒真，难题在于排除两壁共用同一个物理解。

[英文命题](../../experiments/danus/signed-runs/round78-gram/proposal.json)的[独立复核](../../experiments/danus/signed-runs/round78-gram/verification.json)给出 correct，[网关回执](../../experiments/danus/signed-runs/round78-gram/receipt.json)为 HTTP 500，未签收入图。[Lean](../../InverseScattering/RigidFluxGram.lean)验证投影坐标的恒等式和从正二次型推出严格行列式界。对应变量 \(u=M_X/2,\ v=M_Y/2,\ d_{\rm alg}=-M_{[X,Y]}/4\)。解析、边界公式和严格正性输入由上文纸笔证明。
