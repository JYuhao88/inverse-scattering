# 第 879 轮　两处球形共振让一束真场同时通过两壁压力和慢区谱检验

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [871 相角下界](slices-871.md) · [873 慢区 Newton 算子](newton-873.md) · [866 补空间](response-866.md) · [863 去势](suffice-863.md)

## 一　反查的量词

固定 \(k=1\) 和任意入射方向 \(d\)。取充分大的 \(R=n\pi\)，\(n\) 为正整数。**预先任取**合法光滑外件
\[
                  B_{8R}\subset O\subset B_{9R}.
\]
有合法光滑球型内件 \(I\Subset B_{5R}\)，其体积可任意小。置 \(C=O\setminus\bar I\)，用指定一束的真实总场 \(U=u_I\)。有
\[
             U|_{\partial O}\not\equiv0,\qquad a_I\ne a_O .
\]
但在这个夹层上同时通过如下检验。

* [871 式 (1)](slices-871.md) 的全部方向、角集和包围球，取两张完整壁。内壁用真实法导 \(q_I=\partial_{\nu_I}U\)。外壁可以用**外件真实法导** \(q_O=\partial_{\nu_O}u_O\)，也可以用内件场在候选壁的法导 \(\widehat q_O=\partial_{\nu_O}U\)。这两份量没有互相替代的理由，下面分别估计。甚至把两份外壁代价相加也成立。
* [873 式 (1)–(3)](newton-873.md) 的逐点、算子范数和体积严格下界。
* 两项同时允许把场和各份法导都施以任意同一个可逆实线性变换 \(A:\mathbb C\to\mathbb C\)。这是对已有两实列的检验。最终固定一个 \(I\)，全部选择均有效。

第一项只指从有符号公式丢掉负部分后得到的慢区正预算。具体写 \(v=AU\)，\(\rho=|v|\)，\(\xi=\Im(\nabla v/v)\)，\(V=(1-|\xi|^2)_+\)，零点令 \(V=0\)。取 \(\omega\in S^2\)，\(\psi=\arg v-\omega\cdot x\bmod\pi\)，\(g_t=\Im(e^{-i(t+\omega\cdot x)}v)\)，\(h_t(q)=\Im(e^{-i(t+\omega\cdot x)}Aq)\)。对每个包围 \(\bar C\) 的球 \(B_s(y_*)\)，令 \(a=s^2-|P_\omega(x-y_*)|^2\)。实际得到稍强的
\[
\begin{split}
 \int_{C,\ \psi\in E} a\rho V\,dx
 \ \ge\ \int_E\bigg(2\int_C|g_t|\,dx
    &+\frac12\int_{\partial I}a|h_t(q_I)|\,dS\\
    &+\frac12\int_{\partial O}a
                 \big(|h_t(q_O)|+|h_t(\widehat q_O)|\big)\,dS\bigg)\,dt
                                                                    \tag{1}
\end{split}
\]
对每个 Borel 角集 \(E\subset\mathbb R/\pi\mathbb Z\) 成立。左端以 \(a\le s^2\) 放宽即涵盖 871 的原式。另可取 \(a=1\) 并删去体积代价 \(2\int_C|g_t|\)。各式在 \(|E|>0\) 时都有严格余量。

这里在整个候选夹层上检验所列各式，未把假想的有界非零分支逐个当作室另检。没有检验 871 中带快区和完整零集测度的有符号等式，或任意局部化的横向权。也没有要求夹层在 \(1\) 处有重根。这里研究真场已过哪些**必要不等式**时仍可能没有候选零壁。

## 二　正势同时激发两个实独立的复系数

取 \(c_1=-2Re_1,\ c_2=2Re_1\)，\(G_i=B_R(c_i)\)，\(\Sigma_i=\partial G_i\)，\(r_i=|x-c_i|\)。在球内置
\[
 \phi_i=(-1)^{n+1}\sin(r_i)/r_i,\qquad
 H_i=-\partial_{\nu_{G_i}}\phi_i|_{\Sigma_i}=1/R ,
\]
于球外补零。每球的 Dirichlet 根 \(1\) 简单。事实上 \(j_0(n\pi)=0\)，\(j_1(n\pi)=-(-1)^n/(n\pi)\)。由 \(j_{\ell+1}=(2\ell+1)j_\ell/r-j_{\ell-1}\) 得 \(\ell\ge1\) 时 \(j_\ell(n\pi)\) 是 \((-1)^n\) 乘 \(1/(n\pi)\) 的有理系数多项式，次数正好为 \(\ell\)，首项非零。由 \(\pi\) 的超越性不会为零。球谐分离即证。

取 \(T=B_{12R}\)，\(\Lambda\) 是 \(\partial T\) 的球外出射法导，\(p=e^{id\cdot x}\)。使用复**双线性**对称型
\[
 \begin{split}
 A_b(w,z)&=\int_T\{\nabla w\cdot\nabla z+
              (b_1p_1+b_2p_2-1)wz\}-\int_{\partial T}(\Lambda w)z,\\
 \mathcal A(w,z)&=A_b(w,z)+\tau^{-1}\sum_i\int_{\Sigma_i}wz/a_i,
 \qquad F(z)=\int_{\partial T}(\partial_\nu p-\Lambda p)z .
 \end{split}
\]
这里 \(p_i\ge0\) 为非零光滑函数，紧支于 \(R-1/4<r_i<R-1/8\)，\(a_i\) 是各壁上待选的光滑严格正实函数。对称性由实球谐对角化给出，能量测试用共轭函数，外球实虚部符号见 [863 §二](suffice-863.md)。入射固定，求 \(\mathcal A(U_\tau,z)=F(z)\) 对所有 \(z\in H^1(T)\) 成立。

记 \(m_i=\int_{G_i}p_i\phi_i^2>0,\ h_i=\int_{\Sigma_i}a_iH_i^2,\ d_i=h_i/m_i\)。取
\[
                        b_i=\tau d_i+\tau^2 L/m_i                  \tag{2}
\]
其中 \(L>0\) 先固定，再令 \(\tau\downarrow0\)。这是正体势和正面势。

在 \(\mathcal Z=\{z\in H^1(T):\int_{G_i}\phi_i z=0,\ i=1,2\}\) 上，\(\mathcal A\) 的逆从对偶到 \(H^1\) 一致有界。证明与 [866 §二](response-866.md) 相似。若有范数一的近核，以自身共轭测试，得到两面迹的二次范数 \(O(\sqrt\tau)\)。取弱 \(H^1\)、强 \(L^2\) 极限。用球内零迹补空间测试，因各球临界简单，极限在球内为零。球外用两球上零迹的测试，得到两球外的齐次出射 Dirichlet 解，亦为零。回到实部自测试，\(\Re\int\bar f\Lambda f\le0\) 给梯度趋零，矛盾。每个固定参数下加质量后强制，紧嵌入给满射。

取 \(Z_i=\phi_i+z_i,\ z_i\in\mathcal Z\) 满足 \(\mathcal A(Z_i,\mathcal Z)=0\)。即对 \(z\in\mathcal Z\)
\[
            \mathcal A(z_i,z)=\int_{\Sigma_i}H_i z
                                   -b_i\int_{G_i}p_i\phi_i z.
\]
固定 \(l_i\in\mathcal Z\)，在 \(\Sigma_j\) 上迹为 \(\delta_{ij}a_iH_i\)，可先提升再减去模态。对 \(z_i-\tau l_i\) 的方程右端只剩 \(O(\tau)\) 的体型和外球型。由补空间逆界及共轭自测试，
\[
 \|z_i\|_{H^1}=O(\tau),\quad
 \sum_j\|\gamma_{\Sigma_j}(z_i-\tau l_i)\|_2=O(\tau^{3/2}).
\]
故 \(z_i/\tau\rightharpoonup w_i\) 于 \(H^1\)，迹同 \(l_i\)。极限唯一且与 \(L\) 无关。确实在 \(\mathcal Z\) 中取两球壁零迹测试，极限方程右端为 \(-d_i\int p_i\phi_i z\)，同上一段的分区唯一性。特别在两球外 \(w_i\) 是上述球壁迹的纯出射解。

二阶系数不能从 \(O(\tau^{3/2})\) 直接读出。用 \(l_j\) 测试得到精确关系
\[
 \tau^{-1}\int_{\Sigma_j}H_jz_i
       =\delta_{ij}h_i-b_i\int_{G_i}p_i\phi_i l_j-A_b(z_i,l_j).
\]
于是对称矩阵 \(B_{ij}=\mathcal A(Z_i,Z_j)=\mathcal A(Z_i,\phi_j)\) 满足
\[
 \begin{split}
 B_{ij}&=\delta_{ij}b_i m_i-\int_{\Sigma_j}H_jz_i
                           +b_j\int_{G_j}p_j\phi_j z_i,\\
 \tau^{-2}B&\longrightarrow L\,\mathrm{Id}+M,\\
 M_{ij}&=d_i\int_{G_i}p_i\phi_i l_j+A_0(w_i,l_j)
                           +d_j\int_{G_j}p_j\phi_j w_i.              \tag{3}
 \end{split}
\]
这里 \(A_0\) 不含面势，\(M\) 可为复矩阵，与 \(L\) 无关。

令 \(U_*\) 是两闭球并集的外部声软总场，\(q_{*,i}=\partial_{\nu_{G_i}}U_*\)。在两球外用 \(w_i,U_*\) 互测，双线性型对称，内界方向为 \(-\nu_{G_i}\)，得
\[
             \tau^{-1}F(Z_i)\to g_i=F(w_i)
                          =\int_{\Sigma_i}a_iH_i q_{*,i}.           \tag{4}
\]
各球任一开片上的 \(q_{*,i}\) 都实张成 \(\mathbb C\)。否则某固定实投影有零 Cauchy 数据，延拓至无穷远，与指定行波和衰减散射部分矛盾。因此可分别选取非负局部小峰并加严格正小常数作为 \(a_i\)，使 \(g_1,g_2\) 实独立。至此固定 \(a_i\)。对充分大 \(L\)，
\[
              \beta=(L\,\mathrm{Id}+M)^{-1}g
\]
的两个分量也实独立，因为 \(L\beta\to g\)。

取 \(Y_\tau\in\mathcal Z\) 解补空间右端 \(F|_{\mathcal Z}\)，范数有界。其在两球外的弱极限为 \(U_*\)，由共轭自测试的面迹趋零和外域唯一性得出。写 \(U_\tau=Y_\tau+\sum_i t_iZ_i\)。以 \(Z_j\) 测试，因对称性和 \(Y_\tau\in\mathcal Z\)，剩下 \(Bt=(F(Z_j))_j\)。故对每一上述固定 \(L\) 和充分小 \(\tau>0\) 完整问题可逆，且
\[
 \tau t\to\beta,\qquad \tau U_\tau\to W=\sum_i\beta_i\phi_i
          \quad\text{强于 }H^1(T),\qquad
 U_\tau\to U_*+\sum_i\beta_i w_i
          \quad\text{在两球外至 }\partial O\text{ 的局部光滑意义下}. \tag{5}
\]
最后一项只需在两球外、\(T\) 内的紧集，用该区的弱 \(H^1\) 收敛和自由方程内点估计。

对预定的 \(O\)，极限外场至多在一个这样的 \(L\) 有整壁零迹。若有两个，作差是纯出射解，在 \(O\) 外为零，延拓到两球外并读 \(\Sigma_i\) 迹迫使 \(\beta\) 相同。两式相减给 \(\beta=0\)，矛盾。选避开这个值的大 \(L\) 并固定。这个步骤无须预设 \(O\) 有平片或非解析点。

## 三　去势得到真实内件，控制全部壁压

对每个固定的充分小 \(\tau\) 应用 [863 §四、五](suffice-863.md) 和 [866 §四](response-866.md)。先把各球的正面势改为内侧法向薄层，在 \(H^1\) 变分型范数下趋同。然后将固定的光滑非负体势换成格内微球，固定网格后连树、细管圆整。球和管全部可选在
\[
           B_{5R}\setminus\bigcup_i\overline{B_{R-1/2}(c_i)}
\]
内。两层势与 \(p_i\) 支在该连通开集，有限球间的树弧可在其中避开别的球和弧。每一步都先固定前面的参数。最后得到球型真件 \(I_j\)，体积趋零。对 \(\tau_j\downarrow0\) 作对角选择，内件场 \(U_j=u_{I_j}\) 补零到件内，满足
\[
 \begin{split}
 &\tau_j U_j\to W \quad \text{强于 }L^2(T)
             \text{ 且在 } r_i\le R-1 \text{ 上逐阶光滑收敛},\\
 &U_j\to U_*+\sum_i\beta_iw_i\quad
                \text{在 }\partial O\text{ 的固定邻域逐阶光滑收敛}.   \tag{6}
 \end{split}
\]
微球极限只需强 \(L^2\)，两处固定自由区域再用内点估计。外壁处保留未乘 \(\tau_j\) 的逼近。故所有充分大的 \(j\) 都有 \(U_j|_{\partial O}\not\equiv0\)，由 Rellich 及外部唯一延拓，远幅不相等。

各不等式对正数倍齐次。归一化
\[
                  \max_i|A\beta_i|=1 .
\]
由于 \(\beta_1,\beta_2\) 实独立，这组矩阵连同秩一极限是紧集。算子范数上界可依赖已固定的 \(R,d,L,a_i\)，故以下总是在固定它们后才取 \(j\) 大。计算中把场和所有压力再同乘 \(\tau_j\)。记 \(v_j=A\tau_j U_j,\ \rho_j=|v_j|\)。由 (6) 一致有
\[
            \rho_j\to |AW|=\sum_i |A\beta_i|\,|\phi_i|
                    \quad\text{于 }L^1(T).
\]
下文 \(\lesssim,\gtrsim\) 的常数均为绝对常数，允许开始成立的 \(j\) 依赖上述固定数据和 \(O\)。

关键是控制面积可能巨大的内件壁。分布意义下
\[
           (\Delta+1)\rho_j\ \ge\
                       |A\tau_j q_{I_j}|\,dS_{\partial I_j}.       \tag{7}
\]
确实在流体内用 \(\sqrt{|v_j|^2+\epsilon^2}-\epsilon\) 补零，二阶链式法则的凸性项非负，其余误差下界为 \(-\epsilon\)，壁上值和法导为零，得到极限正测度。在法导非零的壁片用 \(\rho_j=r|\partial_\nu v_j|+O(r^2)\) 读出这份壁测度，\(r\) 为流体向距离。其余部分只用非负性。

取 \(0\le\chi\le1\) 光滑紧支于 \(B_{6R}\)，在 \(B_{5R}\) 内且两个 \(r_i\ge R-1/2\) 的区域恒一，在任一 \(r_i\le R-1\) 处为零。由 (7)
\[
 \begin{split}
 \int_{\partial I_j}|A\tau_j q_{I_j}|
 &\le\int_T \rho_j(\Delta+1)\chi
   =\int_T|AW|(\Delta+1)\chi+o(1)\\
 &=4\pi R\sum_i|A\beta_i|+o(1)\ \lesssim R .                       \tag{8}
 \end{split}
\]
此处选择截断很重要。它避开了两球全部内部节点球，留下的正弦末层没有变号，每张外球壁的法导模为 \(1/R\)。对外件自身，固定光滑 \(O\) 给 \(\int_{\partial O}|A\tau_j q_O|=o(1)\)。对内件场在候选壁上的法导，由 (6) 再得 \(\int_{\partial O}|A\tau_j\widehat q_O|=o(1)\)。以上误差均对归一化矩阵一致。

另有
\[
                   \int_O\rho_j\lesssim R^2,\qquad
                   \sup_O\rho_j\lesssim 1 .                         \tag{9}
\]
第一条用 \(4\pi\int_0^R r|\sin r|\,dr\le2\pi R^2\)。第二条不需移动壁的一致 Schauder 界。由 (7)，四维函数 \(e^s\rho_j(x)\) 次调和。取单位球平均，利用 \(\sup_T|AW|\le1\) 及全域 \(L^1\) 误差趋零，得绝对常数界。

## 四　全部直线相角上的慢区密度

对给定归一化 \(A\)，选 \(|A\beta_i|=1\) 的一球。在
\[
     R/4\le r=r_i\le R/2,\qquad |\sin r|\ge1/2
\]
上，\(v_j\) 逐阶逼近常复方向乘实径向模。由 (6) 的一致性，取 \(j\) 充分大可使
\[
                    \rho_j\ge 1/(4r),\qquad
                    |\xi_j|\le1/8,\qquad V_j\ge1/2 .
\]
这里 \(\xi_j,V_j\) 由 \(v_j\) 计算，先固定 \(R\)，所需逼近精度允许依赖 \(R\)。这些半径的长度 \(\gtrsim R\)，全部属于 \(C_j=O\setminus\bar I_j\) 中的自由核心。

任取 \(\omega\)，用以 \(c_i\) 为心的球坐标 \(r,\sigma=\omega\cdot(x-c_i)\) 和方位角 \(\alpha\)，体积元为 \(r\,dr\,d\sigma\,d\alpha\)。只取 \(-r/2\le\sigma\le r/2\)。在固定 \(r,\alpha\) 的曲线上 \(|\partial_\sigma x|\le2\)，故 \(\psi_j\) 的连续实提升满足
\[
                 -5/4\le\partial_\sigma\psi_j\le-3/4 .
\]
对每个直线相角至少有常数乘 \(r\) 个内部原像。换元后对每个 Borel 角集 \(E\) 都有
\[
              \int_{C_j,\ \psi_j\in E}\rho_j V_j
                    \ \gtrsim\ R^2 |E| .                           \tag{10}
\]
下界只用了这一球内上述带状区域，且每个指定角都在那里有严格慢点。特别 \(g_t\) 在室内不能恒零，方向角度的紧性给 871 所需的固定正最小值。

为处理任意偏心的包围球，置 \(a_0=s^2-|P_\omega y_*|^2\)。因 \(I_j\Subset B_{5R}\)，包围球包含整个半径 \(8R\) 球面，故 \(|y_*|\le s-8R\)，从而 \(a_0\ge8Rs\)。在 \(|x|\le3R\) 的两核心上
\[
 a\ \ge\ a_0-6Rs-9R^2\ \gtrsim\ a_0 .
\]
在整个 \(\bar C_j\) 上 \(0\le a\le a_0+18Rs\lesssim a_0\)。所以 (1) 左端以归一化后的场计至少为常数乘 \(a_0R^2|E|\)。由 (8)、(9) 及两份外壁估计，右端至多为常数乘
\[
                      (R^2+a_0 R)|E|\ \lesssim\ a_0R|E| .
\]
取充分大 \(R\) 即得严格余量。无权 \(a=1\) 且无体积项时直接用 (8)、(10)。这也说明为何只用一处实驻波不够证明全体 \(A\) 的结论。一份实模的系数能被近秩一变换压得任意小，两个实独立的系数总能保留一份。

## 五　Newton 检验和结论范围

从同一核心有
\[
              \int_{C_j}V_j\gtrsim R^3,\qquad
              \int_{C_j}V_j\rho_j\gtrsim R^2 .
\]
由于直径至多 \(18R\)，对任意 \(y\in C_j\)，
\[
              N(V_j\rho_j)(y)\gtrsim R>2\sup_O\rho_j
\]
其中最后的不等式指把 \(R\) 取到绝对常数足够大，使用 (9)。以 \(\sqrt{V_j}\) 测试 \(\sqrt{V_j}N\sqrt{V_j}\)，得到范数下界 \(\int V_j/(72\pi R)\gtrsim R^2\)。体积式也有任意大的余量。于是 [873](newton-873.md) 的三式同时成立。一般 \(k>0\) 时把几何按 \(1/k\) 缩放。

这样，对每个预定的外件，只须选定一个足够大的 \(j\)，此后真实内件和真实单束均固定。通过的正预算与实际外壁零值之间仍有缺口。若还希望内件对**任何**第二外壁都没有整片外部零面，可另用库内[光滑形状泛型结论](../generic-shape-extensions.md)的固定方向版本。上述构造给出了 \(C^\infty\) 形状图中非空的开条件。确实在已选定的单个下标和严格余量下，仅需保持有限误差上界。(6) 所用的核心 \(C^1\) 误差、全域补零 \(L^1\) 误差、候选壁 \(C^1\) 误差都允许小幅增加，几何仍可保持在第三节的开区域内。对固定光滑件的小法图，拉回到固定大球，变分型在算子范数下连续，可逆性给 \(H^1\) 连续，自由紧集再用内点估计，补零的 \(L^1\) 连续由微分同胚趋于恒等得到。(7)–(10) 遂仍成立。该开集中取泛型件即得附加结论。前面对预定 \(O\) 的反查不依赖此泛型定理。

纸笔构造。它不提供真实同测对，也没有排除使用有符号等式、更细的横向权或完整的谱迹条件来检验同测。

