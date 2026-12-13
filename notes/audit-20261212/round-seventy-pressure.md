# 第七十轮　严格内含下的双相谱窗、壁面相位恢复与临界球近同测构造

比较体严格落在参考体内部时，外场接近固定实体的外场，夹层响应仍可能因内部共振而放大。本稿给出两个约束。第一，任取截断半径，弱泄漏的两个物理相位迫使两条特征值挤进同一窄窗。第二，即使夹层在极限中失去光滑性，**每个有界实相都保留固定壁上的法导符号**。仅一个相位放大时，归一后的快相非零，但它在整张固定壁上的零阶和一阶迹均为零。

第 6、7 节检验双相同时放大的剩余分支。固定单个实方向和频率，可以构造光滑严格内含体，使真实实验的两个实相同时发散，外壁 Cauchy 数据和远幅差却在全部固定阶光滑范数中趋零。每一对都严格不同测。它说明仅凭这些收敛条件，无法得到比较体内部场的一致上界。

## 1　几何、入射与归一化

本稿的 \(I\) 是外层参考实体，\(O\) 是内层比较实体，与部分早期稿件的字母用法相反。固定 \(L,K>0\)、\(p\notin\overline B_L\) 和实体 \(D\)。三维中的 \(D,I,O\) 均为非空有界连通光滑开集，闭包在 \(B_L\) 内，外域连通，且 \(\overline O\subset I\)。不要求移动壁有共同的曲率、厚度或拓扑控制。

每次实验只给一束 \(e^{ikd\cdot x}\)，\(0<k\le K\)，\(d\in S^2\) 为实方向。\(U_X\) 为零 Dirichlet 总场，散射修正满足 Sommerfeld 出射条件，总场延零到实体中。假设 \(I,O\) 在同一实验中的完整复远场相等。记 \(A=-\Delta+1\)，
\[
 V_X|_{\bar X}=1,\qquad A V_X=0\quad\text{于外域},\qquad V_X(\infty)=0,\qquad
 w_X=1-V_X,\quad \mu_X=\frac{A V_X}{4\pi}.
\]
\(\mu_X\) 包含实体体积质量。法向 \(n\) 从实体指向流体，\(\sigma_X=(\partial_n U_X)dS/(4\pi)\)。定义
\[
 \delta=\|V_I-V_D\|_{H^1(\mathbb R^3)},\quad
 v=V_I-V_O\ge0,\quad E=\delta+v(p),\qquad
 \epsilon=\int_{\partial I}w_O\,d|\sigma_I|.
\]
由[实体中心稳定性](../../experiments/danus/signed-runs/round69-center/9b94add94ea1cd6c.md)，\(\mu_I\rightharpoonup\mu_D\) 蕴含 \(\delta\to0\)。反向由测度正性、有界总质量和共同紧支撑成立。

设 \(Q=I\setminus\bar O\)。Rellich 引理及唯一延拓给出 \(U_O=U_I\) 于 \(I\) 的外域。故对任意复数 \(a\)，实相
\[
 z_a=\Re\{a(U_O-U_I)\},\qquad M(a)=\|z_a\|_{H^1(\mathbb R^3)}
\]
是 \(Q\) 内的实 Dirichlet 模态延零，满足 \(\|\nabla z_a\|_2=k\|z_a\|_2\)。非零 \(a\) 不会使它恒零，否则从 \(Q\) 延拓到 \(O\) 的连通外域会违背无穷远实投影的振荡。故 \(k\ge\pi/L\)。实线性映射 \(a\mapsto z_a\) 的两个奇异值记为 \(M_1\ge M_2>0\)，定义域用通常欧氏范数。两相均来自一份复场。

## 2　单点静态读数与双侧窄谱窗

[Danus 事实 d4e9a525e64bddd3](../../experiments/danus/signed-runs/round70-pressure/d4e9a525e64bddd3.md) · [核验 720580c2f27c0672](../../experiments/danus/signed-runs/round70-pressure/receipt.json) · [独立审稿](../../experiments/danus/signed-runs/round70-pressure/verification.json)

固定数据决定 \(\delta_0,c,C>0\)。当 \(\delta<\delta_0\) 时，
\[
 M_2\ge c,\qquad \epsilon\le C E .
\]
对**每个** \(T>L\)，令 \(\lambda\) 遍历 \(B_T\setminus\bar O\) 的 Dirichlet 特征值，重数计入。设 \(\tau=(\lambda-k^2)/(1+\lambda)\)。则对任意 \(s,t>0\) 和 \(r=1,2\) 有
\[
 st M_r^2>C\epsilon
 \quad\Longrightarrow\quad
 \#\{-s<\tau<t\}\ge r . \tag{1}
\]
常数与 \(T\) 无关。若某个窗内连一条特征值也没有，则 \(M_1^2\le C\epsilon/(st)\)。若少于两条而 \(st>C'E\)，就不可能同测。当 \(E\to0\) 时，两条特征值离 \(k^2\) 的距离至多为 \(O(\sqrt E)\)。若某侧有固定开谱隙，可将另一侧所需宽度缩到 \(O(E)\)，正中恰好命中的重数保留。若仅 \(M_1\) 放大，至少一条仍须落在乘积阈值 \(O(\epsilon/M_1^2)\) 的窗内。

### 2.1　无需比较体响应上界

[第 69 轮外场估计](../../experiments/danus/signed-runs/round69-overlap/348db8446d16d062.md)给出 \(|U_I|\le Cw_I\)、\(|\sigma_I|\le C\mu_I\)，只在 \(I\) 上使用。简述其来源。总场局部 \(L^2\) 有界，以新增实坐标的次调和提升获得局部上界，再用 \(Aw_I=1\) 作比较并在壁上取差商。远区可用单层表示。由变分极小性，
\[
 \|V_X\|_{H^1}^2=4\pi\mu_X(\mathbb R^3)\le \|V_{B_L}\|_{H^1}^2 .
\]

记 \(f=V_I-V_D\)。有 \(\|f\|_1+|f(p)|\le C\delta\)，在固定大球内部用 Cauchy–Schwarz，在球外用齐次屏蔽方程的内估计及径向指数屏障。由于 \(f=w_D\) 于 \(\bar O\)，
\[
 4\pi\int w_D\,d\mu_O
 =4\pi\int f\,d\mu_O\le \|f\|_{H^1}\|V_O\|_{H^1}\le C\delta.
\]
在固定外域 \(X_D=\mathbb R^3\setminus\bar D\) 取 \(A\) 的零 Dirichlet 衰减 Green 核 \(G(p,y)\)。由正性和 Hopf 引理，壁面上 \(P=\partial_{n_y} G\ge c_D>0\)，而在 \(\bar B_L\cap X_D\) 有 \(G\le Cw_D\)。取 \(b=V_D-V_O\)，得
\[
 b(p)=\int_{\partial D}P w_O\,dS-4\pi\int_{X_D}G\,d\mu_O,\qquad
 \int_{\partial D}w_O\,dS\le C E .
\]
即使 \(O\) 与 \(D\) 相交也成立。将 \(G\) 延零到 \(D\)，则 \(AG=\delta_p-P\,dS_{\partial D}\)，可直接与 \(b\) 的全空间 Yukawa 表示配对。各固定光滑壁上的单层势连续，源点 \(p\) 离支撑有正距。再以 \(Aw_D=1-4\pi\mu_D\) 与 \(b\) 互测，实体体积项抵消，得到
\[
 \int_{X_D} b\,dx
 =\int_{\partial D}w_O\partial_n w_D\,dS-4\pi\int w_D\,d\mu_O .
\]
加回 \(f\)，有 \(\int_{X_D}v\le CE\)。

由[模长不等式](../../experiments/danus/signed-runs/round68-positive/3f412b973193feef.md)，\((\Delta+k^2)|U_I|\ge4\pi|\sigma_I|\)。取非负 \(v\) 测试，利用 \(Av=4\pi(\mu_I-\mu_O)\) 的两个支撑上 \(U_I\) 都为零，
\[
 4\pi\epsilon\le (1+k^2)\int v|U_I|\,dx\le CE.
\]
最后一步在 \(X_D\) 使用积分界，在 \(D\) 内用 \(0\le v\le1\) 及 \(|U_I|\le Cw_I=C|f|\)。测试可用非负光滑化和截断，\(v\) 连续且有指数尾。

对延零的 \(|z_a|\) 积分同一模长不等式，两个壁的跳量均非负，故
\[
 4\pi\|\Re(a\sigma_I)\|_{\rm TV}\le k^2\int_Q |z_a| .
\]
当 \(|a|=1\)，左边有统一正下界。否则沿 \(\delta\to0\) 抽取相位、波数、方向极限，强局部 \(H^1\) 收敛使固定壁上对应法导为零。零延拓成为全空间齐次解，却在 \(D\) 内为零，违背实入射振荡。于是 \(M_2\ge c\)。

### 2.2　为什么窗宽是两个端点的乘积

在 \(H^1_0(B_T\setminus\bar O;\mathbb R)\) 中定义自伴算子 \(B\)，其双线性型为 \(\int(\nabla u\cdot\nabla h-k^2uh)\)，内积取 \(H^1\) 内积。它的谱坐标恰是 \(\tau\)。由内壁测试迹为零及外壁跳量，
\[
 (Bz_a,h)_{H^1}=4\pi\int h\,d\Re(a\sigma_I),\qquad
 (Bz_a,z_a)_{H^1}=0 .
\]
域内 \(A(Bz_a)=4\pi\Re(a\sigma_I)\)，而 \(Av=4\pi\mu_I\)，边界 \(v\ge0\)。比较两种符号给出 \(|Bz_a|\le C|a|v\)，以 \(Bz_a\) 回测可得 \(\|Bz_a\|_{H^1}^2\le C|a|^2\epsilon\)。

若窗内少于 \(r\) 条特征值，在最大 \(r\) 个右奇异方向的张成中取单位 \(a\)，使 \(z_a\) 正交于窗内谱空间。于是
\[
 0\le ((B+s)(B-t)z_a,z_a)_{H^1}
 =\|Bz_a\|_{H^1}^2-st\|z_a\|_{H^1}^2
 \le C\epsilon-stM_r^2 .
\]
这证明了 (1)。零一阶矩使左右窗宽能分开选择。[第 66 轮通道论证](round-sixty-six-cavity.md)针对更弱的取值矩阵条件，另需局部模态消失，结论是到谱的距离趋零。这里输入精确的单波同测，给出两个物理相位各自的定量代价。

## 3　不预设极限自由方程的相位恢复

[Danus 事实 a0163b60319d57f3](../../experiments/danus/signed-runs/round70-pressure-phase/a0163b60319d57f3.md) · [核验 e8c3b344fb0424b1](../../experiments/danus/signed-runs/round70-pressure-phase/receipt.json) · [独立审稿](../../experiments/danus/signed-runs/round70-pressure-phase/verification.json)

取严格内含同测列，\(\mu_{I_j}\rightharpoonup\mu_D\)。抽取 \(k_j\to k>0,\ d_j\to d\)。记 \(q=\partial_n U_D(k,d)\)，本节法导不除 \(4\pi\)。再取 \(w_j=1-V_{O_j}\) 的局部弱 \(H^1\)、强 \(L^2\) 极限 \(w\)，其在 \(\partial D\) 的迹为 \(w_0\)。

取任意 \(a_j\to a\in\mathbb C\)，只要求
\[
 z_j=\Re\{a_j(U_{O_j}-U_{I_j})\}
\]
在 \(L^2\) 中有界，允许 \(a=0\)。取子列得弱 \(H^1\)、强 \(L^2\) 极限 \(z\in H^1_0(D)\)。事实上 \(V_{I_j}\) 几乎处处沿子列收敛至 \(V_D\)，而 \(V_D<1\) 于外域，\(z_j\) 的支撑上 \(V_{I_j}=1\)。于是 \(z\) 零延拓成立。无需假定 \(z\) 在 \(D\) 中满足自由 Helmholtz 方程。

存在 \(g\in L^1(\partial D)\)，使
\[
 \frac{z(y-t n(y))}{t}\longrightarrow g(y)
 \quad\text{强收敛于 }L^1(dS),\quad t\downarrow0.
\]
置 \(q_a=\Re(aq)\)，则几乎处处有
\[
 |g|\ge |q_a|+|g+q_a|,\qquad w_0(g+q_a)=0 . \tag{2}
\]
第一式自动取等，等价于 \((-g)q_a\ge q_a^2\)。这里 \(g\) 取向内的首项，在光滑时为 \(-\partial_n z\)。

### 3.1　两面跳量与弱极限

置 \(L_j=\Delta+k_j^2\)，
\[
 r_j=\Re(a_j\partial_n U_{I_j})\,dS_{\partial I_j},\qquad
 s_j=\Re(a_j\partial_n U_{O_j})\,dS_{\partial O_j}.
\]
实体外法向约定下，
\[
 L_j z_j=s_j-r_j,\qquad L_j|z_j|\ge |s_j|+|r_j|. \tag{3}
\]
内外法导在有符号式中相减，在模长式中相加。对等于一的截断测试，总变差之和不超过 \(k_j^2\|z_j\|_1\)。由固定中心稳定性，\(r_j=L_j\Re(a_j U_{I_j})\) 在任一较大球上**强收敛于 \(H^{-1}\)**，极限为 \(r=q_a\,dS_{\partial D}\)。两测度弱收敛且
\[
 s_j\rightharpoonup s=(\Delta+k^2)z+r,\qquad
 (\Delta+k^2)|z|\ge |s|+|r| .
\]
故 \((\Delta+k^2)z,(\Delta+k^2)|z|\) 均为有限测度。

### 3.2　从有限测度源得到强一阶迹

令 \(F=(Az)|_D\)，只取开域内部的有限有符号测度。固定光滑 \(D\) 内 \(A\) 的零 Dirichlet Green 核记为 \(G_D\)，则几乎处处
\[
 z(x)=\int_D G_D(x,y)\,dF(y).
\]
具体地，从自由 Yukawa 核减去光滑边值的齐次提升得到 \(G_D\)，由比较原理可知它非负且不超过自由核。任取域内光滑紧支测试函数，以其零 Dirichlet 逆像测 \(F\)。逆像光滑且在壁附近为距离的一阶量，截去薄层在一致范数及 \(H^1\) 中均收敛。故可用自伴性和 Fubini 得到表示。

记 \(\rho\) 为向内距离，\(S_t=\{\rho=t\}\)。小 \(t>0\) 时有
\[
 \sup_{y\in D}\int_{S_t}G_D(x,y)\,dS_x\le Ct.
\]
取 \(c>\max(0,\sup\Delta\rho)\)，上确界只在光滑管状邻域内取。函数
\[
 b_t=\frac{1-e^{-c\min(\rho,t)}}c
\]
过了 \(S_t\) 即为常数，零壁值，导数跳量给出 \(Ab_t\ge e^{-ct}dS_{S_t}\)。由迹对偶，右侧面积源的 Green 势为 \(H^1_0\) 解，用负部测试做比较。势在 \(D\) 内连续，因为对每个固定 \(t\)，光滑面积元上自由核的小圆盘积分一致趋零。故界对全部 \(y\) 成立。

平行壁面积比一致有界且有正下界。Fubini 由此给出 \(z(y-tn)/t\) 的 \(L^1(dS)\) 范数至多 \(C\|F\|_{\rm TV}\)。先截掉 \(F\) 的薄边层，它的总变差趋零，余下部分由离对角光滑性给出一致极限。这证明强 \(L^1\) 收敛，最初仅对几乎处处的 \(t\) 成立，再用 \(H^1\) 切片关于正 \(t\) 的 \(L^2\) 连续性推广。模长的商同时趋于 \(|g|\)。

令 \(\rho\) 此后为向内有符号距离，\(\chi\in C^\infty_c(-1,1)\) 在零附近为一。用 \(\phi\chi(\rho/t)\) 测 \((\Delta+k^2)z\)，极限选出壁部。导数移到测试函数后，仅 \(\chi''/t^2\) 一项保留。切片 \(L^1\) 范数为 \(O(\rho)\)，面积比为 \(1+O(\rho)\)，且 \(\int_0^1 u\chi''(u)\,du=1\)。于是
\[
 \left.(\Delta+k^2)z\right|_{\partial D}=g\,dS,\qquad
 \left.(\Delta+k^2)|z|\right|_{\partial D}=|g|\,dS.
\]
限制 (3) 的极限到 \(\partial D\)，得 (2) 的第一式。

### 3.3　静态迹非零处恢复绝对大小

还可使用反对称的 Green 配对
\[
 \operatorname{div}(w_j\nabla z_j-z_j\nabla w_j)
 =[1-(1+k_j^2)w_j]z_j-w_jr_j .
\]
夹层内 \(\Delta w_j=w_j-1\)，内壁两因子都为零，外壁只留下 \(-w_jr_j\)。体积分由强弱配对取极限，末项用 \(r_j\) 的强 \(H^{-1}\) 收敛，得 \(w_0r\)。

极限左侧写作 \(\Delta(wz)-2\operatorname{div}(z\nabla w)\)。用上节相同薄层测试。第二项趋零，因为内侧宽 \(t\) 薄层内 \(\|z\|_2\le Ct\|\nabla z\|_2\)，测试梯度为 \(O(1/t)\)。第一项选出 \(w_0g\,dS\)，这是由于 \(w\) 有界且切片在 \(L^2\) 中收敛到迹，截断 \(g\in L^1\) 后即可对乘积取极限。右侧体积分趋零，壁部为 \(-w_0r\)，得到 (2) 第二式。

### 3.4　两个相位能否只保留一个

每个固定 \(a\ne0\) 满足 \(q_a\ne0\) 几乎处处。外域实投影由无穷远振荡不恒零。用[第 55 轮有限阶引理的局部证明](../../experiments/danus/signed-runs/round55-counter-phase/6bd9767f74e71dd8.md)于壁的外侧，若某点法导全平坦，零迹和法向递推给全平坦实解。调和提升、法向坐标奇反射和局部频率估计排除此事。因而每个零点均有首个非零 Taylor 多项式，一小锥内不再为零，由密度定理得零集面积为零。

* **两相均有界。** 同时抽取 \(a=1,-i\) 的极限，得到复极限 \(Z\)。对所有有理实组合取公共全测集，再由系数连续性得到全部实投影的 \((-g)q_a\ge q_a^2\)。在垂直于 \(q\) 的投影两侧作微扰，迫使复向内迹为 \(-\theta q\)，其中 \(\theta\) 实可测且 \(\theta\ge1\)，在 \(\{w_0>0\}\) 上 \(\theta=1\)。
* **仅快相发散。** 取正交单位奇异方向 \(a_{1,j},a_{2,j}\to a_1,a_2\)，设 \(M_1\to\infty\)、\(M_2\) 有界。快相除 \(M_1\)，慢相不缩放，取极限 \(z_1,z_2\)，迹为 \(g_1,g_2\)。快相极限的 \(L^2\) 范数为 \(1/\sqrt{1+k^2}\)。对每个有理 \(t\) 取 \(a_j=a_{2,j}+t a_{1,j}/M_1\)，得到
\[
 -(g_2+t g_1)q_{a_2}\ge q_{a_2}^2.
\]
因 \(q_{a_2}\) 几乎处处非零，\(g_1=0\) 在整壁成立，即使 \(w_0=0\) 也如此。若 \(z_1\) 在 \(D\) 内解自由方程，零延拓将成为紧支撑齐次解，与其范数矛盾。因此单相发散必须留下内域方程的缺陷。
* **两相均发散。** 两个归一系数都趋零，(2) 第二式使两个向内迹在 \(\{w_0>0\}\) 上为零。对静态迹同时为零的壁部不能作相同推断。

以上结论不需要[第 55 轮固定种子](round-fifty-five-counter.md)的双体体积收敛、谱序和重数条件，也不需要限制 \(k^2\le\lambda_2(D)\)。代价是极限可能不满足自由方程，不能把 \(g\) 当作光滑本征函数的法导使用。

## 4　壁部不发生压力抵消

本节是第 3 节的纸笔推论，未另送 Danus。它只讨论弱极限测度在固定壁上的部分。

将 (3) 的非负余项记为 \(\nu_j\)。沿任意子列再取三个非负测度 \(|r_j|,|s_j|,\nu_j\) 的弱极限 \(R,S,N\)。变差下半连续给 \(R\ge|r|,\ S\ge|s|\)。但由 (2) 的三角等号，
\[
 (R+S+N)|_{\partial D}=|g|\,dS
 =\big(|q_a|+|g+q_a|\big)dS .
\]
故 \(R|_{\partial D}=|q_a|dS,\ S|_{\partial D}=|g+q_a|dS,\ N|_{\partial D}=0\)。夹层内的模长余项不能在固定壁上产生额外质量。

两相有界时对复场直接重复 (3)，以 \(\sqrt{|z|^2+\eta^2}\) 正则化，极限复向内迹为 \(-\theta q\)。相同的等号给内壁复法导测度的弱极限壁部 \((1-\theta)q\,dS\)，其变差测度的弱极限壁部恰为 \((\theta-1)|q|\,dS\)。这是极限中的角向无抵消，不能据此认定每个移动壁点的相位逐点收敛。

## 5　前两项定理的核验边界

两项主定理使用原 Danus 项目直接独立审稿，均首次通过并留有 [谱窗文件校验](../../experiments/danus/signed-runs/round70-pressure/SHA256SUMS) 与 [相位文件校验](../../experiments/danus/signed-runs/round70-pressure-phase/SHA256SUMS)。它们是数学审稿记录，未由 Lean 内核验证。本稿没有证明一般光滑体唯一性，也没有构造真实单波同测反例。


## 6　临界球反向检验　用完整薄环平滑双列开口数据

[Danus 事实 fdcebd1c7b91eab0](../../experiments/danus/signed-runs/round70-pressure-tail/fdcebd1c7b91eab0.md) · [核验 8ffe6759f71ce449](../../experiments/danus/signed-runs/round70-pressure-tail/receipt.json) · [审稿](../../experiments/danus/signed-runs/round70-pressure-tail/verification.json)

以下改用 \(J\) 表示内体，\(I\) 仍表示外体。固定一个正波数 \(k\)，令 \(\alpha\approx4.493409\) 为球 Bessel 函数 \(j_1\) 的第一正零，\(R=\alpha/k\)。为检验第 3 节留下的双相爆发分支，先**固定一阶段** \(R<r<b\)。取
\[
 I=B_b,\quad A=B_b\setminus\overline B_r,\quad
 \Sigma=\partial B_r,\quad \Gamma=\partial B_b .
\]
要求环带的首 Dirichlet 特征值大于 \(k^2\)，且 \(k^2 S^2(2|A|)^{2/3}<1\)，其中 \(S\) 满足三维 \(\|u\|_6\le S\|\nabla u\|_2\)。两条件均可由减小 \(b-r\) 达成。

给 \(\Sigma\) 上任意不恒零的光滑实二列 \(h\)。在环带内解 Helmholtz 方程，内值 \(h\)、外值零，令 \(p\) 为 \(\Gamma\) 上的外向法导。存在光滑连通内体 \(J_m\Subset B_r\)，外域与 \(Q_m=I\setminus\overline{J_m}\) 连通，\(k^2\) 在 \(Q_m\) 上的**完整** Dirichlet 重数为二。取实正交规范标架 \(f_m=(f_{m1},f_{m2})\)，有 \(\varepsilon_m\downarrow0\)（必要时取子列）使
\[
 \frac{f_m|_\Sigma}{\varepsilon_m}\,dS_\Sigma
     \rightharpoonup h\,dS_\Sigma,\qquad
 \frac{\partial_n f_m|_\Gamma}{\varepsilon_m}\longrightarrow p
        \quad\text{于每个固定 }C^\ell(\Gamma).
\]
左侧总变差有界，且在 \(\Sigma\) 上面积趋零的集合之外，缩放后的 \(L^1\) 范数趋零。这里使用两球各自真实面积。开口处仍有集中，**外球上却连任意固定阶的导数都收敛**。这加强了[同轮单侧集中构造](round-seventy-counter.md)，后者的缩放外法导在 \(L^2\) 中发散。

### 6.1　种子、入口和精确调谱

沿用[种子与调谱证明](../../experiments/danus/signed-runs/round70-counter-seed/b7fe437f6b920dff.md)。在 \(B_R\) 的角阶一三重簇上取轴对称的微小形变，法向速度为 \(\omega_3^2\)。Hadamard 变分矩阵使轴向与横向双模一阶分离，旋转等变性保留横向二重，随后整体伸缩恢复 \(k^2\)。得到光滑核 \(C\Subset B_r\)，任意逼近 \(B_R\)，实标架任意接近两个横向实模态，均指补零后的 \(H^1\) 范数。在赤道上，两列向内导数组成的向量为 \((\cos\phi,\sin\phi)\) 的非零常数倍。在远离赤道的窄带上保留三个局部形变参数，其对称二阶矩阵的三个独立导数由法导乘积的线性独立性保证。

有限阶段给出不同点 \(x_i\in\Sigma\)、单位向量 \(v_i\in\mathbb R^2\)、质量 \(m_i>0\) 和半角 \(0<\gamma<1/4\)。在赤道选择互异入口，使向内导数方向在 \(v_i\) 的 \(\gamma/3\) 内。从每个入口到对应 \(x_i\) 取两两不交的管，避开调谱区。管半径参数为 \(s_i\ge0\)，为零时撤去该管。每根正半径管的一端开入 \(C\)，另一端在 \(\Sigma\) 的小盘 \(D_i\) 开入**整个** \(A\)。管与两端各自的开盘都加入流体域。极限为不连通的 \(C\cup A\)，环带谱隙保证没有添入同频本征函数。

半径趋于任一给定向量时，极限域的紧集最终被包含。补零弱 \(H^1\) 极限仅可能在极限闭域之外的有限条中心线上另有支撑，那些线体积为零。由 Lipschitz 迹刻画与紧支逼近得到弱极限及强恢复。按种子证明第 3 步，拉回正预解算子和三个参数导数后以强制性证明算子范数连续，再在孤立簇上应用带连续参数的隐函数定理。由此对每个足够小的半径向量均可连续精确调成完整二重，标架补零后强 \(H^1\) 连续。固定内球 \(\overline B_l\) 若有 \(l<R\)，可先取核足够接近 \(B_R\)，使其包含该闭球，后续调节不触动该球。

### 6.2　防止不同开口混合失控

截取入口小帽，人工切面记 \(S_i\)。在 \(S_i\) 上标架向量在以 \(v_i\) 为轴、半角 \(\gamma\) 的锥中，轴向投影在相对内部严格为正。切面内部用局部收敛，边缘用未变壁的法导符号和局部一阶收敛。小帽、各管和 \(A\) 的并记 \(T\)，使 \(|T|<2|A|\)。Sobolev 条件保证在 \(H^1_0(T)\) 上 Helmholtz 型强制。

令 \(F_i\) 在 \(S_i\) 取标架值，其余边界为零，在 \(T\) 解 Helmholtz 方程，\(H_i=v_i\cdot F_i\)。由唯一性与比较，
\[
 f|_T=\sum_i F_i,\qquad H_i\ge0,\qquad |F_i-v_i H_i|\le\tan\gamma\, H_i .
\]
用局部截断乘标架提升切面数据，函数和梯度分别在相应域外补零后于 \(L^2\) 连续。对零迹余项使用上节弱极限及强恢复，得到在固定环带上强 \(H^1\) 连续。此处不把非零切面数据的补零函数当作 \(H^1\) 函数。

记 \(m_{ji}=\int_{D_j} H_i\,dS_\Sigma,\ M_i=\sum_jm_{ji}\)。这些数连续非负。若 \(s_i=0\) 则 \(m_{ii}=0\)，若 \(s_i>0\) 则强极小原理给 \(m_{ii}>0\)。一个入口也会影响别的出口。对 \(j\ne i\)，在 \(x_j\) 取足够小的固定球，半径小于环宽，球面与所有出口盘有正距。在该球面落入 \(A\) 的部分，固定环带离对角 Poisson 核估计给
\[
                       H_i\le C M_i .
\]
将球内环带部分与第 \(j\) 管及其帽接成 \(W\)。其余边界值均为零，含第 \(j\) 入口的切面。球、帽和管取得足够小，使
\[
 k^2\sup_x\int_W\frac{dy}{4\pi|x-y|}\le\frac12 .
\]
右端所需的小量来自积分的 \(O(|W|^{2/3})\) 界。以 \(CM_i\) 加上 \(k^2 H_i\mathbf1_W\) 的 Newton 势作比较，先由 \(1/|x|\) 局部平方可积知势有界，再吸收得 \(\sup_W H_i\le2CM_i\)。因此
\[
       \sum_{j\ne i}m_{ji}\le 2C\sum_j|D_j|\,M_i\le\gamma M_i .
\]
常数只需对当前有限布置固定。先定出各球，再缩小管径上限。

在所有 \(s_i\in[0,s_*]\) 的立方体上，\(m_{ii}\) 在上面有正最小值，在下面为零。Poincaré–Miranda 定理给出任意充分小的同一 \(\varepsilon>0\) 同时实现 \(m_{ii}=\varepsilon m_i\)。各自对角方向误差至多 \(\varepsilon m_i\tan\gamma\)，所有交叉项的总变差至多
\[
              \frac{\gamma\varepsilon\sum_i m_i}{(1-\gamma)\cos\gamma}.
\]

### 6.3　光滑化与测度的传输

固定这组正半径。未用的实体区域连通，可先避开中心线再沿各管径向推开路径；闭补集通过管道、核和环带连通到无穷远。在未用区内取光滑连通穷竭并填平有界补分量，得到紧含于 \(B_r\) 且外域连通的内体。重做连续调谱，实标架强 \(H^1\) 收敛，故在固定 \(\Sigma\) 上的附加 \(L^1\) 误差可在选定 \(\varepsilon\) **之后**任意减小。

用越来越细的分片向量积分离散 \(h\,dS_\Sigma\)。每一步先定入口、出口和角误差，再缩小允许的全部管径，使出口盘总面积、直径、谱标架及体积误差趋零。之后定 \(\varepsilon\) 与实际管径，最后穷竭、光滑化、重新调谱。结果满足
\[
 |Q_m\triangle(C\cup A)|\to0,\qquad
 f_m\to f_C\quad\text{于 }H^1(\mathbb R^3),
\]
\(C\) 的紧集最终位于 \(Q_m\) 内。将 \(\Sigma\) 上的向量测度送到 \(\Gamma\) 上的法导，核为环带 Poisson 核的输出法导，在两不交紧曲面的乘积上光滑。弱收敛加一致变差界对每个固定阶导数的紧测试族均匀成立，因而得到整张外球上的光滑收敛。这里完全不需要两球间距趋零时的统一核界。


## 7　指定单束真的能同时激发两个爆发相位

[Danus 事实 62ff943d2e948480](../../experiments/danus/signed-runs/round70-pressure-smooth/62ff943d2e948480.md) · [核验 20c041c8cf1d15cf](../../experiments/danus/signed-runs/round70-pressure-smooth/receipt.json) · [审稿](../../experiments/danus/signed-runs/round70-pressure-smooth/verification.json)

固定 \(k>0\) 和**同一个指定实单位方向** \(d\)。以下所有场均对应 \(e^{ikd\cdot x}\)，只有严格不相等的结论还量化其他真实方向。给任意预先指定的正容差序列 \(\eta_n\to0\)。可取外球 \(I_n=B_{b_n}\)，\(b_n\downarrow R\) 严格自上趋近，内体 \(J_n\Subset I_n\)，各自及各自外域光滑连通。连通夹层 \(Q_n\) 仍在 \(k^2\) 处完整二重。每个实体球 \(I_n\) 本身在 \(k^2\) **不共振**，只有极限实体球 \(D=B_R\) 在该频率达到二阶三重簇 \(\lambda_2=\lambda_3=\lambda_4\)。

取夹层实 \(L^2\) 正交规范基 \(f_{n1}, f_{n2}\)，补零后强 \(H^1\) 趋于球上两正交的角阶一横向模态。令
\[
 c_{nj}=\int_{Q_n}U_{J_n} f_{nj}\,dx,\qquad
 v_n=U_{J_n}-\sum_{j=1}^2 c_{nj} f_{nj}.
\]
这两个复系数由**真实内体散射实验**给出。存在 \(\varepsilon_n>0\) 趋于零，使
\[
 \begin{aligned}
 \varepsilon_n(c_{n1},c_{n2})&\longrightarrow (1,i),\\
 v_n-U_{I_n}&\longrightarrow0\quad\text{于局部强 }H^1,\\
 \varepsilon_n^{-1}\partial_\nu(f_{n1}+i f_{n2})-\partial_\nu U_{I_n}
       &\longrightarrow0\quad\text{于 }\partial I_n,\\
 (U_{J_n},\partial_\nu U_{J_n})-(0,\partial_\nu U_{I_n})
       &\longrightarrow0\quad\text{于 }\partial I_n .
 \end{aligned}
\]
两组壁数据按 \(\omega\mapsto b_n\omega\) 拉回单位球面后在任意固定 \(C^\ell\) 范数收敛，完整复散射远幅差在观测球上也如此。可让第 \(n\) 项的系数误差、\(B_{R+n+1}\) 中体场余项的 \(H^1\) 误差、各壁及远幅误差的第零至第 \(n\) 阶范数均小于 \(\eta_n\)。在 \(Q_n\) 中，\(a\mapsto\Re(aU_{J_n})\) 的两个实 \(L^2\) 奇异值均渐近于 \(1/\varepsilon_n\)。

然而，对每个 \(n\)，任何单个同向真实入射都不能使两体远幅完全相等。结论是绝对误差可以预先任意指定，没有给出误差对 \(\varepsilon_n\) 的指定函数关系。

### 7.1　第一重极限　固定两球和完整二重核

每阶段先取 \(b>R\) 充分近，利用缩放律和谱孤立性使 \(k^2\notin\operatorname{spec}_D(B_b)\)。角阶零的头两个径向零点为 \(\pi,2\pi\)，且 \(\alpha\in(\pi,3\pi/2)\)。更高角阶的第一径向值由 Rayleigh 商严格递增，故 \(B_R\) 的目标簇正是第二至第四项。

令 \(q=\partial_\nu U_I|_\Gamma\)。由[球壁解析延拓](../../experiments/danus/signed-runs/round7-rigid/3708fd494f007320.md)的领圈证明，固定 \(b\) 后可取 \(r\in(R,b)\) 足够接近 \(b\)，使所有实单位入射的真实外场都可以一致有界地自由延拓至闭环带的邻域。把方向 \(d\) 的这种延拓记 \(u\)。在球内它与补零的 \(U_I\) 不同。令
\[
                 h=(\Re u,\Im u)|_\Sigma,\qquad p=(\Re q,\Im q).
\]
两列 \(p\) 实线性独立，否则某个非零投影的外部 Cauchy 数据为零，同远处实入射振荡矛盾。环带内零值问题可逆且将 \(h\) 传至 \(p\)，故 \(h\) 亦实线性独立。实值函数的实线性独立也给出复线性独立。

只在本阶段使用第 6 节的序列下标 \(m\)。记 \(q_m=\partial_\nu f_m|_\Gamma\)，故 \(q_m/\varepsilon_m\to p\) 光滑收敛。还要求环足够薄，以便对内迹为零、外迹任意的 \(v\)，
\[
 \int_A (|\nabla v|^2-k^2|v|^2)>0\quad(v\ne0).
\]
这是沿半径的一维 Poincaré 不等式，固定阶段取小 \(b-r\) 即可。

### 7.2　先证明不可能精确相等

内球面有
\[
       \min_{|z|=1,\ z\in\mathbb C^2}
        \left\|\varepsilon_m^{-1}f_m z\right\|_{L^2(\Sigma)}
                    \longrightarrow\infty. \tag{4}
\]
否则抽取收敛单位向量子列，在集中集上用 Cauchy–Schwarz，在其余部分用第 6 节的 \(L^1\) 控制，得到全壁 \(L^1\) 范数趋零。弱极限 \(hz\) 却不为零。

若有无穷多次精确匹配，甚至允许方向逐项改变，真实内体场在 \(Q_m\) 内必为 \(f_m c\)。外球上的法导为同方向的真实球壁法导，因球的旋转对称，其 \(L^2\) 范数等于固定正数。由 \(q_m/\varepsilon_m\) 有界，\(\varepsilon_m|c|\) 有正下界。(4) 迫使 \(\Sigma\) 上的 \(L^2\) 迹范数无界。可是由外域相等和跨 \(\Gamma\) 的唯一延拓，这个迹恰是球外场的有界解析延拓，矛盾。

### 7.3　共振投影后，薄环迫使剩余外迹为零

现在固定指定方向 \(d\)。令 \(c_{mj}\) 为真实内体总场的两项夹层投影，\(v_m=U_{J_m}-f_m c_m\)。任取 \(T>b\)，由[投影能量恒等式](../../experiments/danus/signed-runs/round70-counter/a8bf81e2a50957b1.md)及独立的 Green 相容性，
\[
 \int_{B_T}(|\nabla v_m|^2-k^2|v_m|^2)
       =\int_{\partial B_T}\overline{v_m}\partial_\nu v_m,\qquad
 \int_\Gamma v_m q_m\,dS=0 .
\]
第一式中，模态能量为零，总场和模态的混合项因模态在双壁零迹而为零。第二式用总场与各模态在夹层内配对，内壁同时零迹，外壁只有模态零迹。两式均未预设 \(c_m\) 有界。

若 \(v_m\) 的 \(H^1(B_T)\) 范数沿子列发散，先除以该范数，否则保持原尺度。取弱 \(H^1\)、强 \(L^2\) 子列极限 \(v\)，相应的入射系数 \(\lambda\) 分别为 \(0,1\)。由 \(B_r\setminus\bar C\) 中夹层体积消失和一致 \(L^6\) 界，\(v\) 在该间隙为零。在 \(C\) 内，紧集最终包含于夹层，故 \(v\) 满足自由方程。它有零迹并正交于极限核的完整两列，故在 \(C\) 内也为零。

环带上的 \(v\) 于是内迹为零，外迹 \(g\) 满足 \(\int_\Gamma gp\,dS=0\)，后者来自第二恒等式除以 \(\varepsilon_m\) 后取极限。球外 \(v\) 为 \(\lambda U_I\) 加上迹为 \(g\) 的出射解。在 \(\Gamma\) 与 \(\partial B_T\) 之间固定球面用内正则性，再用外部表示，即可传递出射条件和 \(\partial B_T\) 上的 \(C^1\) 收敛。

由第一恒等式、弱下半连续性及外侧环带的 Green 公式，
\[
 \int_A (|\nabla v|^2-k^2|v|^2)
     \le\Re\int_\Gamma\bar g\,(\lambda q+\Lambda^+g)\,dS .
\]
法向取半径增加方向。对 \(p\) 的两列正交使 \(q\) 项消失。球外出射 Dirichlet 到 Neumann 算子 \(\Lambda^+\) 的实部非正。具体地，其乘子为 \(k(h_\ell^{(1)})'(kb)/h_\ell^{(1)}(kb)\)，而对正 \(x\)，
\[
 |h_\ell^{(1)}(x)|^2=\frac1{x^2}\sum_{s=0}^\ell
 \frac{(\ell+s)!}{(\ell-s)!}\binom{2s}{s}(2x)^{-2s}.
\]
由球 Hankel 递推，\(W=|x h_\ell^{(1)}(x)|^2\) 为 \(x^{-2}\) 的多项式，常数项一。径向方程给
\[
 W'''+4(1-\ell(\ell+1)/x^2)W'+4\ell(\ell+1)W/x^3=0 .
\]
故相邻系数之比为 \((\ell-s)(\ell+s+1)(2s+1)/(2s+2)\)，得到上式及模长严格递减。

薄环正性于是强制 \(v|_A=0,\ g=0\)。球外 \(v=\lambda U_I\)。极限能量恰等于球面积分的实部，配合强 \(L^2\) 收敛把弱 \(H^1\) 升为强 \(H^1\)。这排除归一至单位范数的发散情形，并给出未缩放余项 \(v_m\to U_I\) 于每个固定球。因球外余项就是真实内体总场，外部表示同时给出观测方向每个固定阶的远幅收敛。

### 7.4　从跳量读取真实激发，恢复光滑外部 Cauchy 数据

在不碰 \(\overline B_r\) 的 \(\Gamma\) 邻域，
\[
       (\Delta+k^2)v_m=(q_m c_m)\,dS_\Gamma .
\]
真实内体总场自由通过此面，模态补零产生负的内部法导，扣除模态后成为上式的正号。极限右端是 \(q\,dS_\Gamma\)。选两个固定光滑测试函数使与实列 \(p\) 的配对矩阵可逆，便得
\[
             \varepsilon_m c_m\longrightarrow (1,i)^\top .
\]
这一步给出了物理投影的具体数值。

令 \(R_m=q_m c_m-q\)，它在 \(\Gamma\) 上光滑趋零。从 \(v_m-U_I\) 中减去
\[
   (|x|-b)_+ R_m(bx/|x|)\chi(|x|),
\]
其中径向截断在 \(\Gamma\) 附近为一。此项的导数跳量正好是 \(R_m\)。余下的 Helmholtz 源已无面积项，连同每阶角导数在 \(L^2\) 中趋零。用与 Laplace 算子交换的转动向量场，逐阶在较小领圈作内 \(H^2\) 估计。每次上一步的 \(H^2\) 控制给下一阶转动导数的 \(H^1\) 起点。最后用迹与球面 Sobolev 嵌入即得从外侧取值和法导在任意固定阶光滑收敛。

### 7.5　第二重极限与两种不同的静态中心

先定 \(b_n\downarrow R\)，再定满足所有薄环条件的 \(r_n\in(R,b_n)\)。在第 \(n\) 阶段选核 \(C_n\Subset B_{r_n}\) 含闭球 \(\overline B_{l_n}\)，其中 \(l_n<R,\ l_n\to R\)。两列与球上指定横向规范模态的补零 \(H^1\) 误差小于 \(1/n\)，\(J_m\) 避开该闭球。此后才取 \(m\) 足够大，令严格不等成立，保证第 7 节开头列出的容差及标架、体积收敛。在这个顺序下，无需对第三个核本征值即将并入的谱隙保持任何一致估计。由 \(Q_n\) 内 \(U_{I_n}=0\) 及正交规范，\(\varepsilon_n\Re(aU_{J_n})\) 的系数映射渐近为 \(a\mapsto(\Re a,-\Im a)\)，故两个奇异值都具有所称渐近式。

还可在每一固定阶段选 \(\max_{\bar C_n}|x|<u_n<r_n\)。由体积收敛，令该阶段 \(m\) 足够大，使 \(J_n\) 漏掉 \(u_n<|x|<r_n\) 的相对体积小于 \(1/n\)。由于 \(J_n\) 在 \(l_n<|x|<r_n\) 内，\(|J_n|\to0\)。取屏蔽势比较函数，在此径向层内恒为一，半径 \(t<l_n\) 时及 \(t>r_n\) 时分别为
\[
 \frac{l_n\sinh t}{t\sinh l_n},\qquad
                 \frac{r_n e^{r_n-t}}{t}.
\]
它强 \(H^1\) 收敛到球面 \(\partial B_R\) 两侧齐次的屏蔽势。变分极小性给 \(V_{J_n}\) 能量上界。另一方面，将 \(V_{J_n}(R\omega)\) 与 \(V_{J_n}(t\omega)\) 比较，并在 \(u_n<t<r_n\) 取平均，由径向 Cauchy–Schwarz、漏掉的体积分数和 \(0\le V_{J_n}\le1\)，
\[
 \|V_{J_n}(R\cdot)-1\|_{L^2(S^2)}^2
   \le C(r_n-R)\|\nabla V_{J_n}\|_2^2+C/n.
\]
因此弱极限在固定球面上迹为一。该约束下的唯一最小能量解就是上面两侧齐次的屏蔽势，故实际内体势强 \(H^1\) 收敛到它。外实体球则由显式公式强 \(H^1\) 收敛到 \(V_D\)，正测度 \(\mu_{I_n}\) 弱收敛到 \(\mu_D\)。内体的极限是空壳势，外体的极限是实心球势。

### 7.6　为何这仍不足以回答原题

以上反模型保留了真实散射激发、外壁全部固定阶 Cauchy 数据的近似一致、双重模态、相位同时放大和静态完全屏蔽。它排除了仅靠这些收敛性质就能禁止双相放大的推断。它没有给出任何一次精确匹配。

还有一个未单独送审的直接区别。每个阶段在第 7.2 节已经得到 (4)，可要求对角选择时该下界大于 \(n\)。由 \(\varepsilon_m c_m\to(1,i)^\top\)，投影部分在内球 \(\Sigma_n\) 上的 \(L^2\) 迹必发散，而 \(v_n-U_{I_n}\) 的迹由局部强 \(H^1\) 收敛和一致球面迹界趋零。因此真实 \(U_{J_n}\) 在这个到外壁距离趋零的球面上也无界。即使外壁每个固定阶都很接近，也没有推出统一宽度解析领圈里的场一致有界。这正是精确匹配的跨壁恒等式与本构造的区别。

第 6、7 节均由原 Danus 项目独立审稿，首次通过，见[几何构造校验](../../experiments/danus/signed-runs/round70-pressure-tail/SHA256SUMS)及[物理激发校验](../../experiments/danus/signed-runs/round70-pressure-smooth/SHA256SUMS)。本构造属数学存在性证明，未计算具体管径或数值容差，未作 Lean 内核验证。
