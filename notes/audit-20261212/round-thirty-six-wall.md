# 第三十六轮　单壁支撑点与全部二阶刚体输运

[本轮报告](round-thirty-six.md) · [原始证明](../../experiments/danus/signed-runs/round36-wall/ac6bb275674040b7.md) · [审稿 3e97893e8bc3bfdb](../../experiments/danus/signed-runs/round36-wall/verification.json) · [局部代数](../../InverseScattering/OneWallRigidity.lean)

## 1　消去第二张壁上的几何假设

固定光滑三维声软体 \(I\Subset O\)，均非空有界连通，各自的外域、壁面及夹层 \(Q\) 连通。假设同一束实单位方向 \(d\) 的 \(P=e^{ikd\cdot x}\) 在 \(k>0\) 时给出相同的全方向复散射远场。总场在各自壁上为零，修正满足 Sommerfeld 条件。记 \(U\) 为内体总场，\(m\) 为 \(Q\) 的完整 Dirichlet 重数。令
\[
 n\cdot K(x)n=(x\times n)\cdot A(x\times n)
 +2(x\times n)\cdot Cn+n\cdot Bn,\qquad H=\operatorname{div}(K\nabla).
\]
各常矩阵为实，\(A,B\) 对称，\(K\) 取上述二次型的对称代表。要求 \(H\) 保持完整特征空间，或要求 \(H^jU\) 在两壁零迹，\(1\le j\le\lfloor m/2\rfloor\)。

* 若任意一张完整壁处处有 \(K\nu\parallel\nu\)，则
\[
 K=\beta\,\mathrm{Id}+\alpha V\otimes V,\qquad V=d\times(x-c).
\]
当 \(\alpha\ne0\) 时，两实体关于同一条 \(c+\mathbb R d\) 旋转轴不变。
* 若外壁法导有一个孤立零点且相位绕数非零，则 \(K\) 是常标量。这里用[上轮的局部流函数和外壁解析性](round-thirty-five-winding.md)先取得整张外壁保法线。内壁无需解析，也无需有法导零点。这个结论允许一般 \(A,C\)。

两项都保留了**两壁零迹的轨道条件**。在 \(m=2\) 时，只要检查来自同一组实模态的第一步输运。给定实基的两列外壁法导 \(q_1,q_2\)，可用 \(q_1+iq_2\) 检查孤立涡点。在真实匹配处 \(U,\bar U\) 独立，故换成物理法导只使实二维目标做可逆线性变换，孤立性不变，绕数至多改变符号。

## 2　支撑弦排除混合块

[有限轨道定理](round-thirty-five-transport.md)给 \(HP=\lambda P\)，\(\lambda\) 实。于是 \(d\cdot Kd\) 为常数且 \(\operatorname{div}(Kd)=0\)。取 \(e_3=d\)。前者的二次项和一次项给出 \(A\) 的水平块为零及 \(Cd\parallel d\)。旋转算子 \(R_i=(e_i\times x)\cdot\nabla\) 满足 \(\sum A_{ij}R_iR_j x=Ax-\operatorname{tr}(A)x\)。虚部一次项给 \(Ad\parallel d\)，故 \(A=\alpha dd^\mathsf T\)。从 \(C\) 减去标量阵不改变 \(K\)，可设 \(Cd=0\)。

写 \(x=(X,z)\)，水平转角 \(JX=d\times X\)，
\[
 C=\begin{pmatrix}D&0\\u^\mathsf T&0\end{pmatrix},
 \qquad Kd=Bd-D^\mathsf T JX .
\]
第二式由混合项作用在 \(n\) 上等于 \((Cn)\times x+C^\mathsf T(x\times n)\) 得到。散度条件给 \(D=D^\mathsf T\)。

在保法线的同一个实体上，任选水平单位 \(n\)，取 \(n\cdot x\) 最大、最小点，水平差为 \(Y\)。由内部小球和直径，
\(0<w_0\le n\cdot Y,\ |Y|\le R\)，常数与 \(n\) 无关。两点法向为 \(\pm n\)。相减两处 \(d\cdot Kn=0\) 得 \((Dn)\cdot JY=0\)。所以
\[
       Dn\ne0\quad\Longrightarrow\quad
       \frac{|n\cdot Dn|}{|Dn|}\ge w_0/R .
\]
不定矩阵有不在核中的零方向。秩一矩阵在趋向核时上式左边趋零。二者皆不可能。

若 \(D\) 定号，在高度最大点令 \(L=D_{\rm tan}\nu\)。此处法向是 \(d\)，\(L\) 为上图形负 Hessian，半正定。切向微分 \(K\nu=(\nu\cdot K\nu)\nu\)，取水平分量得
\[
 DJ=(K_h-(d\cdot Kd)\mathrm{Id})L .
\]
左边可逆迫使 \(L>0\)。右边相似于实对称矩阵，左边迹零、行列式正，矛盾。也可将 \(D\) 在正定向水平正交基中对角化为 \(\mathrm{diag}(a,b)\)。因 \(LDJ\) 对称，有 \(aL_{11}+bL_{22}=0\)。半正定性使 \(L=0\)，同样矛盾。这个不需要预设最高点曲率非零的版本已写成 Lean 的 wall_pole_block。故 \(D=0\)。

## 3　由开片得到轴型

最高点给 \(Bd=\beta d\)，故 \(K-\beta\mathrm{Id}\) 只剩水平块
\[
 M(X)=B_h-\beta\mathrm{Id}+\alpha JX\otimes JX+JX\otimes u+u\otimes JX .
\]
取倾斜方向的支撑点，有一开片上法向的水平和垂直分量都非零。法向特征值只能是 \(\beta\)，故 \(M\) 消去非零水平法向分量。向水平面投影为开映射，\(\det M=0\) 在整平面多项式恒成立。

若 \(\alpha=0\)，二次项为 \(-\det(JX,u)^2\)，故 \(u=0\)。常对称矩阵以每个支撑法向为特征向量，只能是标量。若 \(\alpha\ne0\)，配方得 \(M=B_*+\alpha Y\otimes Y\)，其中 \(Y=JX+u/\alpha\)，\(B_*=B_h-\beta\mathrm{Id}-u\otimes u/\alpha\)。恒等式的二次项给 \(\operatorname{adj} B_*=0\)，亦即 \(B_*=0\)。取水平 \(Jc=-u/\alpha\) 得所述轴型。

离轴处只有 \(V\) 切壁和 \(V\) 平行法向两支，两者各自相对开闭。若后者非空，沿竖直向量 \(d\) 能在壁上一直走，水平位置固定而不会碰轴。有限端点仍在原分支，可以继续，违反有界性。故 \(V\) 处处切壁，旋转流保持实体。

轴向入射及外域唯一性给这一个实体的总场旋转不变。两个总场在公共外域相等。另一总场的旋转导数和 Helmholtz 方程相容，由延拓在其整个外域为零。其壁上 \(V\cdot\nu\) 乘物理法导为零。法导不可能在开片恒零，否则 Cauchy 延拓使总场零。因此另一壁也处处切于旋转流。离轴的零点随旋转成圈，轴上点的局部切面水平，法导在小同心圆上是常数，均无孤立非零绕数。这完成证明。

## 4　对稳定线的后果与局限

联用[第三十四轮第 6 节](round-thirty-four-stable.md)可再走一步。若 \(m=2,r=1\)，\(H\) 保持完整空间且有一壁保法线，则非标量 \(K\) 先迫使稳定方向为实，以上分类再迫使它是共同旋转轴，两个模态都是零方位阶。这补全了那一节保留的轴型问题。若外壁实基法导有非零绕数孤立零点，且两列都满足输运，由上轮的流函数证明取得保法线还须知道外壁解析。在稳定线情形，复指数给出的内体总场也穿过外壁，局部解析零面结论仍需按其假设调用。这里不以一般光滑数据直接推出全壁解析性。

[反向审查](round-thirty-six-attack.md)表明仅靠二重性无法取得这样的 \(K\) 或零点。[独立几何提案](../../experiments/danus/signed-runs/round36-pole/proposal.json)还去掉了散度假设，其两次网关均报错。上面第 1 至 3 节的物理版有独立完整审稿，未借用该提案的接受状态。第 4 节的联用推论未单独送审。
