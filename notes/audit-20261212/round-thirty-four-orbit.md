# 第三十四轮　差异室中二阶微分算子的有限维轨道

[同轮的双壁几何判据](round-thirty-four-tensor.md) · [纯原子与旋转平方](round-thirty-three-atom.md) · [单壁有限方位谱](round-four-cylindrical.md)

[英文稿](../../experiments/danus/signed-runs/round34-orbit/proposal.json) · [事实 fc4bd0ac0c49e444](../../experiments/danus/signed-runs/round34-orbit/fc4bd0ac0c49e444.md) · [独立 AI 核验 9611cd78ce562334](../../experiments/danus/signed-runs/round34-orbit/verification.json) · [原始回执](../../experiments/danus/signed-runs/round34-orbit/receipt.json)。本稿为纸笔证明，未作 Lean 内核验证。

## 1　任意差异室中的排除

固定三维两个不同的非空有界连通 \(C^\infty\) 声软体，各自外域连通。匹配指同一实平面波 \(P=e^{ikd\cdot x}\)，\(k>0,\ d\in S^2\)，总场满足零 Dirichlet 条件，散射修正满足 Sommerfeld 出射条件，按 \(e^{ikr}/r\) 记的完整复远场相同。记 \(G\) 为公共外域的无界分量。取任一实体 \(D\)，令 \(L\) 为
\[
             \operatorname{int}(\mathbb R^3\setminus G)
                         \setminus\bar D
\]
任一非空连通分量。令 \(E\) 为 \(L\) 上 \(k^2\) 处的完整复 Dirichlet 特征空间，边界条件按 \(H^1_0(L)\) 理解。这里不预设嵌套、交线正则或重数。

取原点及定向实正交基，记 \(R_i=(e_i\times x)\cdot\nabla,\ T_i=\partial_i\)。对实对称矩阵 \(A,B\) 和任意实矩阵 \(C\)，定义二阶算子
\[
 H=\sum_{ij} A_{ij} R_i R_j
      +\sum_{ij} C_{ij}(R_i T_j+T_jR_i)
      +\sum_{ij}B_{ij} T_i T_j.                                     \tag{1}
\]
假定 \(HE\subset E\)。对不规则室，只要求在室内微分后的函数属于 \(E\)。

**结论。** 若匹配成立，则
\[
           A=\alpha d d^{\mathsf T},\qquad Cd\parallel d,
 \qquad HP=\lambda P,\quad
 \lambda=-k^2 d\cdot Bd+ik\sum_{ij} C_{ij}(e_j\times d)_i .           \tag{2}
\]
且 \(\lambda\) 是 \(H|_E\) 的特征值。若 \(H|_E\) 是体积 \(L^2\) 下的 Hermitian 算子，则 \(\lambda\) 为实数，\(C\) 的双线性型限制到 \(d^\perp\) 后对称。若 \(\dim E=2\)，或者 \(L\) 是严格嵌套的整个光滑夹层且 \(D\) 是内体，物理总场 \(U\) 本身还满足 \(HU=\lambda U\) 于 \(D\) 的整个外域。

**无混合项时更强。** 若 \(C=0\)，任意重数下 \(B\) 必为标量矩阵。若同时 \(A\ne0\)，两体都必须绕过原点、方向为 \(d\) 的直线旋转不变。因而即使只在一间差异室中验证了 \(HE\subset E\)，也可用另一实体的非对称性排除匹配。

**完整二重时。** 若 \(H|_E\) 为 Hermitian，则还必须为标量矩阵。因为此时 \(U,\bar U\) 张满 \(E\)，实算子 \(H\) 在两者上有相同的实特征值。这一附带推论只使用上面的结论。检验时不必提前找出实际平面波方向。

## 2　为什么入射的多项式次数不能增长

两物理总场在 \(G\) 上相同。取 \(D\) 的物理总场 \(U=P+s\)。在 \(\partial L\) 上，自己的壁给零迹；若某点不在自己的壁上，则它在 \(D\) 的外域且位于 \(\partial G\)，必在另一壁上。否则有完整的公共外域小球与 \(G\) 相交，该点应在 \(G\) 内。由公共场的连续性，这处也给出零值。将 \(U\) 经过自己的壁补零后在有界集上局部 Lipschitz，因而在 \(L\) 内由 \(C\operatorname{dist}(x,\partial L)\) 控制。在厚度 \(\epsilon\) 的内边界带截断再磨光，梯度误差由带的体积趋零控制。故 \(U|_L\in E\)，且由唯一延拓和无穷远入射可知它不为零。

\(L\) 有界，零延拓与紧嵌入使 \(E\) 有限维。设 \(g\) 是 \(H|_E\) 的特征多项式，则 \(g(H)U=0\) 于 \(L\)。所有生成元都与 Laplace 算子交换，故等式延拓到 \(D\) 的整个连通外域。出射修正经这些导数后在无穷远仍是 \(O(1/r)\)，因为旋转在远处只作用于角变量。于是 \(g(H)P=0\)，一个多项式乘以模为一的平面波若处处趋零，该多项式只能为零。

置 \(m=x\times d\)，则
\[
 P^{-1}R_iP=R_i+ikm_i,\qquad P^{-1}T_iP=T_i+ikd_i .
\]
若多项式 \(f\ne0\) 的最高齐次项为 \(f_n\)，则 \(P^{-1}H(Pf)\) 的 \(n+2\) 次项为 \(-k^2(m\cdot Am)f_n\)。若 \(m\cdot Am\not\equiv0\)，从 \(f=1\) 迭代，次数每次提高二，违反有限多项式关系。因此 \(A\) 在 \(d^\perp\) 上限制为零，可写成 \(A=db^{\mathsf T}+bd^{\mathsf T}\)，\(b\) 实。

写 \(R_d=\sum d_i R_i,\ l=b\cdot m\)。此时唯一可能的 \(n+1\) 次项为
\[
           ik\big(2l R_d f_n+(R_d l)f_n\big)
                  -2k^2(m\cdot C d) f_n .                            \tag{3}
\]
若 \(l\not\equiv0\)，(3) 不可能消失。否则除以 \(ik\) 后乘 \(\bar f_n\)，在实空间取实部，得到
\[
                             R_d(l |f_n|^2)=0.
\]
每个正半径的旋转圆上 \(l\) 有零点但不恒为零，只能有 \(f_n\) 全圆消失，矛盾。因此 \(l=0\)，即 \(b\parallel d\)。再比较 (3) 的末项就得到 \(Cd\parallel d\)。直接作用在 \(P\) 上即得 (2)，由 \(g(H)P=0\) 有 \(g(\lambda)=0\)。

在整个光滑夹层情形，\(HU-\lambda U\) 是内体外域的出射解，在完整内壁上为零，故恒零。若仅有一间任意差异室，不能假定已知内壁全零。此时当 \(\dim E=2\)，\(U,\bar U\) 经过延拓后的无穷远相反振荡说明两者独立，故能张满 \(E\)。\(HU-\lambda U\) 在室内是二者的组合，因而在整个外域相同。由衰减只能是零。

## 3　高重数下如何处理纯旋转与平移二次项

设 \(C=0\)，记出射幅度为 \(a(\omega)\)。由 \(g(H)P=g(H)U=0\)，对散射修正取远场得到
\[
        g(\alpha R_{d,\omega}^2-k^2\omega\cdot B\omega)\,a=0.         \tag{4}
\]
若 \(\alpha=0\)，在 \(a\ne0\) 的稠密开集上，实连续函数 \(-k^2\omega\cdot B\omega\) 只取 \(g\) 的有限个根。由连通性它恒常，故 \(B\) 为标量。

若 \(\alpha\ne0\)，将方向 \(d\) 作为北极，沿实纬线令
\[
 J=-\partial_\varphi^2+V,\qquad
 V=\frac{k^2}{\alpha}(\omega\cdot B\omega-d\cdot Bd).
\]
每条纬线上，\(a\) 被 \(J\) 的同一固定非零多项式消去。此时**尚未知道 \(Ja=0\)**。但北极 \(V=0\)，且光学恒等式 \(4\pi\Im a(d)=k\|a\|_2^2>0\) 保证北极有非零幅度。向北极趋近时，正归一化周期基态趋于常数，由 Rayleigh 商与圆周 Poincaré 不等式可见。因此在足够近的实纬线上，\(a\) 对基态的投影非零。由 (4) 基态特征值必须属于同一有限根集，且连续趋向零，故在整个小区间等于零。

为说明这个局部结论如何足够，令 \(r=\sin\theta,\ s=\cos\theta\)。周期方程 \(f''=Vf\) 的传递矩阵关于 \(\theta\) 整解析，周期行列式在一段实区间上消失，便在所有复纬线上消失。实纬线上由于基态单重和连续，零不能离开基态。这正是[实球面符号分类](../../experiments/danus/signed-runs/round33-atom/7ecc6418a0ff78c4.md)中使用的两个输入。这里概述偶二次势的关键验算。

转动水平方位后
\[
 V=r^2(a_0+c\cos2\varphi+e\sin2\varphi)+brs\cos\varphi,\qquad b\ge0.
\]
北极附近解 \(f=1+\sum_{j\ge1}r^j f_j\)，各修正均值零，投影至均值零空间并逆转二阶导数即得解析展开。逐阶得
\[
 f_1=-b\cos\varphi,\qquad a_0=b^2/2,\qquad
 f_2=((a_0-c)\cos2\varphi-e\sin2\varphi)/4.
\]
若 \(b=0\)，常数试探达到零基态能量，故 \(V=0\)。若 \(b>0\) 且 \(c\ne a_0\)，取 \(s\to+\infty,\ r=i\sqrt{s^2-1}\) 或 \(s=it,\ r=\sqrt{1+t^2},\ t\to+\infty\)。在两条路径中总有一条使 \(V/|s|^2\) 的极限 \(G_0=\pm(a_0+c\cos2\varphi+e\sin2\varphi)+ib\cos\varphi\) 避开非正实轴。乘 \(e^{-i\arg G_0/2}\bar f\) 后分部积分取实部，主项控制 \(\|f'\|_2^2+|s|^2\|f\|_2^2\)，乘子的一阶导数误差可被吸收。这样复纬线上不能有非零周期解，矛盾。故 \(c=a_0\)。

令 \(L_1=b\cos\varphi,\ D_0=a_0+c\cos2\varphi+e\sin2\varphi,\ L_3=-L_1/2\)。三阶方程 \(f_3''=L_1f_2-D_0L_1+L_3\) 代入四阶平均得
\[
         \langle-(f'_2)^2+D_0L_1^2-2L_1L_3\rangle=0,\qquad
                       e^2=12a_0^2+8a_0 .
\]
赤道取试探 \(1-t(c\cos2\varphi+e\sin2\varphi)/\sqrt{c^2+e^2}\)，平均二次型为 \(a_0-\sqrt{c^2+e^2}\,t+(2+a_0/2)t^2\)，可为负，违反基态为零。由此排除 \(b>0\)，得到 \(B\) 标量。

现在 (4) 是固定常系数的角向方程，只容许有限多个方位 Fourier 阶。由[有限方位谱刚性 63bb1c478263b96b](../../experiments/danus/signed-runs/round4-cylindrical/63bb1c478263b96b.md)，两体必须绕该线旋转不变。

## 4　怎样在光滑双壁上检查

对严格嵌套的光滑夹层，全部模态至壁光滑。因 \(H\) 与 Laplace 算子交换，只需核查 \(Hw\) 在两壁上同时为零，便有 \(HE\subset E\)。算子 (1) 是 \(\operatorname{div}(K\nabla)\) 的形式，其中对任意实向量 \(n\)
\[
 n\cdot K(x)n=(x\times n)\cdot A(x\times n)+2(x\times n)\cdot Cn+n\cdot Bn .
\]
由 Dirichlet 零迹的分部积分，\(H|_E\) 是 Hermitian 算子。

取任一壁及其实体外法向 \(\nu\)。对零迹 Helmholtz 解 \(w\)，设 \(q=\partial_\nu w,\ W=(K\nu)_{\rm tan}\)。有精确壁迹
\[
                     \gamma H w=2W\cdot\nabla_\Gamma q
                                 +(\operatorname{div}_\Gamma W)q. \tag{5}
\]
只需对一个刚体运动向量场 \(V=b\times x+a\) 的平方 \((V\cdot\nabla)^2\) 核查，再极化。写 \(h=V\cdot\nu,\ Y=V-h\nu\)，此时 \(W=hY\)。Hessian 的切向块为 \(q\) 乘第二基本型（约定形算子为 \(D\nu\)），混合块是 \(q\) 的切向导数，法法项是 \(-q\operatorname{div}_\Gamma\nu\)。展开平方后，除 \(2h Y\cdot\nabla_\Gamma q\) 外，余项为 \(q(Yh-h^2\operatorname{div}_\Gamma\nu)=q\operatorname{div}_\Gamma(hY)\)。这里用了 \(DV\) 反对称。

故若两壁处处有 \(K\nu\parallel\nu\)，所有阶次共振都通过不变性检验。若此时 \(\operatorname{rank}A\ge2\)，则 (2) 对任何实入射方向都不可能成立。这个条件在几何上可直接排除所有正频率。即使 \(\operatorname{rank}A\le1\)，[混合项的完整几何判据](round-thirty-four-tensor.md)还能继续排除。一般不变空间检验允许 (5) 在 \(W\ne0\) 时成立，因而它比逐壁强制 \(W=0\) 更宽。
