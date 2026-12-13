# 第七十一轮　符号失配如何迫使双相指数放大

[总报告](round-seventy-one.md) · [上轮临界定理](round-seventy-critical.md) · [相位例外集](round-seventy-one-phase.md) · [真实散射极点](round-seventy-one-poles.md)

## 1　假设和结论

所有实体均为三维有界非空连通光滑域，外域连通。用 \(U_X\) 表示对一束 \(e^{ikd\cdot x}\) 的总场，\(k>0,\ d\in S^2\)，壁上 Dirichlet 零迹、散射修正 Sommerfeld 出射，向实体补零。取法向从实体指向外域。每次精确匹配都要求同一束波、全部观测方向的复远场相等。屏蔽势 \(V_X\) 在闭实体上为一，外部解衰减的 \((-\Delta+1)V_X=0\)，测度为 \(4\pi\mu_X=(-\Delta+1)V_X\)。

固定 \(D\)，设 \(\overline J_n\subset I_n,\ \overline I_n,\overline D\subset B_L\)，\(\mu_{I_n}\rightharpoonup\mu_D\) 于闭球，\(I_n,J_n\) 在 \((k_n,d_n)\) 精确匹配，且
\[
 \limsup k_n^2\le\lambda=\lambda_2(D),\qquad d_n\to d .
\]
特征值按重数从 1 计。第 70 轮已给 \(k_n^2\to\lambda=\lambda_3(D)\)。当 \(D=B_R(0)\) 时，比较体仅需不同于参考体，不预设内含及大小，最终严格内含由[球形中心定理](../../experiments/danus/signed-runs/round70-sphere/fa72337437eacbb6.md)保证。

令 \(Q_n=I_n\setminus\overline J_n\)，\(P_D\) 为 \(D\) 的整个 \(\lambda\) 特征空间的 \(L^2\) 正交投影，模态补零。在 \(Q_n\) 中选真实两相的实规范正交基 \(f_{in}=\Re(c_{in}U_{J_n})\)，再补零。定义
\[
\begin{aligned}
 M_n&=\inf_{|b|=1}\|\Re(bU_{J_n})\|_{L^2(Q_n)},\\
 h_n&=|I_n\setminus D|+\sum_{i=1}^2
  \left(\|f_{in}-P_Df_{in}\|_{H^1(\mathbb R^3)}^2+
   \int_{\partial D}|f_{in}|\,dS\right),\\
 e_n&=(k_n^2-\lambda)_++|I_n\setminus D|.
\end{aligned}
\]
\(h_n\) 含模态信息，\(e_n\) 只用参考体和频率。所有常数均按固定单位制，未作无量纲数值估计。

假定极限实验的 \(q_D=\partial_\nu U_D\) 满足如下条件。对任意实独立的第二模态 \(u_1,u_2\) 和不全为零的复常数 \(a_1,a_2\)，向量
\[
 P=(\Re(a_i q_D))_{i=1,2},\qquad R=(\partial_\nu u_i)_{i=1,2}
\]
的行列式不在整壁恒零。球满足此条件，因某条非极非赤道纬圈上 \(P\) 是固定非零向量，而独立一次球谐在此圈的值张成二维。对任意固定光滑中心，[相位分离定理](round-seventy-one-phase.md)排除了至多有限个实方向之外的所有平行可能。事实上，若 \(a_i\) 实秩一，垂直于其像的内模态组合在外侧相位非零的开片上有零 Cauchy 数据，矛盾。秩二时将系数实映射求逆，内侧复组合 \(u\) 必须满足 \(\Im(\overline{\partial_\nu u}\,q_D)=0\)。这正是相位定理控制的情形。

本轮得到
\[
 0<h_n\le C e_n\to0,\qquad
 M_n\ge C_0\exp(c_0/\sqrt{h_n})
       \ \ge C_0\exp(c_1/\sqrt{e_n}) .
 \tag{1}
\]
[模态版指数下界](../../experiments/danus/signed-runs/round71-amplify/acda60b46061e6f6.md)已入图。[用单侧体积控制投影偏差的稿件](../../experiments/danus/signed-runs/round71-spectral/proposal.json)有[肯定文字复核](../../experiments/danus/signed-runs/round71-spectral/verification.json)，验证进程结束时出现 Invalid prompt，[网关 HTTP 500](../../experiments/danus/signed-runs/round71-spectral/receipt.json)，未入图。故 (1) 的 \(e_n\) 版本依赖以下纸笔证明。临界球的量词允许任意变化方向，由紧性逐列提取。

## 2　单侧体积为何够用

以下无需精确匹配。对任意连通光滑 \(Q\subset B_L\)，设 \(t\) 为重数至少二的 Dirichlet 特征值，\(m=|Q\setminus D|,\ e=(t-\lambda)_++m\) 足够小。先有
\(\lambda_1(Q)\le\lambda-g,\ g>0\) 一致。否则取 \(e\to0\) 且基态能量趋 \(\lambda\)，添上 \(t\) 的两列。三列弱 \(H^1\) 强 \(L^2\) 极限支撑在 \(\bar D\)，这是由外部体积和 \(L^6\) 界给出的。取与 \(D\) 基态正交的非零组合 \(u\)，必为第二模态。以相应的移动组合和任意一列的平方和开根号测试基态，得极限满足 \(u\nabla v=v\nabla u\)。第二模态只有两个节域，三列极限不可能独立。细节同[第 70 轮第 2 节](round-seventy-critical.md)，那里只需支撑条件与 Rayleigh 商。

写 \(A(v)=\|\nabla v\|_2^2-\lambda\|v\|_2^2\)。对 \(r\in H^1_0(B_L)\) 正交于 \(D\) 基态及整个第二空间，有
\[
 A(r)\ge c\|r\|_{H^1}^2-C\|r\|_{L^2(B_L\setminus D)}^2 .
\]
否则取单位 \(H^1\) 范数、右侧系数 \(1/n,n\) 的反例。极限属于 \(H^1_0(D)\)，不为零，因为 \(A(r_n)=1-(1+\lambda)\|r_n\|_2^2\)。极限能量不正，违背下一不同特征值的下界。若 \(r\) 只支撑在 \(\bar D\cup\bar Q\)，末项由 \(C m^{2/3}\|r\|_{H^1}^2\) 吸收。

令 \(f_0\) 为 \(Q\) 规范基态，\(f\) 为任一实规范 \(t\) 模态。取 \(v=a f_0+b f\) 规范且正交于 \(D\) 基态。令 \(r=v-P_Dv\)。沿固定的外法线段作基本定理，再对线段端点平均。因为 \(v=r\) 于外侧，\(v,\nabla v\) 在 \(Q\) 外几乎处处为零，
\[
 \int_{\partial D}|v|\le C\sqrt m\,\|r\|_{H^1}.
\]
在 \(D\) 内对 \(P_Dv\) 分部积分，交叉项恰是 \(v\) 与 \(2\partial_\nu P_Dv\) 的壁面配对。由有限维光滑界和 Young 不等式，
\[
 c'\|r\|_{H^1}^2-C'm\ \le A(v)
   =a^2(\lambda_1(Q)-\lambda)+b^2(t-\lambda)
   \le (t-\lambda)_+-g a^2 .
\]
另有 \(A(v)\le t-\lambda\)，故 \(t\ge\lambda-C'm\)。上式给 \(\|r\|_{H^1}^2+a^2\le C e\)，从而 \(|b|\ge1/2\)。减去基态成分后，同样的范数与迹估计适用于 \(f\)。应用于 \(Q_n\) 的两列并用 \(|Q_n\setminus D|\le|I_n\setminus D|\) 得 \(h_n\le C e_n\)。不需要估计 \(|D\setminus Q|\) 的速率。

## 3　薄区域的指数衰减

[局部定理](../../experiments/danus/signed-runs/round71-small/d55c355bb676aa0f.md) · [复核](../../experiments/danus/signed-runs/round71-small/verification.json)

设 \(f\) 为补零的实规范 Dirichlet 模态，特征值 \(t\le K^2\)，\(v=f_-\)。在一固定立方体 \(C_b\) 中负区体积至多 \(h\)。在严格较小同心立方体 \(C_a\) 上，
\[
 \sup_{C_a}v+((\Delta+t)v)(C_a)\le C\exp(-c/\sqrt h).
 \tag{2}
\]
这里 \((\Delta+t)v\) 为正测度，支配全壁 \((\partial_{\nu_Q}f)_+dS\)，由对 \(-f\) 作正部凸截断得到。对 Lipschitz 截断有
\[
 \int|\nabla(\chi v)|^2=\int (|\nabla\chi|^2+t\chi^2)v^2 .
\]
由 Sobolev 和 \(h^{2/3}\) 因子，可吸收 \(t\) 项。取边长步长 \(\ell=A\sqrt h\)，在中间固定宽度带内分同心立方层，半边长为 \(\ell\) 的整数倍。占用超过 \(\ell^3/2\) 的层至多 \(2h/\ell^3\)。固定 \(A\) 足够大，至少 \(c/\ell\) 层的占用不超过这个阈值。在每个这样的层中，每个边长 \(\ell\) 的网格立方体至少一半为零，故 Poincaré 给 \(\int v^2\le C\ell^2\int|\nabla v|^2\)。设 \(E_j\) 为半边长 \(j\ell\) 以内的梯度能量，截断恒等式给
\[
 E_j\le C(E_{j+1}-E_j).
\]
在其余层只用单调性。迭代得到指数小量。对第四坐标 \(s\) 作次调和提升 \(e^{\sqrt{2t}s}v^2\)，均值不等式给点态界，再用固定截断测试正测度即得 (2)。

## 4　从真实 Cauchy 数据读出矛盾符号

第 70 轮给 \(f_{in}\) 子列强收敛于独立 \(u_i\)，故 \(h_n\to0\)。取 \(s_n=(\sum |c_{in}|^2)^{1/2}\)，再取 \(c_{in}/s_n\to a_i\)。由第 1 节的条件，可选一固定单位实组合 \(b\) 及一小片，使 \(b\cdot P>0,\ b\cdot R<0\)。对 \(f=\sum b_i f_{in}\)，其投影 \(P_D f\) 在壁内有严格正斜率。在壁片上一固定宽度 \(t_0\) 的内领圈有 \(P_Df(p-t\nu)\ge B t\)，其中 \(B>0\)。记 \(w=f-P_Df\)。若 \(f(p-t\nu)<0\)，则
\[
 B t\le |f(p)|+\sqrt t
    \left(\int_0^{t_0}|\nabla w(p-r\nu)|^2\,dr\right)^{1/2}.
\]
故负区沿该段的长度至多
\(2|f(p)|/B+B^{-2}\int_0^{t_0}|\nabla w|^2dr\)。
外侧体积至多 \(|I_n\setminus D|\)。负区在小立方体中总计 \(O(h_n)\)。

精确同测使 \(f\) 在移动外壁上的法导恰为 \(s_n\Re(\sum b_i(c_{in}/s_n)q_{I_n})\)。与一个固定非负小截断配对后，除以 \(s_n\) 的结果趋向严格正数。这一步只用[外场收敛](../../experiments/danus/signed-runs/round69-center/9b94add94ea1cd6c.md)及补零跳跃公式，允许外壁高度褶皱。由 (2) 得 \(s_n\le C\exp(-c/\sqrt{h_n})\)。若 \(h_n=0\) 沿子列成立，可把任意正小量用作体积上界，直接矛盾。单位实相在规范列中的系数长度至少 \(1/s_n\)，得到 (1)。子列选出的壁片不必事先固定，若不存在一致正指数常数，取 \(\sqrt{h_n}\log(1/s_n)\) 趋零的反例子列重复即可。

## 5　球形中心的两条通道检验

[路径定理](../../experiments/danus/signed-runs/round71-passage/fd2727b72991da4a.md) · [复核](../../experiments/danus/signed-runs/round71-passage/verification.json)

在球面任取既不重合也不对径的 \(p_1,p_2\)。存在固定小 \(\rho>0\)，令
\(A_i=B(p_i-\rho p_i/(2R),\rho/10)\)。
对每个充分大的 \(n\)，至少有一个 \(i\)，使从 \(A_i\) 出发、在 \(B(p_i,\rho)\setminus\overline J_n\) 中到达 \(\overline I_n\) 外的任意可求长路径，只要起点离 \(\overline J_n\) 至少 \(C h_n\)，就有
\[
 \int_\gamma\frac{ds}{\min(\rho,\operatorname{dist}(x,\overline J_n))}
       \ge c/\sqrt{h_n} .
 \tag{3}
\]
指标 \(i\) 可随 \(n\) 变化。特别地，不能在两个指定位置同时存在长有界、全程净空除以 \(\sqrt{e_n}\) 趋无穷的通道。例如两个开孔的净空即使随 \(n\) 缩小，只要都满足这个速率和通路条件，也被排除。

证明选一列并取正负号，使其极限在两点之一有严格正内向斜率。否则两个独立一次球谐都垂直于两条非平行向量。由规范标架紧性得统一常数。重复第 4 节的体积论证和 (2)，该列负部在较大固定邻域指数小。真实场 \(F=\Re(c_{in}U_{J_n})\) 与此列之差是同系数的外场实相，也由 (1) 和[外体一致界](../../experiments/danus/signed-runs/round69-overlap/348db8446d16d062.md)指数小。于是
\(H(x,s)=e^{k_ns}F(x)+C'\exp(-c'/\sqrt{h_n})\)
在通路附近为正调和函数。起点周围半径 \(C h_n/4\) 小球内，投影有正下界，因 \(\|f-P_Df\|_6\le C_1\sqrt{h_n}\)，实际模态低于该下界一半的体积至多 \(C_2 h_n^3\)。取 \(C\) 足够大，一次 Harnack 得起点值有正下界。终点处仅剩指数小量。将正调和函数对数梯度的内点估计沿路径积分即得 (3)。

这项排除利用了同一真实实相在墙内和墙外都解方程。第 70 轮的逼近及本轮有限观测构造不能把任意角阶近似误差直接放进这条恒等式。
