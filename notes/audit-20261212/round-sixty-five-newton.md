# 第六十五轮　用局部牛顿势与远处球平均控制无界散射体列

[上轮径向尾条件](round-sixty-four-compact.md) · [流体侧条件](round-sixty-five-cauchy.md) · [本轮汇总](round-sixty-five.md)

**范围。** 每一个实体都是非空有界连通光滑三维域，外域连通。允许一列参考体的直径、容量、体积一起趋于无穷，也允许极细通道和褶皱。仍须控制局部牛顿势、远处的定尺度球平均、缺失核心的谱和极限体的非零集。比较体无需先验几何上界。全程只用当前这一个 \(k,d\) 下的入射 \(e^{ikd\cdot x}\)，总场零 Dirichlet 迹，散射修正 Sommerfeld 出射，观测全方向复散射远幅。

## 一　固定读数的充分条件

[标量判据 c4992b47099d2c5f](../../experiments/danus/signed-runs/round65-scalar/c4992b47099d2c5f.md) · [复核](../../experiments/danus/signed-runs/round65-scalar/verification.json)

\(P_D\) 为 \(\bar D\) 的牛顿平衡势，在实体上为一、外域调和、无穷远趋零。记 \(\sigma_D=-\Delta P_D/(4\pi)\)，\(C_D=\sigma_D(\mathbb R^3)\)，半径一的球容量为一。\(M_r\) 是半径 \(r\) 的归一化球面平均。固定 \(\bar S\subset B_{R_0}\)，\(R>R_0\)，定义
\[
 \mathcal J(D)=C_S+R M_R P_D(0)-2\int P_D\,d\sigma_S .
\]
这是在两张固定曲面上读取静态势的量，与[压力相位矩](round-sixty-five-positive.md)的 \(J\) 无关。它没有直接用散射远幅计算。

固定 \(K>0,\ 0<L<\pi/K,\ c=KL/\sin(KL)\)，取 \(0<\eta<1/(c^2+c+1),\ T>R,\ \gamma>0\)。假设 \(S\) 对每个 \(0<k\le K\) 和每个实单位方向 \(d\) 的真实总场外域非零集连通。球、严格三轴椭球可以用[前轮基准体](round-sixty-four-compact.md)的证明，也可使用原生事实 8aa7ee5edd537d51 给出的有界频带一般位置参考体。

存在 \(\varepsilon>0\)，使任取上述单个 \(k,d\)，若参考体 \(D\) 满足
\[
\begin{split}
 &\mathcal J(D)<\varepsilon,\qquad
       \sup_{|x|>T}M_L P_D(x)\le\eta,\\
 &\operatorname{dist}(k^2,\operatorname{spec}(-\Delta_H))\ge\gamma,
 \qquad \lambda_3(H)\ge k^2+\gamma,\qquad H=S\setminus\bar D ,             \tag{1}
\end{split}
\]
则 \(D\) 的真实总场外域非零集连通，任一同测体 \(O\) 必满足 \(O\subseteq D\)。\(H\) 取 \(H^1_0\) 的 Dirichlet 谱，按重数计，空集的两项均视为无穷。若另有 \(\lambda_3(S)\ge k^2+\gamma\) 或 \(\partial D\) 有一处非实解析点，则 \(O=D\)。特别地 \(K^2<\lambda_1(S)\) 时取 \(\gamma\le\lambda_1(S)-K^2\)，只须两项势条件。容差非显式，频带上的一致性不要求测量多个频率。

**为何两次读取有效。** 记 \(\zeta=\min(1,R/|x|)\)，\(P=P_S,\ w=P_D-P\)。牛顿球壳公式和对称性给
\[
 \mathcal J=\int(1-P_D)d\sigma_S+\int(\zeta-P)d\sigma_D\ge0 .
\]
因为 \(P\) 不超过 \(B_{R_0}\) 的势。对两势的 Poisson 方程分部积分，\(-\Delta\zeta\) 等于 \(4\pi R\) 倍的均匀球面概率测度，得到精确公式
\[
 \frac1{4\pi}\int \zeta|\nabla w|^2+\frac R2 M_R(w^2)(0)
     =\mathcal J+\int(1-\zeta)P\,d\sigma_D
     \le\frac{\mathcal J}{1-R_0/R}.                                    \tag{2}
\]
远处实有修正项。在 \(B_R\) 外 \(P\le (R_0/R)\zeta\)，于是该项由第二个非负差控制。连续势可局部一致且按 \(H^1\) 逼近，先对每一固定实体截断无穷远再取极限即可。固定球面的迹钉住常数，(2) 和 Poincaré 给 \(\mathcal J(D_n)\to0\) 推出 \(P_n=P_{D_n}\to P\) 于 \(H^1_{\rm loc}\)。

反过来仅有局部 \(L^1\) 收敛时，\(\sigma_n\) 在紧支撑连续测试上弱收敛，因为为正测度且分布收敛。对任意光滑紧支撑 \(\chi\) 有
\[
 \int\chi|\nabla P_n|^2=4\pi\int\chi\,d\sigma_n+\tfrac12\int P_n^2\Delta\chi.
\]
由 \(0\le P_n\le1\) 得局部梯度弱收敛，再以等式给强收敛。两固定面的迹收敛即给 \(\mathcal J(D_n)\to0\)。特别地，局部势收敛允许实体内部留下有体积的空腔。

## 二　散射源不会在远端无限放大

[主引理 0b9a2eedbda50785](../../experiments/danus/signed-runs/round65-newton/0b9a2eedbda50785.md) · [复核](../../experiments/danus/signed-runs/round65-newton/verification.json)

取反例序列 \(k_n\to k\in[0,K],\ d_n\to d\)，每个 \(k_n>0\)。本节只需 \(P_n\to P\) 于局部 \(L^1\)，\(H_n=S\setminus\bar D_n\) 上的谱距离有正下界，以及
\[
 \theta=\lim_{R'\to\infty}\limsup_n\sup_{|x|>R'}M_L P_n(x)<1/(1+c).
\]
将总场向实体内零延拓，记为 \(U_n\)。令 \(d\mu_n=|\partial_\nu U_n|dS/(4\pi)\) 在壁上，\(F_n=|\cdot|^{-1}*\mu_n\)。则 \(|U_n|\le1+F_n\)。Kato 不等式给
\((\Delta+k_n^2)|U_n|\ge4\pi\mu_n\)，边界项来自从零迹向流体侧的一阶展开。球平均乘半径后解一维正弦方程，得
\[
 |U_n(x)|+\int_{t<L}
  \frac{\sin(k_n(L-t))}{t\sin(k_nL)}\,d\mu_n(y)
 \le\frac{k_nL}{\sin(k_nL)} M_L |U_n|(x),\quad t=|x-y|.
\]
正弦凹性给积分核下界 \(1/t-1/L\)。由牛顿公式，
\[
              F_n+|U_n|\le c+(1+c) M_L F_n .                           \tag{3}
\]
以 \(P_n\) 作超调和比较，\(F_n\le\|F_n\|_\infty P_n\)。限制在任意闭壁片上的正源所生势也不超过 \(P_n\) 乘该片上 \(F_n\) 的最大值，因在支撑上成立、离开支撑可用比较原理。

**统一有界和极限场一起证明。** 若最大值发散，沿子列取 \(b_n=\|F_n\|_\infty\)；若有界取 \(b_n=1\)。写 \(V_n=U_n/b_n\)，\(\alpha=\lim 1/b_n\)，则 \(F_n/b_n\le C P_n\)，总场缩放后有界。Caccioppoli 后抽取弱 \(H^1_{\rm loc}\)、强 \(L^2_{\rm loc}\) 极限 \(V\)。归一正测度在固定球上质量有界，且
\[
 \limsup_n\int_{|y|>r}\frac{d\mu_n(y)}{b_n |y|}
 \le C\limsup_n M_rP_n(0)
 \le C\fint_{B_r} P=O(1/r).
\]
最后一步用超调和球均值单调。远处源对固定紧集的贡献可消去，不需要整个 \(\mu_n\) 质量有界。

1. 对光滑紧支撑 \(\psi\)，零迹给 \(\int\nabla P_n\cdot\nabla(\psi V_n)=0\)。极限为 \(4\pi\int\psi V\,d\sigma_S=0\)，Hopf 引理给 \(V|_{\partial S}=0\)。在 \(X_S\) 任一紧集上 \(P\le1-\delta\)，截断后的 \(2(P_n-P)_+/\delta\) 给该集与 \(\bar D_n\) 交的容量趋零。用小容量截断移除这些交集后测试，故 \(V\) 在 \(X_S\) 满足自由方程。
2. 有符号复源 \((\Delta+k_n^2)V_n/(4\pi)\) 在紧集上弱收敛至支撑在 \(\bar S\) 的测度。散射修正是这些源与 \(-e^{ik_n r}/r\) 的卷积。对紧支撑光滑测试先卷积，核局部可积给固定源球上一致收敛，远端由上式控制。极限修正在正频出射，在零频衰减，故外域 \(V=\alpha U_S\)，零频取 \(U_S=1-P\)。
3. 在 \(S\) 内不能直接断言极限解自由方程。零迹给宽 \(3h\) 条带上 \(\|V\|_2=o(h)\)。以条带截断作 Caccioppoli 得宽 \(2h\) 内的 \(\|\nabla V_n\|_2\) 在先 \(n\to\infty\) 再 \(h\downarrow0\) 时趋零。取 \(\chi_h\) 支撑于 \(S\)，在离边界 \(h\) 内为零、\(2h\) 外为一，梯度为 \(O(1/h)\)。则 \(\chi_h V_n\in H^1_0(H_n)\)，对 \(v\in H^1_0(H_n)\) 的方程残差为
\[
       \int(V_n\nabla\chi_h\cdot\nabla\bar v-\bar v\nabla\chi_h\cdot\nabla V_n).
\]
   \(v\) 零延拓进 \(H^1_0(S)\) 后在条带上满足 \(\|v\|_2\le Ch\|\nabla v\|_2\)，故残差按 \(H^{-1}\) 趋零。谱距离保证 \(\sup_{\lambda\in\operatorname{spec}(-\Delta_{H_n})}(1+\lambda)/|\lambda-k_n^2|\) 一致有界，得 \(V=0\) 于 \(S\)。再用 \(\int\psi|\nabla V_n|^2=k_n^2\int\psi|V_n|^2+\tfrac12\int|V_n|^2\Delta\psi\) 及其极限式得局部强 \(H^1\) 收敛。
4. 若 \(b_n\to\infty\)，则 \(V=0\)。Kato 不等式推出 \(\mu_n/b_n\to0\) 于紧集，球均值核 \(1/\max(L,t)\) 有界连续，与远尾估计一起给 \(M_L F_n/b_n\to0\) 于紧集上一致成立。由 (3) 最大点只能逃向无穷，于是 \(1\le(1+c)\theta\)，矛盾。因此 \(\sup_n\|F_n\|_\infty<\infty\)，取 \(b_n=1\) 即得物理收敛。

写 \(A=\lim_{r\to\infty}\limsup_n\sup_{|x|>r} F_n(x)\)。截取固定球内的源，因其质量有界，对远处平均贡献消失。球外的源用上述闭壁片比较，最后再送源球半径至无穷，得
\[
 \lim_{r\to\infty}\limsup_n\sup_{|x|>r}M_L F_n(x)
       \le A\theta,\qquad A\le c+(1+c)A\theta .
\]
因此 (1) 中更强的阈值保证 \(A\theta<1/c\)。

## 三　差室与低模态不能一起逃逸

[排除定理 11522060fb9f3043](../../experiments/danus/signed-runs/round65-tight-full/11522060fb9f3043.md) · [复核](../../experiments/danus/signed-runs/round65-tight-full/verification.json) · [初稿退回](../../experiments/danus/signed-runs/round65-tight/verification.json)

令 \(G\) 是任意有界开集，\(w\) 是归一化 \(H^1_0(G)\) 实本征函数，特征值 \(\tau^2\le K^2\)，零延拓。以 \(\psi w/\sqrt{w^2+\epsilon^2}\) 作非负 \(\psi\) 对应的测试，略去非负梯度项得 \((\Delta+\tau^2)|w|\ge0\)。磨光并对 \(tM_t|w|\) 用正弦传播子，再按 \(L^2\) 收敛还原，得 \(|w|\le c M_L|w|\)。若在 \(|x|>r\) 有 \(M_L1_G\le b<1/c\)，则任意 \(t\ge r\)
\[
 \int_{|x|>t+L}|w|^2
 \le c^2 b\int_{|x|>t+L}1_G M_L(|w|^2)
 \le (cb)^2\int_{|x|>t}|w|^2 .                                       \tag{4}
\]
第一个 \(b\) 来自 Cauchy，第二个来自球平均的自伴性和传播半径。故低模态质量随球层数几何衰减，局部紧性提升为全空间 \(L^2\) 紧性。对 \(G\subset D_n\)，由 \(1_G\le P_n\) 直接适用，且极限属于 \(H^1_0(S)\)，因为在 \(X_S\) 内的局部实体体积趋零。

若 \(U_n\) 的外域非零集不连通，取有界分支 \(Q_n\)。大球外模长趋一，故无界分支唯一。分支边界上零迹给 \(F_n\ge1\)，超调和性给 \(1_{Q_n}\le F_n\)，于是 (4) 仍适用。

令 \(W_n=1_{Q_n}U_n\)。对复值作径向截断 \((1-\epsilon/|U_n|)_+ U_n\)，得到 \(W_n|_{Q_n}\in H^1_0(Q_n)\)，延拓梯度为限制后的梯度。取强局部 \(L^2\)、几乎处处以及弱局部 \(H^1\) 极限 \(W\)。在 \(U_S\) 的外域连通非零集上 \(W/U_S\) 局部 \(H^1\) 且只取零或一，故恒定。若为一，在足够远的固定半径 \(L+1\) 球内 \(1_{Q_n}\) 将按 \(L^1\) 趋一。对同心单位球积分 \(M_L1_{Q_n}\)，Fubini 与统一上界 \(b<1\) 矛盾。没有从三维几乎处处收敛直接推断指定球面收敛。因此 \(Q_n\) 在 \(X_S\) 的局部体积趋零，使用了解析零集体积零。

每个 \(k_n>0\)，两实相在 \(Q_n\) 线性无关，否则延拓到整个连通外域与平面波振荡矛盾。连通开集首特征值单纯，故 \(\lambda_3(Q_n)\le k_n^2\)。取前三个正交规范低模态，(4) 给三个强 \(L^2\) 极限，都属于 \(H^1_0(S)\)。将三个原模态乘上第 2 节的 \(\chi_h\)，可由 \(Q_n\) 内紧支撑逼近得乘积属于 \(H^1_0(H_n)\)。对所有单位系数组合，此操作在先 \(n\to\infty\) 再 \(h\downarrow0\) 时只损失 \(o(1)\) 的范数，梯度范数上界 \(k_n+o(1)\)，因为三个极限在条带上的范数均为 \(o(h)\)。由 min-max 与 (1) 的第三特征值下界矛盾。它和第 2 节所需的**全谱距离**承担不同作用。

若 \(O\) 伸出 \(D_n\)，在 \(X_{D_n}\) 内公共无界外域的相对边界上总场为零，来自 Rellich、延拓及 \(O\) 上的零迹。伸出部分有非零点，必落在有界分支，矛盾。若 \(O\) 是真子体，交换角色得其总场有界非零分支落在 \(D_n\) 内。用 \(G\subset D_n\) 的紧性和三模态极限，得 \(\lambda_3(S)\le k^2\)。这证明谱条件下的排除。另一条途径用原生事实 bc4270826eed634a 排除内含接触，用 11869d7475e9851c 得严格嵌套的整张外壁实解析。故一处非解析点也足够。紧致抽取 \(k_n,d_n\) 即得第 1 节固定容差结论。

## 四　两个直接应用与边界

以下应用为书面推论，未另送 Danus。

* **同时无界的列。** 取固定球 \(S=B_s\) 及足够大的 \(T>R>s\)，取固定小 \(a>0\) 使 \(s/T+2a/L<\eta\)。在 \(n^3 j e_1\) 放半径 \(a\) 的球，\(1\le j\le n\)，用沿轴的细管串联并接回核心，取管半径 \(\exp(-n^{10})\)。可以包含原开球并仅在接头小片向外光滑圆整，保留未动的球片，整体落在原球略放大 \(o(1)\) 与二倍细管的并内。例如在轴向剖面把球的截面半径与管半径取光滑最大值，在两者相差超过管半径四分之一处不动，远端球极保留原球面。外域连通，\(H_n\) 为空。细管总容量为 \(o(1)\)，用长 \(O(n^4)\) 轴向截断和横截面从二倍管半径到一的对数截断，能量 \(O(n^4/n^{10}+1/n^{10})\)。各球势相加再加细管势是上界。在固定球上远球贡献趋零，细管势由 Sobolev 得局部 \(L^1\) 趋零；下界为核心势。因此 \(\mathcal J\to0\)。对任意远处中心，最近附加球贡献球平均最多 \((a+o(1))/L\)，其余球总贡献 \(O(an^{-3}\log n)\)，细管项最多容量除以 \(L\)。故 (1) 成立。体积至少为 \(n\) 个小球之和，等权置单位总电荷于各小球面，能量 \(1/(na)+O(n^{-3})\) 给容量发散。壁有未动球片且不可能为整个球，故存在非实解析点。由此每个预定有限正频段内充分后都唯一，无须比较体约束。这些远球各自有面向原点的暴露壁片，违反上轮固定球外的径向法向正条件。
* **接上流体侧判据。** 对球或严格三轴椭球 \(S\) 和紧正频带，若比较体满足[流体侧两条件](round-sixty-five-cauchy.md)，(1) 也给完整唯一性。确实，内含后的两零延拓场差在夹层为特征函数，(4) 控制其归一化紧尾。该文第 3 节只在 \(X_S\) 上使用局部实体体积趋零，以及在极限流体不进 \(S\) 时证明差质量消失。后一处每个 \(S\) 内紧集已经在比较体闭包内，边界薄层体积小，\(S\) 外由 \(P_n\to P\) 给局部实体体积消失。故此处无须另假定缺失核心体积趋零。不能仅凭 \(\mathcal J\to0\) 断言整个实体对称差趋零。

[NewtonTail.lean](../../InverseScattering/NewtonTail.lean)只验证 (2) 的标量余项、最大值矛盾、严格阈值、双向球平均给出的代数收缩和迭代。散射、紧性、谱和几何拼接尚未形式化。
