# 第 322 轮　用同一束行波在两壁上的实功排除扩张横宽

[实核和局部容量](sparse-322.md) · [整壁带相位传递](transfer-322.md) · [固定横宽旧定理](../audit-20261212/round-fifty-two-tube.md) · [可滚入球](../audit-20261212/round-forty-seven-coupling.md)

## 1　结论和量词

沿用[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)全部条件。全篇长度乘 \(k\) 后波数为一，容量为核 \(1/r\) 的 Newton 容量。设一件 \(D\) 在某直圆柱内，横半径 \(B\ge2\)，实际轴向投影区间长 \(l\)。沿此轴坐标为 \(t\)，记
\[
        \eta=\sup_{j\in\mathbb Z}\operatorname{cap}
                     (\partial D\cap\{|t-j|\le2\}).
\]
有绝对常数 \(c_*>0\)，对每个固定的 \(P<\infty\) 存在 \(\eta_*(P)>0\)，只要
\[
   \eta\le\eta_*(P),\quad \eta\log B\le c_*,
                \qquad\eta\log(2+l)\le P ,                                  \tag{1}
\]
则任何不同同测对的填充并体 \(H=\mathbb R^3\setminus G\) 必不凸。这里 \(G\) 是无界公共外域。尤其排除每一件不同的凸比较体 \(O\)，无论是否预设嵌套。入射方向任意，常数对方向一致。

最后一句用[第 47 轮 §2](../audit-20261212/round-forty-seven-coupling.md)。沿管轴定格，每个闭单位格满足其容量假设。凸比较体外任取 \(x\)，取从最近点指向 \(x\) 的单位向量 \(n\)。令 \(y=x+2an\)，则沿 \(n\) 可滚至无穷远，且 \(\operatorname{conv}(\{x\}\cup\bar B_a(y))\) 由同一超平面与比较体分离。故该文 \(V_a=X\)，余下的 \(T\) 为空。以该文 (1) 对频率平方一计数，即知 \(D\subset O\)，所以 \(H=\bar O\)。此处不需要额外证明严格包含。

固定横宽已有更强的[第 52 轮](../audit-20261212/round-fifty-two-tube.md)，可排除任意比较体且不限轴长。(1) 允许 \(B\) 无界，且不要求稀疏壁在一条固定形状的放大曲线附近。这里 \(P\) 可以任意大，不能把 \(\eta_*\) 当作与 \(P\) 无关。以下先证明填充体版本。

## 2　用外壁确定带符号的前向积分

反设有 \(\eta\to0\) 的不同同测对，满足两条对数限制且 \(H\) 凸。记
\[
 p(y)=e^{id\cdot y},\quad q=\partial_\nu U_D\,dS,\quad
 N=\|q\|_{H^{-1}},\quad S=\|q\|_{\rm TV}/(4\pi),\qquad
               F=\Re\int\bar p\,dq .
\]
使用零延拓 \(U_D=p-\Phi*q,\ \Phi(x)=e^{i|x|}/(4\pi|x|)\)。由 Rellich 和唯一延拓仅在 \(G\) 内取得等场，故在 \(\partial H\) 有 \(\Phi*q=p\)，在 \(\partial D\) 同样成立。直径记 \(L=\operatorname{diam}H\ge l\)。选直径端点 \(0,Le\)，取向使 \(d\cdot e\ge0\)，令 \(z=e\cdot x,\ R=\max_H|x-ze|\)。平移同时作入射常相位归一，不改变 \(F\)。不同同测给至少一个非空差室，沿垂直于 \(e\) 的直线用零迹 Poincaré 得 \(R\ge\pi/2\)，详见[第 320 轮](chords-320.md)的补零论证。

若 \(l\) 有界，容量次可加性给 \(\operatorname{cap}\bar D\le C(1+l)\eta\to0\)，不可能有不同同测体。这里用满体和壁的 Newton 容量相同，以及[第 313 轮](pair-313.md)的小容量结论。故 \(l\to\infty\)。由[局部容量稿](sparse-322.md)得
\[
 S\le C_P\eta l,\qquad N\le C\sqrt{\eta l},\qquad |F|\le C\sqrt{\eta l}\,N.     \tag{2}
\]
因 \(l\le L\)，前两项对 \(S\) 给 \(S=O_P(L/\log L)\)，用到 \(x/\log x\) 在充分大处递增。

令 \(\theta=|d-(d\cdot e)e|\)，轴向入射用 \(\theta^{-1}=\infty\)。由[带相位传递稿](transfer-322.md)，
\[
 \ell=\log\frac{\min(L,\theta^{-2})}{R^2}\gtrsim_P \log L,\qquad
 4\pi L\int_0^1\chi(s)\,ds
          =\ell\int\chi(z/L)\bar p\,dq+o_\chi(L)                              \tag{3}
\]
对每个固定的内紧支光滑函数均成立。特别 \(R^2/L+\theta^2 R^2\to0\)。取一个非负非零试验，得 \(S\gtrsim L/\log L\)。由 (2) 及 \(l/\log l\) 的界，\(L\le C_P l\)。例如若 \(L/l=x\to\infty\)，则 \(x\log l/\log L=x/(1+\log x/\log l)\to\infty\)。故
\[
       \eta l\asymp_P L/\log L,\qquad
       \eta\log L=O_P(1),\qquad \eta\log L\gtrsim_P1 .                        \tag{4}
\]

现在把两根轴对齐到足够精度。由[第 28 轮](../audit-20261212/round-twenty-eight-screen.md)的截断检验，存在绝对 \(c_0>0\) 使 \(\eta\log(2+l)\ge c_0\)。的确，取各片覆盖壁的平衡荷之和，在该文截断半径一处对 \(1/(1+|t-j|)\) 求和即得，必要时取稍大的开邻域再用容量外正则。取 \(c_*\) 小于 \(c_0/8\) 且满足局部容量稿和下文再定位后的要求，则 \(B=O(l^{1/8})\)。以 \(D\) 轴向两端的点连线比较两轴，管轴与 \(e\) 的夹角正弦至多 \(C(B+R)/l=o(1)\)，管轴正向可重选。落在 \(z\le2\epsilon L\) 或 \(z\ge(1-2\epsilon)L\) 的源，必在管轴投影两端总长 \(O(\epsilon L+B)\) 的区间内。因为 \(z\) 是 \(t\) 乘两轴夹角的余弦再加常数及 \(O(B)\)。取光滑 \(0\le\chi\le1\) 于 \([2\epsilon,1-2\epsilon]\) 为一、支在 \((\epsilon,1-\epsilon)\)，导数 \(O(1/\epsilon)\)。以局部容量稿的片上测试估计
\[
 \left|\int(1-\chi(z/L))\bar p\,dq\right|
     \le C\sqrt{\eta(\epsilon L+B+1)}N
     \le C_P(\sqrt\epsilon+o(1))L/\log L .
\]
固定 \(\epsilon\) 时试验的一阶导数最终有绝对界，只对碰支撑的片求和。将此代入 (3)，先随反例序列取极限，再令 \(\epsilon\downarrow0\)，得
\[
                     F=(1+o(1))\,4\pi L/\ell .                              \tag{5}
\]
此处不能把 \(\|q\|_{\rm TV}\) 与带相位实部互换。

## 3　内壁分出的长程能量

记上述管轴的单位向量为 \(v\)，\(\alpha=d\cdot v\to1,\ b=|d-\alpha v|\)。由两轴比较和 \(B^2+R^2=o(l)\)，得
\[
 b\le\theta+C_P(B+R)/l,\qquad
 \min(l,b^{-2})\ge c_P\min(L,\theta^{-2}).
\]
这里可用 \(|d\times v|\le |d\times e|+|v-e|\)。分两种情形选取用于实核的轴线。

* 若 \(B\le R\)，直接用 \(v,t\)，跨度 \(l_0=l\)，半径 \(B_0=B\)，\(\alpha,b\) 同上。
* 若 \(B>R\)，改用 \(e,z\)，跨度 \(l_0\) 为 \(D\) 实际 \(z\) 跨度，半径 \(B_0=\max(2,R)\)，取 \(\alpha=d\cdot e,\ b=\theta\)。此时旧轴与新轴横向偏差对 \(D\) 上任意两点的坐标差造成的误差为 \(O_P(B^2/l)=o(1)\)，用 \(1-e\cdot v=O_P(B^2/l^2)\) 及旧横向跨度 \(2B\) 即得。每个新轴片由至多三个旧轴片覆盖。

取新轴向投影区间为 \([0,l_0]\)，平移只需把片容量上界乘一个绝对常数。于是 \(l_0\asymp_P L,\ l_0\le L,\ B_0\le B,\ B_0\le2R\)，将 \(c_*\) 在开始时取足够小就可再用[局部容量稿 (2)](sparse-322.md)。统一记新坐标为 \(t\)，令 \(T=B_0^2\)，有
\[
 \Lambda=\log(\min(l_0,b^{-2})/T)\ge\ell-O_P(1),\qquad
 b B_0=o(1),\qquad F\ge N^2/2+\langle q,K_T*q\rangle .                         \tag{6}
\]
最后一项只看新轴向推前。以新轴起点 \(x_0\) 记 \(p_0(t)=e^{id\cdot x_0+i\alpha t}\)，在全部源上 \(|p-p_0|\le b B_0\)。由 (2)、(4)、(5) 得实部 \(\Re\int\bar p_0\,dq=(1+o(1))F\)。

固定 \(0<\delta<1/4\)，在实轴区间 \(J=[-\delta l_0,(1+\delta)l_0]\) 上取 \(dg=p_0(t)\,dt\)。对 \(0\le t\le l_0\) 一致有
\[
 (K_T*g)(t)=p_0(t)(\Lambda+O_\delta(1))/(4\pi),\qquad
 0\le \langle g,K_T*g\rangle\le(1+2\delta)l_0(\Lambda+O(1))/(4\pi).              \tag{7}
\]
确实去掉 \(4\pi\) 与平面波相位后积分核为
\(\tfrac12(e^{i(1-\alpha)s}+e^{-i(1+\alpha)s})/\sqrt{T^2+s^2}\)。
任意单侧从零到 \(A\le2l_0\)，小于 \(T\) 的部分有界，以上将分母换为 \(|s|\) 的误差积分有界。对频率 \(\omega\) 在 \(1/|\omega|\) 前将指数换成一代价有界，之后分部积分又有界。故单侧积分为
\[
 \tfrac12\log_+\big(\min(A,(1-\alpha)^{-1})/T\big)+O(1)
\]
（\(A=0\) 解释为零），用到 \(1+\alpha\ge1\)。当 \(t\in[0,l_0]\) 两侧长度均至少为 \(\delta l_0\)，且 \(1-\alpha=b^2/(1+\alpha)\)。在更大的 \(J\) 内只用上界即得第二式。

用正定核的 Cauchy 不等式，(7) 的混合配对误差 \(O_\delta(S)=o(\Lambda F)\)，故
\[
 \langle q,K_T*q\rangle
       \ge (1-o_\delta(1))\frac{\Lambda F^2}{4\pi(1+2\delta)l_0} .
\]
这里 \(o_\delta(1)\) 表示固定 \(\delta\) 时趋零。除以 \(F>0\)，用 (5)、(6) 及 \(l_0\le L\)，再令 \(\delta\downarrow0\)，得
\[
 \liminf\frac{\langle q,K_T*q\rangle}{F}\ge1.
\]
但 (2)、(4)、(5) 同时给
\[
                   \frac{N^2}{2F}\ge \frac{F}{C\eta l}\gtrsim_P1 .
\]
这违反 (6)，证明定理。

## 4　增量和边界

最关键的输入是整壁相位强制 **带符号的实部** (5)。若仅用 \(\|q\|_{\rm TV}\ge4\pi L/\ell\)，在 \(\eta\log L\) 较大时不足以推出矛盾。若把 \(K_T\) 的正项全扔掉也没有矛盾。完整截断使两个正代价相加且不重复扣除同一能量。

例如可在长 \(l\) 的轴上取光滑图 \(X(t)=l^\gamma(\sin(t/l^\gamma),\cos(t/l^\gamma))\)，取半径 \(a=l^{-M}\) 的细管和固定形状缩放的光滑端帽。也可将[第 321 轮](tube-321.md)直管按 \((x,t)\mapsto(x+X(t),t)\) 整体变形。映射及逆一致 Lipschitz，Jacobian 为一，故在高四的任意壁片上取对数截断得 \(\eta\le C/(M\log l)\)。选任意固定 \(M>0\)，再取 \(0<\gamma<\min(1/8,c_*M/(2C))\) 即满足 (1)，可取 \(P\) 为依赖 \(M\) 的固定常数。横向宽度沿任何直轴都无法一致有界，因为若有此直轴，两个相隔接近 \(l\) 的端点迫使其与原轴夹角为 \(O(l^{\gamma-1})\)，但半圈内横向位移为 \(2l^\gamma\)。此光滑变形保持连通与外域连通。取 \(0<M<1/2\) 时体积和容量也趋于无穷（可用三维 Sobolev 容量下界）。该例说明固定半径直管假设的区别，不宣称已查遍所有其他判据。

当前限制有三处。长程正定核误差仍需 \(\eta\log B\) 小。用总变差处理两端和主项误差、再让正能量占实功的比例统一离零时使用了 \(\eta\log l\le P\)。在一般非凸填充体上不能把积分移到没有迹条件的人工凸顶图。本稿为项目内纸笔推导，尚未形式化或经外部同行评审。

**核对记录。** 另一份项目内 AI 审查对三稿的近奇核估计、相位和两段振荡、管轴变换、端点截断与第 47 轮的调用逐项反查。依核对意见写明凸体的空谱窗论证。该核对不等于独立同行评审。
