# 第四十轮　远场趋于零时的高阶导数带、插值代价和解析半径

[总报告](round-forty.md) · [定性定理及记号](round-forty-local.md) · [横交与相对惯性](round-forty-room.md)

## 1　高阶导数带上有多大的右逆

三维固定光滑非空有界连通声软实体，外域 \(X\) 连通，\(k>0\)，入射 \(e^{ikd\cdot x}\) 的 \(d\) 是实单位向量。总场 \(U\) 具有零迹与出射修正，远幅 \(A\) 按 \(e^{ik|x|}/|x|\) 归一。沿用
\(V=(\partial_d^2+k^2)U,\ B=k^2(1-(d\cdot\omega)^2)A,\ C(\omega)=\overline{B(-\omega)}\)。

**定理。** 设 \(B,C\) 在复常数上线性独立。在 \(X\) 中固定 \(M\ge1\) 个不同中心及导数阶 \(b\ge0\)。每个中心取 \(|\beta|\le b,\ \beta_3\le1\) 的复导数，分成实虚两列数据。设 \(r=M(b+1)^2\)。存在长度不超过 \(r-1\) 的有限组旋转词 \(L\) 和整数 \(H>1\)，使对每个充分大的 \(N\)，以
\[
                  L\partial^\alpha V/|\alpha|!,\qquad
                    N\le|\alpha|\le HN
\]
的上述导数表作列的实矩阵满行秩，最小行奇异值至少 \(e^{-cN}\)。旋转生成元为 \(R_i=(e_i\times x)\cdot\nabla\)，允许空词。任意单位目标都能精确达到，所用实系数的欧氏范数至多 \(e^{cN}\)。所得出射场 \(Z_N\) 满足
\[
        \|(Z_N)_\infty\|_\infty\le e^{c'N}/N!,\qquad
        \|Z_N\|_{C^s(K)}\le e^{c_{s,K}N}\quad (K\Subset X).
\]
整个证明中 \(M,b\)、中心、几何、波数和入射均固定。没有对越来越密的边界取样给出统一常数。

[原命题 c34616ef418ef913](../../experiments/danus/signed-runs/round40-gap/c34616ef418ef913.md) · [审稿 752cc14553f3c33c](../../experiments/danus/signed-runs/round40-gap/verification.json)

### 1.1　选择与阶带无关的旋转词

在实特征球面 \(Y=ik\omega\) 上，\(p_\beta(Y)=Y^\beta\) 为相容导数的自由坐标。模 \(Y\cdot Y+k^2\) 对第三变量作首一除法，余式一次或常数，在开圆盘上代入两个不同的根就能检验独立性。次数计数给 \((b+1)^2\)，平面波求值张成全体相容数据。

\(e^{x_j\cdot Y}p_\beta(Y)\) 共 \(r\) 个函数也独立。否则相应点分布之和产生零远场自由势。Rellich 和去有限点后的连通性使势在源外为零，对每点分别用局部截断的平面波试验源方程，回到单中心独立性。

在一般球面点，这组函数的所有角微分行在 \(r-1\) 阶内达到满秩。若某一阶在未满秩时停止增长，取两级秩同时达到最大且可固定基行的开片。基行的任意一阶导仍为它们的光滑组合，以后各阶同样如此。某一点处所有 Taylor 行都有共同非零核向量，违反解析独立性。秩从一开始，坐标微分由旋转以光滑系数生成。选 \(r\) 个 \(D_i=(Y\times e_i)\cdot\partial_Y\) 的词，使
\[
    C_{L,j\beta}(Y)=e^{-x_j\cdot Y}
             D_{\mathrm{word}}[e^{x_j\cdot Y}p_\beta(Y)]
\]
组成多项式方阵，其行列式 \(\Delta\) 在球面某开片非零。对应空间旋转词 \(L\) 的次序须**倒过来**，因空间和频率微分可交换。该多项式正是先对输入用 \(L\)，再在 \(x_j\) 求 \(\partial^\beta\) 的常系数求值符号。

### 1.2　缺少整段高阶导数会发生什么

反设找不到 \(H,c\)。依次取 \(H=c=n\to\infty\)，选递增 \(N=N_n\) 和实单位行泛函，使该带每列读数至多 \(e^{-nN}\)。用 \(V_+=V,V_-=\bar V\) 和一对共轭系数 \(\lambda_{j\beta,\pm}\) 表示泛函，取子列使系数趋向某非零向量。对每一行构造
\[
 f_L(t)=\sum_{j,\beta,\sigma}\lambda_{j\beta,\sigma}
              C_{L,j\beta}(\partial_t)V_\sigma(x_j+t).
\]
它们在固定小球有一致解析界。因平移在旋转前执行，带内所有 \(\partial^\alpha f_L(0)/|\alpha|!\) 绝对值至多 \(e^{-nN}\)。

把 \(f_L\) 在原点展开成正则球谐波 \(j_l(k|t|)Y_{lm}(\widehat t)\)，截取 \(l<N\) 得整解 \(E_L\)。在固定小球误差至多 \(e^{-c_0 nN}\)，在任意固定半径 \(R\) 的球上 \(\|E_L\|_\infty\le e^{C_R N}\)。具体地，写 \(P_l\) 为 \(l\) 次齐次 Taylor 项在单位球面的限制。投影到球谐次数 \(l\)，正则径向解的首项是 \((ku)^l/(2l+1)!!\)，其余项除去首项后由径向递推界于 \(e^{k^2R^2}\)。其首项系数由 \(P_l\) 的同阶球谐投影给出。故半径 \(u\le R\) 处该阶球谐部分的上确界至多
\[
               C_R\sqrt{l+1}\ u^l\|P_l\|_{L^2(S^2)} .
\]
普遍有 \(\|P_l\|_2\le C^{l+1}\)，带内多项式公式给出 \(C3^l e^{-nN}\)。取固定小 \(u\) 后，带内和与 \(nN\) 以上的几何尾和都达到所需误差。低阶和给出任意固定球上的界。固定阶微分用内部估计，在略小球上保持上述量级。

### 1.3　从局部近似到辐射矛盾

对各式施加多项式方阵的余子式微分并求和。每个目标列留下
\[
  G_{j\beta}(t)=\Delta(\partial_t)
                  \sum_\sigma\lambda_{j\beta,\sigma}V_\sigma(x_j+t).
\]
其余中心先消去，故只用一条固定路径。此式仍被一列整波以 \(e^{-c_1nN}\) 精度逼近，各固定球内整波至多 \(e^{C_R N}\)。从 \(0\) 沿 \(X-x_j\) 内固定紧管道搬到完整包围球面。对误差 \(h\) 作四维调和提升 \(e^{k x_4}h(t)\)，齐次调和展开正交及 Hölder 给球内 \(L^2\) 范数关于对数半径的对数凸性。三球不等式和内点估计在每一步把旧小量的正幂乘以全局界的余幂，覆盖紧管道与球面只用固定有限步。因 \(n\to\infty\)，误差在球面上以 \(C^1\) 趋零。

整波的 Cauchy 数据对任意正则球谐模的双线性 Green 配对为零。令系数取极限，\(G_{j\beta}\) 的极限仍有该性质。每阶径向解与正则解的 Wronski 行列式为零，只能含正则径向模。即便球半径恰为某个 Dirichlet 节点，这里也用到了法导。由正则球贝塞尔函数的正弦渐近和球谐的奇偶性，出射幅与反足处入射幅之和为零。于是
\[
 e^{ik\omega\cdot x_j}\Delta(ik\omega)
    (\lambda^{\rm lim}_{j\beta,+}B+\lambda^{\rm lim}_{j\beta,-}C)=0 .
\]
在行列式非零开片上应用解析独立性，所有极限系数都为零，矛盾。

奇异值界给出右逆。固定紧集上解析微分有阶乘界，有限旋转词只增加固定阶及多项式损失。远幅上归一前的列是对 \((ik\omega)^\alpha B\) 作固定角向微分，至多 \(C^{|\alpha|+1}\)。列数仅按多项式增长，故得到定理中的估计。

## 2　只使用原夹层的插值代价

取严格嵌套 \(I\Subset O\)，两实体满足上述光滑、连通和外域连通要求。设同一 \(k,d\) 的全部复散射远幅相等，\(U\) 为内体总场，\(Q=O\setminus\bar I\) 连通。实基 \(w=(w_1,w_2)\) 张成 \(\Re U,\Im U\) 的平面。重数二时任意实本征基都可以。记 \(G_E\) 为从 \(\partial E\) 的 Dirichlet 数据到出射远幅的映射。取固定光滑连通且外域连通的 \(I\Subset J\Subset O\) 和 \(x\in\partial O\)。对实常系数微分多项式 \(p\) 令 \(v=p(\partial)w\)，定义
\[
 {\cal C}(\eta,\delta)=
 \inf_{\substack{v(x)=\eta\\ \|G_O(v|_{\partial O})\|_{L^2(S^2;\mathbb C^2)}\le\delta}}
                    \|v\|_{L^2(\partial J;\mathbb R^2)} .
\]
空集记为 \(+\infty\)。**定义不使用传播方向**。以相同实基变换将 \(\eta\) 对应到复数 \(z\)。按两列法导的负单层远幅的复秩分类，令 \(L_\delta=\log(1/\delta)\)。

* 秩二时，全部单位目标的代价满足
\[
 \exp(c L_\delta/\log L_\delta)
 \ \le {\cal C}(\eta,\delta)\le\
 \exp(C L_\delta/\log L_\delta).                                      \tag{2}
\]
* 秩一时，有 \(A^\#=c_*A,\ |c_*|=1\)。记 \(\ell\) 为 \(\bar z=c_*z\) 对应的实直线。任一可行目标都满足 \(\operatorname{dist}(\eta,\ell)\le C\delta\)。直线上的两个单位目标仍满足 (2)。因此对固定线外目标，小容差时无解。
* 两个上界都可用次数 \(O(L_\delta/\log L_\delta)\) 且被 \((d\cdot X)^2+k^2\) 整除的实多项式达到，无需旋转。下界和不可行性不要求整除。下界对 \(J=I\) 仍成立，直接把上界也移到该处需要 \(U\) 能跨整张内壁解析延拓。

[代价 1654e9d95eade2c7](../../experiments/danus/signed-runs/round40-price/1654e9d95eade2c7.md) · [审稿 7dceb259053e565c](../../experiments/danus/signed-runs/round40-price/verification.json) · [秩一补全 020c03f9a82143a5](../../experiments/danus/signed-runs/round40-line/020c03f9a82143a5.md) · [重审 997909900f0a1733](../../experiments/danus/signed-runs/round40-line/verification.json)

### 2.1　下界

令 \(Z=p(\partial)U,\ \alpha=p(ikd),\ Y=Z-\alpha U\)。\(Y\) 在内体外纯出射，且因 \(U|_{\partial O}=0\)，有 \(|Y(x)|=|z|\ge c_0>0,\ \|Y_\infty\|_2\le C\delta\)。设 \(M=\|Y\|_{L^2(\partial J)}\)。若 \(U|_{\partial J}=0\)，直接以 \(Z\) 计费。否则 \(G_J(U|_{\partial J})\ne0\)，由
\[
        G_J(Z|_{\partial J})=\alpha G_J(U|_{\partial J})+Y_\infty
\]
得 \(|\alpha|\le C(\|Z\|_{L^2(\partial J)}+\delta)\)，故始终有 \(M\le C(\|v\|_{L^2(\partial J)}+\delta)\)。从固定光滑壁到远幅及相隔正距离的紧集的评价对 \(L^2\) 数据有界，可用外域 Dirichlet Green 核的法导表示。

包围 \(J\) 的固定球面上场至多 \(CM\)。在半径大于该球两倍的固定环域上展开出射球谐波。低阶至 \(n\) 的球汉克尔函数至多阶乘增长，系数平方和由远幅控制。高于 \(n\) 的径向模相对于原球面的模比至多 \(C2^{-n}\)，来自固定正半径区间上最高逆幂项的大阶渐近。缩小环域后用内部估计，再经固定三球链到 \(x\)，得某个 \(0<\theta<1\) 使
\[
 c_0\le C M^{1-\theta}
 \left[e^{C(n+1)\log(n+2)}\delta+2^{-n}M\right]^\theta .             \tag{3}
\]
取 \(n=\lfloor a L_\delta/\log L_\delta\rfloor\)，固定 \(a>0\) 足够小，首项至多 \(e^{-L_\delta/2}\)。点值已使 \(M\) 有正下界，因此括号至多 \(C2^{-n}M\)。这就给出 (2) 左侧。

### 2.2　上界与秩一分支

秩二时取第一节的 \(M=1,b=0\)（这里 \(M\) 为点数），只有空旋转词。令 \(N=\lceil 2L_\delta/\log L_\delta\rceil\)。精确插值后 \(Z_N\) 在 \(\partial J\) 上至多 \(e^{CN}\)，远幅至多 \(e^{CN}/N!\)。按[两实列的迹估计](round-forty-local.md)，两实迹分别解出的辅助远幅同阶。由 \(\log N!\ge N\log N-N\)，对充分小容差已足够。

秩一时**无需假设 \(p\) 消去入射**。有
\[
    Y_\infty=(p(ik\omega)-\alpha)A,\qquad
    Y_\infty^\#-c_*Y_\infty=c_*(\alpha-\bar\alpha)A .
\]
因 \(A\ne0\)，必有 \(|\Im\alpha|\le C\delta\)。令 \(W=(p(\partial)-\Re\alpha)s\)，则 \(W_\infty^\#=c_*W_\infty\) 且 \(\|W_\infty\|_2=O(\delta)\)。按整波公式，\(\bar W-c_* W=O(\delta)\)。在 \(x\) 上 \(Y=W-i(\Im\alpha)s\)，于是线外分量至多 \(C\delta\)。

取单位复数 \(e\) 使 \(\bar e=c_*e\)，令 \(h(z)=\Re(\bar e z)\)。第一节的高阶带证明适用于单行 \(h(\partial^\beta V(x))/|\beta|!\)。若失败，整波逼近和 Green 极限迫使 \(h(V(x+t))\) 的出射幅与反足入射幅之和为零，实际之和为
\(e^{ik\omega\cdot x}(\bar e B+e c_* B)/2=e^{ik\omega\cdot x}\bar e B\ne0\)（指非恒零）。因此单行有相同下界，可以精确命中沿线投影。垂直分量由整波公式至多 \(Ce^{CN}/N!\)。固定两个实微分多项式作用于 \(V\)，其在 \(x\) 的值能张成复平面，否则所有 Taylor 系数共实相位，解析延拓将使非零纯出射场恒为实相位，矛盾。用这两个固定列修正小余量，代价和远幅量级不变，证明完毕。

## 3　分隔面之间必有统一的解析增长差

[原命题 cb9079a1d9622732](../../experiments/danus/signed-runs/round40-radius/cb9079a1d9622732.md) · [审稿 e20d4899b49f4e77](../../experiments/danus/signed-runs/round40-radius/verification.json)

恢复单个内体 \(I\) 和其相位基 \(w\)，无需另一实体同测。固定 \(I\Subset J\) 或 \(I=J\)，\(K\Subset\mathbb R^3\setminus\bar J\)，以及 \(b\ge0\)。对任意复常系数多项式 \(p\) 和任意整数 \(n\ge2\)，
\[
 \|p(\partial)w\|_{C^b(K)}
 \le C e^{-cn}\|p(\partial)w\|_{L^2(\partial J)}
       + C e^{Cn\log(n+2)}\max_{S^2}|p(ik\omega)| .                 \tag{4}
\]
确切地，先取实 \(p\)，记末项的球面最大值为 \(a\)，则 \(|\alpha|\le a\)，\(M\le C(\|p(\partial)w\|_{L^2(\partial J)}+a)\)，且 \(\|Y_\infty\|_2\le Ca\)。把 (3) 的左边改为 \(\|Y\|_{C^b(K)}\)，右边把 \(\delta\) 换成 \(a\)，只须有限球链和内部估计。若括号中首项较小，得 \(C2^{-n\theta}M\)。否则 \(M\le 2^ne^{C(n+1)\log(n+2)}a\)，直接用 \(CM\) 控制。加回 \(\alpha U\) 得 (4)。复系数拆成实虚系数，利用 \(\omega\mapsto-\omega\) 两个符号都被 \(a\) 控制，且 \(w\) 为实基，拆分后的迹范数均受原范数控制。

给定 \(s_0>0\)，若 \(\max|p_N(ik\omega)|\le C_0^{N+1}\)，在 (4) 中取 \(n=\lfloor\varepsilon N\rfloor\)，使 \(C\varepsilon<s_0/2\)，得与序列无关的 \(q<1\) 满足
\[
 \limsup_N\left(\frac{\|p_N(\partial)w\|_{C^b(K)}}{(N!)^{s_0}}\right)^{1/N}
 \le q\limsup_N\left(\frac{\|p_N(\partial)w\|_{L^2(\partial J)}}{(N!)^{s_0}}\right)^{1/N}.
\]
取 \(p_N(X)=(v\cdot X)^N,\ |v|=1,\ s_0=1\)，即形式平移级数的收敛半径有统一的倍数间隙。在半径零或无限时按扩展不等式理解，不能声称有严格数值差。若 \(J=I\)，这些是一侧导数的形式级数，未预设内壁可穿过。方向随 \(N\) 变化或使用混合微分也符合 (4)。

**可排除的候选。** 在原双壁上令 \(K=\partial O\)。若有某列算子使两侧归一化增长率均为正有限且外侧不小于内侧，或可取一系列算子族使正有限的比值趋于一，则所选平面不可能是物理平面。夹层重数二时无需挑选平面。高重数时须检查全部可能平面。这里尚未证明每个实轴候选都违反 (4)。事实上证明只用到了已有物理总场的出射修正，对于可延拓的其他入射也可能有类似估计。
