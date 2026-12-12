# 第二十八轮　正的球平均恒等式与单侧容量判据

[Danus 事实 65aa7767dd3a98a9](../../experiments/danus/signed-runs/round28-kato/65aa7767dd3a98a9.md) · [AI 核验 c004ad850fb2c68b](../../experiments/danus/signed-runs/round28-kato/verification.json) · [进一步的相位与径向配平](round-twenty-eight-balanced.md)

## 1　一个纯几何的充分条件

给定 \(k>0\)、实单位向量 \(d\)，以及任意非空有界连通 \(C^\infty\) 域 \(D\subset\mathbb R^3\)，外域连通。用同一束 \(P=e^{ikd\cdot x}\) 比较两个声软障碍物，总场零迹，散射场满足 Sommerfeld 出射条件，测量全部方向的复远场。比较体满足相同的基本几何条件，不要求嵌套、凸性、壁面实解析、直径上界或接缝条件。

采用球的容量等于半径的 Newton 容量归一化，
\[
 \frac{1}{\operatorname{cap}\overline D}
 =\inf_{\sigma\in\mathcal P(\overline D)}
            \iint \frac{d\sigma(y)d\sigma(z)}{|y-z|}.
\]
这里 \(\mathcal P(\overline D)\) 是支撑于 \(\overline D\) 的概率测度集合。

**结论。** 令 \(\tau=2^{1/3}\pi\)。若有不同同测体，则对每个 \(0<\lambda<\pi\)，
\[
            k\operatorname{cap}\overline D>
 \left(\frac1\lambda+\frac1{\sin\lambda}
                 +\frac{\lambda}{\tau\sin\lambda}\right)^{-1}.  \tag{1}
\]
因此仅知一个体满足
\[
 k\operatorname{cap}\overline D\le
        \left(1+\frac2\pi+\frac{1}{2\sqrt[3]2}\right)^{-1}
        \simeq 0.4917702
\]
就足以唯一确定它，对一切比较体成立。这是取 \(\lambda=\pi/2\) 的直接推论。此处 \(\lambda\) 是无量纲的球半径参数。

## 2　壁面绝对源的正号

把参考总场 \(U\) 在固体上延拓为零，\(\nu\) 取障碍物指向外部的法向。记
\[
 \rho=-\partial_\nu U\,dS,\qquad M=\frac{\|\rho\|}{4\pi},\qquad
 \nu_0=\frac{|\rho|}{4\pi M},\qquad \eta=\frac{d\rho}{d|\rho|}.
\]
在整个空间上分部积分给出 \((\Delta+k^2)U=-\rho\)。由出射唯一性
\[
 U(x)=P(x)+\int\frac{e^{ik|x-z|}}{4\pi|x-z|}\,d\rho(z)
     =P(x)+M\,\mathbb E_z\frac{\eta(z)e^{ik|x-z|}}{|x-z|},
      \qquad z\sim\nu_0.                                      \tag{2}
\]
光滑壁上 \(1/r\) 核在半径 \(\delta\) 小球中的面积积分为 \(O(\delta)\)，故该势处处连续。若 \(\rho=0\)，则 \(U=P\) 不可能在固体内为零，所以 \(M>0\)。

除了式 (2) 的复数表示，模还有正的分布不等式
\[
            (\Delta+k^2)|U|=|\rho|+\kappa,\qquad \kappa\ge0.    \tag{3}
\]
其中 \(\kappa\) 是 Radon 测度。为核对壁面项，在外移距离 \(\epsilon\) 的平行面之外用
\(w_\epsilon=(|U|^2+\epsilon^4)^{1/2}\)。在此域内
\[
 (\Delta+k^2)w_\epsilon
 =\frac{|\nabla U|^2}{w_\epsilon}
   -\frac{|\Re(\overline U\nabla U)|^2}{w_\epsilon^3}
   +\frac{k^2\epsilon^4}{w_\epsilon}\ge0 .
\]
对非负紧支检验函数 \(\varphi\)，Green 公式把 \(\int w_\epsilon(\Delta+k^2)\varphi\) 从下方估为平行面上的
\(\int(\varphi\partial_\nu w_\epsilon-w_\epsilon\partial_\nu\varphi)\)。
这里的 \(\nu\) 与外部积分域在内边界上的外法向相反。设 \(q=\partial_\nu U\)。在 \(p+\epsilon\nu(p)\) 处，
\[
 U=\epsilon q(p)+O(\epsilon^2),\qquad \partial_\nu U=q(p)+O(\epsilon).
\]
因此 \(w_\epsilon\to0,\ \partial_\nu w_\epsilon\to|q(p)|\)。在 \(q(p)=0\) 处用 \(|\partial_\nu w_\epsilon|\le|\partial_\nu U|\) 也成立。法向导数一致有界，平行面的面积因子趋一，故支配收敛给出式 (3)。这一步没有对总场零集的内部结构加正则性假设。

## 3　逐半径球平均与同一测度的两次积分

令 \(L=\lambda/k\)，定义非负截断核
\[
 g_\lambda(r)=
 \begin{cases}
  \sin(\lambda-kr)/(r\sin\lambda),&0<r<L,\\
  0,&r\ge L,
 \end{cases}\qquad g_\lambda(0)=+\infty .
\]
取 \(\omega\) 在单位球面均匀分布。对任意中心 \(x\) 都有
\[
 \mathbb E_\omega |U(x+L\omega)|
 =\frac{\sin\lambda}{\lambda}
    \left(|U(x)|+\frac{1}{4\pi}\int g_\lambda(|x-z|)\,d(|\rho|+\kappa)(z)\right). \tag{4}
\]
对光滑数据，写 \(w=|U|,\ \mu=(\Delta+k^2)w\)，球平均 \(m(t)=\mathbb E_\omega w(x+t\omega)\) 满足
\[
 (tm)''+k^2tm=t\mathbb E_\omega\mu(x+t\omega),\qquad
    (tm)(0)=0,\quad (tm)'(0)=w(x).
\]
用正弦核积分至 \(L\) 并换回三维积分，便是式 (4)。

对实际测度，先用光滑非负径向概率核在整个空间作卷积。左侧和中心值由连续性收敛。源项只需考察闭球 \(\overline B_{L+1}(x)\) 内的测度。\(g_\lambda(r)-1/r\) 在零点连续延拓且有界。Newton 球壳公式
\[
               \mathbb E_\omega\frac1{|a+t\omega|}
                           =\frac1{\max(|a|,t)}
\]
可由极角积分直接得到，故径向磨光的 Newton 核在非极点不超过原核。磨光的 \(g_\lambda\) 在包括极点的所有点都趋于原值，极点取无穷。Fatou 先由等式的有限极限得到原积分有限，进而 \(1/r\) 对该局部测度可积，再用支配收敛得到式 (4)。球面 \(r=L\) 上即使有测度质量，也因核在那里连续而无误差。

取 \(y,z\) 独立同分布于 \(\nu_0\)，且与 \(\omega\) 独立，记 \(R=|y-z|\)。令式 (4) 的中心为 \(y\)，用壁值为零，再对中心积分。结合式 (2)、三角不等式和 Newton 球壳公式，得到
\[
\begin{aligned}
 M\,\mathbb E\,g_\lambda(R)
  +\frac{1}{4\pi}\mathbb E_y\int g_\lambda(|y-z|)\,d\kappa(z)
    &=\frac{\lambda}{\sin\lambda}\,\mathbb E_{y,\omega}|U(y+L\omega)|\\
    &\le\frac{\lambda}{\sin\lambda}
              \left(1+M\,\mathbb E\frac1{\max(R,L)}\right).     \tag{5}
\end{aligned}
\]
这里的两个取样点来自同一张真实参考壁上的同一个概率测度。式 (2)–(5) 对单个障碍物就成立，无须先有同测比较体。

## 4　不同候选强制壁源总量足够大

设 \(C\) 为不同的同测障碍物，\(G\) 为公共外域的无界分量，记 \(K=\mathbb R^3\setminus G\)。Rellich 与唯一延拓给出两个总场在 \(G\) 相同。每个 \(\partial K\) 点至少在一个物理壁上，所以公共极限为零。由式 (2) 和三角不等式，
\[
          W(x)=M\mathbb E_z\frac1{|x-z|}\ge1\quad(x\in\partial K).
\]
此势连续且超调和，由最小值原理在整个 \(K\) 也有 \(W\ge1\)。

至少有一个体 \(D_0\in\{D,C\}\) 使 \(\Omega=\operatorname{int}K\setminus\overline{D_0}\) 非空，否则两开体由光滑性等于各自闭包的内部，从而相同。\(D_0\) 的总场在 \(\partial\Omega\) 连续取零，因那里或者在其物理壁上，或者在 \(\partial K\) 上。其两个实分量在任意非空开集上线性独立，否则相应实线性组合由连通外域中的唯一延拓恒零，与无穷远入射振荡和散射衰减矛盾。可在 \(\Omega\) 中选两点使复值作为实向量独立，并选一个实投影 \(w_0\) 在两点异号。

令 \(\Omega_\pm=\{x\in\Omega:\ \pm w_0>0\}\)。两个域都非空，且相应正函数 \(\pm w_0\) 属于 \(H^1_0(\Omega_\pm)\)。的确，\((\pm w_0-\epsilon)_+\) 在对应域内有紧支撑，可由紧支光滑函数逼近。由于物理场至自身壁面光滑，在此有界区域一阶导数有界，由支配收敛可取 \(H^1\) 极限。对弱方程用该函数测试，两个 Rayleigh 商都为 \(k^2\)。这一论证不要求 \(\partial\Omega\) 光滑。Faber–Krahn 不等式及半径 \(r\) 球的 Dirichlet 首特征值 \(\pi^2/r^2\) 给出
\[
       |K|\ \ge\ |\Omega_+|+|\Omega_-|
                      \ \ge\ 2\frac{4\pi}{3}\left(\frac\pi k\right)^3 . \tag{6}
\]

接下来直接用水平集估计所需质量。对 \(0<t<1\)，记
\[
 V(t)=|\{W>t\}|,\qquad r(t)=\big(3V(t)/(4\pi)\big)^{1/3}.
\]
这些超水平集有界且包含 \(K\)。其水平面远离源，故几乎每个 \(t\) 是正则值。由 \(-\Delta W=4\pi M\nu_0\) 及余面积公式，在正则水平面上
\[
 \int_{W=t}|\nabla W|\,dS=4\pi M,\qquad
               -V'(t)=\int_{W=t}\frac{dS}{|\nabla W|}.
\]
首式也可由无穷远 \(W=M/|x|+O(|x|^{-2})\) 的通量直接得到。等周不等式和 Cauchy–Schwarz 给出
\[
      (4\pi r(t)^2)^2\le4\pi M(-V'(t)),
            \qquad (1/r)'(t)\ge1/M .
\]
\(1/r\) 单调不减，总增量至少为几乎处处导数的积分，因此 \(1/r(t)\ge t/M\)。令 \(t\uparrow1\)，结合式 (6) 得
\[
                  M\ge\left(\frac{3|K|}{4\pi}\right)^{1/3}
                    \ge\frac{\sqrt[3]2\,\pi}{k}=\frac{\tau}{k}. \tag{7}
\]

## 5　从逐半径式回到容量

正弦函数在 \([0,\lambda]\) 上的凹性给出 \(g_\lambda(R)\ge1/R-1/L\)，并在 \(0<R<L\) 严格。概率 \(\nu_0\) 无原子且总质量一，取具有正概率的小球就知道这样的点对有正概率。其 Newton 能量有限且至少为 \(1/\operatorname{cap}\overline D\)。在式 (5) 中舍去正测度项，使用 \(1/\max(R,L)\le1/L\)，得到
\[
       M\left(\frac1{\operatorname{cap}\overline D}-\frac1L\right)
             <\frac{\lambda}{\sin\lambda}\left(1+\frac ML\right).
\]
由式 (7) 和 \(L=\lambda/k\) 即得式 (1)。由于最后是严格不等式，唯一性判据可取等号。

[独立的配平加强 de684c86a092d0e0](../../experiments/danus/signed-runs/round28-balanced/de684c86a092d0e0.md) 以同一测度取样的对称性估计相位损失，把容量充分条件推进到 \(k\operatorname{cap}\overline D\le27/50\)。本篇保留逐中心、逐半径的精确等式及其正余量，为进一步加强提供可单独核对的起点。以上为 Danus 独立 AI 核验的数学推导，未作 Lean 内核验证。

### 可再检验的角向估计，未送审

在上述配平论证的球面项中取 \(r=L=4\sqrt2/3,\ k=1\)，记 \(t=|y-z|\)。可把两种位移方向的球平均 \(F_\pm\) 分到 Legendre 的零、一、二阶及余项。前三项为 \(A\pm B\)，其中 \(A\) 对 \(P_2(\gamma)\) 仿射，\(B\) 对 \(\gamma=d\cdot(y-z)/t\) 线性。把这两变量暂视为独立，利用 \((|A+B|+|A-B|)/2\) 的凸性仅需检查 \(|\gamma|=1\) 与 \(P_2=1,-1/2\)，余项用两侧球谐尾的 \(L^2\) 范数乘积控制。初步算术试算提示，在 \(t=jL/10,\ 0\le j\le10\) 的节点，平均模上界不超过约 \(0.556\)。两端间可利用球平均的二阶导数界 \(1+1/L\) 控制插值误差。若再以严格有理界验证节点，补全 \(t>L\) 的径向损失估计，可能把 \(0.54\) 提高到 \(0.55\)。此段未作严格区间核验，不计入已证明的容量阈值。
