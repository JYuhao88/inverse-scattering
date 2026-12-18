# 第 531 轮　法向方程多出的核，变号 Robin 外问题及两个周期障碍

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [4 旋度](../audit-20261212/round-four-cauchy.md) · [42 法向式](../audit-20261212/round-forty-two-normal.md) · [530 逆审](strategy-530.md)

## 1　任一固定光滑原件

记实体为 \(D\)，连通外域 \(X\)，整壁 \(\Gamma\)，\(n\) 从实体指向外，形算子 \(S=\nabla_\Gamma n\)，\(H=\operatorname{tr} S\)。\(\Lambda\) 是沿 \(n\) 的出射外 DtN，\(p=e^{ikd\cdot x}\)，\(D_\pm=\nabla\pm ikd\)，\(k>0,d\) 实单位。取光滑复荷 \(q\)，写 \(W=W(q)\) 为三个出射 Helmholtz 解，壁值 \(nq\)。定义
\[
 T_d q=n\cdot\Lambda(nq)+Hq+ik(n\cdot d)q,\qquad
 R_d s=\Lambda s+ik(n\cdot d)s .
\]
第二式以 \(s\) 同时记边值和相应出射解。令 \(q_d\) 为真实法导。两个算子的核均有限维，由椭圆主符号 \(-|\xi|\) 或下文紧性得到。法向方程取**完整复值**。

**定理。** 若 \(H^1_{\rm dR}(X)=H^1_{\rm dR}(\Gamma)=0\)，则有自然复线性同构
\[
       \ker T_d/\mathbb C q_d \ \simeq\ \ker R_d .                     \tag{1}
\]
特别，外壁为拓扑球面时适用（也可从两侧带领开覆盖的 Mayer–Vietoris 序列看外域一阶上同调为零）。不要求解析、凸性、谱间隙或无内共振。对一般拓扑有
\[
 \dim\ker R_d-b_1(\Gamma)\le\dim\ker T_d-1
                           \le\dim\ker R_d+b_1(X).                     \tag{2}
\]
下节还给出精确空间，因而不必在有把手时把每个闭形式当作全局梯度。不能将纯虚变号 Robin 问题预设为单射。

## 2　外域向量场与逆向构造

设 \(\mathcal Z\) 为下列出射向量场的复空间，要求光滑至壁，
\[
               D_+\times Z=0,\quad D_-\cdot Z=0,\quad n\cdot Z=0
                    \ \text{于壁（最后一式）}.
\]
前两式在 \(X\)，合起来蕴含 Helmholtz。对 \(Z\in\mathcal Z\)，写
\[
           V_Z=\mathcal S((n\times Z)|_\Gamma)
\]
为逐分量出射单层，核 \(e^{ik|x-y|}/(4\pi |x-y|)\)。定义 \(\mathcal P Z\) 为切向一形式 \(p^{-1} V_Z\cdot dx|_\Gamma\) 的周期类。则
\[
      [q]\longmapsto D_-\times W(q):
     \quad\ker T_d/\mathbb C q_d\ \simeq\
                 \ker(\mathcal P:\mathcal Z\to H^1_{\rm dR}(\Gamma;\mathbb C)).
                                                                         \tag{3}
\]

**正向。** \((D_+\cdot W)|_\Gamma=T_d q\)，标量出射唯一性给 \(D_+\cdot W=0\)。取 \(Z=D_-\times W\)。则 \(D_+\times Z=D_-(D_+\cdot W)-(\Delta+k^2)W=0\)，\(D_-\cdot Z=0\)，且 \(n\cdot Z=0\)，因 \(p^{-1}W\) 无切向迹。核恰为 \(\mathbb C q_d\)，可直接用第 4 轮 §1 的全空间补零证明。

用帽号表示从 \(X\) 向 \(D\) 补零。分布意义下
\[
   D_+\times\widehat Z=(n\times Z)\delta_\Gamma,\quad
   D_-\cdot\widehat Z=0,\quad
   D_-\times D_+\times\widehat Z=(-\Delta-k^2)\widehat Z .
\]
由全空间出射唯一性
\[
                  D_-\times V_Z=\widehat Z,\qquad D_+\cdot V_Z=0.       \tag{4}
\]
第二式用 \(D_+\cdot(D_+\times\widehat Z)=0\)。因而 \(p^{-1}V_Z\) 在实体内闭，单层连续给出壁上闭形式。若 \(Z\) 来自 \(W\)，更有 \(D_-\times\widehat W=\widehat Z\)，无切向跳项，故 \(p^{-1}(V_Z-\widehat W)\) 在全空间有标量原函数。其限制给实体内原函数，导数光滑至壁，切向迹正给 \(\mathcal P Z=0\)。这里即使外域不单连通，也用全空间消去所有周期。

**逆向。** 给 \(\mathcal P Z=0\)，选壁上光滑函数 \(h\) 满足 \(dh=p^{-1}V_Z\cdot dx|_\Gamma\)。取标量出射解 \(v\)，边值 \(ph\)。在 \(X\) 置
\[
                         W=V_Z-D_-v .
\]
两项均出射，壁切向恰消，故为某一 \(nq\) 的出射解。由 (4)，\(D_+\cdot W=0\)，\(D_-\times W=Z\)。这给 (3)，选取原函数的不唯一性不影响商类。


## 3　标量化与出射归一

令 \(\mathcal E Z=[p Z\cdot dx]\in H^1_{\rm dR}(X;\mathbb C)\)。形式闭由 \(D_+\times Z=0\)。有
\[
                  \ker R_d \ \xrightarrow{\ s\mapsto D_+s\ }\
                         \ker\mathcal E
\]
为同构。正向显然，核只能为常数倍 \(p^{-1}\)，出射迫其为零。逆向在 \(\mathcal E Z=0\) 时取原函数 \(ps\)，得 \(D_+s=Z\)，从而 \(s\) 满足 Helmholtz 和指定 Robin 条件。还要保证可选出射原函数。

取光滑截断，在包含实体的球内为零，在更大球外为一，将截断后的 \(s\) 记为 \(s_0\)。取 \((-\Delta-k^2)v=(-\Delta-k^2)s_0\) 的全空间出射体势，源光滑紧支。则 \(D_+(s_0-v)\) 在全空间齐次，在大球外等于 \(Z-D_+v\)，出射，故为零。于是 \(s_0-v=\text{常数}\cdot p^{-1}\)。从原 \(s\) 减同一倍数即可，且不改 Robin 迹。这一步避免从梯度的辐射条件直接推原函数的辐射条件。

两个周期映射的秩界和 (3) 给 (1)–(2)。其实 \(\mathcal P\) 由实体内闭形式限制到壁，故 (2) 下界中的 \(b_1(\Gamma)\) 可改成 \(b_1(D)\)。以上出射唯一性只用于全空间和标量 Dirichlet 问题。

## 4　固定壁的判据

1. 在 (1) 的拓扑下，只要对所有非零光滑标量 \(s\) 有 \(\Re\langle s,\Lambda s\rangle<0\)，则所有 \(d\) 均有 \(\ker T_d=\mathbb C q_d\)。因 \(R_d s=0\) 的附加项纯虚。不要由单独的出射虚部正性推出实部负性。
2. 无拓扑条件时，只要对任一非零光滑切向向量 \(z\) 有
\[
              \Re\langle z,\Lambda z\rangle+\langle z,S z\rangle<0,    \tag{5}
\]
也得同样结论。确实 \(n\times (D_+\times Z)=0\)，由切向微分 \(n\cdot Z=0\)，得到
\((\partial_n Z)_\top=-S Z-ik(n\cdot d)Z\)。取实部即矛盾。若迹零，逐分量出射唯一性给零。
3. 还有不检验实部符号的局部补充。取任意实单位 \(a\)，除整壁 \(T_d q=0\) 外，只要求 \(a\cdot(D_-\times W)=0\) 在整壁。则出射唯一性给 \(a\cdot Z=0\)，闭性给 \((a\cdot D_+)Z=0\)。在大球外向 \(a\) 方向可一直逃逸的半空间上，模沿直线恒定且在无穷远为零，故 \(Z=0\)。甚至只须在 \(x\mapsto a\cdot x\) 于壁上一个非退化极大点的邻域要求该额外读数。局部取 \(pZ\) 的切向复值原函数，沿该高度函数的梯度流恒定，邻近起点均趋于同一个极大点，故原函数常值。于是 \(Z=0\) 于该片，由两条一阶方程得全法导为零，边界唯一延拓即可。此处非退化极大点保证取小邻域时流留在邻域内。全壁版本不需要极值条件。

对 N 或 X 的任何一张原壁，若 (1) 中的 Robin 问题可逆或 (5) 成立，则在真实装配空间求解**一个**法向标量方程已恰好检测给定纯束，允许复缩放。确有非零真荷倍数进入装配时，内单层在原件为相应平面波，由 [38](../audit-20261212/round-thirty-eight-assembly.md) 在连通填充域中继续。此前可先排除填充域分离的情形。这没有证明装配必然避开该线。若 Robin 或周期留下伪解，也不能由其存在断言同测。本轮增量为刻画标量检验全部假阳性及独立充分条件。下一步应利用其椭圆结构直接在全夹层列上求严格下界。以上为纸笔推导，未形式核验或外审。

