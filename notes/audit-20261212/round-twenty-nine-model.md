# 第二十九轮　双壁正余量的可实现性对照

[球面 Kato 恒等式](round-twenty-eight-kato.md) · [配平估计](round-twenty-eight-balanced.md) · [第三轮差项](round-three-gap.md)

**问题与结论。** 严格嵌套时两壁余量差含有一份由夹层相位产生的正测度。即使把它原样保留，标量不等式仍可同时成立。本节给出任意大尺度的光滑严格凸双壁，夹层恰有两个实模态，构造分两层。

* 对一个光滑 Herglotz 入射，两壁都满足真实声软边界条件，共用同一非零出射散射场。夹层相位余量几乎处处严格正，但其质量和壁源质量之比趋于零。
* 换成单位平面波，把近壁模和远处真实行波加出射波的模拼起来。双壁 Kato 恒等式、全部正余量差、保留相位的点态模上界和光学定理的数值都成立。在原墙上，单位平面波加给定出射修正的模却严格大于零。

在这些几何上**没有一束真实平面波可以匹配**。本例的稳定核维数为零，第三轮判据要求其维数为一，所以不能从该例声称 \(\mathfrak g=0\)。

[英文命题与证明](../../experiments/danus/signed-runs/round29-model/proposal.json) · [Danus 事实 889fe2ad28023ce4](../../experiments/danus/signed-runs/round29-model/889fe2ad28023ce4.md) · [独立 AI 审核 6f805c6054bb78d2](../../experiments/danus/signed-runs/round29-model/verification.json) · [首次 HTTP 500 回执](../../experiments/danus/signed-runs/round29-model/gateway-error/receipt.json)

本节核心构造通过 Danus 文本审核，未做 Lean 内核验证。稳定核的补充说明和第 6 节的比较另作书面推导。

## 1　两层正测度怎样相减

用 \(1/k\) 作长度单位，下文 \(k=1\)。设 \(I\Subset O\)，夹层 \(Q=O\setminus\bar I\)。对壁 \(D=I,O\) 记总场向实体内补零为 \(U_D\)，外法向总场导数为 \(q_D\)，并记
\[
 \Phi(x)=\frac{e^{i|x|}}{4\pi|x|},\quad
 \mu_D=|q_D|\,dS,\quad M_D=\mu_D(\partial D)/(4\pi),\quad
 W_D=\frac1{4\pi|\cdot|}*\mu_D,\quad
 s_D=-\Phi*(q_D\,dS).
\]
若对同一入射在 \(O\) 外两场相同，置
\(\kappa_D=(\Delta+1)|U_D|-\mu_D\)，
\(\kappa_Q=((\Delta+1)|U_I|)|_Q\) 并将后者作为测度向外补零。则
\[
 (\Delta+1)(|U_I|-|U_O|)=\mu_I+\mu_O+\kappa_Q,\qquad
 \boxed{\kappa_I-\kappa_O=2\mu_O+\kappa_Q}.                   \tag{1}
\]
因为模之差是在 \(Q\) 上取 \(|U_I|\)、两侧取零的函数。法向 Taylor 展开给出两张壁朝夹层的模导数分别为 \(|q_I|,|q_O|\)。在法导为零处梯度也为零，可用平行面和支配收敛得到同一分布公式。外壁的系数二来自夹层内、外的两份单侧模导数。若把外壁项抵消，会少计两份。特别地，夹层内部有
\[
       \kappa_Q=|U_I|\,|\nabla\arg U_I|^2\,dx
       \quad\text{在 }U_I\ne0\text{ 的开集上}.
\]
零集是否还带测度一般需另行检查。

## 2　一个真实双壁散射解

取 \(R=2\pi n+\pi/3\)，其中 \(n\) 为充分大的正整数。写 \(r=|x|,\ \omega=x/r,\ \xi=\omega_1+i\omega_2,\ u=\omega_3,\ f(u)=u^2-1/5,\ C=153/100\)。令 \(j_l,y_l\) 为球 Bessel 函数和球 Neumann 函数，定义
\[
 v_l(r)=R[j_l(R)y_l(r)-y_l(R)j_l(r)],\qquad T_l=r v_l,\qquad l=1,3.
\]
Wronskian 为 \(r^{-2}\)，故 \(T_l(R)=0,\ T_l'(R)=1\)，且
\[
 T_l''+\big(1-l(l+1)/r^2\big)T_l=0.
\]
在 \(0\le t\le C_0\) 的任意固定区间，由带正弦核的积分方程得
\(T_l(R+t)=\sin t+O(R^{-2})\) 连同一阶导数成立。令 \(S\) 为 \(T_1\) 的下个零点，则 \(S=R+\pi+O(R^{-2})\)，\(T_1'(S)=-1+O(R^{-2})\)。有 \(T_3(S)>0\)。事实上
\[
 (T_3'T_1-T_3T_1')'=10T_3T_1/r^2
\]
在两者均正的区间严格正，排除了 \(T_3\) 在 \((R,S]\) 的首个零点。

对每个 \(R\) 分别取充分小的非零实数 \(\varepsilon\)，在 \(r\ge R\) 上置
\[
 U=C\,\xi\,\big[v_1(r)+\varepsilon f(u)v_3(r)\big].             \tag{2}
\]
\(\xi,\xi f\) 分别是一阶、三阶球谐，直接对其齐次延拓求 Laplace 即可核对。内体取 \(I=B_R\)，外壁取方括号在 \(S\) 附近的零图 \(r=S_\varepsilon(u)\)。由解析隐函数定理该图延至两极，且因 \(C^2\) 接近球面而严格凸。由两端径向导数非零及中间闭段的正下界，方括号在整层内严格正。

令 \(h_l=j_l+iy_l\)。分解
\[
 v_l=R(ij_l(R)-y_l(R))j_l-iRj_l(R)h_l .                       \tag{3}
\]
将正则项代入 (2) 得整入射 \(H\)，出射项得 \(s\)。平面波球谐展开说明 \(H\) 的 Herglotz 密度仅有有限个球谐分量。各自壁外取 (2)，实体内取零，便得 \(U_D\)。由 \((\Delta+1)U_D=q_D\,dS\) 和全空间出射唯一性，\(U_D=H+s_D\) 处处成立。特别地 \(s_D=s\) 于各自外域。两场共用同一个非零复远场。

固定阶数时 \(rj_l,ry_l\) 及其导数在 \(r\ge1\) 有界，故 \(r\ge R\) 时 \(U,s\) 与一阶导数均为 \(O(1/r)\)。还可保证 \(\sup |H|<1/\sqrt2\)。一阶正则项的系数模除以 \(C\) 后趋于一。由
\(j_1(t)=\int_0^1 v\sin(tv)\,dv\)，当 \(t\ge2\) 时 Cauchy 不等式给
\[
 |j_1(t)|^2\le\tfrac13\big(\tfrac12+\tfrac1{4t}\big)\le5/24.
\]
在 \([0,2]\) 上 \(j_1\) 非负，交错级数上界
\(t/3-t^3/30+t^5/840\) 单调，至多 \(46/105\)。
用 \(C\sqrt{5/24}<1/\sqrt2\) 和 \(j_3\) 有界即可。

## 3　夹层恰为二重共振

当 \(\varepsilon=0\) 时，对约化径向算子
\(-\partial_r^2+l(l+1)/r^2\) 在 \((R,S)\) 上取 Dirichlet 条件。由正性，\(1\) 是 \(l=1\) 的第一层。所有 \(l\ge2\) 第一层均更高，\(l=0\) 第一层更低，第二层 \((2\pi/(S-R))^2>1\)。故初始恰有三个实模态 \(v_1\omega_j\)。

按参数解析地把变形拉回同一球壳，用孤立谱簇的解析扰动定理。分支一阶导数为下列 Hadamard 矩阵的特征值
\[
 -\frac{S^2 v_1'(S)^2}{\|v_1\omega_1\|^2_{L^2(Q_0)}}
 \int_{S^2}\omega_i\omega_j\,\dot S\,dS,\qquad
 \dot S=-\frac{v_3(S)}{v_1'(S)} f(u).
\]
这也可从分支在固定空间点的导数得到。该导数在内壁为零，在外壁取 \(-\dot S\,\partial_rw\)，把微分后的方程对原模态积分分部即得。矩阵因对称性为对角阵，首两项为零，末项非零。这里只用球面均值
\(\mathbb E(\omega_1^2 u^2)=1/15\) 和 \(\mathbb E(u^4)=1/5\)。
因此一支离开，另外两支由 (2) 的实、虚部严格保留，夹层完整实重数恰为二。

假定有任何单位平面波匹配。Rellich 及唯一延拓令内体总场在外壁为零，在 \(Q\) 上必为上述两模态的复线性组合。(2) 的实、虚部显式延伸至 \(I\) 的整个外域，由唯一延拓原组合仍给总场。但组合在无穷远为 \(O(1/r)\)，与行波模趋一矛盾。对应外壁迹的单层势在 \(O\) 内也都在旋转轴上为零，因按方位角积分为零。因此其复张成空间不含任一复方向指数。有限维非零微分稳定子空间必须含共同特征向量，即复指数，故稳定核为零。

## 4　两壁牛顿势与正余量的实际量级

当 \(\varepsilon=0\)，在半径 \(a=R,S\) 的各自壁上有
\[
 |q_D|=C|T_1'(a)|\,|\xi|/a,\qquad
 M_D=C|T_1'(a)|a\pi/4.
\]
在 \(S\le r\le R+20\) 取任意 \(\Omega\in S^2\)，则
\[
 W_D(r\Omega)= C|T_1'(a)|\,\mathbb E_\omega
 \frac{\sqrt{1-\omega_3^2}}{|(r/a)\Omega-\omega|}.
\]
当 \(R\to\infty\)，一致趋于把 \(r/a\) 和 \(|T_1'(a)|\) 都换为一的式子。可先挖去 \(\Omega\) 附近的小帽，再用 \(|b\Omega-\omega|\ge|\Omega-\omega|\) 对 \(b\ge1\) 控制小帽。

极限积分的最小值在极点取得。展开
\(\sqrt{1-u^2}=1-\sum_{m\ge1} c_m u^{2m}\)，其中 \(c_m\ge0,\ \sum c_m=1\)。
三项递推给 \(u^{2m}\) 的 Legendre 系数均非负。球面牛顿势按球谐加法公式把第 \(l\) 阶系数乘以 \(1/(2l+1)\)，可先在外球计算再降至单位球。由于 \(|P_l|\le1\)，每个偶幂的势都在北极最大，根式的势因而在该处最小。其值为
\[
 \frac12\int_{-1}^1\frac{\sqrt{1-u^2}}{\sqrt{2-2u}}du=\frac23 .
\]
乘回 \(C\) 后得 \(1.02>1\)。在半径 \(R+20\) 的固定球面上，变形源与求值点相隔正距离。故每个足够大的 \(R\) 选择充分小的 \(\varepsilon\ne0\)，仍能令两壁的势在此球面严格大于一。由超调和比较，
\[
 W_I,W_O>1\quad (|x|\le R+20),\qquad
 M_I/R,\ M_O/R\longrightarrow C\pi/4 .
\]
质量渐近只需在上述选择中继续以连续性缩小 \(|\varepsilon|\)。

夹层中相位就是方位角。在离轴区，写极角为 \(\vartheta\)，则
\[
 \kappa_Q=\frac{|U|}{r^2\sin^2\vartheta}\,dx.
\]
该密度局部可积，模为 Lipschitz，沿轴挖去管径趋零的圆柱后，分部积分边界项趋零，故无轴上线测度。利用方括号 \(O(1/R)\) 和夹层厚度有界得
\[
 0<\kappa_Q(Q)=O(1/R),\qquad
 \frac{\kappa_Q(Q)}{4\pi M_D}=O(R^{-2})\longrightarrow0 .
\]
这排除了一种推法，即仅从二重共振、非比例两相及 Herglotz 出射性推出夹层相位余量至少为壁源质量的固定正比例。平面波特有的约束仍可能改变这一结论。

## 5　补进单位行波的远区模与光学定理

用 \(s(r\omega)=e^{ir}A(\omega)/r+O(r^{-2})\)。由 \(h_1(r)\sim-e^{ir}/r\) 及 \(Rj_1(R)\to-1/2\)，取 \(\varepsilon\to0\) 得
\(A\to-iC\xi/2\) 一致成立。故 \(\mathbb E|A|^2\to C^2/6\)，严格介于 \(\operatorname{Im} A\) 极值的两个极限 \(-C/2,C/2\) 之间。每对几何可选实单位方向 \(d\)，使
\[
       4\pi\operatorname{Im} A(d)=\int_{S^2}|A|^2\,dS .
\]
这只校准光学定理的数值。记 \(P=e^{id\cdot x}\)，\(b=|P+s|\)，\(a_D^0=|U_D|\)。对各自补零的场模定义
\[
 a_D=(1-\varphi)a_D^0+\varphi b,\qquad
 \varphi=\begin{cases}
 0,&t\le0,\\
 (1-\cos(t/4))/2,&0<t<4\pi,\\
 1,&t\ge4\pi,
 \end{cases}
 \qquad t=r-R-5 .
\]
只在 \(\varphi>0\) 的外区需要 \(b\)。取足够大的 \(R\)，两壁位于 \(\{\varphi=0\}\) 的内部。过渡带上
\[
 b=1+O(R^{-1}),\quad \nabla b,\ \Delta b=O(R^{-1}),\qquad
 a_D^0,\ \nabla a_D^0=O(R^{-1}).
\]
前两阶估计用 \(b=|1+\bar P s|\) 及出射展开，模梯度按弱导数理解。由 Kato 不等式 \((\Delta+1)a_D^0\) 在外域为正测度，可对 \(\sqrt{|U|^2+\delta^2}\) 求导再取极限。对 \(b\) 同理。过渡带内省去 \((1-\varphi)(\Delta+1)a_D^0\) 后，
\[
\begin{aligned}
 (\Delta+1)a_D
 &\ge\varphi(\Delta+1)b+(\Delta\varphi)(b-a_D^0)
             +2\nabla\varphi\cdot\nabla(b-a_D^0)\\
 &=\varphi+\varphi''+O(1/R)
   \ge1/32+O(1/R)>0.
\end{aligned}
\]
截断为 \(C^1\)，弱二阶导数有界，没有界面跳项。因此
\[
 \tilde\kappa_D=(\Delta+1)a_D-\mu_D\ge0,\qquad
 \tilde\kappa_I-\tilde\kappa_O=2\mu_O+\kappa_Q .
\]
后一式由 \(a_I-a_O=|U|\mathbf1_Q\) 恰好不变得到。对任意中心 \(x\) 及每个 \(0<L<\pi\) 都有
\[
 \mathbb E_\omega a_D(x+L\omega)=\frac{\sin L}{L}
 \left[a_D(x)+\frac{g_L*(\mu_D+\tilde\kappa_D)(x)}{4\pi}\right],
 \qquad
 g_L(t)=\mathbf1_{t<L}\frac{\sin(L-t)}{t\sin L}.
\]
可先正径向磨光，再解球均值的常微分方程。\(g_L(t)-1/t\) 连续有界，径向磨光的牛顿核不超过原核，先用 Fatou 得到核的可积性，再取支配极限。详见[逐半径证明](round-twenty-eight-kato.md)。

在两个实体内部各自 \(a_D=0\)，在各自外域 \(a_D^0\le O(1/R)<1-O(1/R)\le|P+s_D|\)。外域拼接保持上界。所有改动发生在 \(W_D>1\) 的球内，其外直接用三角不等式，得
\[
       1-W_D\le a_D\le |P+s_D|\le1+W_D\qquad\text{全空间成立}.    \tag{4}
\]
这条上界足以原样进行 [R28 的相位节省](round-twenty-eight-balanced.md)，因为可先对真实复修正 \(s_D\) 加行波取模，再作相同的逐源估计与对换。然而原墙上恰有
\[
        |P+s_D|=|P-H|\ge1-\|H\|_\infty>0=a_D .
\]
**缺失的反向不等式在整张壁失败**。拼接没有给出全空间复方程、真实外域相位或零迹匹配。

## 6　哪些现有筛选能识别它

本节为书面复核，未并入本例的 Danus 命题。

* 直接应用[本轮的平面波横截面积下界](round-twenty-nine-slice.md)，两个实体在任意照明方向上都含半径 \(R\) 的横截圆盘，真实平面波壁源必须有 \(4\pi M_D\ge\pi R^2\)。本例仅为 \(O(R)\)，无需读远场即可识别这组壁源不可能来自单一行波。
* [局部牛顿势条件](round-twenty-eight-screen.md)不能排除该几何。若任一壁的覆盖势 \(N*\sigma\) 在壁上至少一，超调和比较令它在 \(B_R\) 内至少一。故任意 \(0<L<\pi\) 时，取原点球均值就给出 \(J_L\ge1\)。
* 同一文中的 Yukawa 检验也没有余地。记 \(Y_\lambda(t)=e^{-\lambda t}/t,\ D_\lambda=N-Y_\lambda\)。把半径 \(a=R,S\) 的球面经全空间微分同胚 \(T\) 送至相应壁，令其距离伸缩在 \([c,C_1]=[1/2,2]\) 内。可在薄球壳内对小法向图用光滑径向截断，外部取恒等。令 \(\sigma'\) 为覆盖测度的拉回。若 \(Y_\lambda*\sigma\ge1\) 于壁，则在原球面 \(Y_{c\lambda}*\sigma'\ge c\)。由两核单调性，\((D_\lambda*\sigma)\circ T\ge C_1^{-1}D_{c\lambda}*\sigma'\)。对任意源点距原点 \(b\)，半径 \(a\) 球面上 \(Y_\beta\) 的均值与 \(N\) 均值之比为
\[
  e^{-\beta\max(a,b)}
  \frac{\sinh(\beta\min(a,b))}{\beta\min(a,b)}
  \le\frac{1-e^{-2\beta a}}{2\beta a}.
\]
  在零点取连续值。故 \(D_\beta\) 均值至少为 \(Y_\beta\) 均值的 \(\beta a\) 倍，因为 \(v\coth v\ge1\)。取 \(\beta=c\lambda\) 并积分得
\[
 \max_{\partial D}(1+\lambda^{-2})D_\lambda*\sigma
       \ \ge\ (1+\lambda^{-2})c^2\lambda a/C_1
       \ \ge\ 2c^2a/C_1>1 .
\]
* [分层支撑界](round-twenty-eight-pair.md)能识别此例。取 \(h=1,\lambda=0\)，任一方向 \(n\)。远场只是系数一致有界的一阶和三阶球谐，故在其复球延拓上至多按 \(O((1+t)^3)\) 增长。传播和倏逝两项能量都一致有界。若为平面波匹配，式 (3) 强制 \(\sqrt L=O(\sqrt{\log(2+L)})\)，而 \(L\ge R-1\) 趋于无穷。该界保留了支撑层上总场的真实复值关系，刚好避开 (4) 的信息损失。
