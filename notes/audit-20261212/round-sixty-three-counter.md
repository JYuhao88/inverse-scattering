# 第六十三轮　原子角谱的流、两列值比与低阶辐射代价

[第六十轮的方向判别](round-sixty-projective.md) · [第六十一轮的任意多壁模型](round-sixty-one-counter.md) · [完整拼接](round-thirty-eight-assembly.md) · [第六十一轮高重数判据](round-sixty-one-positive.md)

## 1　哪些反例路线受到限制

固定 \(k>0\)。取非空有界光滑连通声软体，外域连通。令
\[
 p(x)=\int_{S^2} e^{ik\nu\cdot x}d\mu(\nu),\quad U=p+s,\qquad
 s(r\omega)=\frac{e^{ikr}}r A(\omega)+O(r^{-2}).
\]
角谱 \(\mu\) 是有限复测度，总场满足外域 Helmholtz 方程及零 Dirichlet 迹，修正项满足 Sommerfeld 出射条件。原题取 \(\mu=\delta_d\)，要求同一束入射对两体产生完全相同的复远场。

本轮从一张壁的正向总场和共轭总场提取两列入射 \(p,g\)。当两体同测时分别使用同一个 \(p\) 和同一个 \(g\)。写
\[
 W=p\nabla g-g\nabla p,\qquad J=iW\times\overline W .
\]
这是实向量。在 \(p\ne0\) 处，\(J=0\) 等价于复值比 \(g/p\) 的实微分秩至多一。两列作常系数可逆复变换时 \(J\) 乘变换行列式的模平方。

* **精确入射。** 保留一枚单位原子，再加任意无原子角测度，包括奇异连续测度。只要 \(A\not\equiv0\)，每个非空开集上的 \(J\) 必张成至少二维，且包含 \(d^\perp\)。更一般地，允许任意多个原子，由原子部分的流给出全部必须出现的横向平面。这排除了用两列值比处处退化的真实双壁容纳上述单原子。纯单波下 \(d^\perp\) 的包含早见[第六十轮](round-sixty-projective.md)，新增的是平方平均的精确值和一般角测度。
* **极限稳定维数。** 若值比处处退化的二维整入射空间，重选基后局部收敛到含真行波的二维空间，且极限列均有界，则极限的微分稳定维数必为二。去掉有界性后，唯一能留下稳定维数一的情形是另一列为该行波乘一个非仿射横向实谐函数再作常数换基。这个抽象例子没有实现物理散射。
* **定量代价。** 无旋转或分离变量假设。在 \(J\equiv0\) 的构造中，若角谱以距离 \(\delta\) 逼近真行波且 \(k\|A\|_2\) 有界，则非零辐射归一化后的能量必须离开所有次数至 \(o(\delta^{-1/3})\) 的球谐。反过来，固定低频带若保持正比例能量，\(k\|A\|_2\gtrsim\delta^{-1/2}\)。这两条包含非分离构造。没有从任意同测推出 \(J=0\)。

### 物理两列

设 \(q=\partial_\nu U\)，法向从实体指向外域。\(S^\pm\) 的核为 \(e^{\pm ik|x-y|}/(4\pi|x-y|)\)。总场内补零，在分布意义下 \((\Delta+k^2)U=q\,dS\)，故
\[
 s=-S^+q\ \text{于外域},\qquad p=S^+q\ \text{于内域},\qquad
 A(\omega)=-\frac1{4\pi}\int e^{-ik\omega\cdot y}q(y)\,dS_y .
\]
记 \(ds=dS/(4\pi)\)，\(C(\omega)=\overline{A(-\omega)}\)，则
\[
 g=\bar p+h,\qquad h=(S^+-S^-)\bar q=-2ik\int e^{ik\omega\cdot x} C(\omega)\,ds.
\]
所以 \(g=S^+\bar q\) 于内域，外域共轭总场为 \(g-S^+\bar q\)。这一步把共轭时翻转的辐射条件改回出射。\(p,g\) 是两列内场的整延拓。此后对 \(J\) 所作的远区积分都用这份延拓。

在完整二重拼接中，真实匹配总场的实、虚部若张满实拼接空间，则这两列生成全部入射。即便只知道两列在某内开片属于一个 \(J=0\) 的二维空间，行列式变换律仍给 \(J=0\)，包括列相关情形。更高重数下需针对实际列对检验，不能从任意两列退化推出排除。

## 2　精确原子流公式

[Danus 事实 25a159f370b7a99c](../../experiments/danus/signed-runs/round63-counter/25a159f370b7a99c.md) · [核验 8f8f32175808ed43](../../experiments/danus/signed-runs/round63-counter/receipt.json) · [独立文字复核](../../experiments/danus/signed-runs/round63-counter/verification.json)

取原子部分
\[
 P=\sum_\nu c_\nu e^{ik\nu\cdot x},\quad Q=\nabla P/(ik),\quad
 D=\Re(\bar P Q).
\]
这里 \(D\) 表示流向量。定义
\[
 L(x,\omega)=D(x)\times\left[C(\omega)(Q-\omega P)
      +A(\omega)(\bar Q+\omega\bar P)\right]
   =\sum_\xi L_\xi(\omega)e^{ik\xi\cdot x}.
\]
不同乘积给出相同向量频率时须先合并。由于 \(\sum|c_\nu|<\infty\)，全级数一致绝对收敛。用未归一的 \(dS\)，对每个实 \(a\)
\[
 \lim_{R\to\infty}\frac1R\int_{B_R}(a\cdot J)^2 dx
   =8k^4\int_{S^2}\sum_\xi |a\cdot L_\xi(\omega)|^2\,dS.                 \tag{1}
\]
若 \(A\not\equiv0\)，右端的核恰为满足 \(a\times D(x)=0\) 对所有 \(x\) 成立的向量。故每个非零 \(D(x)\) 对应的 \(D(x)^\perp\) 都包含在任何内开片上 \(J\) 的实张成空间中。特别地，若有两个不共线的流向量，就得到满三维。若 \(D\equiv0\)，则 \(P\) 旋转一个常相位后为实函数，包括 \(P=0\)，即所有相反方向的原子系数在同一次旋相后共轭配对。相反配对并不保证匹配。

**证明。** 令 \(u\) 为 \(p-P\) 或其任一一阶偏导。它由无原子有限测度得到，有
\[
 \frac1R\int_1^R\int_{S^2}|u(r\omega)|^2\,dS\,dr\to0 .
\]
事实上双重测度积分核是 \(4\pi\,\mathrm{sinc}(kr|\nu-\nu'|)\)，其极限除对角外为零，对角的总变差乘积测度为零。先支配收敛再径向平均。全部入射项及一阶导数一致有界。

由外域表示，
\[
 h=\frac{e^{-ikr}\bar A-e^{ikr}C}r+O(r^{-2}),\qquad
 \nabla h=-ik\omega\frac{e^{-ikr}\bar A+e^{ikr}C}r+O(r^{-2}).
\]
写 \(W=X+iY=-2ik\Re(\bar p\nabla p/(ik))+p\nabla h-h\nabla p\)，则 \(J=2X\times Y\)。关键是第一项纯虚，故 \(X=O(1/r)\)。在 \(rJ\) 中，把入射及其一阶导数换成原子部分的误差按前述平方平均趋零。此时 \(rX\) 的主项为
\[
 \Re\{ik[e^{ikr}C(Q-\omega P)-e^{-ikr}\bar A(Q+\omega P)]\}.
\]
把第二项置于实部内共轭，得到
\(rJ=-4k^2\Im(e^{ikr} L(r\omega,\omega))+o(1)\)，余项指同一平方平均。
除去可数个零面积球截面，对不同 \(\xi\) 的径频 \(k(1+\xi\cdot\omega)\) 非零且模不同。径向正余弦平均、一致绝对收敛及角向支配收敛给出 (1)。

若右端为零，连续性给出对所有 \(\omega,x\) 成立的 \(a\cdot L=0\)。假如 \(b=a\times D\ne0\) 于某小球，则 \(P\ne0\) 且 \(b\cdot Q/P=i\beta\) 为纯虚。于是
\[
      (i\beta-b\cdot\omega)(CP-A\bar P)=0 .
\]
第一因子在稠密方向上非零。选一个 \(A\ne0\) 的方向，便迫使整个小球上 \(P\) 的相位模 \(\pi\) 恒定，违反 \(D\ne0\)。反向直接代入。实解析性把开片上的线性消失传到全空间。\(D\equiv0\) 的定相描述同样先在一个 \(P\ne0\) 的小球成立再整体延拓，球面有限测度唯一性由所有多项式矩得到。

只有一个单位原子时 \(D=d\)，\(L=(d\times\omega)(-Ce^{ikd\cdot x}+Ae^{-ikd\cdot x})\)。式 (1) 简化为
\[
 \boxed{\displaystyle 16 k^4\int_{S^2}|A(\omega)|^2
                    |a\cdot(d\times\omega)|^2\,dS.}                   \tag{2}
\]
若 \(\mu=\delta_d\)，零辐射将由 Rellich 和外域连通迫使总场等于从不为零的行波，故不可能。叠加任意无原子修正时没有直接沿用这一结论。还要区分平方平均的核与开片上 \(J\) 的湮灭子，某分量的平方平均为零时它仍可能处处不恒零。

## 3　所有退化二列极限的分类

[Danus 事实 01984069519b71b3](../../experiments/danus/signed-runs/round63-counter-limit/01984069519b71b3.md) · [核验 f1e346818b61cb2a](../../experiments/danus/signed-runs/round63-counter-limit/receipt.json) · [独立文字复核](../../experiments/danus/signed-runs/round63-counter-limit/verification.json)

本节 \(p=e^{ikd\cdot x}\)，另一列 \(f\) 是全实空间任意 Helmholtz 解，不设增长界。\(p,f\) 的 \(J\) 在任一非空开集上恒零，当且仅当有以下形式之一，常数允许复数。
\[
 \begin{array}{ll}
 \text{(i)}& f=A_0 p+B_0 e^{ike\cdot x},\quad e\in S^2\text{ 实},\\
 \text{(ii)}& f=p(A_0+B_0 H),\quad H\text{ 为全空间实调和函数},\quad \partial_d H=0.
 \end{array}
\]
若两列独立，最大共同偏导不变子空间的复维数为二，唯一例外是 (ii) 中 \(H\) 非仿射，此时维数为一。后者必有 \(f\) 无界，例如取横向正交坐标 \(x_1,x_2\)，令 \(H=x_1^2-x_2^2\)。

**从局部弧长到整调和函数。** 写 \(u=f/p\)，则
\[
 \Delta u+2ik\partial_d u=0,\qquad W=p^2\nabla u.
\]
实解析恒等式给 \(u\) 的实微分秩处处至多一。排除常值后，秩一点开稠密。在每个正则片用像曲线弧长写 \(u=\gamma(g)\)，其中 \(g\) 为实解析实函数，\(|\gamma'|=1\)，\(\gamma''=i\kappa\gamma'\)。分取切向和法向分量得
\[
 \Delta g=0,\qquad \partial_d g=F(g)|\nabla g|^2,\qquad
 F=-\kappa/(2k).                                                     \tag{3}
\]
全空间实解析函数 \(E=|\nabla u|^2\) 在每个正则片上满足
\(\Delta^n E=2^n|\nabla^{n+1}g|^2\ge0\)。
这里张量用有序指标。由稠密性和连续性得到全局非负，不靠把局部不等式直接解析延拓。

取一个正则中心 \(x_0\)，记 \(M_j(R)\) 为 \(\Delta^j E\) 的半径 \(R\) 球面平均。由
\((R^2 M_j')'=R^2 M_{j+1}\)
逐次积分得
\[
 M_0(R)\ge R^{2n}\Delta^n E(x_0)/(2n+1)! .
\]
故该处 \(g\) 的 \(n+1\) 次 Taylor 项在复增量 \(h\) 处不超过
\[
 |h|^{n+1}\frac{\sqrt{(2n+1)!M_0(R)}}{2^{n/2}R^n(n+1)!}.
\]
半径 \(R\) 任大，级数在每个紧集正规收敛，给出一个全局实谐函数 \(g\)。由恒等式得 \(E=|\nabla g|^2, dg\wedge du=0\) 全局成立，故所有正则片上可用这个 \(g\) 重写单位速参数。不需要各片的 \(F\) 已经单值拼接。

**排除变速的纵向导数。** 设 \(v=\partial_d g\)。若某一正则点 \(x_1\) 满足 \(v=0\)，其 \(g\) 值为 \(c\)，则该图上 \(F(c)=0\)。沿 \(x_1+td\) 令 \(a(t)=|\nabla g|^2\)。由 (3) 的常微分方程唯一性，\(g=c\) 沿短线段成立。对 (3) 空间微分得 \(a'=2F'(c)a^2\) 在短线段成立，这个等式延到整条实线。倒数公式及 \(a(0)>0\) 迫 \(F'(c)=0\)。故 \(v,\nabla v\) 在局部正则水平面 \(g=c\) 同时为零，由调和 Cauchy 唯一性 \(v\equiv0\)。

若 \(v\not\equiv0\) 有零点，则从某个非零点取到闭零集的最近距离球，在接触处用 Hopf 引理得一个正则的 \(v=0\) 片。其上只能有 \(g\) 的临界点，因而 \(g\) 为常数且法导为零，与 Cauchy 唯一性矛盾。于是非零情形 \(v\) 无零点，定号调和函数必常数。此时 \(|\nabla g|^2\) 沿 \(d\) 不变，\(g\) 沿该向线性变化，由 (3) 知 \(F\) 在小区间为常数，故梯度模局部恒定，调和梯度恒等式迫 \(g=c+w\cdot x\)。一维方程给出 (i)，
\(e=d-2(d\cdot w)w/|w|^2\)。
若 \(v\equiv0\)，则 \(\gamma''=0\)，得到 (ii)。反向直接代入。非仿射 \(H\) 若仍有全空间二列微分稳定，就须 \(\nabla H=b+cH\)，系数由实性取实。取散度给 \(c\cdot b+|c|^2H=0\)，于是 \(c=0\)，矛盾。

**近行波的两种结论。** 一是任何 \(J=0\) 的二维整场空间，若选基后在全空间各紧集以 \(C^1\) 收敛到独立二列 \(p,f\)，则极限具有以上分类。这里未主张稳定维数连续。二是若 \(\mu_n\to\delta_d\) 弱星且总变差一致有界，写 \(b_n=1+\|A_n\|_2\)。只要 \(J_n/b_n^2\to0\) 在某固定开片按分布成立，就有 \(A_n/b_n\rightharpoonup0\) 于 \(L^2\)。事实上任取子列使 \(1/b_n\to c\) 且 \(A_n/b_n\rightharpoonup A_*\)，则 \(p_n,g_n/b_n\) 局部 \(C^1\) 收敛到 \(p,c\bar p-2ik\int e^{ik\nu\cdot x}\overline{A_*(-\nu)}ds\)。后列全局有界，由分类和有限角测度唯一性，其绝对连续部分只能为零。各提取极限均如此。若辐射范数趋零，这个定性结论本身不约束归一化能量比例。

## 4　角谱逼近时，低阶能量必须怎样变化

[Danus 事实 4b352ae1902042da](../../experiments/danus/signed-runs/round63-counter-band/4b352ae1902042da.md) · [核验 f963e92fc7ee2b14](../../experiments/danus/signed-runs/round63-counter-band/receipt.json) · [独立文字复核](../../experiments/danus/signed-runs/round63-counter-band/verification.json)

把长度乘 \(k\) 后取 \(k=1\)，此时远幅为原来的 \(kA\)。球面均用 \(ds\)。令 \(a=\|A\|_2>0\)，\(p_0=e^{id\cdot x}\)，并设
\[
 \delta=\sup_{\|f\|_\infty+\operatorname{Lip}(f)\le1}
       \left|\int f\,d\mu-f(d)\right|.
\]
这里取复值测试，球上用弦距离。令 \(\Pi_M\) 为次数不超过 \(M\) 的球谐投影，向量逐分量处理。存在数值常数 \(c>0\)，对所有 \(R\ge1,\ \delta R\le1\) 有
\[
 \frac{\|\Pi_{\lfloor cR\rfloor}[(d\times\nu)C]\|_2}{a}
 \lesssim \frac{1+a}{\sqrt R}+\delta R+
              \frac{\|J\|_{L^2(B_R)}}{\sqrt R\, a}.                    \tag{4}
\]
若某开片上 \(J=0\)，则对任何整数 \(M\ge0\)
\[
 \boxed{\displaystyle
 \frac{\|\Pi_M A\|_2^2}{a^2}\lesssim (M+1)[\delta(1+a)^2]^{1/3}.}       \tag{5}
\]
常数与几何、角谱总变差、频带、入射方向均无关。只在同一次试验里把所有位置和角谱取在同一坐标系。平移原点会改变远幅相位及低阶投影。

### 4.1　线性项与二次项

写 \(\mathcal E f=\int e^{i\nu\cdot x}f(\nu)ds,\ h=-2i\mathcal E C,\ H=|h|+|\nabla h|\)。令
\(D_p=\Re(\bar p\nabla p/i),\ T=p\nabla h-h\nabla p\)，则
\[
 J=4D_p\times\Re T+2\Re T\times\Im T.
\]
在 \(B_R\) 内，对指数及其空间导数使用定义 \(\delta\) 的测试，得到
\(|p-p_0|+|\nabla p-\nabla p_0|\lesssim\delta R\)，故入射和梯度一致有界且 \(D_p=d+O(\delta R)\)。置 \(Z=(d\times\nu)C\)，便有
\[
 |J-8\Re(p_0\mathcal E Z)|\lesssim \delta R\,H+H^2.
\]
用到两个初等估计
\[
 \|H\|_{L^2(B_R)}\lesssim\sqrt R\,a,\qquad
 \|H\|_{L^4(\mathbb R^3)}\lesssim a .
\]
第一个用光滑紧支截断 \(\chi(x/R)\) 放大球内积分。球上核 \(R^3\widehat\chi(R(\nu-\omega))\) 的绝对值对任一变量积分为 \(O(R)\)，因为球帽面积为半径平方量级，变换快速衰减。第二个把球分成固定有限个小片，使同一片内 \(|\nu+\omega|\ge1\)。若 \(f\) 支撑在一片，卷积 \(f\,ds*f\,ds\) 的 \(L^2\) 范数不超过常数乘 \(\|f\|_2^2\)。对任意 \(L^2\) 测试在两球上作 Cauchy 即可，因为 \(ds*ds\) 在 \(0<|y|<2\) 的密度为 \(1/(8\pi |y|)\)，在 \(|y|\ge1\) 有界。该密度来自独立均匀方向的点积在 \([-1,1]\) 均匀。由 Plancherel 作用于 \((\mathcal E f)^2\) 后分片求和，得到第四次方估计。两项论证对一阶空间导数都只多有界角乘子。于是
\[
 \|\Re(p_0\mathcal E Z)\|_{L^2(B_R)}
 \lesssim\|J\|_{L^2(B_R)}+\delta R\sqrt R\,a+a^2.                     \tag{6}
\]

### 4.2　相切频球上交叉项不损失一阶半径

另取非负非零、光滑径向且支于三分之一球的 \(\psi\)，置 \(\chi=\psi*\psi\)。它支于单位球，\(\widehat\chi\ge0\) 在原点附近严格正。主项 \(\int\chi(x/R)|\mathcal E Z|^2 dx\) 的核是
\[
 K_R(\nu,\omega)=R^3\widehat\chi(R(\nu-\omega)).
\]
该算子半正定，只依赖 \(\nu\cdot\omega\)，故与球面 Laplacian 对易，不同次数间无交叉。其常数特征值至少 \(c_1R\)，只积分半径 \(c_2/R\) 的球帽即可。对 \(f=\Pi_L f\)，二次型等于该特征值乘 \(\|f\|_2^2\)，减去
\[
 \frac12\iint K_R|f(\nu)-f(\omega)|^2 ds_\nu ds_\omega
       \lesssim R^{-1}\|\nabla_S f\|_2^2.
\]
固定两方向夹角 \(\theta\) 后绕原点作均匀整体旋转。沿最短球面测地线用 Cauchy，旋转后的每一点分布均匀，故差平方的平均至多 \(\theta^2\|\nabla_S f\|_2^2\)。核乘 \(\theta^2\) 的单边积分为 \(O(1/R)\)。再用 \(\|\nabla_S f\|_2^2\le L(L+1)\|f\|_2^2\)，取足够小的 \(c\)，主项至少是 \(c_3 R\|\Pi_{\lfloor cR\rfloor}Z\|_2^2\)。

交叉项 \(\int\chi(x/R)p_0^2\mathcal E Z\cdot\mathcal E Z\,dx\) 的核自变量变为 \(R(2d+\nu+\omega)\)。关键在于
\[
 |d\times\nu|\,|d\times\omega|
 \le 2+d\cdot\nu+d\cdot\omega\le|2d+\nu+\omega|.
\]
带权核的绝对值从而至多为常数乘 \(R^2(1+R|2d+\nu+\omega|)^{-4}\)，对任一变量积分为 \(O(1)\)。中心不在球面时，半径 \(s\) 的球在球面上的截集仍包含于半径 \(2s\) 的球帽。于是交叉项至多 \(O(a^2)\)。展开实部的平方范数，再用 (6)，即得 (4)。

### 4.3　移去两极的零权重

若 \(J\equiv0\)，由 (2) 知 \(\delta>0\)。设 \(\epsilon=[\delta(1+a)^2]^{1/3}\)。只需处理 \((M+1)\epsilon\) 足够小的情形。取
\[
 R=(1+a)^2/\epsilon^2,\qquad L=\lfloor cR\rfloor,\qquad
 N=\lceil(M+1)/\epsilon\rceil .
\]
此时 \(\delta R=\epsilon\)，\(M+2N\le L\)，且 \(\|\Pi_L Z\|_2\lesssim\epsilon a\)。设 \(f=\Pi_M f\) 且 \(\|f\|_2=1\)，令 \(t=d\cdot\nu\)，则
\[
 f=t^{2N}f+(d\times\nu)\cdot
       \left[(d\times\nu) f\sum_{j=0}^{N-1}t^{2j}\right].
\]
加法公式给 \(\|f\|_\infty\le M+1\)，首项范数至多 \((M+1)/\sqrt{4N+1}\)。方括号内向量次数至多 \(M+2N-1\)，范数至多 \(\sqrt N\)，因为
\(\sqrt{1-t^2}\sum t^{2j}\le\min(N\sqrt{1-t^2},1/\sqrt{1-t^2})\)。
与 \(C\) 配对并除以 \(a\)，上界为常数乘 \((M+1)/\sqrt N+\epsilon\sqrt N\)。取上确界并平方，利用共轭反足变换保持低阶范数，就有 (5)。

## 5　附加推论和反向检验

以下三条为纸笔推论，未单独送审。

1. **固定半径下的壁源代价。** 在缩放后的固定球 \(B_b\) 内放置实体。若 \(J=0,\ 0<a\le a_0\)，则在 \(\delta\) 足够小时
   \[
    \frac{\|q\|_{L^1(\partial D)}}{4\pi a}
       \ge \exp\!\left(c\,\delta^{-1/3}\log(1/\delta)\right)
   \]
   其中 \(c>0\) 可依赖 \(b,a_0\)。取 \(M=\lfloor c_0\delta^{-1/3}\rfloor\)，\(c_0>0\) 充分小，由 (5) 高于 \(M\) 的远幅范数至少 \(a/2\)。直接截断远幅积分中实相位指数的 Taylor 多项式，所得次数至多 \(M\)，在单位球面上的余项模至多 \(b^{M+1}/(M+1)!\)。故比值至少 \((M+1)!/(2b^{M+1})\)。这里只得到相对辐射的代价，没有假设任意壁都存在法导总变差上界。
2. **此前的角向二重态不能靠平移制造有界的稳定一维极限。** [第六十一轮](round-sixty-one-counter.md)的余弦和正弦入射列取同一径向因子，轴为 \(x_1=-R,x_2=0\)。把同样的非零常系数同时作用到两列，仍有 \(F_{\sin}/F_{\cos}=x_2/(R+x_1)\)。若 \(F_{\cos}\to p\) 且 \(R\to\infty\)，则 \(R F_{\sin}\to x_2p\) 在紧集成立。所得张成空间含平面波，但二列全部微分稳定。仅改动角谱的纬向背景不改变这个比值。第 3 节把这一障碍扩大到不限轴、无分离变量假设的有界二列极限。
3. **未闭合的分支。** 真单波下第二列恰为 \(g=\bar p+h\)，其中 \(h\) 是非零光滑角谱的 Herglotz 波。两列均有界。若 \(m=2,r_{\rm st}=1\) 的真实匹配存在，\(J\) 的张成维数已知至少二，故本文 \(J=0\) 时的代价不能自动代入。一般有界两列即使含一个行波也可以满足这个非退化性，例如抽象空间 \({\rm span}\{p,\bar p+\mathrm{sinc}(k|x|)\}\) 的微分稳定维数恰一。由角谱唯一性，第二列的偏导有非常数的连续密度，无法由这两列线性组合恢复。这个空间没有指定任一真实壁的零迹、出射匹配或光学定理，不能当作物理反例。

**审查边界。** 三份原生 Danus 提案各有一次独立 AI 文字审查及成功回执，见各节链接。未对 PDE 步骤作 Lean 内核形式化。第 2 节用的是平方平均精确极限，第 3 节用的是整场局部极限，第 4 节的结论则要求给定角谱距离或相应实球内范数。三种极限不能互换。
