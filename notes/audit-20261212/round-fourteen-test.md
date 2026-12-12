# 第十四轮　正测度响应的三点反例与二阶轴向排除

[第十三轮单窗通量检验](round-thirteen-annulus.md) · [正测度多窗实现](round-fourteen-distribute.md)

## 1　改用任意正测度后，哪些条件仍有效

只在本节固定单位球、\(k=\pi\)。令 \(F(X)=U(X,d)\) 为入射 \(e^{i\pi d\cdot X}\) 的声软总场，\(d\in S^2\) 为实方向。给定任意 Borel 概率测度 \(\mu\) 于 \(S^2\)，令
\[
 P=\int P_y\,d\mu(y),\qquad
 q=\int\partial_\nu U(y,d)\,d\mu(y),\qquad
 T=\pi\int_{S^2}\left|\int\frac{\partial_\nu U(y,-\xi)}{4\pi}\,d\mu(y)\right|^2\,dS(\xi).
\]
\(P_y\) 是单位球的外域出射 Dirichlet Poisson 核。关键在于 \(T\) **先加场再取平方**，保留了不同窗的交叉项。

在 \(X=r\omega\) 处，记
\[
\begin{aligned}
 S&=T|F|^2-\operatorname{Im}(\bar F Pq),\\
 V&=F_rP-FP_r,\qquad W=(\Delta_{S^2}F)P-F\Delta_{S^2}P .
\end{aligned}
\]
球面 Laplace 算子对单位角变量求导，特征值为 \(-l(l+1)\)。本节得到两个相反方向的结论。

1. **值与一阶条件不够。** 在 \(r=9/4,\ d=e_3,\ \omega=-e_3\)，就有三点等权正测度使 \(S<0\)。有至少两个不同的三点配置能选到 \(c\ne0\) 满足
\[
 T|c|^2=\operatorname{Im}(c\bar q),\qquad G=F+cP=0,\qquad \nabla_{S^2}G=0 .
\]
2. **加入二阶条件后，两轴均排除。** 任意 \(r\ge2,\ \omega=\pm d\) 和任意上述 \(\mu\)，下列条件不可能同时成立
\[
 S\le0,\qquad \operatorname{Re}(W\bar V)\ge0,\qquad \operatorname{Im}(W\bar V)=0 . \tag{1}
\]
此结论不要求 \(\mu\) 轴对称，不用 \(\nabla_{S^2}G=0\)。这是计算机辅助结论。有限维归约、数值认证和物理推论分列如下。

为什么 (1) 适用于最远点？若 \(G\) 在光滑零面上恒零且半径局部极大，该面在附近是径向图 \(r=\rho(\omega)\)。先有 \(\nabla\rho=0\)，两次求导后有
\[
 \Delta_{S^2}G=hG_r,\qquad h=-\Delta_{S^2}\rho\ge0 .
\]
代入 \(F=-cP\) 即得 \(W=hV\)，通量圆给 \(S=0\)，全程不用除 \(P\) 或 \(G_r\)。若沿收敛序列 \(h\to+\infty\)，而 \(V,W\) 有限收敛，则极限 \(V=0\)；不管极限 \(W\) 是什么，仍满足 (1) 中的后两条。因此也排除了极限曲率发散的轴向情形。更一般地，这两个闭条件本身即可直接取极限。

## 2　三点严格反例

令 \(y_j=(\sqrt{1-t^2}\cos(2\pi j/3),\sqrt{1-t^2}\sin(2\pi j/3),t)\)，\(j=0,1,2\)，并取 \(\mu=\sum_j\delta_{y_j}/3\)。在两极，\(P\) 与 \(F\) 的球面梯度都在 \(120^\circ\) 旋转下不变，因而为零。用下节符号，\(m_l=L_l(t)\)，球面加法定理和非对角点积 \(y_i\cdot y_j=(3t^2-1)/2\) 给
\[
 T=\sum_{l\ge0} b_l\frac{1+2L_l((3t^2-1)/2)}3 .
\]
取前述 \(r,d,\omega\)。去掉共同径向相位后，入射项恰为 \(i\)。[整数脚本](../../experiments/check_window_triangle.py) 复用[独立二进区间实现](../../experiments/check_window_dyadic.py)，在 \(2^{-192}\) 单位的端点上运算，各次外舍入。保留 \(44\) 个 Poisson 项与 \(24\) 个其余级数项，使用[上一轮的值尾界](round-thirteen-annulus.md)。[实际输出](../../experiments/devcloud/20261212T105337Z-a4ea844a/run.log) 给出

| 纬度 \(t\) | \(10^6 S\) 的包含区间 |
|---|---|
| \(-1\) | \([5439026,5439027]\) |
| \(-4/5\) | \([-199343,-199342]\) |
| \(0\) | \([1092592,1092593]\) |

同时 \(|F|^2>1,\ T\ge1/4\)。连续性在 \((-1,-4/5)\) 和 \((-4/5,0)\) 中各给一个零点。每个零点都有 \(Pq\ne0\)，故可取 \(c=-F/P\)，由 \(S=0\) 得通量等式。按[多窗实现定理](round-fourteen-distribute.md)，取 \(C=c/q\)，则 \(T|C|^2=\operatorname{Im} C\)。该响应确实是三窗物理实验可逼近的极限。它没有给出任意一对不同真实障碍物的精确同远场。

## 3　轴向时任意正测度的有限维归约

记 \(x=1/r,\ s=d\cdot\omega=\pm1,\ m_l=\int L_l(y\cdot d)\,d\mu(y)\)，其中 \(L_l(1)=1\) 为 Legendre 多项式。延用[球 Hankel 平方公式及归一化](../../experiments/danus/signed-runs/round13-nearproof/f8049371e158f35f.md)，令
\[
\begin{aligned}
 C_0&=1,\quad C_{l+1}=(2l+1)C_l/\pi,\qquad Z_l(x)=\sum_{j=0}^l z_{lj}x^j,\\
 z_{ll}&=1,\quad z_{l,j-1}=-2ij\pi z_{lj}/((l+j)(l-j+1)),\\
 w_l&=(2l+1)/Z_l(1),\quad A_l=w_l x Z_l(x),\\
 j_l&=-C_l\operatorname{Im}Z_l(1)/\pi,\qquad
 b_l=(2l+1)/(4 C_l^2 |Z_l(1)|^2).
\end{aligned}
\]
这里 \(j_l\) 是球 Bessel 函数在 \(\pi\) 的值。下文场与导数均用乘 \(e^{-i\pi(r-1)}\) 后的场计算，此操作保持 \(S\) 和 \(W\bar V\)，因为径向相位导数在 \(V\) 中抵消。由平面波及 Poisson 核展开，
\[
\begin{aligned}
 a&=-e^{i\pi(s-1)/x},\qquad F=a-B,\qquad B=\sum_{l\ge0}(is)^l j_l A_l,\\
 P&=\sum_{l\ge0}s^l A_l m_l/(4\pi),\qquad
 q=-\sum_{l\ge0}i^l w_l m_l/C_l .
\end{aligned}
\]
注意 \(s^l\) 只进入 \(P\) 和 \(B\)，\(q\) 始终以 \(d\) 为轴。径向微分为 \(-x^2\partial_x\)，角 Laplace 微分把各次项乘 \(-l(l+1)\)，且入射项满足 \(a_r=i\pi(s-1)a,\ \Delta_{S^2}a=-2i\pi s a/x\)。

将 \(T\) 中的角函数正交投影到 \(d\) 轴对称、次数 \(l<L\) 的子空间。球面加法定理把 \(L_l(-\xi\cdot y)\) 的轴向投影变成 \((-1)^l L_l(\xi\cdot d)L_l(y\cdot d)\)。故
\[
 T\ge\sum_{l<L} b_l m_l^2\ge b_0=1/4 .
\]
所有非轴对称贡献只会增加左侧。不能直接将不对称测度的 \(T\) 与投影量等同。

### 3.1　用正核精确表示前 44 个矩

取 \(N=44,\ L=24,\ M=25,\ J=96\)。令 \(a_j=(M+1-|j|)_+\)，\(c_m=\sum_j a_j a_{j+m}\)，取正三角核
\[
 K_0(\theta)=\frac{|\sum_j a_j e^{ij\theta}|^2}{c_0}.
\]
对 \(y\cdot d=\cos\theta\)，将质量 \(K_0(\theta-2\pi j/J)/J\) 分配到 \(j=0,\ldots,J-1\)。因 \(2M+N-1=93<J\)，离散正交给出总质量为一，且前 44 个余弦矩恰为 \((c_m/c_0)\cos(m\theta)\)。对 \(\mu\) 积分并合并 \(j,J-j\)，得到 49 维概率向量 \(p\)。令
\[
 D_{lj}=\sum_{i=0}^l
 \frac{\binom{2i}i\binom{2l-2i}{l-i}}{4^l}
 \frac{c_0}{c_{|2i-l|}}\cos\!\left(2\pi j(2i-l)/J\right),
 \quad 0\le l<N,\quad 0\le j\le48 .
\]
各分母正。将生成函数 \((1-ze^{i\theta})^{-1/2}(1-ze^{-i\theta})^{-1/2}\) 展开，便有 \(m_l=\sum_j D_{lj}p_j\)。这一步没有用离散采样近似连续测度。列 \(D_{\bullet j}\) 允许超出真实矩范围，证书检查整个较大的单纯形。

### 3.2　带误差的通道与矩阵

记
\[
 H_{ij}=\sum_{l<L}b_l D_{li}D_{lj},\quad
 q_j=-\sum_{l<L}i^l w_l D_{lj}/C_l,\quad
 P_j=\sum_{l<N}s^l A_lD_{lj}/(4\pi).
\]
在 \(B\) 中保留 \(l<L\)。先对有限和求径向导数和角 Laplace 微分，再给 \(B,B_r,B_\Delta,q_j\) 的每个实部、虚部添加独立误差 \([-e_f,e_f]\)，给 \(P_j,P_{j,r},P_{j,\Delta}\) 各坐标加 \([-e_p,e_p]\)，其中
\[
 e_f=1000(L+1)^3/C_L,\qquad
 e_p=1500(N+1)^3\,2^{-N}/(4\pi).
\]

证明如下。由 \(|Z_l(1)|\ge1,\ |z_{l,l-j}|\le\pi^j/j!\)，\(A_l\) 各单项绝对值之和不超过 \(537(l+1)2^{-l}\)，其中 \(e^{2\pi}<537\)。做一次径向或角 Laplace 微分至多分别增加因子 \((l+1)/2,\ l(l+1)\)。由 \(|m_l|\le1\)，Poisson 余项的公用主项为 \(537(l+1)^3 2^{-l}/(4\pi)\)，自 \(N\) 起比值小于 \(3/5\)。由 Rodrigues 公式分部积分得 \(|j_l|\le1/((2l+1)C_l)\)，另有 \(|w_l|\le2l+1\)。平面波修正与 \(q\) 的公用主项可取 \(537(l+1)^3/C_l\)，自 \(L\) 起比值小于 \(1/8\)。求和得上界。实际尾项是在真实 \(\mu\) 上的标量，可同值分给每一列，再乘 \(p_j\) 求和即恢复真实值。没有假定 \(|D_{lj}|\le1\)。

下文 \(F=a-B\) 等量均允许以上误差。记
\[
 V_j=F_r P_j-FP_{j,r},\qquad W_j=F_\Delta P_j-FP_{j,\Delta},
 \quad \operatorname{Sym}A=(A+A^\top)/2 .
\]
按 \(x\) 选实对称矩阵 \(\mathcal K\)，相邻区间端点可用任意一边。

* **远端 \(0\le x\le3/16\)** 检查 \(u=1-|B|>0\)，并取
\[
 \mathcal K_{ij}=uH_{ij}-\tfrac12\operatorname{Re}
       (50P_i\bar P_j+q_i\bar q_j/50).
\]
由 \(|F|\ge u\) 和 \(2|Pq|\le50|P|^2+|q|^2/50\)，得 \(S\ge |F| p^\top\mathcal K p\)。
* **其余 \(3/16\le x\le1/2\)** 取
\[
 \mathcal K=|F|^2H-\operatorname{Sym}\bigl[\operatorname{Im}(\bar F P_i q_j)+R_{ij}/5\bigr],
\qquad
 R_{ij}=\begin{cases}
 \operatorname{Re}(W_i\bar V_j),&s=-1,\ x\ge1/4,\\
 \operatorname{Im}(W_i\bar V_j),&s=+1,\ x\ge3/8,\\
 0,&\text{其余}.
 \end{cases}
\]
若 (1) 成立，该矩阵必满足 \(p^\top\mathcal Kp\le S\le0\)。各界点可以任选邻块的罚项。

至此归约是纯解析的。若所有矩阵均能写成实 Gram 矩阵加逐项严格正矩阵，就得矛盾。[Danus 事实 7aadc4e486c0893e](../../experiments/danus/signed-runs/round14-measure/7aadc4e486c0893e.md) 独立审查了这一步必要条件和有限维归约，[核验 02a245e3ede82561](../../experiments/danus/signed-runs/round14-measure/verification.json) 已归档。[首次请求](../../experiments/danus/signed-runs/round14-measure/gateway-error/receipt.json) 给出正确的审稿意见，但网关返回 HTTP 500，重试才入图。后续全区间执行和第 2 节的三点构造不属于该事实。

## 4　全区间证书

[证书程序](../../experiments/certify_window_measure.py) 采用 192 位 Arb。每个 \(i=0,\dots,7\) 从 \(x\in[i/16,(i+1)/16]\) 起算。先把有限和按区间中心精确平移成球系数多项式，再在本闭区间或其二等分的闭子区间上估值。\(i<3\) 用远端矩阵，其余用第二个矩阵。在每个区间分别取矩阵各项的下端点，乘 \(b=2^{22}\) 向下取整成整数矩阵 \(A\)，所以 \(\mathcal K_{ij}\ge A_{ij}/b\)。

用浮点特征分解寻找候选因子，不把该分解自身当成正性证明。具体取 \(Y=A/b-1/1024\)（各项都减），\(X=Y\)。至多重复 24 次，将 \(X\) 的正谱部分记为 \(Z=UU^\top\)，若 \(\min_{ij}(Y-Z)_{ij}>-0.0005\)，将 \(bU\) 取整成 \(R\)。每个被接受的叶子都通过独立的整数比较
\[
 4096\min_{ij}\bigl(b A-R R^\top\bigr)_{ij}>b^2 .
\]
若未通过，取逐项最小值更新 \(X\gets X+\min(2Z-X,Y)-Z\)，或在迭代用尽后二等分整个区间。程序断言 \(|A_{ij}|<2^{36},\ |R_{ij}|<2^{26}\)，因子列数不超过 49，故乘法及差值均在有符号 64 位整数范围内。于是每个合格叶子上，所有概率向量都满足
\[
 p^\top \mathcal K p>\|R^\top p/b\|^2+1/4096 .
\]
每个初始块还另验 \(\sum_{\rm leaves} 2^{18-\mathrm{depth}}=2^{18}\)。这与闭区间二等分保证端点和内部完整覆盖。

[远端运行记录](../../experiments/devcloud/20261212T105654Z-76ca6b15/run.log) 包含下表。末列为本块各叶子整数差最小值除以 \(b^2\) 后乘 \(10^6\) 向下取整。

| \(s\) | \(i\) | 叶数 | 最大深度 | 最大迭代次数 | 余量 |
|---|---|---|---|---|---|
| 1 | 7 | 4 | 2 | 7 | 516 |
| 1 | 6 | 2 | 1 | 5 | 1199 |
| 1 | 5 | 1 | 0 | 4 | 1060 |
| 1 | 4 | 1 | 0 | 5 | 1337 |
| 1 | 3 | 1 | 0 | 5 | 861 |
| 1 | 2 | 1 | 0 | 5 | 577 |
| 1 | 1 | 1 | 0 | 5 | 847 |
| 1 | 0 | 1 | 0 | 5 | 851 |
| -1 | 7 | 45 | 6 | 10 | 486 |
| -1 | 6 | 25 | 5 | 9 | 488 |
| -1 | 5 | 22 | 5 | 17 | 476 |
| -1 | 4 | 25 | 5 | 6 | 522 |
| -1 | 3 | 42 | 6 | 11 | 480 |
| -1 | 2 | 1 | 0 | 5 | 874 |
| -1 | 1 | 1 | 0 | 4 | 506 |
| -1 | 0 | 1 | 0 | 4 | 890 |

合计前向 12 叶、背向 162 叶。故 (1) 在两轴均不可能。实际验证依赖 Python、Arb 和有界整数矩阵运算，未在 Lean 内核重放。浮点迭代仅影响寻找证书的速度和细分次数。

## 5　开锥推广与剩余问题

存在与 \(\mu,d,r\) 无关的 \(\varepsilon>0\)，使 \(|d\cdot\omega|>1-\varepsilon\) 时同样排除 (1)。反设取 \(|d_j\cdot\omega_j|\to1\) 的反例。若 \(r_j\) 无界可取子列趋于无穷，球谐展开一致给 \(P=O(1/r),\ |F|=1+O(1/r)\)，且 \(q\) 一致有界、\(T\ge1/4\)，故最终 \(S>0\)。否则从单位向量、半径和概率测度取收敛子列，测度用弱星拓扑。涉及的核与所需导数在紧带上连续，\(T\) 的双积分也连续，因而 (1) 的闭条件保持，违反轴向排除。此论证不给具体锥角。

从仓库根目录可分别复算两项严格证书。

```sh
python3 experiments/run_remote.py python experiments/check_window_triangle.py
python3 experiments/run_remote.py python experiments/certify_window_measure.py
```

## 6　向任意观测角推进的矩阵方法

本节给出可复算的**数值候选**和后续认证所需的尾界。没有完成全角区间检查。

### 6.1　两个角变量的正核

选 \(\omega=e_3,\ d=(\sqrt{1-t^2},0,t),\ \tau=e_1\)，其中 \(t=d\cdot\omega\)。用 \((\sin\theta\cos\phi,\sin\theta\sin\phi,\cos\theta)\) 表示测度上的点。作相对于入射平面的偶投影，保留实余弦模态，分别记
\[
 E_{l0}(u)=L_l(u),\qquad
 E_{lm}(u)=\sqrt{2(l-m)!/(l+m)!}\, L_l^m(u)\quad (m\ge1),\qquad
 z_{lm}=\int E_{lm}(\cos\theta)\cos(m\phi)\,d\mu .
\]
\(L_l^m\) 按含 Condon–Shortley 符号的定义。加法定理给出
\[
 \sum_{m=0}^l E_{lm}(u)^2=1,\qquad
 T\ge\sum_{l,m}b_l z_{lm}^2,\qquad
 q=\sum_l Q_l\sum_{m=0}^l E_{lm}(t)z_{lm},\qquad Q_l=-i^l w_l/C_l.
\]
使用第 3 节同一个径向去相位，令 \(p_l=A_l/(4\pi)\)。观测点处
\[
 P=\sum_l p_l z_{l0},\qquad
 P_\tau=-\sum_{l\ge1}p_l\sqrt{l(l+1)/2}\,z_{l1}.
\]
第二式来自对 \(L_l(\omega\cdot y)\) 做球面单位切向微分，负号由 \(L_l^1(u)=-\sqrt{1-u^2}L_l'(u)\) 给出。\(P_r,\Delta_{S^2}P\) 仍然只看 \(m=0\)。另一切向不需要用到。于是投影保持本方法用到的所有线性通道，且只会降低 \(T\)。若在最远点 \(G=G_\tau=0\)，还有复数约束
\[
 U=F_\tau P-FP_\tau=0.
\]

截断到 \(l<N,\ m\le m_*\)。在整个周期上将 \((1-\cos^2\theta)^{m/2}\) 替换成带符号的 \(\sin^m\theta\)，从而 \(E_{lm}(\cos\theta)\cos(m\phi)\) 是两变量三角多项式，次数至多为 \(l,m\)。在两轴分别用第 3.1 节的正核，相乘分配权重，两个方向的离散 Fourier 系数各除以相应 \(c_n/c_0\)。若节点数分别为 \(J_\theta,J_\phi\)，脚本取
\[
 M_\theta=\lfloor(J_\theta-N)/2\rfloor,\qquad
 M_\phi=\lfloor(J_\phi-m_*-1)/2\rfloor .
\]
要求 \(N-1\le2M_\theta,\ m_*\le2M_\phi\)，且各核次数加对应的最高频率小于相应节点数。这里的参数均满足。再用 \((\theta,\phi)\mapsto(-\theta,\phi+\pi)\) 与 \(\phi\mapsto-\phi\) 的对称性合并列，留下 \((J_\theta/2+1)(J_\phi/2+1)\) 列。该精确表示适用于保留的全部实矩。

### 6.2　怎样校验一份候选

记 \(G_0\) 为 \(S\) 用投影下界替代 \(T\) 后的实对称矩阵，\(H=\operatorname{Sym}(W_i\bar V_j)\)，令 \(C\) 的两列分别为 \(U\) 的实、虚系数。对任意 \(\alpha\ge0,\ \beta\in\mathbb R\)，任意实矩阵 \(D,L\)，若
\[
 G_0-\alpha\operatorname{Re}H-\beta\operatorname{Im}H-CD^\top-DC^\top-LL^\top
 \quad\text{逐项严格为正}, \tag{2}
\]
则任意概率向量 \(p\) 满足 \(C^\top p=0\) 与 (1) 时都会矛盾。认证时只需将固定的 \(\alpha,\beta,D,L\) 向有理数取近似值，再对整个参数块、全部尾误差验证 (2)。不要求候选的浮点特征向量精确正交，也不用验证迭代会收敛。

生成候选时可以先把对称矩阵压到 \(\ker C^\top\)，在那里校正负谱。若 \(C=ER\) 是满列秩薄 QR 分解，\(\Pi=I-EE^\top\)，则对称矩阵 \(Q\) 总满足
\[
 Q-\Pi Q\Pi=CD^\top+DC^\top,\qquad
 D=(I-EE^\top/2)\,QE\,R^{-\top}.
\]
因此梯度约束用自由乘子比仅试 \(+\lambda|U|^2\) 更灵活。程序在浮点中直接重构 (2) 并检查其最小元素。

### 6.3　下一轮要计入的尾界

以下界对真实概率测度成立，可以像第 3.2 节一样把尾项同值分配到每列。对 \(l\ge N\ge15\)，令
\[
 B_l^*=\frac{(l+1)2^{-l}}{4\pi}\exp(4\pi^2/(l+1)).
\]
有 \(|p_l|\le B_l^*\)。具体地，把 \(|Z_l(x)|^2=\sum_{j=0}^l \beta_j x^{2j}\) 写成第 3 节球 Hankel 正平方多项式，\(\beta_l=1\)，且
\[
 \frac{\beta_{j-1}}{\beta_j}
 =\frac{2j\pi^2}{(2j-1)(l+j)(l-j+1)}
 \le\frac{2\pi^2}{(l+1)(l-j+1)} .
\]
在 \(x=1/2\) 求和再开方即得。只需少数显式项时可直接算正平方有限和，用上式处理剩余项。

\(P,P_\tau,P_r,\Delta P\) 被舍去的每次项分别由
\[
 B_l^*,\quad
 \sqrt{l(l+1)/2}\,B_l^*,\quad
 (2\pi+(l+1)/2)B_l^*,\quad
 l(l+1)B_l^*
\]
控制。径向界用 \(h_l'=h_{l-1}-(l+1)h_l/z\) 及正平方公式给出的 \(|h_{l-1}(z)|\le|h_l(z)|\)，另计径向去相位的一项 \(\pi\)。以上各序列自 \(l=15\) 起的后项与前项之比都小于 \(2/3\)。故可显式累加至任意后续下标，再以首个剩余项的三倍收尾。\(F\) 及其导数里的出射修正可将这些界逐项乘 \(4\pi/((2l+1)C_l)\)，其一阶角导数同样受 \(\sqrt{l(l+1)/2}\) 因子控制。入射项始终精确计算。

对 \(q\)，\(l\ge N\) 的尾按 \((2l+1)/C_l\) 求和。**不能遗漏低次数中的高方位模态。** 对 \(m_*<l<N\) 置
\[
 \eta_l(t)^2=\sum_{m>m_*}E_{lm}(t)^2 .
\]
该次被舍去的 \(q\) 项模至多 \(|Q_l|\eta_l(t)\)，由加法定理与 Cauchy–Schwarz 得到。靠近轴时可直接用 \((1-t^2)^{m/2}\) 因子与 \(L_l^{(m)}(1)=(l+m)!/(2^m m!(l-m)!)\) 作界。

另一种更紧的处理保留第 \(l\) 次高方位模态贡献的通量正项。记该块的实向量为 \(z\)，其对 \(q\) 的贡献为 \(Q_l e^\top z\)，\(\|e\|=\eta_l(t)\)。完成平方给出
\[
 |F|^2 b_l\|z\|^2-\operatorname{Im}(\bar F P Q_l)e^\top z
 \ge -(2l+1)|P|^2\eta_l(t)^2 ,
\]
因为 \(|Q_l|^2/(4b_l)=2l+1\)。若 \(F=0\)，该弱界也直接成立。这可作为 (2) 左侧的显式矩阵扣减项，每个 \(l\) 只选一种尾处理。整体放松所有 \(m\ge1\) 的实向量在小规模试算中较松，优先只对高方位剩余块使用此法。

### 6.4　已运行的探索和成本

[独立候选生成器](../../experiments/search_window_lift.py) 与[运行记录](../../experiments/devcloud/20261212T110847Z-b460322f/run.log) 已保存。程序采用双精度，球场 \(F\) 用 \(0\le l\le53\)。下表的三种配置都在
\[
 r\in\{2,2.05,2.125,2.25\},\qquad
 t\in\{0.6,0.7,0.8,0.875,0.925,0.95,0.975,0.99,0.995,0.999,1\}
\]
试过。余量是截断式 (2) 最小元素的观测值。

| \(N,m_*\) | \(J_\theta,J_\phi\) | 列数 | 通过 | 最小观测余量 | 单线程秒数 |
|---|---|---|---|---|---|
| \(15,5\) | \(32,12\) | 119 | 44/44 | 0.00400133 | 4.72 |
| \(15,5\) | \(38,16\) | 180 | 44/44 | 0.00400200 | 4.26 |
| \(22,9\) | \(56,24\) | 377 | 44/44 | 0.00403753 | 13.27 |

另用 119 列在 \(t=-1,-0.95,\ldots,1\) 及半径 \(2,2.125,2.25,2.375,2.5,2.75,3,3.125,3.25,3.5,4,4.5,5,6\) 试算，共 \(571/574\) 处找到候选，耗时约 \(8.27\) 秒。三个未找到的位置均为 \(t=-1\)，半径分别是 \(2,2.125,2.25\)，这三点已由第 4 节独立排除。时间仅为候选生成开销，稠密谱分解每步约为列数的三次方，迭代次数和重试次数随参数而变。

探索程序**没有计入**第 6.3 节的误差、参数块宽度及浮点舍入，也没有覆盖连续的其余角度和半径。网格上通过的点仍需重新认证，不能将 571 个数值候选称为 571 条数学结论。下面的命令可复算，末尾的保存参数会在远端快照内输出逐点的乘子和因子。

```sh
python3 experiments/run_remote.py python experiments/search_window_lift.py --full --broad --save ../logs/witnesses
```
