# 第六十七轮　大量独立容量扰动下的单束唯一性

[本轮报告](round-sixty-seven.md) · [确定性格点定理及证明](round-sixty-seven-positive.md) · [原生事实 fb36223f73d79684](../../experiments/danus/signed-runs/round67-random-exp/fb36223f73d79684.md) · [独立审稿](../../experiments/danus/signed-runs/round67-random-exp/verification.json)

## 一　定理

以 \(k>0\) 乘空间坐标，以下波数为一。取 \(L\ge20,\ J=\{j\in\mathbb Z^3:|j|\le L\},\ 0<a\le\delta/L\)。在各点独立抽取 \(0\le b_j\le a\)。设均值 \(\beta_j=\mathbb E b_j\) 在 \(J\) 外补零后满足
\[
 \beta_j=\int_{\mathbb T^3} e^{ij\cdot\theta}\,d\mu(\theta),\qquad
 L\|\mu\|_{\rm TV}\le\delta .
\]
环面周期为 \(2\pi\)。存在绝对常数 \(\delta_0,c,C>0\)，当 \(\delta\le\delta_0\) 时，除去概率至多 \(Ce^{-cL}\) 的容量样本，以下结论同时成立。

* 每个 \(K_j\subset B_a(j)\) 可为空集或任一有界连通光滑域的闭包，外域连通，Newton 容量等于 \(b_j\)，按球半径归一。至少一个非空。用任意有限条线段将它们连接成紧集 \(K\)。
* 对每个这样的构型，存在 \(\epsilon_0>0\)。凡 \(K\subset I\subset\{\operatorname{dist}(x,K)<\epsilon_0\}\) 的非空有界连通光滑三维域，若外域连通，取任意实单位方向 \(d\)，用单束 \(e^{id\cdot x}\) 即可在原题允许的所有比较体中唯一确定 \(I\)。这里要求同一方向、零总场 Dirichlet 迹、Sommerfeld 出射和全方向复散射远幅相同。厚度可依赖实际几何，对入射方向一致。

例如取固定非负光滑函数 \(\gamma\)，支于开单位球且在原点附近严格正。令 \(\beta_j=c_1\gamma(j/L)/L\)，\(c_1\) 充分小，由 Fourier 反演有上述均值界。每点以等概率独立取 \(0,2\beta_j\)，选 \(2\max\beta_j<a\)。此时 \(\|b-\beta\|_2\asymp c_1\sqrt L\) 对每次实现成立，故以该均值为主项时，上篇允许的确定性误差预算不够。允许有 \(\asymp L^3\) 个位置的容量随机波动。在宏观区域保留正比例小球的样本，总容量仍为 \(L\) 量级。这个例子可用极细连接和解析逼近实现。

概率界约束容量抽样。比较体没有格点先验，方向也不作随机化。严格排除的是实际散射问题中的不同同测体，未声称所有容量样本都排除，亦未给出统一加厚半径。

## 二　为什么只需要控制均值的 Fourier 范数

沿用[确定性稿第 2、3 节](round-sixty-seven-positive.md)的符号。这里用 \(s\) 表示点系统解，区分真实的中心激励。置 \(G(x)=e^{i|x|}/|x|,\ A_{ij}=G(i-j)\ (i\ne j),\ A_{ii}=0,\ B=\operatorname{diag}b,\ D=\operatorname{diag}\beta\)。对格点距离至少 \(1/8\) 的 \(x\) 定义
\[
 p_j=e^{id\cdot j},\quad s=(I+AB)^{-1}p,\quad
 s^0=(I+AD)^{-1}p,\quad g_x=(G(x-j))_{j\in J},\quad u_x=g_x B s .
\]
有 \(\|A\|_{2\to2}\le CL\)，每一行、列及 \(g_x\) 的二范数至多 \(C\sqrt L\)。各逆矩阵包括交换因子所得的逆范数都至多二。把均值阵在整格的 Fourier 系数空间中求解再限制到 \(J\)，得 \(\|s^0\|_\infty\le2,\ |g_x D s^0|\le C\delta\)。

上篇至式 (5) 的推导只需 \(aL\) 小，未用 \(b\) 的 Fourier 范数。真实中心激励与 \(s\) 的二范数差至多 \(Ca^2L^{5/2}\)，故对未连接小簇的实际总场
\[
       |U(x)-e^{id\cdot x}+u_x|\le C(a^2L^2+a^3L^3).
\]
下文只需同时证明 \(|u_x|\le1/4\)。

## 三　自作用项与单点重抽样

固定 \(x,d\)，令 \(M=\max_j|s_j|\)。只重抽位置 \(j\)，新量加撇。记
\[
 T=(I+AB)^{-1}A=A(I+BA)^{-1}
   = A-AB(I+AB)^{-1}A .
\]
\(T\) 每行二范数至多 \(C\sqrt L\)，对角元则因 \(A_{jj}=0\) 仅有 \(CaL\le C\delta\)。减去两次方程得到
\[
 s'-s=-(b_j'-b_j)T_{:j}s'_j,\qquad
 u'_x-u_x=(b'_j-b_j)[g_x(I+BA)^{-1}]_j s'_j .
\]
由对角界 \(|s'_j|\le2|s_j|\)。对固定的一个 \(W=\Re s_i,\Im s_i,\Re u_x,\Im u_x\)，在当前样本点有
\[
 \sum_j\sup_{b'_j}|W-W'|^2\le C\delta^2 M^2/L .                 \tag{1}
\]
另令 \(e_j=\mathbb E[(b_j-\beta_j)s_j]\)。独立性允许用 \(s_j-s'_j\) 替换 \(s_j\)，故 \(|e_j|\le C\delta a^2\mathbb E M\)。代回期望方程
\[
 \mathbb E s-s^0=-(I+AD)^{-1}Ae,\qquad
 \mathbb E u_x-g_xDs^0=g_x(I+DA)^{-1}e .
\]
行范数和点数给出两者逐点上界 \(C\delta^3\mathbb E M\)。此处若用整行二范数估计自作用项，会失去尺度。

## 四　高阶矩与全域一致性

记 \(Z=W-\mathbb EW,\ h_q=\|Z\|_{L^q},\ b(q)=\delta L^{-1/2}\|M\|_{L^q}\)。证明对所有整数 \(q\ge2\)
\[
                         h_q\le K_0\sqrt q\, b(q) .                  \tag{2}
\]
\(q=2\) 来自方差张量化和 (1)。对 \(q\ge3\)，令 \(\phi(t)=t^{q/(q-1)},\ X=|Z|^{q-1}\)。泛函 \(\mathcal E(X)=\mathbb E\phi(X)-\phi(\mathbb E X)\) 为凸。确实，二次变分非负由加权 Cauchy 不等式和 \(1/\phi''\) 的凹性给出，零点可先加正数再取极限。逐一分离坐标，对其余变量的泛函用凸性，归纳得到
\(\mathcal E(X)\le\sum_j\mathbb E\mathcal E_j(X)\)，其中下标表示仅对该坐标取期望。固定 \(L\) 时逆矩阵界使所有随机变量有界，可先以有限直积简单函数逼近。取 \(\phi(t)=t^2\) 即为方差情形。

用 \(X'\) 处的切线给 \(\phi(\mathbb E_j X)\) 下界，取平均并利用交换性，得到
\[
 \mathcal E_j(X)
 \le \mathbb E_{j,j'}[(\phi'(X)-\phi'(X'))_+(X-X')_+]
 \le q\,\mathbb E_{j,j'}[|Z|^{q-2}|W-W'|^2].
\]
第一步的右侧等于相应条件协方差。取正部使第二步可只用当前样本的界。(1) 和 Hölder 不等式给
\[
          h_q^q-h_{q-1}^q\le Cq\, b(q)^2 h_q^{q-2}.
\]
若 (2) 首次在 \(q\) 失败，除以 \(h_q^q\) 得 \(1\le(1-1/q)^{q/2}+C/K_0^2\)，取绝对大常数 \(K_0\) 即矛盾。

取 \(q=\lfloor L\rfloor\)，以 \(\ell^q\) 范数支配各中心偏差的最大值，\(|J|^{1/q}\le C\)，故
\[
       \|M\|_q\le 2+C(\delta^3+\delta)\|M\|_q .
\]
吸收后，\(|\mathbb E u_x|\) 和实虚两项中心偏差的 \(L^q\) 范数均至多 \(C\delta\)。对 \(|x|\ge L^3\) 直接用 \(\|s\|_2\le CL^{3/2}\) 得 \(|u_x|\le Ca L^3/|x|\)。其余 \(x\) 和所有 \(d\) 取网距 \(L^{-4}\) 的联合网，点数至多 \(CL^{33}\)。短线段上离格点至少 \(1/16\)，核导数行二范数至多 \(C\sqrt L\)，故 \(x\) 和 \(d\) 的 Lipschitz 代价分别至多 \(C\delta L,C\delta L^2\)。缩小绝对常数 \(\delta_0\) 后，对每个中心偏差取固定阈值，Markov 不等式和并集界给出一致失败概率至多 \(CL^{33}2^{-\lfloor L\rfloor}\le C'e^{-cL}\)。

此事件只依赖 \(b\)。在其上，实际非连接阵列在分离小球外的场模一致大于 \(1/2\)。[上篇第 4 节](round-sixty-seven-positive.md)的容量零线段、归一模态紧性、最后接触论证以及第一特征值界依次给出连接后对任意比较体的唯一性。它们不要求实际容量列有小 Fourier 范数。

**审核边界。** [原稿退回](../../experiments/danus/signed-runs/round67-random/verification.json)指出陈述通过引用引入几何和物理前提，不符合自足要求。定稿写全这些前提，将固定高阶方差法改为上述可变阶矩法，把超多项式上界加强到指数上界。此项为纸笔推导与独立 AI 审查，未做 Lean 验证。
