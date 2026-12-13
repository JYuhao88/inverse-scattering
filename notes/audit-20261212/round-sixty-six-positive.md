# 第六十六轮　双壁可变相位、分散小容量与单壁可达性

[第 65 轮相位流](round-sixty-five-positive.md) · [第 65 轮严格提升](round-sixty-five-lift.md) · [第 41 轮箭形矩阵](round-forty-one-cross.md)

按物理波数 \(k>0\) 缩放 \(x\mapsto kx\)，以下波数为一。实体均为三维非空有界连通光滑域，外域连通。声软实验为同一束 \(p=e^{id\cdot x}\)，\(d\) 实且 \(|d|=1\)，总场零迹，散射修正 Sommerfeld 出射，比较全方向复散射远幅。Newton 容量按球半径归一。所有 \(c,C\) 表示绝对常数，可逐式改变。

先区分两类结论。

* 对严格嵌套双壁的**全部复夹层模态**，第 1、2 节从变相位和内体附近压力构造严格矩阵。允许任意重数及任意大的外径。纯容量条件有间距因子。
* 对**实际单平面波**，第 3 节利用穿过比较壁的同一物理场，删除间距条件，得到单壁非零分支的可达性。第 4 节再考察其他比较体。此处不把一般模态当作可延拓的物理解。

## 1　把壳内增益作成块矩阵

[原生事实 c82e8124bbf9eaba](../../experiments/danus/signed-runs/round66-positive/c82e8124bbf9eaba.md) · [复核 e053b3d17ee27bfa](../../experiments/danus/signed-runs/round66-positive/receipt.json)

设 \(\bar I\subset O\)，夹层 \(Q=O\setminus\bar I\) 连通。取 \(Q\) 上特征值一的完整复 Dirichlet 特征空间 \(E\) 和体积正交规范基。若 \(E=0\)，同测由外域唯一性给非零夹层模态，立即矛盾。下设 \(m=\dim E>0\)。对 \(w\in E\)，两侧 \(n\) 均取实体指向流体的法向，\(q=\partial_n w,\ j=\Im(\bar q\nabla_\Gamma q)\)。给定光滑实相位 \(\phi\)，全空间 \(|\nabla\phi|\le1\)，在 \(\partial O\) 上 \(\phi>|x|\)。令
\[
 \begin{split}
 N_D&=\int_{\partial D}(x\cdot n)|q|^2,\qquad
 J_D=\int_{\partial D}[(x\cdot n)j+n(x\cdot j)],\\
 B_D&=J_D-\int_{\partial D}\phi n |q|^2,\qquad
 a=\nabla\phi,\quad h=1-|a|^2,\\
 K[w]&=\int_Q\Big[(h+\tfrac12\Delta h-\tfrac12|\Delta a|)|w|^2+
                            |a\times\nabla w|^2\Big].
 \end{split} \tag{1}
\]
任意 \(4\times4\) 分块厄米矩阵 \(G\)，每块 \(m\) 阶，记
\(\pi(G)=(\sum_{i=0}^3G_{ii},(G_{0j}+G_{j0})_{j=1}^3)\)。
若 \((K+N_I,-B_I)=\pi(G_I)\) 有半正定解，则 \((N_O,-B_O)\) 也有半正定解，并能构造第 41 轮对应的远幅严格正定矩阵。

**壳内证明。** 第 65 轮[守恒律](../../experiments/danus/signed-runs/round65-positive-uniform/b6d81e57b668b036.md)给 \(N_O-N_I=2\operatorname{Id},\ J_O=J_I\)。标量应力
\[
 H(w)=2\Re(\nabla w\otimes\nabla\bar w)+(|w|^2-|\nabla w|^2)\operatorname{Id}
\]
无散且在壁上 \(Hn=n|q|^2\)。故 \(-B_O=-B_I+\int_Q H a\)。先取行
\([a\cdot\nabla w,\partial_1w,\partial_2w,\partial_3w]\)
到 \(L^2(Q)\) 的 Gram。对角和距 \(2\|w\|^2\) 尚缺
\[
 \int_Q h|\nabla w|^2+|a\times\nabla w|^2
 =\int_Q(h+\Delta h/2)|w|^2+|a\times\nabla w|^2.
\]
交叉和距 \(\int_Q H a\) 尚缺
\(\int_Q a(|w|^2-|\nabla w|^2)=-\frac12\int_Q\Delta a\,|w|^2\)。
两式都用 \(\Delta|w|^2=2(|\nabla w|^2-|w|^2)\) 和 \(|w|^2\) 的零 Cauchy 数据。令 \(v=-\Delta a/2\)，再加行
\([\sqrt{|v|/2}\,w,(v_j w/\sqrt{2|v|})_j]\)
的 Gram，在 \(v=0\) 处整行置零。其交叉和正好补齐，付出 \(\int_Q |v|\,|w|^2\)。最后加 \(G_I\) 得证。该构造同时处理三方向，不用厄米矩阵可交换性。

**外域严格性。** 对外壁法导行 \(q\) 解逐分量出射 Dirichlet 问题 \(Y|_{\partial O}=nq\)。取外相位
\[
 \psi(x)=\min_{y\in\partial O}\big(\phi(y)+|x-y|\big).
\]
其迹为 \(\phi\)，几乎处处 \(|\nabla\psi|=1\)。无穷远处 \(\psi=r-h_\infty(\omega)+O(r^{-1})\)，
\(h_\infty=\max_{y\in\partial O}(\omega\cdot y-\phi(y))<0\)。
故第 65 轮乘子减去壁上曲率积分后仍严格正，原因是远幅的负权使减去的无穷远通量严格负，且 \(e^{-i\psi}Y\) 迹为法向量乘标量，散度旋度公式吸收曲率。法导行在 \(E\) 上单射由 Cauchy 唯一性保证。沿用[第 65 轮提升第 2 节](round-sixty-five-lift.md)，只把实线性项中的 \(2R\Im(\overline{nq}\cdot g)\) 换为 \(2\phi\Im(\overline{nq}\cdot g)\)，\(g=\partial_nY\)。形式代入 \(g=\nabla_\Gamma q-H_{\rm mean}nq-i d q\) 后该项是 \(-2\phi(d\cdot n)|q|^2\)，没有 \(\nabla_\Gamma\phi\) 项。故原线性块公式按 \(P=N_O\)、本节的 \(B_O\) 适用，严格密度矩阵再传到体积列和远幅列。物理匹配将给出非零半正定箭形矩阵与该投影配对为零，矛盾。

**明确的节省。** 取 \(u=\phi=\sqrt{L^2+|x|^2}\)，\(L\ge4\)。此时 \(a=x/u,\ h=L^2/u^2\)，
\(\Delta h/2=-3L^2/u^4+4L^2|x|^2/u^6\)，
\(\Delta a=\nabla(2/u+L^2/u^3)\)，故 \(|\Delta a|\le5/u^2\)。从而
\[
 K[w]\ge D_L[w]=
 \int_Q\frac{L^2|w|^2/2+|x\times\nabla w|^2}{L^2+|x|^2}.
\]
若完整空间每个 \(w\) 都满足
\[
              |N_I[w]|+|B_I[w]|\le D_L[w]/4,                    \tag{2}
\]
在 \(D_L\) 规范下 \(K+N_I\succeq3\operatorname{Id}/4\)，每个 \(B_{I,j}\) 的算子范数至多 \(1/4\)。取行
\([\operatorname{Id}/\sqrt2,(-B_{I,j}/\sqrt2)_j]\)
的 Gram，其对角和至多 \(19\operatorname{Id}/32\)，补上剩余正块即可。

## 2　局部容量控制所有模态

[原生事实 5983fd8383d8f614](../../experiments/danus/signed-runs/round66-positive-local/5983fd8383d8f614.md) · [复核 290de515c73df8b4](../../experiments/danus/signed-runs/round66-positive-local/receipt.json)

设 \(0<\rho\le1,\ L\ge4,\ I\subset B_L,\ \operatorname{dist}(I,\partial O)\ge20\rho\)。
对 \(i\in\rho\mathbb Z^3,\ \operatorname{dist}(i,I)\le2\rho\) 定义
\[
 e_i=\operatorname{cap}(\bar I\cap\bar B_{8\rho}(i)),\qquad
 M_i=\int_{B_{10\rho}(i)\cap Q}|w|^2 .
\]
下式对所有 \(w\in E\) 成立
\[
       |N_I[w]|+|B_I[w]|\le C L\rho^{-6}\sum_i e_i M_i.              \tag{3}
\]
特别地 \(L\max_i e_i<c\rho^6\) 足以得到严格证书。确实上述球有界重叠且 \(|x|\le4L\)，所以 \(\sum_i M_i\le C D_L\)。固定 \(0<b<t\)，若 \(\bar I\subset B_b,\ \bar B_t\subset O\)，取 \(L=\max(4,b),\ \rho=\min(1,(t-b)/20)\)，只需 \(\operatorname{cap}(\bar I)<c(b,t)\)。相较第 65 轮，阈值对 \(O\) 的最大半径没有依赖。

**局部修正。** 将 \(w\) 零延拓入 \(I\)，用 \(X=(x-i)/\rho\) 记缩放坐标，以下本段球半径均用该坐标。在半径十的球内 \(u(X)=w(i+\rho X)\) 满足
\[
 (\Delta_X+\rho^2)u=\partial_n u\,dS,\quad
 (\Delta_X+\rho^2)|u|\ge|\partial_n u|\,dS.
\]
右侧沿缩放壁。第一式由外侧零迹的导数跳跃，第二式在外侧用 Kato 不等式，在壁上由
\(|u|=\operatorname{dist}(X,\partial I_{\rm scaled})|\partial_nu|+O(\operatorname{dist}^2)\)
给正跳跃。记 \(a_i=\rho^{-3/2}\sqrt{M_i},\ \epsilon_i=e_i/\rho\le8\)。
四维次调和提升 \(e^{\rho s}|u|\) 给 \(B_8\) 上 \(|u|\le C a_i\)。在 \(B_6\) 上有 \(\int|\partial_n u|\le C\epsilon_i a_i\)。证明取缩放闭体在闭六球内部分的任意光滑外逼近，其容量可任意接近该紧集容量。以平衡势乘在六球上为一、支在七球的截断测试。平衡势等于一在目标邻域内，负拉普拉斯为正测度。正卷积后可舍去势的非正拉普拉斯项，势及梯度的局部 \(L^1\) 范数至多 \(C\epsilon_i\)（另计趋零的逼近误差），由 Newton 核和一阶导的局部可积性得证。

设 \(h_i=u+S_\rho^+(\xi_i\partial_nu)\)，其中截断在三球为一、四球外为零，单层核为 \(e^{i\rho r}/(4\pi r)\)。则 \(h_i\) 在三球内自由解方程，\(h_i-u\) 的 \(L^2(B_3)\) 范数至多 \(C\epsilon_i a_i\)。因而 \(h_i\) 在 \(B_{5/2}\) 的三阶以内导数均为 \(O(a_i)\)。用平方截断乘共轭差测试差的方程，壁面项中差的迹为 \(h_i\)，故 \(B_2\) 内差的 \(H^1\) 平方至多 \(C\epsilon_i a_i^2\)。距壁至少 \(1/3\) 的位置，差的二阶以内导数由核直接估计为 \(O(\epsilon_i a_i)\)。

以支在各单位球的平滑格点单位分解 \(\beta_i\) 在内体单位邻域拼成 \(h_*=\sum_i\beta_i h_i\)。重叠点的两修正之差在该点单位邻域内解齐次方程，两组源都落在原图的六球内，故差的三阶以内导数为 \(O(\epsilon_i a_i)\)。这样 \(h_*-h_i\) 也有同样控制。在物理坐标中
\[
 |(\Delta+1)h_*|+\rho|\nabla(\Delta+1)h_*|
               \le C\rho^{-2}\epsilon_i a_i .
\]
这一步允许格点数随几何任意增长。

**整壁比较。** 定义
\[
 \begin{split}
 Z&=(\nabla-id)w,\qquad
 T(Z)=2\Re\sum_\ell (x\cdot\nabla\bar Z_\ell+\bar Z_\ell)\nabla Z_\ell
                             -x(|\nabla Z|^2-|Z|^2),\\
 C_0(Z)&=\Re\big[\bar Z\operatorname{div}Z-(\bar Z\cdot\nabla)Z\big].
 \end{split}
\]
取 \(F=T+C_0\)，则 \(\operatorname{div}F=2|Z|^2\)，壁上积分通量 \(2(N_I-d\cdot J_I)\)。另取 \(F=\phi H(w)\) 的任一行，其散度为 \(H(w)a\) 对应分量。记相应散度二次型为 \(S(w)\)。取 \(\chi\) 支在距 \(I\) 小于 \(\rho\) 处，在距离不超过 \(\rho/3\) 处为一，导数按 \(\rho\) 缩放有界。壁通量等于
\(-\int(\nabla\chi\cdot F(w)+\chi S(w))\)，体内取零。减去光滑拼接场 \(h_*\) 的完整散度积分零。

每个格图在过渡区通量差为 \(O(L\rho^{-4}\epsilon_i a_i^2)\)。在全图，拼接场的散度误差是 \(O(L\rho^{-5}\epsilon_i a_i^2)\)，由 \(T\) 的附加项含 \((x\cdot\nabla+1)\bar Z_\ell(\partial_\ell-id_\ell)(\Delta+1)h_*\)，以及 \(\operatorname{div} Z=-id\cdot Z+(\Delta+1)h_*\) 得到。对 \(S(w)-S(h_*)\) 乘 \(\chi\beta_i\) 积分。差的平方用 \(H^1\) 平方界，混合项把导数从差移到光滑因子，只付出 \(L^2\) 差，故无平方根损失。乘单格体积 \(\rho^3\)、求和、分取正反 \(d\) 即得 (3)。


## 3　物理单壁可达性，不要求任何间距

[原生事实 33eff4993e421dd9](../../experiments/danus/signed-runs/round66-positive-reach/33eff4993e421dd9.md) · [复核 7b7c37bbe9fd835a](../../experiments/danus/signed-runs/round66-positive-reach/receipt.json)

从此只给参考体 \(I\subset B_L,\ L\ge20\)，\(X=\mathbb R^3\setminus\bar I\)。格点量 \(e_i\) 取第 2 节的 \(\rho=1\)，即 \(i\in\mathbb Z^3,\operatorname{dist}(i,I)\le2\)，半径八的局部容量。若
\[
                       L\max_i e_i<c,                                 \tag{4}
\]
对每个实方向，真实总场 \(U\) 在 \(X\) 的无界非零分支必贴住一块法导非零的物理壁开片。贴住意指每个片上点的一整个局部外侧都在该分支内。**任何严格包围 \(I\) 的比较体都不能同测。** 否则 \(U\) 由外域 Rellich 唯一性在比较壁为零，而无界非零分支抵达 \(I\) 必穿过该壁。

### 3.1　去相位场在全部外域的正能量

远处 \(U=p+O(1/r)\)，故无界非零分支唯一。记其他非零分支的并为 \(W\)，它有界，令 \(w=U1_W\) 并在体内补零。其限制属 \(H^1_0(W)\)。将 \(U\) 乘模截断，模不超过 \(\epsilon\) 时为零、模大于 \(2\epsilon\) 时保留，得到紧支于 \(W\) 的近似，梯度一致有界，故收敛于 \(H^1\)。无须假定节点集光滑。

设 \(Z=(\nabla-id)U,\ R=3L,\ \phi=\max(R,|x|),\ a=\nabla\phi,\ Y=e^{-i\phi}Z\)。则 \(Z\) 出射，
\(\operatorname{curl}Z=id\times Z,\ \operatorname{div}Z=-id\cdot Z\)。定义
\[
 \begin{split}
 D&=|\operatorname{curl}Y|^2+|\operatorname{div}Y|^2+(1-|a|^2)|Z|^2,\qquad
 A=\int_X D,\\
 P(Z)&=2\Re[(d\cdot\bar Z)Z]-d|Z|^2,\qquad
 F(Z)=T(Z)+C_0(Z)+2R P(Z).
 \end{split}
\]
在 \(X\) 中 \(\operatorname{div}P=0\)，因 \(v=e^{-id\cdot x}U\) 满足
\(\nabla v=e^{-id\cdot x} Z,\ \Delta v=-2id\cdot\nabla v\)。在物理壁 \(P\cdot n=(d\cdot n)|q|^2\)，其中 \(q=\partial_n U\)。

用第 65 轮的乘子与散度旋度公式得
\[
 D=\operatorname{div}\left[T(Z)-2\phi\sum_\ell\Im(\bar Z_\ell\nabla Z_\ell)+C_0(Y)\right].
\]
相位折点处 \(C_0(Y)-C_0(Z)\) 的法向分量为零，因为 \(a\) 径向，相位导数两项抵消。无穷远通量为零，由出射展开 \(\nabla Y=O(r^{-2})\)，而 \(T\) 加相位项的径向分量为 \(r(|\partial_r Z-iZ|^2-|\nabla_{\tan}Z|^2)+2\Re(\bar Z\cdot\partial_r Z)\)。在壁上 \(Z=nq,\ \partial_n Z=\nabla_\Gamma q-H_{\rm mean}nq-i d q\)，相位项的法通量恰由 \(2R P(Z)\) 代替。于是
\[
 A=-\int_{\partial I} F(Z)\cdot n,\qquad
                 \operatorname{div}F(Z)=2|Z|^2\ \text{于 }X.             \tag{5}
\]
其中第二式用的是常数 \(R\) 的 \(F\)，与随位置改变的能量密度分开。\(A>0\)，否则 \(Z\) 在 \(B_R\cap X\) 上为零，唯一延拓迫使 \(U\) 为入射的常数倍，违反零迹与远区行为。

关键是同一 \(A\) 控制两种局部量。第一种由 \(D=2|Z|^2\) 于 \(B_R\) 立即得到。第二种将
\(\operatorname{curl}Y=i(d-a)\times Y,\ \operatorname{div}Y=-i(d+a)\cdot Y\)
代入展开，得到
\[
 \tfrac12D=|U|^2+|\nabla U|^2+d\cdot H(U)a
                   -2(d+a)\cdot\Im(\bar U\nabla U).
\]
在 \(W\) 上用 \((d\cdot x+\phi)w\) 作弱 Dirichlet 试验，取虚部末项积分为零。实矩阵 \(H(U)\) 的特征值绝对值不超过 \(|U|^2+|\nabla U|^2\)，且 \(a=0\) 于 \(B_R\)，故
\[
             \int_{B_R\cap X}|Z|^2+\int_{B_R}|w|^2\le A.                \tag{6}
\]

### 3.2　表面源和光滑拼接

反设没有上述可达开片。在每个 \(q\ne0\) 的壁点附近 \(U\) 为外距离乘连续非零因子，外侧属于同一分支。反设使其落在 \(W\) 内。因此
\[
                (\Delta+1)|w|\ge |q|\,dS_{\partial I}.
\]
在任意节点附近，先在 \(W\) 内对 \((|U|-t)_+\) 作 \(t\in[\epsilon,2\epsilon]\) 的光滑概率平均 \(f(|U|)\)，外面置零。由 \(0\le s f'(s)-f(s)\le2\epsilon\)，有 \((\Delta+1)f(|U|)\ge-2\epsilon\)。极限给非负测度。每个正则壁片按距离展开有上述正跳跃，其余壁点密度为零。

令 \(A_i,D_i\) 分别为 \(w,Z\) 的 \(B_{10}(i)\) 局部 \(L^2\) 范数，体内取零。第 2 节的次调和提升、平衡势测试、同一截断乘正卷积 Newton 核测试依次给出
\[
 \sup_{B_8(i)} |w|\le C A_i,\quad
 \int_{\partial I\cap B_6(i)} |q|\le C e_i A_i,\quad
 \sup_x\int_{\partial I\cap B_6(i)}\frac{|q(y)|}{|x-y|}\,dS_y\le C A_i.   \tag{7}
\]
最后一式舍去核的非正拉普拉斯，再用 Fatou 引理。两种权缺一不可。

延拓入内体时把 \(U,Z\) 补零。第 2 节的局部修正改为
\(h_i=U+S^+(\xi_i q)\)。这里使用穿过所有比较壁的**真实 \(U\)**，其附加源只有 \(\partial I\)。写 \(b_i=e_i A_i,\ M_i'=D_i+b_i\)。由 (7)，差 \(h_i-U\) 的局部 \(L^2\) 范数至多 \(C b_i\)，上确界至多 \(C A_i\)。由截断能量测试，差在二球上 \(H^1\) 平方至多 \(C e_i A_i^2\)。距壁至少 \(1/3\) 处二阶以内差为 \(O(b_i)\)。虽然无界分支上 \(U\) 的幅值没有先验控制，但 \(Z_i=(\nabla-id)h_i\) 在三球上的 \(H^{-1}\) 范数至多 \(C M_i'\)，因为差只须取一个弱导数。它在三球内自由解方程，故二球上 \(C^1\) 范数至多 \(C M_i'\)。例如用小支撑径向光滑核卷积，球平均公式使卷积等于原解乘固定非零常数，再将导数落在核上即可。

与第 2 节同样拼成 \(h_*\)，令 \(z=(\nabla-id)h_*,\ f=(\Delta+1)h_*\)。每个格图的一球中，在拼接区域有
\[
 |z|+|\nabla z|\le C M_i',\qquad
 |f|+|\nabla f|\le C b_i,\qquad
 \int |z-Z|^2\le C e_i A_i^2 .
\]
在 \(\nabla\chi\) 的过渡区还可用 \(C^1\) 差 \(C b_i\)。将 (5) 的壁通量写为
\(\int[\nabla\chi\cdot F(Z)+2\chi|Z|^2]\)，减去 \(z\) 对应的完整散度积分零。逐格误差为

* 过渡通量至多 \(C L b_i M_i'\)。
* 散度误差 \(\operatorname{div}F(z)-2|z|^2\) 至多 \(C L b_i M_i'\)。除第 2 节项外，只多了 \(\operatorname{div}P(z)=2\Re[(d\cdot\bar z)f]\) 乘 \(2R\)。
* 积分 \(\int\chi\beta_i(|Z|^2-|z|^2)\) 的差平方至多 \(C e_i A_i^2\)。混合项把 \(U-h_*\) 的导数移到光滑因子，至多 \(C M_i'b_i\)。\(U\) 零延拓在局部 \(H^1\) 内，没有遗失壁项。

因此
\[
 A\le C\sum_i[L e_i A_i(D_i+e_i A_i)+e_i A_i^2].                       \tag{8}
\]
因 \(e_i\le8\)，半径十球有界重叠且在 \(B_R\) 中，(6) 将右端控制为 \(C L\max_i e_i\,A\)。这与 (4) 和 \(A>0\) 矛盾。这个矛盾使用真实单平面波消去了出射解中的入射部分，未假定 \(W\) 内任意两个实模态都能穿越外壁。


## 4　允许解析开片，排除任意比较体

[原生事实 d0de5139e2b9c9a3](../../experiments/danus/signed-runs/round66-positive-windows/d0de5139e2b9c9a3.md) · [复核 d8b91918ee9234c4](../../experiments/danus/signed-runs/round66-positive-windows/receipt.json)

保留第 3 节的尺度、格点和 \(e_i\)。令 \(\Gamma_{\rm an}\) 为 \(\partial I\) 上所有相对开实解析面片之并。置
\[
 f_i=\operatorname{cap}(\Gamma_{\rm an}\cap B_6(i)),\qquad
 s_i=f_i+L^2 f_i^2.
\]
非紧集的容量取紧子集容量的上确界，不先取闭包。若
\[
 L\max_i e_i+\|s\|_{\ell^{3/2}}+
                     \frac{\sum_i s_i}{\operatorname{cap}(\bar I)}<c,   \tag{9}
\]
则对每个实方向同测比较体必等于 \(I\)。这里只限制参考体，比较体允许相交、非凸、任意共振。

**分开两类压力。** 假设存在不同的比较体 \(O\)。在 \(q\ne0\) 的壁点，将邻近外侧位于 \(W\) 的部分记为隐藏部分，压力 \(q_h\)，其余压力 \(q_v=q-q_h\)。\(q_v\ne0\) 的点必在 \(\Gamma_{\rm an}\)。确实，无界非零分支中从无穷远出发的路径不可能首次撞上 \(\partial O\)，否则公共无界外域两场相同给零值。于是每个这类壁点的一整个局部外侧在公共无界外域中。该点不在 \(O\) 内，若落在 \(\partial O\) 上则单侧包含迫同切平面，与[可达相切排除 bc4270826eed634a](index.html#bc4270826eed634a) 矛盾。在 \(O\) 外则另一场提供解析延拓，实部或虚部法导非零，隐函数定理给解析开片。

保持第 3 节的 \(A,A_i,D_i\)，另记 \(U_i=\|U\|_{L^2(B_{10}(i))}\)，体内补零。第 3.1 节全部恒等式都不依赖压力是否全部隐藏。对 \(q_h\) 用原来的 \(w\) 做 (7) 的测试，对 \(q_v\) 用完整补零 \(U\) 做同样测试。第二次的平衡势只需对可见非零点集与六球相交部分中的任意紧子集使用，再以表面测度内正则性取上确界。因此
\[
 \int_{\partial I\cap B_6(i)}|q_h|\le C e_i A_i,\qquad
 \int_{\partial I\cap B_6(i)}|q_v|\le C f_i U_i.
\]
两种 Newton 核测试分别给 \(C A_i,C U_i\)。在修正场中仍用全部 \(q\)。设置
\[
 b_i=e_i A_i+f_i U_i,\qquad t_i=e_i A_i^2+f_i U_i^2 .
\]
层势的 \(L^2\) 和过渡区 \(C^2\) 仍为 \(O(b_i)\)。\(H^1\) 平方估计要分开两层，各用自身共轭测试，不使 \(U_i\) 与 \(e_i A_i\) 相乘。每一层密度有界，势在光滑壁上连续，且局部属 \(H^1\)，后者也可由源在 \(H^{-1}\) 和局部椭圆正则性得到。截断代价受 \(b_i^2\le16 t_i\) 控制，故差的 \(H^1\) 平方至多 \(Ct_i\)。其余图间拼接和光滑混合项不变。由 (8) 的证明
\[
 A\le C\sum_i [ L b_i(D_i+b_i)+t_i].
\]
Young 不等式以任意小的系数付出 \(\sum D_i^2\)，再用 (6) 和 (9) 的第一项吸收 \(A_i^2\) 的贡献，留下
\[
                            A\le C\sum_i s_i U_i^2.                     \tag{10}
\]

**控制外部幅度。** \(v=e^{-id\cdot x}U\) 在体内补零，令 \(m\) 是其在 \(B_{3L}\) 上的平均。由 (6)、缩放 Sobolev–Poincaré 和容量变分式，
\[
 \|v-m\|_{L^6(B_{3L})}^2\le C A,\qquad
                 |m|^2\operatorname{cap}(\bar I)\le C A.
\]
第二式用 \(m-v\) 乘在 \(B_{2L}\) 上为一、支于 \(B_{3L}\) 的截断，截断导数 \(O(L^{-1})\)。此连续函数在 \(\bar I\) 上为 \(m\)，取模和光滑逼近即可。各十球上的 \(L^2\) 余项平方组成一列，三次方求和至多为全球 \(L^6\) 范数六次方的常数倍。故 Hölder 给
\[
 \sum_i s_i U_i^2\le C\left(\|s\|_{\ell^{3/2}}+
                    \frac{\sum_i s_i}{\operatorname{cap}(\bar I)}\right)A.
\]
结合 (10) 与 \(A>0\) 得矛盾。特别地，无实解析开片的参考体只需 (4)。若整壁解析，本节的容量比一项通常不能小，不能把 (4) 单独用于任意横交体。

## 5　几何例子和适用边界

**总容量可增长。** 这是[第 2 节事实](../../experiments/danus/signed-runs/round66-positive-local/5983fd8383d8f614.md)中的例子。令 \(L\) 增大，在 \(B_{L/2}\) 内放间距 40 的三维格阵，共 \(\asymp L^3\) 个点，每点带半径 \(\delta/L\) 的实心球。沿格边生成树连接极细实心管，并在球管接缝外圆整。每个构型只用有限线段，横截面对数截断使其某个管状邻域总容量小于 \(\delta/L\)。圆整可限在球半径翻倍后的并与该邻域中，保留原球。树形体及外域均连通。每个八球至多碰一颗加倍球，故 \(e_i\le3\delta/L\)。在原球面上均摊概率电荷，自能项 \(O((\delta L^2)^{-1})\)，交叉项按格距 \(j\) 计 \(O(j^2)\) 个邻居，合计 \(O(L^{-1})\)。因此 \(\operatorname{cap}(\bar I)\ge c_\delta L\)。这允许很多散射区域在三维中稠密分布，并非只把一个小体或一条细管拉远。

**解析部分本身的容量也可增长。** 以下是书面推论，未单独送审。上一构型为光滑壁，在每颗小球未动的面上指定一个半径 \(\gamma/L^2\) 的闭球面小帽，取其内部为保留的解析片。可用任意小光滑变形保留这些帽，令其余壁上无解析开片。具体说，在保留帽外的局部图上，解析函数必在某个较小有理闭盘上满足某整数 \(M\) 给出的全部导数界 \(M^{|\alpha|+1}|\alpha|!\)。取预先有限个线性坐标图覆盖原壁，限制足够小的法向扰动以保持在缩小图上仍为图。对每个闭盘及 \(M\)，要求此界的集合在光滑图拓扑下闭且无内点。扰动可选在闭盘内任意小开集，保持给定有限阶范数任意小而破坏更高阶导数界，再转回法向图。此处仅枚举避开该图内保留帽投影的闭盘。每个帽外的开片都含这样一个盘。由在帽上为零的光滑扰动闭子空间中的 Baire 定理可同时避免所有这些集合。因而解析开片限在保留帽内。扰动对每个有限构型可小到保留半径减半的原球、容量和连通性所需的上述包含。

此时 \(f_i\le C\gamma/L^2\)，故 \(\|s\|_{\ell^{3/2}}\le C(\gamma+\gamma^2)\)，\(\sum_i s_i\le C(\gamma+\gamma^2)L\)。先取 \(\delta\) 足够小，再取 \(\gamma\) 足够小，(9) 成立。反过来在每帽的半帽内均匀分配总概率的相同比例，单帽归一自能至多 \(C L^2/\gamma\)，由小帽与平面盘的一致双 Lipschitz 比较即得。分摊后的总能至多 \(C(1+1/\gamma)/L\)，故解析部分的总容量也至少 \(c_\gamma L\)。

**边界。** 这里没有给出普适常数的数值。容量小量以波长为单位，还须乘参考体半径。第 3 节依赖实方向的出射消去，未排除一般复方向。第 4 节没有解决整壁解析或解析部分容量占比大的交叉对。前三个原生结论及第 4 节的证据按各节链接区分，本稿没有新增 Lean 内核证明。
