# 第 1501 轮　仿射初始数据逆向迫使整条特征左边指数放大

[正向反模型](floquet-1501.md) · [双向矩形](rect-1500.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

**纸笔候选。** 在[正向反模型](floquet-1501.md)中，左边小、下边大。真实负阶排除更直接需要相反的传播。以下用一个逆时演化的辅助解和一个不同的、在整个目标盘可单值求解的辅助解，构造**下边仿射且有界，左边指数大**的零对角解。与正向稿同样，这只反驳一般矩形 PDE 估计，不是由同一物理单束得到的解族。

## 一　陈述与确切解

沿用正向稿 (4) 的两条固定单叶带曲线，首版 \(p=1/2\)，另版 \(p=3\)。沿 t 在
\[
    [t_0,t_n],\quad t_j=2\pi(N+j),\quad n=\lfloor c_2 N\rfloor,
           \quad D=t_0^p
\]
运行，此处末尾只用整周期。为省符号写 \(A(t)=a(L(t)),\ C(t)=b(L(t))\)，下标 j 表 \(t_j\) 处的值。置
\[
      C=1+i\mu z/D,\quad w(t)=(t_0/t)^p B(t),\quad z_j=w(t_j).
\]
仍有 \(\sqrt{\mathrm{Var} A\,\mathrm{diam}\, C}\asymp\sqrt N\)，\(\sqrt{\mathrm{Var} A\,\mathrm{Var} C}\asymp N\)。有目标两变量全纯解
\[
 \begin{split}
 F_{AC}&=-K F,\qquad K=(1+(A+C)^{-2})/4,\\
 F(A(t),C(t))&=0,\qquad
             F(A,C_0)=\Phi(A):=\frac{A-A_0}{ND},\\
      \sup_{t_0\le t\le t_n}|F(A_0,C(t))|&\ge \exp(c N) .           \tag{1}
 \end{split}
\]
F 定义在一张含整个 A 弧的大复盘和一条含整段 C 弧的复开邻域的乘积上。C 侧无须跨入整张圆盘。

事实上取 \(\mathcal A\) 为 \(A_0\) 心、半径 \(\epsilon_0 ND\) 的盘，先固定充分小 \(\epsilon_0>0\)，再取更小 \(c_2\)，可使 A 弧留在半径一半内部且整盘距原点至少 \(c ND\)。在该盘代数中，解
\[
 Y_t(t,A)=-C'(t) K(A,C(t))
                      \int_{A(t)}^A Y(t,\xi)\,d\xi,\qquad
           Y(t_0,A)=1/(ND).
\]
由局部解析的有界算子线性演化存在解。取
\(F(A,C(t))=\int_{A(t)}^A Y(t,\xi)\,d\xi\)。
由 C 曲线的单叶性可用解析逆，得所需的前两行，且初始仿射数据在整盘有界。以下证第三行。

## 二　逆时演化及下边主项

另取辅助解 G，用正向稿 (5) 的确切演化，改在 \(t_n\) 给定
\[
          \partial_z G(A_n,1+i\mu z/D)=\phi_-(z)=e^{-z/\lambda_*},
\]
导数指复合后的 z 导，\(\lambda_*>0\) 是正向稿第二节的最大正特征值。于是 \(G(A_n,\cdot)=J_{z_n}\phi_-\) 在 z 盘上一致有界。G 自身也满足零对角及同一混合方程。在每段从 \(t_j\) 回到 \(t_{j-1}\) 的演化为 \(I-\delta M+O(\delta(c_2+\delta+o(1)))\)，因时间反向。这次取平均算子 M 的单特征值 \(-\lambda_*\)，对应向量 \(\phi_-\)，对 \(-M\) 使用原稿同样的谱隙和窄锥。

具体地，在每个 \(t_j\)，G 的 z 导为
\(\xi_j\phi_-+R_j,\ \|R_j\|\le\epsilon|\xi_j|\)，\(\xi_n=1\)，且
\[
        \xi_{j-1}=(1+\delta\lambda_*+d_j)\xi_j,\qquad
                |d_j|\le e\delta .
\]
先取 \(\epsilon,e\) 充分小，再按原稿取充分小固定 \(\delta,c_2\)，最后令 N 大。因此
\[
 |\xi_0|\ge(1+\delta\lambda_*/2)^n,\qquad
 \sum_{j=1}^n |\xi_j|\le\frac{2}{\delta\lambda_*}|\xi_0|,\qquad
 \left|\delta\lambda_*\sum_{j=1}^n\xi_j-(\xi_0-1)\right|
                    \le\frac{2e}{\lambda_*}|\xi_0|.                 \tag{2}
\]
第三式由递推相加给出，控制复系数相位，不能仅用逐步模增长替代。

在第 j 段内 z 导为 \(\xi_j(\phi_-+O_E(\epsilon+\delta))\)。在 z 从 \(w(t)\) 积分到 \(z_0=1-q\)，以 \(B(t)\) 替换下限的误差为 \(O(c_2|\xi_j|)\)。而
\[
 \int_{t_{j-1}}^{t_j}(J_{B(t)}\phi_-)(z_0)\,dt
              =-2\pi\lambda_* e^{-z_0/\lambda_*}=:d_*\ne0 .
\]
因 \(A'(t)=iD(1+O(c_2+o(1)))\)，得
\[
 \int_{A_{j-1}}^{A_j} G(A,C_0)\,dA
          =iD\,\xi_j(d_*+O(\epsilon+\delta+c_2+o(1))).
\]
以下积分均沿原路径。由 (2) 取各常数足够小，
\[
             \left|\int_{A_0}^{A_n} G(A,C_0)\,dA\right|
                       \ge c D |\xi_0|/\delta .
\]
从而
\[
 \left|\int_{A_0}^{A_n}(G F_A-F G_A)(A,C_0)\,dA\right|
                         \ge e^{c' N}.                             \tag{3}
\]
因为分部后主项为前式积分乘 \(2/(ND)\)，\(A_0\) 的端项因 \(\Phi(A_0)=0\) 消失，\(A_n\) 的端项由 G 的末值一致有界。

## 三　第二个辅助解把指数大从右边带回左边

对任一同方程解 H，双线性形式
\[
      \omega_H=(H F_A-F H_A)dA-(H F_C-F H_C)dC
\]
闭。先在三角形 \(t_0\le s\le t\le t_n\) 取 \(A=A(t),\ C=C(s)\) 拉回 \(\omega_G\)。因对角上 G 和 F 全零，(3) 给出
\[
 \left|\int_{C_0}^{C_n}(G F_C-F G_C)(A_n,C)\,dC\right|\ge e^{c'N}.  \tag{4}
\]
注意右边的 G 值在**整张 z 盘**上有界，但 F 的 C 边此时只允许沿原曲线移动。

另在 \(\mathcal A\times\{|z|<3\}\) 上取同方程解 H，由两条相交特征
\[
         H(A_n,C)=G(A_n,C),\qquad H(A,C_n)=0
\]
确定。两者在角点相容。普通双 Volterra 级数给
\[
       \sup(|H|+|\partial_z H|+D|H_A|)\le C e^{C\sqrt N}            \tag{5}
\]
在 A 弧乘 \(|z|\le2\) 上成立。具体地，z 坐标的混合系数至多 \(C/D\)，从角点到目标沿两条直线作积分，边长至多 \(CND,C\)，第 k 次迭代有 \((CN)^k/(k!)^2\) 界。导数可在两张盘内部用 Cauchy 估计。**此处只对 H 缩短积分路**，并未假定 F 在中间区域解析。

在完整的 \([t_0,t_n]^2\) 上拉回 \(\omega_H\)。顶边为零，右边积分的模仍为 (4)，因为沿右边两解的值及其切向导数相同。底边由 (5) 及 \(\Phi\) 至多 \(C N e^{C\sqrt N}\)。左边先沿原曲线分部，将 \(F_C\) 转到 H，改用 z 参数，\(\operatorname{Var}w\le C N\)。故左边至多
\[
            C(1+N)e^{C\sqrt N}
                  \sup_{t_0\le t\le t_n}|F(A_0,C(t))| .
\]
由闭性即得 (1)，必要时减小 c。

**逻辑界限。** 这里用 C 盘中的另一个解为测试，未把待估解 F 的 C 路径当作可任意缩短的单值解析区域。F 的水平初值虽为仿射，远处没有指定单束散射表示，尤其不存在各窗口之间所需的一致物理 Cauchy 数据。反模型否定仿射初值和有限振幅自动给平方根预算，不排除凭真实解的额外条件得到更弱但仍为 \(o(S)\) 的指数界。
