# 第七十轮　两相临界刚性、静态收缩与远场实投影

[总报告](round-seventy.md) · [第 69 轮中心稳定性](round-sixty-nine-energy.md) · [双相谱窗与真实近同测](round-seventy-pressure.md) · [一般重数和回转中心](round-seventy-cauchy.md)

## 1　对象与量词

用 \(D\) 表示固定中心，\(I_n\) 表示移动参考体，\(J_n\) 表示比较体。实体是三维非空有界连通光滑域，外域连通。实验为固定在每一对上的 \(e^{ik_n d_n\cdot x}\)，\(k_n>0,\ d_n\in S^2\)，总场零 Dirichlet 迹、散射场 Sommerfeld 出射。匹配要求全观测方向复远场相同。以下必要条件均从**精确匹配**出发。用同一记号 \(U_X\) 表示延零的物理总场，\(q_X\) 是从外侧取、法向指向流体的法导。特征值按重数从 1 计。

取 \(\overline D,\overline I_n\subset B_L\)。实体屏蔽势及正测度为
\[
 V_X|_{\bar X}=1,\qquad (-\Delta+1)V_X=0\quad(x\notin\bar X),\qquad
 V_X(\infty)=0,\qquad 4\pi\mu_X=(-\Delta+1)V_X .
\]
测度包含体积项。假设
\[
 \mu_{I_n}\rightharpoonup\mu_D\quad\text{于 }\overline B_L,\qquad
 \limsup k_n^2\le\lambda_2(D).
 \tag{1}
\]
这里没有图形参数、拓扑稳定性或共同曲率界。由[物理中心稳定性](../../experiments/danus/signed-runs/round69-center/9b94add94ea1cd6c.md)，外体势强收敛于 \(H^1(\mathbb R^3)\)，沿任一收敛实验子列，其总场局部强 \(H^1\) 收敛。前四节另设 \(\overline J_n\subset I_n\)。第 5 节对球中心移除内含假设。

## 2　从谱等号到同一个衰减系数

[原生命题和完整证明](../../experiments/danus/signed-runs/round70-critical/1e1d22365b4cf6f6.md) · [核验](../../experiments/danus/signed-runs/round70-critical/verification.json)

令 \(Q_n=I_n\setminus\overline J_n\)。内体外域的逃逸路径可把任意夹层点接到外壁的连通内领圈，故 \(Q_n\) 连通。Rellich 与唯一延拓使内体总场在外壁取零，在外壁外与参考场相等。其两个实相在夹层独立，否则某一实相在整个连通外域消失，违背入射轴上的渐近。取
\[
 f_{in}=\Re(c_{in}U_{J_n})|_{Q_n},\qquad i=1,2,
\]
为这两个相位的任意实 \(L^2\) 规范正交基，补零。添上规范正基态 \(f_{0n}\)。三列 \(H^1\) 有界，取弱极限和强 \(L^2\) 极限。因 \(V_D<1\) 于外域而 \(V_{I_n}\to V_D\) 强收敛，先丢弃薄领圈可知 \(|I_n\setminus D|\to0\)。三列极限属于 \(H^1_0(D)\)，仍正交规范，任一组合的 Rayleigh 商不超过极限 \(k^2\)。故
\[
 k_n^2\longrightarrow\lambda_3(D)=\lambda_2(D).
\]

**分离基态是必要步骤。** 若沿子列 \(\lambda_1(Q_n)\to k^2\)，在三列极限中取正交于 \(D\) 基态的非零组合 \(e\)，由变分等号它是第二本征函数。记对应组合为 \(e_n\)。对任一列 \(v_n\) 在夹层以 \((e_n^2+v_n^2)^{1/2}\) 测试基态下界，得到
\[
 \int_{Q_n}\frac{|e_n\nabla v_n-v_n\nabla e_n|^2}{e_n^2+v_n^2}\to0
\]
（分母为零时取零）。故 \(e\nabla v-v\nabla e=0\)。每个极限列在 \(e\) 的每个节域上都是其常数倍。第二本征函数只有两个节域，即便特征值有重数，若存在第三个，可将前两个截断作与基态正交的组合，用变分等号和内点唯一延拓得到矛盾。零集零体积，三列独立不可能。由此
\(\limsup\lambda_1(Q_n)<k^2\)。任何与 \(D\) 基态正交的极限组合若含非零基态系数，能量会严格小于 \(k^2\)。于是该正交子空间恰好是两物理列。由范数收敛，
\[
 f_{in}\longrightarrow f_i \text{ 强于 }H^1,\qquad
 f_i\in\ker(-\Delta_D-k^2),\quad (f_i,f_j)=\delta_{ij},\qquad |J_n|\to0 .
\]
最后一项使用 \(f_1\) 在 \(D\) 几乎处处非零。

**壁面符号不能在取极限时丢掉。** 对实模态组合 \(F_n\)，延零的 \((\Delta+k_n^2)(F_n)_+\) 是正测度，支配夹层壁上的 \((-\partial_{\nu_Q}F_n)_+dS\)。可用内侧正部凸截断得正性，再用在零处导数趋一、值为零的光滑凸近似得有符号下界，两者合并。对两种符号取包围球上的固定截断，给外壁法导一致总变差界。若 \(c_{in}\) 无界，除以其模再取极限，由[物理压力收敛](../../experiments/danus/signed-runs/round69-overlap/348db8446d16d062.md)将得到 \(q_D\) 一个非平凡实相整壁为零，不可能。

令 \(c_{in}\to c_i,\ d_n\to d\)。对同一实向量 \(a\) 作组合，记 \(F=\sum a_i f_i,\ c=\sum a_i c_i\)。极限正部测度在壁上的限制等于 \((-\partial_\nu F)_+dS\)，可沿法向用薄层截断求得，导数为零的点也适用。先在每个 \(n\) 只保留外壁正测度下界再取极限，允许两壁极限重合。对正负两种组合得到 \(\Re(cq_D)\) 位于零和 \(\partial_\nu F\) 之间。先取有理向量，再稠密延伸。这给出**同一个**可测系数
\[
 \big(\Re(c_1 q_D),\Re(c_2 q_D)\big)=\beta\big(\partial_\nu f_1,\partial_\nu f_2\big),
 \qquad 0\le\beta\le1 .
 \tag{2}
\]
若 \(a\mapsto\sum a_i c_i\) 秩一，某一非零组合对应零系数。在另一组合压力非零的开片上 \(\beta>0\) 几乎处处，故前一组合的 Cauchy 数据全零，矛盾。只剩秩零与秩二。此处的秩指归一化系数的**极限**，与有限样本的微分稳定空间维数不同。

## 3　屏蔽、跳跃与径向相切片

[屏蔽证明](../../experiments/danus/signed-runs/round70-screen/8199038135a27bfb.md) · [膨胀引理](../../experiments/danus/signed-runs/round70-dilation/11e4343a1cdfa640.md)

取 \(V_{J_n}\rightharpoonup V\) 于 \(H^1\)。有界性来自 \(\|V_X\|_{H^1}^2=4\pi\mu_X(1)\) 和包围球的固定截断。记 \(\eta=(-\Delta+1)V\)。用强收敛的 \(1-V_{I_n}\) 与 \(f_{in}\) 各乘光滑截断测试内体测度，得
\[
 \operatorname{supp}\eta\subset\bar D,\qquad
 \operatorname{supp}\eta\cap D\subset\{f_1=f_2=0\}.
\]
另一方面 \(f_{in}+\Re(c_{in}U_{I_n})=\Re(c_{in}U_{J_n})\) 局部强 \(H^1\) 收敛，用 \((1-V_{J_n})\phi\) 测试其方程，强弱配对后得
\[
 (1-\operatorname{Tr}V)(\partial_\nu f_i-\Re(c_i q_D))=0 .
 \tag{3}
\]
若 \(\partial D\) 实解析，则一旦静态势迹不等于一的区域有正面积，两个导数恒等式会在连通整壁成立。若系数映射有核则违反内侧 Cauchy 唯一性。若可逆，合成完整外场并粘接，减去入射波得到整空间出射解，必为零，与平面波在壁上非零矛盾。因此解析时整壁迹一，外侧 \(V=V_D\)。任一壁点都属于 \(\operatorname{supp}\eta\)，否则 \(1-V\ge0\) 在邻域内解 \((-\Delta+1)(1-V)=1\)，必严格正。

**去掉径向相切片例外。** 对任意光滑壁，设两侧 Helmholtz 解 \(F\) 都有零迹，外侧为零或完整平面波加出射波。假定其同向法导跳跃只可能在 \((x-a)\cdot\nu=0\) 处。跳跃非零的相对开集 \(P\) 上径向流保壁。升到四维，
\[
 H=e^{kt}F(x),\quad b=(a,0),\quad A=(X-b)\cdot\nabla_X,\qquad H_j=A^jH.
\]
每阶两侧调和，在 \(\bar P\times\mathbb R\) 上两侧零迹，在其补上原解本来就可调和粘接。故每阶局部 \(H^1\)，分部积分的边界项消失，得到
\(\|\chi\nabla H_j\|_2\le2\|H_j\nabla\chi\|_2\)。将同心球 \(B_R(b),B_{2R}(b)\) 之间等分 \(j+1\) 步迭代，
\[
 \|H_j\|_{H^1(B_R)}\le C_R^{j+1}j!.
\]
在每个有界参数区间上，拉回 \(H(b+e^s(X-b))\) 的各阶导数正是 \(H_j\) 的拉回。先用光滑逼近得 \(L^2\) 积分恒等式，再由下一阶本身的 \(H^1\) 连续拉回将其提升到 \(H^1\)。阶乘界给实解析轨道。若 \(P\) 非空，取其避开中心的小片，迹在小参数区间为零，故沿所有膨胀都为零，违背远处模长趋一。零外场情形在避开中心的球上从充分大的膨胀参数反推零解。跳跃处处为零时直接作全空间粘接。这一论证不要求 \(P\) 的边缘光滑。

## 4　只做有限次静态收缩即可排除的类别

[定理及证明](../../experiments/danus/signed-runs/round70-defect/b632fc89e54f968d.md) · [核验](../../experiments/danus/signed-runs/round70-defect/verification.json)

对可逆仿射变换 \(T\) 记
\[
 b(J,T)=4\pi\int(1-V_J(Tx))\,d\mu_J(x)\ge0.
\]
给定任意 \(t_l\in(0,1),\ t_l\to1\)。对任意光滑中心 \(D\) 存在 \(N,\delta>0\) 和 \(\mu_D\) 的一个弱邻域，当 \(\mu_I\) 在此邻域且 \(0<k^2\le\lambda_2(D)+\delta\) 时，任何严格内含精确匹配必须满足
\[
 \inf_{a\in\overline B_L}\max_{1\le l\le N}
 b(J,x\mapsto a+t_l(x-a))\ge\delta .
 \tag{4}
\]
特别地，星心可动且无内切球下界的星形比较体全部排除。若 \(D\) 解析，指定任一非空紧族的可逆仿射变换，线性部行列式绝对值严格小于一，则缩小邻域和常数后有 \(\inf_T b(J,T)\ge\delta\)。后者只需对族中某一个变换有小缺陷，即可排除。常数为存在性结论。

证明采用对角反设。若 \(T_n\to T\) 且 \(b(J_n,T_n)\to0\)，则
\[
 T(\operatorname{supp}\eta)\subset\{x\in\bar D:f_1(x)=f_2(x)=0\}.
\]
事实上四维次调和提升 \(e^{\sqrt{2}k_n s}f_{in}^2\) 与规范化给一致上界，平方和其一阶导在夹层壁都为零。比较 \((-\Delta+1)(\pm f_{in})\le C\) 及 \(1-V_{J_n}\) 得
\(|f_{in}|\le C(1-V_{J_n})\)，且 \(0\le1-V_{I_n}\le1-V_{J_n}\)。两种强收敛函数拉回后乘截断，与内侧测度的配对都趋零，得所称支撑约束。

对每个固定收缩比应用约束。若 \((p-a)\cdot\nu<0\)，靠近一的收缩把 \(p\) 送到外侧。若为正且 \(\partial_\nu f_1(p)\ne0\)，则送到内部非零点。两者均迫使 \(p\notin\operatorname{supp}\eta\)，由 (3) 得导数相等。Cauchy 唯一性和连续性补足正区域，最后用第 3 节膨胀引理。系数有核时取零外场组合，反之合成完整复平面波。

解析时 \(T(\partial D)\subset\bar D\)，且两模在那里为零。从外域连通性沿逃逸路径可知 \(TD\subset D\)。两模在 \(TD\) 上独立。取其非零组合补零后与 \(D\) 基态正交，Rayleigh 商等于第二特征值，故为 \(D\) 本征函数。但 \(|TD|<|D|\)，该组合在 \(D\) 中有开零集，矛盾。

## 5　球形中心的完整临界极限

[球形临界定理](../../experiments/danus/signed-runs/round70-sphere/fa72337437eacbb6.md) · [核验](../../experiments/danus/signed-runs/round70-sphere/verification.json)

令 \(D=B_R(0)\)，\(\alpha\) 为 \(j_1\) 的首个正零点，约 \(4.493409\)。仍取 (1)，允许每个 \(J_n\ne I_n\) 任意大小和位置。若有精确匹配，则最终 \(\bar J_n\subset I_n\)。并且
\[
 \begin{split}
 k_nR&\to\alpha,\quad |J_n|\to0,\\
 \inf_{|c|=1}\|\Re(cU_{J_n})\|_{L^2(Q_n)}&\longrightarrow\infty,\\
 V_{J_n}&\longrightarrow S\quad\text{强于 }H^1(\mathbb R^3),\\
 4\pi\mu_{J_n}&\rightharpoonup(1+\coth R)dS_{\partial D},\\
 S(r)&=\begin{cases}R\sinh r/(r\sinh R)&r<R,\\
                    R e^{R-r}/r&r\ge R .
       \end{cases}
 \end{split}
 \tag{5}
\]
在 \(r=0\) 取连续值。这里的内体极限对应**球面**。外体则对应实心球，内侧势恒为一。

**如何排除伸出部分。** 假如比较体伸出，从其内部位于 \(I_n\) 外侧的非零点走向无穷远，最后接触 \(J_n\) 必因公共外场为零。因此该点属于 \(U_{I_n}\) 的有界非零分支 \(W_n\)，这些分支位于统一球内。[前一轮的截断证明](../../experiments/danus/signed-runs/round69-cubic/5d414262197252ae.md)给出 \(1_{W_n}U_{I_n}\in H^1_0(W_n)\) 和 Rayleigh 商 \(k_n^2\)。故频率不趋零。按 \(L^2\) 规范化后有非零强 \(L^2\) 极限。用规范化列乘光滑截断测试 \(4\pi\mu_{I_n}\)，因 \(V_{I_n}\) 强收敛，极限在 \(D\) 内为零。规范化前的范数不可能趋零，否则在外域极限总场非零的几乎每一点，规范化截断若有有限极限只能为零。于是未规范化子列极限 \(z\ne0\)。它在极限球外非零集上满足 \(z/U_D\) 为局部 \(H^1\) 的示性函数，在每个分支常值。由[球的复零集结果](index.html#63a027711898835a)，球外实零集至多是可数条圆和点，不割断三维外域。该示性函数在远端为零，矛盾。最后用[内含匹配严格分离](index.html#2eaf68c70e7b4b0e)。

**为何两相都要发散。** 球的第二特征空间是 \(j_1(\alpha r/R)\) 乘一次球谐。径向下一零点 \(2\pi>\alpha\)，更高角阶由角能量严格抬升。独立两列的壁导数为 \(Ax\)，\(A\) 为秩二实矩阵。若系数秩二，(2) 左侧在一条非极、非赤道纬圈上为固定非零向量。相对这个向量的行列式连续，从几乎处处为零得到整圈为零。于是 \(A\) 有非平凡行组合在整圈为零，违背该圈线性张成三维。故 \(c_{1n},c_{2n}\to0\)。任一单位相位在实规范基中的系数向量长度至少是
\((|c_{1n}|^2+|c_{2n}|^2)^{-1/2}\)。该下界允许最小相位随 \(n\) 改变。更一般的方位阶分析见[回转中心](round-seventy-cauchy.md)。

**确定内部势。** 两个极限模态在球中共同为零的点组成一条直径。正 \(H^{-1}\) 测度不在其上带电。取轴向固定截断，横向半径 \(h^2\) 内为一，至 \(h\) 对数下降到零，能量 \(O(1/|\log h|)\)，再光滑化。由第 3 节，\(V\) 两侧解齐次方程、球面迹为一，故等于 (5) 的 \(S\)。内外法导之差为 \(1+\coth R\)。总质量收敛即范数平方收敛，从而升级到强 \(H^1\)。

因此对任意给定正的内体体积下界，或者任意有限的单个实相范数上界，均有依该界而定的参考体弱邻域和 \(\delta>0\)，在 \(0<k^2\le\lambda_2(D)+\delta\) 内排除这类任意比较。对第 4 节的静态检验同理，先由上述论证在小邻域中强制严格内含，再应用静态排除。不得把依赖所给界的邻域换成对所有界统一的邻域。

## 6　单个实投影的远场高阶检验

[原生命题](../../experiments/danus/signed-runs/round70-quadrature/77158f5ae91bd9a4.md) · [核验](../../experiments/danus/signed-runs/round70-quadrature/verification.json)

回到任意实解析中心 \(D\) 和严格嵌套，保留 (1)。在球形中心仍允许任意不同的比较体。写 \(A_n\) 为共同散射远幅，归一化为 \(e^{ik_nr}A_n/r\)。固定 \(a\in\mathbb R^3\) 及 \(0<s<\max_{\bar D}|x-a|\)，在实规范球谐基中取 \(e^{ik_na\cdot\omega}A_n(\omega)\) 的系数 \(A_{n,lm}\)。则
\[
 \inf_{|c|=1}\sup_{\substack{l\ge1\\ |m|\le l}}
 \frac{(2l-1)!!}{(k_n s)^l}
       |\Re(c\,i^{l+2}A_{n,lm})|\ \longrightarrow\infty .
 \tag{6}
\]
允许上确界为无穷。固定任意有限上界，得到相应邻域与略超第二特征值的频带排除。每次实验只选择一个实投影，全体角阶共用它。不能把 (6) 换成统一的有限阶测试。沿临界序列，每个固定有限阶都受外体远场稳定性控制。

若 (6) 不成立，取共同单位相位 \(c_n\to c\)。写 \(r=|x-a|\)。以 \(a\) 为心，散射实投影的径向系数为
\[
 k_n\{\Re(c_n i^{l+1} A_{n,lm})j_l(k_nr)
       +\Re(c_n i^{l+2} A_{n,lm})y_l(k_nr)\}.
\]
正平移相位来自 \(|a+r\omega|=r+a\cdot\omega+o(1)\)。由[球 Bessel 幂级数](https://dlmf.nist.gov/10.53)，正实紧区间内有
\(|j_l(z)|\le C z^l/(2l+1)!!,\ |y_l(z)|\le C(2l-1)!! z^{-l-1}\)。
第一项由远场有界控制，第二项在每个 \(r>s\) 的紧环内按 \((s/r)^l\) 衰减。因此加上实投影入射波后，可延为 \(r>s\) 的自由解 \(H_n\)，局部 \(L^2\) 有界，内点估计给子列局部 \(C^1\) 极限。这里没有把形式延拓在隐藏区域的取值直接认作真实场。

极限在 \(r>s\) 且位于中心外侧的无界分支上等于 \(\Re(cU_D)\)。从最远点可沿径向逃逸，故该分支接触一张开壁片。实相法导不能在整片消失。取正则点及小柱，使一个定向导数在闭柱严格为正，上下底异号。最终 \(H_n\) 只有一张零图，把柱分成连通上下两室。

需证明上室确实接到真实外场。取极限无界分支中从远处到上室小球的一条固定折线及紧含其中的小平移管。在管内 \(V_D\le1-\epsilon\)。将每段上 \(V_{I_n}-V_D\) 的一维 \(H^1\) 范数平方对小平移积分，Fubini 和强收敛给 \(o(1)\)。有限段用同一平移，由一维嵌入可选出整条路径满足 \(V_{I_n}<1\)，故避开两个实体。由此在上室一点附近 \(H_n\) 等于两个真实投影。上室内沿路首次触壁会出现零，所以整室都在两个外域中。

由第 3 节，柱中最终有 \(J_n\) 的内点。若零图有一点在某实体的外域，就能从上室通过该点邻域延到下室，负号又迫下室全在该外域里。这排除了柱内存在该实体内点的可能。故整张零图同时在两张壁上，与严格分离矛盾。

## 7　独立反驳留下的局部限制

以下为交叉审查所得的局部纸笔推论，未单独入图。秩二时写内侧两相为 \(f_i\)，外侧相应实相为 \(g_i\)。在 \(r_1=\partial_\nu f_1\ne0,\ \partial_\nu g_1\ne0\) 的片上 \(\beta\) 光滑正。商 \(A^-=f_2/f_1,\ A^+=g_2/g_1\) 可除去共同的一阶法向因子，壁值同为 \(A=r_2/r_1\)。两侧法向一阶导都为零。由
\(2\nabla f_1\cdot\nabla A^-+f_1\Delta A^-=0\)
作一次法向微分，利用壁上 \(\nabla f_1=r_1\nu\)，得
\(3\partial_{\nu\nu}A^-=-\Delta_\Gamma A-2\nabla_\Gamma\log|r_1|\cdot\nabla_\Gamma A\)。
外侧替换 \(r_1\) 为 \(\beta r_1\)，故
\[
 \partial_{\nu\nu}A^+-\partial_{\nu\nu}A^-
      =-\tfrac23\nabla_\Gamma\log\beta\cdot\nabla_\Gamma A .
\]
这不能推出壁实解析。取非解析光滑平面弧乘开线段的柱面片。在弧两侧小域上解 \((\Delta_2+k^2-\lambda^2)w^\pm=0\)，\(0<\lambda<k\)，弧上零值，余边给非负非零光滑数据，缩小至首特征值超过 \(k^2\)。极值原理及 Hopf 引理给弧内点非零法导。两侧分别取 \(w^-(\cos\lambda z,\sin\lambda z)\)、\(-\delta w^+(\cos\lambda z,\sin\lambda z)\)。在较小紧片上缩小 \(\delta>0\) 即有 (2) 且 \(0<\beta<1\)，共同商甚至光滑穿壁。此模型缺少完整封闭壁、第二特征值和出射平面波激发，不能否定全局刚性。
