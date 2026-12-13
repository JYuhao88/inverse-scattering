# 第三十八轮　真正的二重夹层可同时通过交替量、动量和正向光学检验

[第三十七轮的交替型](round-thirty-seven-skew.md) · [上轮的抽象对照](round-thirty-seven-fighter.md) · [第三十六轮的稳定线与双壁反演](round-thirty-six-inverse.md)

[主构造 7e55f86d2d668e5d](../../experiments/danus/signed-runs/round38-attack/7e55f86d2d668e5d.md) · [核验 8b24d5aa3d0bea8d](../../experiments/danus/signed-runs/round38-attack/verification.json) · [原始提案](../../experiments/danus/signed-runs/round38-attack/proposal.json) · [回执](../../experiments/danus/signed-runs/round38-attack/receipt.json)

## 1　结论与边界

任意给定 \(k>0\) 和实单位方向 \(d\)，存在严格嵌套的三维有界实解析严格凸体 \(I\Subset O\)。两体外域和夹层 \(Q=O\setminus\bar I\) 连通。夹层的完整 Dirichlet 特征空间在 \(k^2\) 恰好二重。主构造中 \(I\) 是球。

称复模态 \(w\) 为此实特征空间的复化中的元素。法向均取各自实体外法向，记
\[
 \begin{split}
   q_D&=\partial_{\nu_D}w,\quad \Gamma_D=\partial D,\\
   A(\omega)&=-\frac{1}{4\pi}\int_{\Gamma_D}
                 e^{-ik\omega\cdot x}q_D(x)\,dS_x,\\
   t&=\int_{S^2}|A|^2,\quad M=\int_{S^2}\omega|A|^2,\quad
   P_D=\int_{\Gamma_D}\nu_D|q_D|^2.
 \end{split}
\]
对 \(D=I,O\) 同一模式算出的 \(A\) 完全相同，这是**真实单层源的负远场**。记 \(K_D\) 为该实体真实出射外域 Dirichlet 到 Neumann 算子的虚部，采用实体外法向和未加权面积。这里不再任意指定正算子或修改传播核。

对**每个**非零复模态，同时有
\[
         t>0,\qquad M=0,\qquad
         P_I=P_O=2k^2(M-td)=-2k^2td .                                    \tag{1}
\]
对任意实平移和 \(R_d=d\times x\) 张成的空间中的 \(V,W\)，记
\(\mu_V=V\cdot\nu_D\)，\([V,W]=(V\cdot\nabla)W-(W\cdot\nabla)V\)。两壁都满足
\[
 \Im\int_{\Gamma_D}\overline{\mu_V q_D}\,K_D(\mu_W q_D)
       =-\frac14\int_{\Gamma_D}[V,W]\cdot\nu_D\,|q_D|^2=0.                  \tag{2}
\]
所以[上轮命题 1328372b99243997](../../experiments/danus/signed-runs/round37-skew/1328372b99243997.md)的三分量 \(H_D\) 在两张真实壁都为零。在这些模式中还能选取实部、虚部线性独立的一个，使
\[
                              k t=4\pi\Im A(d).                          \tag{3}
\]

但本例的微分稳定维数为 **\(r=0\)**。连任意单个复方向指数都不能在这对实体上匹配，当然没有原题中的同一束 \(e^{ikd\cdot x}\)、两次零总场迹、Sommerfeld 散射修正、完整复散射远场一致的反例。式 (1) 至 (3) 没有强制 \(q_D\) 等于指定单位入射实际产生的总场压力，也没有强制 \(A\) 是该物理实验的散射远场。原题中的量词保持不变。

## 2　从五重的不辐射球壳开始

先取 \(k=1,\ d=e_3\)，最后旋转、缩放。设 \(a<b\) 是正则球 Bessel 函数 \(j_2\) 的前两个正根。对半径 \(a,b\) 的同心球壳，乘半径后的第 \(\ell\) 阶径向算子为
\[
                      -\partial_r^2+\ell(\ell+1)/r^2 .
\]
二阶的 \(rj_2(r)\) 在两根之间无零点，故对应基态值 1。在 \((0,a)\) 上对同一函数用 Dirichlet 能量与零势比较，知 \(a>\pi\)。在 \((a,b)\) 上用第一正弦试验得
\[
              1\le\frac{\pi^2}{(b-a)^2}+\frac{6}{a^2},
                   \qquad b-a<2\pi .
\]
因此所有第二径向值都严格高于 1。各阶第一径向值随 \(\ell\) 严格递增，故完整重数为五。

写 \(\theta=x/|x|\)，\(s=\theta_3\)，\(\varphi\) 为方位角。选实球谐
\[
 \begin{array}{ll}
      Y_A=P_2(s)=(3s^2-1)/2,  &Y_B=(1-s^2)\cos 2\varphi,\\
      Y_C=(1-s^2)\sin 2\varphi,&Y_D=s\theta_1,\quad Y_E=s\theta_2 .
 \end{array}
\]
五个起始模态即 \(j_2(r)Y_i\)。以下列标 \(D,E\) 只在角函数和谱分支的下标出现，区别于实体下标 \(D=I,O\)。

只将外壁变成 \(r=b+h(\theta)\)，保持由绕 \(e_3\) 旋转 \(\pi/2\) 和镜射 \(x_2\mapsto-x_2\) 生成的八元群 \(D_4\) 不变。前面三列属于三个不同的一维表示，四分之一转的符号为 \(+,-,-\)，镜射再区分 \(B,C\)。末两列形成不可约实平面，四分之一转没有实特征向量。

所以五维谱簇中有光滑实分支 \(\lambda_A,\lambda_B,\lambda_C,\lambda_D=\lambda_E\)，伴随光滑实模态 \(u_i\)。具体地，取在外领圈内作径向改动的群等变微分同胚，乘体积变换所需的 Jacobian 平方根，酉拉回到原壳。在仅围住 1 的小围道上，\(H^2\cap H^1_0\) 到 \(L^2\) 的逆在小扰动下仍存在，故围道投影随有限参数光滑。把原归一基投影后乘 Gram 矩阵的正逆平方根，再推回新壳，得到群等变标架。压缩实对称矩阵保持上述三个实线与实平面，在平面上同四分之一转交换，故为标量。将各列乘回原始归一化因子，保持上述起始公式。椭圆正则性给出下文所需的光滑依赖。其余谱始终离开 1。

## 3　四项精确调谐

### 3.1　偶高度分裂谱簇

沿高度 \(h\) 的 Euler 导数满足
\[
 (-\Delta-1)u_i'=\lambda_i'u_i,\qquad
 u_i'|_{a}=0,\qquad
 u_i'|_{b}=-h j_2'(b)Y_i .
\]
同原模态作 Green 配对，得 \(\lambda_i'\) 为 \(\int_{S^2}hY_i^2\) 乘一个严格负常数。对群取平均后的平方为
\[
 \begin{split}
 W_A&=P_2^2,\qquad W_D=s^2(1-s^2)/2,\\
 W_B&=(1-s^2)^2(1+\cos4\varphi)/2,\qquad
 W_C=(1-s^2)^2(1-\cos4\varphi)/2 .
 \end{split}
\]
这四个均为实球面多项式，线性独立。先比较 \(\cos4\varphi\) 项，再依次在 \(s=1,0\) 取值，最后看 \(W_D\) 即可。

在其张成中取两个偶高度，使它们对 \(\lambda_A,\lambda_B\) 的一阶作用可逆。另取偶高度 \(h_0\)，使与 \(W_A,W_B,W_C,W_D\) 的四个积分依次为 \(0,0,1,1\)。还可给 \(h_0\) 加与这四项垂直的偶纬向多项式，第 4 节将用这一自由度。

### 3.2　奇高度调动量

暂时允许 \(\lambda_i\ne1\)，对继续的实模态 \(i=A,B\) 仍按固定波数 1 定义内球层源的负远场 \(A_i\)，记 \(g_i=\partial_r u_i|_a\)，并置
\[
                 \sigma_i=\int_{\Gamma_I}s g_i^2,\qquad
                 t_i=\int_{S^2}|A_i|^2 .
\]
在起点 \(\sigma_i=0\) 由反射奇偶性得到。单位球上的积分核 \(e^{-ia\omega\cdot\theta}\) 在第 \(\ell\) 阶的乘子是 \(4\pi(-i)^\ell j_\ell(a)\)。可对零阶公式 \(4\pi\sin|x|/|x|\) 施加齐次调和多项式的相应微分算子验证，缩并项均为零，径向系数由 \(r^\ell(r^{-1}\partial_r)^\ell j_0=(-1)^\ell j_\ell\) 给出。因此 \(j_2(a)=0\) 使起点 \(A_i=0\)，特别地 \(t_i'=0\)。

对 \(\ell\ne2\) 记 \(D_\ell\) 为第 \(\ell\) 阶径向 Helmholtz 解在 \(a\) 的径向导数，解的两端值分别为 0、1。该导数实且非零，由球壳完整谱与左端点初值唯一性保证。记 \(\mathcal D\) 为此球谐乘子，第 2 阶置零。

若 \(h\) 关于 \(s=0\) 为奇，则 \(\lambda'_i=0\)。径向分离变量给 \(g_i'\) 的非二阶部分为 \(-j_2'(b)\mathcal D(hY_i)\)。额外二阶项与 \(sY_i\) 正交，所以
\[
     \sigma_i'[h]=-2a^2 j_2'(a)j_2'(b)
                           \int_{S^2} hY_i\mathcal D(sY_i).                \tag{4}
\]
取
\[
    h_1=Y_A\mathcal D(sY_A),\qquad
    h_2=s(1-s^2)^2\cos4\varphi .
\]
\(sY_A\) 只有第 1、3 阶，所以 \(h_1\) 是奇纬向多项式，且 \(\sigma_A'[h_1]\ne0\)。\(h_2\) 不作用于 \(\sigma_A\) 的一阶项，而 \(sY_B\) 恰为纯第 3 阶，故 \(\sigma_B'[h_2]\ne0\)，这里用到
\(\int_{S^2}s^2(1-s^2)^4\cos4\varphi\cos^2 2\varphi>0\)。

### 3.3　把一阶条件提升为精确条件

两个偶控制与两个奇控制对
\[
                    (\lambda_A-1,\ \lambda_B-1,\
                       \sigma_A+2t_A,\ \sigma_B+2t_B)
\]
的导数矩阵可逆。前三节已验证两个对角块可逆，奇控制不影响谱的一阶项。方向 \(h_0\) 上四项导数全零，后两项因偶高度保持水平反射且起点振幅为零。故普通隐函数定理给出
\[
                  h(\epsilon)=\epsilon h_0+
                       \text{四个控制的线性组合},\qquad
                  \text{控制系数}=O(\epsilon^2)
\]
使四式精确为零。充分小的非零 \(\epsilon\) 使 \(C\) 与 \(D,E\) 以非零一阶速度离开 1。故剩下完整二重，不会有其他未计模态。所有高度均由有限个球面多项式给出，壁保持实解析及严格凸。

## 4　层源辐射非零，正向光学式可以精确校准

对列 \(A\)，选一项与四个权重正交的偶纬向多项式 \(u\) 加到 \(h_0\) 中。考察此方向的负远场在北极 \(d\) 处的导数。由第 3.2 节的球谐乘子和 \(P_\ell(1)=1\)，除去固定非零常数，得到 \(u\) 与 \(Y_A K\) 的配对，其中
\[
                K(s)=\sum_{\substack{\ell\ {\rm even}\\ \ell\ne2}}
                   (2\ell+1)(-i)^\ell j_\ell(a)D_\ell P_\ell(s).
\]
这是光滑实偶函数。球面 Fourier 核光滑，反复球面积分分部知 \(j_\ell(a)\) 快于任意负幂衰减。对充分大的 \(\ell\)，\(D_\ell\) 有界。因为 \(\ell(\ell+1)>b^2\) 时，乘半径的一维径向解从 \(a\) 端零值和单位导数出发，向 \(b\) 保持正且凸，故
\[
                    |D_\ell|\le\frac{b}{a(b-a)}.
\]
每个固定阶的 Legendre 多项式导数至多按次数多项式增长。

对每个偶数 \(\ell\ge4\)，\(j_\ell(a)\ne0\)，因为更高阶在球上的首正根严格大于 \(a\)。故 \(K\) 不可能为多项式。若 \(Y_A K\) 是多项式，则它在 \(Y_A\) 的两个不同内根处为零，整除 \(Y_A\) 后又会得到多项式 \(K\)，矛盾。由 Legendre 完备性，可选取次数大于四的偶 Legendre 多项式 \(u\) 使该配对非零。它自动与四个权重正交。给 \(h_0\) 加适当实倍的 \(u\)，就有 \(A_A(d)\) 的一阶导数非零。精确校正项不影响一阶。

对列 \(B\)，\(h_0Y_B\) 不能全在第 2 阶，否则因该表示在第 2 阶只占 \(Y_B\) 这一条线，\(h_0\) 将是常数。某个非二阶分量经 \(D_\ell\) 和 \(j_\ell(a)\) 后仍不为零。对 \(\ell=0,1\)，用 \(j_2=3j_1/r-j_0\) 和 \(j_0,j_1\) 无公共正根即可，高阶已说明。故两列在充分小的非零 \(\epsilon\) 时都满足 \(t_i>0\)。

## 5　为何所有组合都通过，仍没有真实一致的平面波

对同一模式，在 \(Q\) 中分别用整个指数和 \(\partial_j w\) 与 \(w,\bar w\) 作 Green 配对，得 \(A\) 在两壁相等、\(P_I=P_O\)。两条实线都由半转逐点固定，故 \(M,P_D\) 的水平分量为零。对 \(t\) 与两个竖直分量，\(A,B\) 两列的混合项被四分之一转的异号消去。单个实模态的负远场在对径点取共轭，所以平方模为偶，\(M=0\)。于是对任意 \(w=c_Au_A+c_Bu_B\) 有
\[
        t=|c_A|^2 t_A+|c_B|^2 t_B,\qquad
        P_D\cdot d=|c_A|^2\sigma_A+|c_B|^2\sigma_B=-2t .
\]
这给出 (1)。\(B\) 列在轴上的远幅因四分之一转变号而必须为零。故 \(u_A+i u_B\) 的远幅在 \(d\) 处非零。以非零复标量先调相位使正向虚部为正，再调大小使 (3) 精确成立。独立实相位不受影响。

两壁的真实 \(K_D\) 为实对称，并由各自外域问题的唯一性与旋转协变性而同四分之一转交换。将实模态取成 \(u_A,u_B\)，(2) 的交替配对在两个速度同时转过四分之一圈时变号。速度空间是水平平移面加上竖直平移、轴向旋转构成的固定平面。其二次外幂只由两个不变面积方向和两个四分之一转平面组成，没有特征值 \(-1\)。故配对恒零。换成任意复模态的两实相位，结果只乘一个实行列式。右边的括号是水平平移或零，也为零。

反设有单指数匹配，包括 \(z\cdot z=1\) 的复方向。由[双壁反演 0dc654d69ca030ca](../../experiments/danus/signed-runs/round36-inverse/0dc654d69ca030ca.md)，指数在 \(O\) 内应是某条模态外壁法导的出射单层势。两列模态都半转不变，故该指数也半转不变。取对数导数得 \(z\) 竖直，于是只能是实的 \(\pm e_3\)。但轴向入射令实际总场在四分之一转下不变，在夹层只能落在 \(A\) 这条实线的复化中。总场乘一个常数相位即变成实场，唯一延拓至内体整个外域，与沿轴无穷远处的单位振荡行波加衰减修正矛盾。若层势像中存在非零微分稳定空间，三个可交换偏导会给出共同特征向量，Helmholtz 方程强制其为单指数，仍矛盾。

将坐标替换为 \(kx\)，压力乘 \(k\)，面积乘 \(k^{-2}\)，幅度乘 \(k^{-1}\)，便得到任意 \(k>0\)。最后旋转使 \(e_3\) 变成指定方向 \(d\)。

## 6　两张壁各自都可以没有镜面或连续旋转

[无镜面与能量分离 140ba10b332affd0](../../experiments/danus/signed-runs/round38-marker/140ba10b332affd0.md) · [核验 0386f227681b5d44](../../experiments/danus/signed-runs/round38-marker/verification.json) · [回执](../../experiments/danus/signed-runs/round38-marker/receipt.json) · [原始提案](../../experiments/danus/signed-runs/round38-marker/proposal.json)

本节和下一节在保持第 1 节所有测试的前提下改掉内球。每张壁单独的完整欧氏等距群可以恰好为绕指定轴的四次循环群 \(C_4\)。仍有离散旋转对称，需要明确保留。

### 6.1　先区分外体的有向轴

把第 3 节的出发方向 \(h_0\) 改为 \(h_0+P_7(s)\)。这个高度仍在八元群下不变。奇项不改变谱的一阶导数。(4) 中的两项 \(Y_i\mathcal D(sY_i)\) 次数至多五，故也不改变 \(\sigma_i\) 的一阶导数。第 4 节取得的非零偶响应不会被这项抵消，因为实密度的奇响应在球面上纯虚，偶响应实。原四控制精确调谐和 \(O(\epsilon^2)\) 估计继续成立。

以 \(c\) 为一个实体的体积质心，定义中心调和矩
\[
        J_\ell=\int_D |x-c|^\ell
                  P_\ell\!\left(\frac{(x-c)_3}{|x-c|}\right)\,dx .
\]
在半径 \(b\) 的球上，\(\ell\ge2\) 时径向高度 \(u\) 给出导数
\(b^{\ell+2}\int_{S^2}P_\ell u\)。质心变化项为零，因为被积齐次调和多项式的一次偏导仍为正次数调和多项式，球平均为零。由
\[
                  P_2=W_A-\frac34(W_B+W_C)+3W_D
\]
得 \(\int P_2 h_0=9/4\)。同时 \(\int P_7(h_0+P_7)=\int P_7^2>0\)。所以外体 \(J_2,J_7\) 同时非零。又因 \(\int h_0(W_B-W_C)\ne0\)，而 \(h_0\) 的非纬向部分只含一项 \((1-s^2)^2\cos4\varphi\)，外壁赤道上的第四余弦系数也非零。

### 6.2　在已分开的谱簇上再消镜面

固定充分小的非零 \(\epsilon\)。再将内外壁分别沿以下两个高度变化同一个小参数 \(\delta\)。
\[
 \begin{split}
   &P_2(s)+P_3(s)+(1-s^2)^2(\cos4\varphi+s\sin4\varphi),\\
   &s(1-s^2)^2\sin4\varphi .
 \end{split}
\]
继续使用外壁上的四项控制重解四个约束，注意现在
\(\sigma_i=\int_{\Gamma_I}(\nu_I\cdot d)|q_{I,i}|^2\)。

这一步必须先固定 \(\epsilon\)。因为镜面已破，先前 \(B,C\) 的四分之一转符号相同。但两条谱支在这一步之前已经分开。故 \(A,B\) 分别在四分之一转的正负号空间中为单重，可在各自空间内用围道投影作光滑延续。两者同频也不相互混合。在 \(\delta=0\) 处相对于四个外壁控制的雅可比仍是八元群图上那个可逆矩阵。隐函数定理给足够小的非零 \(\delta\)，允许其依赖 \(\epsilon\)。正向振幅非零、两份 \(t_i>0\)、严格凸性和精确二重均保留。第 5 节的其余结论只用四分之一转，无须镜面。

对内体，同样的球上变分给出 \(J_2,J_3\ne0\)。外体的 \(J_2,J_7\) 及赤道第四余弦系数由连续性保留。每一体的质心在竖轴上，二阶中心矩阵因四分之一转为 \(\operatorname{diag}(h,h,v)\)。\(J_2\ne0\) 保证竖轴是单重特征方向，非零奇次中心矩再排除轴反向。每个欧氏对称固定质心，故必是保持竖坐标的水平正交变换，也固定原点。两张壁各自的赤道半径都是常数加非零第四余弦，旋转只能取 \(\pi/2\) 的整数倍，镜射只能为 \(\varphi\mapsto j\pi/2-\varphi\)。后者反转第四正弦，和两壁其他纬线上的非零正弦系数矛盾。控制项都没有正弦，无法抵消此项。

## 7　真实能量会揭穿这一对照

给定任意 \(L>1\)，上述两步参数还可选到使两张壁对**全部**非零复模态都满足
\[
 \mathcal E_D
    :=\sum_{j=1}^3\int_{\Gamma_D}\overline{\nu_{D,j}q_D}\,
                                       K_D(\nu_{D,j}q_D)
             > L\,2k^3(t-d\cdot M).                                      \tag{5}
\]
实际一致的单束场要求等号 \(\mathcal E_D=2k^3(t-d\cdot M)\)，没有 \(L\)。

在原来的同心球种子，对完整五维空间都有 \(t=0\)。但任意非零模态都有非零法导，否则边界 Cauchy 唯一性迫使它为零。至少一个 \(\nu_{D,j}q_D\) 非零。真实 \(K_D=kG_D^*G_D\) 严格正，因为出射 Dirichlet 数据到远场映射 \(G_D\) 由 Rellich 引理单射。故在种子五维复系数单位球上，\(\mathcal E_D\) 对每张壁都有严格正下界。

这两种二次型可在移动的五维谱标架上连续计算，包括仅用来作估计的非共振列。壁迹光滑收敛，远幅公式直接给出 \(t\) 连续。为验证出射能量连续，可在固定大球上用精确球面出射 Dirichlet 到 Neumann 条件截断，在领圈内拉回移动壁。光滑提升边值后，零内壁迹的 \(H^1\) 变分算子在算子范数下趋于原算子。球面出射算子实部非正，可由[球 Hankel 正系数公式](../../experiments/danus/signed-runs/round36-strict/7398b71451c19f37.md)得知。加紧的 \(L^2\) 项即有强制性，再用出射唯一性得原算子可逆。逆连续性和固定外环带正则性给出远场收敛，所以 \(\mathcal E_D\) 连续。

因此在充分小邻域内，单位系数上的 \(\mathcal E_D\) 保持一致正下界，而 \(t\) 可任意小。先取 \(\epsilon\)，再取 \(\delta\)，最后利用 \(M=0\) 和齐次性即得 (5)。缩放时两端都乘 \(k\)，比值不变。

若真有匹配，\(A\) 是实际散射远幅。三个出射场 \((\partial_j-ikd_j)U\) 在壁上的值为 \(\nu_{D,j}q_D\)，远幅为 \(ik(\omega_j-d_j)A\)。平方求和再乘 \(k\) 给所需等式。故即使交替型、动量、正向光学式都精确成立，辐射能量仍可相差任意大倍数。这里没有证明任何实际 \(m=2,r=1\) 的几何一定触发这项不等式。

## 8　附录　背向余项为零时，如何固定入射归一化

[动量像与背向余项 f61e7c063d121eae](../../experiments/danus/signed-runs/round38-physical/f61e7c063d121eae.md) · [核验 8af38000b048ed90](../../experiments/danus/signed-runs/round38-physical/verification.json)

[正向秩校准 c64f507746b2d00f](../../experiments/danus/signed-runs/round38-calibrate/c64f507746b2d00f.md) · [核验 dfdef23eb87d314d](../../experiments/danus/signed-runs/round38-calibrate/verification.json) · [回执](../../experiments/danus/signed-runs/round38-calibrate/receipt.json) · [原始提案](../../experiments/danus/signed-runs/round38-calibrate/proposal.json)

现在回到任意严格嵌套光滑双壁和给定方向 \(d\)，仍要求完整重数二。实模态基为 \(w_1,w_2\)，对 \(c=x+iy\in\mathbb C^2\) 记 \(w_c=\sum c_jw_j\)，\(q_c,A_c,t_c,P_c,M_c\) 使用第 1 节的定义。以下 \(q_p,A_p\) 在下标 \(p=1,2\) 时指实基的压力和负远幅。令
\[
       W=\left(\int_{S^2}\overline{A_p}A_q\right)_{pq},\qquad
       B=[x,y],\qquad \delta(c)=\det B.
\]
这里额外要求 \(W>0\)。实源给 \(A_{\bar c}(\omega)=\overline{A_c(-\omega)}\)，故 \(W\) 实对称，且
\[
               M_c=\delta(c)\,m
\]
对某个固定实三向量 \(m\) 成立。本附录用 \(m\) 指一阶矩向量，夹层重数已固定为二。

若真实平面波匹配，令 \(c\) 是单位入射实际总场在夹层的系数，必有 \(\delta(c)\ne0\)。本节与后两节专门考察
\[
          Z=i C A_c(-d)-\int_{S^2} A_c(\omega)A_c(-\omega)=0,
                        \qquad C=\frac{4\pi}{k}.                        \tag{6}
\]
这是附加分支，不能由任意真实匹配直接假定。由[本轮动量像定理](../../experiments/danus/signed-runs/round38-physical/f61e7c063d121eae.md)，若全部非零 \(h\) 都有
\[
                   \left|\frac{M_h-P_h/(2k^2)}{t_h}\right|\le1 ,
\]
则任何真实匹配必有 (6)。第 1 至 7 节的构造满足这个条件，动量像恒为同一个 \(d\)。

把两份正向读数写为
\[
  a=(A_1(d),A_2(d))^\top=u+iv,\qquad
  D_0=C[v,u],\quad J=\begin{pmatrix}0&1\\-1&0\end{pmatrix},
                       \qquad\Delta=\det W .
\]
由对径关系，(6) 等价于 \(c^\top W c=iC\bar a^\top c\)。再联合 \(t_c=C\Im(a^\top c)\) 的正向光学式，分实虚部得到
\[
       x^\top W x=Cv^\top x,\qquad y^\top W y=Cu^\top y,\qquad
       2x^\top W y=C(u^\top x+v^\top y).
\]
这恰好说明 \(B^\top W B=\operatorname{sym}(B^\top D_0)\)，其中 \(\operatorname{sym} F=(F+F^\top)/2\)。因为 \(B\) 可逆，
\[
       W=\operatorname{sym}(D_0 B^{-1}),\qquad
       \boxed{\,D_0\text{ 可逆},\qquad B=(W+\lambda J)^{-1}D_0,\quad
                                        \lambda\in\mathbb R\,}.         \tag{7}
\]
确实 \(\det(W+\lambda J)=\Delta+\lambda^2>0\)。反向，若 \(D_0\) 可逆，所有满足 (6) 及光学式的独立两相系数恰由这个单参数给出。这里尚未加入动量和其它物理条件。

所以第 1 至 7 节的构造不仅能被式 (5) 的能量判据排除，还能被式 (7) 的秩判据排除。真实匹配方向若有只能是指定 \(d\)，继而 (6) 必须成立。然而四分之一转变号的 \(B\) 列在 \(d\) 处振幅为零，\(D_0\) 至多一秩。我们在 (3) 中校准了正向光学式，任一独立两相的这种校准都不可能同时使 \(Z=0\)。

## 9　动量矩阵怎样进一步缩小参数

从 \(B^\top D_0\) 的上下非对角元作差，并用 \(B^\top JB=\delta(c)J\)，得
\[
     C\Re A_c(d)=2\lambda\delta(c).
\]
令 \(\tau=\lambda/\sqrt\Delta,\ \kappa=(1+\tau^2)^{-1/2}\)，
\(O_\tau=\kappa(\mathrm{Id}-\tau J)\)，\(D'=W^{-1/2}D_0\)，\(U=D'D'^\top\)。利用 \(W^{-1/2}JW^{-1/2}=J/\sqrt\Delta\)，有
\[
 W^{1/2}B=\kappa O_\tau D',\qquad
 t_c=\kappa^2\operatorname{tr}U,\qquad
 \delta(c)=\kappa^2\det D_0/\Delta .
\]
从而
\[
         \rho=\frac{\delta(c)}{t_c}
               =\frac{\det D_0}{\Delta\,\operatorname{tr}U}
\]
与参数无关。若 \(U\) 是标量阵，则 \(D'\) 为正交阵的非零标量倍，\(D'(1,i)^\top\) 落在 \(J\) 的一条复特征线上，\(O_\tau\) 只改变相位。所有 \(\lambda\) 对应同一条复射影线。

定义
\[
            S_j=\left(\int_{\Gamma_D}\nu_{D,j}q_pq_q\right)_{pq}.
\]
实际平面波匹配还有双线性压力恒等式
\(\int_{\Gamma_D}\nu_D q_c^2=-8\pi ik d\,A_c(-d)\)，由出射配对取不带共轭的总场得到。结合 (6)，矩阵 \(N_j=S_j+2k^2d_j W\) 满足 \(c^\top N_jc=0\)。该矩阵实对称，所以 \(B^\top N_j B\) 等对角且非对角元为零。其迹由动量式给出 \(2k^2\delta(c)m_j\)，因而
\[
                \boxed{\ S_j+2k^2d_jW
                       =k^2m_j\,\delta(c)B^{-\top}B^{-1}\ }.           \tag{8}
\]
每个非零 \(m_j\) 都必须给出同一份实对称定号矩阵 \(H=N_j/(k^2m_j)\)，且 \(\det H=1\)。当 \(m\ne0\) 时，\(H\) 已由壁面数据指定。又有
\[
       W^{-1/2}HW^{-1/2}
              =\frac{\det D_0}{\Delta}\,O_\tau U^{-1}O_\tau^\top .
\]
若 \(U\) 非标量，它在平面旋转中的稳定子只有 \(\mathrm{Id},-\mathrm{Id}\)。\(O_\tau\) 的角度属于开区间 \((-\pi/2,\pi/2)\)，故至多一个 \(\lambda\) 能实现指定的 \(H\)。联合标量情形的前述观察，\(m\ne0\) 时射影候选至多一条。

## 10　双壁的六项平移配对

用整个平移 Gram 阵可以比 (5) 再多使用非对角数据。对 \(1\le j,\ell\le3\)，取实对称矩阵
\[
 \begin{split}
 W_{j\ell}&=\left(\int_{S^2}\omega_j\omega_\ell
                                     \overline{A_p} A_q\right)_{pq},\\
 E_{j\ell,D}&=\operatorname{sym}_{p,q}
        \left(\int_{\Gamma_D}(\nu_{D,j}q_p)K_D(\nu_{D,\ell}q_q)\right)_{pq},\\
 Q_{j\ell,D}&=\frac{E_{j\ell,D}}{k^3}-W_{j\ell}
                      -d_j d_\ell W+\rho(d_jm_\ell+d_\ell m_j)W .
 \end{split}
\]
第一式由对径关系及权重的偶性知为实矩阵。将两个出射平移场的辐射配对取实部，得到
\[
 \operatorname{tr}(B^\top E_{j\ell,D}B)
      = k^3\int_{S^2}(\omega_j-d_j)(\omega_\ell-d_\ell)|A_c|^2 .
\]
用 \(M_c=\rho\,t_c\,m\) 展开。令 \(L(\lambda)=(\operatorname{adj}W-\lambda J)D_0\)，由 (7) 有 \(B=L(\lambda)/(\Delta+\lambda^2)\)，消去分母得
\[
               \operatorname{tr}
           \big(L(\lambda)^\top Q_{j\ell,D}L(\lambda)\big)=0.            \tag{9}
\]
每壁六项都是同一实参数的至多二次式。

当 \(U\) 非标量时，任意一项恒为零等价于矩阵 \(Q_{j\ell,D}\) 自身为零。事实上，对任一实对称矩阵 \(Q\)，
\[
   \kappa^{-2}\operatorname{tr}(B^\top Q B)
       =\operatorname{tr}\big(W^{-1/2}QW^{-1/2}O_\tau U O_\tau^\top\big).
\]
对角化 \(U\) 后，非零无迹部分的旋转给出 \(\cos(2\arctan\tau)\) 和 \(\sin(2\arctan\tau)\) 两项，正迹给出常数项。这三个函数线性独立，因而恒零迫使 \(Q=0\)。尤其在 \(m=0\) 且 \(U\) 非标量时，只要有一壁的一个矩阵不为零，就只剩至多两个实参数。这里得到的仍是必要条件，未证明全部几何都被排除。

<a id="wall-rank-eight"></a>

## 11　独立附录　任意单张紧壁上的二阶导数迹秩为八

[无前驱证明 80bc58128ff98bc0](../../experiments/danus/signed-runs/round38-eight/80bc58128ff98bc0.md) · [核验 741d94ac006cce9a](../../experiments/danus/signed-runs/round38-eight/verification.json) · [原始提案](../../experiments/danus/signed-runs/round38-eight/proposal.json) · [回执](../../experiments/danus/signed-runs/round38-eight/receipt.json)

这一节不需要前面构造的几何或精确二重性。设 \(\Gamma\) 是有界实体的光滑紧连通边界，\(\nu\) 为实体外法向。设 \(F\) 是非零实或复 Helmholtz 解，在包含整张壁某一侧领圈的连通开集内有定义，光滑到壁且 \(F|_\Gamma=0\)。内、外两侧的任一侧都可以。

**定理。** 若实常对称矩阵 \(H\) 和实常向量 \(b\) 满足
\[
                  H:\nabla^2 F+b\cdot\nabla F=0
                                \qquad\text{在 }\Gamma\text{ 上},
\]
则 \(H\) 为标量矩阵且 \(b=0\)。因此取三个一阶偏导数及五个无迹二阶偏导数的值迹，它们的实秩恰为八。若 \(F\) 为实场，或等于实场乘常数，复秩也为八。任一包含这种非零实场的复微分稳定空间，值迹秩至少八，空间本身维数至少九。一般复场的复秩不由此直接得到。

[第三十五轮的输运公式](round-thirty-five-transport.md)适用于更一般的场系数。[第三十六轮的开稠密定理](round-thirty-six-attack.md)允许高阶算子和形变。本节专论常系数一、二阶算子的单次壁迹，在原来固定壁上不需要第二张壁、匹配、涡点、凸性或形变。

### 11.1　从壁迹得到带漂移的散度恒等式

置 \(q=\partial_\nu F,\ h=\nu\cdot H\nu,\ W=H\nu-h\nu\)。\(q\) 的非零点稠密，否则在某个开片上零 Cauchy 数据使跨壁补零后仍在分布意义满足 Helmholtz，椭圆正则性和唯一延拓给出矛盾。不必假设在任何支撑点 \(q\ne0\)。

取 \(S=\nabla_\Gamma\nu\)，球面上为正。由于 \(F\) 的值迹为零，其梯度为 \(q\nu\)，切向 Hessian 为 \(qS\)，混合项为 \(\nabla_\Gamma q\)，法法项由方程为 \(-q\operatorname{tr}S\)。常矩阵条件给
\[
                  \operatorname{div}_\Gamma W=(H_{\tan}-h\mathrm{Id}):S .
\]
故假设化为
\[
        2W\cdot\nabla_\Gamma q+(\operatorname{div}_\Gamma W+b\cdot\nu)q=0 .
\]
乘 \(\bar q\) 取实部再作分部积分，对每个实光滑测试函数 \(\psi\) 都有
\[
        \int_\Gamma |q|^2\psi\, b\cdot\nu
            =\int_\Gamma |q|^2 W\cdot\nabla_\Gamma\psi .                 \tag{10}
\]

### 11.2　两个支撑盖与一次指数权

记 \(\lambda=\max\operatorname{spec} H\)，\(E\) 为其本征空间。对每个单位 \(e\in E\)，有
\[
               W\cdot e=(\lambda-h)\nu\cdot e,\qquad \lambda-h\ge0 .
\]
在所有 \(e\cdot x\) 最高点，实体的外法向均为 \(e\)。由紧性，取充分高的盖 \(e\cdot x>s\)，整个盖上 \(\nu\cdot e>1/2\)。取非负光滑非减函数 \(\chi\)，在 \(s\) 及其左侧为零，在右侧为正。用 \(\psi=\chi(e\cdot x)\) 测试 (10)，右边非负。因 \(\int |q|^2\chi>0\)，除以此权重积分后让 \(s\) 上升至最高值。盖内法向一致趋于 \(e\)，所以 \(b\cdot e\ge0\)。对 \(-e\) 重做，得 \(b\cdot e=0\)。这对整个 \(E\) 成立。

若 \(E\) 是全空间则结论已得。否则 \(b\perp E\)，可取常向量 \(u\) 满足 \((H-\lambda\mathrm{Id})u=b\)。此时
\[
                    W\cdot u=b\cdot\nu+(\lambda-h)\nu\cdot u.
\]
把 \(\psi=\chi(e\cdot x)e^{(u+\tau e)\cdot x}\) 代入同一恒等式，消掉 \(b\cdot\nu\) 后得
\[
      0=\int_\Gamma |q|^2 e^{(u+\tau e)\cdot x}(\lambda-h)
                 [\,\chi(\nu\cdot u+\tau\nu\cdot e)+\chi'\nu\cdot e\,] .
\]
取 \(\tau>2|u|\)，中括号在整个开盖上严格为正。由 \(q\) 非零点稠密及连续性，整个盖上 \(\lambda=h\)，即 \(\nu\in E\)。

取任意非零 \(v\in E^\perp\)。此常向量在盖上处处切于壁面，同时保持 \(e\cdot x\) 不变。从最高点 \(x_0\) 沿它积分得到直线 \(x_0+t v\)，始终保持最高高度。每个有限端点仍在闭壁上且在开盖内，可以继续局部流，故整条直线都在紧壁上，不可能。这就证明 \(E\) 是全空间。

### 11.3　维数与复系数范围

\(H\) 的标量部分作用于零迹时由 \(\Delta F=-k^2F\) 自动消失。限制到无迹矩阵，剩下 \(5+3\) 个实独立方向。对实场可将复关系分为两条实关系。在微分稳定空间中这八个方向都有原像，另有原来的非零 \(F\) 属于值迹核，故维数至少九。相同论证在任意 \(n\ge2\) 给出值迹秩 \(n+n(n+1)/2-1\)。

## 12　书面补注　从三阶导数起的局部增量和总迹秩八时的刚性

**本节未单独送审。** 使用第 11 节的一壁假设，以下返回三维，先取非零实整 Helmholtz 场 \(F\)，\(F|_\Gamma=0\)。令 \(\mathcal T_j(F)\) 为空间全体不超过 \(j\) 阶笛卡尔导数限制到壁后张成的实线性空间。这里和下面的增长都是对**同一张固定壁**计算。

### 12.1　高阶消失点直接贡献新迹

在 \(p\in\Gamma\) 处设 \(F\) 的消失阶为 \(m\ge3\)。其非零首项 \(P_m\) 是齐次调和多项式。以 \(p\) 为原点，将壁写为切平面上的光滑图 \(x_3=\varphi(x_1,x_2)\)，\(\varphi=O(|x'|^2)\)，正第三轴取作 \(\nu(p)\)。由零迹，\(P_m(x',0)=0\)。而
\[
                 R_{m-1}(x')=\partial_3 P_m(x',0)
\]
不为零，否则调和方程从两个零 Cauchy 数据依次递推，给出 \(P_m=0\)。

对 \(3\le j\le m\)，每个至多 \(j-1\) 阶导数限制到壁后至少消失 \(m-j+1\) 阶。对阶数 \(j\) 的导数，限制到壁所得 \(m-j\) 次齐次项，恰是相同导数作用在 \(P_m\) 后限制到切平面的结果。图函数从二次开始，不会改变此项。取一个固定法向导数和 \(j-1\) 个固定切向导数，得到
\[
 \dim\mathcal T_j(F)-\dim\mathcal T_{j-1}(F)
   \ \ge\ \dim\operatorname{span}
       \{\partial_{x'}^\alpha R_{m-1}:|\alpha|=j-1\}.
\]
每个右端至少为一。由第 11 节 \(\dim\mathcal T_2(F)=8\)，所以 \(\dim\mathcal T_m(F)\ge m+6\)。例如只要有一个三阶或更高消失点，三阶迹就确实增加。对多个点可以用同一空间坐标中的 \(j\) 阶常系数算子，同时取各点对应的最低次面上 Taylor 项。此联合线性映射的秩也是该步的下界，**不能**在未查独立时把各点的秩直接相加。

### 12.2　第三阶没有新迹时的固定壁约束

若 \(\dim\mathcal T_3(F)=8\)，则每个三阶导数在壁上是前两阶导数的常系数线性组合。把一阶和所有二阶导数列成向量 \(J_F\)，包含恒为零的二阶迹收缩亦无妨。存在常矩阵 \(C_1,C_2,C_3\)，沿任意光滑壁上曲线 \(\gamma\) 有
\[
     \frac{d}{dt}J_F(\gamma(t))
          =\sum_{i=1}^3\dot\gamma_i(t)\,C_i J_F(\gamma(t)).
\]
第一阶的变化只用二阶，第二阶的变化才用上述迹关系。沿曲线的线性常微分方程唯一性和壁的连通性说明，\(J_F\) 不会在任何一点全零。否则整壁梯度都为零，与 Cauchy 唯一性矛盾。由第 11 节的壁面 Hessian 公式，
\[
            q_F(p)=0\quad\Longrightarrow\quad
                     \nabla_\Gamma q_F(p)\ne0,\qquad q_F=\partial_\nu F .
\]
这段常微分方程论证即使只在一侧光滑到壁也成立。它没有假定矩阵彼此交换，也没有把仅在壁上成立的关系继续到体内。

### 12.3　有限实稳定空间的等号情形

设 \(V\) 为非零有限维**实** Helmholtz 解空间，在三个笛卡尔偏导下都稳定，所有函数光滑到壁。假设其整张壁上的总值迹秩恰为八，且核 \(H_0=\{G\in V:G|_\Gamma=0\}\) 非零。对每个非零 \(G\in H_0\)，由第 11 节和迹秩上界，\(\dim\mathcal T_3(G)=8\)。于是对每个 \(p\in\Gamma\)，线性映射
\[
       H_0\longrightarrow\mathbb R\oplus T_p\Gamma,\qquad
       G\longmapsto(q_G(p),\nabla_\Gamma q_G(p))
\]
单射。因此 \(1\le\dim H_0\le3\)。

另一方面 \(\dim_{\mathbb R}V\) 必为偶数。在复化上同时上三角化三个可交换的偏导，每个联合对角三元组 \(\lambda\) 都满足 \(\sum\lambda_j^2=-k^2\)，不可能全部为实数。实向量避开有限个与 \(\Im\lambda\) 正交的平面，可使相应实线性组合没有实本征值。其非实根共轭成对，给出偶性。故
\[
                     \dim H_0=2,\qquad\dim V=10 .
\]
每个非零 \(G\in H_0\) 单独产生的微分轨道也有至少九个独立向量，并有同样的偶性，所以必张满 \(V\)。结论要求实稳定空间本身的**总**值迹秩为八。不能只从 \(\mathcal T_3(F)\) 秩八推断所有更高阶均不增加。

### 12.4　共同零点与壁的拓扑

在第 12.3 节条件下，任取 \(H_0\) 实基，令两列法导为 \(q_1,q_2\)。考虑切向量场
\[
                  X=q_1\nabla_\Gamma q_2-q_2\nabla_\Gamma q_1 .
\]
它只在共同零点消失。否则在某个点用非零系数组合 \((-q_2(p),q_1(p))\) 可使法导及其面梯度同时为零，违背上面的单射性。共同零点处两个面梯度必独立。在正交切标架中 \(X\) 的线性化为
\[
            \nabla q_2\,(\nabla q_1)^\top-\nabla q_1\,(\nabla q_2)^\top,
\]
其行列式为两个面梯度所张平行四边形面积的平方，严格为正。因此所有零点都孤立且指标为 \(+1\)。由 Poincaré–Hopf 定理，零点数等于 \(\chi(\Gamma)\)。紧连通可定向闭曲面只剩两种可能，球面型有且仅有两个共同零点，环面型没有共同零点。若壁的亏格至少二，就不能出现第 12.3 节的秩八等号情形。

这些下界只作用于有非零零迹成员的微分轨道。尚未证明从一束实指数匹配就会产生这样的实成员。
