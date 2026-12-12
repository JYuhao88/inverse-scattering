# 第二十九轮　真实平面波的横截面积与上下游壁源

[双壁对照](round-twenty-nine-model.md) · [R28 单侧壁源与容量](round-twenty-eight-balanced.md) · [R28 分层支撑界](round-twenty-eight-pair.md)

真实单位行波在每个垂直于入射方向的平面上相位恒定。利用这一条，内含半径 \(a\) 圆盘的横截面就要求壁源总量至少为 \(k\pi a^2\)。再加入沿传播方向的导数，即可分开读取截面上游和下游的壁源。若两个同测实体的投影不同，独占投影的那一方要在下游再支付一份相同量级的壁源。

[英文命题与证明](../../experiments/danus/signed-runs/round29-slice/proposal.json) · [Danus 事实 2a41e8127f231925](../../experiments/danus/signed-runs/round29-slice/2a41e8127f231925.md) · [独立 AI 审核 634955b100fb1762](../../experiments/danus/signed-runs/round29-slice/verification.json)

第 1 至 4 节为 Danus 文本审核通过的数学推导，未作 Lean 内核验证。第 5 节给出在同轮对照中的直接应用。

## 1　物理量与一张横截面

给定三维非空有界连通光滑声软体 \(D\)，外域连通，波数 \(k>0\)，实单位方向 \(d\)，总场的入射为 \(P=e^{ikd\cdot x}\)，散射部分满足 Sommerfeld 条件。依旧向体内补零。取实体外法向，记
\[
 q_D=\partial_\nu U_D,\qquad N_D=\int_{\partial D}|q_D|\,dS=4\pi M_D,\qquad
 S_D=\Phi*(q_D\,dS),\quad \Phi(x)=\frac{e^{ik|x|}}{4\pi |x|}.
\]
分布公式 \((\Delta+k^2)U_D=q_D\,dS\) 和全空间出射唯一性给
\[
     U_D=P-S_D,\qquad S_D=P\quad\text{在 }\bar D .
\]
闭体上的等号用单层势连续性。其导数等号下文只在开实体内使用。写 \(y_d=y\cdot d\)，\(\Pi y=y-y_d d\)，平面测度均为 \(d^\perp\) 上通常的面积。

给定有限多个紧凸平面集 \(E_j\)，满足 \(E_j+t_jd\subset\bar D\)。从 \(\Pi y\) 发出的平面射线中，取与 \(E_j\) 有正长度交段的方向集合 \(\Theta_j(y)\)，用弧度记其角度总量 \(\alpha_j(y)\)。则对任意非负权 \(w_j\) 有
\[
 \boxed{\quad k\sum_j w_j|E_j|
 \le\frac1{2\pi}\int_{\partial D}|q_D(y)|\sum_j w_j\alpha_j(y)\,dS_y .\quad}       \tag{1}
\]
单个 \(E\) 直接给出 \(N_D\ge k|E|\)。更一般地，若某个源点看到多个截面的投影重叠，就在该点按实际各角度相加，不能自行换成角度并集。

证明时固定 \(y\)，在平面 \(x=p+td\) 作极坐标 \(p=\Pi y+\rho\theta\)，令 \(h=t-y_d,\ r=\sqrt{h^2+\rho^2}\)。每个有交的方向只有一个区间，\(\rho\,d\rho=r\,dr\)。记对应端点的距离为 \(r_{j,-},r_{j,+}\)。积分 \(S_D=P\) 即得带相位的精确关系
\[
 4\pi ik\sum_j w_j |E_j|
 =\int_{\partial D}q_D(y)\sum_j w_j e^{-ikt_j}
  \int_{\Theta_j(y)}\big(e^{ik r_{j,+}}-e^{ik r_{j,-}}\big)\,d\theta\,dS_y .
\]
平面上奇核 \(1/r\le1/\rho\) 局部可积，所有集合有界，换序合法。每个端点差的模至多二，故得 (1)。本式允许横截面触及物理壁，不涉及法导跳跃。

## 2　上游读数及显式误差

取 \(f\in C_c^3(d^\perp)\)，要求 \(\operatorname{supp}(f)+td\subset D\)。写 \(H_j=\sup\|D^j f\|\)，用多线性算子范数。令 \(L\ge\operatorname{diam}D\)，
\[
 B_L=\frac32 LH_2+\frac58L^2H_3,\quad
 J_D^\pm=\int_{\partial D,\ \pm(y_d-t)>0}
                   e^{-iky_d}q_D(y)f(\Pi y)\,dS_y .
\]
有如下单次实验的复数估计
\[
 \boxed{ \left|J_D^-+2ik\int f(p)\,dp\right|\le \frac{B_L}k N_D . }          \tag{2}
\]
这里先把各点相位沿 \(d\) 方向消去再积分。正负号来自壁的外法向约定。

取算子 \(T=(1+\partial_d/(ik))/2\)，满足 \(TP=P\)。先在任意与壁相隔正距离的测试支集上推导，不要求它在实体内。假定 \(p\in\operatorname{supp}f,\ y\in\partial D\) 总有 \(|h|,|p-\Pi y|\le L\)。保持前一节极坐标，直接微分得
\[
 \rho\,T\frac{e^{ikr}}r
   =\frac1{ik}\partial_\rho
          \left[e^{ikr}\frac{1+h/r}{2}\right].                  \tag{3}
\]
左侧先对场点微分再限制到平面。原函数在 \(\rho=0\) 处的角度因子恰为上游一、下游零。若 \(h=0\)，则 \(\Pi y\) 的邻域内 \(f\) 为零，无端点贡献。

令 \(m_y(\rho)\) 为 \(f(\Pi y+\rho\theta)\) 对单位圆角度的均值。对 (3) 分部积分得
\[
 \begin{aligned}
 -2ik\int f(p)e^{-ikt}(T S_D)(p+td)\,dp
    &=J_D^-+\int_{\partial D}q_D(y)e^{-ikt}R_y\,dS_y,\\
 R_y&=\int_0^\infty e^{ikr}\frac{1+h/r}{2}m_y'(\rho)\,d\rho.
 \end{aligned}
\]
上游端点相位用 \(e^{-ikt+ik|h|}=e^{-iky_d}\)。由圆周平均消去一阶项，\(m_y'(0)=0\)，故
\[
 u(\rho)=m_y'(\rho)/\rho=\int_0^1 m_y''(v\rho)\,dv,\qquad
 |u|\le H_2,\quad |u'|\le H_3/2 .
\]
此函数延至零点且支于 \([0,L]\)。用
\(\partial_\rho e^{ikr}=ik(\rho/r)e^{ikr}\) 再分部积分一次，注意 \(r+h\le\rho+2L,\ |\partial_\rho r|\le1\)，得
\[
 |R_y|\le\frac1{2k}\left[
 (|h|+h)H_2+\int_0^L\big(H_2+(\rho+2L)H_3/2\big)d\rho\right]
 \le\frac{B_L}k .
\]
内部测试在其支集邻域上有 \(S_D=P\)，代入即证 (2)。

## 3　投影差区域需要下游补偿

设另一个满足同样光滑性、连通性和出射条件的声软体 \(C\) 对这一束平面波的全方向复散射远场与 \(D\) 相同。若还满足
\(\operatorname{supp}f\cap\Pi\bar C=\varnothing\)，取 \(L\ge\operatorname{diam}(D\cup C)\)，则
\[
 \boxed{ \left|J_D^+-2ik\int f(p)\,dp\right|
                \le\frac{B_L}k(2N_D+N_C). }                     \tag{4}
\]
两体可以严格嵌套、相切或相交，式中没有对曲率、可达性或高频近似的要求。

将测试高度改为两体沿 \(d\) 的最高点之上 \(\epsilon>0\) 处，沿用同一个 \(f\)。整个上方半空间都在无界公共外域，Rellich 与唯一延拓使 \(S_D=S_C\)，因而 \(TS_D=TS_C\)。此时全部源点都在上游。横向距离从原来的内部测试支集投影得到，纵向距离至多 \(L+\epsilon\)。两体分别用上一节对任意分离支集的公式，相减并令 \(\epsilon\downarrow0\) 得
\[
 \left|\int_{\partial D}e^{-iky_d}q_D f(\Pi y)\,dS
       -\int_{\partial C}e^{-iky_d}q_C f(\Pi y)\,dS\right|
     \le\frac{B_L}k(N_D+N_C).
\]
第二项因投影不交消失。第一项在 \(y_d=t\) 处的被积函数为零，恰好分成 \(J_D^-+J_D^+\)。结合 (2) 即得 (4)。

## 4　无需场增长假设的高频下界

取任意 \(k_n\to\infty,\ d_n\to d\)，测量方向均为实单位向量。投影 \(\Pi\) 按极限方向 \(d\) 定义。对固定 \(D\)，每次按该次的 \(k_n,d_n\) 计算 \(N_D\)，有
\[
 \liminf_{n\to\infty}\frac{N_D}{k_n}\ge 2|\Pi D|.                \tag{5}
\]
若固定 \(D,C\) 每次单独同测，另有
\[
 \liminf_{n\to\infty}\frac{N_D+N_C}{k_n}
       \ge4|\Pi(D\cup C)|.                                      \tag{6}
\]
(5)、(6) 只是前面逐实验界的渐近推论，不把多次测量当作原题的已知数据。

若左端有限，取实现该下极限的子列。这样相应的单个或两份质量自然为 \(O(k_n)\)。取趋于恒等的旋转把 \(d_n\) 送到 \(d\)。投影开集 \(A=\Pi D\) 的每一点都有小邻域，在某个固定高度将其闭包送入 \(D\) 内部，迟早也送入旋转后的 \(D\) 中。在 \(A\setminus\Pi\bar C\) 上还可令邻域闭包与另一体投影严格分离，此性质同样保持。

对上述邻域内的固定非负光滑 \(f\)，由 (2) 得
\[
 \frac1{k_n}\int_{\partial D}|q_D(y)| f(\Pi y)\,dS_y
       \ge2\int f-o(1).
\]
在 \(A\setminus\Pi\bar C\) 上，把不相交的上游、下游源点对 (2)、(4) 的贡献相加，系数二变为四。这里各自的高度可以不同，不需要随 \(n\) 改变测试函数。

任取 \(A\) 的紧子集，作有限覆盖和总和至多一、在此紧集总和为一的非负光滑分割。先相加再取极限，按面积内正则性即得 (5)。两体情形分别在 \(A\setminus\Pi\bar C\) 与 \(A\cap\Pi\bar C\) 取损失任意小的紧子集。两个紧集相互分离，故可将两组覆盖彼此分开，再各自分割。得到 \(D\) 一方至少贡献
\(2|A|+2|A\setminus\Pi\bar C|\)。
光滑壁的投影边界是零面积集，因为与直线横截的壁点必投影到实体投影的内部，所以边界只含壁面投影的临界值，可用 Sard 定理。又有 \(\Pi\bar C=\overline{\Pi C}\)。交换 \(D,C\) 并相加即得 (6)。

## 5　适用范围

[双壁对照](round-twenty-nine-model.md)的两体均有任意方向的半径 \(R\) 内含横截圆盘，而它们给出的两份 \(N_D\) 都是 \(O(R)\)。在 \(k=1\) 下，(1) 要求真实平面波有 \(N_D\ge\pi R^2\)，故足以识别该组壁源。这个应用不需要先恢复远场的相位。一般几何目前没有与 (2)、(4) 相冲突的普适壁源上界，也不能只由一束远场直接读出每个比较体的 \(N_D\)。因此本节给出必要条件，未闭合一般唯一性。
