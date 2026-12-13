# 第六十六轮　允许恰好共振的单侧谱条件与双向内含

[上轮完整谱距](round-sixty-five-newton.md) · [流体切片与焦盘](round-sixty-six-cauchy.md) · [本轮报告](round-sixty-six.md)

**改进。** 可以保留所有低于或等于 \(k^2\) 的缺失核心模态，包括精确共振与从下方任意接近的模态。只需一个**上方开区间**没有特征值。外域真实场收敛，核心中则只能断言扣掉低模态后的场收敛。额外给出有界非零分支数上界，以及在切片比较类中不依赖低谱计数的反向内含。

## 一　几何、实验与单侧谱距

所有实体均为非空有界连通光滑三维域，外域连通。实验用同一实单位方向 \(d\) 的 \(e^{ikd\cdot x}\)，总场零迹，散射修正 Sommerfeld 出射，全方向复散射远幅。\(P_D\) 是实体上的值为一、外域调和、远处衰减的牛顿平衡势，\(M_L\) 是半径 \(L\) 的归一球面平均。

固定参考极限体 \(S\)。取 \(0<k_n\le K,\ k_n\to k\ge0,\ d_n\to d\)，以及 \(P_n=P_{D_n}\to P_S\) 于局部 \(L^1\)。取 \(s_n\ge0,\ s_n\to0\)，写 \(S_s=\{\operatorname{dist}(x,S)<s\}\) 对 \(s>0\)，\(S_0=S\)。允许选趋零的外扩宽度。定义 \(H_n=S_{s_n}\setminus\bar D_n\)，用 \(H^1_0\) 的 Dirichlet 谱。假设对某个 \(\gamma>0\)
\[
 \operatorname{spec}(-\Delta_{H_n}^D)\cap(k_n^2,k_n^2+\gamma)=\varnothing.   \tag{1}
\]
取 \(0<L<\pi/K,\ c=KL/\sin(KL)\)，
\[
 \theta=\lim_{r\to\infty}\limsup_n\sup_{|x|>r}M_L P_n(x)<\frac1{1+c}.
\]
设 \(U_n\) 是参考体列的零延拓总场。令 \(A_n\) 为 \(U_n|_{H_n}\) 对所有 \(\lambda\le k_n^2\) 模态的 \(L^2\) 投影，再零延拓。空空间取零。则
\[
 U_n-A_n\longrightarrow U_S\quad\text{强于 }H^1_{\rm loc}(\mathbb R^3),\qquad
 e_n=k_n^2\|A_n\|_2^2-\|\nabla A_n\|_2^2\longrightarrow0.                 \tag{2}
\]
零频极限取 \(1-P_S\)。外域紧集上 \(A_n\) 最终为零。**没有断言** \(\|A_n\|_2\) 有界。

[原生事实 a0329f46817acf2e](../../experiments/danus/signed-runs/round66-index/a0329f46817acf2e.md) · [审稿](../../experiments/danus/signed-runs/round66-index/verification.json) · [Lean 抽象能量分解](../../InverseScattering/ResonantCore.lean)

**勘误。** 原生证明式 (1) 后一句把扣去投影后局部二次型的变化写成增加。独立复核指出应为**减少** \(e_n\)。原式及后续估计的符号正确。[后续反向内含稿](../../experiments/danus/signed-runs/round66-reverse/be65d2f85fc0cf5b.md)明确更正。原始签名文件保持不变。

## 二　证明扣除投影后收敛

记 \(W_n=U_n-A_n\)。取固定 \(B_a\) 包含所有 \(S_{s_n}\)。对在 \(\bar B_a\) 邻域为一的实光滑紧支撑 \(\xi\)，设 \(Q_\xi(v)=\int\xi(|\nabla v|^2-k_n^2|v|^2)\)。因 \(A_n\) 是原方程的合法测试，能量交叉配对为零，
\[
 Q_\xi(W_n)=Q_\xi(U_n)+Q_\xi(A_n)=Q_\xi(U_n)-e_n,\qquad
 Q_\xi(W_n)+e_n=\tfrac12\int\Delta\xi |W_n|^2.                            \tag{3}
\]
这就是允许恰好共振的原因。若把高于 \(k_n^2\) 的模态一起扣掉，\(e_n\) 不再有此符号。

取 \(\chi=0\) 于 \(\bar B_a\) 邻域，\(B_{a+1}\) 外为一，中间光滑且在 \([0,1]\) 中。只留远处壁源
\[
 \mu_n=\chi|\partial_\nu U_n|\,dS/(4\pi),\quad
 F_n=|\cdot|^{-1}*\mu_n,\quad
 b_n=1+\|W_n\|_{L^2(B_{a+4})}+\|F_n\|_\infty .
\]
若 \(b_n\) 无界，取发散子列；证明有界后以 \(b_n=1\) 重做。记 \(V_n=W_n/b_n,\ \alpha=\lim 1/b_n\)。式 (3) 给内球的局部梯度界和 \(e_n/b_n^2\) 有界。令 \(p_n\) 为入射平面波，精确出射表示为
\[
 \chi V_n=\frac{p_n}{b_n}
 -\frac{e^{ik_n r}}{4\pi r}*
 \left[\chi\frac{\partial_\nu U_n}{b_n}\,dS
       +(2\nabla\chi\cdot\nabla V_n+(\Delta\chi)V_n)\,dx\right].            \tag{4}
\]
截断导数的体源在固定环带有 \(L^2\) 界，势全空间有界，且远处一致 \(O(1/r)\)。正源比较给 \(F_n/b_n\le C P_n\)。所以 \(V_n\) 在更大球上也有 \(L^2\) 界，再用 (3) 得局部 \(H^1\) 紧性所需的有界性。

抽取弱 \(H^1_{\rm loc}\)、强 \(L^2_{\rm loc}\) 极限 \(V\)，以及 \(e_n/b_n^2\to e\ge0\)。沿用[上轮第 1、2 节](round-sixty-five-newton.md)的以下步骤。

* 平衡势能量恒等式把局部 \(L^1\) 收敛升为局部强 \(H^1\) 收敛。\(\int\nabla P_n\cdot\nabla(\psi V_n)=0\) 传给极限，Hopf 引理给 \(V|_{\partial S}=0\)。外域紧集上 \(\bar D_n\) 的容量趋零，移除后可测试自由方程。
* 由球壳公式，\(\limsup_n\int_{|y|>r}d\mu_n/(b_n|y|)\le C\fint_{B_r}P_S=O(1/r)\)。(4) 按分布收敛，其极限源等于 \((\Delta+k^2)(\chi V)/(4\pi)\) 在相应核归一化下的测度，支撑在固定球中。故极限修正出射或在零频衰减，\(V=\alpha U_S\) 在 \(X_S\)。

只剩核心。用 (3)、外域极限场能量等式及梯度弱下半连续性，
\[
       \limsup_n\int_S|\nabla V_n|^2+e\le k^2\int_S |V|^2.                \tag{5}
\]
在 \(S\) 内取边界宽 \(2t\) 截断 \(\zeta_t\)，距壁 \(t\) 内为零、\(2t\) 外为一。乘积 \(\zeta_t V_n\in H^1_0(H_n)\)。因未截断余项与低模态正交，低模态投影的范数至多为 \(\|(1-\zeta_t)V_n\|_{L^2(H_n)}\)。先 \(n\to\infty\) 后 \(t\to0\)，该量趋零，其中外扩领圈厚度也趋零。又因 \(V\) 零迹，\(\|V_n\nabla\zeta_t\|_2\) 也按此顺序趋零。由 (1)
\[
 \|\nabla(\zeta_t V_n)\|_2^2
 \ge(k_n^2+\gamma)(\|\zeta_t V_n\|_2^2-\|\Pi_{\rm low}(\zeta_t V_n)\|_2^2).
\]
所以 (5) 中积分的下极限至少 \((k^2+\gamma)\int_S|V|^2\)。于是 \(V=0\) 于 \(S\)，\(e=0\)。(3) 又给局部强梯度收敛。

若 \(b_n\to\infty\)，则 \(V=0\)。由远壁上的 Kato 不等式，\(\mu_n/b_n\) 局部弱趋零。对任意固定 \(0<\ell\le L\)，用核 \(1/\max(\ell,r)\) 和远尾控制得 \(M_\ell F_n/b_n\to0\) 局部一致。在 \(\mu_n\) 支撑上取比其到 \(\bar B_a\) 距离一半还小的固定 \(\ell\)，球平均不等式给
\(F_n/b_n\le M_\ell F_n/b_n+cM_\ell|V_n|\)。后一项在该支撑的固定紧集部分一致趋零，由四维 \(e^{k_n t}|V_n(x)|\) 的次平均性质得到。因此在支撑上取得的最大点只能逃向无穷。此时 (4) 与半径 \(L\) 的球平均不等式给
\[
 F_n/b_n\le c/b_n+(1+c)M_L F_n/b_n+O(1/r).
\]
矛盾为 \(1\le(1+c)\theta\)。由此得 (2)。

和上轮一样分开固定球内外正源，得到 \(\lim_{r\to\infty}\limsup_n\sup_{|x|>r}M_L F_n(x)\le c\theta/(1-(1+c)\theta)\)。加上一个固定球的势乘足够大常数，可得连续超调和 \(G_n\)，固定球内至少一，球外控制散射修正模长，上述远均值界不变。

## 三　有界非零分支数与例外区间

[计数 a4ff34b44b4dd854](../../experiments/danus/signed-runs/round66-count/a4ff34b44b4dd854.md) · [复核](../../experiments/danus/signed-runs/round66-count/verification.json)

加强为 \(\theta<1/(c^2+c+1)\)，并假设 \(U_S\) 在外域的非零集连通。记 \(j_n\) 为 \(H_n\) 的不超过 \(k_n^2\) 的特征值个数，计重数。则对充分大的 \(n\)
\[
   \#\{\text{参考外域中总场的有界非零分支}\}\le\lfloor j_n/3\rfloor .       \tag{6}
\]
\(G_n\) 在每个有界分支 \(Q\) 的边界至少一，由最小值原理它也控制 \(1_Q\)。故远处球平均 \(M_L1_Q\le b<1/c\)。[上轮双向球平均收缩](round-sixty-five-newton.md)给 \(Q\) 的低模态全局 \(L^2\) 紧性。在 \(X_S\) 上取限制场 \(U_n1_Q\) 的局部极限，与 \(U_S\) 的比值在非零集上为常值零或一，远处球平均排除一。故 \(Q\) 在 \(X_S\) 内的局部体积趋零。这个步骤只需外侧收敛。

取子列 \(j_n=j\)，由固定包围球的 Dirichlet 计数可知它有界。若同时有 \(\lfloor j/3\rfloor+1\) 个分支，各取前三个规范模态。每个分支内两实相独立且首特征值单纯，所以三个都在 \(k_n^2\) 以下或等于它。异室支撑分离，全部抽取强 \(L^2\) 极限，仍正交且属于 \(H^1_0(S)\)。用第 2 节内截断把原模态送进 \(H^1_0(H_n)\)，对全部单位组合的范数损失和额外能量上界在迭代极限下趋零。由 min-max 得 \(\lambda_{j+1}(H_n)\le k_n^2+o(1)\)，与 (1) 矛盾。

**固定容差版。** 若 \(S\) 对整个指定频带及所有方向都有外域非零集连通性，取固定 \(T\) 和 \(\eta<1/(c^2+c+1)\)，将尾条件写成 \(\sup_{|x|>T}M_LP_D\le\eta\)。取
\(\int e^{-|x|}|P_D-P_S|dx\) 和 \(s\) 均小于同一充分小阈值，(1) 仍需成立。由反证抽列，(6) 对所有 \(0<k\le K\) 及方向同时成立，每次只照一束。若 \(j\le2\)，任何同测比较体 \(C\subseteq D\)。若再有 \(\lambda_3(S)\ge k^2+\gamma\) 或 \(\partial D\) 有一处非实解析点，则 \(C=D\)，证明同上轮的反向三模态紧性或可达相切及整壁解析性。

特别地若 \(\lambda_3(S)>K^2\)，取 \(s=0,\ 0<\gamma\le\lambda_3(S)-K^2\)，由单调性只剩至多两个可能的例外区间
\[
                 k^2\in(\lambda-\gamma,\lambda),\qquad
       \lambda=\lambda_1(S\setminus\bar D),\ \lambda_2(S\setminus\bar D).
\]
长度合计至多 \(2\gamma\)，端点不会因该特征值本身被排除。阈值依赖 \(\gamma\)，不能在固定几何上直接送 \(\gamma\) 趋零。若 \(k^2<\lambda_3(S)\) 而比较体和参考体又同时被包在 \(S\) 内，旧的三模态界往往已足够。本结论允许两体均无统一包围球。

## 四　比较体满足切片条件时反向内含

[反向内含 be65d2f85fc0cf5b](../../experiments/danus/signed-runs/round66-reverse/be65d2f85fc0cf5b.md) · [复核](../../experiments/danus/signed-runs/round66-reverse/verification.json)

令 \(S\) 为固定球或三轴互异椭球，取 \(T\) 包含 \(\bar S\)。在上述固定容差条件下，若同测比较体 \(C\) 满足[切片 S 类或 P 类的统一条件](round-sixty-six-cauchy.md)，则无论 \(j\) 多大均有 \(D\subseteq C\)。若 \(j\le2\) 或 **\(C\)** 自身有非实解析点，必相等。

证明不先假设嵌套。写 \(K_n\) 为除去公共无界外域闭包后的充填体，\(V_n\) 为 \(C_n\) 的零延拓总场。充填体边界两场均为零，故上文 \(G_n\ge1_{K_n}\)。对 \(1_{K_n}U_n\) 使用同一二值商法，得 \(K_n\) 在 \(X_S\) 内的局部体积趋零。若 \(D_n\) 伸出 \(C_n\)，则 \(Z_n=1_{K_n}V_n\) 非零。其 \(L^2\) 归一化在全空间强紧，极限支撑在 \(\bar S\)。

取含 \(\bar S\) 的固定球 \(B_A\)。若 \(\|V_n\|_{L^2(B_A)}+\|Z_n\|_2\) 趋于无穷，以其为尺度缩放 \(V_n\)。在更大球的外环内它由 \(Z_n\) 和公共无界外域上的 \(U_n\) 控制，故局部 \(H^1\) 有界。极限在 \(X_S\) 为零。在比较体闭极限上由切片零迹引理为零，在其补集由逃逸路径和唯一延拓也为零。局部强收敛与 \(Z_n\) 的归一紧性矛盾。故原 \(V_n\) 局部有界且极限在 \(X_S\) 等于真实 \(U_S\)。正频时用[焦盘两侧和切割证明](round-sixty-six-cauchy.md)迫使比较体闭极限包含 \(S\)，但归一 \(Z_n\) 的极限在该闭集上为零，违反单位质量。零频时归一梯度范数趋零已矛盾。

重点在于投影 \(A_n\) 可以很大，证明中始终只在远离 \(\bar S\) 的紧集上使用未经投影的 \(U_n\) 收敛。这里没有消除 (1) 中从上方逼近的共振，也没有取消切片类条件。
