# 第三十六轮　返回射线、双向约束与负曲率闭测地线

[上轮薄层估计](round-thirty-five-axis.md) · [球腔对照](round-thirty-five-rays.md) · [双向返回提案](../../experiments/danus/signed-runs/round36-return/proposal.json) · [平面孔提案](../../experiments/danus/signed-runs/round36-ellipse/proposal.json)

## 1　物理问题与结论

固定三维有界、非空、连通、光滑声软内体 \(I\)，其边界 \(\Sigma\) 及外域均连通。外法向为 \(\nu\)，令 \(L_t=\{y+s\nu(y):y\in\Sigma,\ 0<s<t\}\)。任取有限 \(A\ge0,K>0\)，考虑光滑有界连通、外域连通的 \(O\)，满足 \(\bar I\subset O\) 和
\[
 L_{\delta-A\delta^3}\subseteq G:=O\setminus\bar I
        \subseteq L_{\delta+A\delta^3},\qquad 0<k\delta\le K.       \tag{1}
\]
两次实验都是同一束 \(e^{ikd\cdot X}\)，\(d\in S^2\) 为实方向，总场满足 Dirichlet 零边值，散射项满足 Sommerfeld 条件。匹配指**所有观测方向的复远场相同**。允许 \(k,d,O\) 随 \(\delta\) 改变，没有对 \(O\) 作法图、统一导数、谱重数或对称性假设。以下阈值针对每个固定 \(I,A,K\)。

本轮的必要条件容许从内壁发出的射线返回。它要求每次真正进入内体时，法向分量必须落在由同一个 \(b\) 决定的有限集合。**一条完整表面测地线上的两族射线必须同时满足这个限制。** 在某些几何中这已不可能。在圆环面内赤道，两族射线却都精确满足，因而还需要第 6 节的定量交换子。

结论只涉及 (1) 的近等厚薄层与有界的 \(k\delta\)。一般不等厚比较、边界相交、\(k\delta\to\infty\) 以及普遍唯一性都还未解决。

## 2　双向进入定理

若存在 \(\delta\downarrow0\) 的匹配序列，则可取子列使 \(k\delta\to b\in[\pi,K]\)，写
\[
 c_p=\frac{\pi p}{b},\quad \alpha_p=(1-c_p^2)^{1/2},\qquad
               p=1,\ldots,\lfloor b/\pi\rfloor .
\]
存在非空紧集 \(S\subset T\Sigma\)，每个状态 \((y,w)\) 的切向速度 \(|w|=\alpha_p\)，并有以下性质。

1. 对每个 \((y,w)\in S\) 和 \(\sigma=\pm1\)，令 \(v=\sigma w+c_p\nu(y)\)。则
   \[
   0<t=\inf\{s>0:y+sv\in I\}<\infty,\qquad z=y+tv,
   \quad-\nu(z)\cdot v=c_q,\quad
   (z,\sigma\Pi_{T_z\Sigma}v)\in S.                                \tag{2}
   \]
   这里的 \(I\) 是开实体。**可以中途擦过任意多个边界点，只要没进入实体。** 第一次真正进入的端点必须横截。更新后的状态仍在 \(S\)，故可以继续迭代。
2. 若 \(|w|>0\)，则沿初值 \((y,w/|w|)\) 的整条单位速表面测地线 \(\gamma\)，都有 \((\gamma(s),|w|\dot\gamma(s))\in S\)。若 \(S\) 只有零速度，则至少存在一条完整单位速测地线满足 \((\gamma(s),0)\in S\)。

因此，对所有可能的 \(b,p\) 和每条完整有向测地线，只需在某个时刻使
\[
                  -\alpha_p\dot\gamma(s)+c_p\nu(\gamma(s))
\]
对应的射线不进入实体、以切向首次进入，或横截进入时法向分量不在上述有限表中，就能推出存在统一的 \(\delta_0>0\)，使 (1) 对所有 \(0<\delta<\delta_0\) 均无匹配。\(K<\pi\) 时已经没有可能的 \(b\)。

## 3　从两壁真实法向迹到射线

### 3.1　夹层的有限阶分解

设 \(h=\delta+A\delta^3\)。Rellich 和唯一延拓给出 \(I\) 的总场在外壁也为零，把它缩放为 \(\|u\|_{L^2(G)}=1\)，记入射振幅为 \(C>0\)，\(Q=h^{3/2}\partial_\nu u|_\Sigma\)。把夹层场零延拓到大管，法向 Poincaré 不等式给出 \(kh\ge\pi-o(1)\)。取 \(kh\to b,\ d\to d_*\)。

使用[上轮证明](../../experiments/danus/signed-runs/round35-gcc/28aba18531ea6c12.md)第 1 至 4 步中施加射线假设以前的估计。\(Q\) 在 \(L^2\) 有界，\(h^{3/2}(C+\|u\|_{L^1(B)})=O_B(1)\)，\(B\) 为任意固定大球。以 \(D_h\) 表示酉移到 \(\Sigma\) 的中面正 Laplace 算子，主度量 \(g_h=g+O(h)\) 在各阶光滑范数成立。存在固定有限个 \(f_p\) 使
\[
 \begin{split}
 &\sum_p\|f_p\|_2^2=1+o(1),\qquad
 \|(h^2D_h-b_{p,h})f_p\|_2\le Ch^2,\quad b_{p,h}=(kh)^2-\pi^2p^2,\\
 &Q=\sqrt2\pi\sum_p p f_p+O_{H^{-2}_h}(h).                       \tag{3}
 \end{split}
\]
\(H^2_h\) 的 \(j\) 阶导数带权 \(h^j\)，额外光滑密度与 1 之差为 \(O(h)\)，已并入误差。下文估计的常数与入射振幅 \(C\) 由语境区分。

取子列得非负半经典测度 \(\mu_p\)，支于 \(|\xi|_g^2=b_p=b^2-\pi^2p^2\)，在 \(|\xi|_g^2\) 的 Hamilton 流下不变。这里用半密度坐标及核
\[
 (2\pi h)^{-2}\int e^{i(y-z)\cdot\xi/h}a(y,\xi)\,d\xi
\]
定义局部 \(\operatorname{Op}_h(a)\)，输入带坐标片截断。非负性可由 \(A^*A\) 主符号为 \(|a|^2\) 得到，再对非负测试用加小正数开平方逼近。各 \(f_p\) 的缩放梯度有界，故频率尾部一致小，测度总质量之和为 1。不同 \(p\) 的能量面互不相交，(3) 的误差经紧支符号算子作用后在 \(L^2\) 为 \(O(h)\)。于是 \(Q\) 在紧支符号上的测度是
\[
              \mu=2\pi^2\sum_p p^2\mu_p,\qquad
 S=\{(y,-\xi^\sharp/b):(y,\xi)\in\operatorname{supp}\mu\}.         \tag{4}
\]
这里没有断言 \(Q\) 的全部 \(L^2\) 质量都落在有限频率范围。负号来自读取壁上余向量 \(\xi\) 时要用反向振荡测试。正速度轨道的测地不变性立即成立。

### 3.2　实际入射振幅比一般估计小

若光滑实相位 \(\phi_h\) 及固定紧支振幅的导数一致有界，且 \(|d\phi_h|_{g_h}^2\) 与各 \(b_{p,h}\) 一致分离，则
\[
                   \int Q a_h e^{i\phi_h/h}\,dS=O(h).             \tag{5}
\]
将振幅除以 \(|d\phi_h|^2_{g_h}-b_{p,h}\)，把 \(h^2D_h-b_{p,h}\) 移到振荡函数上，除主项外只余 \(h\) 乘导数一致有界的振幅。用 (3) 即得。

在接近 \(-d_*\) 的方向选支撑平面法向，使 \(d_*\) 在该面上的切投影长度避开所有 \(\alpha_p\)。在支撑点发射 \(\omega=-d\) 的试验平面波束。它向前逃逸，附近窄束同样如此。写 \(t=\omega\cdot X,\ \Pi_\omega X=X-t\omega\)，选
\[
 V=e^{ik\omega\cdot X}\chi(t)\sum_{j=0}^3 k^{-j}a_j,\quad
 a_0=\beta(\Pi_\omega X),\qquad 2i\partial_t a_j=-\Delta a_{j-1}.
\]
沿直线积分保留横向紧支撑。\(\beta\ge0\) 有固定正积分，\(\chi\) 在壁后实体内部从 0 升至 1，在远离包围球处降至 0。对 \(I\) 的整个外域作 Green 配对，
\[
                 \int_\Sigma QV=h^{3/2}\int u(\Delta+k^2)V .
\]
左侧由 (5) 为 \(O(h)\)。无截断导数项为 \(O(k^{-3})\)。远截断上的散射项代入
\[
 h^{3/2}u_s(X)=-\int_\Sigma e^{ik|X-Y|}Q(Y)/(4\pi|X-Y|)\,dS_Y.
\]
相位 \(\omega\cdot X+|X-Y|\) 沿 \(\omega\) 导数有正下界，分部四次亦得 \(O(k^{-3})\)。远截断上的入射项为 \(h^{3/2}C(-2ik\int\beta+O(1))\)。故有定量界
\[
                             k h^{3/2} C=O(h).                    \tag{6}
\]
这里第 2 节只需右端 \(o(1)\)，第 6 节要用一阶精度。

把 \(u_s\) 的复远场记为 \(F\)。表示式给出 \(\|F\|_\infty=O(h^{-3/2})\)，通量守恒给
\[
                   k\int_{S^2}|F|^2=4\pi C\,\operatorname{Im} F(d).
\]
确切地说，总通量与平面波自通量都是零，出射自通量为等式左侧。将平面波和散射场交叉项用大球内 Green 公式计算，得到右侧的负值。因而 \(h^{1/2}\|F\|_2=o(1)\)。

### 3.3　双向直线测试及擦边项

在一个小角度坐标片上用球面面积测度，设
\[
  T_aQ(\omega)=(2\pi h)^{-1}\int_\Sigma
               e^{ik\omega\cdot Y}a(Y,\omega)Q(Y)\,dS_Y .
\]
对各阶导数一致有界的振幅，**未归一**算子 \(2\pi hT_a\) 的 \(L^2\) 算子范数为 \(o(1)\)。其与伴随复合的核一致有界，对 \(Y\ne Z\)，相位 \(\omega\cdot(Y-Z)\) 除两个任意小角帽外非驻，故核逐点趋于零。由平方核的控制收敛即可。对伴随施加至多两次 \(h\) 缩放的壁面导数后结论不变。因此 (3) 的 \(H^{-2}_h\) 误差即便经 \(T_a\) 的 \(h^{-1}\) 放大，仍为 \(o(1)\)。

若支撑上 \(b^2|\Pi_{T_Y\Sigma}\omega|^2\) 与所有 \(b_p\) 分离，则 \(\|T_aQ\|_2=o(1)\)。对每个 \(f_p\) 重复 (5) 除主符号的论证，方程残差放大后为 \(O(h)\)，余下是未归一算子作用于有界的 \(f_p\)。擦边时切向模长为 1，故与所有容许速度严格分离。这一步**不要求**擦边点孤立。

当 \(a=\beta(\omega,\Pi_\omega Y)\) 仅依赖有向直线，且在小角片和横向变量光滑紧支撑，则有整线关系 \(\|T_aQ\|_2=o(1)\)。先令振幅为 1，这就是上一段远场界。对横向变量在活动正交帧作 Fourier 展开，频率为 \(\eta\)。在 \(|\eta|\le\sqrt k\) 上令
\[
 \theta=(\omega+\eta_\perp/k)/|\omega+\eta_\perp/k|.
\]
此角变量替换在小片上 \(C^1\) 一致接近恒等，故把原变换在 \(\theta\) 处拉回有一致 \(L^2\) 界。把 \(k\omega+\eta_\perp\) 换成 \(k\theta\) 时，提出 \(e^{ik\omega\cdot Y}\) 后的差为 \(k^{-1}\) 乘光滑振幅，各固定阶导数至多按 \(|\eta|\) 多项式增长，因为长度差至多为 \(|\eta|^2/(2k)\)。同快速衰减的 Fourier 系数积分后用未归一算子界，误差 \(o(1)\)。\(|\eta|>\sqrt{k}\) 的尾项任意阶小。

整线关系还适用于两个端点均在 \(I\) 内的线段以及从一个内点开始的任一半线。在中心线的邻域内，固定纵坐标处的截断可完全放在实体内部。线段和正半线直接用第 3.2 节的波束，高阶振幅由上述未归一算子界控制。正向远截断的散射项为 \(O(h^{-1}k^{-3})\)，入射项逐点受
\[
          C_N h^{-1}(kh^{3/2} C)(1+k|\omega+d|)^{-N}
\]
控制。这是在线性相位上分部的结果，末因子 \(N>1\) 时球面 \(L^2\) 范数为 \(O(k^{-1})\)。负半线用整线减去正半线，避免把物理散射场误作入射辐射解。

### 3.4　读出端点及两个方向的符号

若振幅仅在一处横截相交的小邻域非零，则
\[
 \lim\|T_a Q\|_2^2
    =\int\frac{|a(Y,\omega)|^2}{b^2|\nu(Y)\cdot\omega|}
                                        \,d\mu(Y,\xi),            \tag{7}
\]
右侧选定法向符号，以 \(-b\Pi_{T_Y\Sigma}\omega=\xi^\sharp\) 还原 \(\omega\)。在参数 \(Y=P(y)\) 下，\(T_a^*T_a\) 核的相位是 \(k\omega\cdot(P(z)-P(y))\)，作角变量替换
\[
 \xi=-kh\left[\int_0^1dP(y+t(z-y))\,dt\right]^{\!T}\omega .
\]
在对角线，面积 Jacobian 是 \((kh)^2|\nu\cdot\omega|\sqrt{\det g}\)，半密度抵消最后一个因子。替换振幅中的 \(z\) 为 \(y\)，余项因多一个 \(|z-y|\) 在算子范数中为 \(O(h)\)。最后才可用 \(kh\to b\)，得到 (7)。

给定 \(S\) 中的 \((y,w)\)，正向取 \(\omega=w+c_p\nu\)，沿增大的 \(t\) 前进。反向取 \(\omega=w-c_p\nu\)，沿减小的 \(t\) 前进，此时实际速度是 \(-\omega\)。两种情形在起点被检测的都是同一 \(w=\Pi_{T_y\Sigma}\omega\)。从起点后方一点的实体内部开始测试。若向前永不进入 \(I\)，除起点外只有切触，取相应半线。缩小直线邻域后，除起点横截片外的所有交点都在可由第 3.3 节消去的有限个开片中。否则由紧性会有漏掉的中心线交点，起点附近则由横截性保证唯一相交。半线关系迫使起点贡献为零，与 (7) 的严格正极限矛盾。

若首次进入为切向，在其后任意靠近处有实体内点，可在仍满足切向分离估计的小邻域内选这样的点作截断。线段关系导出同样矛盾，即使壁面在进入点有无穷阶接触也无例外。若为横截进入，则在刚进入以后取实体内点。其余擦边点仍可消去，起、终两横截片的变换之和趋向零，由 (7) 终点也须在支持集内。终点的状态是 \(\Pi_{T_z\Sigma}\omega\)，恰是 (2) 的带号投影。

### 3.5　零速度的第二尺度

如果所有正速度模态消失，只可能有一个 \(p=b/\pi\) 保留质量，且 \(\|f_p\|_2\to1\)。令 \(\lambda_h=k^2-\pi^2p^2/h^2\)。趋于负无穷与正算子性矛盾。若趋于正无穷，令 \(\epsilon=\lambda_h^{-1/2}\)，有 \(h/\epsilon\to0\)，且
\[
                   \|(\epsilon^2D_h-1)f_p\|_2=O(\epsilon^2).
\]
在 \(\epsilon\) 尺度的单位能量测度给出完整测地线。它在基面上的投影与 \(h\) 尺度测度的基面投影相同，因为两种缩放梯度均有界，故两者都是 \(|f_p|^2dS\) 的弱极限。于是整条测地线的零速度状态属于 \(S\)。

若 \(\lambda_h\) 有有限极限，则沿用[上轮第 6 步](../../experiments/danus/signed-runs/round35-gcc/28aba18531ea6c12.md)的有界势极限方程及唯一延拓。\(f_p\) 强收敛的极限为单位范数的曲面 Schrödinger 解。任一支撑面点的外法射线均逃逸，由 (2) 及 \(S\) 的紧性，该解在一个开片上为零，矛盾。这里仅在没有正速状态时使用零速测地线结论。

## 4　首次入口的连续性与测度守恒

沿 \(S\) 中的连续状态，首次入口时间连续。它有统一正下界，因为发射的法向分量至少为 \(\pi/K\)，近距离割线的法向分量趋于零。上界为内体直径。取收敛状态序列，任何时间极限依然是横截进入点，故不会早于极限状态的首次进入。反过来，极限首次进入后紧邻的内点稳定给出上半连续性。于是时间连续，并且沿光滑弧由隐函数定理局部光滑。沿第 2 节的完整测地线，返回的法向分量在有限表中连续变化，只能为常数。

本轮的[另一份泛性证明](../../experiments/danus/signed-runs/round36-generic/d3f73eea06bfdf1b.md)利用这个常值限制，对每个固定有限 \(K\)，在光滑内体的法图坐标中给出 \(C^2\) 开且 \(C^\infty\) 稠密的排除类。它允许几何扰动。下文第 5 至 7 节直接处理指定几何。

**以下测度推论未单独送审。** 把 (4) 的 \(\mu\) 推到 \(S\) 后仍记为 \(\mu\)，令 \(c=\sqrt{1-|w|^2}\)，\(d\lambda=d\mu/c\)。设 \(B\) 是 (2) 的正向映射，\(v=w+c\nu,\ z=y+t v\)。反向规则给 \(B^{-1}\)，因为反向发射正是 \(-v\)，中途仍没有真正进入点。由 (7) 对局部任意直线截断 \(\beta\) 的两端等范数，推出 \(B_*\lambda=\lambda\)。具体地，横截片的状态到有向直线的映射局部可逆，两个局部积分都带同一因子 \(1/b^2\)，权重为 \(1/c\)，测试函数为 \(|\beta|^2\)。首次入口连续保证邻近的支持状态在同一横截分支上配对。极化、局部分割即得全局守恒。由
\[
       v\circ B=v+2c(z)\nu(z)
\]
及 \(B\) 不变性，分别积分 \(v\) 和 \(y\otimes v\) 的增量，得到
\[
       \int\nu\,d\mu=0,\qquad
       \int t\,v\otimes v\,d\lambda=-2\int y\otimes\nu\,d\mu .
\]
此外，对任意中心 \(a\)，若 \((y,w)\in S\) 的 \(|y-a|\) 最大，则 \(2(y-a)\cdot(\pm w+c\nu)\le-t_\pm\)。相加得 \((y-a)\cdot\nu<0\)。这是只用双向约束的必要条件。

## 5　平面孔与常夹角

假设 \(\Sigma\) 包含一条正曲率平面闭曲线 \(\Gamma\)，围成的开凸盘在外域，\(\nu\) 沿曲线指入该平面盘。它是曲面测地线。若其余完整测地线都遇到全局支撑面点，则 (2) 所要求的完整测地线只能在 \(\Gamma\) 上。取正向切角参数 \(s\)，写 \(X'(s)=\rho(s)T(s)\)，\(T(s)=(\cos s,\sin s)\)，\(\rho\) 是曲率半径。发射角 \(\theta=\arccos\alpha_p\in(0,\pi/2]\) 固定。射线沿 \(T(s+\theta)\) 穿过开盘，横截撞回 \(\Gamma\)。设返回时从射线转到终点正向切线的夹角为 \(\theta_1\in(0,\pi)\)。光滑返回和 \(\sin\theta_1\) 的有限取值使 \(\theta_1\) 恒定。终点参数 \(s'=s+\theta+\theta_1\)，弦长满足
\[
 L'(s)=\rho(s')\cos\theta_1-\rho(s)\cos\theta .
\]
积分一周得 \(\theta_1=\theta\)。再取弦的正交分量，
\[
         \int_{-\theta}^{\theta}\rho(s+\theta+u)\sin u\,du=0 .
\]
二阶 Fourier 乘子是 \(4i\sin^3\theta/3\)，从不为零。故只要 \(\rho\) 的二阶 Fourier 系数非零，(1) 中所有充分小厚度的匹配都被排除。

例如标准圆环面作非零且很小的水平单轴拉伸，内赤道变成椭圆。其支撑函数 \(H(t)=\sqrt{a^2\cos^2t+b_0^2\sin^2t}\) 的二阶系数非零，因 \(H(t)-H(t+\pi/2)\) 与 \((a^2-b_0^2)\cos 2t\) 同号。曲率半径 \(H+H''\) 的二阶系数是其 \(-3\) 倍。第 7 节会给更一般的环面几何论证。平面孔判据本身还适用于不接近圆环面的曲线。

**两个直接反驳。** 未拉伸圆环面的内赤道和[开口球腔](round-thirty-five-rays.md)的赤道上，平面发射的每条弦都以完全相同的法向分量返回。取赤道上的全体固定有向速度状态即满足 (2) 和测地约束。它们说明仅由双向动力学不能排除全部几何，不能据此构造真实同远场场对。

## 6　负曲率闭测地线也不能留下全部质量

**几何假设。** 每条完整单位速测地线要么遇到某个支撑整个 \(\bar I\) 的切平面点，要么其轨迹属于有限条两两不交的光滑简单闭测地线。要求这些例外曲线上的内蕴高斯曲率严格负。允许它们的所有直接射线都不逃逸。

在此假设下，(1) 中所有充分薄的匹配均不可能。证明关键是把第 3 节定性消失提高到一阶小量，随后用不确定性排除负曲率轨道上的过度集中。仅凭弱极限支持在一条不稳定轨道上，尚不足以直接推出矛盾。

### 6.1　观察区的一阶界

设 \(|\xi|<b\)，在 \(y\) 处沿 \(-\xi^\sharp/b+\sqrt{1-|\xi|^2/b^2}\,\nu\) 的正射线避开整个闭实体。取足够小的正半线束，它与壁只有一个横截片相交，主振幅 \(\beta\) 在命名射线非零。保留第 3.4 节中的 \(kh\)，可得算子范数等式
\[
 T_\beta^*T_\beta=\operatorname{Op}_h(\sigma_h)+O(h),\qquad
 \sigma_h=\frac{|\beta(Y,\omega)|^2}{(kh)^2|\omega\cdot\nu|},
      \quad -kh\,\Pi_{T_Y\Sigma}\omega=\xi^\sharp .                \tag{8}
\]
只用 \(kh\to b\) 不能把这里的误差控制到 \(O(h)\)，所以不能预先把 \(kh\) 换成 \(b\)。\(\sigma_h\) 在缩小后的邻域有一致正下界。主阶和高阶振幅均只与单一横截片相交，各角变换由 (8) 在 \(L^2\) 上一致有界。

于是第 3.3 节的正半线关系给 \(\|T_\beta Q\|_2=O(h)\)。高阶振幅自带 \(k^{-1}\) 或更小因子，远截断的入射贡献由 (6) 控制为 \(O(h)\)，其余体积分项为 \(O(h^{-1}k^{-3})\)。先作用伴随，再在小邻域内以 \(a/\sigma_h\) 作符号。紧支符号的复合误差为 \(O(h)\)，因为中间点与输出点的振幅差多出一个距离因子，缩放核快速衰减。由此
\[
                   \|\operatorname{Op}_h(a)Q\|_2=O(h).
\]
不同 \(p\) 的能量面分离。远离相应能量面时，将符号除以 \(|\eta|_{g_h}^2-b_{p,h}\)，用 (3) 及微分算子复合的一阶误差，得到 \(\operatorname{Op}_h(a) f_p=O_{L^2}(h)\)。再用 (3) 分离出目标能量面，可知在每个支撑面点及其任一容许的能量余向量附近，有
\[
                  \|\operatorname{Op}_h(a) f_p\|_2=O(h).            \tag{9}
\]

### 6.2　不丢精度地传播

对 \(b_p>0\) 取 \(\epsilon=h,\ E_\epsilon=b_{p,h}\)。对 \(b_p=0,\lambda_h\to+\infty\) 取 \(\epsilon=\lambda_h^{-1/2},\ E_\epsilon=1\)。两种情形都有
\[
 h\le\epsilon\to0,\qquad E_\epsilon\to E>0,\quad P=\epsilon^2D_h,
       \qquad \|(P-E_\epsilon)f_p\|_2=O(\epsilon^2).
\]
第二种有 \(h/\epsilon\to0\)。(9) 在 \(h\) 的零余向量附近给出 \(\epsilon\) 尺度任意固定紧频率的 \(O(\epsilon)\) 界。具体取 \(\psi(hD)\) 在零频附近为 1，支撑于可观测范围，带有稍大的基面截断。在其后作用 \(\operatorname{Op}_\epsilon(a)\)。去掉中间基面截断只产生 \(O(\epsilon^N)\) 的离对角误差，剩余 Fourier 乘积符号正是 \(a(y,\eta)\psi((h/\epsilon)\eta)=a(y,\eta)\)。

在任意固定有限段测地流上输运紧支符号，令 \(p_0=|\eta|_g^2,\ \partial_t a_t+\{p_0,a_t\}=0,\ A_t=\operatorname{Op}_\epsilon(a_t)\)。[上轮局部核计算](../../experiments/danus/signed-runs/round35-gcc/28aba18531ea6c12.md)中两边微分展开至一阶后余项为 \(O(\epsilon^2)\)，除以 \(\epsilon\) 后仍为 \(O(\epsilon)\)，度量替换误差为 \(O(h)\)。故
\[
 \partial_t A_t+(i/\epsilon)[P,A_t]=O(\epsilon),\qquad
 \partial_t(A_t f_p)=-(i/\epsilon)(P-E_\epsilon)A_t f_p+O_{L^2}(\epsilon).
\]
首项斜自伴，范数在有界时间内至多改变 \(O(\epsilon)\)。在范数为零处可先对范数平方加一个正常数再开方。有限次换坐标的误差同为 \(O(\epsilon)\)。因而对避开例外闭测地线两个定向能量提升的任意紧支符号，有
\[
                \|\operatorname{Op}_\epsilon(a)f_p\|_2=O(\epsilon). \tag{10}
\]
这里仅对每个固定紧支撑取有限覆盖，没有假定接近例外轨道时逃逸时间一致有界。

取 \(p_0\) 的紧支光滑函数，在 \(E\) 附近为 1，用基面单位分解量子化为 \(B_\epsilon\)，令 \(U=B_\epsilon f_p\)。由能量面支持和一致缩放梯度尾界，\(\|U\|_2^2=\|f_p\|_2^2+o(1)\)。又因全局主符号与 \(p_0\) 的 Poisson 括号为零，各坐标片括号项相加抵消，故
\[
                  \|(P-E_\epsilon)U\|_2=O(\epsilon^2).            \tag{11}
\]
紧频率核还保证各固定阶缩放导数有界。在离开例外曲线的紧基面区域，\(U,\epsilon\nabla U\) 的 \(L^2\) 范数由 (10) 皆为 \(O(\epsilon)\)。

### 6.3　闭测地线附近的交换子

在一条例外曲线附近以 \(s\) 为带号横距，\(\theta\) 为曲线上弧长，用 Fermi 坐标写原度量
\[
 ds^2+J(s,\theta)^2d\theta^2,\qquad J(0,\theta)=1,\quad J_s(0,\theta)=0.
\]
高斯曲率为 \(-J_{ss}/J\)，故在足够小的固定环带内有 \(-s\partial_s(J^{-2})\ge c s^2\)。改用坐标半密度后
\[
 P=-\epsilon^2\partial_i(a^{ij}\partial_j)+\epsilon^2V_h,\qquad
 a=\operatorname{diag}(1,J^{-2})+e_h,\qquad e_h=O(h)
\]
且各阶导数同阶，\(V_h\) 实且光滑一致有界。取固定紧支实函数 \(\chi(s)\)，在中心带 \(D\) 内等于 \(s\)，过渡区与其他例外曲线不交。设
\[
 A_\epsilon=-i\epsilon(\chi\partial_s+\chi'/2),\qquad
 M=\int_D (|\epsilon U_s|^2+s^2|\epsilon U_\theta|^2)\,ds\,d\theta .
\]
由 (10) 控制过渡区，\(\|A_\epsilon U\|\le C(\sqrt M+\epsilon)\)。自伴配对及 (11) 得
\[
 \left|((i/\epsilon)[P,A_\epsilon]U,U)\right|
                      \le C\epsilon(\sqrt M+\epsilon).            \tag{12}
\]
完整积分没有在边缘另截断方程残差。分部给出同一量的二次型主项
\[
 \int\left(2\chi'\operatorname{Re}\sum_j a^{sj}(\epsilon U_j)
                   \overline{\epsilon U_s}
       -\chi\sum_{ij}(\partial_s a^{ij})(\epsilon U_j)
                   \overline{\epsilon U_i}\right)\,ds\,d\theta .
\]
余项为 \(O(\epsilon^2)\)。具体地，二阶项中对 \(U_j\) 作 \(s\) 分部，测度导数与 \(\chi'/2\) 对消。含 \(\chi''\) 的一阶项取实部后化为 \(\partial_j|U|^2\)，再分部一次。势项也带 \(\epsilon^2\)。

过渡区由 (10) 给 \(O(\epsilon^2)\)。中心带未扰动主项至少为 \(c_0 M\)。两处度量误差分别受
\[
 Ch|\epsilon U_s||\epsilon\nabla U|,\qquad
 Ch|s|\,|\epsilon\nabla U|^2
\]
控制。利用一次横导数或 \(|s|\) 因子，积分后各可吸收为任意小常数乘 \(M\) 加 \(O(h^2)\)。若只估为 \(O(h)\) 会丢失结论。与 (12) 比较得 \(M=O(\epsilon^2)\)。

以 \(\chi^2 U\) 检验 (11)，用精确恒等式
\[
 (P(\chi U),\chi U)=\operatorname{Re}(PU,\chi^2U)
               +\epsilon^2\int a^{ss}(\chi')^2|U|^2.
\]
左侧受 \(M\)、过渡区和势项控制，为 \(O(\epsilon^2)\)。因 \(E_\epsilon\) 远离零，\(\|\chi U\|=O(\epsilon)\)。再取中心带内紧支、在 \(s=0\) 附近为 1 的 \(\eta\)，令 \(W=\eta U\)。此时 \(\|sW\|+\|\epsilon W_s\|=O(\epsilon)\)，而
\[
       \epsilon\|W\|^2=-2\operatorname{Re}\int s\bar W\,\epsilon W_s
                                      =O(\epsilon^2).
\]
故例外轨道邻域也不保留正质量。其余区域有 (10)，得到 \(\|U\|_2\to0\)。两种正能量尺度均被排除，剩下的零速有界极限已由第 3.5 节排除。

## 7　任意足够小的光滑圆环面扰动

固定 \(R>r>0\)，取标准嵌入
\[
  Y(\theta,\phi)=((R+r\cos\phi)\cos\theta,
                 (R+r\cos\phi)\sin\theta,r\sin\phi).
\]
当 \(\cos\phi>0\) 时，法向 \((\cos\phi\cos\theta,\cos\phi\sin\theta,\sin\phi)\) 的线性函数在该点唯一极大，主曲率 \(1/r,\cos\phi/(R+r\cos\phi)\) 都正。每一这样的点附近，在足够小的 \(C^2\) 扰动后仍有支撑性。局部由负定 Hessian 给严格极大，片外由紧性给严格间隔。

模型面上单位速测地线满足
\[
 l=(R+r\cos\phi)^2\dot\theta\ \text{恒定},\qquad
 r^2\dot\phi^2=1-l^2/(R+r\cos\phi)^2.
\]
除了内赤道 \(\phi=\pi\)，每条完整测地线都经过 \(\cos\phi>0\)。在内半环且不在转向点时，只需取使 \(R+r\cos\phi\) 增大的时间方向。转向点处 \(r^2\ddot\phi=-(R+r\cos\phi)r\sin\phi\,\dot\theta^2\)，同样指向出口，内赤道上的切向轨道由唯一性另计。

因此在任意充分小的 \(C^2\) 扰动下，完全避开支撑面点的整条轨道，其位置和单位切向都必须一致接近原内赤道的两个定向轨道。否则对趋零扰动把弧长原点移到违反处，抽取初值极限。度量在 \(C^1\) 收敛，测地线方程在紧集上一致收敛到光滑方程，与极限向量场作 Gronwall 比较，有限时间上得收敛。极限是始终留在模型内半环的完整测地线，矛盾。

在该小邻域，高斯曲率因原赤道值 \(-1/[r(R-r)]\) 严格负而保持负。轨道可统一定向为 \(\theta\) 增大，方位速度远离零。取原坐标 \(s=r(\phi-\pi)\)，沿 \(s=0\) 选正交单位帧 \(E_1,E_2\)，其中 \(E_1\) 沿增加的 \(\theta\) 方向，\(E_2\) 指向 \(s\) 增大的一侧。逐条沿 \(s\) 线平行移动此帧。由平行移动方程，帧及其 \(s\) 导数一致接近模型。令
\[
 A_\theta=\langle\nabla_{\partial_\theta}E_1,E_2\rangle,\qquad
 \partial_s A_\theta=
    \langle\operatorname{Riem}(\partial_s,\partial_\theta)E_1,E_2\rangle .
\]
后一式由沿 \(s\) 平行及坐标交换得到。\(A_\theta\) 在 \(s=0\) 的值由度量的一阶导数控制，右式由 Gauss 方程和第二基本型的连续收敛控制。故 \(A_\theta,\partial_s A_\theta\) 都一致收敛。这样避免了直接求导 Christoffel 符号时对嵌入三阶导数的要求。

写 \(T=\cos\psi E_1+\sin\psi E_2\)，所有可能的轨道给出全实轴上的小解
\[
  \frac{ds}{d\theta}=H(\theta,s,\psi)=\frac{ds(T)}{d\theta(T)},\qquad
  \frac{d\psi}{d\theta}=-A_\theta(\theta,s).
\]
模型中令 \(\rho=R-r\cos(s/r)\)，有 \(H=\rho\tan\psi,\ -A_\theta=\rho'\)。在 \((s,\psi)=(0,0)\) 处 \(H_s=0,\ H_\psi=R-r>0,\ -\partial_s A_\theta=1/r>0\)。上述估计保证对所有近邻嵌入及足够小状态，两解的分量差 \(w,v\) 满足
\[
        w'=a w+b_1v,\qquad v'=c_1 w,\qquad
             (wv)'\ge c_2(w^2+v^2)
\]
其中 \(b_1,c_1\) 有正下界，\(a\) 一致小。两解在全实轴有界，故 \(w,v\) 平方可积，两端各有序列使 \(wv\to0\)。单调性迫使 \(wv\) 恒零，继而两解相同。将一条解与自身平移 \(2\pi\) 比较，若有轨道就必为周期解。其图是唯一可能避开支撑面的简单闭测地线，且高斯曲率严格负。第 6 节因而覆盖所有足够小的 \(C^2\) 光滑嵌入扰动，无须保留平面内赤道或对称性。

## 8　审查边界

- [首个进入的事实 8e78f99a8264016b](../../experiments/danus/signed-runs/round36-return/8e78f99a8264016b.md)和[核验 2bd1f448a97c8b96](../../experiments/danus/signed-runs/round36-return/verification.json)覆盖第 2 至 3 节的双向必要条件。主提案对入射系数仅用小 \(o\)，一阶版本在负曲率提案中另证。
- [平面孔事实 d76df79b58a65fce](../../experiments/danus/signed-runs/round36-ellipse/d76df79b58a65fce.md)和[核验 f0b4b47e44bbde7c](../../experiments/danus/signed-runs/round36-ellipse/verification.json)覆盖平面孔判据及水平拉伸圆环面的例子。
- [负曲率事实 14c802d40babe5d8](../../experiments/danus/signed-runs/round36-hyperbolic/14c802d40babe5d8.md)和[核验 7b0abf9cf925835d](../../experiments/danus/signed-runs/round36-hyperbolic/verification.json)覆盖第 6、7 节的定量证明及无对称的近圆环面应用。
- 第 4 节的首次入口连续性也见[泛性事实 d3f73eea06bfdf1b](../../experiments/danus/signed-runs/round36-generic/d3f73eea06bfdf1b.md)及[核验 1d3844e78de1564d](../../experiments/danus/signed-runs/round36-generic/verification.json)。
- 第 4 节的测度及矩恒等式是纸笔推论，未独立送审。Danus 的文本审查与 Lean 内核验证需分开，本稿没有将 PDE 证明形式化。
