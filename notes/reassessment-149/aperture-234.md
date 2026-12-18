# 第 234 轮　支撑差、实际角度与内壁法导的投影加权下界

[第 233 轮全秩穿越](slope-233.md) · [第 6 轮一般横向界](../audit-20261212/round-six-tube.md) · [第 6 轮秩一界](../audit-20261212/round-six-standing.md) · [第 43 轮薄层下界](../audit-20261212/round-forty-three-barrier.md)

## 1　可直接检验的固定对不等式

保持原题。令 \(h_O(e)-h_I(e)=\Delta>0\)，\(e\) 为实单位向量。取 \(v\perp e\) 为实单位向量，使 \(v\cdot d=b=\sqrt{1-(e\cdot d)^2}\)。当 \(b=0\) 任取。记 \(\pi=\pi_{v^\perp}\)，\(q=\partial_\nu U_I\)，\(M=\|q\|_1/(4\pi)\)，\(\kappa=k\Delta\)。对任意支撑点 \(p\in\bar O,\ e\cdot p=h_O(e)\)，同测要求对每个 \(0<\theta<1\)
\[
 \begin{aligned}
 K(\kappa,b,\theta)
  &=\max_{0\le u\le1}
     \frac{\sqrt{1-u^2}\exp[-\kappa\theta(b-u)]}
          {\sqrt{1-\theta^2(1-u^2)^2}},\\
 \frac{1}{K(\kappa,b,\theta)}
  &\le\frac1{4\pi}\int_{\partial I}\frac{|q(w)|}{|\pi(p-w)|}\,dS_w
  \le\frac1{4\pi}\int_{\partial I}
      \frac{|q(w)|}{\Delta+h_I(e)-e\cdot w}\,dS_w
  <\frac{M}{\Delta}.                                           \tag{1}
 \end{aligned}
\]
容许 \(\theta\downarrow0\)。特别有
\[
 M>\Delta\exp\!\left(\frac{b^2\kappa^2}{2(2+\kappa^2)}\right),\qquad
 M>\Delta\sqrt{\frac{2\exp(1)\kappa}{3\sqrt3}}\quad(b=1).          \tag{2}
\]
第二项只用于横向。\(b=0\) 时 (1) 的直接极限恢复实点三角界，没有角增益。两件可以不嵌套，不需要物理实相整延拓。对只有一次测量的原题，右端可由给定参考件的正问题计算，未声称用无误差有限采样重建法导。

## 2　常高度公共根与核估计

用第 233 轮的 \(y_0,\delta,t,z=s+i\tau\)。对任意 \(0<\tau<\delta\)，闭带 \(|\Im z|\le\tau\) 的公共零点有界，因为核的指数模不超过 \(e^{k\tau}\)，分母在实无穷远一致增大。起点至少两个持续公共根，远端没有。若上下边均无持续根，§3 的局部守恒迫使根数恒定。故上边至少有一个公共根，下边由共轭给出。这里只用存在性，无须正常截距。取 \(\tau=\theta\delta\)。

在该上边根处用入射项模为 \(e^{kb\tau}\) 的 \(G\) 方程。每个 \(w\) 写 \(r_w=A+iB\)，令 \(\rho=|y_0+te-\pi w|\ge |y_0-\pi w|\ge\delta\)。\(A>0\)。置 \(u=B/\tau\)，则
\[
       s-v\cdot w=Au,\qquad
       (1-u^2)(A^2+\tau^2)=\rho^2,\qquad
       |r_w|^2=\frac{\rho^2}{1-u^2}-\tau^2(1-u^2).
\]
故 \(|u|<1\)，且
\[
 \frac{\exp(k(B-b\tau))}{|r_w|}
          \le\frac{K(k\delta,b,\theta)}{|y_0-\pi w|}.
\]
负 \(u\) 用 \(|u|\) 控制。积分三角不等式后，从 \(O\) 内取点趋于指定 \(p\)，用其投影作 \(y_0\)。因 \(\delta\to\Delta>0\)，分母一致离零，得到 (1)。最末严格号来自 \(e\cdot w<h_I(e)\) 的非空开壁片上法导不能恒零，否则零 Cauchy 数据与入射矛盾。

## 3　显式常数与大参数极限

令 \(\theta=b\kappa/(2+\kappa^2)\)，有 \(\theta^2\le1/8\)。由 \(-\frac12\log(1-\theta^2)\le\theta^2\) 及 \(\frac12\log(1-u^2)\le-u^2/2\) 得
\[
 \log K\le-\kappa\theta b+\theta^2+(\kappa\theta)^2/2
          =-b^2\kappa^2/[2(2+\kappa^2)] .
\]
若 \(b=1\)，用 \(\sqrt{1-u^2}\le\sqrt{2(1-u)}\)，得到 \(K^2\le 1/[\exp(1)\kappa\theta(1-\theta^2)]\)。取 \(\theta=1/\sqrt3\) 即得 (2)。

还有精确的主项，均是对本检验本身的优化，未声称物理可达。

* 固定 \(0<b<1\)，取 \(\theta=b/[\kappa(1-b^2)]<1\)。对数分子严格凹且在 \(u=b\) 达峰，故 \(1/K\ge\sqrt{1-\theta^2}/\sqrt{1-b^2}\)。任意 \(\theta\) 代 \(u=b\) 又给 \(K\ge\sqrt{1-b^2}\)。因此当 \(\kappa\to\infty\)，最优系数趋于 \(1/|e\cdot d|\)。
* 若 \(b=1\)，设 \(x=1-u,\ P=1-u^2\)。则 \(P\le2x e^{-x/2}\)，\(P^2\le(32/27)x\)，后式用 \(x(2-x)^2\) 在 \(x=2/3\) 达峰。凸函数 \(-\log(1-\theta^2 y)\) 在 \([0,1]\) 受弦控制。于是
\[
 L=\kappa\theta+\tfrac14-\tfrac{16}{27}\log(1/(1-\theta^2))>0
 \quad\Longrightarrow\quad K^2\le\sup_{x\ge0}2x e^{-2Lx}
          =1/[\exp(1)L].
\]
取 \(\theta=\sqrt{1-1/\kappa}\) 得 \(L/\kappa\to1\)。反向，任意 \(\theta\) 代 \(x=1/(2\kappa)\) 得 \(K^2\ge(1-1/(4\kappa))/(\exp(1)\kappa)\)。最优 \(1/K\) 渐近于 \(\sqrt{\exp(1)\kappa}\)。

**比较。** 第 6 轮一般横向标量界为
\(M/\Delta\ge\exp(\kappa\Delta^2/[8\sqrt2(D+\Delta)^2])/\sqrt2\)，\(D=\operatorname{diam}\bar I\)。例如 \(\kappa=4\)，该右端至多 \(\exp(1/(2\sqrt2))/\sqrt2\)，小于 (2) 的第二项系数。固定 \(D/\Delta\) 且 \(\kappa\to\infty\) 时旧指数最终更大。这里比较的是标量阈值，未证明存在物理体恰位于两阈值之间。第 6 轮另一个秩一检验直接测远幅能量，还带实际插值约束，不能由 (1) 替代。第 43 轮给一般嵌套的支撑差下界，和本轮上界尚无普遍冲突。

## 4　有正裕量的斜率

在 \(e\perp d,\ v=d\) 时，取第 233 轮的起点和 \(0<a_0<a_1<B<\delta\)。取 \(T>0\) 使
\[
          (\delta-B)(\delta+B+2T)>M^2 .
\]
若 \(t\ge T,\ |\Im z|\le t+B\)，则 \(\min|r_w|>M\)。大入射项对应的方程除以其模后，指数因 \(|\Im r_w|\le|\Im z|\) 至多为一，故无公共零。现在只在 \([0,T]\) 作第 233 轮的穿越计数，取任意 \(0<\gamma\le(B-a_1)/T\)，上边为 \((1+\gamma)t+a\)。除至多可数个 \(a\in[a_0,a_1]\) 外，必有
\[
        a_0\le\Im Z(t)-t\le B,\qquad \Im Z'(t)>1+\gamma .
\]
这些点都在同一紧区，实轴向坐标由分母下界控制。若 \(T\) 增大，裕量相应减小。未对任意几何声称统一正裕量。

**复核。** 独立 AI 复算了恒等式、严格号、两项显式常数及角度极限。本轮没有证明对所有物理源都违反上述界。

[Lean 模块](../../InverseScattering/AxialMultiplicity.lean)核验 §2 的复距离实代数恒等式以及[第 232 轮](count-232.md)的有限计数。后者将每个局部因子中的非实根按共轭成对作为输入，以壁根增加量加其余实根减少量进行净计数，直接得两侧下界。[全量构建](../../experiments/devcloud/20261216T142907Z-d00cbc91/run.log) 4251 项通过，[四项公理](../../experiments/devcloud/20261216T142907Z-d00cbc91/lean-axioms.log)。根的解析延拓、所有事件的完备性、核积分与真实散射推论均未形式化。
