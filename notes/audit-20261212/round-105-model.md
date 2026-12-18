# 第 105 轮反模型　共焦扁球、恰好三个低模与两维同测入射

[第 104 轮下降](round-104.md) · [界面谱恒等式](../interface-spectral-budget.md) · [共焦椭球的分离变量](../confocal-spheroids.md) · [第 10 轮双壁](round-ten-double.md) · [第 41 轮双壁](round-forty-one-model.md)

## 1　要检验的推断

在三维中，\(E(a,b,d)\) 表示中心在原点、沿三个坐标轴半轴长为 \(a,b,d\) 的开椭球。对一切充分小的 \(c>0\)，取
\[
 O=E(1,1,\sqrt{1-c^2}),\qquad I=E(\sqrt2 c,\sqrt2 c,c),
 \qquad L=O\setminus\bar I .
\]
两体均有解析严格凸边界、连通内部和连通外域，\(\bar I\subset O\)，夹层 \(L\) 连通。两壁的焦圆半径都是 \(c\)。记 \(X_D=\mathbb R^3\setminus\bar D\)，记 \(\lambda_j(D)\) 为三维域 \(D\) 上不限制对称性的 Dirichlet 特征值，非降排序并计重数。以下证明取 \(k^2=\lambda_2(L)\) 时
\[
 \lambda_2(O)=\lambda_3(O)<k^2=\lambda_2(L)=\lambda_3(L)
   <\lambda_4(O)\le\lambda_4(L),\qquad k^2<\lambda_1(I).
                                                               \tag{1}
\]
固定这对几何和这个波数，两体有恰好复二维的同测整入射空间。每个非零元都是光滑角密度的 Herglotz 波，两体的散射修正满足 Sommerfeld 出射条件，完整复远幅相同且非零。其中可选一束，使总场的两实相在夹层内独立，两相的壁法导辐射也独立，夹层内的非零区域恰好连通。界面 Schur 补在相容迹空间上正定。

故这些谱、实秩、出射与同测条件合起来仍容许外体恰有三个严格低模。本例的同测入射全部沿轴为零，没有一束是原题的单个旅行平面波。保持 \(c\) 固定后，将两体的长度同乘 \(k/k_0\) 即可把这一实验迁到任意指定 \(k_0>0\)。

## 2　球的偶极三重态如何分裂

写 \(B\) 为单位球，\(t=c^2\)。用 \((x,y,z)\mapsto(x,y,\sqrt{1-t}\,z)\) 拉回外体，体积因子在 Rayleigh 商中消掉。分母为 \(\|u\|_{L^2(B)}^2\)，分子为
\[
 q_t(u)=\int_B|\nabla u|^2+\frac{t}{1-t}\int_B|\partial_z u|^2,
 \qquad u\in H^1_0(B).
\]
单位球的第二至四级为 \(\Lambda=\alpha^2\)，\(\alpha\) 是球 Bessel 函数 \(j_1\) 的第一个正根。事实上 \(j_0\) 的头两根是 \(\pi,2\pi\)，而 \(j_1\) 的分子 \(\sin x-x\cos x\) 在 \((0,\pi)\) 递增、在 \((\pi,2\pi)\) 递减，首根在 \((\pi,3\pi/2)\)。更高角阶的第一径向值由离心势严格增大。参见 [DLMF 10.49](https://dlmf.nist.gov/10.49) 与[球上径向谱比较](../annular-discrepancy-count.md#computing-the-sixth-threshold)。

在球上取三支实归一化模态 \(u_i=A j_1(\alpha |x|)x_i/|x|\)，\(i=1,2,3\)，原点用光滑延拓。方位角记为 \(\phi\)。三支分别在 \(\cos\phi,\sin\phi\) 与轴对称子空间中是简单本征函数。这些子空间指固定方位因子乘任意相应子午函数，均被拉回算子保持。各支对应的特征值有展开
\[
       \Lambda+t\int_B|\partial_z u_i|^2+o(t).
\]
这里不需要预设重根可微。由 \(q_0\le q_t\le(1-t)^{-1}q_0\)，各子空间内相应谱级收敛，近 \(\Lambda\) 恰有一支。取归一化本征函数 \(u_i(t)\) 并选定符号，紧嵌入及极限方程给出 \(L^2\) 强收敛及 \(H^1_0\) 弱收敛到 \(u_i\)。把其弱方程与 \(u_i\) 的方程互测相减，得特征值差乘 \(\langle u_i(t),u_i\rangle\) 等于 \(t(1-t)^{-1}\langle\partial_z u_i(t),\partial_z u_i\rangle\)。这给出所写展开。整个三维谱簇也只有三支，由同一形式夹界可知。

在 \(\partial B\) 记 \(\partial_\nu u_i=d_0\omega_i\)，其中 \(\omega\in S^2\)。把 \([-\Delta,z\partial_z]=-2\partial_z^2\) 用于 \(u_i\)，再用 Green 公式，得
\[
 2\int_B|\partial_z u_i|^2
   =d_0^2\int_{S^2}\omega_3^2\omega_i^2\,dS .
\]
对固定 \(i\)，把 \(z\partial_z\) 换成三个坐标各自的伸缩算子再相加，给出 \(d_0^2\int_{S^2}\omega_i^2\,dS=2\Lambda\)。球面上 \(\omega_3^4\) 的均值为 \(1/5\)，\(\omega_3^2\omega_1^2,\omega_3^2\omega_2^2\) 的均值均为 \(1/15\)。由旋转对称，横向两支完全相等。所以
\[
 \lambda_2(O)=\lambda_3(O)=\Lambda+\tfrac15\Lambda c^2+o(c^2),
 \qquad \lambda_4(O)=\Lambda+\tfrac35\Lambda c^2+o(c^2).
                                                               \tag{2}
\]

## 3　打孔后仍在第四级以下

拉回的 \(\bar I\) 在 \(|x|<2c\) 内。取径向光滑截断 \(\chi_c\)，在 \(|x|\le2c\) 为零，在 \(|x|\ge3c\) 为一，\(|\nabla\chi_c|\le C/c\)。用 \(\chi_c u_1\) 测夹层的 \(\cos\phi\) 子空间。由于 \(u_1=O(|x|)\) 且梯度有界，分母改变量为 \(O(c^5)\)，分子改变量为 \(O(c^3)\)。该子空间第一谱值 \(\lambda_\perp\) 满足
\[
     \lambda_\perp\le\Lambda+\tfrac15\Lambda c^2+O(c^3)
                   <\lambda_4(O).
\]
其 \(\sin\phi\) 同伴有同一谱值。夹层首模正且简单，因而轴对称。又 \(\lambda_4(L)\ge\lambda_4(O)\)，所以 \(\lambda_\perp\) 恰占夹层第二、三级，完整重数为二。它严格高于 \(\lambda_2(O)\)。否则把夹层前三模延零到 \(O\)，取其中非零组合正交于外体首模，其商至多为 \(\lambda_2(O)\)，故为外体本征函数，在开集 \(I\) 上为零，违反唯一延拓。最后 \(I\subset B_{\sqrt2c}\) 给出 \(\lambda_1(I)\ge\pi^2/(2c^2)\)。这证明 (1)。

## 4　把夹层模态延拓到无穷远

令 \(a=1,\ b=\sqrt{1-c^2}/c,\ \gamma=kc\)。取扁球坐标
\[
 x=c\big(\sqrt{1+\xi^2}\,\omega_1,\sqrt{1+\xi^2}\,\omega_2,
                 \xi\omega_3\big),\quad
 \omega\in S^2,\quad \eta=\omega_3 .
\]
内外壁为 \(\xi=a,b\)。只使用 \(\xi\ge a>0\)，避开焦盘。按 [DLMF 30.14 的度量和 Laplacian](https://dlmf.nist.gov/30.14)，将 Helmholtz 方程乘 \(c^2(\xi^2+\eta^2)\)，其中方位二阶导数的系数是
\[
 \frac{\xi^2+\eta^2}{(1+\xi^2)(1-\eta^2)}
 =\frac1{1-\eta^2}-\frac1{1+\xi^2}.
\]
所以在方位阶 \(m=\pm1\) 上，取角算子
\(\mathcal A=-\Delta_{S^2}-\gamma^2\eta^2\) 的本征值 \(\sigma\)，径向方程为
\[
 ((1+\xi^2)R')'
     +\left(\gamma^2\xi^2+\frac{1}{1+\xi^2}-\sigma\right)R=0 .
                                                               \tag{3}
\]
与[轴对称公式](../confocal-spheroids.md#oblate-spheroids)相比，额外项的符号为正。

具体地，在 \(\cos\phi\) 子空间将一个非零实夹层模态按 \(\mathcal A\) 的实正交本征基投影。球上光滑椭圆自伴算子有紧预解，且保留该子空间。每个系数均满足 (3) 和 \(R(a)=R(b)=0\)，至少一个系数非零。取这一项，记其光滑角函数为 \(S_1(\omega)=s(\eta)\cos\phi\)，取旋转同伴 \(S_2(\omega)=s(\eta)\sin\phi\)。两者按球面光滑函数理解，包括极点。于是
\[
                U_j(x)=R(\xi)S_j(\omega),\qquad j=1,2
\]
给出 (1) 中 \(k^2\) 的实夹层本征空间的一组基。按 (3) 将这个实 \(R\) 延到 \(\xi\ge a\)，所得 \(U_j\) 在内体外处处解方程，两张壁上均为零。

还可确定两相的公共零集。\(U_1\) 关于 \(x_1=0\) 奇对称，在连通半夹层 \(L\cap\{x_1>0\}\) 上是首模。事实上，半夹层的 Dirichlet 首模跨平面奇延拓后属于 \(H^1_0(L)\)，与整个夹层的正首模正交，故其商至少为 \(\lambda_2(L)\)。反向以 \(U_1\) 的限制测试得等号。由首模严格定号和奇对称，\(U_1\) 在 \(L\) 内仅在 \(x_1=0\) 上为零。同理 \(U_2\) 仅在 \(x_2=0\) 上为零。于是 \(L\) 中 \(U_1+iU_2\) 的非零集在扁球坐标下为 \((a,b)\times(S^2\setminus\{\pm e_3\})\)，只有一个连通分支。

令 \(Y=\sqrt{1+\xi^2}\,R\)，则 (3) 等价于
\[
       Y''+\left(\gamma^2-\frac{\gamma^2+\sigma}{1+\xi^2}\right)Y=0 .
\]
把 \((Y,Y')\) 写成自由方程 \(Y''+\gamma^2Y=0\) 的两列 \(e^{\pm i\gamma\xi}\) 及其导数乘变系数向量。向量满足一阶线性系统，矩阵为 \(O(\xi^{-2})\)。由积分方程，基本矩阵及其逆均有界，均以 \(O(\xi^{-1})\) 余项趋于极限，两个极限互逆。故非零实解的两系数极限 \(A_+,A_-\) 互为共轭且都非零。于是
\[
 R(\xi)=\frac{A_+e^{i\gamma\xi}+A_-e^{-i\gamma\xi}}{\xi}
             +O(\xi^{-2}).
\]
导数有相同精度的逐项展开。固定 \(c\)，写 \(r=|x|\)，\(\theta=x/r\)。由 \(r^2=c^2(\xi^2+1-\eta^2)\) 及坐标式，
\(\xi=r/c+O(r^{-1})\)，\(\omega=\theta+O(r^{-2})\)。这些关系对实方向一致，径向微分的误差各多降一阶，可将 \(c\xi/r\) 作为未知量在 \(1/r=0\) 附近对 \(|\omega|^2=1\) 用隐函数定理。因此
\[
 U_j(r\theta)=\frac{c}{r}
       (A_+e^{ikr}+A_-e^{-ikr})S_j(\theta)+O(r^{-2}).
                                                               \tag{4}
\]

## 5　匹配入射、验证出射及实秩

在球面通常面积测度下定义
\[
 H_h(x)=\int_{S^2}e^{ik\alpha\cdot x}h(\alpha)\,dS_\alpha .
\]
对光滑 \(h\)，
\[
 H_h(r\theta)=\frac{2\pi}{ikr}
   \big(e^{ikr}h(\theta)-e^{-ikr}h(-\theta)\big)+O(r^{-2}).
                                                               \tag{5}
\]
以 \(\theta\) 为极轴，先对纬圈取平均再对 \(\alpha\cdot\theta\in[-1,1]\) 分部积分两次即得。纬圈平均光滑到端点，因为极点处局部 Taylor 展开的奇次切向项平均消去，偶次项给出 \(1-(\alpha\cdot\theta)^2\) 的整数幂。对径向导数只需在被积项增加 \(ik\alpha\cdot\theta\)，同样给出逐项微分到 \(O(r^{-2})\) 的一致估计。

按 (4)–(5) 选
\[
 h_j(\alpha)=-\frac{ikc}{2\pi}A_-S_j(-\alpha),\qquad P_j=H_{h_j}.
                                                               \tag{6}
\]
这精确消去 \(U_j-P_j\) 的入射球波项，故差满足 Sommerfeld 条件。在 \(X_I\) 上和限制到 \(X_O\) 后，\(U_j\) 分别是同一入射 \(P_j\) 的两个物理总场。这里的唯一性由齐次零迹出射解的 Green 恒等式取虚部得零远幅，再用 [Rellich 引理](../rellich.md)。两体散射远幅相同，按 \(e^{ikr}/r\) 规范为
\[
           A_j(\theta)=c\big(A_+S_j(\theta)+A_-S_j(-\theta)\big).
                                                               \tag{7}
\]
任何非零复组合都不可能有零远幅。否则 Rellich 使相应组合的总场在 \(X_I\) 等于整入射，该整入射在内壁为零。由 \(k^2<\lambda_1(I)\) 它在 \(I\) 内为零，继而处处为零，违反夹层模态独立性。因此 (7) 的两列复线性独立。

特别取单束复入射 \(P_1+iP_2\)，总场为 \(U_1+iU_2\)。它的实虚两相就是上述两个实模态。由[物理法导的单层表示](../measured-radiation-rank.md)，任一壁上两相的实法导经 \(q\mapsto\int e^{-ik\theta\cdot y}q(y)\,dS_y\) 后分别为 \(-4\pi A_1,-4\pi A_2\)，故该束的实辐射秩为二。这里取的是总场实虚部对应的辐射，不能直接把远幅在每个方向取实部和虚部来代替。

## 6　全部同测整入射及谱计数的边界

允许任意全空间 Helmholtz 解作入射。给定两体和此 \(k\)，把同测整入射线性送到它的内体总场在 \(L\) 上的限制。由外部 Rellich 与外壁零迹，该限制属于复夹层本征空间。此映射单射。若限制为零，总场在连通的 \(X_I\) 为零，整入射在远处等于出射修正的相反数，因而是全空间出射解，只能为零。结合 (1) 和 (6) 得
\[
   \{\text{同测整入射}\}=\operatorname{span}_{\mathbb C}\{P_1,P_2\}.
\]
这两束在整个旋转轴上为零，由 (6) 对方位角积分即得，故任何单个平面波都不在其中。即使允许在单个旅行波上附加光滑 Herglotz 修正，沿轴远去时修正也由 (5) 衰减，仍不能落入此空间。

最后取 \(Q=\int_O(|\nabla v|^2-k^2|v|^2)\)。[相容界面迹的 Schur 补](../interface-spectral-budget.md#projection-proof-and-exact-remainder) 用两侧分片方程的解作提升，提升与 \(H^1_0(I)\oplus H^1_0(L)\) 关于 \(Q\) 正交。在本例中，若某非零相容迹的提升有 \(Q\le0\)，加上延零的夹层首模与二重态，就得到四维非正子空间。因 \(k^2<\lambda_4(O)\) 这不可能，故相容迹上严格正定。这也给出界面计数余项为零的实物例子。

[第 10 轮](round-ten-double.md)已有二重夹层和两列独立非零出射，其两束整入射的角数据是奇异分布。[第 41 轮第 3 节](round-forty-one-model.md)给出光滑 Herglotz 同测和趋向单方向的密度，完整夹层重数为一。这里同时实现光滑角密度、完整二重、两列独立非零辐射及外体恰好三个低模。密度的球面积分始终为零，没有第 41 轮的质量一极限。本文没有解决原题单平面波在一般三低模几何上是否必被排除。纸笔推导，未作完整 Lean 核验或外部评审。
