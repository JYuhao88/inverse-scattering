# 第六十三轮　两壁压力的相位分布与强散射二重对照

[最初的单壁通量公式](flux.md) · [完整拼接](round-thirty-eight-assembly.md) · [第 41 轮正定二择](round-forty-one-cross.md) · [第 62 轮强散射困难](round-sixty-two-disk.md)

**本轮所得。** 若一束真实平面波在两个不同障碍物上同测，两列实模态的壁法导在每张整壁上都要有一定量的切向相位变化。下界来自远幅的横向展宽或外部 Dirichlet 问题的辐射能量。未知物理系数可以任意病态，两相可以强烈失衡。用任意正交基测量这一变化仍有定量下界。把相位流推到角度圆周，还可限制极限压力相位分布。

构造一族严格凸解析双壁检验这种排除。旧通量协方差矩阵严格正，室内的强散射不等式也严格成立，且两壁可以没有任何共同对称。新检验仍排除了所有实方向。这一族是夹层及其真实层势的例子，没有产生原题中的同测平面波。尚未证明实方向稳定线必违反新检验。

## 1　两相真正受到什么限制

固定 \(k>0\) 和实单位 \(d\)。三维非空有界连通光滑域 \(D_1,D_2\) 各自外域连通，入射都为 \(e^{ikd\cdot x}\)，总场整壁零 Dirichlet，散射修正 Sommerfeld 出射，远幅以 \(e^{ik|x|}/|x|\) 归一。假设完整复远场相同。

给定实欧氏空间 \(E\) 和两张壁的光滑实密度线性映射 \(q_i\)。要求存在同一对线性独立向量 \(u_0,v_0\in E\)，使 \(q_i(u_0)+i q_i(v_0)\) 恰为该次实验两个总场各自的法导。法向 \(n\) 从实体指向流体。

* 严格嵌套 \(I\Subset O\) 时可取连通夹层 \(Q=O\setminus\bar I\) 在 \(k^2\) 的整个实 Dirichlet 本征空间。Rellich 和外域延拓把内体总场的夹层限制送到此空间的复化，并给出外壁法导。若某一实相在任一开片的值与法导同时为零，则唯一延拓及无穷远射线上的入射振荡给出矛盾。任一非零实模态也不能在整块开片上有零法导。
* 横交或接触时可以用第 38 轮完整拼接的实空间，须先按该定理处理它排除的几何。任意取不同室的独立法导不保证存在共同 \(u_0,v_0\)。

在任一整壁 \(\Gamma\) 省略下标，定义实对称三阶方阵
\[
 L(u,v)=\int_\Gamma\operatorname{sym}\{n\otimes
      (q(u)\nabla_\Gamma q(v)-q(v)\nabla_\Gamma q(u))\}\,dS ,
 \qquad \operatorname{sym}A=(A+A^t)/2.
\]
它关于 \(u,v\) 交替，且无迹。写 \(B_w\) 为 \(q(w)\) 的负出射单层远幅，即
\[
 B_w(\omega)=-\frac1{4\pi}\int_\Gamma e^{-ik\omega\cdot x}q(w)(x)\,dS_x .
\]
设 \(G\) 把外域出射解的 Dirichlet 值送到远幅。对实单位 \(b\)，定义 \(E\) 上的实二次型
\[
 W_b(w)=k^3\int_{S^2}(b\cdot\omega)^2|B_w|^2\,dS_\omega,\qquad
 E_b(w)=k\int_{S^2}|G((b\cdot n)q(w))|^2\,dS_\omega .
\]
对每个 \(b\)，可自由选取两壁这四个形式的任意凸组合 \(H_b\)。设
\[
 \beta=\inf_{|b|=1}\sqrt{\lambda_1(H_b)\lambda_2(H_b)}
\]
特征值由小到大。若一壁的 \(w\mapsto B_w\) 单射且相应 \(W_b\) 权重一致为正，或一壁每个非零实模态均不在任一开片上有零法导且相应 \(E_b\) 权重一致为正，则 \(\beta>0\)。前者因赤道零测，后者因 \(b\cdot n\) 在某支撑点附近非零，外 Dirichlet 辐射零由 Rellich 迫使数据零。两情形再用球面紧性即可。后者覆盖辐射映射奇异的严格嵌套情形。

**判据。** 令 \(\Pi=\operatorname{span}(u_0,v_0)\)，取与此顺序同向的任意正交规范基 \(u,v\)。在两张整壁上都必须对一切 \(b\perp d\) 满足
\[
 b^t L(u,v)b\ge 2\sqrt{\det(H_b|_\Pi)}\ge 2\beta . \tag{1}
\]
甚至可以先对任意有限份横向 \(b\) 加概率权，在左侧取平均，在右侧**取平均矩阵的行列式**再开方。特别地，每张壁都满足
\[
 \max_{u,v\text{ 正交规范}}\|L(u,v)\|_F\ \ge 2\sqrt6\,\beta . \tag{2}
\]
完整重数二时，任意规范基所算 \(L\) 至多差一个符号。还可不规范化，直接用某两个实基的 \(L\) 检验 (1) 第一式中的绝对值与同一基下的行列式，因两边同乘换基行列式的绝对值。

**证明。** 在任一壁令 \(q_c=q(u_0)+i q(v_0)\)，实际总场为 \(U\)、远幅为 \(A\)。由内外 Green 表示 \(A=B_{u_0}+iB_{v_0}\)。当 \(b\perp d\) 时 \(\partial_b U\) 纯出射，壁值为 \((b\cdot n)q_c\)，出射远幅为 \(ik(b\cdot\omega)A\)。壁上 Hessian 的切法分量和法法分量给法导
\[
 b_{\rm tan}\cdot\nabla_\Gamma q_c-(\operatorname{div}_\Gamma n)(b\cdot n)q_c.
\]
出射 Green 通量因而给出
\[
 b^tL(u_0,v_0)b
 =k^3\int (b\cdot\omega)^2|A|^2
 =k\int |G((b\cdot n)q_c)|^2.
\]
首个辐射能量等于 \(W_b(u_0)+W_b(v_0)\)，因为实密度有 \(B_w(-\omega)=\overline{B_w(\omega)}\)，权重为偶。后一个恰为 \(E_b(u_0)+E_b(v_0)\)。确切地说，实数据 \(f,g\) 满足 \(\int\overline{Gf}Gg\in\mathbb R\)。由通量极化，此配对是 \(f\) 与 \((\Lambda^+-(\Lambda^+)^*)g/(2ik)\) 的配对，\(\Lambda^+\) 为同法向出射 DtN。两个出射解间的不带共轭 Green 公式给出 \(\Lambda^+\) 的转置对称性，故这个虚部算子保实。

写 \([u_0,v_0]=[u,v]C\)，\(\det C>0\)。同一矩阵 \(S=CC^t/\det C\) 正定且行列式一。交替性给出
\[
           b^t L(u,v)b=\operatorname{tr}(S H_b|_\Pi).
\]
这对四种读数同时成立，故混合及对 \(b\) 平均后也成立。对 \(S^{1/2}(H_b|_\Pi)S^{1/2}\) 用二元算术几何平均即得 (1)，无需取逆。极小极大原理迫使 \(L\) 最大的两个特征值至少为 \(2\beta\)，无迹使第三个至多为 \(-4\beta\)，得到 (2)。

[原生 Danus 事实 8df1f2571781004d](../../experiments/danus/signed-runs/round63-positive/8df1f2571781004d.md) · [审稿 a76bb61a62f50bf3](../../experiments/danus/signed-runs/round63-positive/receipt.json) · [逐项意见](../../experiments/danus/signed-runs/round63-positive/verification.json)

## 2　无需外域求解的尺度和局域分离排除

若一壁 \(B\) 单射，以 \(\|B_w\|_2\) 作 \(E\) 的范数，取 \(H_b=W_b\)。该壁被半径 \(R\) 的球包含。令
\[
 Q_*=\sup_{\|w\|=1}\frac{\|q(w)\|_1}{4\pi},\qquad
 \sqrt{4\pi}\, Q_*\frac{(kR)^{N+1}}{(N+1)!}\le\frac18,\quad N\ge1 .
\]
有 \(\beta\ge c k^3/(N+1)^2\)，其中 \(c>0\) 为普适常数。可取 \(N=O(1+kR+\log(2+Q_*))\)。

平移球心只统一调制远幅。对任一单位 \(w\)，将实相位指数取 \(N\) 次 Taylor 多项式，实线积分余项保证所得球面多项式 \(P\) 的 \(L^2\) 误差至多 \(1/8\)。以 \(b\) 为极轴，写 \(\omega=\cos\theta\,b+\sin\theta\,e_\phi\)。固定 \(\phi\)，\(\sin\theta P(\omega)\) 是次数至多 \(N+1\) 的三角多项式。其模平方上界为 \((2N+3)/(2\pi)\) 乘区间 \([0,2\pi]\) 上的模平方积分。在 \(0\le\theta\le\pi,\ |\cos\theta|\le t\le1/2\) 内有 \(\sin\theta\ge1/2\)，区间长至多 \(4t\)。再对 \(\phi\) 积分，利用 \(\sin^2\theta\le|\sin\theta|\)，得
\[
 \int_{|b\cdot\omega|\le t}|P|^2\,dS_\omega
 \le C(N+1)t\|P\|_2^2 .
\]
取 \(t=c_0/(N+1)\) 足够小，真实远幅在该条带内的范数至多 \(1/2\)，外侧平方质量至少 \(3/4\)。这给出每个 \(W_b\) 的最小特征值下界。阶数估计用 \(n!\ge(n/e)^n\)。

另有任意重数的局域分离推论。对一列问题，若 \(\beta\) 一致下有界为正，取某一整壁，令 \(q_i\) 对应任意正交规范基，\(P_i\) 为任意两两不交可测集，置 \(a_i=|q_i|^2+|\nabla_\Gamma q_i|^2\)。不可能在全列真实匹配的同时有
\[
 \left(\sum_i\int_\Gamma a_i\right)
 \left(\sum_i\int_{\Gamma\setminus P_i}a_i\right)\longrightarrow0 . \tag{3}
\]
逐点将列拆成该点所属的至多一列以及其余列。交替式中只含单列的项为零，其他项至少一侧来自其余列。对规范系数用 Cauchy–Schwarz，积分前矩阵模至多为
\(6\sqrt{\sum_i a_i}\sqrt{\sum_{i:\,x\notin P_i}a_i}\)。
再对面积用一次 Cauchy–Schwarz 即与 (2) 矛盾。没有重数、曲率或面积的统一上界要求。

## 3　角度分布中必须有一段不能塌缩的区间

取 \(\beta>0\)。仍在同一承载平面 \(\Pi\) 上选规范基，任一整壁记
\[
 f=q(u),\quad g=q(v),\quad r^2=f^2+g^2,\quad \theta=\arg(f+ig)\pmod\pi,
\]
\[
 M=\int_\Gamma r^2,\qquad D=\int_\Gamma
 (|\nabla_\Gamma f|^2+|\nabla_\Gamma g|^2+|\mathrm{II}|^2r^2),\qquad
 \delta=\frac{2\beta}{\sqrt{MD}} .
\]
第二基本形式用 Frobenius 范数。将 \(r^2dS/M\) 推到长度为 \(\pi\) 的角度圆周，得概率测度 \(\mu\)。共同零点处无质量。

**定理。** \(0<\delta\le1\)。把 \(\mu\) 的绝对连续部分写成 \(w\,ds\)，\(s\) 为角度弧长，存在长度至少 \(\delta/32\) 的开区间 \(J\)，使
\[
   \int_J \frac{1}{w}\,ds\le \frac{4\pi^2}{\delta^2},
   \qquad \mu(B)\ge \frac{\delta^2 |B|^2}{4\pi^2}
             \quad\text{对任意 Borel 集 } B\subset J . \tag{4}
\]
若一列几何和频率可变的真实匹配满足 \(\delta\ge\delta_0>0\)，则任一弱极限也满足相同结论，右边与长度使用 \(\delta_0\)。特别不能趋于纯奇异测度，即使它没有原子。二重时正交规范基的任意变换只会在该圆上作等距变换。该分布使用归一基的相位，无需先知道物理系数所选的复直线。

**证明。** 取任一实单位 \(b\perp d\)，设
\[
 X=(b\cdot n)b_{\rm tan},\quad j=f\nabla_\Gamma g-g\nabla_\Gamma f,\quad
 \ell=\int X\cdot j=b^tL(u,v)b\ge2\beta .
\]
由于 \(|X|\le1,\ |\operatorname{div}_\Gamma X|\le3|\mathrm{II}|\)，并且
\(|j|\le r\sqrt{|\nabla_\Gamma f|^2+|\nabla_\Gamma g|^2}\)，有
\(\ell\le\sqrt{MD}\)。把有符号面积密度 \(X\cdot j/\ell\) 推到同一圆周，记为 \(\sigma\)，总质量一。

对任意光滑周期试探 \(\phi\)，积分 \(r^2\phi(\theta)X\) 的面散度。函数 \((f,g)\mapsto r^2\phi(\theta)\) 补零后在原点 \(C^1\)，因一阶导数为 \(O(r)\)。在 \(r>0\) 处局部提升角度，有 \(r^2\nabla_\Gamma\theta=j\)。因此分布导数 \(\sigma'\) 就是 \(\operatorname{div}_\Gamma(r^2X)\,dS/\ell\) 的推前，共同零点没有额外边界项。于是
\[
 \|\sigma'\|_{\rm TV}\le
 \frac{3\int |\mathrm{II}|r^2+2\int r\sqrt{|\nabla_\Gamma f|^2+|\nabla_\Gamma g|^2}}{\ell}
 \le \frac5\delta.
\]
故 \(\sigma=h\,ds\)，\(\int h=1\)，且 \(h\) 的总变差至多 \(5/\delta\)。可直接在 \(\sigma'\) 的非原子点切开圆周，用这一零总质量测度的累积函数作周期原函数。剩余分布导数为零，只可能是常数。

再由 Cauchy–Schwarz，对任意连续 \(\phi\) 都有
\[
   \left|\int\phi\,d\sigma\right|\le \delta^{-1}
                   \left(\int|\phi|^2\,d\mu\right)^{1/2}.
\]
将圆周均分为 \(N=\lceil20\pi/\delta\rceil\) 段。若每个开段上的 \(h\) 本质下确界都小于 \(1/(2\pi)\)，则
\(\int h\le1/2+(\pi/N)\operatorname{TV}(h)\le3/4\)，矛盾。故某段 \(J\) 上 \(h\ge1/(2\pi)\) 几乎处处，长度至少 \(\delta/32\)。由连续函数在 \(L^2(\mu)\) 的稠密性，\(\sigma=H\mu,\ \int |H|^2\,d\mu\le\delta^{-2}\)。故 \(h=Hw\) 对弧长几乎处处成立，立得倒数积分界和 (4)。

若 \(\mu\) 有弱极限，沿同一子列再取 \(\sigma\) 的弱极限，因总变差至多 \(1/\delta_0\) 而可行。用光滑函数测试，分布导数的总变差上界保持。总质量与 Cauchy–Schwarz 测试也保持。重复上段证明即可。没有假定角度分布的密度在弱收敛下连续。

[原生 Danus 事实 546ef376902c2a91](../../experiments/danus/signed-runs/round63-positive-phase/546ef376902c2a91.md) · [审稿 020dc261bbb1dfa5](../../experiments/danus/signed-runs/round63-positive-phase/receipt.json) · [逐项意见](../../experiments/danus/signed-runs/round63-positive-phase/verification.json)

## 4　真实强散射双壁能通过旧符号条件而违反新下界

这里固定 \(k=1,\ d=e_3\)。构造严格嵌套、严格凸、实解析、没有共同非平凡欧氏对称的两体。完整夹层恰好二重，辐射映射单射。令 \(w_A,w_B\) 为指定实基，记 \(q=q_A+iq_B,\ A_c=B_A+iB_B,\ t=\int|A_c|^2,\ P=\int_\Gamma n|q|^2,\ L=L(w_A,w_B)\)。使用室内模态行 \(W=(w_A,w_B)\)，定义
\[
 S=-\mathcal S_I^+(q_A,q_B),\qquad F=W-S,\qquad
 N=\fint_Q F^*F .
\]
在该几何中有
\[
 \begin{aligned}
 L-\operatorname{sym}(P\otimes d)-PP^t/(4t)&\succ0,\\
 \int_Q(S^*S-F^*F/2)&\succ(4\pi^4/15)\,N, \tag{5}\\
 |b^t L b|&<2\sqrt{\det\left[\int_{S^2}(b\cdot\omega)^2\overline{B_i}B_j\right]_{i,j=A,B}}
                       \quad(|b|=1).
 \end{aligned}
\]
最后一式与 (1) 不相容，同一基计算两边即可。前两式分别是旧通量协方差的严格正号和第 62 轮的强散射障碍。此处没有假定 \(A_c\) 来自指定平面波，也没有声称通过了旧的全部动量等式。

### 4.1　固定二重特征值

用球 Bessel、Neumann 函数 \(j_l,y_l\)，取 \(y_2\) 的两个相邻充分大正根 \(R,S_0\)。同心球壳在 1 的本征空间是 \(y_2(r)\) 乘全体二阶球谐。乘半径后径向问题为 \(-\partial_r^2+l(l+1)/r^2\)，二阶角模在区间内无零点，故对应第一径向值。其他角阶的第一径向值严格随角阶增加，且 \(S_0-R=\pi+O(R^{-1})<2\pi\) 使第二径向值均高于 1。

用 \(x,y,z\) 表示单位球坐标，下文角函数写作
\[
 A=(3z^2-1)/2,\quad B=x^2-y^2,\quad C=xy,\quad D=xz,\quad E=yz .
\]
记 \(a=y_2'(R),\ c=y_2'(S_0)\)，均非零。先不动内球，外半径速度取 \(H=H_0+H_1\)，均为关于 \(x,y\) 分别偶的实球面多项式。\(H_0\) 关于 \(z\) 偶，\(H_1\) 关于 \(z\) 奇。以 \(\langle\cdot\rangle\) 表示归一球面平均，取
\[
 \langle H_0\rangle=1,\quad\langle H_0 A\rangle=0,\quad\langle H_0 B\rangle=1,\quad
 \langle H_0 A^2\rangle=\langle H_0 AB\rangle=\langle H_0 B^2\rangle=0 .
\]
因 \(A,B\) 的取值覆盖平面开集，六个多项式独立，可用 Gram 矩阵解出。由奇偶性，\(HA,HB\) 的二阶投影都为零。代入 \(z^2=(1+2A)/3\) 及 \(x^2,y^2=(1-z^2\pm B)/2\)，有
\[
 \langle H C^2\rangle=1/9,\qquad
 \langle H D^2\rangle=1/9+1/6,\qquad
 \langle H E^2\rangle=1/9-1/6 .
\]

取三个补偿速度 \(A^2,AB,B^2\)，可将外半径调为 \(S_0+\epsilon H+O(\epsilon^2)\)，让 \(A,B\) 双重本征值精确留在 1。具体地，有限参数领圈微分同胚拉回后乘上体积 Jacobian 平方根，在固定 \(H^2\cap H^1_0\) 定义域上预解式和谱簇投影由 Neumann 级数光滑依赖参数。投影归一种子标架后乘以正 Gram 逆平方根，得到实规范标架。椭圆正则性保证在每个固定阶 Sobolev 范数及壁面法导中的光滑依赖。两镜面符号把谱簇分成一个二阶块与三个单块。在规范基中，谱矩阵的速度为
\(-S_0^2 c^2\int H Y_iY_j\) 除以两列种子范数的乘积。这由固定点变分边值在内壁为零、在外壁为 \(-cH Y_i\)，再对种子用 Green 配对得到。三个补偿速度对二阶块的导数可逆，隐函数定理给出二阶小量的补偿。其余三项一阶速度非零，故完整重数恰为二。将所选两列再乘回原种子范数。

### 4.2　定量调动 \(L\) 而不改变双重簇

内球上起始法导为 \(a A,a B\)。以 \(\Pi_l\) 记第 \(l\) 阶球谐投影。分离变量给出
\[
 q'_i=-c\sum_{l\ne2}D_l\Pi_l(HY_i)+\text{二阶角模},\qquad
 D_l=1/u_l(S_0),\quad
 u_l(r)=R^2[j_l(R)y_l(r)-y_l(R)j_l(r)] .
\]
Wronskian 给 \(u_l(R)=0,\ u_l'(R)=1\)。种子壳的完整谱保证其余阶的分母不为零。

对实对称阵 \(T\)，令 \(\phi(\theta)=\theta^tT\theta\)。在固定内球上分部积分，
\[
 \operatorname{tr}(TL)
   =-\frac R2\int_{S^2}\phi\,(q_A\Delta_S q_B-q_B\Delta_S q_A).
\]
起点 \(L=0\)。对速度求导，变分列上出现 \(\Delta_S+6\)，仅零阶与四阶有贡献。确实
\[
 J_l=\int H[B\Pi_l(\phi A)-A\Pi_l(\phi B)]
\]
满足 \(J_0=4\pi\langle\phi A\rangle,\ J_2=0,\ J_4=-J_0\)，因为总和恒零。于是
\[
 \operatorname{tr}(TL')=(Rac/2)(6D_0+14D_4)\,4\pi\langle\phi A\rangle .
\]
其中 \(H_1\) 没有贡献。

核查径向系数。令 \(V_l=(j_l,y_l)\)，写
\[
 V_2(S_0)=p V_2(R),\qquad V_1(S_0)=g V_2(R)+b V_1(R),\qquad
 b=R^2/(p S_0^2).
\]
末式由 \(\det(V_2,V_1)=r^{-2}\) 得到。利用 \(V_0=3V_1/r-V_2\) 及
\(V_4=(35/r^2-1)V_2-7V_1/r\) 逐阶展开，
\[
 \begin{aligned}
 u_0(S_0)&=3p/R-3b/S_0-9g/(RS_0),\\
 u_4(S_0)&=7b/S_0-7p/R+[245(p/S_0-b/R)-49g]/(RS_0),\\
 u_4(S_0)+\tfrac73u_0(S_0)&=[-70g+245(p/S_0-b/R)]/(RS_0). \tag{6}
 \end{aligned}
\]
这里的 \(R^2\) 已与 Wronskian 的 \(R^{-2}\) 抵消。[首审退回意见](../../experiments/danus/signed-runs/round63-positive-twins/original/verification.json)指出式 (6) 首稿左端多除了一次 \(R^2\)，[首审回执 8b1b273eaf3337d3](../../experiments/danus/signed-runs/round63-positive-twins/original/receipt.json)和原提案均保留。

设 \(h_l=j_l+i y_l\)，则
\[
 m(r)=\Re(h_1/h_2)=3/r+(\log|h_2|)'=2/r+O(r^{-3}),\qquad
 |h_2|=r^{-1}\sqrt{1+3/r^2+9/r^4}.
\]
相邻 \(y_2\) 零点处实部变号，故 \(p=-(R/S_0)(1+O(R^{-3}))\)。取实部得
\(g=p m(S_0)-b m(R)=2(p/S_0-b/R)+O(R^{-3})\)，而 \(p/S_0-b/R=\pi/R^2+O(R^{-3})\)。故 (6) 分子为 \(105\pi/R^2+O(R^{-3})\)，非零。调整第二列的符号后有
\(L'=\alpha\operatorname{diag}(1,1,-2)\)，其中 \(\alpha>0\)。

### 4.3　压力和强散射检验

起点 \(P=0\)，两镜面对称保持其竖直方向。用 \(zB\) 是三阶纯球谐，内法导变分给出竖直分量的导数
\[
 -2acR^2\int H_1\left[
 A\sum_{l=1,3}D_l\Pi_l(zA)+ BD_3 z B\right].
\]
方括号是关于 \(z\) 奇的非零多项式，第一项为纬向函数，第二项有非零第四方位谐波。取其倍数为 \(H_1\)，可使 \(P'=-p_0 d\) 且 \(p_0>2\alpha\)。这不改变上述谱调谐与 \(L'\)。

两壁的 \(P,L\) 相同。对夹层的 \(U=w_A+i w_B\) 与 \(\partial_b U\) 用带共轭 Green 公式给第一项；再对 \(\partial_b U\) 自身用虚部通量给第二项。两壁相对于夹层法向的符号相反。用平面波作 Green 配对也给两壁 \(B_i\) 相同。

起点 \(j_2(R)\ne0\)，球谐积分使 \(B_A,B_B\) 分别为两独立球谐的非零倍数。因此 \(t\) 下有正界，(5) 首个矩阵的一阶项为 \(\operatorname{diag}(\alpha,\alpha,p_0-2\alpha)\)。当 \(\epsilon>0\) 充分小时，首式严格为正。所有 \(b\) 的辐射 Gram 行列式由紧性统一下有界为正，\(L\) 却趋零，故最后一式成立。

在种子上用 \(y_2=-i h_2+i j_2\)，有 \(F=i j_2(A,B),\ S=-i h_2(A,B)\)。正则项在球内，负的散射项在球外，相接连续，内减外法导正好为 \(q\)，所以这给出的确是内球单层势分拆。此时 \(S^*S\succeq F^*F,\ N\succ0\)，而大 \(R\) 时 \(|Q|/2>4\pi^4/15\)，故第二式成立。严格性在微扰下保持。两张壁的单层势在光滑形变下局部一致收敛，可将核在半径 \(\eta\) 小邻域内的积分一致估成 \(O(\eta)\)，外侧则直接由连续性得到。

### 4.4　去掉共同对称

固定上述一个小正 \(\epsilon\)。双重簇已隔离，仍可用原三个外壁控制对这一簇的压缩作任意实对称变分。在镜面对称基点附近，原双块就是新簇，且标量矩阵处换规范基仅对导数作正交合同。故可任意微扰内壁，再用这三个控制补偿，保持双重值及全部严格不等式。

例如内壁改用支撑函数
\[
 R+\eta(f_2(\theta)+f_3(\theta)),\qquad
 f_3=\sum_{j=1}^3(\theta_j^3-3\theta_j/5),
\]
其中 \(f_2\) 为三个特征值各异的无迹二次型，\(f_3\) 用该型的主轴坐标，\(\eta\ne0\) 充分小。支撑函数的球面 Hessian 加其乘球面度量严格正，给出严格凸解析体。欧氏对称中的平移只能修正一次谐波，二次项使正交部分只能逐坐标变号，三次项排除所有非平凡变号。故无共同非平凡对称。外壁原来有非零二阶速度，取 \(\eta\) 更小可使它保持非球形。

[修订后原生 Danus 事实 0ca8abcc89d1f06c](../../experiments/danus/signed-runs/round63-positive-twins/0ca8abcc89d1f06c.md) · [审稿 b07ee2f08d7825ac](../../experiments/danus/signed-runs/round63-positive-twins/receipt.json) · [逐项意见](../../experiments/danus/signed-runs/round63-positive-twins/verification.json)

## 5　反驳边界

1. 第 62 轮的两族也被 (1) 分离。在固定内球上，其压力为 \(q_1=xh(z^2), q_2=yh(z^2)\)，故相位流 \(j=h(z^2)^2(x\nabla_\Gamma y-y\nabla_\Gamma x)\) 是绕轴旋转场乘纬向函数，面散度恒零。用第 4.2 节球面分部积分式得 \(L=0\)。辐射在两列上单射，因此 (1) 矛盾。这一步只需旧的非奇异性条件。为检验新增定量下界，第 4 节另造了 \(L\) 可逆的实例。
2. (1) 至 (4) 是必要条件。若检验失败，就不存在实方向匹配，从而由第 41 轮二择得到严格正定证书的存在性。这里没有把第 41 轮全部导数成本重新放进左侧测试。若检验通过，不代表压力就是同一平面波的真实法导。
3. (3) 需要包含梯度的局部尾量。(4) 允许只看相位分布的弱极限，但保留总梯度和曲率的加权相对界。若 \(\beta\) 退化或 \(MD\) 增长过快，\(\delta\) 可以趋零。未证明真实匹配必产生与 (3) 或 (4) 冲突的局域化。新构造也未实现 \(r_{\rm st}=1\) 的实方向匹配。
4. 以上核验仅为 Danus 独立 AI 文字审查。第 5 节的角向代入与适用范围说明是书面核对，未另送审。未运行 Lean 或数值证书。
