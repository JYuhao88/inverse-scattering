# 第三轮独立检验 · 固定频率下只移动内壁

[第二轮最小缺口](round-two.md) · [单壁对照](round-two-control.md) · [原有双壁分解](../relative-factorization.md) · [原有对称扇区的频率变化](../atomic-relative-phase-rate.md)

**结论。** 对严格嵌套、完整夹层重数为二且微分稳定空间恰为一维的候选，固定原来的 \(k\)，只把内壁沿任意非负非零光滑速度微小外移。由两障碍物的散射算子可定义一个自伴算子。它恰有两支负谱。若存在真实单束匹配，两支大小都精确为 \(\epsilon/L^2\) 量级，首项由内壁法向迹决定，负谱空间趋近两个相反入射方向的截断点质量空间。若稳定指数为非实方向，两支还要多一个指数衰减因子。这里 \(L=\log(1/\epsilon)/(2\log\log(1/\epsilon))\)。

这是原频率上用**一族候选几何正问题**检验未变形双壁的理论条件。没有把多方向探测或形变数据加入原题的等远场假设。也没有证明所有双壁都必然落在非实分支。单靠两条谱曲线的符号无法排除匹配。

## 1. 几何和算子

取任意 \(k>0\)，非空有界连通光滑域 \(I,O\subset\mathbb R^3\) 的外域均连通，\(\overline I\subset O\)，\(Q=O\setminus\overline I\) 连通。设原点在 \(O\)。每张壁的 \(\nu\) 从实体指向流体，\(\Gamma=\partial O\)。夹层在 \(k^2\) 的**全部**实 Dirichlet 本征空间维数为二。取其实基的外壁法向导数施加出射单层势 \(S^+\)，在 \(O\) 内得到复张成空间 \(E\)，使用核 \(e^{ik|x-y|}/(4\pi|x-y|)\)。取 \(E_0=E,\ E_{n+1}=\{f\in E_n:\partial_j f\in E_n,\ j=1,2,3\}\)，假设稳定空间 \(\cap_n E_n\) 为一维。

由 `f487807b16567fc2`、`120ee383b81f6623` 和 `b1e1c767f285c6ff`，有 \(z\in\mathbb C^3\)，\(z\cdot z=1\)（复双线性），相应稳定线由 \(p=e^{ikz\cdot x}\) 生成，唯一复夹层模态 \(w\) 满足 \(S^+(\partial_{\nu_O}w)|_O=p\)。\(z\) 为实向量当且仅当存在原题的实方向匹配，此时方向为 \(d=z\)。两模态 \(w,\bar w\) 复线性无关。若某非零复倍数的 \(w\) 为实值，向 \(I\) 的整个外域拼接后，仍为实值。但其远端为同倍数的 \(p\) 加衰减场，沿相位振荡且模长不衰减的射线矛盾。记
\[
 \begin{split}
  \sigma&=\operatorname{arsinh}|\Im z|,\quad q=\partial_{\nu_I}w|_{\partial I},\\
  W(a)&=a_1w+a_2\bar w,\quad Z(a)=\partial_{\nu_O}W(a)|_\Gamma,\quad a\in\mathbb C^2,\\
  S^+ Z(a)|_O &= a_1p+a_2(\bar p+\mathcal H h)=:P_a .
 \end{split}                                                    \tag{1}
\]
其中 \(\mathcal H h=\int_{S^2}e^{ik\omega\cdot x}h(\omega)\,d\omega\)，\(d\omega\) 为总质量 \(4\pi\) 的面积测度。出射与入射核之差为正弦核，故 \(h\) 是光滑密度。第二个入射含平滑修正，**不能**将它当成第二束也匹配的真实反向平面波。

固定任意 \(V\in C^\infty(\partial I;\mathbb R)\)，\(V\ge0\) 且非恒零，令 \(I_\epsilon\) 的边界为 \(x+\epsilon V(x)\nu_I(x)\)，\(\epsilon>0\) 足够小。\(F_D\) 表示声软域 \(D\) 对 \(\mathcal H g\) 的远场算子，出射项规范为 \(e^{ikr}A(\omega)/r\)。取
\[
 S_O=\mathrm{Id}+\frac{ik}{2\pi}F_O,\quad
 B_\epsilon=S_O^*(F_{I_\epsilon}-F_O),\qquad
 C_\epsilon=\Re B_\epsilon+\alpha\Im B_\epsilon .
\]
这里实虚部为算子 Hermitian 部分。对充分大的固定 \(\alpha>0\)，紧自伴算子 \(C_\epsilon\) 在充分小正 \(\epsilon\) 下恰有两个负本征值，按绝对值递减记为 \(\mu_1,\mu_2>0\)，记这两方向的正交投影为 \(P^-_\epsilon\)。

**实方向分支。** 当 \(\sigma=0\)，
\[
 \boxed{\lim_{\epsilon\downarrow0}\frac{L^2}{\epsilon}\mu_{1,2}
   =\int_{\partial I}V|q|^2\,dS
       \ \pm\ \left|\int_{\partial I}Vq^2\,dS\right|>0.}          \tag{2}
\]
给 \(S^2\) 上实正交归一球谐，记 \(\Pi_n\) 为截断至 \(n\) 阶的投影，允许作用在点质量上。令 \(P_L\) 为投影到
\(\operatorname{span}\{\Pi_{\lfloor L\rfloor}\delta_d,\Pi_{\lfloor L\rfloor}\delta_{-d}\}\) 的正交投影，则
\[
                         \|P^-_\epsilon-P_L\|_{\rm op}\to0.       \tag{3}
\]
**非实方向分支。** 当 \(\sigma>0\)，
\[
 \boxed{\lim_{\epsilon\downarrow0}
       \frac{\log(\epsilon/\mu_j)}{L}=2\sigma,\qquad j=1,2 .}    \tag{4}
\]
以往[频率变化的原子律](../atomic-relative-phase-rate.md)处理镜像轴对称的单个宇称扇区，其两个通道分别含原子和纯光滑成分。这里没有几何对称性，两个通道的主项都含点质量或复方向评价，参数是内壁形变，且从负谱子空间恢复相反方向。

## 2. 真实双壁压缩

在 \(\Gamma\) 取 \(X=H^{-1/2}(\Gamma)\)、\(X'=H^{1/2}(\Gamma)\)，对偶对第一项线性，必要时用 Riesz 映射将 \(X'\) 与 \(X\) 识别。记 \(Tg\) 为 \(O\) 对 \(\mathcal H g\) 的实际总场外法向导数，\(G:X'\to L^2(S^2)\) 将外 Dirichlet 数据送至出射远场。对 \(x\in X\)，解
\[
 (-\Delta-k^2)v_\epsilon=x\,\delta_\Gamma\quad
 \text{于 } \mathbb R^3\setminus\overline{I_\epsilon},\qquad
 v_\epsilon|_{\partial I_\epsilon}=0,\qquad v_\epsilon\text{ 出射},
 \qquad A_\epsilon x=v_\epsilon|_\Gamma .
\]
它是 \(S^+x\) 加上消去内壁数据的出射修正。外壁处连续，内减外的法向导数跳为 \(x\)。令 \(H_\epsilon=\Re A_\epsilon+\alpha\Im A_\epsilon\)。

下面所需的有界性和紧性可直接验证。

- 外 Dirichlet 问题在固定包围球上用精确出射 DtN 截断。第 \(\ell\) 阶 DtN 本征值为 \(k h_\ell^{(1)\prime}(kR)/h_\ell^{(1)}(kR)=-(\ell+1)/R+O(1/\ell)\)，由固定正参数大阶展开和导数递推得到。因此相对 Laplace DtN 是紧修正。变分式的 Laplace 部分在内壁零迹空间上强制，其余为紧项，外域唯一性给可逆。近恒等光滑变形拉回固定域，包围球邻域不动，得到算子范数小扰动。由迹提升，外解从 \(H^{1/2}\) 数据到固定有界外区域 \(H^1\) 范数的估计一致，法向迹由 Green 公式受控。对外源位于 \(\Gamma\) 的 \(v_0\) 及内壁数据为 \(-V\partial_{\nu_I}v_0\) 的 \(v^\prime\)，壁间正距离与光滑边界正则性保证内壁附近的任意固定阶导数控制。一般 \(H^{1/2}\) 数据仅使用前述 \(H^1\) 控制。光滑入射核给 \(T\) 紧。
- Laplace 单层迹的二次型为全空间 Newton 势的梯度能量。用有界紧支迹提升测试源方程，该梯度范数控制源的 \(X\) 范数，故迹算子正强制。Helmholtz 核减去 Laplace 核在 \(\Gamma\times\Gamma\) 上 Lipschitz，属于乘积空间 \(H^1\)，从而在两变量各半阶的 Hilbert 张量积中。用有限秩核逼近即从 \(X\) 到 \(X'\) 紧。来自内壁的修正核光滑。因此 \(\Re A_0\) 是正强制项加紧项。
- 两侧 Green 公式给 \(\Im\langle A_0 x,x\rangle=k\|G A_0 x\|^2\)。由 Rellich，\(G\) 单射。零外壁值令外侧场为零，夹层内恰为 Dirichlet 模态，反向把模态向外补零即可，故
\[
 Z:=\ker A_0=\ker\Im A_0=Z(\mathbb C^2).
\]
两 Hermitian 部分均消去 \(Z\)。对充分大 \(\alpha\)，\(H_0\) 在 \(Z^\perp\) 上正强制。否则可令 \(\alpha\to\infty\)，取 \(Z^\perp\) 中单位向量使二次型小于主项强制常数的一半。虚部能量趋零，弱极限在 \(Z\cap Z^\perp\) 中，故紧修正项趋零，矛盾。

在壳内取 \(I_\epsilon\) 的总场，在 \(O\) 外取它与 \(O\) 总场之差。接合后源的外壁密度是 \(Tg\)，故 \(F_{I_\epsilon}-F_O=G A_\epsilon T\)。另一方面，外域 Green 公式给 \((Gf,S_Og)=\langle f,Tg\rangle/(4\pi)\)。常数来自光滑 Herglotz 波的出射角系数 \(2\pi g/(ik)\)，总场为 \(2\pi S_Og/(ik)\)，在 Green 公式与其共轭配对贡献 \(-4\pi\)。由密度得
\[
 (C_\epsilon g,g)=\frac{1}{4\pi}\langle H_\epsilon Tg,Tg\rangle.     \tag{5}
\]

关键的内壁条件来自形状导数。令 \(v'\) 在 \(I\) 外满足齐次出射方程，内壁数据为 \(-V\partial_{\nu_I}v_0\)。有
\(A_\epsilon=A_0+\epsilon A'+O(\epsilon^2)\)，\(A'x=v'|_\Gamma\)。
事实上 \(I_\epsilon\supset I\)，把 \(v_0+\epsilon v'\) 直接限制到新外域即可。内壁的 Taylor 余项在 \(H^{1/2}\) 中为 \(O(\epsilon^2)\|x\|_X\)，再用一致外解估计。取 \(x=Z(a)\)，则 \(v_0=W(a)\) 于 \(Q\)。与 \(\overline{W(b)}\) 在 \(Q\) 上作 Green 配对，内壁处壳法向与 \(\nu_I\) 相反，得到
\[
 \langle A'Z(a),Z(b)\rangle
   =-\int_{\partial I}V\partial_{\nu_I}W(a)\,
                         \overline{\partial_{\nu_I}W(b)}\,dS.
\]
这是 Hermitian 压缩，虚部不贡献。记其相反数对应的矩阵为 \(M(V)\)，
\[
 a^*M(V)a=\int_{\partial I}V|a_1q+a_2\bar q|^2\,dS .
\]
若非零组合在 \(V>0\) 的开片上为零，则完整 Cauchy 数据在该片为零，唯一延拓与模态独立性矛盾。故 \(M(V)\succ0\)，两特征值正是 (2) 右端。

把 \(Tg=Z(a)+e,\ e\perp Z\) 正交分解。强制性和吸收 \(O(\epsilon)|a|\|e\|\) 的交叉项给
\[
 \langle H_\epsilon Tg,Tg\rangle
   \ge c\|e\|^2-\epsilon a^*M(V)a-C\epsilon^2|a|^2.               \tag{6}
\]
若 \(\|Tg-Z(a)\|=o(\sqrt\epsilon)|a|\)，直接展开得左端为
\(-\epsilon a^*M(V)a+o(\epsilon)|a|^2\)，无需预先正交化。由 (6)，任何严格负空间经上述投影到 \(Z\) 都单射，维数至多二。


## 3. 反向逼近也有阶乘尺度

将实球谐 \(Y_{\ell m}\) 按齐次调和多项式延拓到复单位二次曲面。取密度 \(D_n a\) 的第 \(\ell,m\) 个系数为
\[
 a_1Y_{\ell m}(z)+a_2\big(Y_{\ell m}(-\bar z)+h_{\ell m}\big)
 \quad (\ell\le n),
\]
更高阶取零。以下估计对 \(a\) 一致。
\[
 \begin{array}{ll}
 \|D_n a\|=(n/\sqrt{4\pi}+O(1))|a|, & \sigma=0,\\
 \|D_n a\|=\exp(\sigma n+O(\log(n+2)))|a|, &\sigma>0 .
 \end{array}                                                     \tag{7}
\]
球谐加法公式在复二次曲面仍成立，可沿
\(z=\cosh\sigma\,e_1+i\sinh\sigma\,e_2\) 的复角从实旋转延拓。两点评价列在第 \(\ell\) 阶的平方范数均为
\((2\ell+1)P_\ell(\cosh(2\sigma))/(4\pi)\)，混合积却为
\((-1)^\ell(2\ell+1)/(4\pi)\)，因为 \(z\cdot(-z)=-1\)。混合项累积为 \(O(n+1)\)。当 \(\sigma>0\)，用
\[
 P_\ell(\cosh(2\sigma))
   =\frac1\pi\int_0^\pi(\cosh(2\sigma)+\sinh(2\sigma)\cos t)^\ell\,dt
\]
得上界 \(e^{2\sigma\ell}\)，在 \(0\le t\le1/\sqrt{\ell+1}\) 得下界 \(c e^{2\sigma\ell}/\sqrt{\ell+1}\)。上式由 Legendre 生成函数对几何级数求和即得。光滑 \(h\) 的截断列范数有界，故 (7) 成立。

真正控制两支的是双向估计
\[
 \begin{aligned}
 \|T D_n a-Z(a)\|_X &\le \exp(-n\log n+O(n))|a|,\\
 \|\Pi_n g-D_n a\|_2 &\le \exp(n\log n+O(n))\|T g-Z(a)\|_X .
 \end{aligned}                                                    \tag{8}
\]
第一式中，球面核 \(e^{ik\omega\cdot x}\) 的第 \(\ell\) 阶投影在有界 \(x\) 集上一致受 \(C^{\ell+1}/\ell!\) 控制，因为 \(\ell-1\) 阶 Taylor 多项式不贡献这一阶。固定阶空间导数只增加可被增大 \(C\) 吸收的多项式损失。结合 (7) 的至多指数增长，得到球谐展开的阶乘尾界，沿复角也在紧集上一致收敛，故完整级数给 (1) 中 \(P_a\)。对入射 \(P_a\)，外壁总场 \(P_a-S^+Z(a)\) 的外法向导数恰为 \(Z(a)\)，由外解连续性得到第一式。

第二式用反向信息。把外障碍总场向内部补零，得 \(\mathcal H g=S^+Tg\) 于 \(O\)。故在任一内部小球面 \(|x|=\rho,\ 0<k\rho<1\) 上，
\(\|\mathcal H g-P_a\|_2\le C\|T g-Z(a)\|_X\)。
球谐展开中第 \(\ell\) 阶乘子为 \(4\pi i^\ell j_\ell(k\rho)\)。由交错级数，\(|j_\ell(k\rho)|\ge c(k\rho)^\ell/(2\ell+1)!!\)，故倒数截断至 \(n\) 的增长至多为 \(\exp(n\log n+O(n))\)。这就得到反向式。只放入试验列证明第一式不足以推出谱的精确阶。

## 4. 两支极限和子空间

固定 \(0<\delta<1\)，记 \(n_\pm=\lfloor(1\pm\delta)L\rfloor\)。有
\(n_\pm\log n_\pm=(1\pm\delta+o(1))\log(1/\epsilon)/2\)。
取 \(g=D_{n_+}a\) 得到二维试验空间，(8) 给
\(\|Tg-Z(a)\|=o(\sqrt\epsilon)|a|\)。
于是 (5) 的二次型在该空间上严格负。这与 (6) 一起证明负本征值恰好两个。

对真实负谱空间中的任何 \(g\)，用 (6) 的分解，由负性得 \(\|e\|\le C\sqrt\epsilon|a|\)，且 \(g\mapsto a\) 是双射。由 (8) 反向式
\[
        \|\Pi_{n_-}g-D_{n_-}a\|=o(1)|a| .                        \tag{9}
\]
在 \(\sigma=0\) 时，从试验空间取 \(-C_\epsilon\) 的两个变分值，由 (5)、(7) 得 \(\mu_j L^2/\epsilon\) 的下极限至少是 \(M(V)\) 第 \(j\) 个递减特征值除以 \((1+\delta)^2\)。反向由 (9) 得
\(\|g\|\ge(n_-/\sqrt{4\pi}-O(1))|a|\)，配合 (6)，在真实负谱空间上，按 \(L^2/\epsilon\) 缩放的 Rayleigh 商至多为
\((a^*M(V)a/|a|^2+o(1))/(1-\delta)^2\)。由双射及极大极小原理给两个相应上界。令 \(\delta\downarrow0\) 即 (2)。当 \(\sigma>0\)，同样比较给
\[
 c\epsilon\,e^{-2\sigma n_+-O(\log(n_++2))}
     \le \mu_2\le\mu_1
     \le C\epsilon\,e^{-2\sigma n_-+O(\log(n_-+2))},
\]
得 (4)。

在 \(\sigma=0\) 时将 \(\delta\) 换为 \(1/\sqrt{\log\log(1/\epsilon)}\)。此时
\(n_+\log n_+\ge(1/2+\delta/4)\log(1/\epsilon)\)
最终成立，因为 \(\log L\) 的相对损失为 \(O(\log\log\log(1/\epsilon)/\log\log(1/\epsilon))\)，故 (8) 第一式仍给所需的小量。设 \(R_\epsilon\) 为试验空间投影。按已证的两个极限，压缩的两个特征值分别与 \(\mu_j\) 相差 \(o(\epsilon/L^2)\)。而
\[
 \mu_1+\mu_2-\operatorname{tr}(R_\epsilon(-C_\epsilon)R_\epsilon)
  \ge\mu_2\operatorname{tr}\big(P^-_\epsilon(\mathrm{Id}-R_\epsilon)\big).
\]
这是因为 \(-C_\epsilon\) 在负谱空间的正交补非正。由 (2) 的严格正性，右侧去掉 \(\mu_2\) 的迹趋零。两个投影同秩，故投影差范数趋零。将试验列截断阶换回 \(\lfloor L\rfloor\) 仅损失 \(o(L)\) 的范数，去掉光滑修正损失 \(O(1)\)。由 (7) 最小奇异值与 \(L\) 同阶，子空间投影只变动 \(o(1)\)，得到 (3)。

## 5. 补充推论与反驳

本节超出独立审稿范围。

### 局域相位矩阵可由加权谱恢复

设 \(\sigma=0\)，定义
\[
 U_L a=\frac{\sqrt{4\pi}}{L}\,\Pi_{\lfloor L\rfloor}
            (a_1\delta_d+a_2\delta_{-d}),\qquad
 D_\epsilon=\frac{L^2}{\epsilon}(-C_\epsilon)_+ .
\]
正部按自伴谱演算取。实际上有
\[
 \boxed{\|D_\epsilon-U_L M(V) U_L^*\|_{\rm op}\to0.}             \tag{10}
\]
为验证，将上节的试验列做等距归一化，取
\(J_\epsilon=D_{n_+}(D_{n_+}^* D_{n_+})^{-1/2}\)。
由 (7) 和截断差估计，\(\|J_\epsilon-U_L\|\to0\)。由试验列二次型展开，
\[
 J_\epsilon^*\frac{L^2}{\epsilon}(-C_\epsilon)J_\epsilon\to M(V).
\]
若将中间算子换为正部 \(D_\epsilon\)，压缩增加一个半正定矩阵。其迹增量不超过 \(\operatorname{tr}D_\epsilon\) 减去原压缩迹，而该差由 (2) 趋零。因此 \(J_\epsilon^* D_\epsilon J_\epsilon\to M(V)\)。又 \(\|D_\epsilon\|\) 有界，支撑投影与 \(J_\epsilon J_\epsilon^*\) 的差趋零，故得 (10)。这里没有用无界的 \(L^2 C_\epsilon/\epsilon\) 去乘一个只知 \(o(1)\) 的投影误差。

以矩阵元 \(e_2^*M(V)e_1=\int_{\partial I} V q^2\) 为例，(10) 保留这个复数的相位，(2) 只保留它的模。允许选择局部非负 \(V\) 时，极限矩阵确定整张内壁的 \(|q|^2,q^2\)。沿 \(q\ne0\) 的内壁闭曲线，\(q^2/|q|^2\) 的绕数是 \(q\) 绕数的两倍。这给出独立核算相位的一种方式。它没有证明内壁上一定有这样的非零绕数，也未把壁上绕数等同于夹层内涡旋。两个相反方向的列按给定 \(d\) 排列，交换它们会共轭该矩阵元。

### 为什么单壁对照不能推出这些性质

固定任意外壁 \(O\)、\(k\) 和真实入射方向。第二轮的[单壁构造](round-two-control.md)总会复制二维层势、稳定线和单壁高阶通量。现在在 \(O\) 里固定一点，放一个闭包紧含于 \(O\) 的小球作为内障碍。可选球半径使 \(k^2\) 不在夹层 Dirichlet 谱。事实上沿半径严格增大，去球域严格减小且仍连通，每个固定序号的 Dirichlet 本征值严格增加。若某序号取值相等，把小域前若干本征函数补零到大域，在其张成空间取非零向量正交于大域所有严格低于该值的模态。Rayleigh 商夹逼令它成为大域的真本征函数，却在被切去的开层为零，与唯一延拓矛盾。逐序号只有至多一个禁用半径。小球周围留有完整球环，路径穿球时可在球环中绕开，故连通性没有丢失。

对这样的内球 \(Z=0\)，第 2 节给 \(H_0\) 在全空间正强制，小正 \(\epsilon\) 后仍正，\(C_\epsilon\) 无负谱。原外壁的单壁数据完全不变。这只说明单壁推论缺少第二壁提供的压缩，不冒充满足二重假设的对照。反过来，在本文完整前提下，**恰有两条负分支**主要反映重数和内壁导数的严格性，仍需检查大小、方向及实际单波的可实现性。

## 6. 验证和未解部分

第 1–4 节的双壁形变定理已由 Danus 独立 AI 审稿接受，见[事实 `0a775bfea9e633c8`](../../experiments/danus/signed-runs/round3-challenge/0a775bfea9e633c8.md) 与[验证 `d96b943c7aeac43d`](../../experiments/danus/signed-runs/round3-challenge/receipt.json)。前驱 `f487807b16567fc2`、`120ee383b81f6623`、`b1e1c767f285c6ff`。第 5 节为独立书面推论，未另送审。全篇没有 Lean 内核验证或数值证明。

原问题仍需证明每个符合几何、完整重数和稳定线条件的候选都排斥 (2)–(3)，或严格构造一个真实方向候选。特别地，形变只用于检验未变形候选，不能假设形变后仍有相同远场。现有结果给出了含内壁信息的可反驳条件，尚无普遍的反向估计或严格反例。
