# 第四十七轮　沿等相位直线取出口的逐格矩阵检验

[总报告](round-forty-seven.md) · [Danus 事实 d4f0321c8b5f305e](../../experiments/danus/signed-runs/round47-matrix/d4f0321c8b5f305e.md) · [核验 24f24ad3d31a215d](../../experiments/danus/signed-runs/round47-matrix/verification.json) · [Lean 形式化](../../InverseScattering/PhaseExit.lean)

## 1　无需指定管轴的判据

保留原题任意正波数及实方向，按波数缩放到 \(k=1\)。设两光滑有界非空连通三维声软域各自外域连通，\(\bar D\subset O\)。下述条件只用几何、Newton 容量和一个非负矩阵。角度通过每格选择直线进入。对指定方向和对所有方向的检验分开进行。

用所有与 \(\Gamma=\partial D\) 相交的闭单位格 \(C_i\) 覆盖内壁，格心 \(i\in\mathbb Z^3\)。定义 \(a_i=\operatorname{cap}(\Gamma\cap C_i)\)，取核 \(1/r\)。每格可自选一个通过原点的二维子空间 \(P_i\) 和 \(w_i\ge1\)，要求对每个 \(x\in O\cap B_4(i)\)，沿 \(P_i\) 中任意单位向量的正反射线至少有一条能在长度 \(w_i\) 内遇到 \(\partial O\)。若只检验一个方向 \(d\)，每格只须有一个对全格固定的 \(n_i\in P_i\cap d^\perp\) 满足这个条件。出口的正负号可以逐点变化。

设
\[
\begin{aligned}
 r_{ij}&=|i-j|,\quad s_{ij}=|\operatorname{proj}_{P_i}(j-i)|,\quad
 \delta_{ij}=\operatorname{dist}(j-i,P_i\cap\bar B_{w_i}),\\
 K_{ij}&=\min\left(\frac{24}{1+\delta_{ij}},
       \frac{300(w_i^2+w_i s_{ij})}{(1+\delta_{ij})^2}\right),\\
 A_{ij}&=200\pi K_{ij}a_j,\quad
 S=343+\max_i\sum_{j:r_{ij}\ge4}2a_j/r_{ij}.
\end{aligned}
\]
若存在 \(0<\mu\le v_i\le1\) 和 \(0\le\theta<1\)，使得
\[
                         Av\le\theta v                                  \tag{1}
\]
逐项成立，则排除所检验方向的匹配。全方向统一通过时，在完整拼接维数 \(m>0\) 的情形，[第 41 轮的定量证书](round-forty-one-dual.md)可取
\[
                   u=\frac{\mu(1-\theta)}{600 J S}.                      \tag{2}
\]
\(J\) 是下文的几何常数。式 (1) 对非对称非负矩阵也适用。它是充分条件，未证明所有不同嵌套壁都能选到这组权重和出口。

## 2　从真实夹层控制壁源

设 \(V\) 是夹层上一个非零复 Dirichlet 模态，在两侧补零。取从夹层侧读出的 \(Q=\partial_{\nu_D}V\,dS\)，\(F=e^{ir}/(4\pi r)*Q\)，共同内场 \(P=V+F\) 定义在 \(\bar O\)。在同一束平面波 \(p=e^{id\cdot x}\) 下，若两体满足总场零迹、出射散射修正、完整复远场相同，Rellich 引理和单层表示给 \(P=p\)。在[完整拼接](round-thirty-eight-assembly.md)的试探列上，先假设 \(\|P-p\|_\infty\le\epsilon\le1/4\)。

分布意义下 \((\Delta+1)|V|\ge|Q|\)。在夹层内用 Kato 不等式和任意单位相位 \(\zeta\) 得非负函数 \(|V|+\Re(\zeta V)\) 为次解。作单调光滑凸截断，在 \(\delta\) 以下为零、\(2\delta\) 以上斜率为一，算子下界为 \(-2\delta\)，可先在内部光滑化。截断后靠近壁处为零，故补零取极限成立。再对可数稠密相位取上确界，利用两壁电荷支撑不交即得。

置 \(M_i=\sup_{\bar B_3(i)}|V|\)。有
\[
                          |Q|(C_i)\le100\pi a_i M_i .                   \tag{3}
\]
取格中内壁片的紧邻域，位于 \(B_1(i)\) 且容量任意接近 \(a_i\)，取 Newton 平衡势 \(h\)。它在该片附近等于一，\(0\le h\le1,\ \Delta h\le0\)。局部光滑化保留平台。\(B_3(i)\) 上 \(h,|\nabla h|\) 的积分分别至多为该邻域容量的 \(18\pi,12\pi\) 倍，由球内积分 \(1/r,1/r^2\) 及径向递减性得出。以 \(h\) 乘水平为一的径向截断测试上述分布式，截断在半径 1 到 3 取 \((1+\cos(\pi(r-1)/2))/2\)，外部为零。梯度不超过一，拉普拉斯绝对值不超过三。丢掉非正的 \(\Delta h\) 项，系数为 \((4\cdot18+2\cdot12)\pi\le100\pi\)。取容量极限得到 (3)，包括零容量格。

## 3　投影控制可能碰壁的出口

在每格选定 \(n_i\perp d\)。从夹层内的 \(x\in B_4(i)\) 沿 \(\pm n_i\) 取较近第一出口 \(Y\)，平局时固定一侧。首出时刻可测，且 \(p(Y)=p(x)\)。于是
\[
                    |V(x)|\le2\epsilon+|F(x)-F(Y)|.
\]
固定 \(y\in C_j\) 和中心在 \(\bar B_3(i)\) 的任意单位球。在球与夹层的交集积分两核之差的模。若 \(\delta_{ij}\le10\)，投影到 \(n_i^\perp\)，\(x,Y\) 投影相同。球纤维长度至多 2，二维单位盘上倒距离积分至多 \(2\pi\)。计入 \(1/(4\pi)\)，两项合计至多 2，受 \(K_{ij}\) 控制。这一步允许两壁的最短间距趋零。

若 \(\delta=\delta_{ij}>10\)，两距离均至少 \(\delta/2\)，故积分至多 \(4/(3\delta)\)。相减距离平方又给
\[
 \big||x-y|-|Y-y|\big|
   \le [2w_i(s_{ij}+5)+w_i^2]/\delta .
\]
两半径之间出射核导数至多 \((2/\delta+4/\delta^2)/(4\pi)\)。乘单位球体积后也满足 \(K_{ij}\) 第二项。

由四维次调和函数 \(e^z |V(x)|\) 在 \(z=0\) 处的单位球次平均，三维单位球积分前常数可取 \(4e/\pi^2<2\)。结合 (3) 得
\[
                           M_i\le18\epsilon+\sum_j A_{ij}M_j.           \tag{4}
\]
在 \(M_i/v_i\) 的最大点用 (1) 得 \(\max M_i\le18\epsilon/[\mu(1-\theta)]\)。

## 4　从排除精确解到定量严格正性

选取 \(a_i\) 最大格，取格中内壁片的平衡概率。因内壁光滑且非空，最大容量为正。概率势处处不超过 \(1/a_i\)。其支撑上 \(|F|\ge3/4\)，而 \(r_{ij}<4\) 的格至多 343 个，按 (3) 每格对该平均至多贡献 \(25\max M_i\)。远格核距离至少 \(r_{ij}/2\)，所以
\[
      3/4\le25S\max M_i\le 450S\epsilon/[\mu(1-\theta)] .
\]
这已排除 \(\epsilon=0\)。

把共同场在 \(D\) 内的均方根归一为一。令 \(r\) 为 \((\nabla/i-d)P\) 在 \(D\) 内的均方根。令 \(C_*\ge1\) 控制所有共同场及其一阶导数张成的有限维空间在 \(\bar O\) 的上确界相对 \(D\) 内均方根的比值，包含向量范数。取 \(R_*\ge1\) 控制连通光滑闭域上从固定基点到任意点的内部路径长度。取 \(J=100C_*R_*\) 乘一个至少为一的 \(C^1(\bar D)\) 延拓算子范数。当 \(Jr<1/4\) 时，沿路径积分 \(P/p\)，将整列除以基点的比值后可用 \(\epsilon=Jr\)。否则式 (2) 已成立。代入[定量提取公式](round-forty-seven-chord.md)即得严格下界。

[Lean](../../InverseScattering/PhaseExit.lean)中的 phaseExit_comparison 与 phaseExit_gap 形式化了从 (1)、(4) 和平衡平均下界得到误差下界的有限维证明。容量、出射核、次平均、物理拼接及 SDP 提取仍是分析证明。判据的显式常数较保守，不能将某次检验失败解释为真实匹配。
