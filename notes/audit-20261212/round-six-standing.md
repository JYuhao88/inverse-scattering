# 第六轮　单平面波的一项实相位整延拓与横向投影

[两模态辐射秩](round-five-words.md) · [复变量层势](round-five-control.md) · [修正驻波的嵌套零壁](../standing-corrected-nodes.md) · [反向原子的投影限制](../opposed-atomic-projection.md)

**结论。** 若一个真实平面波的散射远场在乘以某个固定相位后具有下述反足共轭对称性，则总场的一个实分量可以整延拓。由这个实分量在复直线上的零点，可以从一次入射的远场能量给出任何等远场候选与原障碍物之间的横向支撑函数差的严格上界。还可以把支撑函数比较加强为二维投影的包含关系。结论适用于非嵌套候选，不要求两壁都能从公共外域完整接近。

这是[第五轮的奇异辐射 Gram 矩阵](round-five-words.md)分支上的必要条件。没有证明每个单平面波都具备这种对称性，也没有排除满足全部条件的不同几何。

## 1　物理远场的相位和两道壁上的同一个整解

任取 \(k>0\)、实单位方向 \(d\in S^2\)。实体 \(D\subset\mathbb R^3\) 是非空有界连通光滑域，外域连通。入射 \(e^{ikd\cdot x}\)，总场在 \(\partial D\) 取零，散射场满足 Sommerfeld 出射条件，按 \(e^{ikr}/r\) 记远场 \(A_{\rm orig}\)。假设有实数 \(\alpha\) 使
\[
 A=e^{-i\alpha}A_{\rm orig},\qquad
 \overline{A(-\omega)}=-A(\omega)\quad(\omega\in S^2).          \tag{1}
\]
以下总场 \(U\) 和法向迹同乘这个相位。它仅用于分开总场的两个实分量，入射方向仍是给定的 \(d\)。

令 \(q=\partial_\nu U=\eta_0+i\beta\)，其中 \(\nu\) 从实体指向流体，\(\eta_0,\beta\) 为实函数。记 \(S_D\) 为核 \(e^{ik|x-y|}/(4\pi|x-y|)\) 的出射单层势，记
\[
 B_D f(\omega)=\frac1{4\pi}\int_{\partial D}e^{-ik\omega\cdot y}f(y)\,dS_y.
\]
将实体内入射和外部负散射场胶合，法向导数跳跃为 \(q\)，故外部散射场为 \(-S_Dq\)，\(A=-B_Dq\)。实密度的 \(B_D\) 像具有反足共轭对称性，故 (1) 等价于 \(B_D\eta_0=0\)。由 Rellich 和外域连通性，\(S_D\eta_0\) 在外域恒零。因此
\[
 U=e^{i(kd\cdot x-\alpha)}-i S_D\beta \quad\text{于外域}.
\]
取概率面积 \(d\mu=dS/(4\pi)\)，令 \(g=ik A=kB_D\beta\)。单层势正弦核的球面平均给
\[
 \begin{split}
 \sigma&=\int_{S^2}|g|^2d\mu
          =\frac{k^2}{4\pi}\|A_{\rm orig}\|_{L^2(dS)}^2 ,\\
 V(X)&=\cos(kd\cdot X-\alpha)+
                \int_{S^2}g(\omega)e^{ik\omega\cdot X}\,d\mu(\omega),
                \qquad X\in\mathbb C^3,\\
 V(x)&=\Re U(x)\qquad(x\text{ 在外域}).
 \end{split}                                                     \tag{2}
\]
这里 \(X\) 的点积均按双线性延拓。\(V\) 全纯、在实空间取实值，在 \(\partial D\) 上为零。沿任意平行 \(d\) 的实直线，积分项因纬度积分和 Riemann–Lebesgue 引理趋零，而余弦项持续振荡。故 \(V\) 非平凡，在任一非空开集都不恒零。

若 \(E\) 是满足同样几何条件的另一实体，且对原来的同一波数及方向两散射远场全相同，(2) 给出**完全相同**的 \(V\)。特别地，\(k^2\) 是两个实体的 Dirichlet 特征值。严格嵌套时，在内实体、夹层、外实体三处用的是同一整解的限制。不能由此断言有第二个独立的实整解。若另一个相位也能写成独立驻波加可积 Herglotz 修正，就可组合成一束旅行波加可积修正，在同一有界壁为零，与[单个旅行原子的排除](../opposed-atomic-projection.md)矛盾。

[两模态事实 a7bf8f97a992c45a](../../experiments/danus/signed-runs/round5-words/a7bf8f97a992c45a.md)中，若实方向匹配，总场的两实系数列张满实模态平面。辐射 Gram 矩阵 \(W\) 奇异即给出一个不辐射的非零实模态。将其系数归一，可把它写为总场某个相位的实部，得到 (1)。本页其余结论只使用 (1)。

## 2　整驻波的复零点有统一高度界

对 \(r\ge0\) 置
\[
 S(r)=\frac{\sinh(2r)}{2r},\qquad
 C(r)=\frac{1+\cosh(2r)}{1+S(r)},\qquad S(0)=C(0)=1 .
\]
则
\[
 \sigma>1,\qquad
 V(x+i\eta d)=0\Longrightarrow
 |\eta|\le Y,\qquad Y=\frac{C^{-1}(\sigma)}{k}.                  \tag{3}
\]
这里 \(C^{-1}\) 是实反函数。

设 \(\Phi_x=kd\cdot x-\alpha,\ m=\omega\cdot d,\ g_x=g(\omega)e^{ik\omega\cdot x}\)。由 (1)，\(\Re g_x\) 是偶函数、\(\Im g_x\) 是奇函数。取两个相反横向方向上的支撑点，\(d\) 均切于壁，故 \(V=\partial_dV=0\)。在任一这样的点 \(x\) 都有
\[
 \int\Re g_x\,d\mu=-\cos\Phi_x,\qquad
 \int m\,\Im g_x\,d\mu=-\sin\Phi_x.
\]
由 \(\int m^2d\mu=1/3\)，得 \(\sigma\ge\cos^2\Phi_x+3\sin^2\Phi_x\ge1\)。等号要求在两点的 \(g_x\) 分别为模长一的实常数。支撑点不同，两个平面波因子的比值不可能在球面恒定。故严格大于一。

由 Schwarz 共轭只需考虑 \(\eta>0\)。令 \(r=k\eta\)。复零点在 (2) 中的实虚方程是
\[
 \int (\Re g_x)\cosh(rm)d\mu=-\cos\Phi_x\cosh r,\qquad
 \int (\Im g_x)\sinh(rm)d\mu=-\sin\Phi_x\sinh r .
\]
左右两项的测试函数范数平方分别为 \((1+S(r))/2\) 与 \((S(r)-1)/2\)。因此
\[
 \sigma\ge\cos^2\Phi_x C(r)+\sin^2\Phi_x
           \frac{\cosh(2r)-1}{S(r)-1}\ge C(r).
\]
第二个不等式来自 \(\cosh(2r)>S(r)\)。又
\[
 C(r)^{-1}=\int\left(\frac{\cosh(rm)}{\cosh r}\right)^2d\mu .
\]
上式右边在 \(r\) 增大时严格递减至零，因为 \(|m|<1\) 时逐点严格递减且有界。此处左边表示数值倒数，故 \(C\) 从 \(1\) 严格递增至无穷，(3) 成立。

## 3　投影的填充包和支撑差

记 \(\pi\) 为到 \(d^\perp\) 的正交投影。对平面紧集 \(K\)，以 \(\operatorname{Fill}(K)\) 表示其补集的无界连通分支的补集。定义
\[
 \begin{split}
 K_D&=\{p\in d^\perp:\ \exists y\in\partial D,\quad
       V(p+(d\cdot y+i|p-\pi y|)d)=0\},\\
 N_D&=\{p\in d^\perp:\ \operatorname{dist}(p,\pi\overline D)\le Y\},\\
 h_D(e)&=\max_{x\in\overline D}e\cdot x\quad (e\perp d,\ |e|=1).
 \end{split}
\]
这里 \(K_D\) 是复零点与单层势源的复特征锥相遇时的横向投影。每条遇到 \(\overline D\) 的实轴向直线都遇到 \(\partial D\)，故
\(\pi\overline D\subseteq K_D\subseteq N_D\)。第二项包含来自 (3)。给出 \(K_D\) 的 \(y\) 在紧壁上，所以这两个集合都是紧集。

**投影定理。** 若 \(D,E\) 匹配且满足 (1)，则
\[
 \begin{split}
 (\pi\overline E)\setminus(\pi\overline D)
       &\subseteq\operatorname{int}\operatorname{Fill}(K_D),\\
 \pi\overline E&\subseteq\operatorname{int}\operatorname{Fill}(N_D),\\
 |h_E(e)-h_D(e)|&<Y\qquad(e\perp d,\ |e|=1).                    \tag{4}
 \end{split}
\]
交换 \(D,E\) 也成立。填充包可能有非凸边界，因此前两项保留了支撑函数不能记录的几何细节。

### 3.1　连续平方根和公共零点的紧性

取 \(P=d^\perp\setminus\operatorname{Fill}(K_D)\)。对 \(p\in P\) 和 \(V(p+zd)=0,\ z\in\mathbb C\)，所有
\[
 Q_y(p,z)=(p+zd-y)\cdot(p+zd-y),\qquad y\in\partial D
\]
均非零。否则由 \(p\notin\pi\overline D\)，实部和虚部给 \(\Re z=d\cdot y,\ |\Im z|=|p-\pi y|\)，用 \(V\) 的共轭对称性得 \(p\in K_D\)，矛盾。

只在有连续平方根 \(b(y)^2=Q_y(p,z)\) 时使用它。没有假设每个参数都存在全局选支。若存在，则参数小幅复变时，新旧 \(Q_y\) 之比一致接近一。把旧平方根乘以这个比值在一附近的解析平方根，得到依赖参数全纯、对 \(y\) 连续的局部选支。其他选支至多在光滑紧壁的有限个连通分支上分别改号。反过来，收敛参数上的连续平方根也能用相同比值搬到极限参数，只要极限处所有 \(Q_y\ne0\)。故这类分支可抽取一致收敛子列。这一步只用局部延拓，参见[第五轮复层势事实](../../experiments/danus/signed-runs/round5-escape/7f2c24a7b6f71299.md)。

在 \(P\) 中记 \(Z\) 为存在 \(z,b\) 同时满足
\[
 V(p+zd)=0,\qquad
 U_b(p,z):=e^{i(kz-\alpha)}
       -i\int_{\partial D}\frac{e^{ikb(y)}}{4\pi b(y)}\beta(y)\,dS_y=0       \tag{5}
\]
的所有 \(p\)。正实距离分支在外域实点恢复所需的真实总场。

式 (3) 给 \(|\Im z|\le Y\)。再令 \(x=p+(\Re z)d\)。当 \(|x|\) 大时，\(|b(y)|\ge c|x|\)，且
\[
 |\Im b(y)|^2=(|Q_y|-\Re Q_y)/2\le|\Im z|^2
\]
因为 \(|Q_y|\le |x-y|^2+|\Im z|^2\)。所以无论选哪支，积分项都是 \(O(e^{kY}/|x|)\)，而入射项模长至少为 \(e^{-kY}\)。所有解的 \(|p|+|\Re z|\) 有共同上界。结合分支紧性可知 \(Z\) 在 \(P\) 中相对闭。

### 3.2　公共零点的投影在无界分支上没有内点

固定 \(p\in P\)，\(z\mapsto V(p+zd)\) 因实轴上的余弦振荡不恒为零。上述紧界内只有有限个可能的根 \(z\)，每个只有有限个分支。对给出 (5) 的每组根与分支，在复 \(z\) 平面取小圆盘，其闭包内没有其他根，圆周没有根。缩小圆盘使相应的 \(U_b\) 在盘和邻近复参数 \(p'\) 上全纯。

把盘内所有 \(V(p'+zd)\) 根处的 \(U_b(p',z)\) 相乘，按根重数计数，所得函数关于两个复横向参数全纯。事实上根数不变，这些值的 \(j\) 次幂和为
\[
 \frac{1}{2\pi i}\oint U_b(p',z)^j
          \frac{\partial_z V(p'+zd)}{V(p'+zd)}\,dz .
\]
由对称多项式恒等式可恢复乘积。乘积为零恰好表示该圆盘及分支中有公共零点。由上节的紧性，充分小的参数邻域中全部可能的公共零点都被有限个这样的测试覆盖。把这些测试相乘、限制到实参数，就证明 \(Z\) 局部是实解析函数的零集。原点附近没有根的情形直接用相对闭性。

若 \(Z\) 有内点，其内部在 \(P\) 中也相对闭，因为局部实解析函数在开子集为零便在小球上恒零。由 \(P\) 连通且无界、\(Z\) 有界，知其内部为空。此处没有把分支交叉处的根当作单根处理。

### 3.3　从最高壁点出发，处理非嵌套和投影边界

若 \(p\in\pi E\setminus\pi\overline D\)，沿 \(d\) 向上取该直线在 \(\overline E\) 中的最高点。它在 \(\partial E\) 上且在 \(\overline D\) 外。上方整条开射线属于两体公共外域的无界分支。等远场、Rellich、唯一延拓及连续性给出 \(D\) 的实际总场在该最高点为零。这是 (5) 的正实分支初根。因 \(\pi E\) 开，该开集若遇 \(P\) 就会使 \(Z\) 有内点。

还要排除投影仅仅碰到 \(P\) 的边缘。取 \(p_0\in\pi\overline E\setminus\pi\overline D\)。在 \(\overline E\) 的有界高度区间内，\(V(p_0+zd)\) 仅有有限个实根。在这些实根附近都可以取正实距离延伸的局部分支，不必理会其他非实根是否遇到特征锥。对这些根及分支重复上节小圆盘乘积法。由 \(\overline E\) 紧性，附近 \(p\in\pi E\) 的最高点根全部被捕获。又 \(p_0\in\overline{\pi E}\)，故乘积在小球的非空实开子集为零，必在整个小球恒零。若 \(p_0\in\overline P\)，这将给出 \(P\) 中非空开集上的公共根，再次矛盾。

因此第一项包含成立。填充包对紧集包含关系单调，且 \(Y>0\) 使 \(\pi\overline D\subset\operatorname{int}N_D\)，故有第二项。填充包不改变线性函数最大值，因为超过最大值的点沿该方向射线可以逃向无穷。于是填充 \(N_D\) 后的最大支撑值仍是 \(h_D(e)+Y\)，而 \(\pi\overline E\) 紧含在其内部。交换两体即得 (4) 的严格差界。

## 4　实际特征点还满足更强的插值约束

若 \(p,y\) 给出 \(K_D\) 中一点，且 \(\eta=|p-\pi y|>0\)，令 \(x=p+(d\cdot y)d\)，\(e=(x-y)/\eta\)，\(r=k\eta\)，\(\Phi=kd\cdot y-\alpha\)。则
\[
 \boxed{\displaystyle
 \sigma\ge
 \cos^2\Phi\left(1+\frac{2(\cosh r-1)^2}{S(r)-1}\right)
 +\sin^2\Phi\,\frac{2\sinh^2r}{S(r)-1}.}                          \tag{6}
\]
这保留了 (3) 中舍去的相位，并使用真实源点也在 \(V\) 的零集上。

在球面复函数上取实内积 \((f,h)_{\mathbb R}=\Re\int f\bar h\,d\mu\)。考虑
\[
 u=e^{ir\omega\cdot e},\quad v=\cosh(rm),\quad w=i\sinh(rm).
\]
由实零点 \(V(y)=0\) 及复零点 \(V(x+i\eta d)=0\)，\(g_x\) 与三者的实内积依次为 \(-\cos\Phi,-\cos\Phi\cosh r,-\sin\Phi\sinh r\)。\(e\perp d\) 使 \(-ie\pm d\) 的双线性平方为零，球面平均幂级数给 \(\int e^{-ir\omega\cdot e\pm rm}d\mu=1\)。故 \(u,v-u,w\) 互相正交，范数平方为 \(1,(S(r)-1)/2,(S(r)-1)/2\)。实 Hilbert 空间 Bessel 不等式即得 (6)。

例如当 \(h_E(e)>h_D(e)\) 时，从 \(\pi\overline E\) 的 \(e\) 向支撑点沿 \(e\) 作正向射线，必在正距离处遇到 \(K_D\)。否则该射线除起点外都在无界补分支，与 (4) 的内部包含矛盾。对应 (6) 的 \(\eta\) 严格大于 \(h_E(e)-h_D(e)\)。这是对候选壁与测量数据的联合要求。

## 5　书面补充　单体能量必须超过 \(3/2\)

本节不在独立审稿范围内。只假设单个 \(D\) 满足 (1)，则可将 (3) 中的 \(\sigma>1\) 加强为
\[
                         \sigma>\frac32 .                        \tag{7}
\]

固定横向单位向量 \(e\)。取 \(\overline D\) 在 \(e\) 方向上的两个极值点 \(x_1,x_2\)，取向使 \((x_1-x_2)\cdot e>0\)。因为 \(V\) 在 \(D\) 中是非零零迹特征函数，沿 \(e\) 作一维 Dirichlet Poincaré 估计得
\[
 k(x_1-x_2)\cdot e\ge\pi .
\]
即使实体非凸，也可把 \(V|_D\) 向包含 \(D\) 的整条平板延零再用该估计。

令 \(c_j=\cos\Phi_{x_j},\ s_j=\sin\Phi_{x_j},\ T=s_1^2+s_2^2\)，取球面测试
\[
 u_j=(c_j+i s_j m)e^{-ik\omega\cdot x_j}.
\]
第 2 节的切点等式给 \((g,u_j)_{\mathbb R}=-1\)，且 \(\|u_j\|_2^2=1-2s_j^2/3\)。为控制交叉项，置 \(a=k(x_1-x_2),\ t=|a|\ge\pi,\ j_0(t)=\sin(t)/t\)。有
\[
 \left|\int e^{-i\omega\cdot a}\,d\mu\right|
 = |j_0(t)|\le\frac14,\qquad
 \left|\int m^2 e^{-i\omega\cdot a}\,d\mu\right|\le\frac13 .
\]
第一式在 \(t\ge4\) 显然，在 \(\pi\le t\le4\) 用 \(|\sin t|\le t-\pi\)。一次项中，横向分量长度至少 \(\pi\)，故
\[
 \left|\int m e^{-i\omega\cdot a}\,d\mu\right|
 =|j_0'(t)|\,\frac{|a\cdot d|}{t}
 \le\sqrt{1+\pi^{-2}}\frac{\sqrt{1-\pi^2/t^2}}{t}
 \le\frac{\sqrt{1+\pi^{-2}}}{2\pi}<\frac15 .
\]
展开两测试的内积，分别用 \(|c_1c_2|\le1-T/2,\ |s_1s_2|\le T/2,\ |s_1c_2-c_1s_2|\le\sqrt{T(2-T)}\)，即得
\[
 \|u_1+u_2\|_2^2
 \le\frac52-\frac7{12}T+\frac25\sqrt{2T}
 \le\frac52+\frac{24}{175}<\frac83 .
\]
最后 \(4=|(g,u_1+u_2)_{\mathbb R}|^2\le\sigma\|u_1+u_2\|_2^2\)，得到 (7)。

## 6　逻辑与验证边界

- (1) 是对同一真实入射的实际远场的附加条件。它使 \(V\) 整延拓，未使另一实分量整延拓。第 1 节的整解可以在内外实体及夹层内共同存在，不能把它重复计作多个独立的夹层模态。
- 式 (4) 排除横向超出量过大的候选。式 (7) 排除能量较低的单体定相对称性。它们均未排除所有允许的 \(W\) 奇异匹配。[修正驻波例子](../standing-corrected-nodes.md)说明仅让一个实驻波加光滑修正同时在多张闭壁消失仍有可能。该例未实现这里要求的另一相位和出射条件。
- 第 1 至 4 节的主结论对应[送审提案](../../experiments/danus/signed-runs/round6-standing/proposal.json)。独立 AI 审稿[原始报告](../../experiments/danus/signed-runs/round6-standing/verification.json)给出 `correct`。随后审稿进程提示输入被标记为可能违反使用政策，网关返回 HTTP 500。[错误回执](../../experiments/danus/signed-runs/round6-standing/receipt.json)和[网关汇总](../../experiments/danus/signed-runs/round6-standing/summary.json)保留了这一差别。**没有事实编号或验证账本记录，不能计作 Danus 已接受事实。** 第 5 节未送审。全文未经 Lean 内核验证。
