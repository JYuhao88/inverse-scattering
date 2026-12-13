# 第五十六轮　用静电势识别单号放大与无效共振

[第 45 轮单侧容量](round-forty-five-optical.md) · [第 54 轮谱窗](round-fifty-four-array.md) · [第 55 轮正负部交换](round-fifty-five-array.md)

## 1　范围与结论

三维声软障碍物是非空、有界、连通的光滑域，各自外域连通。在同一 \(k>0\)、同一实单位方向 \(d\) 下，总场为 \(e^{ikd\cdot x}\) 加 Sommerfeld 出射修正，壁上取零。匹配指整个观察球面的复散射远场完全相等。下文长度乘 \(k\)，方程为 \((\Delta+1)u=0\)，牛顿核为 \(1/r\)，缩放后的容量为 \(k\,\operatorname{cap}\)，球的容量等于半径。

* [单壁估计](../../experiments/danus/signed-runs/round56-rigid/aa9bf2506550bb57.md)适用于任意几何、任意固定频率。若容量与 \(\pi\) 保持固定的下侧间隔，任一实相的正峰和负峰必须同阶。逼近临界值且两峰失衡时，平衡势趋于球势，实体体积趋零。
* [单波尖锐性](../../experiments/danus/signed-runs/round56-rigid-sharp/e2f1d27fc2ce9bab.md)由真实开孔壳给出。每个壳的容量都可以严格小于 \(\pi\)，若没有统一间隔，正负比仍可发散。
* [双壁应用](../../experiments/danus/signed-runs/round56-rigid-filter/df65db3bea2d9d0e.md)在第 54 轮的稀疏长管几何中允许任意多个标记位置各有一次低阶共振。若算出的平衡势在可能放大的区域不够高，就能从谱窗计数中删掉该处。删完后仍强制至少两个模态，故有新的全方向排除。

第一条控制同一实相内部的符号失衡。不能由它单独推出容量小于 \(\pi\) 时障碍物唯一。第二条没有构造同测的两个障碍物。第三条的参考体有明确的几何假设。

## 2　固定波数下的加权对数估计

记 \(P\) 为 \(\overline D\) 的平衡势，在实体上为一，在外域调和，在无穷远趋零。令 \(b=1-P\)。任取有界实外域解 \(u\)，零 Dirichlet 迹，向体内补零。例如 \(u=\Re(aU_D)\)，\(|a|=1\)。记 \(u_\pm=\max(\pm u,0)\)。对任何 \(m>0\) 满足 \(m\ge\|u_-\|_\infty\)，任何中心 \(y\)，成立

\[
 \boxed{\quad
 \int e^{-|x-y|/2} b^2\log^2(1+u_+/m)\,dx
 \ \le\ 16\int e^{-|x-y|/2} b^2\,dx .
 \quad}                                                     \tag{1}
\]

没有对实相另加辐射条件。物理复总场取实部后，出射条件一般不保留。

先除以 \(m\)，使 \(u_-\le1\)。取实紧支 Lipschitz 截断 \(\chi\)，写
\[
 \eta=b\chi,\quad f=\log(1+u_+),\quad
 M=\|\eta\|_2,\quad G=\|\nabla\eta\|_2,\quad F=\|\eta\nabla f\|_2 .
\]
在外域测试 \(b\) 的调和方程，用 \(b\chi^2\) 给出
\[
 G^2=\int b^2|\nabla\chi|^2 .
\]
同样的恒等式也适用于 \(\chi f\)。对 Helmholtz 方程用 \(-\eta^2u_-\) 测试，有
\[
 \|\nabla(\eta u_-)\|_2^2=\int(\eta^2+|\nabla\eta|^2)u_-^2,\qquad
 \|\eta\nabla u_-\|_2^2\le 2M^2+4G^2 .
\]
再用 \(\eta^2/(1+u_+)\) 测试**带符号的原方程**，得到
\[
 F^2+\int\frac{\eta^2u_+}{1+u_+}
 =2\int\eta\nabla\eta\cdot\nabla f
 -2\int\eta\nabla\eta\cdot\nabla u_-+\int\eta^2 u_- .
\]
故
\[
 F^2\le 2FG+2G\sqrt{2M^2+4G^2}+M^2
 \le F^2/2+3M^2+7G^2 .
\]
这个估计保留了负部项，避免把正部跨过节面仍视作方程解。

在 \(\{u>0\}\) 中，紧支试函数 \(z\) 满足
\(\int(|\nabla z|^2-z^2)=\int u^2|\nabla(z/u)|^2\ge0\)。
将 \(f\) 先换成 \((f-\epsilon)_+\) 再取 \(H^1\) 极限，可用 \(z=b\chi f\)。于是
\[
 \int b^2\chi^2 f^2
 \le \int b^2|\nabla(\chi f)|^2
 \le 12M^2+28G^2+2\int b^2 f^2|\nabla\chi|^2 .
\]
取 \(\chi=e^{-|x-y|/4}\)，先在远处截断再去截断。这一步对每个固定解进行，\(f,b\) 有界。此时 \(G^2=M^2/16\)，右端末项为左端的 \(1/8\)，而 \((12+28/16)8/7<16\)。这证明了 (1)。

## 3　容量临界值和极限形状

对每个 \(\delta>0\) 存在有限常数 \(A_\delta\)，使
\[
 \operatorname{cap}(\overline D)\le\pi-\delta
 \quad\Longrightarrow\quad
 \|u_+\|_\infty\le A_\delta\|u_-\|_\infty .                  \tag{2}
\]
可交换正负。这里不限制直径、曲率、拓扑或入射方向。

证明更精确的序列结论。设 \(C_j=\operatorname{cap}(\overline D_j)\le\pi+o(1)\)，
\(M_j=\|u_{j,+}\|_\infty>0\)，\(\|u_{j,-}\|_\infty=o(M_j)\)。
将值达到 \((1-o(1))M_j\) 的任意点平移到原点，令 \(v_j=u_j/M_j\)。则
\[
 \begin{split}
 C_j&\to\pi,\qquad |D_j|\to0,\\
 P_j&\to \min(1,\pi/|x|)\quad \text{强收敛于 }\dot H^1\cap L^6,\\
 v_j&\to \mathbf1_{B_\pi}\operatorname{sinc}|x|\quad\text{强收敛于 }L^2_{\rm loc}.
 \end{split}                                                \tag{3}
\]
此处 \(\operatorname{sinc} r=\sin(r)/r\)，原点取一。

由截断恒等式
\[
 \|\nabla(\chi v_j)\|_2^2=\int(\chi^2+|\nabla\chi|^2)v_j^2
\]
和局部紧性，子列弱 \(H^1_{\rm loc}\)、强 \(L^2_{\rm loc}\) 且几乎处处收敛到 \(0\le v\le1\)。势的能量为 \(4\pi C_j\)，也可抽取弱 \(\dot H^1\)、强局部 \(L^2\) 且几乎处处极限 \(P_*\)。四维函数 \(e^s(v_j)_+(x)\) 次调和，因为外域中它是调和提升的正部，零延拓处的局部次均值不等式自动成立。以原点为心的每个四维球上 \(e^s v\) 的平均至少为一，故 \(v\) 非零。

在 (1) 中用 \(m_j=\|(v_j)_-\|_\infty+1/j\)。Fatou 引理给出 \(P_*=1\) 几乎处处于 \(E=\{v>0\}\)。因 \(P_*\in L^6\)，有 \(0<|E|<\infty\)。在能量恒等式先取弱极限，再令截断半径趋无穷，得 \(\|\nabla v\|_2^2\le\|v\|_2^2\)。设 \(r=(3|E|/(4\pi))^{1/3}\)。由 Pólya–Szegő 对称递减重排，球 \(B_r\) 首特征值不超过一，故 \(r\ge\pi\)。

为追踪等号，写 \(V(s)=|\{P_*>s\}|\)，\(L(s)\) 为超水平集周长，\(0<s<1\)。余面积、Cauchy 和等周不等式给
\[
 \|\nabla P_*\|_2^2\ge\int_0^1\frac{L(s)^2}{-V'(s)}\,ds,\qquad
 L(s)^2\ge(36\pi)^{2/3}V(s)^{4/3}.
\]
这里几乎每层在非零梯度部分的 \(1/|\nabla P_*|\) 面积分至多为 \(-V'(s)\)，零梯度部分由余面积公式对几乎每层无周长贡献。单调性给
\(\int_0^1(-V')V^{-4/3}\le3V(1-)^{-1/3}\)，允许奇异变化。再用 Cauchy 得
\[
 4\pi^2\ge\|\nabla P_*\|_2^2
 \ge (36\pi)^{2/3} V(1-)^{1/3}/3 \ge4\pi r\ge4\pi^2 .
\]
所有等号成立。几乎每个超水平集为球，取趋向一的相嵌球，半径趋于 \(\pi\)，球心为 Cauchy 列。故 \(E\) 在零测集意义下是半径 \(\pi\) 的球。由最小能量唯一性，\(P_*\) 是该球平衡势。能量收敛给出势的强收敛。\(v\) 属于球的 \(H^1_0\) 且达到首特征值，所以为首球模态的倍数。令前述四维球半径趋零可知 \(v(0)=1\)，球心为零，倍数为一。

在球内 \(v>0\)，而 \(D_j\) 内 \(v_j=0\)，故球内实体体积趋零。在 \(B_{\pi+\epsilon}\) 外，极限势与一有固定间隔，强 \(L^6\) 收敛排除非消失的实体体积。最后令中间环带宽度趋零。每一子列都得到同一极限，证明 (3)，也反证了 (2) 的任何违反序列。

[审稿事实 aa9bf2506550bb57](../../experiments/danus/signed-runs/round56-rigid/aa9bf2506550bb57.md) · [核验 d75001b6e7cc8fea](../../experiments/danus/signed-runs/round56-rigid/verification.json)

## 4　单束真实平面波达到临界极限

固定任意 \(k,d\)，缩放后取 \(\Omega=B_\pi\)。选 \(y\in\Gamma=\partial\Omega\) 使其物理总场的法导 \(q(y,d)\ne0\)，否则零 Cauchy 数据与指定入射矛盾。[第 13 轮开孔壳圆周的实现方向](../../experiments/danus/signed-runs/round13-hole/7e6a920f3a4256bf.md)给出光滑连通 \(D_j\subset\Omega\)，外域连通，在 \(y\) 的收缩邻域外与 \(\Gamma\) 共壁，且该次照明的散射远场与球的差趋于非零极限。这些障碍物在每一步均有 \(C_j<\pi\)。否则球势也是 \(\overline D_j\) 的平衡势，在连通外域调和却在 \(\Omega\setminus\overline D_j\) 的非空开集上恒一。

记 \(U_j\) 为实际总场，\(N_j=\|U_j\|_\infty\)。球外出射差的 Dirichlet 迹为 \(U_j|_\Gamma\)，支于收缩小片，远场为该迹与 \(q(z,-\omega)/(4\pi)\) 的配对。核有界而远场差不消失，故 \(N_j\to\infty\)。令 \(Z_j=U_j/N_j\)。截断能量式给出局部弱 \(H^1\) 和强 \(L^2\) 子列极限 \(Z\)。在 \(\Gamma\) 的迹仅支于收缩片且模至多一，所以极限迹为零。

在任意 \(R>\pi\) 的球面上，椭圆内估计使 Cauchy 数据光滑收敛。对 \(Z_j-e^{id\cdot x}/N_j\) 在外球面用出射表示并取极限，得到球外的 \(Z\) 也出射，故由零迹而恒零。再用同一表示，在 \(|x|\ge R+1\) 核一致有界，故 \(Z_j\) 一致趋零。取在 \(\overline\Omega\) 附近为一的截断可得 \(Z\in H^1_0(\Omega)\)，\(\|\nabla Z\|_2^2\le\|Z\|_2^2\)，于是它是第一球模态的复倍数。取 \(|Z_j|\) 的近极大点，四维次调和提升 \(e^s|Z_j|\) 的次均值不等式给出极限点处 \(|Z|=1\)，所以该点为球心。

在这条子列上选**一个固定相位** \(a\)，使 \(a Z\) 为正的归一首模态。由局部强 \(L^2\) 收敛和球心峰值，
\[
 \frac{\|(\Re(a U_j))_+\|_\infty}{N_j}\to1,\qquad
 \frac{\|(\Re(a U_j))_-\|_\infty}{N_j}\to0 .
\]
第二式用 \(e^s(\Re(aZ_j))_-\) 的单位球次均值把负部局部 \(L^2\) 消失转成紧集上一致消失，再合并远端界。因此 (2) 的统一正间隔不能删，(3) 确实出现于真实单波。这里变化的是障碍物，不需要调整频率或以叠加入射替代原问题。

[审稿事实 e2f1d27fc2ce9bab](../../experiments/danus/signed-runs/round56-rigid-sharp/e2f1d27fc2ce9bab.md) · [核验 8e98c9fbe5c36ca3](../../experiments/danus/signed-runs/round56-rigid-sharp/verification.json)

## 5　局部极限与高势区截断

下面不要求全局正负比、全局容量或全局场界。令 \(f_j\) 为光滑 \(O_j\) 的真实外域方程的实解，零迹后补零。设 \(f_j\) 强 \(L^2_{\rm loc}\)、弱 \(H^1_{\rm loc}\) 收敛到单号非零 \(v\)，变号后取 \(v\ge0\)。令 \(W_j\) 为 \(\overline O_j\) 与逐渐穷尽全空间的闭平板相交后的平衡势，\(b_j=1-W_j\)。任何固定盒内，最终 \(b_j\) 在物理外域调和且在物理壁上为零，人工切边已远离。由 \(\|\nabla(\chi b_j)\|_2^2=\int b_j^2|\nabla\chi|^2\) 取强 \(L^2_{\rm loc}\) 及几乎处处子列极限 \(b\)。

**局部结论为**
\[
 b v=0\quad\text{几乎处处},\qquad
 \int\chi^2 f_j^2|\nabla W_j|^2\longrightarrow0
 \quad(\chi\text{ 为任意固定紧支光滑截断}).                    \tag{4}
\]
第一式不能直接用 (1)，因为没有控制远处负部。固定 \(s>0\)，令 \(\ell_j=\log(1+(f_j)_+/s)\)、\(\eta_j=b_j\chi\)。由负部截断能量式，\((f_j)_-\to0\) 强收敛于局部 \(H^1\)。用 \(\eta_j^2/(s+(f_j)_+)\) 测试带符号方程得
\[
 \|\eta_j\nabla\ell_j\|_2^2
 \le2\|\eta_j\nabla\ell_j\|_2\|\nabla\eta_j\|_2+o_j(1).
\]
在正集上重复第 2 节二次型估计，在固定 \(s\) 先取 \(j\to\infty\)，再除以 \(\log^2(1/s)\) 令 \(s\downarrow0\)。这里 \(\log(1+v/s)/\log(1/s)\to\mathbf1_{\{v>0\}}\) 强收敛于局部 \(L^2\)，可用 \(1+v\) 控制。故 \(w=b^2\mathbf1_{\{v>0\}}\) 满足
\[
 \int w\chi^2\le2\int w|\nabla\chi|^2 .
\]
取 \(\chi=e^{-|x|/4}\) 的截断极限即得 \(w=0\)。

难点是 \(\nabla W_j\) 可能集中，单靠第一式不能估计势截断的导数。设 \(F(b)=(b+\sigma)^{1/2},\ \sigma>0\)。以下一式中省略下标 \(j\)。对方程用 \(\chi^2 F(b) f\) 测试，在 \(F'\) 项用 \(b\) 调和积分分部，得
\[
 \begin{aligned}
 \int\chi^2 F|\nabla f|^2 +\frac12\int\chi^2f^2(-F'')|\nabla b|^2
  &=\int\chi^2 F f^2 -2\int\chi Ff\nabla\chi\cdot\nabla f\\
  &\quad+\int\chi f^2 F'\nabla\chi\cdot\nabla b .
 \end{aligned}
\]
边界项由 \(f=0\) 消去。利用 \((F')^2/(-F'')=F\)，Cauchy 可将两项各吸收一半，代价至多
\(C\int F f^2(\chi^2+|\nabla\chi|^2)\)。先令 \(\sigma\downarrow0\)，再用 \(-F''\) 一致正下界、\(bv=0\) 和局部强收敛得到 (4)。因此乘上 \(b_j\) 的固定低值截断，既不损失局部质量，也不损失极限能量。

## 6　双壁窄谱窗要先筛选标记

采用[第 54 轮的假设](round-fifty-four-array.md)。缩放后 \(x=(X,t)\in\mathbb R^2\times\mathbb R\)，参考体 \(D\) 在 \(|X|\le B\) 中，轴向跨度 \(L\)。固定 \(B,C>0\)、整数 \(J\ge10\)。有限整数标记集 \(Z\) 至少有两点，间隔至少 \(1/\rho\)，每个长 \(s\ge1\) 的区间含至多 \(Cs^{1/16}\) 个标记。各标记 \(h\) 处的核心由固定 \(C^\infty\) 紧族中的光滑域平移而来，未平移时在 \(|X|\le B,\ |t|\le J-5\)，极限同样光滑、连通且外域连通。各核心内缩 \(\rho\) 后包含于 \(D\)，各 \(|t-m|\le2,\ m\in\mathbb Z\) 内，\(\overline D\) 中去掉全部闭核心的开 \(\rho\) 邻域后剩下的部分容量至多 \(\rho\)。

比较体 \(O\) 只用第 1 节的光滑障碍物设定，不先验假设嵌套。两体不同且匹配。记 \(G\) 为无界公共外域，\(K=\mathbb R^3\setminus\overline G\)。由[第 53 轮](../../experiments/danus/signed-runs/round53-bound/b54a4d60d1ba89c6.md)可选一致 \(R>B+2\) 使 \(K\subset\{|X|\le R\}\)。给定 \(T\ge2,\ 0<\epsilon\le1\)，令
\[
 g(y)=\left[\sup_{\gamma:y\to\{|X|\ge R+1\}}
  \min\{T-\operatorname{length}(\gamma),\operatorname{dist}(\gamma,\overline O)\}\right]_{[0,1]} .
\]
路径可求长。再固定 \(0<\tau<1,\ \delta>0,\ A>0\)。对给定 \(H\) 定义
\[
 \begin{split}
 P_h&=\{y\notin\overline O:\ |t-h|<H,\ g(y)<\epsilon\},\\
 W_h&=P_{\overline O\cap\{|t-h|\le H+2\}},\qquad
 S_h=P_h\cap\{W_h>1-\tau\}.
 \end{split}
\]
这里单下标 \(P_h\) 表示开集，\(W_h\) 才是截取局部实体所得的平衡势，空集势取零。Dirichlet 谱均在相应开集的 \(H^1_0\) 上定义，缺项取无穷。只保留标记
\[
 Z_*=\{h\in Z:\ \lambda_2(P_h)<1+\delta
                  \ \text{或}\ \lambda_1(S_h)<1+\delta\}.
\]
则对每个足够大的**固定** \(H\)，当 \(\rho\) 足够小时
\[
 \operatorname{rank}\mathbf1_{(1-e^{-AH},\,1+e^{-AH})}
   \left(\bigoplus_{h\in Z_*}-\Delta^{\rm Dir}_{P_h}\right)\ge2 .            \tag{5}
\]
先固定 \(H\) 才取小 \(\rho\)，不要求 \(\rho\log(2+L)\) 小。两种轴向定向都取适用的常数时，违反 (5) 可排除所有实入射方向，从而在完整组装非平凡时得到[第 51 轮的零代价严格证书](index.html#39ee519d51e8aeb8)。窄窗是人工区域的谱，不能当作全空间出射极点。

**为什么峰值标记不能被删。** 对比较体的零延拓总场 \(V\) 和每个 \(|a|=1\)，取
\[
 Y=\max_{i\in\mathbb Z}\|\mathbf1_K\Re(aV)\|_{L^2(|t-i|<1/2)}.
\]
由[放大定理](../../experiments/danus/signed-runs/round54-amp/6984e29c3a22de59.md)，\(Y\) 超过任意轴长多项式，且最大段距某一标记 \(h\) 至多固定常数。声称所有这样的标记均保留。否则取 \(H_j\to\infty\) 并在每个 \(H_j\) 取任意小的反例 \(\rho_j\to0\)，平移标记到零，以 \(Y_j\) 除**完整的** \(\Re(a_j V_j)\)，记所得为 \(f_j\)。

在 \(K\) 外，场与参考场一致，[参考场局部对数幂界](../../experiments/danus/signed-runs/round54-visible/e0aa9a97975a37dc.md)保证归一化后的该部分在固定盒内消失。故固定横向半径内每个固定单位段的平方质量上极限至多一，某固定中央盒内至少有单位质量。由截断能量式取强 \(L^2_{\rm loc}\) 极限 \(v\ne0\)，在 \(|X|>R\) 上为零。在每个固定盒中 \(g_j\ge\epsilon/8\) 处的归一化质量趋零。证明如[可达性论证](../../experiments/danus/signed-runs/round54-gate/bbb93e8b4604004f.md)，先抽取截断距离函数的局部一致极限。在极限距离正的开集内，\(v\) 解自由 Helmholtz 方程。可达点的每个极限点可由长度至多 \(T\)、净空至少 \(\epsilon/16\) 的路径连到 \(|X|\ge R+1\)，故唯一延拓使 \(v\) 在这些点消失。强收敛给出质量结论。

令 \(c_j\) 为 \(g_j\le\epsilon/4\) 上取一、\(g_j\ge\epsilon/2\) 上取零的一致光滑截断。具体取 \(\mathbf1_{\{g_j<3\epsilon/8\}}\) 用半径 \(\epsilon/32\) 的磨光核卷积，利用 \(g_j\) 为 1-Lipschitz。取轴向截断 \(\psi_N\) 在 \(|t|\le N\) 为一，支于 \(|t|<2N\)，斜率 \(O(1/N)\)。

* 若 \(v\) 两种符号均非零，取 \(c_j\psi_N(f_j)_\pm\) 两试函数。固定大 \(N\) 再取大 \(j\)，二者均在 \(H^1_0(P_h)\)，范数有统一正下界，质量及能量内积都为零。能量超过平方范数的部分各为 \(\int(f_j)_\pm^2|\nabla(c_j\psi_N)|^2\)，上极限 \(O(1/N)\)。这迫使 \(\lambda_2(P_h)<1+\delta\)。
* 若 \(v\) 为单号，用 \(c_j\psi_N f_j\)，再乘上 \(1-W_h\) 的光滑函数，在值不超过 \(\tau/4\) 时取一，从 \(\tau/2\) 起取零。固定盒与人工平板边界远离，物理壁处势连续，截断留出严格间隔，故试函数属于 \(H^1_0(S_h)\)。(4) 保证额外质量损失及导数代价均趋零。这迫使 \(\lambda_1(S_h)<1+\delta\)。

两种情形都与删除该标记矛盾。

**恢复窄窗。** 对保留标记的直和重复[第 54 轮残差论证](../../experiments/danus/signed-runs/round54-shadow/3f3b7b3a6c207220.md)。若窗内至多一个模态，用一个实方程选定相位，使对应标记处的 \(c_j\psi_h\Re(aV)\) 与该实模态正交。这里 \(\psi_h\) 为轴向半高 \(H/2\) 内取一、支在半高 \(H\) 内且前二阶导一致有界的光滑截断。此相位的峰仍在保留标记。对峰处的截断场除以 \(Y\)，在固定 \(H\) 再取 \(\rho\to0\)，其范数下极限至少一。算子 \(-\Delta-1\) 的残差由两处导数给出。可达性截断项由略大的截断能量式趋零，轴向项由远标记段递推 \(P a_i\le a_{i-1}+a_{i+1}\) 迭代 \(\lfloor H/8\rfloor\) 步，\(a_i\) 为归一化隐藏平方质量。对任意固定 \(P\ge4\)，充分大 \(H\) 时，残差范数上极限至多
\(C\sqrt{H+1}(2/P)^{\lfloor H/8\rfloor/2}\)。
先选大 \(P\) 再选大 \(H\)，此量小于 \(e^{-AH}/2\)，与谱定理矛盾。全程无需被删标记处的谱投影。

特别地，若每个标记处 \(\lambda_2(P_h)\ge1+\delta\)，且
\[
 \operatorname{cap}(\overline O\cap\{|t-h|\le H+2\})
   <(1-\tau)\pi/\sqrt{1+\delta},
\]
则 \(Z_*\) 为空，不可能匹配。因为截断平衡势 \(\min(1,W_h/(1-\tau))\) 的能量除以 \(4\pi\) 等于局部容量除以 \(1-\tau\)，这由测试平衡方程、平衡测度在势为一处承载得到。第 3 节等容量估计控制 \(S_h\) 的体积，再用 Faber–Krahn 即可。

[审稿事实 df65db3bea2d9d0e](../../experiments/danus/signed-runs/round56-rigid-filter/df65db3bea2d9d0e.md) · [核验 06c68b39ef371fc3](../../experiments/danus/signed-runs/round56-rigid-filter/verification.json)

## 7　几何对照：任意多个精确共振都可被滤掉

这里给出实际光滑严格嵌套的几何，说明筛选与未筛选窄窗的区别。它们不产生同测，也没有声称其他判据都无法排除。

取 \(B=6,C=2,J=12\)，参考核心为半径四的球。取 \(T=R+20,\delta=1/10,\tau=1/2\)。对充分小的固定 \(\epsilon\)、充分大的固定 \(H\ge10\)、任意 \(N\ge3\) 个标记及充分小的 \(\rho\)，可以同时做到
\[
 \lambda_1(P_h)=1,\qquad\lambda_2(P_h)\ge1.1,\qquad
 \operatorname{cap}(\overline O\cap\{|t-h|\le H+2\})<1
 \quad(h\in Z).
\]
旧窄窗包含 \(N\) 个精确模态，(5) 却不保留任何标记。

**局部几何。** 先在零高度作无限模型。从轴向开圆柱 \(|X|<a\) 出发，\(0<a<\epsilon\)。在单位球面取避开两极的有限 \(\epsilon/20\) 网 \(\omega_i\)。在每个网点放互不相交的光滑角向凸起函数 \(\psi_i\)，取值在 \([0,1]\)，中心为一。圆柱沿 \(\omega\) 的径向长度为 \(f=a/|\omega_{\rm trans}|\)，两极取无穷。把 \(a\) 取到所有凸起支撑上 \(f<1\)，并令
\[
 f_r=f+\sum_i\psi_i(r-f),\qquad 3\le r\le7/2 .
\]
得到光滑星形开集 \(O_r\)。它只在半径 \(r\) 内增添极细的辐条，沿各网点方向达到 \(r\)。在固定 \(|t|\le H+2\) 中，缩小 \(a\) 和凸起支撑即可使闭体容量一致任意小。因为它被包在有限条线段的任意小邻域，线段的零容量可用半径 \(\eta^2,\eta\) 之间的横向对数截断与轴向紧支截断乘积验证，能量趋零。

此时 \(P_h\) 在局部坐标下恰为
\[
 \{|t|<H,\ \operatorname{dist}(x,\overline O_r)<\epsilon\}
 \setminus\overline O_r .
\]
若初始距离小于 \(\epsilon\)，可达性必然不足。反之，初始半径小于四时先沿原射线增至四，由星形性距闭体不减。接着或在原先半径已达四时直接保持高度向横向外走到 \(|X|\ge R+1\)。距辐条至少 \(4-7/2\)，距轴柱不减，路径长至多 \(4+R+1\)。该证明也适用于远处才有其他标记及端帽的实际几何。

**两个端点与连续调谐。** 由网点间距，
\[
 B_r\setminus\overline O_r\ \subset\ P_h\
 \subset\ B_{r+\epsilon}\cup\{|X|<a+\epsilon\}.
\]
于是小 \(\epsilon\) 时，\(r=3\) 有 \(\lambda_1(P_h)>1\)，全参数区间有 \(\lambda_2(P_h)\ge1.1\)，对 \(H\ge10\) 一致。否则取 \(\epsilon\to0\) 及一或两个归一正交的低模态，作全空间零延拓。在球 \(B_{r+\epsilon}\) 外，每个单位格中薄柱所占体积 \(O(\epsilon^2)\)，由格上 Sobolev 及 Hölder，格内该部分平方质量至多 \(C\epsilon^{4/3}\) 乘格上平方 \(H^1\) 范数。求和并取局部紧极限，得到强全空间 \(L^2\) 收敛，极限试验空间在相应极限球的 \(H^1_0\) 中。于是与 \(\lambda_1(B_3)=\pi^2/9>1\) 或 \(\lambda_2(B_{7/2})\ge(2^{1/3}\pi/(7/2))^2>1.1\) 矛盾。后者可对第二模态的两符号分别用 Faber–Krahn。

当 \(r=7/2\)，球内有光滑紧支试函数商小于一。取 \(a\) 和凸起支撑充分小，再用小能量截断避开辐条及轴柱，商仍小于一。所需的局部 \(L^2\) 截断误差由全空间齐次 Sobolev 控制。

固定 \(a,H\) 和凸起支撑，\(\lambda_1(P_h)\) 随 \(r\) 连续。径向公式给出闭模型的 Hausdorff 连续性及距离函数的一致连续变化。外偏移集 \(\{\operatorname{dist}<\epsilon\}\) 有局部 Lipschitz 边界，理由是闭偏移集绕 \(B_\epsilon\) 的任一点作严格收缩均进入开偏移集。将一点写成星形闭体点与长度至多 \(\epsilon\) 的向量之和即可看出。用 \(B_{\epsilon/2}\) 中的收缩中心，在每个边界点附近给出公共的向内短锥，反向为向外锥，故局部为 Lipschitz 图。距离恰为 \(\epsilon\) 的点外向膨胀后距离严格变大。内壁光滑且与外偏移边界有间隔，端部切面与两圆柱横交。因此极限开集 Lipschitz。内部紧支试函数给上半连续性，极限闭集外的紧集最终与变动区域不交，归一首模态的弱 \(H^1\) 极限支于极限闭集，故在极限开集的 \(H^1_0\) 中，给下半连续性。由中值定理调到 \(\lambda_1=1\)。

**拼成两个光滑体。** 整数标记相距大于 \(\max(4H+100,1/\rho,N^{16})\)，满足所需的稀疏计数。在每处复制同一局部模型，中央轴柱共用，在两端极值标记之外 \(H+10\) 以上才以光滑端帽收口。可在端部用 \(|X|^2+\psi(s)<a^2\)，其中外向轴距 \(s\le0\) 时 \(\psi=0\)，正半轴严格递增，在一以内横穿 \(a^2\)。外域由上述径向、横向逃逸路径连通。

参考体 \(D\) 用更长的半径 \(b>a\) 的轴柱与各半径四球连接。每个标记附近将 \(\max(b/|\omega_{\rm trans}|,4)\) 从上光滑化，在两者不接近处完全不变，径向误差小于 \(\rho/4\)。端帽远于比较体的端帽。所得光滑体严格包含 \(\overline O\)，外域同样连通。在核心的开 \(\rho\) 邻域外，每个宽四的轴向段只需估计半径 \(b\) 的柱段容量。先选 \(b\) 充分小，再把 \(a\) 和凸起支撑取到足够小，最后调 \(r\)，全部条件相容。

[审稿事实 df4e9e908287436d](../../experiments/danus/signed-runs/round56-rigid-gauge/df4e9e908287436d.md) · [核验 38af4e6593388cad](../../experiments/danus/signed-runs/round56-rigid-gauge/verification.json)

以上四项均为原生 Danus 的文字审稿记录，未做 Lean 内核形式化。一般固定几何仍可能有两符号同阶的隐藏峰，或有足够多的近共振由高势区域支撑。这些情形没有被 (1) 或 (5) 排除。
