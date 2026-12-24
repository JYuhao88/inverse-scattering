# 第 1307 轮　球内流体分段、任意外件体积和固定外解的正核检验

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [646 外球读数](volume-646.md) · [841 径向体积](radial-841.md) · [842 整室投影](lift-842.md) · [1300 双源通量](flux-1300.md) · [1301 压力](pressure-1301.md) · [1303 截面](slices-1303.md)

考虑原题的严格嵌套 \(I\Subset O\)。令 \(P=e^{ikd\cdot x}\)，内件真实总场为 \(U=P+V\)，其中 \(V\) 出射。向内件补零 \(U\)，因而 \(V=-P\) 于 \(I\)。第一部分不用外件的解，允许内件多次径向折返。第二部分另给已知外件真解时对一整类内件的检验。

## 一　允许内件任意多次折返的几何排除

选同心球 \(\bar I\subset B_a,\ O\subset B_R,\ R>a\)，球心移至原点，去掉入射的常相。无需球心在内件，也不要求 \(B_a\subset O\)。设 \(ka\ge1\)。对几乎每个 \(\omega\in S^2\)，在 \(0<r<a\) 将 \(r\omega\notin\bar I\) 的开集分成连通区间，要求

* 以 \(a\) 为右端点的区间长至多 \(\pi/(4k)\)。
* 其余每个区间长至多 \(\pi/(2k)\)。

若两件同测，则
\[
 \boxed{\quad |O|+|I|<128\pi a^2(R-2a/3).\quad}                                    \tag{1}
\]
例如 \(R\ge12a,\ |O|\ge(3/4)|B_R|\) 即排除同测。对外壁没有角度、面积、曲率或拓扑复杂度的附加要求。对内件没有形状常数，也没有给 \(ka\) 上限。只要把 \(a\) 内流体的全部允许区间切得足够短，内件的体积可以任意小，见第五节。

另有只用真实外幅 \(A_O\) 的必要条件。令 \(x_0=ka\) 且
\[
 C(x_0)=\sqrt{x_0^{-2}+4/3}+\sqrt{x_0^{-2}+2/3}<3 .
\]
若末段更短，长至多 \(\delta\le\pi/(4k)\)，则
\[
 \boxed{\qquad
 \|A_O\|_{L^2(S^2)}
 \le\|V\|_{L^2(\partial B_a)}
 <\sqrt{4\pi}\,a\,[1+C(x_0)\tan(k\delta)] .
 \qquad}                                                                        \tag{2}
\]
归一化取 \(e^{ikr}A_O/r\)。用球面法导和外幅可将中间项完全换成外件的量，见第四节。

## 二　球内的混合边界型和球外出射性

记 \(S_a=\partial B_a,\ h=U|_{S_a},\ g=\partial_r U|_{S_a}\)，球面积元不归一。设
\[
 \mathcal Q=\int_{B_a}(|\nabla U|^2-k^2|U|^2)\,dx+a^{-1}\int_{S_a}|h|^2\,dS .
\]
在内壁用零迹分部得
\(\mathcal Q=\Re\int_{S_a}\bar h(g+h/a)\)。
令 \(v(r,\omega)=rU(r\omega)\)。径向分部给
\[
 \mathcal Q=\int_{S^2}\int_0^a
        \big(|\partial_r v|^2-k^2|v|^2+r^{-2}|\nabla_S v|^2\big)\,dr\,d\omega .
\]
原点处 \(v=0\)，且 \(|v|^2/r\to0\)。沿每条合格半径，末段左端为零，长度为 \(l\) 时，给定右端 \(v(a)\)，一维型 \(\int(|v'|^2-k^2|v|^2)\) 的最小值为 \(k\cot(kl)|v(a)|^2\)。从 \(v\) 中减去左端零、右端相同的正弦解即可，余项由两端零的 Poincaré 不等式非负。其余段两端零。因此
\[
 \mathcal Q\ge k\cot(k\delta)\|h\|_2^2,\qquad
 \mathcal Q\ge3k^2\|U\|_{L^2(B_a)}^2 .                                             \tag{3}
\]
第二式对末段用单端零的第一频率 \(\pi/(2l)\)，其余段用双端零的 \(\pi/l\)。开区间即使可数也可逐段求和，补零函数在零值集的导数几乎处处为零。

写 \(\Lambda^+\) 为 \(S_a\) 上指向外部的出射 Dirichlet 到 Neumann 映射，\(q_a\) 为实心球 \(B_a\) 在原平面波下的真实总场法导。由外球边值的唯一性，
\[
 g=q_a+\Lambda^+h,\qquad
 \Re\int_{S_a}\bar h(\Lambda^++1/a)h\le0 .
\]
后一式来自任意出射波 \(Z\) 的球面积分 \(\int_{S_r}|Z|^2\) 随 \(r\) 不增。简证如下。每个球谐分量乘 \(r\) 后满足
\[
 y''+(k^2-L/r^2)y=0,\qquad L=n(n+1).
\]
出射解为 \(e^{ikr}\) 乘 \(1/r\) 的 n 次多项式，可直接代入逐项求系数，常数项定标后各系数与前一项之比为纯虚数。故 \(G=|y|^2=\sum_{j=0}^n c_j r^{-2j}\)。由
\(G'''+4(k^2-L/r^2)G'+4LG/r^3=0\)
得
\[
 c_{j+1}=\frac{(2j+1)[L-j(j+1)]}{2k^2(j+1)}c_j\ge0 .
\]
各阶非增相加即可。对光滑边值取右导数得到所用不等式。

于是
\[
 \mathcal Q\le\Re\int_{S_a}\bar h q_a\le \|h\|_2\|q_a\|_2 .
                                                                                    \tag{4}
\]
实际只需 (3) 的混合边界估计，其他保证相同二式的几何条件也足够。特别地，若已知一个必含材料 \(J\subset I\)，可在 \(B_a\setminus\bar J\) 的内端零迹函数上核查 (3)，再以补零应用。径向分段则完全免去预设 \(J\)。

## 三　实心球压力和整室投影

给出 (4) 中常数的证明。对实心球的出射散射场 \(Z\) 令
\[
 M=x\cdot\nabla+1-ikr,\quad
 F=2\Re(\overline{MZ}\,\nabla Z)+x(k^2|Z|^2-|\nabla Z|^2).
\]
直接微分得 \(\operatorname{div}F=|\nabla Z-ik\omega Z|^2\)。外球通量趋零，因为 \(Z=e^{ikr}(A/r+O(r^{-2}))\) 可逐阶微分，\(MZ=O(r^{-2})\)，且 \(k^2|Z|^2-|\nabla Z|^2=O(r^{-4})\)。故在 \(S_a\) 的向外通量严格负，取等会使 \(e^{-ikr}Z\) 恒为趋零的常数。代入 \(Z=-P,\ \nabla Z=q_a\omega-\nabla P\) 得
\[
 a\|q_a\|_2^2-2\Re\int_{S_a}\bar q_a MP+\frac{8\pi}{3}k^2a^3<0.
\]
最后一项是 \(F(P)\) 的球通量，因 \(\operatorname{div}F(P)=k^2|\omega-d|^2\)。又 \(\|MP\|_2^2=4\pi a^2(1+4x_0^2/3)\)，解二次不等式得
\[
 \|q_a\|_2<\sqrt{4\pi}\,ka C(x_0) .
\]
与 (3)、(4) 合并得
\[
 \|h\|_2<\sqrt{4\pi}\,a C(x_0)\tan(k\delta),\qquad
 \|U\|_{L^2(B_a)}<\sqrt{4\pi}\,a C(x_0)\sqrt{\tan(k\delta)/(3k)}.
\]
所以 \(V=U-P\) 满足 (2) 的右界。由球积分单调及同测，令球半径趋于无穷便有左界。取 \(C(x_0)<3,\ \tan(k\delta)\le1,\ ka\ge1\)，得到
\[
\begin{split}
 \int_{B_a}|V|^2 &<4\pi a^3(1/\sqrt3+\sqrt3)^2,\\
 \int_{B_R\setminus B_a}|V|^2 &<4\pi a^2\cdot16(R-a).
\end{split}                                                                         \tag{5}
\]

同测时 \(w=U|_{O\setminus\bar I}\) 为非零 Dirichlet 模，两壁均为零。按 [842 §四](lift-842.md) 复核投影。将 \(w\) 与 \(\partial_d w\) 作复 \(L^2\) 内积，实部由零迹为零，虚部用 \(d\cdot x\) 乘电流 \(\Im(\bar w\nabla w)\) 分部也为零。又
\[
 \|\partial_d w\|_2\le k\|w\|_2,\qquad
 \left|\int\bar P\,\partial_d w\right|=k\left|\int\bar P w\right|.
\]
若 \(\partial_d w=0\)，补零后沿 d 不变，与非零紧支矛盾。对这两个正交方向用 Bessel 不等式，得
\(
 |\int\bar P w|^2/\|w\|_2^2\le |O\setminus\bar I|/2
\)。
因此
\[
 \int_{B_R}|V|^2\ge |I|+\int_{O\setminus\bar I}|P-w|^2
             \ge (|O|+|I|)/2 .
\]
联立 (5) 即 (1)。此步使用纯束相位，两壁上散射场只有单位模时没有上述两投影的固定比例。

**交叉与隐藏口袋。** 更一般地，任取闭集 \(\bar I\subset H\subset\bar B_R\)，要求补零总场 \(U\) 在 \(\partial H\) 为零。上述论证给
\[
                        |H|+|I|<128\pi a^2(R-2a/3).
\]
确实在 \(\operatorname{int}H\setminus\bar I\) 上取 \(w=U\)，外部补零。实、虚部分别截去小的绝对值得到紧支于开集的 \(H^1\) 逼近，故可作零边弱测试。该开集非空时，由外域连通与唯一延拓保证 \(w\) 非零，前述正交投影适用。其余部分 \(H\setminus(\operatorname{int}H\setminus\bar I)\) 上 \(V=-P\)，即使该开集为空也得到同一下界。对任意原题同测对，取 \(H=G^c\)，G 为无界公共外域。每个公开边界点在至少一张真壁上，由 G 中同场及连续性，\(U\) 在该点为零。因此只要有一件满足第一节的球内分段要求，且两件包含于 \(\bar B_R\)，即得到整个填充体的上述限制，无需在有界公共口袋中认同两场。

## 四　用外解读数缩小范围

若给定外件和完整复远幅，取球谐正交分解 \(A_O=\sum_{n\ge0}A_n\)。由第二节的递推，任何这样的内件都必须通过
\[
 \sum_{n\ge0}\|A_n\|_2^2
    \sum_{j=0}^n\frac{1}{(ka)^{2j}}
        \prod_{\ell=0}^{j-1}\frac{(2\ell+1)[n(n+1)-\ell(\ell+1)]}{2(\ell+1)}
 <4\pi a^2[1+C(x_0)\tan(k\delta)]^2 .                                             \tag{6}
\]
确实假如同测，左侧正是 \(\int_{S_a}|V|^2\)，因为逐阶的 \(c_0\) 为远幅分量模平方。任一有限部分和越界就排除，不必先证明给定外场能续到 \(S_a\)。若已续到该球，(3)、(4) 的第一不等式还给出含交叉相位的检验
\[
 k\cot(k\delta)\|h\|_2^2
   \le \Re\int_{S_a}\bar h\,[q_a+(\Lambda^++1/a)h],\qquad h=P+V .
\]

当 \(\bar B_a\subset O\)，另可利用 [1300 (3)](flux-1300.md)。若外壁处处 \(x\cdot\nu>0,\ |x-(x\cdot\nu)\nu|<r-a\)，记
\[
 p=x\cdot\nu-\sqrt{(r-a)^2-|x-(x\cdot\nu)\nu|^2}.
\]
在 \(S_a\) 用 \(p_I=a\)，取 \(Y=x,\ t=r-a-\epsilon\) 且 \(\epsilon>0\) 充分小，外端用上式对应的 \(r-a-\epsilon\) 版本。1300 的矩阵为 \(I+i[\omega]_\times\succeq0\)，两端满足该稿的要求。令 \(\epsilon\downarrow0\)，由 \(|V|=1\) 于外壁得
\[
 \int_{\partial O}p^{-1}\,dS\le a^{-1}\|V\|_{L^2(S_a)}^2
       <4\pi a[1+C(x_0)\tan(k\delta)]^2 .
\]
以 \(b=\min_{\partial O}r\)，由 \(1/p\ge(x\cdot\nu)/(2ar-a^2)\) 和径向投影，
\[
 \frac{b^3}{a^2(2b-a)}<[1+C(x_0)\tan(k\delta)]^2 .                                \tag{7}
\]
这里 \(r^3/(2r-a)\) 在 \(r\ge a\) 递增。特别地 \(b\ge6a\) 即排除。此节应用 1300 的内边界是人工球面，真正内壁无需从球心可见。

## 五　薄材料、非星形和实际重根

说明 (1) 检验的范围。固定 \(k,a\) 且 \(ka\ge1\)。取整数 \(N\ge4\) 足够大，使 \(s=a/(N+1)<\pi/(16k)\)。在 \(r=js,\ 1\le j\le N\) 各取一张球面，奇数层去掉北极开帽，偶数层去掉南极开帽，帽的角半径固定为 \(\pi/6\)。余下各片都是闭圆盘。在赤道选相隔 \(2\pi/3\) 的三条射线，用其上相邻盘间的径向线段连通各层。

将每盘加厚成极薄实心圆盘，在所选线段处接细实心圆管，接合部与盘沿光滑倒圆。可先在各盘的两侧及圆周留正余量，使盘在加厚体内部，各管两端深入相邻盘厚度中，再在外露的圆边小邻域内光滑化。所有操作可保持三阶旋转对称，在任意给定的小邻域中完成。所得光滑体连通，边界连通，因从若干球体出发接管，每次要么连通两个边界分支，要么在同一边界加柄。故外域也连通。体积随厚度、管径趋零。每条射线至多连漏一层，故流体区间长度至多 \(2s\)，满足第一节条件。原点仍在流体中。

对充分薄的体，不存在星形中心。否则取厚度趋零的星形中心子列收敛到 c，对每个盘面点 \(p\)，线段 \([c,p]\) 都须属于有限球面片与径向线段的并。选 \(p\ne c\) 远离全部管端，邻近它只有一张球面，此处不能含非平凡直段。

外件可取任意实解析径向图 \(r=R b_0(\omega)\)，其中 \(0.92\le b_0\le1,\ R\ge12a\)。因 \(0.92^3>3/4\)，由 (1) 可排除所有这样的外件。图可非凸，不要求对称。即使另要求夹层在给定频率有至少两维实模，也有通过该额外要求的样本。确实让图对上述三阶旋转不变，固定任一上述内件。在夹层取三阶旋转特征值 \(e^{2\pi i/3}\) 的复函数子空间，其 Dirichlet 根按序记为 \(\lambda_j(R)\)。该空间无限维，可在大球环的一个小角区取独立紧支函数，再在三张互离转像上按字符组合。谱离散且随 \(R\) 连续，后者在每个固定 \(R\) 附近用保持旋转、仅在外壁领内改变半径的光滑微分同胚拉回，型和质量一致比较后用极小极大即可。选 j 使 \(\lambda_j(12a)>k^2\)。放大外件后可在夹层放入一个随 \(R\) 等比放大的球环，在其上缩放 j 个上述试验函数得 \(\lambda_j(R)\to0\)。中间必有 \(R_*\) 使 \(\lambda_j(R_*)=k^2\)。共轭字符给另一独立模，故实重数至少二。此时第一节仍对每个实入射方向排除同测。

## 六　固定外件的逐点压力次序

以下独立于球形包络。给光滑 \(E\Subset O\)，外域连通。另给可为空的光滑材料 \(J\) 和光滑体 \(K\)，待排除的全部内件满足
\[
       J\Subset I\Subset K\Subset E,\qquad \lambda_1^D(E\setminus\bar J)>k^2 .
                                                                                     \tag{8}
\]
令 \(\Gamma=\partial E\)。假设外件真总场有从无穷远经 \(\mathbb R^3\setminus\bar E\) 续来的同一支解，在 \(\Gamma\) 外领给出光滑 Cauchy 读数 \(h,g\)，法向由 E 指向外部。若该续解不存在，则上述任一同测内件已不可能。确有同测时，这两读数正是 \(U,\partial_\nu U\) 的迹。下文只使用这对已确认可达的读数。整个夹层 \(O\setminus\bar I\) 不受 (8) 的次临界要求。

对 \(D=J,I,K\) 记 \(\Lambda_D\) 为 \(E\setminus\bar D\) 内 Helmholtz 解在 \(\Gamma\) 上的 Dirichlet 到 Neumann 映射，内端取零。由 (8) 知各解唯一，且非负实边值给出非负解，用负部测试即可。令
\[
 h_\theta=\Re(e^{-i\theta}h),\qquad g_\theta=\Re(e^{-i\theta}g),\qquad
 b=g-\Lambda_J h,\qquad B=\Lambda_K-\Lambda_J .
\]
记 \(s_+=\max(s,0),\ s_-=\max(-s,0)\)。若同测则
\[
 \boxed{\quad
 -B(h_\theta)_-\ \le\ \Re(e^{-i\theta}b)\ \le\ B(h_\theta)_+,\qquad
 |b|\le B|h|.
 \quad}                                                                            \tag{9}
\]
此处 \(B(h_\theta)_\pm\) 表示 \(B\) 作用于正、负部。另在 \(h_\theta>0\) 的点上及 \(h\ne0\) 的点上分别有
\[
 g_\theta\ge\Lambda_J((h_\theta)_+),\qquad
 \Re(\bar h g/|h|)\ge\Lambda_J(|h|).                                                 \tag{10}
\]
若给 \(\theta\) 使 \(h_\theta(x)=0\)，还可以只用 (9)，无须在折角数据上取单个法导。

证明。对非负数据 \(\phi\)，小材料的解在大材料外部支配大材料的解，由内壁比较和负部测试可知。两解在 \(\Gamma\) 取值相同，故按向外法导有
\[
        0\le(\Lambda_I-\Lambda_J)\phi\le(\Lambda_K-\Lambda_J)\phi .
\]
差解在 \(\Gamma\) 附近有零边值，所以即使 \(\phi\) 仅为 Lipschitz，法导差仍光滑。应用于正、负部，并逐点选相角，即得 (9)。对 (10) 的第一式，J 的非负数据 \((h_\theta)_+\) 解支配 I 上数据 \(h_\theta\) 的解，在所取点取值相等。第二式对每个 \(x\) 选 \(e^{i\theta}=h(x)/|h(x)|\)，改用 J 的数据 \(|h|\)。两式只在数据局部光滑的点取单个法导。

还可只从允许增材区读取相位扇区。令 \(u_J\) 是 J 上数据 h 的解，在 \(K\setminus\bar J\) 中取值。若 \(\Re(e^{-i\theta}u_J)\ge0\) 在该区成立，则 \(\Re(e^{-i\theta}b)\ge0\) 在整个 \(\Gamma\) 成立。事实上两解差在 \(\partial I\) 取前者的值，在 \(\Gamma\) 为零，比较原理即得。这样无需 \(h_\theta\) 在 \(\Gamma\) 本身同号。

## 七　实测试的完全正矩阵

取 \(\Gamma\) 上任意有限列光滑实函数 \(\phi_1,\ldots,\phi_m\)。令 \(\mathcal C\subset\mathbb R^m\) 为闭凸锥
\[
 \mathcal C=\overline{\operatorname{cone}}\{(\phi_1(y),\ldots,\phi_m(y)):y\in\Gamma\},
 \qquad
 \mathcal P_{\mathcal C}=\overline{\operatorname{cone}}\{vv^\top:v\in\mathcal C\}.
\]
cone 表示非负线性组合。若 \(\phi_i\ge0\)，\(\mathcal P_{\mathcal C}\) 包含于通常的完全正矩阵锥。有限维时由单位向量截面紧性可去掉后一处闭包。给定
\[
 M_{ij}=\int_\Gamma\phi_i B\phi_j .
\]
同测内件必给实对称矩阵 X，满足
\[
 X,\ M-X\in\mathcal P_{\mathcal C},\qquad
 \sum_j c_j X_{ij}=\int_\Gamma\phi_i b
       \quad\text{若}\quad h=\sum_j c_j\phi_j,\qquad c_j\in\mathbb C .              \tag{11}
\]
数据列可总是加入 \(\Re h,\Im h\)，或以加常数和常数列改写成非负测试。故 (11) 是固定外解和给定包络的有限可行性测试。举例，任取实对称 A 满足 \(v^\top A v\ge0\) 于 \(\mathcal C\)，则应有 \(0\le\operatorname{tr}(AX)\le\operatorname{tr}(AM)\)。这样的测试不要求 A 在整个空间半正定。

证明。对 \(D_0\Subset D_1\) 分别取 \(J,I\) 和 \(I,K\)，在 \(E\setminus\bar D_0\) 施加非负势 \(s1_{D_1\setminus\bar D_0}\)。写 \(u_i(s)\) 为 \(-\Delta-k^2+s1_{D_1\setminus\bar D_0}\) 的零右端解，外迹 \(\phi_i\)，内迹零，记外映射为 \(\Lambda(s)\)。由 (8) 的强制性，解对有限 s 可微，确实在零迹空间上对有界乘法扰动作局部 Neumann 级数即可。微分外端能量双线性式，两项解导数均为零迹，故
\[
 \frac d{ds}\int_\Gamma\phi_i\Lambda(s)\phi_j
     =\int_{D_1\setminus\bar D_0}u_i(s)u_j(s).
\]
在每个内点 \((u_i(s))_i\in\mathcal C\)。任一在 \(\mathcal C\) 上非负的实线性泛函给非负边值，故相应解非负，再用闭凸锥分离即可。于是导数矩阵属于 \(\mathcal P_{\mathcal C}\)。

当 \(s\to\infty\)，能量矩阵趋于 \(D_1\) 的矩阵。对任意实线性组合，在固定外迹类取最小能量，用 \(D_1\) 的解补零作共同上界。减去一个支在自由外领的固定提升，(8) 给零迹余项的一致 \(H^1\) 界和 \(s\int_{D_1\setminus\bar D_0}|u|^2\) 的一致界。弱极限在增加的材料内为零，强 \(L^2\) 紧性与梯度弱下半连续性给反向能量下界。极化即可。积分导数并取极限，得到两份差矩阵均属于 \(\mathcal P_{\mathcal C}\)。取 \(X_{ij}=\int_\Gamma\phi_i(\Lambda_I-\Lambda_J)\phi_j\)，由 \(g=\Lambda_I h\) 得 (11)。

**适用边界。** 第一部分用径向分段给出一个不需要延拓外场的几何排除。若有长自由段，(3) 的常数未必成立。第二部分仅在 (8) 下给出必要次序，没有从一般同测对推出必有次临界包络，也未证明每个通过 (11) 的矩阵来自真实内件。本稿为纸笔推导，未作外部审查。
