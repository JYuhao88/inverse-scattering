# 第三十九轮　从一个差异室定量传回无穷远

[上一轮的完整壁拼接](round-thirty-eight-assembly.md) · [上一轮的平移室](round-thirty-eight-room.md) · [严格嵌套、重二时的尖锐谱界](round-thirty-two-joint.md)

本轮不再寻找第二个平移室，也不用比较窗。**在任意一室上正交于共振模态的真实总场，不能给出小于式 (1) 的两体远场差。** 应用到实际单平面波的全阶辅助出射时，一室重数为 \(m\) 就最多损失 \(m-2\) 个末端奇异值。再计入共轭和同一份物理壁数据，会得到更紧的精确秩约束。这里使用两张完整物理壁，允许不同侧有许多室，也允许外域交有隐藏分支。

## 1　量词及先前结论的边界

取 \(k>0\) 及两个不同的非空有界连通光滑声软体 \(D_i\subset\mathbb R^3\)，各自外域 \(X_i=\mathbb R^3\setminus\overline D_i\) 连通。记 \(\Gamma_i=\partial D_i\)，\(G\) 为 \(X_1\cap X_2\) 的无界分支，\(K=\mathbb R^3\setminus\overline G\)。室指 \(K\cap X_i\) 的非空连通分支。任选一室 \(L\)，交换编号后使 \(L\subset X_1\)。记 \(V\) 为 \(L\) 上 \(k^2\) 的普通 \(H^1_0\) Dirichlet 复特征空间，\(m=\dim_\mathbb C V\)。若不共振，\(V=0\)。

第 2 至 4 节只要求 \(G,L\) 为 Lipschitz 域。在暴露共同壁点全部横截时这自动成立。单壁处为光滑图，暴露交线附近以两张壁的定义函数为前两个坐标，\(G\) 是外侧象限，邻接室是相邻象限。在 \(K\) 内室边界只能是自己的光滑壁。**假如原题有同测，所有暴露共同壁点必横截**，否则由 [2bc0f7aeb864fa20](../../experiments/danus/signed-runs/round15-patch/2bc0f7aeb864fa20.md) 应用到 \(G\) 中相等的一个实相，已得两体相同。因此对同测推论没有另加横截假设。

第 6 轮已用[生成树与角点有限展开](round-six-edge.md)把横交未知量压到最小单室维数。第 38 轮对[两壁完整密度](../../experiments/danus/signed-runs/round38-joint/d2bdc43b5f38550b.md)建立了分布拼接。这里将第 6 轮在边缘使用的调和升维改为室内随尺度移动的球心，以便在两份真实外域解中逐步控制微小的远场差。对比第 32 轮，下面的界弱于严格嵌套时的双阶乘尖锐界，适用几何更广。

## 2　单室正交时的远场下界

令 \(E\ne0\) 为任意全空间 Helmholtz 解，\(u_i=E+s_i\) 为对应总场，壁上零迹，\(s_i\) 满足 Sommerfeld 出射条件。写 \(A_i\) 为按 \(e^{ikr}/r\) 归一的 \(s_i\) 远场。固定球心为原点。只依赖 \(D_i,L,k\) 的常数 \(R>1,C>0,b>0\) 可取到使
\[
 e=\|E\|_{L^2(B_1)},\qquad
 \Lambda=2+\log\frac{\|E\|_{L^2(B_R)}}e,\qquad
 \boxed{\quad u_1|_L\perp V \ \Longrightarrow\
        \|A_1-A_2\|_{L^2(S^2)}\ge e\exp(-C\Lambda^b).\quad}          \tag{1}
\]
这里没有假定入射有有限角带宽。若 \(k^2\) 不在一室谱中，正交条件对所有整入射自动满足。共振时，下面第 5 节说明如何用两个已知匹配通道消去两项正交条件。

### 2.1　移动球心的局部估计

设 \(v\) 是固定光滑外域 \(X\) 上的 Helmholtz 解，自己壁上零迹，\(M_x(r)=\sup_{B_r(x)\cap X}|v|\)。取 \(x\in\bar X\) 在固定有界窗口内，尺度 \(r\) 足够小，\(|x-y|<r/8,\ B_{cr}(y)\subset X,\ 0<c<1/16\) 固定。则存在固定 \(0<\alpha<1\) 使
\[
     M_x(r/8)\le C \big(\sup_{B_{cr}(y)}|v|\big)^\alpha
                         M_x(r)^{1-\alpha}.                             \tag{2}
\]
在大球全在外域内时不需要零壁值。

取四维调和提升 \(H(z,t)=e^{kt}v(z)\)。以 \((y,0)\) 为心的 \(r/2\) 球内，若遇到物理壁，壁点处
\[
                   (p-y)\cdot n_X(p)\ge cr-Cr^2\ge0.
\]
这是将正值在 \(X\) 侧的光滑带符号距离在 \(p\) 展开到 \(y\)，\(n_X\) 指向实体内。中心相对壁的线性深度压过了壁面弯曲的二次误差。故不要求物理体星形。

以新中心为原点，记 \(D(s)\) 为球内乘积外域上的 \(\int|\nabla H|^2\)，\(J(s)\) 为球面部分的 \(\int|H|^2\)。分部及 Rellich 散度恒等式给出
\[
 \begin{aligned}
 D&=\Re\!\int_{\rm sphere}\bar H\,\partial_sH,\qquad J'=3J/s+2D,\\
 sD'&=2D+2s\!\int_{\rm sphere}|\partial_s H|^2+
               \int_{\rm side}(z\cdot n)|\partial_n H|^2 .
 \end{aligned}
\]
这里 \(z\) 为居中的四维变量。可先取几乎处处横截的半径，\(D,J\) 局部绝对连续。非零解的 \(J\) 严格正，否则截域内调和最大原理给出解恒零。由 Cauchy–Schwarz，\(sD/J\) 非降，故 \(J/s^3\) 非降且关于 \(\log s\) 对数凸。在 \(cr/2,r/2\) 两个端点插值得到 \(3r/8\) 的上界。将 \(|H|^2\) 跨侧面补零仍次调和，其值及一阶法导均为零。用积分和半径 \(r/16\) 的次平均估计控制 \(r/4\) 球，得 (2)。

若每个尺度 \(r_j=r_0\,8^{-j}\) 均有上述小球且 \(\sup_{B_{cr_j}(y_j)}|v|\le C_0 M\)，最初 \(M_x(r_0)\le e^{C_1\Lambda}M\)，则 (2) 使 \(\log^+(M_x(r_j)/M)\) 每次至多乘 \(1-\alpha\) 再加常数。只要 \(J_0=\lceil C_2\log\Lambda\rceil\) 轮，就有
\[
            M_x(r_{J_0})\le C_3M,\qquad
            r_{J_0}\ge c_1r_0\Lambda^{-C_4}.                           \tag{3}
\]
这里最后的尺度仍是逆幂级。

还需一个初等边界估计。若以壁点为心的半径 \(r\) 球内 \(|v|\le M\)，沿指向外域的法线距离 \(t<r/8\) 处 \(|v|\le CMt/r\)。在四维乘积壁的实体侧放半径 \(r/4\) 的内切球，用同心半径 \(r/4,r/2\) 间的径向调和屏障 \((r/4)^{-2}-\rho^{-2}\) 乘合适常数比较提升的模即可。内部球梯度估计 \(|\nabla v|\le CM/r\) 由调和提升直接得到。

### 2.2　室内幅度及边界幅度

取固定 \(R_0>2\)，两体和 \(\bar L\) 均在其内并远离球面。增大 \(R\) 后两体总场在 \(|x|\le5R_0\) 的各自闭外域都受 \(Ce^{\Lambda} e\) 控制。整入射的固定阶导数由大球内 \(L^2\) 控制，截球后固定出射问题的逆有界，局部提升到壁的估计见 [1cc3efa01013b6d9](../../experiments/danus/signed-runs/round31-fixed/1cc3efa01013b6d9.md) 及 [399cdf7cc282d580](../../experiments/danus/signed-runs/round38-near/399cdf7cc282d580.md)。

写 \(M=\sup_L|u_1|\)。从室中固定内球出发，在连通的 \(X_1\) 中由有限条固定内球链到达整个半径 \(R_0\) 的球面邻域。内点三球插值和导数估计给球面 Cauchy 数据上界 \(CM^\theta(e^{C\Lambda}e)^{1-\theta}\)。用该球面向 \(B_1\) 作内部 Green 表示，出射修正由外部表示恰消去，恢复的是整入射 \(E\)。所以
\[
                         M\ge e\,e^{-C\Lambda}.                        \tag{4}
\]
两体在上述窗口中的场从而都受 \(e^{C\Lambda}M\) 控制。

若 \(u_1|_L\perp V\)，则
\[
                         \sup_{\partial L}|u_1|\ge c_0 M.               \tag{5}
\]
否则取上确界归一为 1、边界模上确界 \(\delta_n\to0\) 的反例列。对 \(L\times\mathbb R\) 的有限时间带内的调和提升，取 \((|H|-C\delta_n)_+\) 再跨壁补零，仍次调和。可多减趋于零的正数，保证正部在壁附近已为零。以 \((x,0)\)，\(x\in\partial L\) 为心，Lipschitz 外锥在每尺度给出固定比例的缺失球。从内四分之一球的任意点作半径 \(2r/3\) 次平均，覆盖靠中心的这个缺失球。上确界从 \(r\) 到 \(r/4\) 至少乘一个固定小于 1 的因子。迭代得距壁 \(r\) 处上界 \(Cr^\eta+C\delta_n\)。内点紧性遂给非零极限，连续至壁取零，仍正交 \(V\)。分实虚部，以 \(\operatorname{sgn}(f)(|f|-\tau)_+\) 作内部紧支检验，梯度范数受 \(k\|f\|_2\) 控制。令 \(\tau\downarrow0\) 弱紧性给极限属于 \(H^1_0(L)\)，因而在 \(V\) 中，矛盾。

## 3　两次估计靠近孔口的真实场

对每个 \(x\in\overline L\) 和每个小尺度，Lipschitz 室都有 (2) 要求的内球，球中 \(u_1\) 的模至多为 \(M\)。用 (3)、(4) 得到共同半径 \(r\ge c\Lambda^{-a_1}\)，使整个 \(B_r(x)\cap X_1\) 中 \(|u_1|\le CM\)。

取 (5) 的最大点 \(x\)，因 \(u_1\) 在第一壁为零，必有 \(x\in X_1\cap\partial G\subset\Gamma_2\)。局部边界估计给 \(\operatorname{dist}(x,\Gamma_1)\ge c_1r\)。内部梯度估计遂给半径 \(r'=c_2r\) 的球，其中
\[
                      c_0M/2\le |u_1|\le CM.
\]
缩小固定倍数后，球内的 \(X_2\) 全在 \(G\)，因为可包在 \(X_1\) 内的第二壁光滑小图，外侧连通且见到 \(G\)。

不能用第一体的室内幅度直接估计另一体的壁面梯度。现在从 \(r'\) 开始对 \(u_2\) 作第二次 (3)。每个尺度 \(s\) 都沿第二壁的实体外法向找一颗半径 \(cs\) 的小球，距壁也至少 \(cs\)，且在 \(G\) 内。若其上某点有 \(|u_1-u_2|\ge c_0M/8\)，已找到差异。否则所有这些小球中 \(|u_2|\le CM\)，迭代至 \(r''\ge cr'\Lambda^{-a'}\) 得到整个 \(B_{r''}(x)\cap X_2\) 中的统一上界 \(C'M\)。沿同一法向走 \(c_3r''\)，取固定 \(c_3>0\) 足够小，局部边界估计使 \(|u_2|\le c_0M/4\)。两种情况都给出
\[
       y\in G,\qquad |y|\le2R_0,\qquad
       \operatorname{dist}(y,\partial G)\ge c\Lambda^{-a_2},\qquad
       |u_1(y)-u_2(y)|\ge c M.                                         \tag{6}
\]

## 4　从近场点到远幅

写 \(v=u_1-u_2\)，为 \(G\) 中的纯出射场。由 Lipschitz 图内竖直高度与边界距离可比，从 (6) 的点沿几何级数增加高度，以高度固定小比例作内球半径，至多 \(C(1+\log\Lambda)\) 次固定比率球估计就可接到离壁固定距离的紧集。从该紧集到 \(2R_0<|x|<3R_0\) 只需有限条固定球链。将该环带上确界 \(m_0\) 反向传至 \(y\)，用窗口界 \(B=e^{C\Lambda}M\)，得
\[
         |v(y)|\le CB(m_0/B)^\theta,\qquad \theta\ge c\Lambda^{-a_3}.
\]
故 \(m_0\ge M e^{-C\Lambda^{a_4}}\)。用内部次平均，在稍大的 \(7R_0/4<|x|<13R_0/4\) 环带也得同型 \(L^2\) 下界。

将 \(v\) 在外球展开为球 Hankel 函数 \(h_\ell^{(1)}(kr)\) 乘标准正交球谐，系数平方和为 \(k^2\|A_1-A_2\|_2^2\)。固定正紧区间内，球 Hankel 有限和除以最高逆幂项后，去掉公共 \(e^{iz}\) 因子，余和为
\[
             \sum_{s=0}^\ell \frac{(-2iz)^s}{s!}
                   \prod_{j=0}^{s-1}\frac{\ell-j}{2\ell-j}
                   \longrightarrow e^{-iz}.
\]
由支配收敛，环带内相对半径 \(R_0\) 的模长比至多 \(C(4/7)^\ell\)，低阶绝对模至多 \(e^{C(\ell+1)\log(\ell+2)}\)。因此环带 \(L^2\) 范数至多
\[
       C e^{C(n+1)\log(n+2)}\|A_1-A_2\|_2+CB(4/7)^n .
\]
取 \(n=\lceil C_5\Lambda^{a_4}\rceil\)，\(a_4\ge1\)，使尾项小于已得下界的一半。代入 (4)，增大幂指数即得 (1)。

**直接推论。** 记 \(H_g(x)=\int_{S^2}e^{ik\omega\cdot x}g(\omega)\,dS\)，\(F_i g\) 为该入射的第 \(i\) 体散射远幅，\(F=F_1-F_2\)。在全体次数不超过 \(N\) 的复球面多项式 \(\mathcal P_N\) 上，
\[
          s_j(F|_{\mathcal P_N})\ge \exp(-Cj^\beta),\qquad
                         1\le j\le(N+1)^2-m.                          \tag{7}
\]
这里及下文奇异值按降序，均取球面面积 \(L^2\) 范数。事实上，次数至多 \(n\) 的单位输入在球内径向分量为 \(4\pi i^\ell j_\ell(kr)\) 乘角系数。\(j_\ell(z)\) 首项 \(z^\ell/(2\ell+1)!!\)，相邻项绝对比为 \(z^2/[2(s+1)(2\ell+2s+3)]\)。在固定小环带取下界，在 \(B_R\) 内取上界，按单阶径向比值及正交性得 \(e\ge C^{-n-1}/n!\)，\(\Lambda\le C(n+1)\)。正交至 \(V\) 至多扣除 \(m\) 列。取满足 \((n+1)^2-m\ge j\) 的最小 \(n\)，则 \(n\le N,\ n+1\le C_m\sqrt j\)，由 (1) 和极小极大原理得 (7)。在全部 \(L^2\) 输入上每个 \(j\) 都有此界。

## 5　单波匹配时只损失 \(m-2\) 列

现在假定 \(E=e^{ikd\cdot x}\)，\(d\in S^2\) 实，两体完整复远场同为 \(A\)。记总场 \(U_i\)，球面均值为零的复多项式空间 \(\mathcal E_N\subset \mathcal P_N\)，\(h_N=(N+1)^2-1\)，\(T=\nabla/(ik)\)。任给 \(w_i=\alpha U_i+\bar\alpha\bar U_i\)，两体取同一 \(\alpha\ne0\)。写 \(R_i(p,w_i)\) 为将 \(p(T)w_i\) 在整张 \(\Gamma_i\) 的值迹作 Dirichlet 数据的辅助出射远幅。考虑
\[
 \begin{split}
 \Delta_Np&=R_1(p,w_1)-R_2(p,w_2),\\
 B_N(p,q)&=\big(R_i(p,U_i)+R_i(q,\bar U_i)\big)_{i=1,2}.
 \end{split}
\]
前者是两份向量之差，后者保留两份向量。取 \(a=m-2\ge0\)。有仅依赖固定实验和实相的 \(C,b>0\)，使
\[
 \begin{aligned}
 s_j(\Delta_N)&\ge e^{-Cj^b}&& (1\le j\le h_N-a),\\
 s_j(B_N)&\ge e^{-Cj^b}&& (1\le j\le2h_N-a).
 \end{aligned}                                                       \tag{8}
\]
在一室重二时可达最小奇异值。

**共同的两项校正。** 设 \(W(\omega)=\overline{A(-\omega)},\ \tau=ik/(2\pi)\)。由[单壁公式](round-thirty-one-radiation.md)
\[
 \begin{split}
 R_i(p,U_i)&=A[p-p(d)],\\
 R_i(p,\bar U_i)&=(1+\tau F_i)[W(p-p(-d))],\\
 \Delta_Np&=\tau\bar\alpha F[W(p-p(-d))].
 \end{split}                                                         \tag{9}
\]
第一式减去 \(p(d)U_i\) 消掉入射。第二式先减 \(p(-d)\bar U_i\)，再减去入射密度 \(-\tau W(p-p(-d))\) 的物理总场，恰好消去入射型球波。相同计算给出 \(\bar U_i\) 的整入射为 \(e^{-ikd\cdot x}+H_{-\tau W}\)。这两份校正在两个实体上都匹配。因 \((1+\tau F_i)W\) 是反向入射的远幅，\(s_1(\Delta_N)\) 在反向也匹配时有界，否则随 \(N\) 线性增长，后一项来自 \(p(-d)\) 的评价范数 \(\sqrt{h_N/(4\pi)}\)。反向也匹配要求每一室 \(m\ge4\)，因为两方向总场及其共轭线性独立。沿射线先消掉两种平面项，再分离出射和入射球波。两方向的出射振幅若相关，某非零两平面组合在整壁为零，但从一个非零内点垂直于 \(d\) 走向壁面值不变，矛盾。

取 \(p\in\mathcal E_n\) 单位，\(g=W(p-p(-d))\)。要求 \(H_g\) 的第 1 体总场在 \(L\) 上正交于 \(V\) 中垂直于 \(U_1,\bar U_1\) 的部分，这只扣除至多 \(m-2\) 维。再减去对这两项的投影，等价于取整入射的角分布
\[
             \mu=g\,dS-\beta\delta_d-\gamma(\delta_{-d}-\tau W\,dS).
\]
两体同步减去同样系数，远场差仍为 \(Fg\)。对任意 \(\beta,\gamma\)，该入射均满足
\[
                  e\ge e^{-C(n+1)\log(n+2)},\qquad \Lambda\le C(n+1). \tag{10}
\]

为核对 (10)，在 \(|W|\) 有正下界的球冠作大圆插值，得 \(\|g\|_2\ge C^{-n-1}\)，同样 \(\|A(p-p(d))\|_2\ge C^{-n-1}\)。具体地沿过最大点的圆，将次数 \(n\) 的三角多项式乘 \(e^{int}\)，在球冠内固定短弧取 \(2n+1\) 等距点。插值分母至少 \((c/n)^{2n}j!(2n-j)!\)，故小弧上确界损失至多 \(C^n\)。球面梯度由各大圆 Fourier 系数给出多项式增长，故小弧的下界可扩至面积至少 \(C^{-n-1}\) 的小盘，增大 \(C\) 即可。

由远场积分核 Taylor 展开，\(W\) 到 \(n\) 阶的误差至多 \(C^n/n!\)。于是 \(g\) 在 \(2n\) 阶以上的尾为 \(O((n+1)C^n/n!)\)。在 \(2n<\ell\le3n\) 间，两个方向原子的 Gram 对角为 \(n^2\) 量级，非对角由交错求和只有 \(O(n)\)，\(W\) 校正范数固定。因此若 \(\Pi_\ell\) 保留不高于 \(\ell\) 阶的矩，
\[
     \|\Pi_{3n+L_0}\mu\|_2\ge C^{-n-1}(1+|\beta|+|\gamma|).
\]
先在额外频带控制两个系数，再在全带控制 \(g\)，吸收阶乘尾即得。有限个低阶可固定增大 \(L_0\)，因为奇异原子与连续密度独立，全部多项式矩分离测度，输入空间有限维。取 \(\ell=3n+L_0\)，低阶球内展开按第 4 节逐阶估计；余下测度的角矩到 \(\ell\) 阶全消，故其入射在 \(B_R\) 受 \(C_R^{\ell+1}(n+1)(1+|\beta|+|\gamma|)/\ell!\) 控制。用低阶球内下界相除得 (10)。

将 (10) 代入 (1)，对该余维至多 \(a\) 的空间应用 (9)，得到差响应的下界。对联合响应只在第二项 \(q\) 上施加这 \(a\) 个条件。由两输出之差先控制 \(q\)，再由 (9) 的第二项至多 \(C(n+1)\|q\|_2\) 及第一项的球冠下界控制 \(p\)。如第 4 节取最小满足维数要求的 \(n\)，得到 (8)。

## 6　精确核还要支付共轭的维数

仍设为同一实方向匹配。记 \(t_N=\dim_\mathbb C\ker\Delta_N\)，由 (9) 与 \(\alpha\ne0\) 的选择无关。记 \(b_N=\dim_\mathbb C\ker B_N\)。由单壁出射唯一性及 Rellich，\(b_N\) 也就是
\[
 (P,Q)\mapsto
 \big(\gamma_i[P(T)U_i+Q(T)\bar U_i]\big)_{i=1,2}
\]
的复核维数，其中 \(\gamma_i\) 在整张物理壁取值。用真实模态对的壁法导及切向导数，通过 Helmholtz 方程递推法导，即可组成这些列。对于任一侧的每一室 \(L\)，令
\[
 h_L=\dim_\mathbb C\{g\in C^\infty(\Gamma_i):
        (P_i^+g-P_i^-g)|_{\partial L\cap X_i}=0\},
\]
其中 \(P_i^\pm\) 分别求解出射、入射外域 Dirichlet 问题。则
\[
                 \boxed{0\le b_N\le t_N,\qquad
                         2t_N-b_N\le h_L\le m_L-2.}                   \tag{11}
\]
故联合值迹满列秩时，差响应缺失一个复列至少再占两维实模态。若一室 \(m_L=3\)，出现差响应降秩就只能有 \(t_N=b_N=h_L=1\)。

取 \(p\in\ker\Delta_N\)，写 \(p_\pm=p-p(\pm d)\)，
\[
 g_{i,p}=\gamma_i p_-(T)\bar U_i,\qquad
 Y_{i,p}=p_-(T)\bar U_i-P_i^+g_{i,p}=P_i^-g_{i,p}-P_i^+g_{i,p}.
\]
第一项的入射型球波系数为 \(p_-(-\omega)\overline{A(\omega)}\)。由出射项同远场，两份 \(Y_{i,p}\) 在 \(G\) 相等，各自在自己的壁上取零，故孔口也为零。特别要保留两算子的同一份输入。若在一室为零，延拓至相应物理外域，则同一场既出射又入射，系数恒零，\(A\) 在开片非零使 \(p_-=0\)，零均值给 \(p=0\)。令这些限制张成的空间为 \(Y\)，则 \(\dim Y=t_N\)。其共轭也落在衰减核的像内。

联合值迹核到 \(Y\cap\bar Y\) 的对应正是
\[
             (P,Q)\longmapsto
             \big(P_+(T)U_i+Q_-(T)\bar U_i\big)|_L.
\]
联合迹零使出射部分等于 \(-P_i^+g_{i,Q}\)，共轭后同理。单射性由出射、入射分离及 \(A\) 非恒零。反向，若 \(Y_{i,p}=\overline{Y_{i,r}}\) 在一室成立，等式可经该物理外域、\(G\)、另一物理外域接续。两种分解的入射部分一致，出射部分也一致。取第一份的入射项和第二份的出射项，即得联合核中的 \((r^\sharp,p)\)，其中 \(r^\sharp(\omega)=\overline{r(-\omega)}\)。所以 \(b_N=\dim(Y\cap\bar Y)\)。数 \(Y+\bar Y\) 的维数，结合[同数据核的逐室上界](../../experiments/danus/signed-runs/round36-index/fc89a6590b1c0f9b.md)即得 (11)。

## 7　审稿记录与限制

| 结论 | 已接受事实 | 核验 |
|---|---|---|
| 第 2 至 4 节，单室正交与远场差 | [b8b1e8cc80e15934](../../experiments/danus/signed-runs/round39-room/b8b1e8cc80e15934.md) | [c9e3d76592e25d54](../../experiments/danus/signed-runs/round39-room/verification.json) |
| 第 5 节，单波匹配下的两项校正与奇异值 | [4b43e4e09a35fd61](../../experiments/danus/signed-runs/round39-weighted/4b43e4e09a35fd61.md) | [ab752cb7a25408d6](../../experiments/danus/signed-runs/round39-weighted/verification.json) |
| 第 6 节，差核与联合核的交维数 | [808381ae3660da35](../../experiments/danus/signed-runs/round39-joint/808381ae3660da35.md) | [8792a05a9b726d2e](../../experiments/danus/signed-runs/round39-joint/verification.json) |

以上均为 Danus 独立文本核验，本文没有将这些 PDE 论证送入 Lean 内核。式 (1) 的正交条件在原单波匹配的室上当然不成立，必须先扣除已知的匹配分量才能用于式 (8)。常数与幂次依赖固定几何及频率，不可据单项极小数值判定矛盾。第 6 节给出的是精确有限维必要条件。若所有辅助列都保持相应的秩且奇异值没有超出 (8) 的允许范围，本轮尚不能排除这种实际双壁，也没有构造平面波反例。
