# 第七十三轮　一般屏蔽极限的可达区、差室与共同有效势

[真实中心的定量排除](../../experiments/danus/signed-runs/round73-inject/e3875e8143e5c343.md) · [临界屏蔽反例检验](round-seventy-three-counter.md) · [第 72 轮差室](round-seventy-two-cross.md)

## 1　哪些不可达区域能保留同测

固定 \(L,K>0\)。在三维取任意两列不同的光滑有界连通声软体 \(X_{1,n},X_{2,n}\Subset B_L\)，各自外域连通。每次实验只用同一束 \(e^{ik_n d_n\cdot x}\)，\(0<k_n\le K\)，\(d_n\in S^2\) 可变。假设两体散射场都出射，完整复远场相同。两体无需相交、相离或嵌套，也无统一边界正则常数。

令 \(V_X=1\) 于闭实体，外部解 \((-\Delta+1)V_X=0\) 且衰减。考虑包括实体体项的测度
\[
 4\pi\mu_X=(-\Delta+1)V_X.
\]
设两列测度在 \(\overline B_L\) 上弱收敛到同一 \(\mu\)。不要求该测度来自一个实体。写
\[
 (-\Delta+1)V=4\pi\mu,\qquad V\in H^1(\mathbb R^3),\qquad w=1-V.
\]
最大值原理和壁上的法导跳跃给 \(0\le V_X\le1,\ \mu_X\ge0\)。测试势自身得到 \(\|V_X\|_{H^1}^2=4\pi\mu_X(\mathbb R^3)\)。因而两列势都弱收敛于 \(V\)，在局部 \(L^2\) 强收敛，\(0\le w\le1\)。不使用全局梯度强收敛。

**结论。** 若上列同测成立，最终两体必须各自有一部分伸到另一体之外，且共同外域的有界口袋总体积有一致正下界。令 \(W\) 为 \(w\) 的最大有界分量，即支在 \(\overline B_L\) 的最大 \(H^1\) 函数，满足
\[
 0\le W\le w,\qquad W(w-W)=0\quad\text{几乎处处}.
\]
则 \(W\ne0\)。每取一个波数极限 \(k_*\)，均须有
\[
 \operatorname*{ess\,sup} W>\frac{1}{1+k_*^2}.
\]
在实测试空间 \(\mathcal T_W=\{g\in H^1:|g|\le C_g W\}\) 上，记
\[
 P(f,g)=4\pi\int\frac{fg}{w}\,d\mu ,
 \qquad A(f,g)=\int\nabla f\cdot\nabla g ,
\]
商在 \(w=0\) 处取零。必须有一个三维子空间满足 \(A(f,f)+P(f,f)\le k_*^2\|f\|_2^2\)。第 4 节进一步给出三列共用的局部有效势，特别包含两个同一本征值 \(k_*^2\) 的独立实模态。

这些都是弱邻域排除条件。若在某个中心可排除所有 \(0\le k_*\le K\) 的必要条件，就有该中心的一个共同弱邻域，且在其中任意两体、所有 \(0<k\le K\)、所有实方向下均唯一。否则在逐渐缩小的邻域内取反例序列即可矛盾，因紧球上有界质量的非负测度弱拓扑可度量。若只知两列测度之差趋零，可用固定截断测试和能量恒等式得质量一致有界，再抽共同中心。不同的共同中心仍须分别检查。若两体始终有序，已无须任何中心检查。

## 2　物理差室与静态分割

令 \(E_n\) 为共同外域中两总场恒等的所有连通分量之并。Rellich 引理与唯一延拓使它包含无界分量。取
\[
 D_n=\mathbb R^3\setminus\overline E_n,\qquad Q_{i,n}=D_n\setminus\overline X_{i,n}.
\]
不同实体至少有一侧 \(Q_{i,n}\) 非空。取子列固定侧别 \(i\) 和波数极限，在 \(Q_{i,n}\) 任取一个分量 \(C_n\)。按[差室引理](../../experiments/danus/signed-runs/round72-cross-one/80e493dedd6a67ce.md)，总场 \(U_i\) 在这分量的边界取零。在本体外的边界点可从 \(E_n\) 逼近，另一壁的零迹便给出本侧零值。实虚两相若相关，延拓到无穷远后与单束入射相矛盾。对正负部在正阈值截断得到紧支近似，故这两个实相都在 \(H^1_0(C_n)\)，无需差室边缘正则。取其实正交归一基，再添正基态，记为 \(u_{1,n},u_{2,n},u_{0,n}\)，相应本征值为 \(\lambda_{1,n}=\lambda_{2,n}=k_n^2>\lambda_{0,n}\)。这里的下标只标列。零延拓后取子列，三列均弱 \(H^1\)、强 \(L^2\) 且几乎处处趋于 \(f_j\)，保持正交归一。

任一单位列 \(u\) 的本征值为 \(\lambda\)。用非负紧支测试乘 \(u/\sqrt{u^2+\epsilon^2}\)，丢去非负项后令 \(\epsilon\downarrow0\)，得全空间分布不等式
\[
 (-\Delta+1)|u|\le(1+\lambda)|u|.
\]
与核 \(e^{-|x|}/(4\pi |x|)\in L^2(\mathbb R^3)\) 的卷积比较，先得 \(\|u\|_\infty\le C_K\)。在 \(X_{i,n}\) 外，\(w_{i,n}=1-V_{X_{i,n}}\) 解 \((-\Delta+1)w_{i,n}=1\)。再用正部测试比较得
\[
 |u|\le C'_K w_{i,n}.
\]
因此 \(|f_j|\le C'_K w\)。

置 \(m_n=\min(w_{1,n},w_{2,n})\)， \(F_n=m_n\mathbf1_{\mathbb R^3\setminus E_n}\)。每次实验中 \(m_n\) 局部 Lipschitz 且于 \(\partial E_n\) 为零，沿线段取第一个边界点即可看出 \(F_n\) 仍局部 Lipschitz。其梯度范数受两势控制，支在固定球中。沿子列有 \(F_n\rightharpoonup F\) 于 \(H^1\) 且局部强 \(L^2\) 并几乎处处收敛。于是 \(0\le F\le w,\ F(w-F)=0\)，而 \(f_j(w-F)=0\)，故 \(|f_j|\le C'_K F\)。特别 \(F\not\equiv0\)。由于 \(0\le F_n\le1\)，且只可能在共同外域有界口袋上非零，这些口袋的总体积不能有趋零子列。若有序，共同外域即较大实体外域，无此口袋，故也不可能有有序子列。

最大分量 \(W\) 存在。所有候选函数的有限最大值仍是候选，其梯度在正集上等于 \(\nabla w\)，其余为零。最大化积分并对序列取逐项累计最大值，由 \(H^1\) 有界和单调收敛得到最大者。否则同遗漏的分量再取最大值会增加积分。

### 扩散代价的来源

以下均取 \(H^{-1}\) 对 \(H^1\) 的自然配对。因 \(\mu\ge0\) 且 \(\mu\in H^{-1}\)，光滑 \(v\) 满足 \(\int|v|d\mu\le C\|v\|_{H^1}\)，用绝对值的光滑逼近即可。这定义了 \(H^1\) 函数的 \(L^1(\mu)\) 代表，保持正部及有界函数的乘积，后者可通过一致有界的光滑逼近和乘积法则验证。故分割与支配在 \(\mu\) 意义也成立。若 \(|f|,|g|\le Cw\) 且有界支撑，\(fg/(w+\epsilon)\to fg/w\) 强 \(H^1\)，因为微分公式中两个一次商及其乘积有界，零集上涉及的梯度几乎处处为零。

取三列的固定线性组合 \(u_n\to f\)，简记 \(w_n=w_{i,n}\)。在 \(C_n\) 用 \(v^2/w_n\) 测试静态方程，先对光滑紧支函数，再用 \(H^1_0\) 逼近及 Fatou 得
\[
 \int(|\nabla u_n|^2+u_n^2)\ge
 \int|\nabla u_n-(u_n/w_n)\nabla w_n|^2+\int u_n^2/w_n .
\]
在 \(\{w>0\}\) 上右侧向量弱 \(L^2\) 收敛，因为 \(u_n/w_n\) 有界并几乎处处收敛。故右侧可取下极限，得
\[
 (1+k_*^2)\|f\|_2^2\ge
 \int|\nabla f-(f/w)\nabla w|^2+\int f^2/w .
\]
展开并以 \(f^2/w\) 测试 \((-\Delta+1)w=1-4\pi\mu\)，即得三维谱障碍。若 \(\operatorname*{ess\,sup} F\le(1+k_*^2)^{-1}\)，非零 \(f\) 只能支在 \(w=(1+k_*^2)^{-1}\) 的水平集，且平方项消失。该集上 \(\nabla w=0\) 几乎处处，故 \(\nabla f=0\) 于全空间，和非零紧支撑矛盾。

## 3　如何从静态势精确找出最大分量

取 \(w\) 的可测代表。在球外 \(V\) 解齐次方程，不能在内点达到最大值一，故 \(w>0\)。以球外为 \(E_0'\)，记
\[
 a(s)=\frac1{s\log(e/s)}\quad (0<s\le1),\qquad a(0)=+\infty.
\]
若 \(\int_0^1 a(w(x+t(y-x)))\,dt<\infty\)，称这条线段通过检验。递推取 \(E_{j+1}'\) 为 \(E_j'\) 加上所有 \(w(x)>0\) 且有正三维测度的 \(y\in E_j'\) 与之通过线段检验的点 \(x\)。则
\[
 R=\{w>0\}\setminus\bigcup_{j=0}^\infty E_j',\qquad W=w\mathbf1_R\quad\text{几乎处处}.
\]
这里始终使用正测度的接续点，不能偷换为某条指定的一维路径。

先证明几乎每对端点通过检验等价于沿线段的 \(w\) 本质下界正。测试 \((-\Delta+1)w=1-4\pi\mu\) 于 \((t-w)_+\) 得
\[
 \int_{0<w<t}|\nabla w|^2\le4\pi t\,\mu(\mathbb R^3).
\]
测试有紧支撑，因为 \(V\) 在球外由局部估计与全局 \(H^1\) 有限而趋零。按 \(2^{-j-1}<w<2^{-j}\) 求和得
\[
 \int_{2^{-N}<w<1/2}a(w)|\nabla w|^2\le C(1+\log N).
\]
在任意固定大球中对二端点平均，沿线段的一维截断能量也有同阶上界。确实线段长有界，参数 \(t\le1/2\) 时固定 \(y\) 并对 \(x\) 作仿射换元，其余交换 \(x,y\)。由 Sobolev 函数沿几乎每条线的绝对连续性，若一条如此选取的线段接触零值又达到 \(0<b<1/2\)，则截断能量乘整段的代价至少为
\[
 \left(\int_{2^{-N}}^b a(s)\,ds\right)^2\sim(\log N)^2.
\]
这是对截断原函数积分后用 Cauchy–Schwarz。平均上界和 Fatou 给出几乎每条线段的截断能量除以 \((\log N)^2\) 下极限为零，故此类接触时的代价无穷。始终为零时亦然。反向显然。

对任何分量 \(F\)，沿几乎每条通过的线段，\(F/w\) 连续且只取 \(0,1\)，故标签恒定。用 Fubini 迭代得 \(F\) 在每个 \(E_j'\) 几乎处处为零。反过来，按构造，几乎每对通过检验的端点对 \(R\) 的归属相同。改用 \(y=x+r\theta\) 的极坐标并将 \(x\) 分解为平行 \(\theta\) 的线参数和横向参数。几乎每一方向、几乎每条平行线上，连续代表的每个正区间内几乎每对点标签相同。于是 \(w\mathbf1_R\) 沿线段的绝对连续代表由保留或删除整个正区间得到，导数是原导数乘 \(\mathbf1_R\)。完整经过的区间两端值均为零，故即使有可数无穷个区间，对导数积分也得到这一断言。取三个独立的好方向测试分布导数，即得 \(H^1_{\mathrm{loc}}\) 正则性。它在球外为零，因而确是最大分量。

**对数次数不能任意提高。** 取 \(0<b<L\)，在 \(r<b\) 令 \(V=(b/r)\sinh r/\sinh b\)，球外令 \(V=(b/r)e^{b-r}\)。这是真实静态势的弱极限，可用球层
\[
 ((r-b)/\epsilon)^2+\epsilon^2/(1-\theta_3)<1
\]
逼近。每个球层连通，北极缺口使外域连通，边缘在 \(r=b\) 处角导数非零。势的能量一致有界，弱极限在球面外解齐次方程，球面上除北极的任意紧片最终在实体内，故迹为一。两域唯一性给出上述极限，继而得弱测度收敛。此时 \(w\) 在球面两侧线性消失，内部是非零分量。把代价的对数次数提高到任意 \(\alpha>1\) 时，横截球面的线段均有有限代价，几乎所有内部点会被误判为可达。此例只检验路径条件，真实近同测模型见[同球面反例检验](round-seventy-three-counter.md)。

## 4　两个实相与基态共用同一个有效势

单独的能量不等式会遗漏相位之间的相容性。以下证明存在**同一个** \(\mu\)-可测函数 \(0\le a\le1\)，使三列对每个 \(g\in\mathcal T_W\) 同时满足
\[
 A(f_j,g)+4\pi\int(1+a)\frac{f_j g}{w}\,d\mu
     =\lambda_j\int f_jg,\qquad
 0\le\lambda_0\le\lambda_1=\lambda_2=k_*^2 .
 \tag{1}
\]
这里 \(\lambda_j=\lim\lambda_{j,n}\)，\(f_0\ge0\)。未证明极限正列必须对应单重最低特征值。

取任意实系数 \(c_j\)，令 \(u_n=\sum_jc_j u_{j,n}\)、\(f=\sum_jc_j f_j\)、\(\ell=\sum_j c_j\lambda_j f_j\)，定义
\[
 R_c(g)=\int\ell g-A(f,g)-P(f,g).
\]
对紧支非负光滑权 \(\eta\)，核心局部不等式是
\[
 D_c(\eta):=R_c(f\eta)\ge0,\qquad
 |R_c(F\eta)|^2\le D_c(\eta)\,4\pi\int F\eta\,d\mu .
 \tag{2}
\]

### 4.1　梯度的弱收敛余项

固定权 \(\eta\)，用 \([s,t]\) 记
\[
 \lim_n\int\eta(\nabla s_n-\nabla s)\cdot(\nabla t_n-\nabla t).
\]
只为以下有限组序列按需取子列，结论中的量不依赖这些再抽取。对 \(s_n=u_n,F_n,w_n\) 及有界紧支 \(H^1\) 函数 \(b\)，
\[
 [s,wb]=4\pi\int \eta s b\,d\mu ,
 \tag{3}
\]
其中 \(wb\) 标记序列 \(w_n b\)。确实，\(w_n\nabla b\) 强 \(L^2\) 收敛，另一项用外域方程测试 \(\eta b s_n\)，得
\[
 \int\eta b\nabla s_n\cdot\nabla w_n
 =\int(1-w_n)\eta b s_n-\int s_n\nabla(\eta b)\cdot\nabla w_n .
\]
右侧可过极限，因为 \(s_n\) 一致有界并逐点几乎处处收敛。减去极限配对后即得 (3)。同样有 \([wb,wb']=4\pi\int\eta wbb'\,d\mu\)。这里的两个 \(b\) 可以不同。

两侧的 \(w_{i,n}\) 有相同对角余项 \(4\pi\int\eta w\,d\mu\)。取逐点最小、最大保留梯度平方和，再把最小者分为 \(F_n\) 与 \(m_n-F_n\) 也保留平方和。极限中的两个 \(w\) 及 \(F,w-F\) 同样满足这些等式。所有对角余项非负，故
\[
 [F,F]\le 8\pi\int\eta w\,d\mu .
 \tag{4}
\]

差室本征方程可用 \(\eta u_n,\eta F_n\) 测试。后一项可用正阈值截断验证，因为 \(F_n\) 在 \(Q_{i,n}\) 补集为零，且所选分量上的解零延拓到其余分量后仍是整个 \(Q_{i,n}\) 上的弱解。由低阶项强收敛，
\[
 [u,u]=\int\ell\eta f-A(f,\eta f),\qquad
 [u,F]=\int\ell\eta F-A(f,\eta F).
\]
现在对两列
\[
 u_n-w_n\frac f{w+\epsilon},\qquad
 F_n-w_n\frac F{w+\epsilon}
\]
取梯度余项矩阵。先固定 \(\epsilon>0\) 令 \(n\to\infty\)，再令 \(\epsilon\downarrow0\)。由 (3)、(4)，第一对角元变成 \(D_c(\eta)\)，混合元变成 \(R_c(F\eta)\)，第二对角元至多为 \(4\pi\int\eta(2w-F)\,d\mu\)，用到了 \(F^2/w=F\)。半正定性给 (2) 的初版，末项中暂用 \(2w-F\)。

把权换成 \(\eta F/(w+\delta)\)。固定 \(\delta>0\) 时权是有界非负 \(H^1\) 函数，上面各步仍成立，因为权的梯度只乘一致有界且几乎处处收敛的因子。令 \(\delta\downarrow0\)，用第 2 节的商极限、\(|f|\le C F\) 及 \(F(2w-F)/w=F\)，得到准确的 (2)。

### 4.2　同一个局部乘子

令 \(\nu=4\pi F\mu\)。\(D_c\) 是紧支正分布，因而是有限测度。由 (2)，\(R_c(F\eta)\) 也定义有符号测度，且相对于 \(\nu\) 绝对连续。具体可对带符号的光滑 \(\eta\) 取正负部作光滑逼近，再用两项 Cauchy–Schwarz，得到右侧两因子的权都换成 \(|\eta|\) 的估计。由一致范数控制和测度正则性，不等式延及 Borel 集。记密度为 \(r_c\)，对三基列选择代表后线性组合。

对任意 \(|g|\le C F\) 的 \(H^1\) 函数，取 \(\eta=g/(w+\epsilon)\)。固定 \(\epsilon\) 后可用一致有界的光滑逼近，在 Lebesgue 测度和 \(\mu\) 下分别几乎处处收敛，且 \(F\eta\) 的乘积在 \(H^1\) 收敛。再令 \(\epsilon\downarrow0\)，得到
\[
 R_c(g)=\int(g/F)r_c\,d\nu,\qquad D_c=(f/F)r_c\,\nu .
\]
由 (2) 的集合版本，
\[
 |r_c|^2\le (f/F)r_c\qquad \nu\text{-几乎处处}.
\]
先取有理系数的可数交集，再连续延及所有实系数。在每个这样的点，线性泛函 \(c\mapsto r_c\) 消灭 \(c\mapsto f/F\) 的核，且比例在 \([0,1]\) 内。取首个非零坐标求比即可得到可测 \(a\)，全零时及 \(\{F=0\}\) 上取零。于是对所有被 \(F\) 支配的测试，(1) 同时成立。

最后给任意 \(g\in\mathcal T_W\)，以 \(gF/w\) 代替 \(g\)。余项与 \(F\) 在体积和 \(\mu\) 意义下均不交，梯度因 Sobolev 局部性也与 \(\nabla f_j\) 几乎处处正交。因此 (1) 对最大分量的全部测试成立。

## 5　可排除的极限和边界

下列为上述结论的应用，未另做独立审查。

* 若 \(\|V\|_\infty<1\)，从 \(w\) 的正下界即知 \(W=0\)，无需限制扩散密度变化率。更一般地，若 \(1/[w\log(e/w)]\) 局部可积，则几乎每对端点的线段代价有限，也有 \(W=0\)。这些条件均只涉及共同中心。实际光滑实体中心有 \(w=0\) 的内部，须改用其连通外域上的局部正下界来证明 \(W=0\)。
* 若 \(4\pi\mu(\mathbb R^3)=\|V\|_{H^1}^2\)，则 \(w=0\) 在 \(\mu\) 意义下几乎处处成立。所有测度项消失，(1) 凭连续性延及 \(\mathcal T_W\) 的 \(H^1\) 闭包。因此每个允许的极限波数平方都必须是真正的多重 Dirichlet 特征值。对第 3 节的球面极限，\(W=w\mathbf1_{B_b}\)，这个闭包正是 \(H^1_0(B_b)\)，因为包含内部紧支光滑函数且其元素支于闭球。故在避开球内多重谱的任意紧波数区间，都存在共同弱邻域内的全方向唯一性。此结论未覆盖[近同测构造](round-seventy-three-counter.md)选取的球内第二特征频率。
* 设原始 \(P(g,g)\le M\|g\|_2^2\) 在 \(\mathcal T_W\) 上成立。在其 \(L^2\) 闭包上令 \(H\) 为闭包形式 \(A+P\) 的自伴算子，形式域为 \(\mathcal T_W\) 的 \(H^1\) 闭包。它有紧预解式。附加项 \(4\pi\int a fg/w\,d\mu\) 延伸为 \(0\le B\le M\) 的有界算子。两相空间任意 \(f\) 满足 \((H+B)f=k_*^2 f\)，于是 \(\|(H-k_*^2+M/2)f\|_2\le(M/2)\|f\|_2\)。谱投影到 \([k_*^2-M,k_*^2]\) 必至少二维，否则取该空间里投影为零的非零向量即矛盾。这里没有假定两算子交换。
* 一个简便的体积检验也可直接使用。设 \(C_3\) 为 \(\|u\|_6\le C_3\|\nabla u\|_2\) 的常数。由任一单位列及 Hölder，\(|\{F>0\}|\ge(C_3 K)^{-3}\)。对 \(\min(F,t)\) 用 \(\|u\|_{3/2}\le C_1\|\nabla u\|_1\)，再用第 3 节水平层能量上界，得
\[
 \liminf_{t\downarrow0}\frac{|\{0<w<t\}\cap B_L|}{t}
 \ \ge\ \frac{1}{4\pi C_1^2(C_3 K)^4\mu(\mathbb R^3)} .
\]
  此式用于非零 \(\mu\)，零测度的 \(w\equiv1\) 已直接排除。

这些障碍均为同测的必要条件。特别地，某个薄屏确实可以留下有界分量和二重谱，未由此构造精确同测的光滑障碍物，也未证明一般光滑体唯一性。

## 6　验证记录

* 分割与低谱代价已由 Danus 独立 AI 文字审查。[事实 197dc4afbbf9d865](../../experiments/danus/signed-runs/round73-fine/197dc4afbbf9d865.md)和[核验 a490a81341ef75d3](../../experiments/danus/signed-runs/round73-fine/verification.json)均已入图。初次文字审查正确，但存储服务返回 HTTP 500，保留[首次错误回执](../../experiments/danus/signed-runs/round73-fine/gateway-error/receipt.json)。
* [最大分量的线段检验与对数尖锐性](../../experiments/danus/signed-runs/round73-fine-path/proposal.json)的[首次文字审查](../../experiments/danus/signed-runs/round73-fine-path/gateway-error/verification.json)和[再次文字审查](../../experiments/danus/signed-runs/round73-fine-path/gateway-error-2/verification.json)均判断正确。两次网关均返回 HTTP 500，**没有入图**，无事实编号。见[第一次错误回执](../../experiments/danus/signed-runs/round73-fine-path/gateway-error/receipt.json)和[第二次错误回执](../../experiments/danus/signed-runs/round73-fine-path/gateway-error-2/receipt.json)。
* 共同有效势已由 Danus 独立 AI 文字审查并入图，见[事实 2be4eed9c676abca](../../experiments/danus/signed-runs/round73-fine-law/2be4eed9c676abca.md)及[核验 e4b645efbd29bb12](../../experiments/danus/signed-runs/round73-fine-law/verification.json)。这一证明用最大化积分建立最大分量，不依赖未入图的线段检验。
* 以上三项未做 Lean 内核验证。第 5 节为纸面推论，不包含额外实验或数值证明。
