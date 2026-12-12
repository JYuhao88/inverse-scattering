# 第二轮 A　实密度单层势的对角检验

[第二轮报告](round-two.md) · [严格嵌套与两侧单层势](pure-wave.md) · [上一轮的两点核](differential-core.md) · [三点最小证书](round-two-sites.md)

**要检验的降维。** 上轮要求某个半正定矩阵使两点核 \(F(x)XF(y)^*\) 对同时平移不变。一般 Helmholtz 空间只用对角 \(x=y\) 会误判。本节证明对真实密度生成的二维单层势空间，恒定对角就够了，无须预先求出 \(E_\infty\)。关键是把标量整场的模趋于一改进为场本身恰是平面波。

## 1　精确命题

取 \(k>0\)，有界连通非空开集 \(K\subset\mathbb R^3\)，\(B\Subset K\) 为任意开球。设两项有限实符号测度 \(\mu_j\) 支撑在 \(\partial K\)，
\[
 F_j(x)=\int\frac{e^{ik|x-y|}}{4\pi |x-y|}\,d\mu_j(y),\qquad
 F=(F_1,F_2),\quad P(x)=F(x)^*F(x).
\]
要求在 \(K\) 中复线性无关，并要求一项外域性质。若两层势的复线性组合在远区为零，它在 \(K\) 内不能等于非零常数乘实方向平面波。光滑实密度、光滑壁及连通外域下，该性质由唯一延拓和单层势值迹连续立即得到。严格嵌套时 \(K=O\)，取全部二维夹层实模态的外壁法向导数作密度。单射与真实散射等价由 [f487807b16567fc2](index.html#f487807b16567fc2) 给出。

下式可行当且仅当 \(E=\operatorname{span}_{\mathbb C}\{F_1,F_2\}\) 含有某个 \(e^{ikd\cdot x}\)，\(d\in S^2\)，且每个解秩一。
\[
 X=X^*\succeq0,\qquad \operatorname{tr}(XP(x))=1\quad(x\in B). \tag{1}
\]
秩一时 \(X=cc^*\)，局部写 \(Fc=e^{i\phi}\)。Helmholtz 方程给出 \(\Delta\phi=0,\ |\nabla\phi|^2=k^2\)。对后一式取 Laplacian 得 \(2|\nabla^2\phi|^2=0\)，故相位仿射，连通性给出整个 \(K\) 上的结论。反向取平面波的系数即可。

## 2　正定解为何不可能

设 \(X>0\)。用实对称正平方根 \(S=(\Re X)^{1/2}\) 作 \(F\mapsto FS,\ X\mapsto S^{-1}XS^{-1}\)，保留实源结构并使 \(\Re X=I\)。此时 \(X_{12}=ib\)，\(b\) 实且 \(|b|<1\)。记 \(F=G+iH\) 为实虚分解。各 \(H_j\) 的核为 \(\sin(k|x-y|)/(4\pi |x-y|)\)，在中心可去，关于距离平方有整幂级数。它们延拓成全空间实 Helmholtz 解，远区连同一阶导数均为 \(O(|x|^{-1})\)。式 (1) 给出
\[
 |g|^2+h_1^2+h_2^2=1,\quad
 g=(G_1+bH_2)+i(G_2-bH_1),\qquad h_j=\sqrt{1-b^2}\,H_j. \tag{2}
\]
令 \(v=(\Re g,\Im g,h_1,h_2)\)。在球内对平方和取 Laplacian，逐阶归纳有
\[
 \sum_{j_1,\ldots,j_n=1}^3|\partial_{j_1}\cdots\partial_{j_n}v|^2=k^{2n}.
\]
每个有序导数模至多 \(k^n\)，故在一个内点展开的 Taylor 级数由 \(\exp(k\|x-x_0\|_1)\) 控制。由局部解析性与延拓，四项均有全空间延拓，保持齐次方程和 (2)，在 \(K\) 上仍为原场。这里只延拓了内部限制，壁外原出射层势一般与该延拓不同。于是
\[
 |g|\le1,\qquad |\nabla g|\le k,\qquad 1-|g|^2=O(|x|^{-2}).
\]

### 2.1　无穷远的仿射相位

大球外 \(g\) 无零且模有正下界。三维球外单连通，取实相位 \(g=\rho e^{i\phi}\)。梯度 \(\nabla\phi\) 有界，沿径向积分得 \(\phi=O(1+|x|)\)。虚部方程为
\[
 \operatorname{div}(\rho^2\nabla\phi)=0,\qquad
 \Delta\phi=\operatorname{div}((1-\rho^2)\nabla\phi).
\]
用远区为一、大球邻域为零的光滑截断 \(\chi\) 定义 \(\psi=\chi\phi,\ V=\chi(1-\rho^2)\nabla\phi\)，向内补零。则 \(\Delta\psi=\operatorname{div}V+f\)，其中 \(f\) 光滑紧支，\(V=O((1+|x|)^{-2})\)。取 \(\Phi=-1/(4\pi |x|)\)，
\[
 w=\Phi*f+\sum_j(\partial_j\Phi)*V_j=O(|x|^{-1}).
\]
第二项绝对收敛。写 \(x=re\)，放缩 \(y=rz\) 后上界为常数乘
\(r^{-1}\int |e-z|^{-2}|z|^{-2}dz\)。两极点在三维局部可积，尾部四次衰减，旋转给出一致界。对紧支测试函数可交换积分，故分布意义下 \(\Delta w=\Delta\psi\)。由调和正则性与球上二阶内估计，至多线性增长的整调和函数 \(\psi-w\) 是仿射函数。因此
\[
 g=p+O(|x|^{-1}),\qquad p=e^{i(\xi\cdot x+\alpha)},\quad \xi,\alpha\ \text{实}.
\]
对 \(|a|\to\infty\)，\(g(x+a)e^{-i(\xi\cdot a+\alpha)}\) 局部一致收敛到 \(e^{i\xi\cdot x}\)，对紧支测试函数传递 Helmholtz 方程，得到 \(|\xi|=k\)。

### 2.2　从一阶衰减到严格相等

利用模的二阶误差，
\[
 2\Re((g-p)\bar p)=|g|^2-1-|g-p|^2=O(|x|^{-2}).
\]
左边属于 \(L^2(\mathbb R^3)\)。有界整解 \(g-p\) 的 Fourier 变换被 \(k^2-|\eta|^2\) 湮灭。调制及共轭使左边的频谱支撑在两个移位球面上，原点也在其上。由 Plancherel 和该集合的零测性，左边恒零。再用 \(|g|\le1\) 即得 \(g=p\)，由 (2) 得两项 \(H_j\) 全为零。

原出射层势在远区于是实值。沿任何射线取不同相位的远区序列，远场展开迫使复远场为零。由 Rellich，两个原层势都在远区消失。但 \(K\) 内 \(F_1+iF_2=g=p\)，违反第 1 节的外域性质。这里没有从无辐射推断密度本身为零。

对照例子为 \(\cos(ax_1)e^{ibx_2},\sin(ax_1)e^{ibx_3}\)，其中 \(a,b>0,\ a^2+b^2=k^2\)。对角条件可取 \(X=I\)，而任一非零组合至少含两个不同频率，四个频率在一般直线上可由 Vandermonde 分离。此例不具备本节的实源结构。

## 3　五个内点与显式提升

固定 \(x_0\in B\)，取四实维 Hermitian 空间内的
\[
 L=\operatorname{span}_{\mathbb R}\{P(x)-P(x_0):x\in B\}.
\]
若 \(L^\perp\) 含非零半正定阵，则对应强度为常数。它不能为零，否则平方根分解和延拓违反两列独立性。归一化得到 (1)。反之若 (1) 不可行，将迹一半正定紧凸集正交投影到 \(L\)，取最接近原点的 \(Z\)，它非零。沿线段求导得对每个迹一半正定 \(X\) 都有 \(\operatorname{tr}(ZX)\ge\|Z\|_F^2>0\)，取秩一投影得 \(Z>0\)。因而
\[
 \text{无实方向匹配}\ \Longleftrightarrow\
 \exists\,a_\ell\in\mathbb R,\ x_\ell\in B,\quad
 \sum_\ell a_\ell=0,\quad Z=\sum_\ell a_\ell P(x_\ell)>0 . \tag{3}
\]
取差的基及基点共至多五点。任何仿射张成的五元组都能同时检验 (1) 和 (3)。达到最大仿射维数的非零子式是实解析函数，其零集为零测集，故对固定几何几乎所有五元组都够用。没有声称任意预定五点总能张成，也没有给出浮点误差保证。

在 \(W=E+\sum_j\partial_j E\) 的共同坐标中记点值行为 \(e(x)\)，包含与真实偏导矩阵为 \(J,D_j\)。沿 \(B\) 中从 \(x_0\) 至 \(x_\ell\) 的直线段 \(\gamma_\ell\)，置
\[
 Y_j=\sum_\ell a_\ell\int_0^1 \gamma'_{\ell,j}(t)
          e(\gamma_\ell(t))^*e(\gamma_\ell(t))\,dt .
\]
链式法则给 \(\sum_j(J^*Y_jD_j+D_j^*Y_jJ)=Z\)。这一步没有丢弃偏导落在 \(E\) 外的分量。

第 1–3 节见 [Danus 事实 269311682d1a300c](../../experiments/danus/signed-runs/round2-diagonal/269311682d1a300c.md) 与[独立审稿记录](../../experiments/danus/signed-runs/round2-diagonal/receipt.json)。两名代理另作书面复核。整场刚性、分离与物理拼接未由 Lean 验证。

## 4　补充推论　总维数可大于二

下述为书面合并推论，未单独提交 Danus。采用[逐室单射](round-two-crossing.md)的几何和 \(H^2\) 假设，取实模态基，\(m=\dim E\) 任意。设至少一室的允许维数 \(m_L\le2\)。若 (1) 有解，分解 \(X=ZZ^*\)。对 \(FZ\) 的各实虚分量用第 2 节有序导数估计，它的每一列均可整延拓。又
\[
 F\bar c=\overline{Fc}+2i(\Im F)\bar c
\]
也可整延拓，故实部秩满足
\[
 \operatorname{rank}_{\mathbb R}\Re X
 =\dim_{\mathbb C}(\operatorname{ran}X+\overline{\operatorname{ran}X})
 \le\dim_{\mathbb C}E_{\rm ent}\le\min_L m_L .
\]
等号来自 \(2\Re X=X+\bar X\) 与半正定性。将系数限制到 \(\Re X\) 的实像的一组实正交基，只有一或两个实源。充填体的外域为连通 \(G\)，层势局部 \(H^1\) 保证开面片上的共同值迹，足够排除外零内平面。故可用第 1–2 节，解必秩一。两个不同的归一化秩一解取平均将给秩二解，所以可行解唯一。第 3 节在完整 \(m\) 维上相应给出至多 \(m^2+1\) 个点。仅知复秩二时实部秩可以更大，不能以此推出一般高维结论。
