# 第 1443 轮　反演压缩反复精确校正时，哪些路径不能撤掉辅助

[双壁压缩与校正](attain-1442.md) · [角矩估计](mass-1442.md) · [同一几何的重配](reverse-1438.md) · [完整加权方程](steer-1406.md)

## 一　两种用法

固定 \(k>0,d\in S^2\)，\(d\tau=dS/(4\pi)\)。用 [1442](attain-1442.md) 的记号。取内件 I 及反演
\[
 T_I\nu=C\nu+r_I(\nu)\,d\tau,\qquad C\nu(E)=\overline{\nu(-E)},\qquad
 r_I(\nu)(\omega)=-2ik\,\overline{A_I(\nu)(-\omega)} .
\]
对各步允许选不同保留方向 \(\phi\)，令
\[
 K_{I,s,\phi}=\tfrac{1+s}{2}\operatorname{Id}
                  +\tfrac{1-s}{2}e^{2i\phi}T_I,\qquad s>0 .
\]
在内件真实总场上它就是复平面实线性映射
\[
 L_{s,\phi}z=e^{i\phi}\big(\Re(e^{-i\phi}z)+is\Im(e^{-i\phi}z)\big)
                 =z-(1-s)\Pi_\phi z ,
\]
其中 \(\Pi_\phi\) 为到 \(ie^{i\phi}\mathbb R\) 的实正交投影。以下用到的是整个内件直接问题，故不要求施变换前已同测。

**第一种用法。** 固定真实目标就是纯束，把它反演拉回强实相坐标求零。令 \(\mathcal F(x,\nu)\) 是任意合法嵌套几何上内件总场的真外壁复迹，允许再乘正实半密度及 \(e^{\ell|D|}\) 的实 Fourier 权。则在所有有定义的图上
\[
 \mathcal F(x,K_{I(x),1/s,\phi}\delta_d)
                      =L_{s,\phi}^{-1}\mathcal F(x,\delta_d).       \tag{1}
\]
因为取迹、实权与共轭可交换，且反演保持共轭总场。故固定 \(s,\phi\) 时整条含 \(I(x)\) 的链式导数也只差同一左乘。每次若精确求解完整线性 Newton 方程，两边解集完全相同，允许核和余核。即使参数随 x 可微改变，根处仍只差可逆左乘。这不包括不同最小二乘度量、不同的额外增广行，也不声称条件数不能改变。若把 \(T_{I(x)}\) 的形导漏掉，便不能这样推论。

**第二种用法。** 反复像 1442 那样变更入射，插入全角球谐投影，再校正真实几何和有限列输入。这里有额外的不可达结论。它容许每一步改变两张真壁，不限几何余核或室重数。与固定几何重配不同，阻断出在一系列不同阶的实角矩。

## 二　允许的迭代及不可达性

每步 \(j=1,2,\ldots\) 限定 \(0<s_j\le1\)，取新的真实内件 \(I_j\)、系数 \(s_j\)、方向 \(\phi_j\) 和保球谐前若干阶的投影 \(P_j\)，执行
\[
 \nu_{j+1}=\delta_d+
    P_j\left[K_{I_j,s_j,\phi_j}(\nu_j+\eta_j)-\delta_d\right].
                                                                    \tag{2}
\]
其中 \(\nu_1\) 含指定北极项，初始其余可为一般有限谱测度。\(\eta_j\) 是该步校正的控制量。下述必要估计适用于每一步都已得到合法同测真根的序列，不推断任意步均有解。按 [1442 式 (6)、(7)](attain-1442.md)，即使在变换前的校正方程中加入逆像尾，最后真正使用的测度仍是 (2)，其中 \(\nu_j+\eta_j\) 指当步的原始试入射加补列，未含逆像尾。

用 \(P_m\) 表 Legendre 多项式，\(t=d\cdot\omega\)。第 m 阶球谐上投影 \(P_j\) 乘实数 \(p_{mj}\)，满足
\[
 1\ge p_{0j}\ge p_{1j}\ge\cdots\ge0,\qquad
 p_{mj}=1\quad(m\le n_j),\qquad p_{mj}=0\quad(m>n_j+1),\qquad
                      n_j\longrightarrow\infty .
\]
两相邻阶之间的光滑过渡也容许，n 不要求递增。设 \(\beta_j=1-s_j\)，无穷多步 \(\beta_j>0\)。只要求对所有足够大的 m，当 \(p_{mj}>0\) 时有
\[
 \left|\int P_m(t)\,d\eta_j\right|\le\beta_j\varepsilon_m,\qquad
 \left|\int P_m(t) r_{I_j}(\nu_j+\eta_j)\,d\tau\right|\le\varepsilon_m,
                         \qquad\varepsilon_m\to0 .                  \tag{3}
\]
以下两种常见条件足够。

* 控制支于一个与两极分离的固定带且 \(\|\eta_j\|_{\rm TV}\le C\beta_j\)，或控制有全角二范数密度且 \(\|d\eta_j/d\tau\|_2\le C\beta_j\)。同时原始试入射的真散射远幅二范数一致有界。此时 \(\varepsilon_m=C'/\sqrt m\) 足够。带内可用
\[
 P_m(t)=\frac1\pi\int_0^\pi(t+i\sqrt{1-t^2}\cos v)^m\,dv ;
\]
右端的生成函数为 Legendre 生成函数。固定带上模以 \(e^{-cm\sin^2v}\) 积分控制。密度与远幅项直接用 \(\|P_m\|_2=(2m+1)^{-1/2}\)。若几何在光滑紧族内、入射在包住内件的固定盒内有统一足够阶界，则远幅有界。
* 若 \(\|\eta_j\|_{\rm TV}\le C\beta_j\exp(-n_j\log n_j+C n_j)\) 且内件均含在固定球、原始试入射对应的内压总变差一致有界，可取 \(\varepsilon_m=\exp(-m\log m+C'm)\)。第一项由 \(n_j\ge m-1\)。第二项由真实压力的球谐展开或 [1442 压力稿第一节](pressure-1442.md) 的光滑谱界。两项都不需要表长上界。

此处没有要求每个 \(\nu_j\) 本身的变差有界。

**结论。** 即使只要求在原点附近任一固定球内有
\[
             H\nu_j\longrightarrow e^{ikd\cdot x}
                         \quad\text{按二范数},                      \tag{4}
\]
也有如下阻断。

1. 若所有 \(\phi_j=0\)，(4) 不可能。允许总压缩量 \(\sum\beta_j\) 有限且任意小。
2. 若 \(\phi_j\) 任意变化，(4) 迫使 \(\sum\beta_j<\infty\)。令
\[
   \lambda_{mj}=\prod_{k\ge j}p_{mk},\qquad
                       B_m=\sum_{j\ge1}\lambda_{mj}\beta_j .
\]
乘积对每个固定 m 只有有限个非一因子。则全部大 m 有
\[
               0<B_{m+1}\le C\varepsilon_m' B_m,\qquad
                    \varepsilon_m'=\max(\varepsilon_m,\varepsilon_{m+1}).
                                                                    \tag{5}
\]
特别，若无穷多个大 m 满足两阶的全部投影权相同，或沿某子列 \(B_{m+1}/B_m\) 有正下界，均不可能。硬截止时不能跳过任一足够大的截止阶。第一种常见条件给
\(B_m\le\exp(-\tfrac12m\log m+O(m))\)，第二种给
\(B_m\le\exp(-\tfrac12m^2\log m+O(m^2))\)。
3. 若 \(\phi_j\) 在模 \(\pi\) 下收敛，(4) 也不可能，**无需**对 \(\sum\beta_j\) 或截止阶变化另加限制。

这里原点指选球谐投影时的固定空间原点。全空间逐紧收敛当然满足 (4)。若辅助谱总变差趋零，或有界且在任一开集内合成场趋纯束，也满足 (4)，后者由测度弱星紧性、唯一延拓和测度 Fourier 单射即得。仅在离轴环体附近收敛且变差无界时不能直接换中心。

## 三　逐阶证明

写
\[
 u_{mj}=i^{m\bmod 2}\int P_m(t)\,d\nu_j,\quad
 e_m=i^{m\bmod 2},\quad z_{mj}=u_{mj}-e_m .
\]
把每个复数当作二维实向量。由 \(P_m(-t)=(-1)^mP_m(t)\)，反足共轭在 u 坐标就是普通共轭。于是 (2)、(3) 给出
\[
 z_{m,j+1}=p_{mj}
       [z_{mj}-\beta_j\Pi_{\phi_j}(e_m+z_{mj})+\beta_j E_{mj}],
                    \qquad |E_{mj}|\le2\varepsilon_m .             \tag{6}
\]
在 \(p_{mj}\beta_j=0\) 时可令误差向量为零。(4) 蕴含每个固定 m 有 \(z_{mj}\to0\)，这是在同心球内取该阶轴对称球谐系数并用 \(j_m(kr)\) 在球内不恒零。

当 \(\phi_j=0\) 且 m 为奇数，(6) 在虚轴的分量 \(y_j=\Im z_{mj}\) 满足
\[
      y_{j+1}\le p_{mj}[s_j y_j-\beta_j(1-2\varepsilon_m)] .
\]
选一个 \(2\varepsilon_m<1/2\) 的大奇数 m，使第一步 \(p_{m1}=0\)。此后 \(y_j\le0\)，而所有充分晚的 \(p_{mj}=1\)。于是从任一足够晚的 J 起有
\[
          \limsup_j y_j\le-(1-2\varepsilon_m)
                      \left(1-\prod_{k\ge J}s_k\right)<0 .
\]
这就证明第一项。

以下设 (4) 成立。对任意固定相邻大阶 m、\(m+1\)，充分晚的两阶都全保留。由 (6)
\[
 |u_{m,j+1}|^2\le |u_{mj}|^2
          -\beta_j|\Pi_{\phi_j}u_{mj}|^2+C\beta_j\varepsilon_m
\]
在尾段成立，因为 \(u_{mj}\to e_m\)。对两阶相加，投影平方和趋于一，准确地说与一之差趋零，即使 \(\phi_j\) 变化亦然。取 m 足够大，再取 j 充分晚，得两列平方和至少按 \(\beta_j/2\) 下降。因此 \(\sum\beta_j<\infty\)。

对每个大 m，记 \(q_m=\max\{j:p_{mj}=0\}\)。它存在且有限，\(q_m\to\infty\)。从 \(j=q_m+1\) 起 \(z_{mj}=0\) 为起值，按 (6) 及 \(1-\beta_j\Pi_{\phi_j}\) 不扩张，\(|z_{mj}|\le 2\sum_{k>q_m}\beta_k\)。以下对该尾段求和。由平方范数凸性，
\[
 |u_{m,j+1}|^2-1
 \le p_{mj}\big(|u_{mj}|^2-1-
             \beta_j|\Pi_{\phi_j}u_{mj}|^2+C\beta_j\varepsilon_m\big).
\]
迭代至无穷，初值和终值两处左端偏差均为零，故
\[
          \sum_j\lambda_{mj}\beta_j|\Pi_{\phi_j}u_{mj}|^2
                                     \le C\varepsilon_m B_m .     \tag{7}
\]
要将 u 换成 e，按 (6) 逐次展开得到
\[
 |z_{mj}|\le\sum_{q_m<k<j}
      \left(\prod_{l=k}^{j-1}p_{ml}\right)\beta_k
                         (|\Pi_{\phi_k}u_{mk}|+2\varepsilon_m).
\]
将右端平方，用总量 \(\sum\beta_j<\infty\) 作 Cauchy 估计，再乘 \(\lambda_{mj}\beta_j\) 求和。因
\(\lambda_{mj}\prod_{l=k}^{j-1}p_{ml}=\lambda_{mk}\)，由 (7)
\[
              \sum_j\lambda_{mj}\beta_j |z_{mj}|^2
                                       \le C'\varepsilon_m B_m .
\]
于是
\(\sum_j\lambda_{mj}\beta_j|\Pi_{\phi_j}e_m|^2
\le C''\varepsilon_m B_m\)。相邻两阶的 e 是正交单位向量，而
\(\lambda_{m+1,j}\le\lambda_{mj}\)。因此
\[
 B_{m+1}
 =\sum_j\lambda_{m+1,j}\beta_j
       (|\Pi_{\phi_j}e_m|^2+|\Pi_{\phi_j}e_{m+1}|^2)
 \le C''(\varepsilon_m B_m+\varepsilon_{m+1}B_{m+1}),
\]
即 (5)。每个 \(B_m\) 严格正，因为固定 m 后面有无穷多次严格压缩。

若保留方向收敛，则两种奇偶中有一种的 \(|\Pi_{\phi_j}e_m|^2\) 在整个尾部大于 \(1/3\)。取该奇偶且 \(q_m\) 足够大的 m，上面的加权投影上界便矛盾。这给第三项。

## 四　真实局部校正何时满足上述量级

给出一组充分条件，以明确 (3) 在实际隐函数步骤中的作用。假定截止采用整数 \(n_j\)，不小于前一份输入中辅助的球谐次数。取 \(\beta_j=1-s_j\)，令 \(\xi=\nu_j\)。在基准几何及控制的固定邻域内，若试控制为零，则
\[
 (1-P_j)\big(K_{I,s_j,\phi_j}\xi-\delta_d\big)
          =\tfrac{\beta_j}{2}(1-P_j)(e^{2i\phi_j}T_I\xi-\xi).       \tag{8}
\]
对 \(\xi=\delta_d+g\,d\tau,\ \deg g\le n_j\)，右端在施 H 后的固定盒内为
\[
                O\big(\beta_j e^{-n_j\log n_j+C n_j}\big).
\]
尽管 g 的变差可能很大，\((1-P_j)(e^{2i\phi_j}C\xi-\xi)\) 仅剩极点项，因反足共轭不改次数。远幅修正用统一局部场界与 [1442 式 (9)](attain-1442.md)。对几何的一阶微分也有同界。控制列方向上没有 \(\beta_j\) 因子时，仍有 \(O(e^{-n_j\log n_j+C n_j})\)，只需固定有限带表的统一变差界。

设真根列留在一组有统一开余量的 1406 图表内，有限表联合右逆及直接问题对局部数据的所需一、二阶界一致，输入局部有界。将 (8) 的尾按 1442 的逆变换送入强双实相方程后，若 \(s_j\ge s_0>0\)，在固定右逆像的切片中作校正，得
\[
                   \|\eta_j\|_{\rm TV}
                 \le C\beta_j e^{-n_j\log n_j+C n_j}.               \tag{9}
\]
确实基点方程残差为右侧同阶，校正微分与原同构相差 \(o(1)\)，压缩映射即可在残差常数倍的球内解出。常数要求右逆到补列的 TV 范数也一致受控。若从 (4) 反推可行性，第二节第一种条件本身已迫 \(s_j\to1\)，因此只需对后期使用本节的加强。

以上结论针对全角投影。若任意加入与压缩量无关的独立下降控制，(3) 可能失效。特别是 (5) 没有排除按奇偶交替、收缩量比逐级极小的专门选取。下面单独处理 1442 的带内矩保持算子。

## 五　严格对称带校正时，光学定理还排除任意交替

在[第 1442 轮压力稿末节](pressure-1442.md)的对称带版本，有更强结论。此时用到真实内件散射，连逐阶交替的极端情形也被排除。

设 \(0<b<1\)，本节在 (2) 中使用严格带 \(|t|\le b\) 的最小二范数矩保持算子，或按上文对相邻两阶的光滑插值，\(n_j\to\infty\)。允许 \(\phi_j\) 任意、任意无穷多次严格压缩。假设

* \(I_j\) 在 \(C^2\) 意义下趋于固定合法非空内件 \(I_*\)，都包在一个固定原点球内且与球面有正余量。
* \(\eta_j\) 支于与两极分离的一条固定带，\(\|\eta_j\|_{\rm TV}\le C\beta_j\)。也可将这条换为全角 \(\|\eta_j\|_{\rm TV}\le C\beta_j\exp(-n_j\log n_j+C n_j)\)。

则 \(H\nu_j\) **不可能在此球上按二范数收敛到指定纯束**。不要求几何收敛速度，也不要求 \(\nu_j\) 变差有界。外件收敛与否都不影响此结论。若只求辅助变差趋零，则显然所有固定球上均有入射收敛。

证明。以
\[
                 V_m(t)=P_m(t/b)/P_m(1/b)
\]
替换第二、三节中测度配对的 \(P_m\)。对于保持至 n 阶矩的带算子，若 \(m\le n\) 则 \(V_m\) 矩不变。若 \(m>n\)，输出密度在带内是球面 n 次以下多项式的限制，取绕轴平均即为 t 的 n 次以下多项式，故对 \(V_m\) 配对为零。因而插值后恰有同一组 \(p_{mj}\)。又 \(V_m(\pm1)=(\pm1)^m\)，用球内二范数收敛分别检测有限阶矩再线性组合，即得每个固定 m 的 \(u_{mj}\to e_m\)。不要求入射轴对称。

记 \(\sigma_m=(-1)^m\)，\(c_b=\sqrt{1-b^2}/2\)。对球面连续 f 有
\[
 m\int V_m(t)f(\omega)\,d\tau
                 =c_b[f(d)+\sigma_m f(-d)]+o(1),\qquad
                         m\int |V_m|\,d\tau=O(1).                   \tag{10}
\]
在任何与两极分离的固定带上 \(V_m\) 一致指数小。为证这些事实，在 \(t_0=(1+b)/2\le t\le1\) 取 \(\theta(t)=\operatorname{arcosh}(t/b)\)。前述 Legendre 积分表示给
\[
 P_m(t/b)=\frac{e^{m\theta(t)}}{\pi}\int_0^\pi
       [1-a(t)(1-\cos v)]^m\,dv,\qquad
 a(t)=\sinh\theta(t)\,e^{-\theta(t)} .
\]
其中 \(0<c\le a(t)<1/2\)。令 \(w=\sqrt m\,v\)，被积函数以 \(e^{-c'w^2}\) 控制，积分乘 \(\sqrt m\) 后一致趋于正连续函数 \(\int_0^\infty e^{-a(t)w^2/2}dw\)。在 \(0\le t<t_0\) 用 \(|P_m|\le1\) 或 \(e^{m\theta(t_0)}\) 即可。于是 \(V_m(1-y/m)\to e^{-y/\sqrt{1-b^2}}\)，在 \(t\ge t_0\) 有一致 \(Ce^{-c''y}\) 控制。对 f 先取绕轴平均，用 \(dt/2\) 积分并在另一极用奇偶性，便得 (10)。

反设球内趋纯。由 Helmholtz 内估计与直接问题连续性，试散射修正 \(r_j=r_{I_j}(\nu_j+\eta_j)\) 一致有界。又在 \(p_{mj}>0\) 时
\[
                   \left|\int V_m\,d\eta_j\right|
                         \le C\beta_j e^{-c m}
\]
由控制支撑或第二种超小量级成立。故 (6) 仍成立，\(\varepsilon_m=C/m\)。按第三节两相邻固定阶的下降证明，\(\sum\beta_j<\infty\)。特别 \(\beta_j\to0\)，控制也趋零，于是
\[
               r_j\longrightarrow r_*=r_{I_*}(\delta_d)
                               \quad\hbox{球面一致}.
\]
对 \(j>q_m\)，有一致 \(u_{mj}=e_m+o(1)\)，且在 \(\beta_j>0\) 时，(6) 中的误差实际满足
\[
 E_{mj}=\frac12 e_m e^{2i\phi_j}\int V_m r_j\,d\tau
                   +O(e^{-cm})
       =\frac{c_b}{2m}e_m e^{2i\phi_j}
                    [r_*(d)+\sigma_m r_*(-d)]+o(1/m).             \tag{11}
\]
这两个一致小量都沿 \(m\to\infty\) 取。前者用 \(q_m\to\infty\) 及 \(\sum\beta_j<\infty\)，后者用 (10) 的总变差界与 \(r_j\) 收敛。控制经 K 后的直接项及反足共轭项都已计入指数小项。

在本稿的远幅归一化下，固定真实内件给出
\[
   \Re r_*(-d)=-2k\,\Im A_{I_*}(\delta_d)(d)
             =-\frac{k^2}{2\pi}\int_{S^2}|A_{I_*}(\delta_d)|^2dS
             <0 .                                                 \tag{12}
\]
确实在大球上总场外通量的虚部为零，纯束自项为零，散射自项趋于 \(k\int|A|^2dS\)。交叉项为
\(\Im\int_{\partial B}(\bar p\,\partial_n U^s-U^s\partial_n\bar p)\,dS=-4\pi\Im A(d)\)，由球外 Green 表示即得，其中 \(p=e^{ikd\cdot x}\)。若远幅为零，Rellich 迫使纯束在真壁上为零，矛盾。

取一个固定奇偶 \(\sigma\in\{1,-1\}\) 使
\[
              \Re[r_*(-d)+\sigma r_*(d)]<0 .
\]
因 (12) 该选择必存在。只看 \(\sigma_m=\sigma\) 的大 m。若
\(|\Pi_{\phi_j}e_m|<\gamma\)，则
\(|e^{2i\phi_j}-\sigma|<2\gamma\)。先选 \(\gamma>0\) 充分小，再取 m 足够大，(11) 给
\[
       \Re\big(\overline{L_{s_j,\phi_j}u_{mj}}\ E_{mj}\big)
                                      \le -c/m .
\]
这里用 \(L_{s_j,\phi_j}u_{mj}=e_m+O(\gamma)+o(1)\)。若反而
\(|\Pi_{\phi_j}e_m|\ge\gamma\)，则 \(|\Pi_{\phi_j}u_{mj}|\ge\gamma/2\)，故压缩的平方范数损失至少 \(\beta_j\gamma^2/4\)，超过 \(O(\beta_j/m)\) 的误差。两种情形把 \(\beta_j^2|E_{mj}|^2\) 一并计入，均有
\[
   |u_{m,j+1}|^2-1\le p_{mj}
                    (|u_{mj}|^2-1-c'\beta_j/m),\qquad j>q_m .
\]
无压缩步此式由凸性直接成立。迭代得 \(0\le -c' B_m/m<0\)，矛盾。证毕。

第四节对实际补列大小的论证也适用于本节的整数带投影。若前次输出辅助是带内至多 \(n_j\) 次的球面多项式密度，则其反足共轭仍在同一空间。最小范数矩保持算子在此空间上为恒等，因为密度和任一矩全零的带内二范数修正正交。故 (8) 同样只剩两极和散射修正，算子测度变差范数增至 \(e^{O_b(n_j)}\)，由 1442 带内外推估计即知。它被 (9) 的指数线性项吸收。

本节说明保留一个实相的角度即使逐步任意选择，严格对称带最小范数外推仍受真实前向散射的限制。它不排除非对称带、不同的矩外推规则、几何无收敛内件或在压缩步骤外允许独立大控制的方案。全角情形 \(b=1\) 没有 (10) 的两极主项，仍只得第二节的结论。
