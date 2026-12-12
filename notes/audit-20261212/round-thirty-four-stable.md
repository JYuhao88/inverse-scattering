# 第三十四轮附录　共同二次积分与复稳定线的方向

[夹层稳定线与跨壁响应](round-three-transfer.md) · [四维差项](round-three-gap.md) · [有限维轨道](round-thirty-four-orbit.md) · [两壁二次积分](round-thirty-four-tensor.md)

[英文稿](../../experiments/danus/signed-runs/round34-stable/proposal.json) · [事实 c001c389ee329a07](../../experiments/danus/signed-runs/round34-stable/c001c389ee329a07.md) · [独立 AI 核验 d0d4c92f10697a83](../../experiments/danus/signed-runs/round34-stable/verification.json) · [原始回执](../../experiments/danus/signed-runs/round34-stable/receipt.json)。第 1 至 5 节对应审稿内容，未作 Lean 内核验证。

## 1　结论及适用范围

固定 \(k>0\)。设 \(I\Subset O\) 为三维两个非空有界连通光滑声软域，各自外域和夹层 \(Q=O\setminus\bar I\) 连通。设 \(Q\) 上 \(k^2\) 的**完整实 Dirichlet 特征空间恰为二维**，取实基 \(w_1,w_2\)。以下使用两壁实体外法向，\(q_j=\partial_{\nu_O}w_j\) 是外壁的两列法向导数。记 \(S^+\) 为核 \(e^{ik|x-y|}/(4\pi|x-y|)\) 的出射单层势，令
\[
 E_0=\operatorname{span}_{\mathbb C}\{S^+q_1,S^+q_2\}|_O,\qquad
 E_{n+1}=\{f\in E_n:\partial_j f\in E_n,\ j=1,2,3\},\qquad
 E_\infty=\bigcap_n E_n .
\]
假设 \(\dim_{\mathbb C}E_\infty=1\)。降链有限步稳定，每个偏导在这条线上乘以一个常数，故生成元可归一为
\[
 P_z=e^{ikz\cdot x},\qquad z=X+iY,\qquad z\cdot z=1 .
\]
点积按复双线性延拓。这里尚未指定 \(z\) 为实方向。

用固定实矩阵 \(A=A^\mathsf T,B=B^\mathsf T,C\) 定义实对称场
\[
 n\cdot K(x)n=(x\times n)\cdot A(x\times n)+2(x\times n)\cdot Cn+n\cdot Bn .
\]
所有在两张完整壁上满足 \(K\nu\parallel\nu\) 的这类矩阵场组成 \(\mathcal V\)，按实际场计数。

**若 \(\mathcal V\) 含一个非标量场，则 \(Y=0\)。** 因此稳定线给出真实的同一平面波 \(P_z\)，两壁的 Dirichlet 总场各有 Sommerfeld 出射修正且完整复远场相同。[第三轮差项](../../experiments/danus/signed-runs/round3-quadratic-gap/c63da9488f6a20d4.md)满足 \(G_*=0\)。再由[双壁判据](../../experiments/danus/signed-runs/round34-tensor/46bcb949e11f6b3b.md)，
\[
 \mathcal V=\operatorname{span}_{\mathbb R}\{\mathrm{Id},V_0\otimes V_0\},
 \qquad V_0(x)=z\times(x-c),
\]
两体都关于 \(c+\mathbb R z\) 旋转不变。

这个方向与直接找严格正差项容易混淆。若已有一个不可能符合上述轴型的非标量二次积分，则**完整重数二与稳定线一维不能同时成立**，连非实稳定线也不可能。用此类几何去寻找满足两项前提且 \(G_*>0\) 的实例，必定失败。结论没有给出前提全部成立的实体。

## 2　从夹层到复指数的算子恒等式

写 \(P_z=\sum c_j S^+q_j\) 于 \(O\)，令 \(w=\sum c_j w_j,\ q=\sum c_j q_j\)。在 \(O\) 外取 \(P_z-S^+q\)。单层势值连续，沿 \(\nu_O\) 的导数外减内等于 \(-q\)，所以这个场在外壁上值为零、外侧法向导数为 \(q\)。它和夹层内的 \(w\) 拼成 \(I\) 的连通外域中的 Helmholtz 解 \(U\)。它的出射修正有非零实解析远场 \(f\)，否则 Rellich 引理使 \(P_z\) 在外壁为零。这里仅出射修正须满足辐射条件。

反设 \(Y\ne0\)，则 \(X\perp Y,\ |X|^2-|Y|^2=1\)。\(U,\bar U\) 在夹层线性独立。否则等式延拓至 \(I\) 的外域，在 \(n\cdot Y<0,\ n\cdot X\ne0\) 的射线 \(x=rn\) 上除掉实增长因子 \(e^{-krn\cdot Y}\)，两个相反的非恒定振荡不能以非零常系数线性组合趋零。故它们张满复化的夹层本征空间。

记 \(R_i=(e_i\times x)\cdot\nabla,\ T_i=\partial_i\)，有
\[
 H=\operatorname{div}(K\nabla)=
 \sum_{ij}\big[A_{ij}R_iR_j+C_{ij}(R_iT_j+T_jR_i)+B_{ij}T_iT_j\big].
\]
由[有限维轨道的几何部分](../../experiments/danus/signed-runs/round34-orbit/fc4bd0ac0c49e444.md)，\(H\) 保持完整特征空间，且限制为 Hermitian 算子。这里仅调用交换、零迹和分部积分，未调用该前驱对实方向的次数论证。于是
\[
                    HU=\lambda U+\mu\bar U
\]
在夹层成立，进而在 \(I\) 的整个外域成立。旋转和平移微分保持出射修正的 \(O(1/r)\) 衰减。在上述增长射线上除以 \(P_z\)，左侧减去 \(\lambda\) 后的多项式部分等于 \(\mu e^{-2ikr n\cdot X}+o(1)\)。故该多项式为常数，振荡强制 \(\mu=0\)，该常数亦为零。射线取遍开锥，结合自伴性得到
\[
           HP_z=\lambda P_z,\qquad HU=\lambda U,\qquad \lambda\in\mathbb R .
                                                                     \tag{1}
\]

## 3　复方向的混合项如何抵消

在正定向标架 \(e_1=X/|X|,\ e_2=Y/|Y|,\ e_3=e_1\times e_2\) 中，记 \(m=x\times z\)。式 (1) 中 \((HP_z)/P_z\) 的二次项为 \(-k^2m\cdot A m\)。它在实 \(x\) 上恒零，故也在复 \(x\) 上恒零。映射 \(x\mapsto x\times z\) 的复像是 \(z\cdot v=0\) 的平面。因此 \(v\cdot Av\) 被 \(z\cdot v\) 整除，又因 \(A\) 为实矩阵而被独立的 \(\bar z\cdot v\) 整除。于是
\[
               A=a(XX^\mathsf T+YY^\mathsf T)
                =\tfrac a2(z\bar z^\mathsf T+\bar z z^\mathsf T),\qquad a\in\mathbb R .
\]
这时还允许秩二。一次项为
\[
 \frac{ika}{2}(\bar z-(z\cdot\bar z)z)-2k^2 z\times(Cz)=0 .
\]
确实，\(\sum A_{ij}R_i m_j=(a/2)R_z(\bar z\cdot m)\)，而
\(R_zm=(z\times x)\times z=x-z(z\cdot x)\)。混合项微分 \(m\) 的部分只产生常数。两边左叉乘 \(z\)，用 \(z\times\bar z=-2iX\times Y\)，得到
\[
                    Cz=\gamma z-\frac a{2k}X\times Y,\qquad \gamma=z\cdot Cz .
                                                                     \tag{2}
\]
**不能预设 \(Cz\parallel z\)**。式 (2) 给出 \(C_{11}=C_{22},\ C_{32}=0,\ C_{31}=-a|Y|/(2k)\)。

在任一实体的 \(x_1\) 最大和最小点，法向分别为 \(e_1,-e_1\)，都有
\[
            0=e_2\cdot K(x)e_1=C_{31}x_1+B_{21}.
\]
这是因为 \([A(x\times e_1)]\times x\) 没有第二分量，剩下的混合项为
\((Ce_1)\times x+C^\mathsf T(x\times e_1)\)，代入上一行系数恰好抵消另外两个方向。实体宽度严格为正，故 \(C_{31}=0\)，由 (2) 得 \(a=0\)。

## 4　非实特征值与出射角场

现在 \(A=0,\ Cz=\gamma z\)。从 \(C\) 中减去 \(\Re\gamma\) 倍的恒等矩阵不改变 \(H,K\)，可写
\[
 C=
 \begin{pmatrix}0&a_1&p\\-b_1&0&q_0\\0&0&c\end{pmatrix},
 \qquad a_1=\Im\gamma\,\frac{|X|}{|Y|},\qquad
 b_1=\Im\gamma\,\frac{|Y|}{|X|}.
\]
若 \(\Im\gamma\ne0\)，则 \(a_1,b_1\) 同号非零。定义 \(Z(\omega)=(C\omega)\times\omega\)。由 (1) 对出射修正取远场，得
\[
 ik(2Z\cdot\nabla_{S^2} f+\operatorname{div}_{S^2} Z\, f)
                       -k^2(\omega\cdot B\omega)f=\lambda f .
\]
混合项中的散度来自旋转场的无散性。乘 \(\bar f\) 取虚部，得
\[
                         \operatorname{div}_{S^2}(|f|^2 Z)=0 .       \tag{3}
\]
矩阵 \(C\) 有一个实特征值 \(c\)，其特征向量可取 \(u=(s,t,1)\)，故
\(p=cs-a_1 t,\ q_0=ct+b_1 s\)。在 \(n=u/|u|\) 上 \(Z(n)=0\)。球面线性化 \(J\) 是 \(C-c\mathrm{Id}\) 在切面的压缩再右叉乘 \(n\)。将首基向量取为 \(n\) 后用分块三角形，可得
\[
 \det J=c^2+a_1 b_1>0,\qquad
 \operatorname{tr}J
 =\frac{-q_0s+pt-(a_1+b_1)}{|u|}
 =\frac{-b_1s^2-a_1t^2-a_1-b_1}{|u|}\ne0 .
\]
迹直接由球面切向齐次向量场的环境散度计算。

即使 \(f(n)=0\)，也可取 \(|f|^2\) 的首个非零齐次 Taylor 项 \(h\)，因其为非恒零实解析函数。式 (3) 最低阶给出
\(\nabla h(y)\cdot Jy=-(\operatorname{tr}J)h(y)\)。由行列式和迹，两个特征值实部严格同号。在 \(e^{rJ}y\) 趋于零的时间方向上，\(h(e^{rJ}y)=e^{-r\operatorname{tr}J}h(y)\) 对某个 \(h(y)\ne0\) 会无界，矛盾。故 \(\Im\gamma=0\)。

## 5　秩一混合项与高度最大点

现有 \(C=P\otimes e_3\)，其中 \(P\) 为实向量。若其水平投影不为零，取 \(\operatorname{span}\{P,e_3\}\) 内垂直于 \(P\) 的单位向量 \(n\)。有 \(n_3\ne0\)，\(Cn=n_3P\)。设 \(D\) 为实体沿 \(n\) 方向最大、最小支撑点之差，有 \(n\cdot D>0\)。将两点的
\[
                 K(x)n=(Cn)\times x+C^\mathsf T(x\times n)+Bn
\]
相减再点乘 \(n\times P\)。左侧为零，第二项平行于 \(e_3\) 也被消掉，第一项却给出 \(-n_3|P|^2(n\cdot D)\ne0\)，矛盾。所以 \(C=c e_3\otimes e_3\)。若 \(c=0\)，(1) 的出射远场方程使 \(-k^2\omega\cdot B\omega\) 在非空开片上恒等于 \(\lambda\)，故 \(B\) 标量，\(K\) 标量。

最后设 \(c\ne0\)，记 \(V=e_3\times x\)，则 \(K=c(V\otimes e_3+e_3\otimes V)+B\)。对每个水平单位向量 \(n\)，令 \(t=e_3\times n\)，在一个支撑点上有
\[
                  t\cdot Bn=0,\qquad e_3\cdot Bn-c\,x\cdot t=0 .
\]
第一式说明 \(B\) 的水平限制为标量。将原点平移至唯一水平向量 \(h\)，使 \(c h\cdot t=e_3\cdot Bn\) 对所有水平 \(n\) 成立。此时 \(B\) 增加
\(c[(e_3\times h)\otimes e_3+e_3\otimes(e_3\times h)]\)，其新形式为
\(\beta\mathrm{Id}+\eta e_3\otimes e_3\)。平移只给复指数乘以非零常数，散射远场也要同时改变相位。由于 \(z_3=0\)，
\[
 H=2cR_3 T_3+\beta\Delta+\eta T_3^2,\qquad
 \lambda=-\beta k^2 .
\]
在球面纬度 \(s=\omega_3\) 上取平移后远场的方位 Fourier 系数，(1) 给
\[
                 (-2ckms-\eta k^2s^2)f_m(s)=0 .
\]
某个系数必在开区间内非零，故 \(\eta=0\)。此时离轴处 \(K\) 的单位特征向量仅有两种可能，垂直分量的绝对值为 \(0\) 或 \(1/\sqrt2\)。但实体高度最大点附近有离轴点的 \(|\nu_3|>1/\sqrt2\)，矛盾。

从而 \(Y\ne0\) 时所有场 \(K\) 都是标量场。结合第 1 节假设，稳定线的方向必实。此时第 2 节拼接直接给出真实平面波匹配，第三轮差项和双壁分类才可应用。

## 6　只检查一张壁的几何条件

这一推论未单独送审。若非标量 \(K\) 满足 \(K\nu\parallel\nu\) 于其中任一张完整壁，另一壁只要求两列本征模态都满足
\[
             2W\cdot\nabla_{\partial D}q_j+
                     (\operatorname{div}_{\partial D}W)q_j=0,\quad
             W=(K\nu)_{\rm tan},\qquad q_j=\partial_\nu w_j ,
\]
则第 2 节的不变性及 Hermitian 性仍成立。第 3 节及第 5 节仅需在同一张满足几何条件的壁上作支撑与高度检验。于是仍有 \(Y=0,\ G_*=0\)。此时尚不能调用两壁完整几何分类来断言该 \(K\) 一定是共同轴的旋转场平方。

若两壁都满足几何条件，结论给出的共同轴平行于实入射方向。由于旋转保持入射和实体，外域解唯一性使 \(U\) 绕轴不变。\(U,\bar U\) 在夹层线性独立，实方向时可在 \(n\cdot z\ne0\) 的射线上用相反振荡检验。故完整二维夹层特征空间的所有模态都为零方位阶。这也避免把一对非零方位阶的正弦余弦模态误当作该稳定例外。
