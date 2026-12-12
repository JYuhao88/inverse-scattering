# 第三十四轮　一间差异室的局部二次积分与三轴横交实例

[有限维轨道](round-thirty-four-orbit.md) · [严格嵌套全壁判据](round-thirty-four-tensor.md) · [以往的局部旋转室](../locally-rotational-chamber.md)

[英文稿](../../experiments/danus/signed-runs/round34-facet/proposal.json) · [事实 c3a43db49f71a8fe](../../experiments/danus/signed-runs/round34-facet/c3a43db49f71a8fe.md) · [独立 AI 核验 eee7594f6ab423b4](../../experiments/danus/signed-runs/round34-facet/verification.json) · [原始回执](../../experiments/danus/signed-runs/round34-facet/receipt.json)。前三节为该次审稿的主要内容，第四节补充对另一间室和两实体的验证。全文未作 Lean 内核验证。

## 1　把几何条件限制到一间室的面上

三维两个不同的非空有界连通光滑声软体 \(D_1,D_2\)，各自外域连通。匹配假设为同一束 \(e^{ikd\cdot x}\) 入射，\(k>0,\ d\in S^2\) 实，Dirichlet 总场零迹、Sommerfeld 出射修正、完整复远场相同。取无界公共外域 \(G\)，任一 \(i\)，以及
\[
                  L\subset\operatorname{int}(\mathbb R^3\setminus G)
                              \setminus\bar D_i
\]
中的任一非空连通分量 \(L\)。设 \(\partial L\) 上有稠密的相对开光滑面片，在每片上都有
\[
 K(x)\nu\parallel \nu,\quad
 n\cdot K(x)n=(x\times n)\cdot A(x\times n)+2(x\times n)\cdot Cn+n\cdot Bn .
                                                                    \tag{1}
\]
这里 \(\nu\) 是该片法向，\(A,B\) 为固定实对称矩阵，\(C\) 为固定实矩阵。所有片使用**同一组矩阵**。若 \(\operatorname{rank}A\ge2\)，则这两个固定实体不可能在任何正频率、任何实方向匹配。

与[前驱 fc4bd0ac0c49e444](../../experiments/danus/signed-runs/round34-orbit/fc4bd0ac0c49e444.md)的差别在于，边缘处一般的 Dirichlet 模态未必有足够阶光滑性，不能未经证明就说 \(H=\operatorname{div}(K\nabla)\) 保持整个特征空间。只需沿着真实物理场构造有限维轨道。

假定存在匹配。取 \(D_i\) 的物理总场 \(U\)，先核查它在整个 \(\partial L\) 上为零。在自己的壁上它为零；\(\partial L\) 中不在自己壁上的点位于 \(\partial G\) 和另一壁上，公共场从 \(G\) 一侧连续趋近给出零值。\(U\) 至自己的光滑壁有所有阶导数，作为光滑函数可以局部延拓。这里不要求跨入实体后的延拓满足 Helmholtz 方程。

因 \(H\) 是旋转和平移生成元的二次式，所有 \(H^jU\) 在本体外域满足 Helmholtz 方程且至壁光滑。若 \(H^jU\) 已在整个 \(\partial L\) 上为零，在任一给定的相对开光滑片上用[二阶壁迹公式](round-thirty-four-orbit.md)，得到
\[
 H^{j+1}U=2W\cdot\nabla_{\rm face}q_j+
                    (\operatorname{div}_{\rm face}W)q_j=0,\qquad
 W=(K\nu)_{\rm tan}=0,\quad q_j=\partial_\nu H^jU .
\]
只需光滑片上的导数及从室内取极限的 Helmholtz 方程。连续性将零值传至整个边界，包括所有棱角。归纳完成。每个 \(H^jU\) 在室内由 \(C_j\operatorname{dist}(x,\partial L)\) 控制，故从内侧截断并磨光得到 \(H^j U\in H^1_0(L)\)。

于是在这间有界室中，所有 \(H^j U\) 都属于同一有限维特征空间。取非零多项式 \(g\) 使 \(g(H)U=0\)，由延拓与出射衰减得 \(g(H)e^{ikd\cdot x}=0\)。[前驱第 2 节](round-thirty-four-orbit.md)的最高次数论证只需要这条关系。它先给 \(A=db^\mathsf T+bd^\mathsf T\)，再用旋转圆上的
\(R_d((b\cdot(x\times d))|f_n|^2)=0\) 排除 \(b\not\parallel d\)，故 \(\operatorname{rank} A\le1\)，矛盾。

## 2　两个光滑横交实体的精确构造

取 \(a=(0,1,2)\)。以下公式只在一组椭球面坐标的像内定义实体，
\[
 x_j=\sqrt{\lambda-a_j}\,\omega_j,\qquad
 \lambda>2,\quad \omega\in S^2,\qquad
 t=\frac{\omega_1}{\sqrt{\omega_1^2+\omega_2^2+\omega_3^2/3}} .
\]
方程 \(\sum x_j^2/(\lambda-a_j)=1\) 对 \(\lambda\) 的导数严格为负，给出光滑逆坐标。把 \((\omega_1,\omega_2,\omega_3/\sqrt3)\) 归一化是球面微分同胚，\(t\) 为新球面上的第一坐标。除两极外，它的角微分处处不为零。

记
\[
 \begin{aligned}
 t_0&=1/\sqrt2,\qquad b=\sqrt8/3,\qquad
 h(\lambda)=\sqrt{1-((\lambda-9/2)/(3/2))^2},\\
 T(v)&=
 \begin{cases}
 t_0-\frac32\exp\big(-1/(2(b-v))\big),&v<b,\\
 t_0,&v\ge b,
 \end{cases}\\
 J(t)&=
 \begin{cases}
 \exp(4-1/(1/4-t)),&t<1/4,\\
 0,&t\ge1/4 .
 \end{cases}
 \end{aligned}
\]
定义两个实体
\[
 \begin{aligned}
 D_1&=\{3<\lambda<6,\quad T(-h(\lambda))<t<T(h(\lambda))\},\\
 D_2&=\{4(\lambda-9/2)^2+J(t)<1\}.
 \end{aligned}                                                      \tag{2}
\]
两体都在紧椭球带内。第一个在角向为环带，第二个在 \(4<\lambda<5\) 内占据朝第一坐标正向的帽。不是把两个完整共焦椭球当作物理实体。

**光滑性与连通性。** \(T\) 在 \(v<b\) 严格递增，至 \(b\) 处光滑平坦，且 \(-1<T(-1)<T(0)<0<t_0<1\)。第一体在 \((\lambda,t)\) 平面的闭曲线为
\[
              \big(9/2+(3/2)\cos u,\ T(\sin u)\big).
\]
它简单光滑，\(\sin u=0\) 时由 \(T'(0)>0\) 仍正则。它不碰角坐标极点，围出一个实心环面。上侧恰在 \(4\le\lambda\le5\) 有 \(t=t_0\)。第二体必有 \(4<\lambda<5,\ t>0\)，且在这个开径向区间内含全部 \(t\ge1/4\) 点。其边界径向导数若为零，必有 \(t=0,\ J'(0)\ne0\)；在北极附近只有径向边界。它光滑连通，先朝北极运动再改变 \(\lambda\) 即可连通。

**个体外域和公共外域。** \(\lambda=3\) 的椭球内部和 \(\lambda=6\) 的椭球外部都是自由的，通过南极 \(t=-1\) 方向连通。对第一体，处于 \(3\le\lambda\le6\) 且在其闭包外的点，可在定 \(\lambda\) 面沿 \(t\) 单调走到一个可达极点，再向外。对第二体，在 \(4\le\lambda\le5\) 内的外点可直接减小 \(t\) 到南极，其他径向范围不受其限制。

对公共外域，在 \(4\le\lambda\le5\) 的点只能满足 \(t<T(-h)\)，可去南极。在 \(3\le\lambda<4\) 和 \(5<\lambda\le6\)，先按第一体的规则走到可达极点。若在北极，低区间的点向内到 \(\lambda<3\) 换至南极，高区间的点直接向外。因而公共外域全部连通，中心区域没有被两实体封成额外空腔。

**精确差室。** 两壁仅在 \(\lambda=4,5\) 的两条 \(t=t_0\) 闭曲线上相交。因 \(J\) 在其附近为零且坐标独立，都是横交。于是两闭包并集的内部就是两开体并集，交线旁总有公共外侧。取 \(i=1\)，整个差异室为
\[
                   L=D_2\setminus\bar D_1
                     =\{4<\lambda<5,\quad t>1/\sqrt2\}.
\]
其两端面来自第二壁，侧面来自第一壁。三张开面与两条交线覆盖全部边界。

## 3　直接验证共同矩阵场

两端面是不同三轴椭球面的一部分。侧面 \(t=t_0\) 是
\[
             \sum_j \frac{x_j^2}{\mu-a_j}=1,\qquad
                    \mu=\tfrac12,\qquad x_1>0
\]
的一部分，即双叶双曲面正叶。代入椭球坐标，左端变为 \(1+(\lambda-\mu)\sum_j\omega_j^2/(\mu-a_j)\)，后面的和为零恰好表示 \(\omega_1^2=\omega_2^2+\omega_3^2/3\)。

对三张面统一取 \(B_*=\operatorname{diag}(0,1,2)\)，
\[
                  K(x)=|x|^2\mathrm{Id}-xx^\mathsf T-B_* .
\]
若 \(\lambda'\in\{4,5,1/2\}\) 为相应参数，\(n=(\lambda'\mathrm{Id}-B_*)^{-1}x\) 是非单位法向，\(x\cdot n=1\)。直接计算
\[
                         K(x)n=(|x|^2-\lambda')n .
\]
故 (1) 的旋转主块为 \(\mathrm{Id}\)，秩三。第 1 节排除 (2) 两个固定实体在一切正频率和实方向下匹配。此处不需要先验确定某个可能的共振次数。

## 4　与已有情形的区别

[整体共焦椭球的交换性判据](../confocal-scattering-commutation.md)处理同中心、同主轴、同一组三个不同参数 \(a_j\) 的两个**完整**椭球，参数满足 \(a_3<\lambda_i<\lambda_o\)。该文在完整角球面上作分离，证明全体入射的散射算子共同对角化，另有完整椭球夹层的直接证明。这里 \(D_1\) 是实心环面，\(D_2\) 含两个不同三轴椭球的壁片，且两实体横交。新证明只在一间室的开面使用 (1)，没有假设单个物理实体在整壁上都有这个积分，更没有推出两个散射算子交换。

[局部旋转室判据](../locally-rotational-chamber.md)允许任选一侧的一间室，要求该室在绕某轴的**全部**旋转下不变，且入射不平行于这条轴。为排除漏掉反向室，记 \(L'=D_1\setminus\bar D_2\)。对 \(3<\lambda<6\)，\(D_1\) 的每条开纬度带去掉 \(\bar D_2\) 后仍是开纬度带，因为固定 \(\lambda\) 下 \(\bar D_2\) 为空或是包含北极的闭帽。所有剩余纬度带都含连续选择
\[
 t_*(\lambda)=\tfrac12\big[T(-h(\lambda))+\min\{0,T(h(\lambda))\}\big]<0 .
\]
这给出连通性，故反向也只有一间室。在 \(\lambda=4\) 上，\(1/4<t<t_0\) 是 \(L'\) 的相对开椭球面片。

两实体和两间室都没有连续轴对称性。\(D_2,L,L'\) 的壁上都有三轴椭球面开片，\(D_1\) 的壁上有第 3 节双叶双曲面的正叶开片。对任一这样的二次面 \(x^\mathsf T Mx=1\)，\(M\) 可逆且三个特征值互异。若有连续轴转保持相应区域，生成场 \(V(x)=Sx+u\) 必切于该片，\(S^\mathsf T=-S\)。于是
\[
                     x^\mathsf T M(Sx+u)=0
\]
在该片成立。该多项式必为 \(x^\mathsf T Mx-1\) 的常数倍。为直接核查，在主轴坐标选法向分量不为零的一个坐标 \(x_j\) 消去平方项，余式写成 \(a(x')x_j+b(x')\)。在开片上有
\(b^2=a^2(1-\sum_{i\ne j}M_{ii}x_i^2)/M_{jj}\)，故在二维多项式环中恒等。右边的二次因子非常数且无重因子，其零点处梯度不同时为零，故只能有 \(a=b=0\)。原式无常数项，所以也只能为零多项式。比较一次项得 \(Mu=0\)，比较二次项得 \(MS=SM\)，从而 \(u=S=0\)，矛盾。

这个模型仍有绕第一坐标轴旋转半周的有限对称。上述结论只排除连续旋转群，有限旋转另需核查角频率与可达条件。这里只对比两个指定的旧判据，不主张其他既有方法都不能覆盖这个实例。
