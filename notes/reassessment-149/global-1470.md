# 第 1470 轮　实投影反号的幅度、整室方向性与波长窗内的平板

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [负半圈](../audit-20261212/round-110.md) · [两壁荷](common-1007.md)

**纸笔推导，待独立核查。** 在整室内允许翻转实相、涡线和任意谱重数。只测相对于入射方向的反号实投影幅度，允许反号集本身很大。若这个幅度相对于室内总场小，则在几乎全部按场质量抽取的波长窗内，出现横向铺开的半波列，单个半波的纵宽恰为 \(\pi/k\)。从而两条相隔近半波长的宽板上必须同时有强散射，例外集可按容量控制。给出固定单件的条件排除，未能对全体合法单件闭合。

## 1　实际两相与无量纲量

用 \(kx\) 作坐标，记 \(z=d\cdot x,\ P=e^{iz},\ \nabla_\perp=\nabla-d\partial_z\)。同测时令 \(X_i=\mathbb R^3\setminus\bar D_i\)，\(G\) 为两外域交的无界分支，取 \(\Omega=Q_i=X_i\setminus\bar G\) 或其中任一非空连通分支。真实场 \(U_i=P+S_i\) 在 \(\partial G\) 零值，因为在 \(G\) 两场相等且每个边点至少在一张原壁上。故 \(w=U_i|_{\Omega}\) 补零是 \(H^1_0(\Omega)\) 中的非零解。用连续性和局部 Lipschitz 界先截去 \(|w|\le\epsilon\) 再作光滑逼近即可。内域延拓保证任一非空室中场非零。隐藏公共分支分别保留两侧各自的场。严格嵌套 \(I\Subset O\) 取内件的室 \(O\setminus\bar I\)。

下文先对任意有界开集、任意非零 Dirichlet 模 \(w\) 证明。置
\[
 u=w/\|w\|_2,\quad a+ib=\bar P u=R e^{i\psi},\quad
 p=\Im(\nabla u/u),\quad E=\int R^2|p|^2,\quad m=\|a_-\|_2,
\]
其中 \(s_-=\max(-s,0)\)，零集上的加权相位项取零。真实场满足
\[
 m=\frac{\|(-1-\Re(\bar P S_i))_+\|_{L^2(\Omega)}}
          {\|U_i\|_{L^2(\Omega)}}.                                           \tag{1}
\]
这是用纯束逐点等模与线性相位得到的单向超量。第 110 轮所用 \(\int_{\{a<0\}} R^2\) 控制 \(m^2\)，反向的点态控制在半圈端点失效。

## 2　以反号幅度同时控制相位流与横向动能

存在绝对常数 \(C\) 使
\[
       E\le C m^{1/2},\qquad \|\nabla_\perp u\|_2^2\le C m^{1/6}.             \tag{2}
\]
证明不解缠相位。由能量恒等式 \(\|\nabla u\|_2=1\)，
\(\|\nabla a\|_2,\|\nabla b\|_2\le2\)。因
\[
 \Delta a=2\partial_z b,\qquad \Delta b=-2\partial_z a,
\]
用 \(A=a_-\) 测试第一式得 \(\|\nabla A\|_2^2\le4m\)。用
\[
 F(A,b)=A\arctan(b/A),\qquad F(0,b)=0
\]
测试第二式。该函数 Lipschitz 且在原点消失，\(|F_A|\le\pi/2+1\)，在 \(A>0\) 有 \(F_b=A^2/(A^2+b^2)\)。在 \(A=0\) 上复合函数的梯度几乎处处为零。故
\[
 \int_{\{a<0\}}\cos^2\psi\,|\nabla b|^2
 \le 2\|F\|_2\|\partial_z a\|_2+C\|\nabla A\|_2\|\nabla b\|_2
 \le C\sqrt m .
\]
由 \(R\nabla\psi=R(p-d)=\cos\psi\,\nabla b-\sin\psi\,\nabla a\) 得
\(D=\int_{\{a<0\}}R^2|p-d|^2\le C\sqrt m\)。

对任意光滑周期函数 \(g\)，有
\[
 \int g(\psi)R^2p\cdot(p-d)= E\fint_{\mathbb S^1}g.                          \tag{3}
\]
确实 \(J=R^2p\) 补零后无散，测试 \(z\) 得 \(\int J\cdot d=0\)。
对 \(g-\fint g\) 取周期原函数 \(h\)，以 \(h(\psi)\chi(R/\epsilon)\) 测试，其中 \(\chi\) 在 \([0,1]\) 上为零、在 \([2,\infty)\) 上为一。这一步可直接用该乘子乘 \(\bar u\) 测方程再取虚部，乘积是零迹 Sobolev 函数。截断导数项被 \(C\int_{\epsilon<R<2\epsilon}|\nabla u|^2\) 控制，故可去截断。由一致逼近，(3) 也适用于连续 \(g\)。取 \(g=(\cos\psi)_-^2\)，均值 \(1/4\)，把 \(p\) 写成 \((p-d)+d\) 得
\[
 E/4\le D+D^{1/2}m .
\]

再将 \(\partial_z(g(\psi)R^2)\) 的积分为零与 (3) 对 \(g'\) 的公式合并，得
\[
 \int g'(\psi) R^2
   =2\int g(\psi)R\partial_zR+\int g'(\psi)R^2|p|^2.
\]
这里可同样截断，也可用 \(R^2g(\psi)\) 的 \(W^{1,1}\) 链式法则。取 \(0<\delta<1/4\)，在主值区间 \(|\psi|\le \pi/2+\delta/8\) 令
\(g=\tan((1-\delta)\psi)\)，到 \(\pi/2+\delta/4\) 以前平滑截成零，再周期化。则 \(|g|\le C/\delta,\ |g'|\le C/\delta^2\)。在主值区间之外 \(\cos\psi\le-c\delta\)，故其 \(R^2\) 质量至多 \(C m^2/\delta^2\)。令 \(Y=\|Rg\|_2,\ Z=\|\partial_zR\|_2\)。上述等式给
\[
 (1-\delta)(1+Y^2)
 \le 2YZ+C\delta^{-2}E+C\delta^{-4}m^2
 \le Z(1+Y^2)+C\delta^{-2}E+C\delta^{-4}m^2 .
\]
小 \(m>0\) 取 \(\delta=m^{1/6}\)，\(m=0\) 则令 \(\delta\downarrow0\)。用 \(\|\nabla_\perp u\|_2^2\le1-Z^2\) 即得 (2)，其余 \(m\) 增大常数。

恢复物理尺度，记 \(\lambda_\perp(\Omega)=\inf_{0\ne v\in H^1_0(\Omega)}\|\nabla_\perp v\|_2^2/\|v\|_2^2\)，则
\[
 m\ge c(\lambda_\perp(\Omega)/k^2)^6.
\]
室沿任一垂直于 \(d\) 的方向宽至多 \(W\) 时，得 \(m\ge c(\pi/(kW))^{12}\)。纵向长度、总体积与实虚两列的条件数均未进入。

## 3　近等号的空间形状

仍用 \(k=1\)。沿任意上述模的序列，若 \(m\to0\)，以下结论成立。令
\[
 H_x^2=\int_{B_1(x)}|u|^2,\qquad d\mathbb P(x)=H_x^2\,dx/|B_1|,\qquad
 v_x(y)=e^{-iz(x)}u(x+y)/H_x .
\]
忽略 \(H_x=0\) 的中心。记 \(\mathcal A\) 为下列函数中在 \(B_1\) 上 \(L^2\) 范数为一的全体
\[
 v(y)=\sum_j c_j e^{it_j}\cos(z(y)-t_j)\,
              {\bf1}_{\{|z(y)-t_j|<\pi/2\}},\qquad c_j>0,\quad
              |t_j-t_\ell|\ge\pi\ (j\ne\ell).                              \tag{4}
\]
允许相邻半波相接，也允许任意空隙。则对任意固定 \(L,\eta>0\)，
\[
 \mathbb P\{\operatorname{dist}_{H^1(B_L)}(v_x,\mathcal A)>\eta\}\to0.        \tag{5}
\]

若不然，取反例序列，坏中心概率有固定正下界。对任意正整数 \(n\)，由 Fubini，
\[
 \mathbb E\int_{B_n} (|v_x|^2+|\nabla v_x|^2)\le 2n^3.
\]
类似地，下面三项在 \(B_n\) 上积分的期望和至多为
\(n^3(\|\nabla_\perp u\|_2^2+E+m^2)\)
\[
 |\nabla_\perp v_x|^2,\qquad
 |\Im(\bar v_x\nabla v_x)|^2/|v_x|^2,\qquad
 (\Re(e^{-iz(y)}v_x))_-^2.
\]
两种估计分别乘 \(n^{-5}\) 求和。第一种和的期望有界，第二种和的期望趋零。于是可选出坏中心，使 \(v_j=v_{x_j}\) 局部 \(H^1\) 有界且后三项局部积分趋零。

局部弱 \(H^1\)、强 \(L^2\) 抽取极限 \(v\)，有 \(\|v\|_{L^2(B_1)}=1\)。其横导为零，故是 \(z\) 的一维连续函数。由弱强配对及第二项的 Cauchy 不等式有 \(\Im(\bar v\nabla v)=0\)，第三项给 \(\Re(e^{-iz}v)\ge0\)。于是每个 \(|v|>0\) 的区间内相位恒为 \(\theta\)，区间含于某个 \([\theta-\pi/2+2\pi l,\theta+\pi/2+2\pi l]\)。

补零后的 \(v_j\) 满足 \((\Delta+1)|v_j|\ge0\)。例如用非负光滑紧支函数乘 \(\bar v_j/(|v_j|^2+\epsilon^2)^{1/2}\) 测方程取实部，再令 \(\epsilon\downarrow0\)。故 \(r=|v|\) 在一维满足 \(r''+r\ge0\)。每个上述开区间上 \(r\) 有零端值，取非负紧支逼近测 \(r\) 得 \(\int|r'|^2\le\int r^2\)。一维 Dirichlet 底迫使长度恰为 \(\pi\) 且是第一模，得到 (4)。

最后对任意光滑紧支 \(\chi\) 有
\[
 \int\chi|\nabla v_j|^2
       =\int(\chi+\tfrac12\Delta\chi)|v_j|^2 .
\]
这是室内测试 \(\chi\bar v_j\) 的实部。极限 (4) 逐个半波也满足同式，端点贡献因零值消失，紧集只碰有限项。取非负 \(\chi\) 在 \(B_L\) 上为一，得梯度局部强收敛，矛盾。全过程没有把变室的弱极限先验认作开集上的本征函数。

## 4　真实室、近满反射幅度与固定一件的判据

给定 \(L>0,\ 0<\epsilon<\pi/4,\ \gamma>0\)。对趋于 \(m=0\) 的真实室序列，以趋一的概率，存在 \(|t|\le1+\pi/2\)，使平板
\[
 \mathcal P=\{x+y:\ |y_\perp|\le L,\quad |s|=|z(y)-t|\le\pi/2-\epsilon\}
\]
除去 Newton 二容量小于 \(\gamma\) 的集合后，逐点有
\[
 x+y\in\Omega,\qquad U_i(x+y)\ne0,\qquad
 \left|\bar P\,U_i/|U_i|-e^{-is}\right|\le\gamma,\qquad
 |S_i|\ge |\sin s|-\gamma .                                                \tag{6}
\]
后二式的场均在 \(x+y\) 取值。容量按无量纲坐标中 \(\inf\int|\nabla f|^2\) 定义。特别是两端 \(\pi/2-2\epsilon\le |s|\le\pi/2-\epsilon\) 的两条宽板上同时有 \(|S_i|\ge\cos(2\epsilon)-\gamma\)。

确实，(4) 至多两个半波在 \(B_1\) 中有正质量，其中一个 \(c_j\ge(2|B_1|)^{-1/2}\)。取其中心 \(t\)，相应半波在上述板内的模至少为 \(b=(2|B_1|)^{-1/2}\sin\epsilon\)。用 (5) 在 \(B_{L+6}\) 中选近似 (4)。以在 \(B_{L+5}\) 等于一的紧支截断乘两函数之差，则板内差的模大于等于 \(\tau\) 的集合容量至多 \(C_L\tau^{-2}\eta^2\)，由截断后的绝对值除以 \(\tau\) 作容量竞争函数即得。选 \(\tau<b/2,\ 2\tau/b<\gamma\)，再取足够小 \(\eta\)。室外补零、室内真实连续性及单位相位的归一化估计即给前三项。最后一项用 \(1\) 到过原点并沿 \(\bar P U_i/|U_i|\) 的实直线之距离。此处未要求绝对总场幅度有统一正下界。

由此有纯单件检验。固定参数 \(L,\epsilon,\gamma\)。若单件 \(D_i\) 的外域 \(X_i\) 中找不到满足 (6) 的板（把 \(\Omega\) 放宽为 \(X_i\)，允许任意平移和同样的容量例外），则任何同测对中该侧非空整室 \(Q_i\) 必有 \(m\ge c(L,\epsilon,\gamma)>0\)。常数由反证抽取，尚无显式值。仅排除两端同时有上述幅度的板也足够。故仍用无量纲坐标，
\[
 \|(-1-\Re(\bar P S_i))_+\|_{L^2(X_i)}
 \ \ge\ c'(L,\epsilon,\gamma)
   \left(\sum_{n\in\mathbb Z^3}
     \left[\int_{B_1(n)\cap A_i}|q_i|\,dS\right]^2\right)^{1/2},           \tag{7}
\]
其中 \(A_i=\partial D_i\setminus\partial G,\ q_i=\partial_{\nu_i}U_i\)。事实上
\((\Delta+1)|w|\ge|(\Delta+1)w|\) 见 [1007 §2](common-1007.md)，在 \(A_i\) 上右侧恰是 \(|q_i|dS\)。用每个 \(B_1(n)\) 上为一的非负光滑截断（支撑在 \(B_2(n)\)）测试，所得上界为 \(C\|w\|_{L^2(B_2(n))}\)，有限重叠后用 (1) 即得。左端因散射场衰减而有限。严格嵌套时 \(A_i\) 为内件整壁，右端不含未知外件。一般异对不应将 \(A_i\) 擅换为整壁。

## 5　使用边界

(2)–(6) 给出全室小超量的几何和物理代价，未从同测推出超量小。半波极限本身容许实相翻转，相接处也未从场的强 \(H^1\) 收敛推出真实零面存在。若真实场已在很多波长宽的两板上有近单位散射幅度，或反号超量可观，本稿未给该情形的矛盾。未据此判定原题。
