# 第二十八轮　单方牛顿容量界提高到 27/50

[本轮总报告](round-twenty-eight.md) · [球面 Kato 公式](round-twenty-eight-kato.md) · [局部检验与大网络](round-twenty-eight-screen.md) · [此前的 1/4 界](../weighted-capacity-one-fifth.md)

**定理。** 设 \(D,C\subset\mathbb R^3\) 非空、有界、连通、光滑，各自外域连通。对固定 \(k>0\) 和实单位向量 \(d\)，同一束 \(e^{ikd\cdot x}\) 的声软总场满足零 Dirichlet 迹，散射修正满足 Sommerfeld 条件。若全方向复散射远场相等，则
\[
 D\ne C\quad\Longrightarrow\quad
 k\min\{\operatorname{cap}(\bar D),\operatorname{cap}(\bar C)\}>\frac{27}{50}.
\]
这里用核 \(1/|x|\) 的牛顿容量，球的容量等于半径。几何条件只需一方通过。没有直径、最小间距、星形、谱重数或两体相对位置的附加要求。

[英文完整证明](../../experiments/danus/signed-runs/round28-balanced/proposal.json) · [Danus 事实 de684c86a092d0e0](../../experiments/danus/signed-runs/round28-balanced/de684c86a092d0e0.md) · [独立 AI 审查 54613d5c93e66bd3](../../experiments/danus/signed-runs/round28-balanced/verification.json)

## 1　同测要求真实壁源总量大

缩放到 \(k=1\)，记入射 \(P=e^{id\cdot x}\)，令 \(U\) 为 \(D\) 的总场，向实体内补零。\(q=\partial_\nu U\) 取向外法导。写
\[
 \mu=\frac{|q|}{4\pi}dS,\quad S=\mu(\partial D),\quad \nu_0=\mu/S,\quad
 \alpha=q/|q|\quad(\mu\text{ 几乎处处}),\quad N(x)=1/|x|.
\]
分布等式 \((\Delta+1)U=q\,dS\) 及出射唯一性给出全空间公式
\[
 U(x)=P(x)-\int \frac{e^{i|x-z|}}{|x-z|}\alpha(z)\,d\mu(z).
\]
若 \(S=0\)，壁上非零的入射就等于零，故 \(S>0\)。平滑壁上的有界密度有有限牛顿能量。由容量的能量定义，\(c=\operatorname{cap}(\bar D)\) 满足
\[
                 1/c\le \mathbb E_{\nu_0\otimes\nu_0}\frac1{|y-z|}.       \tag{1}
\]

假定有不同的同测体。令 \(K\) 为无界公共外域的闭补集。Rellich 引理和唯一延拓给公共外域中两场相同，趋向 \(\partial K\) 时至少一壁的零迹给共同极限零。因此 \(N*\mu\ge1\) 于 \(\partial K\)，由超调和比较在 \(K\) 上亦成立。这一步允许内孔和两壁相交。

至少一方的闭实体从 \(\operatorname{int}K\) 删去后留下非空开集 \(\Omega\)。否则两个光滑域相同。该实体的总场在 \(\Omega\) 内满足方程，连续至边界且为零。实虚两相在任一开片上线性无关，否则唯一延拓至该实体连通外域，与无穷远的行波矛盾。选两点使值向量独立，取实线性组合使其在两点异号。在正负域分别用该组合的正部和负部，截去小正水平后支集紧含于相应域，取极限给 \(H^1_0\) 试验函数及 Rayleigh 商一。由 Faber–Krahn 不等式，两域体积各不小于半径 \(\pi\) 的球。故
\[
                S\ \ge\ \tau=2^{1/3}\pi.                             \tag{2}
\]
确实，在 \(\operatorname{int}K\) 内以光滑紧导体逼近其体积。每个导体的平衡测度与 \(N*\mu\) 配对至少为该导体的容量，交换积分后用平衡势至多一，得至多 \(S\)。等容量不等式给 (2)。这一论证只用内逼近，不需要假定填充体光滑。另见[水平集通量证明](round-twenty-eight-kato.md)。

## 2　配平体积分的径向核

补零的非负函数在分布意义满足
\[
              (\Delta+1)|U|\ge4\pi\mu .                              \tag{3}
\]
在离壁正距离 \(t\) 的外域先用 \(\sqrt{|U|^2+\varepsilon^2}-\varepsilon\)，链式法则给下界 \(-\varepsilon\)。对非负光滑紧支试验函数积分分部，先令 \(\varepsilon\downarrow0\)，边界梯度受 \(|\nabla U|\) 控制，再令 \(t\downarrow0\)。平行面的值趋零，沿 \(t\) 增大方向的法导趋于 \(|q|\)，由 \(U=tq+O(t^2)\) 得到。在 \(q=0\) 处梯度也趋零。取极限后壁面测度项为正。只在开外域用模函数次解会遗漏这一项。

取
\[
 b=1/\sqrt2,\quad\theta=4/3,\quad L=\theta/b,\quad m=\theta/\sin\theta,\qquad
 g(r)=\mathbf 1_{0<r<L}\frac{\sin(\theta-br)}{r\sin\theta}.
\]
本节的 \(g,m\) 分别是径向核与球面质量，和第三轮四维型 \(\mathfrak g\)、夹层重数无关。令 \(\sigma_L\) 为半径 \(L\) 球面的概率测度。由原点奇性和球面一阶导数跳跃，
\[
 (\Delta+1)g=4\pi(\eta-\delta_0),\qquad
 \eta=\frac{g}{8\pi}\,dx+m\sigma_L .
\]
径向积分给体质量 \(m-1\)，总质量 \(2m-1\)。因 \(g\) 非负且紧支，以它卷积 (3) 得
\[
              |U|+g*\mu\le \eta*|U|.                                 \tag{4}
\]
两侧连续，分布不等式可逐点使用。关键选择 \(b^2=1/2\) 使
\[
 H=N-g+N*\eta,\qquad -\Delta H=8\pi\eta-g=8\pi m\sigma_L,\qquad
 H(t)=\frac{2m}{\max(t,L)}.                                            \tag{5}
\]
利用牛顿球壳公式及无穷远衰减即可从源恢复 \(H\)。这消除了整个球内对点对距离的依赖。若只用普通 Helmholtz 球面核，其最坏距离仍有尖峰。

## 3　只在同一真实密度上交换两点

在 (4) 取 \(y\sim\nu_0\) 平均，壁面上 \(U(y)=0\)。取独立同分布 \(z\sim\nu_0\)，写 \(v=y-z,\ t=|v|,\ x=r\omega,\ R=|v+r\omega|\)，其中 \(\omega\) 均匀。由全空间表示，\(|U(y+x)|\) 至多为
\[
                  |P(y+x)-S\alpha(z)e^{iR}/R|
\]
对 \(z\) 的平均。保留这两个复数的相对相位。对于 \(s\ge0\)，
\[
 1+s-|1+s e^{i\varphi}|\ge \frac{s}{1+s}(1-\cos\varphi).
\]
取 \(s=S/R\)，因 \(R\le t+r\)，对方向平均后比三角不等式至少节省
\[
 \frac S{S+t+r}(1-|F_r(v)|),\qquad
 F_r(v)=\mathbb E_\omega e^{i|v+r\omega|-ir d\cdot\omega}.
\]
零距离的单点奇性可积。交换 \(y,z\) 后的 \(F_r(-v)\) 变换 \(\omega\mapsto-\omega\)，得到另一符号的平面波。第一因子按奇偶分解，两内积写成 \(A+B,A-B\)。由平行四边形及 Cauchy–Schwarz 不等式，
\[
 \frac{|F_r(v)|+|F_r(-v)|}{2}
 \le \sqrt{|A|^2+|B|^2}
 \le Z(r)=\sqrt{\tfrac12+\frac{|\sin(2r)|}{4r}} .
\]
末项是平面波奇偶部分较大的 \(L^2\) 范数，第一因子的范数为一。这个交换只用于同一个概率 \(\nu_0\) 的两次抽样。若把其中一份换成平衡测度或另一张壁的密度，交换步骤就没有依据。

## 4　全距离估计与取整

把 (4) 的平均除以 \(S\)，补上 \(N-g\) 的点对平均，由 (1) 和 (5) 得
\[
 \frac1c\le
 \mathbb E\left[\frac{2m}{\max(t,L)}+\frac{2m-1}{S}
       -\int\frac{1-Z(|x|)}{S+t+|x|}\,d\eta(x)\right].                 \tag{6}
\]
括号内在 \(t\le L\) 递增。在 \(t>L\) 第一项导数为 \(-2m/t^2\)，损失项贡献至多 \((2m-1)/t^2\)。对 \(S\) 的导数非正，因损失项贡献至多 \((2m-1)/S^2\)。最坏点为 \(t=L,S=\tau\)。

以下小数均作有理数。由 \(3.14159<\pi<3.14160,\ 1.4142135<\sqrt2<1.4142136,\ 1.25992<2^{1/3}\) 和正弦交错级数至 11、13 次得到
\[
 \tau>3.958,\quad 1.885<L<1.885619,\quad
 0.971937<\sin(4/3)<0.971939,\quad
 1.3718<m<1.3719,\quad 2m/L<1.4551.
\]
对 \(2L-\pi\) 用五次上界有 \(|\sin(2L)|<0.590\)，故 \(Z(L)<0.761\)。当 \(r\ge0.8\) 时 \(Z(r)<0.91\)。在 \(0<r<0.8\) 的体质量不超过 \(\int_0^{0.8}r/2\,dr=0.16\)，所以其外的体质量至少 \(0.2118\)。先把损失项统一以下界 \(p/(S+t+L)\) 代替，\(p=1.3718\cdot0.239+0.2118\cdot0.09\)。同样的单调性仍成立。于是
\[
 \frac1c<1.4551+\frac{1.7438}{3.958}
       -\frac{1.3718\cdot0.239+0.2118\cdot0.09}{3.958+3.772}
       <\frac{50}{27}.
\]
交换作为参考的一方，恢复缩放，证毕。

## 5　形式化与边界

[BalancedCapacity.lean](../../InverseScattering/BalancedCapacity.lean) 的六个结论核对了三角损失、奇偶投影的标量比较、带平移分母的单调性、距离最大点及质量端点、末段有理数运算、容量取倒数。[全仓构建](../../experiments/devcloud/20261212T194932Z-7b476ca6/run.log) · [公理审计](../../experiments/devcloud/20261212T194932Z-7b476ca6/lean-target-axioms.log)。Kato 分布式、牛顿势、三角函数界、奇偶投影的积分表示和差异域谱下界仍由纸笔证明支持。

对 \(m_{\rm shell}=2,r_{\rm stable}=1\)，若任一实体达到本节条件，第三轮等价定理给 \(\mathfrak g\not\equiv0\)。容量很大且壁源在空间上密集时，(1) 的左端可以很小。(6) 本身无法在这个区域制造矛盾。
